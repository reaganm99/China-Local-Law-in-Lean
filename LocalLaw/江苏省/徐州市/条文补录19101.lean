import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_80715d826da0_79 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_80715d826da0_79 (e : Evidence) :
    inspectCase check_80715d826da0_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80715d826da0_79.situation = .yes ∧ e.responseScope check_80715d826da0_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80715d826da0_79.branch e = .yes ∧
    e.record check_80715d826da0_79.branch check_80715d826da0_79.response = .yes :=
  documented_iff check_80715d826da0_79 e
example : tests check_80715d826da0_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_5990905d99be_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5990905d99be_33 (e : Evidence) :
    inspectCase check_5990905d99be_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5990905d99be_33.situation = .yes ∧ e.responseScope check_5990905d99be_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5990905d99be_33.branch e = .yes ∧
    e.record check_5990905d99be_33.branch check_5990905d99be_33.response = .yes :=
  documented_iff check_5990905d99be_33 e
example : tests check_5990905d99be_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
