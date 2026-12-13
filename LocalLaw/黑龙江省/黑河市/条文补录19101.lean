import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0667f4dd3dec_65 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0667f4dd3dec_65 (e : Evidence) :
    inspectCase check_0667f4dd3dec_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0667f4dd3dec_65.situation = .yes ∧ e.responseScope check_0667f4dd3dec_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0667f4dd3dec_65.branch e = .yes ∧
    e.record check_0667f4dd3dec_65.branch check_0667f4dd3dec_65.response = .yes :=
  documented_iff check_0667f4dd3dec_65 e
example : tests check_0667f4dd3dec_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
