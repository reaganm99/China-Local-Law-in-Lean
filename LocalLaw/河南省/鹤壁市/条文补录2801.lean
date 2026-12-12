import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十五条（节选）　市、县（区）人民政府应当鼓励支持农业灌溉优先使用地表水，
鼓励职责核对
-/
def check_dbaa281283b3_15 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "支持农业灌溉优先使用地表水"⟩
theorem rule_dbaa281283b3_15 (e : Evidence) :
    review check_dbaa281283b3_15 e = .met ↔ fulfilled check_dbaa281283b3_15 e :=
  met_iff check_dbaa281283b3_15 e
example : tests check_dbaa281283b3_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5839faa4836e_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5839faa4836e_29 (e : Evidence) :
    review check_5839faa4836e_29 e = .met ↔ fulfilled check_5839faa4836e_29 e :=
  met_iff check_5839faa4836e_29 e
example : tests check_5839faa4836e_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十九条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5839faa4836e_39 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5839faa4836e_39 (e : Evidence) :
    review check_5839faa4836e_39 e = .met ↔ fulfilled check_5839faa4836e_39 e :=
  met_iff check_5839faa4836e_39 e
example : tests check_5839faa4836e_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十一条（节选）　市、县、区人民政府应当推进公共服务场所和已建成住宅区的公共出入口、坡道、走道楼梯、厕所等公共服务设施的适老化无障碍改造；
推进职责核对
-/
def check_cf4b205d10d3_11 : Rule := ⟨"市、县、区人民政府", .promotion, "推进", "公共服务场所和已建成住宅区的公共出入口、坡道、走道楼梯、厕所等公共服务设施的适老化无障碍改造"⟩
theorem rule_cf4b205d10d3_11 (e : Evidence) :
    review check_cf4b205d10d3_11 e = .met ↔ fulfilled check_cf4b205d10d3_11 e :=
  met_iff check_cf4b205d10d3_11 e
example : tests check_cf4b205d10d3_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十九条（节选）　海绵城市建设应当统筹发挥自然生态功能和人工干预功能，
统筹职责核对
-/
def check_815670e9a2aa_29 : Rule := ⟨"海绵城市建设", .coordination, "统筹", "发挥自然生态功能和人工干预功能"⟩
theorem rule_815670e9a2aa_29 (e : Evidence) :
    review check_815670e9a2aa_29 e = .met ↔ fulfilled check_815670e9a2aa_29 e :=
  met_iff check_815670e9a2aa_29 e
example : tests check_815670e9a2aa_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第六条（节选）　行业协会、商会等应当加强行业自律，
加强工作力度核对
-/
def check_ca5b4197d59e_6 : Rule := ⟨"行业协会、商会等", .strengthen, "加强", "行业自律"⟩
theorem rule_ca5b4197d59e_6 (e : Evidence) :
    review check_ca5b4197d59e_6 e = .met ↔ fulfilled check_ca5b4197d59e_6 e :=
  met_iff check_ca5b4197d59e_6 e
example : tests check_ca5b4197d59e_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十五条（节选）　市、县、区人民政府及其有关部门应当强化政策沟通和预期引导，
加强工作力度核对
-/
def check_ca5b4197d59e_15 : Rule := ⟨"市、县、区人民政府及其有关部门", .strengthen, "强化", "政策沟通和预期引导"⟩
theorem rule_ca5b4197d59e_15 (e : Evidence) :
    review check_ca5b4197d59e_15 e = .met ↔ fulfilled check_ca5b4197d59e_15 e :=
  met_iff check_ca5b4197d59e_15 e
example : tests check_ca5b4197d59e_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第二十七条（节选）　浚县人民政府应当统筹浚县古城的经营业态，
统筹职责核对
-/
def check_a41118621cb2_27 : Rule := ⟨"浚县人民政府", .coordination, "统筹", "浚县古城的经营业态"⟩
theorem rule_a41118621cb2_27 (e : Evidence) :
    review check_a41118621cb2_27 e = .met ↔ fulfilled check_a41118621cb2_27 e :=
  met_iff check_a41118621cb2_27 e
example : tests check_a41118621cb2_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
