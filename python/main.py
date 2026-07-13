from generate_locations import generate_locations
from generate_infrastructure import generate_infrastructure
from generate_devices import generate_devices
from generate_incident_types import generate_incident_types
from generate_response_outcomes import generate_response_outcomes
from generate_incidents import generate_incidents

print("=" * 50)
print("MISSION SAFECITY")
print("=" * 50)

generate_locations()
generate_infrastructure()
generate_devices()
generate_incident_types()
generate_response_outcomes()
generate_incidents()

print("=" * 50)
print("Completed Successfully!")
print("=" * 50)