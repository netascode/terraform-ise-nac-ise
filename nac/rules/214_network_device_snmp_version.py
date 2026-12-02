from nac_validate import RuleBase, Violation


class Rule(RuleBase):
    id = "214"
    description = "Verify network device SNMP settings match the SNMP version"
    severity = "HIGH"

    title = "INCONSISTENT NETWORK DEVICE SNMP SETTINGS"
    affected_items_label = "Network devices with inconsistent SNMP settings"
    explanation = """\
The SNMPv3 credentials (username, auth_protocol, auth_password,
privacy_password) only apply when the SNMP version is THREE. An SNMPv3 device
needs a username and a security_level, plus an auth_protocol for AUTH and
PRIV and a privacy_protocol for PRIV. Values missing on the device are taken
from the defaults, as the module does. security_level and privacy_protocol
are allowed on v1/v2c devices, as ISE returns them for those too, and
passwords are never required, as ISE never returns them."""
    recommendation = """\
Set version THREE together with the SNMPv3 settings, or remove them:

  network_resources:
    network_devices:
      - name: SW1
        snmp:
          version: THREE
          username: snmpuser
          security_level: PRIV
          auth_protocol: SHA
          auth_password: secret
          privacy_protocol: AES128
          privacy_password: secret"""

    # Fields that only ever exist on an SNMPv3 device. security_level and
    # privacy_protocol are not listed: ISE populates both on v1/v2c devices as
    # well (a TWO_C device reads back as NO_AUTH, AES128), so brownfield imports
    # legitimately carry them next to version TWO_C.
    V3_ONLY_FIELDS = ("username", "auth_protocol", "auth_password", "privacy_password")

    @classmethod
    def _defaults_snmp(cls, inventory):
        """Org-wide SNMP defaults, which may legitimately supply v3 credentials."""
        defaults = (inventory.get("defaults") or {}).get("ise") or {}
        network_devices = (defaults.get("network_resources") or {}).get("network_devices") or {}
        return network_devices.get("snmp") or {}

    @staticmethod
    def _effective(snmp, defaults_snmp, field):
        """Device value, falling back to the defaults (as the module does)."""
        value = snmp.get(field)
        return defaults_snmp.get(field) if value is None else value

    @classmethod
    def match(cls, inventory):
        violations = []
        defaults_snmp = cls._defaults_snmp(inventory)
        network_resources = (inventory.get("ise") or {}).get("network_resources") or {}
        for device in network_resources.get("network_devices") or []:
            snmp = device.get("snmp") or {}
            if not snmp:
                continue
            name = device.get("name")
            path = f"ise.network_resources.network_devices[name={name}].snmp"
            version = cls._effective(snmp, defaults_snmp, "version")

            def violation(message, **details):
                violations.append(
                    Violation(message=message, path=path, details={"network_device": name, "version": version, **details})
                )

            if version != "THREE":
                # Only device level keys: a shared v3 username in the defaults must
                # not make every v1/v2c device a violation
                shown = f"'{version}'" if version else "not set"
                for field in cls.V3_ONLY_FIELDS:
                    if snmp.get(field) is not None:
                        violation(
                            f"'{field}' only applies to SNMPv3, but the SNMP version is {shown}",
                            field=field,
                        )
                continue

            if cls._effective(snmp, defaults_snmp, "username") is None:
                violation("SNMPv3 requires a username", field="username")

            security_level = cls._effective(snmp, defaults_snmp, "security_level")
            if security_level is None:
                violation("SNMPv3 requires a security_level (NO_AUTH, AUTH or PRIV)", field="security_level")
                continue

            # Passwords are not required: ISE never returns them, so a brownfield
            # imported v3 device has protocols but no secrets
            if security_level in ("AUTH", "PRIV") and cls._effective(snmp, defaults_snmp, "auth_protocol") is None:
                violation(f"security_level {security_level} requires an auth_protocol", field="auth_protocol")

            if security_level == "PRIV" and cls._effective(snmp, defaults_snmp, "privacy_protocol") is None:
                violation("security_level PRIV requires a privacy_protocol", field="privacy_protocol")

        return violations
