-- Pandoc Lua filter for structured resume layout in Typst.
-- Turns the contact line and "Role | *Dates*" lines into explicit Typst
-- calls so resume.typ never has to guess Pandoc's inline sequence AST.

local function is_pipe_space(elem)
  return elem.t == "Str" and elem.text == "|"
end

local function trim_trailing_spaces(inlines)
  while #inlines > 0 and (inlines[#inlines].t == "Space" or inlines[#inlines].t == "SoftBreak") do
    table.remove(inlines)
  end
  return inlines
end

local function to_typst(inlines)
  local doc = pandoc.Pandoc({ pandoc.Plain(inlines) })
  local out = pandoc.write(doc, "typst")
  return (out:gsub("%s+$", ""))
end

local function format_contact(inlines)
  local links = {}
  local has_pipe = false
  for _, el in ipairs(inlines) do
    if el.t == "Link" then
      table.insert(links, "[" .. to_typst({ el }) .. "]")
    elseif is_pipe_space(el) then
      has_pipe = true
    elseif el.t ~= "Space" and el.t ~= "SoftBreak" then
      return nil
    end
  end
  if has_pipe and #links >= 2 then
    return pandoc.RawBlock("typst", "#contact-line((" .. table.concat(links, ", ") .. ",))")
  end
  return nil
end

local function format_role(inlines)
  local pipe_idx = nil
  for i, el in ipairs(inlines) do
    if is_pipe_space(el) then
      pipe_idx = i
    end
  end
  if not pipe_idx or inlines[#inlines].t ~= "Emph" then
    return nil
  end
  for i = pipe_idx + 1, #inlines - 1 do
    if inlines[i].t ~= "Space" and inlines[i].t ~= "SoftBreak" then
      return nil
    end
  end
  local left = {}
  for i = 1, pipe_idx - 1 do
    table.insert(left, inlines[i])
  end
  trim_trailing_spaces(left)
  local right = inlines[#inlines].content
  if #left == 0 or #right == 0 then
    return nil
  end
  local code = string.format(
    "#role-line([%s], [%s])",
    to_typst(left),
    to_typst(right)
  )
  return pandoc.RawBlock("typst", code)
end

local seen_h1 = false
local expect_contact = false

function Pandoc(doc)
  local out = {}
  for _, blk in ipairs(doc.blocks) do
    if blk.t == "Header" and blk.level == 1 and not seen_h1 then
      seen_h1 = true
      expect_contact = true
      table.insert(out, blk)
    elseif expect_contact and blk.t == "Para" then
      expect_contact = false
      local contact = format_contact(blk.content)
      table.insert(out, contact or blk)
    elseif blk.t == "Para" then
      expect_contact = false
      local role = format_role(blk.content)
      table.insert(out, role or blk)
    else
      expect_contact = false
      table.insert(out, blk)
    end
  end
  doc.blocks = out
  return doc
end
