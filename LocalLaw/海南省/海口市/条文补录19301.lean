import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第四十条（节选）　逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报；
本项后果与明列前提下的责令事项及前提核对
-/
def check_fd2b0c6a2d57_40 : Rule :=
  ⟨"逾期不改正的", "责令限期停止活动，并可以向社会和有关单位通报", .rectify⟩
theorem rule_fd2b0c6a2d57_40 (e : Evidence) :
    inspectCase check_fd2b0c6a2d57_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2b0c6a2d57_40.situation = .yes ∧ e.responseScope check_fd2b0c6a2d57_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2b0c6a2d57_40.branch e = .yes ∧
    e.record check_fd2b0c6a2d57_40.branch check_fd2b0c6a2d57_40.response = .yes :=
  documented_iff check_fd2b0c6a2d57_40 e
example : tests check_fd2b0c6a2d57_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
