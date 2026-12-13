import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三十三条（节选）　保护责任人拒不支付的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_453af2a7422d_33 : Rule :=
  ⟨"保护责任人拒不支付的", "依法承担民事责任", .liability⟩
theorem rule_453af2a7422d_33 (e : Evidence) :
    inspectCase check_453af2a7422d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_453af2a7422d_33.situation = .yes ∧ e.responseScope check_453af2a7422d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_453af2a7422d_33.branch e = .yes ∧
    e.record check_453af2a7422d_33.branch check_453af2a7422d_33.response = .yes :=
  documented_iff check_453af2a7422d_33 e
example : tests check_453af2a7422d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
