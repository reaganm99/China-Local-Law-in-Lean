import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_7cfaf9c5b680_40 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7cfaf9c5b680_40 (e : Evidence) :
    inspectCase check_7cfaf9c5b680_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cfaf9c5b680_40.situation = .yes ∧ e.responseScope check_7cfaf9c5b680_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cfaf9c5b680_40.branch e = .yes ∧
    e.record check_7cfaf9c5b680_40.branch check_7cfaf9c5b680_40.response = .yes :=
  documented_iff check_7cfaf9c5b680_40 e
example : tests check_7cfaf9c5b680_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6ecc53321c72_50 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6ecc53321c72_50 (e : Evidence) :
    inspectCase check_6ecc53321c72_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ecc53321c72_50.situation = .yes ∧ e.responseScope check_6ecc53321c72_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ecc53321c72_50.branch e = .yes ∧
    e.record check_6ecc53321c72_50.branch check_6ecc53321c72_50.response = .yes :=
  documented_iff check_6ecc53321c72_50 e
example : tests check_6ecc53321c72_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_e509b97f3bfb_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e509b97f3bfb_37 (e : Evidence) :
    inspectCase check_e509b97f3bfb_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e509b97f3bfb_37.situation = .yes ∧ e.responseScope check_e509b97f3bfb_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e509b97f3bfb_37.branch e = .yes ∧
    e.record check_e509b97f3bfb_37.branch check_e509b97f3bfb_37.response = .yes :=
  documented_iff check_e509b97f3bfb_37 e
example : tests check_e509b97f3bfb_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
