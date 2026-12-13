import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十九条（节选）　各级财政部门、农业综合开发机构和其他部门的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_214e34e24580_19 : Rule :=
  ⟨"各级财政部门、农业综合开发机构和其他部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_214e34e24580_19 (e : Evidence) :
    inspectCase check_214e34e24580_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_214e34e24580_19.situation = .yes ∧ e.responseScope check_214e34e24580_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_214e34e24580_19.branch e = .yes ∧
    e.record check_214e34e24580_19.branch check_214e34e24580_19.response = .yes :=
  documented_iff check_214e34e24580_19 e
example : tests check_214e34e24580_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第二十八条（节选）　情节严重构成犯罪的，依法追究其刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_6c90f1998add_28 : Rule :=
  ⟨"情节严重构成犯罪的", "依法追究其刑事责任", .liability⟩
theorem rule_6c90f1998add_28 (e : Evidence) :
    inspectCase check_6c90f1998add_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c90f1998add_28.situation = .yes ∧ e.responseScope check_6c90f1998add_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c90f1998add_28.branch e = .yes ∧
    e.record check_6c90f1998add_28.branch check_6c90f1998add_28.response = .yes :=
  documented_iff check_6c90f1998add_28 e
example : tests check_6c90f1998add_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
