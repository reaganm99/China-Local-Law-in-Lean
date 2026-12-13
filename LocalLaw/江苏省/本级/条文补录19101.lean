import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_ce5961234a58_75 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ce5961234a58_75 (e : Evidence) :
    inspectCase check_ce5961234a58_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce5961234a58_75.situation = .yes ∧ e.responseScope check_ce5961234a58_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce5961234a58_75.branch e = .yes ∧
    e.record check_ce5961234a58_75.branch check_ce5961234a58_75.response = .yes :=
  documented_iff check_ce5961234a58_75 e
example : tests check_ce5961234a58_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十九条（节选）　构成违反治安管理行为的，依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_dd8c7fba045f_49 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_dd8c7fba045f_49 (e : Evidence) :
    inspectCase check_dd8c7fba045f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd8c7fba045f_49.situation = .yes ∧ e.responseScope check_dd8c7fba045f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd8c7fba045f_49.branch e = .yes ∧
    e.record check_dd8c7fba045f_49.branch check_dd8c7fba045f_49.response = .yes :=
  documented_iff check_dd8c7fba045f_49 e
example : tests check_dd8c7fba045f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_25d9b6c42f86_30 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_25d9b6c42f86_30 (e : Evidence) :
    inspectCase check_25d9b6c42f86_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25d9b6c42f86_30.situation = .yes ∧ e.responseScope check_25d9b6c42f86_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25d9b6c42f86_30.branch e = .yes ∧
    e.record check_25d9b6c42f86_30.branch check_25d9b6c42f86_30.response = .yes :=
  documented_iff check_25d9b6c42f86_30 e
example : tests check_25d9b6c42f86_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_1d40a7474914_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1d40a7474914_39 (e : Evidence) :
    inspectCase check_1d40a7474914_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d40a7474914_39.situation = .yes ∧ e.responseScope check_1d40a7474914_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d40a7474914_39.branch e = .yes ∧
    e.record check_1d40a7474914_39.branch check_1d40a7474914_39.response = .yes :=
  documented_iff check_1d40a7474914_39 e
example : tests check_1d40a7474914_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
