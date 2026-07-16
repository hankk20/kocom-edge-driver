local log = require "log"

local constants = require "constants"

local discovery = {}

function discovery.discovery_handler(driver, _, should_continue)
  for _, device in ipairs(driver:get_devices()) do
    if device.parent_device_id == nil then
      log.info_with({ hub_logs = true }, "Skipping parent creation because a Kocom gateway already exists")
      return
    end
  end

  if not should_continue() then
    return
  end

  local metadata = {
    type = "LAN",
    device_network_id = "kocom-gateway-1",
    label = "Kocom Gateway 1",
    profile = constants.PARENT_PROFILE,
    manufacturer = "KOCOM",
    model = "RS485 Gateway",
    vendor_provided_label = "Kocom Gateway 1",
  }

  log.info_with({ hub_logs = true }, string.format("Creating Kocom gateway placeholder %s", metadata.device_network_id))
  driver:try_create_device(metadata)
end

return discovery
