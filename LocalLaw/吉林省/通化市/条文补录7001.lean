import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十五条（节选）　业主拒绝支付物业费，或者不交存专项维修资金，以及实施其他损害业主共同权益行为的，业主大会可以在业主大会议事规则和管理规约中对其共同管理权的行使作出限制性规定。
条件与规范方向核对
-/
def check_60b93c32470a_25 : Rule :=
  ⟨"业主拒绝支付物业费，或者不交存专项维修资金，以及实施其他损害业主共同权益行为", .condition, "业主大会", .option, "在业主大会议事规则和管理规约中对其共同管理权的行使作出限制性规定"⟩
theorem rule_60b93c32470a_25 (e : Evidence) :
    (review check_60b93c32470a_25 e = .missing ∨ review check_60b93c32470a_25 e = .prohibited) ↔
    conflict check_60b93c32470a_25 e := conflict_iff check_60b93c32470a_25 e
example : tests check_60b93c32470a_25 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十八条（节选）　物业服务人退出或者进驻物业服务项目前，应当在物业主管部门和街道办事处、乡镇人民政府监督指导下，与业主、业主委员会（物业管理委员会）对物业共用部位、共用设施设备、相关资料进行移交和接收。
事项发生阶段核对
-/
def check_60b93c32470a_48 : Rule :=
  ⟨"物业服务人退出或者进驻物业服务项目", .before, "", .duty, "在物业主管部门和街道办事处、乡镇人民政府监督指导下，与业主、业主委员会（物业管理委员会）对物业共用部位、共用设施设备、相关资料进行移交和接收"⟩
theorem rule_60b93c32470a_48 (e : Evidence) :
    (review check_60b93c32470a_48 e = .missing ∨ review check_60b93c32470a_48 e = .prohibited) ↔
    conflict check_60b93c32470a_48 e := conflict_iff check_60b93c32470a_48 e
example : tests check_60b93c32470a_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十八条（节选）　已经开垦的，应当退耕，植树种草；
条件与规范方向核对
-/
def check_b376b9c9558a_18 : Rule :=
  ⟨"已经开垦", .condition, "", .duty, "退耕，植树种草"⟩
theorem rule_b376b9c9558a_18 (e : Evidence) :
    (review check_b376b9c9558a_18 e = .missing ∨ review check_b376b9c9558a_18 e = .prohibited) ↔
    conflict check_b376b9c9558a_18 e := conflict_iff check_b376b9c9558a_18 e
example : tests check_b376b9c9558a_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十二条（节选）　在乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当向乡、镇人民政府提出申请，经乡、镇人民政府审查同意后报上一级市、县（市）人民政府城乡规划主管部门核发乡村建设规划许可证。
条件与规范方向核对
-/
def check_b6e1b55a61ba_22 : Rule :=
  ⟨"在乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施、公益事业建设", .condition, "建设单位或者个人", .duty, "向乡、镇人民政府提出申请，经乡、镇人民政府审查同意后报上一级市、县（市）人民政府城乡规划主管部门核发乡村建设规划许可证"⟩
theorem rule_b6e1b55a61ba_22 (e : Evidence) :
    (review check_b6e1b55a61ba_22 e = .missing ∨ review check_b6e1b55a61ba_22 e = .prohibited) ↔
    conflict check_b6e1b55a61ba_22 e := conflict_iff check_b6e1b55a61ba_22 e
example : tests check_b6e1b55a61ba_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
