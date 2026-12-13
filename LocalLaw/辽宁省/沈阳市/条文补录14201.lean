import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第三十七条（节选）　违反本条例第二十一条规定损坏、滥砍、盗伐公路用地上树木的，按照《中华人民共和国森林法》的有关规定处罚。
处理依据转引核对
-/
def check_1dd93ce1ee1b_37 : Rule :=
  ⟨"违反本条例第二十一条规定损坏、滥砍、盗伐公路用地上树木的", "按照《中华人民共和国森林法》的有关规定处罚", .refer⟩
theorem rule_1dd93ce1ee1b_37 (e : Evidence) :
    inspectCase check_1dd93ce1ee1b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dd93ce1ee1b_37.situation = .yes ∧ e.responseScope check_1dd93ce1ee1b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dd93ce1ee1b_37.branch e = .yes ∧
    e.record check_1dd93ce1ee1b_37.branch check_1dd93ce1ee1b_37.response = .yes :=
  documented_iff check_1dd93ce1ee1b_37 e
example : tests check_1dd93ce1ee1b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
