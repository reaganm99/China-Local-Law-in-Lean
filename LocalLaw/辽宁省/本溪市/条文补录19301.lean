import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第二十二条（节选）　造成流转当事人损失和其他严重后果的，承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_f68e13a011d1_22 : Rule :=
  ⟨"造成流转当事人损失和其他严重后果的", "承担赔偿责任", .compensate⟩
theorem rule_f68e13a011d1_22 (e : Evidence) :
    inspectCase check_f68e13a011d1_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f68e13a011d1_22.situation = .yes ∧ e.responseScope check_f68e13a011d1_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f68e13a011d1_22.branch e = .yes ∧
    e.record check_f68e13a011d1_22.branch check_f68e13a011d1_22.response = .yes :=
  documented_iff check_f68e13a011d1_22 e
example : tests check_f68e13a011d1_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
