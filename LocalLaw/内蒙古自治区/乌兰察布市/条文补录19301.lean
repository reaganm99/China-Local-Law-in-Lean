import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第四十六条（节选）　造成其他损失的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_3b4c1bf9b062_46 : Rule :=
  ⟨"造成其他损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_3b4c1bf9b062_46 (e : Evidence) :
    inspectCase check_3b4c1bf9b062_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b4c1bf9b062_46.situation = .yes ∧ e.responseScope check_3b4c1bf9b062_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b4c1bf9b062_46.branch e = .yes ∧
    e.record check_3b4c1bf9b062_46.branch check_3b4c1bf9b062_46.response = .yes :=
  documented_iff check_3b4c1bf9b062_46 e
example : tests check_3b4c1bf9b062_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
