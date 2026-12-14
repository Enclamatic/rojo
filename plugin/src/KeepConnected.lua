--[[
	Keep connected: a place opts in by setting the Workspace attribute `RojoKeepConnected` to the
	name of the project it syncs from, optionally followed by `@host:port`. While Studio holds
	such a place in edit mode and no session is running, the plugin looks for that project's
	server every few seconds and connects without asking. A session that drops, or a server that
	restarts, then comes back with nobody at the keyboard. The server's project name has to match
	the attribute, so a place never syncs from a server for another project.
]]

local KeepConnected = {}

KeepConnected.ATTRIBUTE = "RojoKeepConnected"

-- Seconds between looks for the server while disconnected.
KeepConnected.INTERVAL = 5

export type Target = {
	projectName: string,
	host: string?,
	port: string?,
}

-- Reads the attribute's value; nil when the place has not opted in or the value is malformed.
function KeepConnected.parse(value: any): Target?
	if type(value) ~= "string" then
		return nil
	end

	local projectName, host, port = string.match(value, "^([^@]+)@(.+):(%d+)$")
	if projectName then
		return { projectName = projectName, host = host, port = port }
	end

	if string.find(value, "@", 1, true) or not string.find(value, "%S") then
		return nil
	end

	return { projectName = value }
end

return KeepConnected
