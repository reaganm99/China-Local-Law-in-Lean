import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十七条（节选）　卫生和计划生育、食品药品监督等行政管理部门的工作人员，不履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，依法给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_4eca6855f486_17 : Rule :=
  ⟨"卫生和计划生育、食品药品监督等行政管理部门的工作人员，不履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_4eca6855f486_17 (e : Evidence) :
    inspectCase check_4eca6855f486_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4eca6855f486_17.situation = .yes ∧ e.responseScope check_4eca6855f486_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4eca6855f486_17.branch e = .yes ∧
    e.record check_4eca6855f486_17.branch check_4eca6855f486_17.response = .yes :=
  documented_iff check_4eca6855f486_17 e
example : tests check_4eca6855f486_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
