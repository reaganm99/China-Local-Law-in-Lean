import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第八条（节选）　报刊、广播、电视、网络等大众传播媒介应当加强依法养犬、文明养犬和狂犬病防治的公益宣传。
加强工作力度核对
-/
def check_87a1d7fc743c_8 : Rule := ⟨"报刊、广播、电视、网络等大众传播媒介", .strengthen, "加强", "依法养犬、文明养犬和狂犬病防治的公益宣传"⟩
theorem rule_87a1d7fc743c_8 (e : Evidence) :
    review check_87a1d7fc743c_8 e = .met ↔ fulfilled check_87a1d7fc743c_8 e :=
  met_iff check_87a1d7fc743c_8 e
example : tests check_87a1d7fc743c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第十条（节选）　市、县人民政府及其文物、广播电视、教育等部门以及报刊、广播、电视、网络等媒体应当加强宣传教育，
加强工作力度核对
-/
def check_8db319d20e08_10 : Rule := ⟨"市、县人民政府及其文物、广播电视、教育等部门以及报刊、广播、电视、网络等媒体", .strengthen, "加强", "宣传教育"⟩
theorem rule_8db319d20e08_10 (e : Evidence) :
    review check_8db319d20e08_10 e = .met ↔ fulfilled check_8db319d20e08_10 e :=
  met_iff check_8db319d20e08_10 e
example : tests check_8db319d20e08_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第六条（节选）　市、区人民政府应当组织开展全民义务植树活动和群众性绿化工作。
组织开展职责核对
-/
def check_5beb8b9688e2_6 : Rule := ⟨"市、区人民政府", .combined, "组织开展", "全民义务植树活动和群众性绿化工作"⟩
theorem rule_5beb8b9688e2_6 (e : Evidence) :
    review check_5beb8b9688e2_6 e = .met ↔ fulfilled check_5beb8b9688e2_6 e :=
  met_iff check_5beb8b9688e2_6 e
example : tests check_5beb8b9688e2_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十三条（节选）　市人民政府应当组织城乡规划、文物等行政主管部门编制海丝史迹保护规划，
组织职责核对
-/
def check_cdb6d0aa831b_13 : Rule := ⟨"市人民政府", .coordination, "组织", "城乡规划、文物等行政主管部门编制海丝史迹保护规划"⟩
theorem rule_cdb6d0aa831b_13 (e : Evidence) :
    review check_cdb6d0aa831b_13 e = .met ↔ fulfilled check_cdb6d0aa831b_13 e :=
  met_iff check_cdb6d0aa831b_13 e
example : tests check_cdb6d0aa831b_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十二条（节选）　专门委员会审议法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_321b9ca12ad7_22 : Rule := ⟨"专门委员会审议法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_321b9ca12ad7_22 (e : Evidence) :
    review check_321b9ca12ad7_22 e = .met ↔ fulfilled check_321b9ca12ad7_22 e :=
  met_iff check_321b9ca12ad7_22 e
example : tests check_321b9ca12ad7_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_321b9ca12ad7_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_321b9ca12ad7_25 (e : Evidence) :
    review check_321b9ca12ad7_25 e = .met ↔ fulfilled check_321b9ca12ad7_25 e :=
  met_iff check_321b9ca12ad7_25 e
example : tests check_321b9ca12ad7_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十二条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_321b9ca12ad7_42 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_321b9ca12ad7_42 (e : Evidence) :
    review check_321b9ca12ad7_42 e = .met ↔ fulfilled check_321b9ca12ad7_42 e :=
  met_iff check_321b9ca12ad7_42 e
example : tests check_321b9ca12ad7_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十条（节选）　市、县（区）人民政府应当推动非物质文化遗产与旅游融合发展，
推动职责核对
-/
def check_167d3175d0d2_20 : Rule := ⟨"市、县（区）人民政府", .promotion, "推动", "非物质文化遗产与旅游融合发展"⟩
theorem rule_167d3175d0d2_20 (e : Evidence) :
    review check_167d3175d0d2_20 e = .met ↔ fulfilled check_167d3175d0d2_20 e :=
  met_iff check_167d3175d0d2_20 e
example : tests check_167d3175d0d2_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强非物质文化遗产保护人才队伍建设，
加强工作力度核对
-/
def check_167d3175d0d2_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "非物质文化遗产保护人才队伍建设"⟩
theorem rule_167d3175d0d2_23 (e : Evidence) :
    review check_167d3175d0d2_23 e = .met ↔ fulfilled check_167d3175d0d2_23 e :=
  met_iff check_167d3175d0d2_23 e
example : tests check_167d3175d0d2_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
