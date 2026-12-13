import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_925c3ed63582_72 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_925c3ed63582_72 (e : Evidence) :
    inspectCase check_925c3ed63582_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_72.situation = .yes ∧ e.responseScope check_925c3ed63582_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_72.branch e = .yes ∧
    e.record check_925c3ed63582_72.branch check_925c3ed63582_72.response = .yes :=
  documented_iff check_925c3ed63582_72 e
example : tests check_925c3ed63582_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
