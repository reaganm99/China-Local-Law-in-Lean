import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第二十二条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_7444f6a4f3d9_22 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_7444f6a4f3d9_22 (e : Evidence) :
    inspectCase check_7444f6a4f3d9_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7444f6a4f3d9_22.situation = .yes ∧ e.responseScope check_7444f6a4f3d9_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7444f6a4f3d9_22.branch e = .yes ∧
    e.record check_7444f6a4f3d9_22.branch check_7444f6a4f3d9_22.response = .yes :=
  documented_iff check_7444f6a4f3d9_22 e
example : tests check_7444f6a4f3d9_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第二十三条（节选）　各级人民政府及其有关部门在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处理依据转引核对
-/
def check_7444f6a4f3d9_23 : Rule :=
  ⟨"各级人民政府及其有关部门在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的", "依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .refer⟩
theorem rule_7444f6a4f3d9_23 (e : Evidence) :
    inspectCase check_7444f6a4f3d9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7444f6a4f3d9_23.situation = .yes ∧ e.responseScope check_7444f6a4f3d9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7444f6a4f3d9_23.branch e = .yes ∧
    e.record check_7444f6a4f3d9_23.branch check_7444f6a4f3d9_23.response = .yes :=
  documented_iff check_7444f6a4f3d9_23 e
example : tests check_7444f6a4f3d9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
