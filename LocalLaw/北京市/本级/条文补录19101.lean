import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_114fb6490470_40 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_114fb6490470_40 (e : Evidence) :
    inspectCase check_114fb6490470_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_114fb6490470_40.situation = .yes ∧ e.responseScope check_114fb6490470_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_114fb6490470_40.branch e = .yes ∧
    e.record check_114fb6490470_40.branch check_114fb6490470_40.response = .yes :=
  documented_iff check_114fb6490470_40 e
example : tests check_114fb6490470_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第六十条（节选）　构成犯罪的，依法追究相关人员的刑事责任。
构成犯罪后依法追究的记录
-/
def check_d0d3c410d074_60 : Rule :=
  ⟨"构成犯罪的", "依法追究相关人员的刑事责任", .liability⟩
theorem rule_d0d3c410d074_60 (e : Evidence) :
    inspectCase check_d0d3c410d074_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0d3c410d074_60.situation = .yes ∧ e.responseScope check_d0d3c410d074_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0d3c410d074_60.branch e = .yes ∧
    e.record check_d0d3c410d074_60.branch check_d0d3c410d074_60.response = .yes :=
  documented_iff check_d0d3c410d074_60 e
example : tests check_d0d3c410d074_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
