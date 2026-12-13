import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十五条（节选）　违反本条例第二十条规定，未按照相关规定填写并运行接收、转运及处置联单的，对接收单位由港口行政主管部门处二万元以上十万元以下罚款，对水路和道路运输单位分别由港口行政主管部门、交通运输行政主管部门处二万元以上十万元以下罚款，对处置单位由生态环境行政主管部门或者城市管理部门处二万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_490b523c692c_35 : Rule :=
  ⟨"违反本条例第二十条规定，未按照相关规定填写并运行接收、转运及处置联单的", "对接收单位由港口行政主管部门处二万元以上十万元以下罚款，对水路和道路运输单位分别由港口行政主管部门、交通运输行政主管部门处二万元以上十万元以下罚款，对处置单位由生态环境行政主管部门或者城市管理部门处二万元以上十万元以下罚款", .impose⟩
theorem rule_490b523c692c_35 (e : Evidence) :
    inspectCase check_490b523c692c_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_490b523c692c_35.situation = .yes ∧ e.responseScope check_490b523c692c_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_490b523c692c_35.branch e = .yes ∧
    e.record check_490b523c692c_35.branch check_490b523c692c_35.response = .yes :=
  documented_iff check_490b523c692c_35 e
example : tests check_490b523c692c_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第六十六条（节选）　物业管理行政主管部门、街道办事处、乡（镇）人民政府、相关行政主管部门的工作人员在物业管理监督活动中未按照规定履行物业监督管理职责的，依法追究相关责任。
追责前提及认定核对
-/
def check_74c4a0b62f43_66 : Rule :=
  ⟨"物业管理行政主管部门、街道办事处、乡（镇）人民政府、相关行政主管部门的工作人员在物业管理监督活动中未按照规定履行物业监督管理职责的", "依法追究相关责任", .liability⟩
theorem rule_74c4a0b62f43_66 (e : Evidence) :
    inspectCase check_74c4a0b62f43_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74c4a0b62f43_66.situation = .yes ∧ e.responseScope check_74c4a0b62f43_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74c4a0b62f43_66.branch e = .yes ∧
    e.record check_74c4a0b62f43_66.branch check_74c4a0b62f43_66.response = .yes :=
  documented_iff check_74c4a0b62f43_66 e
example : tests check_74c4a0b62f43_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
