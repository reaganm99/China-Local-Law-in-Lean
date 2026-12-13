import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十三条（节选）　参加集会、游行、示威的人员有违法犯罪行为的，其他人员冲击、破坏依法举行的集会、游行、示威的，依法追究法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_833d1365f39a_23 : Rule :=
  ⟨"参加集会、游行、示威的人员有违法犯罪行为的，其他人员冲击、破坏依法举行的集会、游行、示威的", "依法追究法律责任", .liability⟩
theorem rule_833d1365f39a_23 (e : Evidence) :
    inspectCase check_833d1365f39a_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_833d1365f39a_23.situation = .yes ∧ e.responseScope check_833d1365f39a_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_833d1365f39a_23.branch e = .yes ∧
    e.record check_833d1365f39a_23.branch check_833d1365f39a_23.response = .yes :=
  documented_iff check_833d1365f39a_23 e
example : tests check_833d1365f39a_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
