-- =========================================================================
-- DRAFT v1.1 — Pandoc Lua Filter for Epistemological Tags & Diagram Specs
-- File: build/latex/pandoc-filters/draft-tags.lua
-- =========================================================================

local TAG_ENVS = {
  ["[FACT]"]        = "factbox",
  ["[STD]"]         = "stdbox",
  ["[METHOD]"]      = "methodbox",
  ["[SCAFFOLDING]"] = "scaffoldingbox",
}

-- Helper: extract leading text from the first inline (handles Str or Strong(Str))
local function get_leading_tag(inlines)
  if #inlines == 0 then return nil, false end
  local first = inlines[1]

  if first.t == "Str" and TAG_ENVS[first.text] then
    return TAG_ENVS[first.text], true
  end

  if first.t == "Strong" and #first.content >= 1 and first.content[1].t == "Str" then
    local txt = first.content[1].text
    if TAG_ENVS[txt] then
      return TAG_ENVS[txt], true
    end
  end

  return nil, false
end

-- Helper: remove the leading tag and any immediate space/dash separator
local function strip_leading_tag(inlines)
  table.remove(inlines, 1)
  while #inlines > 0 do
    local el = inlines[1]
    if el.t == "Space" or el.t == "SoftBreak" then
      table.remove(inlines, 1)
    elseif el.t == "Str" and (el.text == "—" or el.text == "-" or el.text == ":") then
      table.remove(inlines, 1)
    else
      break
    end
  end
  return inlines
end

-- 1. Convert [FACT], [STD], [METHOD], [SCAFFOLDING] paragraphs into tcolorboxes
function Para(el)
  if not FORMAT:match("latex") then return nil end

  local env, matched = get_leading_tag(el.content)
  if not matched then return nil end

  local body_inlines = strip_leading_tag(el.content)
  return {
    pandoc.RawBlock("latex", "\\begin{" .. env .. "}"),
    pandoc.Para(body_inlines),
    pandoc.RawBlock("latex", "\\end{" .. env .. "}"),
  }
end

-- 2. Convert "> **Why This Rule Exists:** ..." blockquotes into whynote boxes
function BlockQuote(el)
  if not FORMAT:match("latex") then return nil end
  if #el.content == 0 then return nil end

  local text = pandoc.utils.stringify(el.content[1])
  if text:match("^Why This Rule Exists:") then
    local blocks = { pandoc.RawBlock("latex", "\\begin{whynote}") }
    for _, blk in ipairs(el.content) do
      table.insert(blocks, blk)
    end
    table.insert(blocks, pandoc.RawBlock("latex", "\\end{whynote}"))
    return blocks
  end

  return nil
end

-- 3. Convert ```diagram-spec``` code blocks into diagramspec placeholders
function CodeBlock(el)
  if not FORMAT:match("latex") then return nil end
  if not el.classes:includes("diagram-spec") then return nil end

  -- Pull "id: fig-10-04-01" for the box title; fallback if omitted
  local fig_id = el.text:match("id:%s*([%w%-_%.]+)") or "UNSPECIFIED"
  local safe_id = fig_id:gsub("_", "\\_")

  local latex = table.concat({
    "\\begin{diagramspec}{" .. safe_id .. "}",
    "\\begin{verbatim}",
    el.text,
    "\\end{verbatim}",
    "\\end{diagramspec}",
  }, "\n")

  return pandoc.RawBlock("latex", latex)
end
