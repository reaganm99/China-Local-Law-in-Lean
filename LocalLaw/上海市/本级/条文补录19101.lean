import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_94f4eb59eabd_73 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_94f4eb59eabd_73 (e : Evidence) :
    inspectCase check_94f4eb59eabd_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94f4eb59eabd_73.situation = .yes ∧ e.responseScope check_94f4eb59eabd_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94f4eb59eabd_73.branch e = .yes ∧
    e.record check_94f4eb59eabd_73.branch check_94f4eb59eabd_73.response = .yes :=
  documented_iff check_94f4eb59eabd_73 e
example : tests check_94f4eb59eabd_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十三条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_c452535b2b0c_83 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_c452535b2b0c_83 (e : Evidence) :
    inspectCase check_c452535b2b0c_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c452535b2b0c_83.situation = .yes ∧ e.responseScope check_c452535b2b0c_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c452535b2b0c_83.branch e = .yes ∧
    e.record check_c452535b2b0c_83.branch check_c452535b2b0c_83.response = .yes :=
  documented_iff check_c452535b2b0c_83 e
example : tests check_c452535b2b0c_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
