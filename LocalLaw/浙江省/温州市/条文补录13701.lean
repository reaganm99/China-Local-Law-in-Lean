import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第七十条（节选）　物业管理主管部门、街道办事处、乡镇人民政府和其他相关行政管理部门的工作人员违反本条例规定的，依法追究责任。
追责前提及认定核对
-/
def check_a02c5e47175c_70 : Rule :=
  ⟨"物业管理主管部门、街道办事处、乡镇人民政府和其他相关行政管理部门的工作人员违反本条例规定的", "依法追究责任", .liability⟩
theorem rule_a02c5e47175c_70 (e : Evidence) :
    inspectCase check_a02c5e47175c_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a02c5e47175c_70.situation = .yes ∧ e.responseScope check_a02c5e47175c_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a02c5e47175c_70.branch e = .yes ∧
    e.record check_a02c5e47175c_70.branch check_a02c5e47175c_70.response = .yes :=
  documented_iff check_a02c5e47175c_70 e
example : tests check_a02c5e47175c_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第二十七条（节选）　违反本条例第十七条第二款规定，电梯维护保养单位擅自拆除安装在电梯上的部件，或者在电梯中设置或变相设置技术障碍的，由特种设备安全监督管理部门处以一万元以上十万元以下罚款；有违法所得的，没收违法所得。
处罚条件及认定核对
-/
def check_66a98cf0ce13_27 : Rule :=
  ⟨"违反本条例第十七条第二款规定，电梯维护保养单位擅自拆除安装在电梯上的部件，或者在电梯中设置或变相设置技术障碍的", "由特种设备安全监督管理部门处以一万元以上十万元以下罚款", .impose⟩
theorem rule_66a98cf0ce13_27 (e : Evidence) :
    inspectCase check_66a98cf0ce13_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66a98cf0ce13_27.situation = .yes ∧ e.responseScope check_66a98cf0ce13_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66a98cf0ce13_27.branch e = .yes ∧
    e.record check_66a98cf0ce13_27.branch check_66a98cf0ce13_27.response = .yes :=
  documented_iff check_66a98cf0ce13_27 e
example : tests check_66a98cf0ce13_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
