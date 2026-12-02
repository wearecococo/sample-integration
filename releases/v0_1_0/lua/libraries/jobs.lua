-- Placeholder query: proves the bound SQL device is reachable. Replace with the
-- real job SELECT.
local M = {}

M.QUERY = "SELECT 1"

function M.fetch()
  local ok, result = ctx.device.sql("db", { query = M.QUERY, bindings = {} })
  if not ok then
    error("SQL query failed: " .. tostring(result))
  end
  ctx.log.info("fetch_jobs returned " .. #result.rows .. " row(s)", nil)
  return { columns = result.columns, rows = result.rows }
end

return M
