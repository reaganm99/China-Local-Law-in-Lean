import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十三条（节选）　违反本条例第十六条第二项至第四项规定之一的，由市、县（区）林业、茶叶管理机构、国土资源等行政部门依照有关法律、法规规定处罚。
处罚条件及认定核对
-/
def check_b9e8f28ef4ae_23 : Rule :=
  ⟨"违反本条例第十六条第二项至第四项规定之一的", "由市、县（区）林业、茶叶管理机构、国土资源等行政部门依照有关法律、法规规定处罚", .impose⟩
theorem rule_b9e8f28ef4ae_23 (e : Evidence) :
    inspectCase check_b9e8f28ef4ae_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9e8f28ef4ae_23.situation = .yes ∧ e.responseScope check_b9e8f28ef4ae_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9e8f28ef4ae_23.branch e = .yes ∧
    e.record check_b9e8f28ef4ae_23.branch check_b9e8f28ef4ae_23.response = .yes :=
  documented_iff check_b9e8f28ef4ae_23 e
example : tests check_b9e8f28ef4ae_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十六条（节选）　违反本条例规定对古茶树造成危害的其他行为，依照有关法律、法规规定给予处罚。
处理依据转引核对
-/
def check_b9e8f28ef4ae_26 : Rule :=
  ⟨"违反本条例规定对古茶树造成危害的其他行为", "依照有关法律、法规规定给予处罚", .refer⟩
theorem rule_b9e8f28ef4ae_26 (e : Evidence) :
    inspectCase check_b9e8f28ef4ae_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9e8f28ef4ae_26.situation = .yes ∧ e.responseScope check_b9e8f28ef4ae_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9e8f28ef4ae_26.branch e = .yes ∧
    e.record check_b9e8f28ef4ae_26.branch check_b9e8f28ef4ae_26.response = .yes :=
  documented_iff check_b9e8f28ef4ae_26 e
example : tests check_b9e8f28ef4ae_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
