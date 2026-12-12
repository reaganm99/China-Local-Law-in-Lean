import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c0867edde735_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c0867edde735_20 (e : Evidence) :
    review check_c0867edde735_20 e = .met ↔ fulfilled check_c0867edde735_20 e :=
  met_iff check_c0867edde735_20 e
example : tests check_c0867edde735_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c0867edde735_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c0867edde735_35 (e : Evidence) :
    review check_c0867edde735_35 e = .met ↔ fulfilled check_c0867edde735_35 e :=
  met_iff check_c0867edde735_35 e
example : tests check_c0867edde735_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当加强养老服务宣传，
加强工作力度核对
-/
def check_0acd04453aeb_8 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "养老服务宣传"⟩
theorem rule_0acd04453aeb_8 (e : Evidence) :
    review check_0acd04453aeb_8 e = .met ↔ fulfilled check_0acd04453aeb_8 e :=
  met_iff check_0acd04453aeb_8 e
example : tests check_0acd04453aeb_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十三条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强农村养老服务设施建设，
加强工作力度核对
-/
def check_0acd04453aeb_13 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .strengthen, "加强", "农村养老服务设施建设"⟩
theorem rule_0acd04453aeb_13 (e : Evidence) :
    review check_0acd04453aeb_13 e = .met ↔ fulfilled check_0acd04453aeb_13 e :=
  met_iff check_0acd04453aeb_13 e
example : tests check_0acd04453aeb_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十一条（节选）　实施备案的民政部门应当督促养老机构落实安置方案，
督促职责核对
-/
def check_0acd04453aeb_31 : Rule := ⟨"实施备案的民政部门", .procedure, "督促", "养老机构落实安置方案"⟩
theorem rule_0acd04453aeb_31 (e : Evidence) :
    review check_0acd04453aeb_31 e = .met ↔ fulfilled check_0acd04453aeb_31 e :=
  met_iff check_0acd04453aeb_31 e
example : tests check_0acd04453aeb_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十四条（节选）　市、县（市、区）精神文明建设指导委员会工作机构应当加强新时代文明实践阵地建设，
加强工作力度核对
-/
def check_dadf61f4a22f_24 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会工作机构", .strengthen, "加强", "新时代文明实践阵地建设"⟩
theorem rule_dadf61f4a22f_24 (e : Evidence) :
    review check_dadf61f4a22f_24 e = .met ↔ fulfilled check_dadf61f4a22f_24 e :=
  met_iff check_dadf61f4a22f_24 e
example : tests check_dadf61f4a22f_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
