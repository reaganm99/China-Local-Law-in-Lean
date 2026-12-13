import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_594403bd1123_35 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_594403bd1123_35 (e : Evidence) :
    inspectCase check_594403bd1123_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_594403bd1123_35.situation = .yes ∧ e.responseScope check_594403bd1123_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_594403bd1123_35.branch e = .yes ∧
    e.record check_594403bd1123_35.branch check_594403bd1123_35.response = .yes :=
  documented_iff check_594403bd1123_35 e
example : tests check_594403bd1123_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_5d437548f3d9_23 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5d437548f3d9_23 (e : Evidence) :
    inspectCase check_5d437548f3d9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d437548f3d9_23.situation = .yes ∧ e.responseScope check_5d437548f3d9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d437548f3d9_23.branch e = .yes ∧
    e.record check_5d437548f3d9_23.branch check_5d437548f3d9_23.response = .yes :=
  documented_iff check_5d437548f3d9_23 e
example : tests check_5d437548f3d9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
