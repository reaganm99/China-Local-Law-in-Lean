import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_26b473cc0db1_13 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_26b473cc0db1_13 (e : Evidence) :
    inspectCase check_26b473cc0db1_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26b473cc0db1_13.situation = .yes ∧ e.responseScope check_26b473cc0db1_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26b473cc0db1_13.branch e = .yes ∧
    e.record check_26b473cc0db1_13.branch check_26b473cc0db1_13.response = .yes :=
  documented_iff check_26b473cc0db1_13 e
example : tests check_26b473cc0db1_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6e3473c9354e_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6e3473c9354e_36 (e : Evidence) :
    inspectCase check_6e3473c9354e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e3473c9354e_36.situation = .yes ∧ e.responseScope check_6e3473c9354e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e3473c9354e_36.branch e = .yes ∧
    e.record check_6e3473c9354e_36.branch check_6e3473c9354e_36.response = .yes :=
  documented_iff check_6e3473c9354e_36 e
example : tests check_6e3473c9354e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6e3473c9354e_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6e3473c9354e_37 (e : Evidence) :
    inspectCase check_6e3473c9354e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e3473c9354e_37.situation = .yes ∧ e.responseScope check_6e3473c9354e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e3473c9354e_37.branch e = .yes ∧
    e.record check_6e3473c9354e_37.branch check_6e3473c9354e_37.response = .yes :=
  documented_iff check_6e3473c9354e_37 e
example : tests check_6e3473c9354e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
