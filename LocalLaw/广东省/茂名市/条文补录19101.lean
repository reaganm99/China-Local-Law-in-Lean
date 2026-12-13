import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第二十三条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_070dc95d1ae0_23 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_070dc95d1ae0_23 (e : Evidence) :
    inspectCase check_070dc95d1ae0_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_070dc95d1ae0_23.situation = .yes ∧ e.responseScope check_070dc95d1ae0_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_070dc95d1ae0_23.branch e = .yes ∧
    e.record check_070dc95d1ae0_23.branch check_070dc95d1ae0_23.response = .yes :=
  documented_iff check_070dc95d1ae0_23 e
example : tests check_070dc95d1ae0_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
