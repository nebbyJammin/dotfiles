local M = {}

--- @enum Host
M.Host = {
  LOQ_LAPTOP = "nebbyloqarch"
}

function M.get_hostname()
  local f = io.open("/etc/hostname", "r")
  if f then
    local name = f:read("*l")
    f:close()
    if name and name ~= "" then
      return name:match("^%s*(.-)%s*$")
    end
  end

  return os.getenv("HOSTNAME") or "default"
end

function M.is_host(expected)
  return M.get_hostname() == expected
end

return M
