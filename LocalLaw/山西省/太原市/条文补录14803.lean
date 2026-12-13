import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十五条（节选）　市、县（市、区）人民政府文物主管部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d61fdf7a08d0_35 : Rule :=
  ⟨"市、县（市、区）人民政府文物主管部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d61fdf7a08d0_35 (e : Evidence) :
    inspectCase check_d61fdf7a08d0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d61fdf7a08d0_35.situation = .yes ∧ e.responseScope check_d61fdf7a08d0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d61fdf7a08d0_35.branch e = .yes ∧
    e.record check_d61fdf7a08d0_35.branch check_d61fdf7a08d0_35.response = .yes :=
  documented_iff check_d61fdf7a08d0_35 e
example : tests check_d61fdf7a08d0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第四十四条（节选）　政府工作部门及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d817394c7037_44 : Rule :=
  ⟨"政府工作部门及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_d817394c7037_44 (e : Evidence) :
    inspectCase check_d817394c7037_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d817394c7037_44.situation = .yes ∧ e.responseScope check_d817394c7037_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d817394c7037_44.branch e = .yes ∧
    e.record check_d817394c7037_44.branch check_d817394c7037_44.response = .yes :=
  documented_iff check_d817394c7037_44 e
example : tests check_d817394c7037_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
