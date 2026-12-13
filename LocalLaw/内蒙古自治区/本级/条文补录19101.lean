import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十三条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_ffa789dfe62e_43 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_ffa789dfe62e_43 (e : Evidence) :
    inspectCase check_ffa789dfe62e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffa789dfe62e_43.situation = .yes ∧ e.responseScope check_ffa789dfe62e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffa789dfe62e_43.branch e = .yes ∧
    e.record check_ffa789dfe62e_43.branch check_ffa789dfe62e_43.response = .yes :=
  documented_iff check_ffa789dfe62e_43 e
example : tests check_ffa789dfe62e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_ffa789dfe62e_44 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ffa789dfe62e_44 (e : Evidence) :
    inspectCase check_ffa789dfe62e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffa789dfe62e_44.situation = .yes ∧ e.responseScope check_ffa789dfe62e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffa789dfe62e_44.branch e = .yes ∧
    e.record check_ffa789dfe62e_44.branch check_ffa789dfe62e_44.response = .yes :=
  documented_iff check_ffa789dfe62e_44 e
example : tests check_ffa789dfe62e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_a3bd5ca8520a_41 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a3bd5ca8520a_41 (e : Evidence) :
    inspectCase check_a3bd5ca8520a_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3bd5ca8520a_41.situation = .yes ∧ e.responseScope check_a3bd5ca8520a_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3bd5ca8520a_41.branch e = .yes ∧
    e.record check_a3bd5ca8520a_41.branch check_a3bd5ca8520a_41.response = .yes :=
  documented_iff check_a3bd5ca8520a_41 e
example : tests check_a3bd5ca8520a_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十七条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_0905180b55ea_57 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_0905180b55ea_57 (e : Evidence) :
    inspectCase check_0905180b55ea_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0905180b55ea_57.situation = .yes ∧ e.responseScope check_0905180b55ea_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0905180b55ea_57.branch e = .yes ∧
    e.record check_0905180b55ea_57.branch check_0905180b55ea_57.response = .yes :=
  documented_iff check_0905180b55ea_57 e
example : tests check_0905180b55ea_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
