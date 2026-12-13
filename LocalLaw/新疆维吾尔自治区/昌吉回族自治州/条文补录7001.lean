import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十一条（节选）　主席团就议案和有关报告听取各代表团审议意见，进行讨论时，有关机关负责人应当到会，听取意见，回答问题。
事项发生阶段核对
-/
def check_6c7a4130b23d_21 : Rule :=
  ⟨"主席团就议案和有关报告听取各代表团审议意见，进行讨论", .during, "有关机关负责人", .duty, "到会，听取意见，回答问题"⟩
theorem rule_6c7a4130b23d_21 (e : Evidence) :
    (review check_6c7a4130b23d_21 e = .missing ∨ review check_6c7a4130b23d_21 e = .prohibited) ↔
    conflict check_6c7a4130b23d_21 e := conflict_iff check_6c7a4130b23d_21 e
example : tests check_6c7a4130b23d_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十六条（节选）　财政经济委员会进行审查时，有关机关负责人应当到会，听取意见，做出说明。
事项发生阶段核对
-/
def check_6c7a4130b23d_46 : Rule :=
  ⟨"财政经济委员会进行审查", .during, "有关机关负责人", .duty, "到会，听取意见，做出说明"⟩
theorem rule_6c7a4130b23d_46 (e : Evidence) :
    (review check_6c7a4130b23d_46 e = .missing ∨ review check_6c7a4130b23d_46 e = .prohibited) ↔
    conflict check_6c7a4130b23d_46 e := conflict_iff check_6c7a4130b23d_46 e
example : tests check_6c7a4130b23d_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第四十四条（节选）　乡镇企业、乡村公共设施和公益事业建设项目取得乡村建设规划许可证后，在1年内未开工建设、未取得用地审批手续，并且第三人提出同一用地规划许可申请的，规划部门征得国土资源部门同意后，可以依法撤回原乡村建设规划许可证。
事项发生阶段核对
-/
def check_da8b8b846083_44 : Rule :=
  ⟨"乡镇企业、乡村公共设施和公益事业建设项目取得乡村建设规划许可证后，在1年内未开工建设、未取得用地审批手续，并且第三人提出同一用地规划许可申请的，规划部门征得国土资源部门同意", .after, "", .option, "依法撤回原乡村建设规划许可证"⟩
theorem rule_da8b8b846083_44 (e : Evidence) :
    (review check_da8b8b846083_44 e = .missing ∨ review check_da8b8b846083_44 e = .prohibited) ↔
    conflict check_da8b8b846083_44 e := conflict_iff check_da8b8b846083_44 e
example : tests check_da8b8b846083_44 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
