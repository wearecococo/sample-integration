local t = require("test")
local subject = require("cococo.subject")

t.it("runs SELECT 1 on the bound db device and returns the rows", function()
  local device, sent
  t.mock.host("ctx.log.info"):returns(nil)
  t.mock.host("ctx.device.sql"):using(function(d, request)
    device, sent = d, request
    return true, { columns = { "?column?" }, rows = { { 1 } } }
  end)
  local result = subject.load().fetch()
  t.expect(device):eq("db")
  t.expect(sent.query):eq("SELECT 1")
  t.expect(result.rows[1][1]):eq(1)
end)

t.it("raises when the query fails", function()
  t.mock.host("ctx.device.sql"):returns(false, "connection refused")
  local ok = pcall(function() subject.load().fetch() end)
  t.expect(ok):eq(false)
end)
