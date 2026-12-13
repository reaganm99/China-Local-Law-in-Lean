import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十九条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_5ece454ddfa6_49 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_5ece454ddfa6_49 (e : Evidence) :
    inspectCase check_5ece454ddfa6_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ece454ddfa6_49.situation = .yes ∧ e.responseScope check_5ece454ddfa6_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ece454ddfa6_49.branch e = .yes ∧
    e.record check_5ece454ddfa6_49.branch check_5ece454ddfa6_49.response = .yes :=
  documented_iff check_5ece454ddfa6_49 e
example : tests check_5ece454ddfa6_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_9d665c54bbbc_56 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9d665c54bbbc_56 (e : Evidence) :
    inspectCase check_9d665c54bbbc_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d665c54bbbc_56.situation = .yes ∧ e.responseScope check_9d665c54bbbc_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d665c54bbbc_56.branch e = .yes ∧
    e.record check_9d665c54bbbc_56.branch check_9d665c54bbbc_56.response = .yes :=
  documented_iff check_9d665c54bbbc_56 e
example : tests check_9d665c54bbbc_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a76a38920ba6_63 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a76a38920ba6_63 (e : Evidence) :
    inspectCase check_a76a38920ba6_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a76a38920ba6_63.situation = .yes ∧ e.responseScope check_a76a38920ba6_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a76a38920ba6_63.branch e = .yes ∧
    e.record check_a76a38920ba6_63.branch check_a76a38920ba6_63.response = .yes :=
  documented_iff check_a76a38920ba6_63 e
example : tests check_a76a38920ba6_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第九十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_01e10a361e8c_92 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_01e10a361e8c_92 (e : Evidence) :
    inspectCase check_01e10a361e8c_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01e10a361e8c_92.situation = .yes ∧ e.responseScope check_01e10a361e8c_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01e10a361e8c_92.branch e = .yes ∧
    e.record check_01e10a361e8c_92.branch check_01e10a361e8c_92.response = .yes :=
  documented_iff check_01e10a361e8c_92 e
example : tests check_01e10a361e8c_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
