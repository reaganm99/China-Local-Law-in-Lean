import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第四十九条（节选）　行政机关及其工作人员未按照本条例规定履行工作职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_285f6b16bec4_49 : Rule :=
  ⟨"行政机关及其工作人员未按照本条例规定履行工作职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_285f6b16bec4_49 (e : Evidence) :
    inspectCase check_285f6b16bec4_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_285f6b16bec4_49.situation = .yes ∧ e.responseScope check_285f6b16bec4_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_285f6b16bec4_49.branch e = .yes ∧
    e.record check_285f6b16bec4_49.branch check_285f6b16bec4_49.response = .yes :=
  documented_iff check_285f6b16bec4_49 e
example : tests check_285f6b16bec4_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第四十一条（节选）　各级人民政府、有关管理部门及其工作人员违反本条例规定有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e20c5a812fd7_41 : Rule :=
  ⟨"各级人民政府、有关管理部门及其工作人员违反本条例规定有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e20c5a812fd7_41 (e : Evidence) :
    inspectCase check_e20c5a812fd7_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e20c5a812fd7_41.situation = .yes ∧ e.responseScope check_e20c5a812fd7_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e20c5a812fd7_41.branch e = .yes ∧
    e.record check_e20c5a812fd7_41.branch check_e20c5a812fd7_41.response = .yes :=
  documented_iff check_e20c5a812fd7_41 e
example : tests check_e20c5a812fd7_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第三十三条（节选）　国家机关及其工作人员在海绵城市建设管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_71817b51683f_33 : Rule :=
  ⟨"国家机关及其工作人员在海绵城市建设管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_71817b51683f_33 (e : Evidence) :
    inspectCase check_71817b51683f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_71817b51683f_33.situation = .yes ∧ e.responseScope check_71817b51683f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_71817b51683f_33.branch e = .yes ∧
    e.record check_71817b51683f_33.branch check_71817b51683f_33.response = .yes :=
  documented_iff check_71817b51683f_33 e
example : tests check_71817b51683f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
