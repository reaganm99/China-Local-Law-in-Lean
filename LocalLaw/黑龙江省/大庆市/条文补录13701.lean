import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十六条（节选）　企业事业单位有本条例规定的违法情形，其负有责任的领导人员和直接责任人员属于公职人员的，依法给予处分。
处分对象及认定核对
-/
def check_f29a83a2fd30_36 : Rule :=
  ⟨"企业事业单位有本条例规定的违法情形，其负有责任的领导人员和直接责任人员属于公职人员的", "依法给予处分", .discipline⟩
theorem rule_f29a83a2fd30_36 (e : Evidence) :
    inspectCase check_f29a83a2fd30_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f29a83a2fd30_36.situation = .yes ∧ e.responseScope check_f29a83a2fd30_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f29a83a2fd30_36.branch e = .yes ∧
    e.record check_f29a83a2fd30_36.branch check_f29a83a2fd30_36.response = .yes :=
  documented_iff check_f29a83a2fd30_36 e
example : tests check_f29a83a2fd30_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第三十四条（节选）　国家机关及其工作人员在海绵城市建设管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_bf5663d9e07e_34 : Rule :=
  ⟨"国家机关及其工作人员在海绵城市建设管理工作中玩忽职守、滥用职权、徇私舞弊的", "由有权机关依法追究责任", .liability⟩
theorem rule_bf5663d9e07e_34 (e : Evidence) :
    inspectCase check_bf5663d9e07e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf5663d9e07e_34.situation = .yes ∧ e.responseScope check_bf5663d9e07e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf5663d9e07e_34.branch e = .yes ∧
    e.record check_bf5663d9e07e_34.branch check_bf5663d9e07e_34.response = .yes :=
  documented_iff check_bf5663d9e07e_34 e
example : tests check_bf5663d9e07e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第七十三条（节选）　国家机关及其工作人员在物业管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_cbae8a51b995_73 : Rule :=
  ⟨"国家机关及其工作人员在物业管理工作中玩忽职守、滥用职权、徇私舞弊的", "由有权机关依法追究责任", .liability⟩
theorem rule_cbae8a51b995_73 (e : Evidence) :
    inspectCase check_cbae8a51b995_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbae8a51b995_73.situation = .yes ∧ e.responseScope check_cbae8a51b995_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbae8a51b995_73.branch e = .yes ∧
    e.record check_cbae8a51b995_73.branch check_cbae8a51b995_73.response = .yes :=
  documented_iff check_cbae8a51b995_73 e
example : tests check_cbae8a51b995_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
