import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第三十四条（节选）　向保护区、准保护区和保护范围内排放有毒、有害物质或者倾倒、堆放、贮存、丢弃、遗撒固体废物的，依据国家有关法律的规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_5c11ad1a5271_34 : Rule :=
  ⟨"向保护区、准保护区和保护范围内排放有毒、有害物质或者倾倒、堆放、贮存、丢弃、遗撒固体废物的", "依据国家有关法律的规定予以处罚", .impose⟩
theorem rule_5c11ad1a5271_34 (e : Evidence) :
    inspectCase check_5c11ad1a5271_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c11ad1a5271_34.situation = .yes ∧ e.responseScope check_5c11ad1a5271_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c11ad1a5271_34.branch e = .yes ∧
    e.record check_5c11ad1a5271_34.branch check_5c11ad1a5271_34.response = .yes :=
  documented_iff check_5c11ad1a5271_34 e
example : tests check_5c11ad1a5271_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
