import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十八条（节选）　违反本条例第十三条第二款规定，施工单位在施工中偷工减料的，使用不合格的建筑材料、建筑构配件和设备的，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_25738959af5e_28 : Rule :=
  ⟨"违反本条例第十三条第二款规定，施工单位在施工中偷工减料的，使用不合格的建筑材料、建筑构配件和设备的，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的", "责令改正，处工程合同价款百分之二以上百分之四以下的罚款", .impose⟩
theorem rule_25738959af5e_28 (e : Evidence) :
    inspectCase check_25738959af5e_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25738959af5e_28.situation = .yes ∧ e.responseScope check_25738959af5e_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25738959af5e_28.branch e = .yes ∧
    e.record check_25738959af5e_28.branch check_25738959af5e_28.response = .yes :=
  documented_iff check_25738959af5e_28 e
example : tests check_25738959af5e_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
