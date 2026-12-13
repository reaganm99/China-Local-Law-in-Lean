import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_6ea5e7686920_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6ea5e7686920_39 (e : Evidence) :
    inspectCase check_6ea5e7686920_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ea5e7686920_39.situation = .yes ∧ e.responseScope check_6ea5e7686920_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ea5e7686920_39.branch e = .yes ∧
    e.record check_6ea5e7686920_39.branch check_6ea5e7686920_39.response = .yes :=
  documented_iff check_6ea5e7686920_39 e
example : tests check_6ea5e7686920_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_61f5ef844891_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_61f5ef844891_33 (e : Evidence) :
    inspectCase check_61f5ef844891_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61f5ef844891_33.situation = .yes ∧ e.responseScope check_61f5ef844891_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61f5ef844891_33.branch e = .yes ∧
    e.record check_61f5ef844891_33.branch check_61f5ef844891_33.response = .yes :=
  documented_iff check_61f5ef844891_33 e
example : tests check_61f5ef844891_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_1a042d6476bf_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1a042d6476bf_31 (e : Evidence) :
    inspectCase check_1a042d6476bf_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a042d6476bf_31.situation = .yes ∧ e.responseScope check_1a042d6476bf_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a042d6476bf_31.branch e = .yes ∧
    e.record check_1a042d6476bf_31.branch check_1a042d6476bf_31.response = .yes :=
  documented_iff check_1a042d6476bf_31 e
example : tests check_1a042d6476bf_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
