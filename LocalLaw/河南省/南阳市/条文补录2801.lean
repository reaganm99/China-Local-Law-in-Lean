import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生知识宣传教育，
加强工作力度核对
-/
def check_3e99cd823179_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "城市市容和环境卫生知识宣传教育"⟩
theorem rule_3e99cd823179_7 (e : Evidence) :
    review check_3e99cd823179_7 e = .met ↔ fulfilled check_3e99cd823179_7 e :=
  met_iff check_3e99cd823179_7 e
example : tests check_3e99cd823179_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十四条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
组织开展职责核对
-/
def check_8f3d0a0a6e65_34 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会及其办事机构", .combined, "组织开展", "文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_8f3d0a0a6e65_34 (e : Evidence) :
    review check_8f3d0a0a6e65_34 e = .met ↔ fulfilled check_8f3d0a0a6e65_34 e :=
  met_iff check_8f3d0a0a6e65_34 e
example : tests check_8f3d0a0a6e65_34 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当引导月季文化与旅游融合发展，
引导职责核对
-/
def check_16e515d3cf45_27 : Rule := ⟨"市、县（市）、区人民政府", .promotion, "引导", "月季文化与旅游融合发展"⟩
theorem rule_16e515d3cf45_27 (e : Evidence) :
    review check_16e515d3cf45_27 e = .met ↔ fulfilled check_16e515d3cf45_27 e :=
  met_iff check_16e515d3cf45_27 e
example : tests check_16e515d3cf45_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当推进河湖环境综合整治，
推进职责核对
-/
def check_3ecf2e2ebba4_23 : Rule := ⟨"市、县（市）、区人民政府", .promotion, "推进", "河湖环境综合整治"⟩
theorem rule_3ecf2e2ebba4_23 (e : Evidence) :
    review check_3ecf2e2ebba4_23 e = .met ↔ fulfilled check_3ecf2e2ebba4_23 e :=
  met_iff check_3ecf2e2ebba4_23 e
example : tests check_3ecf2e2ebba4_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当推进农村环境综合整治，
推进职责核对
-/
def check_1626f539fee1_24 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "农村环境综合整治"⟩
theorem rule_1626f539fee1_24 (e : Evidence) :
    review check_1626f539fee1_24 e = .met ↔ fulfilled check_1626f539fee1_24 e :=
  met_iff check_1626f539fee1_24 e
example : tests check_1626f539fee1_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当加大科技投入和应用推广力度，
加强工作力度核对
-/
def check_1626f539fee1_46 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "科技投入和应用推广力度"⟩
theorem rule_1626f539fee1_46 (e : Evidence) :
    review check_1626f539fee1_46 e = .met ↔ fulfilled check_1626f539fee1_46 e :=
  met_iff check_1626f539fee1_46 e
example : tests check_1626f539fee1_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
