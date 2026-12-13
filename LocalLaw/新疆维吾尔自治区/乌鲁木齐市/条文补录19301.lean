import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第三十三条（节选）　违反本条例规定，应当受到行政处罚的其他行为，由有关行政部门依法予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_4dbf274a3075_33 : Rule :=
  ⟨"违反本条例规定", "应当受到行政处罚的其他行为，由有关行政部门依法予以处罚", .impose⟩
theorem rule_4dbf274a3075_33 (e : Evidence) :
    inspectCase check_4dbf274a3075_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dbf274a3075_33.situation = .yes ∧ e.responseScope check_4dbf274a3075_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dbf274a3075_33.branch e = .yes ∧
    e.record check_4dbf274a3075_33.branch check_4dbf274a3075_33.response = .yes :=
  documented_iff check_4dbf274a3075_33 e
example : tests check_4dbf274a3075_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
