import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_b5d1a5ca8b9e_53 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b5d1a5ca8b9e_53 (e : Evidence) :
    inspectCase check_b5d1a5ca8b9e_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5d1a5ca8b9e_53.situation = .yes ∧ e.responseScope check_b5d1a5ca8b9e_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5d1a5ca8b9e_53.branch e = .yes ∧
    e.record check_b5d1a5ca8b9e_53.branch check_b5d1a5ca8b9e_53.response = .yes :=
  documented_iff check_b5d1a5ca8b9e_53 e
example : tests check_b5d1a5ca8b9e_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十四条（节选）　各级人民政府及其有关部门的工作人员有下列行为之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_b5d1a5ca8b9e_54 : Rule :=
  ⟨"各级人民政府及其有关部门的工作人员有下列行为之一的", "依法给予行政处分", .discipline⟩
theorem rule_b5d1a5ca8b9e_54 (e : Evidence) :
    inspectCase check_b5d1a5ca8b9e_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5d1a5ca8b9e_54.situation = .yes ∧ e.responseScope check_b5d1a5ca8b9e_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5d1a5ca8b9e_54.branch e = .yes ∧
    e.record check_b5d1a5ca8b9e_54.branch check_b5d1a5ca8b9e_54.response = .yes :=
  documented_iff check_b5d1a5ca8b9e_54 e
example : tests check_b5d1a5ca8b9e_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
