import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十七条（节选）　违反本条例规定，饲养犬只干扰他人正常生活、放任犬只恐吓他人或者驱使犬只伤害他人的，依法予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_0ed234e1bec3_37 : Rule :=
  ⟨"违反本条例规定，饲养犬只干扰他人正常生活、放任犬只恐吓他人或者驱使犬只伤害他人的", "依法予以处罚", .impose⟩
theorem rule_0ed234e1bec3_37 (e : Evidence) :
    inspectCase check_0ed234e1bec3_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ed234e1bec3_37.situation = .yes ∧ e.responseScope check_0ed234e1bec3_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ed234e1bec3_37.branch e = .yes ∧
    e.record check_0ed234e1bec3_37.branch check_0ed234e1bec3_37.response = .yes :=
  documented_iff check_0ed234e1bec3_37 e
example : tests check_0ed234e1bec3_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
