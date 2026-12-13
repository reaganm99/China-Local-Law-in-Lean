import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第二十条（节选）　造成经济损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_10ebe3a58610_20 : Rule :=
  ⟨"造成经济损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_10ebe3a58610_20 (e : Evidence) :
    inspectCase check_10ebe3a58610_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10ebe3a58610_20.situation = .yes ∧ e.responseScope check_10ebe3a58610_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10ebe3a58610_20.branch e = .yes ∧
    e.record check_10ebe3a58610_20.branch check_10ebe3a58610_20.response = .yes :=
  documented_iff check_10ebe3a58610_20 e
example : tests check_10ebe3a58610_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
