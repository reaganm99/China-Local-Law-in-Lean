import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第五十九条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_094226f769fc_59 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_094226f769fc_59 (e : Evidence) :
    inspectCase check_094226f769fc_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_094226f769fc_59.situation = .yes ∧ e.responseScope check_094226f769fc_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_094226f769fc_59.branch e = .yes ∧
    e.record check_094226f769fc_59.branch check_094226f769fc_59.response = .yes :=
  documented_iff check_094226f769fc_59 e
example : tests check_094226f769fc_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_91cccdceef71_51 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_91cccdceef71_51 (e : Evidence) :
    inspectCase check_91cccdceef71_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cccdceef71_51.situation = .yes ∧ e.responseScope check_91cccdceef71_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cccdceef71_51.branch e = .yes ∧
    e.record check_91cccdceef71_51.branch check_91cccdceef71_51.response = .yes :=
  documented_iff check_91cccdceef71_51 e
example : tests check_91cccdceef71_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_16c5d607e5bb_85 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_16c5d607e5bb_85 (e : Evidence) :
    inspectCase check_16c5d607e5bb_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16c5d607e5bb_85.situation = .yes ∧ e.responseScope check_16c5d607e5bb_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16c5d607e5bb_85.branch e = .yes ∧
    e.record check_16c5d607e5bb_85.branch check_16c5d607e5bb_85.response = .yes :=
  documented_iff check_16c5d607e5bb_85 e
example : tests check_16c5d607e5bb_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十三条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_2d720dfe8d41_33 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_2d720dfe8d41_33 (e : Evidence) :
    inspectCase check_2d720dfe8d41_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d720dfe8d41_33.situation = .yes ∧ e.responseScope check_2d720dfe8d41_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d720dfe8d41_33.branch e = .yes ∧
    e.record check_2d720dfe8d41_33.branch check_2d720dfe8d41_33.response = .yes :=
  documented_iff check_2d720dfe8d41_33 e
example : tests check_2d720dfe8d41_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十六条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_f6a8a87281b7_66 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_f6a8a87281b7_66 (e : Evidence) :
    inspectCase check_f6a8a87281b7_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6a8a87281b7_66.situation = .yes ∧ e.responseScope check_f6a8a87281b7_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6a8a87281b7_66.branch e = .yes ∧
    e.record check_f6a8a87281b7_66.branch check_f6a8a87281b7_66.response = .yes :=
  documented_iff check_f6a8a87281b7_66 e
example : tests check_f6a8a87281b7_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十七条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_f6a8a87281b7_67 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_f6a8a87281b7_67 (e : Evidence) :
    inspectCase check_f6a8a87281b7_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6a8a87281b7_67.situation = .yes ∧ e.responseScope check_f6a8a87281b7_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6a8a87281b7_67.branch e = .yes ∧
    e.record check_f6a8a87281b7_67.branch check_f6a8a87281b7_67.response = .yes :=
  documented_iff check_f6a8a87281b7_67 e
example : tests check_f6a8a87281b7_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a9ba5b68939c_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a9ba5b68939c_33 (e : Evidence) :
    inspectCase check_a9ba5b68939c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9ba5b68939c_33.situation = .yes ∧ e.responseScope check_a9ba5b68939c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9ba5b68939c_33.branch e = .yes ∧
    e.record check_a9ba5b68939c_33.branch check_a9ba5b68939c_33.response = .yes :=
  documented_iff check_a9ba5b68939c_33 e
example : tests check_a9ba5b68939c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_cbd3cffa2f55_85 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cbd3cffa2f55_85 (e : Evidence) :
    inspectCase check_cbd3cffa2f55_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbd3cffa2f55_85.situation = .yes ∧ e.responseScope check_cbd3cffa2f55_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbd3cffa2f55_85.branch e = .yes ∧
    e.record check_cbd3cffa2f55_85.branch check_cbd3cffa2f55_85.response = .yes :=
  documented_iff check_cbd3cffa2f55_85 e
example : tests check_cbd3cffa2f55_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
