import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_c566d4a0ec6d_45 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c566d4a0ec6d_45 (e : Evidence) :
    inspectCase check_c566d4a0ec6d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c566d4a0ec6d_45.situation = .yes ∧ e.responseScope check_c566d4a0ec6d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c566d4a0ec6d_45.branch e = .yes ∧
    e.record check_c566d4a0ec6d_45.branch check_c566d4a0ec6d_45.response = .yes :=
  documented_iff check_c566d4a0ec6d_45 e
example : tests check_c566d4a0ec6d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_4dbf274a3075_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4dbf274a3075_32 (e : Evidence) :
    inspectCase check_4dbf274a3075_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dbf274a3075_32.situation = .yes ∧ e.responseScope check_4dbf274a3075_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dbf274a3075_32.branch e = .yes ∧
    e.record check_4dbf274a3075_32.branch check_4dbf274a3075_32.response = .yes :=
  documented_iff check_4dbf274a3075_32 e
example : tests check_4dbf274a3075_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
