import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十五条（节选）　噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的，由监察机关或者任免机关、单位依法给予处分。
处分对象及认定核对
-/
def check_8a2ee72a6d2a_25 : Rule :=
  ⟨"噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的", "由监察机关或者任免机关、单位依法给予处分", .discipline⟩
theorem rule_8a2ee72a6d2a_25 (e : Evidence) :
    inspectCase check_8a2ee72a6d2a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a2ee72a6d2a_25.situation = .yes ∧ e.responseScope check_8a2ee72a6d2a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a2ee72a6d2a_25.branch e = .yes ∧
    e.record check_8a2ee72a6d2a_25.branch check_8a2ee72a6d2a_25.response = .yes :=
  documented_iff check_8a2ee72a6d2a_25 e
example : tests check_8a2ee72a6d2a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
