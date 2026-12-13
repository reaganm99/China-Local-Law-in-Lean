import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第四十六条（节选）　违反本条例规定，造成环境污染的单位和个人，需要承担行政责任或者刑事责任的，不影响其依法承担生态损害赔偿责任。
明列前提下的追责前提及认定核对
-/
def check_78435a9a53f3_46 : Rule :=
  ⟨"违反本条例规定，造成环境污染的单位和个人，需要承担行政责任或者刑事责任的", "不影响其依法承担生态损害赔偿责任", .liability⟩
theorem rule_78435a9a53f3_46 (e : Evidence) :
    inspectCase check_78435a9a53f3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78435a9a53f3_46.situation = .yes ∧ e.responseScope check_78435a9a53f3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78435a9a53f3_46.branch e = .yes ∧
    e.record check_78435a9a53f3_46.branch check_78435a9a53f3_46.response = .yes :=
  documented_iff check_78435a9a53f3_46 e
example : tests check_78435a9a53f3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
