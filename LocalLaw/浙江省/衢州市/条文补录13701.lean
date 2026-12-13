import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十五条（节选）　供电、供气、供热等供能单位违反本条例第十条规定，无正当理由拒绝提供数据，或者提供虚假、不完整数据的，依照《中华人民共和国统计法》的规定处罚。
处理依据转引核对
-/
def check_4d16a80d1738_35 : Rule :=
  ⟨"供电、供气、供热等供能单位违反本条例第十条规定，无正当理由拒绝提供数据，或者提供虚假、不完整数据的", "依照《中华人民共和国统计法》的规定处罚", .refer⟩
theorem rule_4d16a80d1738_35 (e : Evidence) :
    inspectCase check_4d16a80d1738_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d16a80d1738_35.situation = .yes ∧ e.responseScope check_4d16a80d1738_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d16a80d1738_35.branch e = .yes ∧
    e.record check_4d16a80d1738_35.branch check_4d16a80d1738_35.response = .yes :=
  documented_iff check_4d16a80d1738_35 e
example : tests check_4d16a80d1738_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
