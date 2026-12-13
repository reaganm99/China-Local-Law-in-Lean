import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第四十五条（节选）　国家机关及其工作人员违反本条例规定，在生活垃圾分类管理工作中玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_df16c6745c49_45 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，在生活垃圾分类管理工作中玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_df16c6745c49_45 (e : Evidence) :
    inspectCase check_df16c6745c49_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df16c6745c49_45.situation = .yes ∧ e.responseScope check_df16c6745c49_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df16c6745c49_45.branch e = .yes ∧
    e.record check_df16c6745c49_45.branch check_df16c6745c49_45.response = .yes :=
  documented_iff check_df16c6745c49_45 e
example : tests check_df16c6745c49_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第三十条（节选）　国家机关及其工作人员在海绵城市建设管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e478f5c14a75_30 : Rule :=
  ⟨"国家机关及其工作人员在海绵城市建设管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e478f5c14a75_30 (e : Evidence) :
    inspectCase check_e478f5c14a75_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e478f5c14a75_30.situation = .yes ∧ e.responseScope check_e478f5c14a75_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e478f5c14a75_30.branch e = .yes ∧
    e.record check_e478f5c14a75_30.branch check_e478f5c14a75_30.response = .yes :=
  documented_iff check_e478f5c14a75_30 e
example : tests check_e478f5c14a75_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
