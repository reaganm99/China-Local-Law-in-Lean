import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_06e405dce61d_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_06e405dce61d_32 (e : Evidence) :
    inspectCase check_06e405dce61d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06e405dce61d_32.situation = .yes ∧ e.responseScope check_06e405dce61d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06e405dce61d_32.branch e = .yes ∧
    e.record check_06e405dce61d_32.branch check_06e405dce61d_32.response = .yes :=
  documented_iff check_06e405dce61d_32 e
example : tests check_06e405dce61d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_f6ee7d367eff_29 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f6ee7d367eff_29 (e : Evidence) :
    inspectCase check_f6ee7d367eff_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6ee7d367eff_29.situation = .yes ∧ e.responseScope check_f6ee7d367eff_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6ee7d367eff_29.branch e = .yes ∧
    e.record check_f6ee7d367eff_29.branch check_f6ee7d367eff_29.response = .yes :=
  documented_iff check_f6ee7d367eff_29 e
example : tests check_f6ee7d367eff_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_f6ee7d367eff_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f6ee7d367eff_31 (e : Evidence) :
    inspectCase check_f6ee7d367eff_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6ee7d367eff_31.situation = .yes ∧ e.responseScope check_f6ee7d367eff_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6ee7d367eff_31.branch e = .yes ∧
    e.record check_f6ee7d367eff_31.branch check_f6ee7d367eff_31.response = .yes :=
  documented_iff check_f6ee7d367eff_31 e
example : tests check_f6ee7d367eff_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
