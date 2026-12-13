import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十九条（节选）　违反本条例规定，未经县级以上人民政府林业主管部门审核同意，擅自改变林地用途的，由县级以上人民政府林业和草原主管部门责令限期恢复原状，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
责令事项及前提核对
-/
def check_97f37fe3d4c7_39 : Rule :=
  ⟨"违反本条例规定，未经县级以上人民政府林业主管部门审核同意，擅自改变林地用途的", "由县级以上人民政府林业和草原主管部门责令限期恢复原状，可以处恢复植被和林业生产条件所需费用三倍以下的罚款", .rectify⟩
theorem rule_97f37fe3d4c7_39 (e : Evidence) :
    inspectCase check_97f37fe3d4c7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97f37fe3d4c7_39.situation = .yes ∧ e.responseScope check_97f37fe3d4c7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97f37fe3d4c7_39.branch e = .yes ∧
    e.record check_97f37fe3d4c7_39.branch check_97f37fe3d4c7_39.response = .yes :=
  documented_iff check_97f37fe3d4c7_39 e
example : tests check_97f37fe3d4c7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、行政法规规定处罚的，依照有关法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_97f37fe3d4c7_47 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规规定处罚的", "依照有关法律、行政法规的规定处罚", .refer⟩
theorem rule_97f37fe3d4c7_47 (e : Evidence) :
    inspectCase check_97f37fe3d4c7_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97f37fe3d4c7_47.situation = .yes ∧ e.responseScope check_97f37fe3d4c7_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97f37fe3d4c7_47.branch e = .yes ∧
    e.record check_97f37fe3d4c7_47.branch check_97f37fe3d4c7_47.response = .yes :=
  documented_iff check_97f37fe3d4c7_47 e
example : tests check_97f37fe3d4c7_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第五十条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_45e070625b82_50 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_45e070625b82_50 (e : Evidence) :
    inspectCase check_45e070625b82_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_45e070625b82_50.situation = .yes ∧ e.responseScope check_45e070625b82_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_45e070625b82_50.branch e = .yes ∧
    e.record check_45e070625b82_50.branch check_45e070625b82_50.response = .yes :=
  documented_iff check_45e070625b82_50 e
example : tests check_45e070625b82_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
