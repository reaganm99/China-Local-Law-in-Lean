import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8d26e9c8970b_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8d26e9c8970b_22 (e : Evidence) :
    review check_8d26e9c8970b_22 e = .met ↔ fulfilled check_8d26e9c8970b_22 e :=
  met_iff check_8d26e9c8970b_22 e
example : tests check_8d26e9c8970b_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十四条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8d26e9c8970b_34 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8d26e9c8970b_34 (e : Evidence) :
    review check_8d26e9c8970b_34 e = .met ↔ fulfilled check_8d26e9c8970b_34 e :=
  met_iff check_8d26e9c8970b_34 e
example : tests check_8d26e9c8970b_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第四十一条（节选）　应当邀请有关的人民代表大会代表和基层立法联系点相关人员列席会议，
邀请职责核对
-/
def check_8d26e9c8970b_41 : Rule := ⟨"", .procedure, "邀请", "有关的人民代表大会代表和基层立法联系点相关人员列席会议"⟩
theorem rule_8d26e9c8970b_41 (e : Evidence) :
    review check_8d26e9c8970b_41 e = .met ↔ fulfilled check_8d26e9c8970b_41 e :=
  met_iff check_8d26e9c8970b_41 e
example : tests check_8d26e9c8970b_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第四十五条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_8d26e9c8970b_45 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8d26e9c8970b_45 (e : Evidence) :
    review check_8d26e9c8970b_45 e = .met ↔ fulfilled check_8d26e9c8970b_45 e :=
  met_iff check_8d26e9c8970b_45 e
example : tests check_8d26e9c8970b_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当加强养老服务公益宣传。
加强工作力度核对
-/
def check_2fd93f15a258_7 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "养老服务公益宣传"⟩
theorem rule_2fd93f15a258_7 (e : Evidence) :
    review check_2fd93f15a258_7 e = .met ↔ fulfilled check_2fd93f15a258_7 e :=
  met_iff check_2fd93f15a258_7 e
example : tests check_2fd93f15a258_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十条（节选）　市、县（市）人民政府应当督促有关部门依法履行城市公共交通安全监督管理职责，
督促职责核对
-/
def check_828faf43a59b_30 : Rule := ⟨"市、县（市）人民政府", .procedure, "督促", "有关部门依法履行城市公共交通安全监督管理职责"⟩
theorem rule_828faf43a59b_30 (e : Evidence) :
    review check_828faf43a59b_30 e = .met ↔ fulfilled check_828faf43a59b_30 e :=
  met_iff check_828faf43a59b_30 e
example : tests check_828faf43a59b_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第八条（节选）　行业协会和合作社应当加强行业自律和诚信建设，
加强工作力度核对
-/
def check_6d3924ce6023_8 : Rule := ⟨"行业协会和合作社", .strengthen, "加强", "行业自律和诚信建设"⟩
theorem rule_6d3924ce6023_8 (e : Evidence) :
    review check_6d3924ce6023_8 e = .met ↔ fulfilled check_6d3924ce6023_8 e :=
  met_iff check_6d3924ce6023_8 e
example : tests check_6d3924ce6023_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十一条（节选）　畜禽养殖污染防治规划应当统筹考虑畜禽养殖生产布局，
统筹职责核对
-/
def check_6d3924ce6023_11 : Rule := ⟨"畜禽养殖污染防治规划", .coordination, "统筹", "考虑畜禽养殖生产布局"⟩
theorem rule_6d3924ce6023_11 (e : Evidence) :
    review check_6d3924ce6023_11 e = .met ↔ fulfilled check_6d3924ce6023_11 e :=
  met_iff check_6d3924ce6023_11 e
example : tests check_6d3924ce6023_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十二条（节选）　市和县（市、区）人民政府应当统筹安排种养循环发展空间，
统筹职责核对
-/
def check_6d3924ce6023_22 : Rule := ⟨"市和县（市、区）人民政府", .coordination, "统筹", "安排种养循环发展空间"⟩
theorem rule_6d3924ce6023_22 (e : Evidence) :
    review check_6d3924ce6023_22 e = .met ↔ fulfilled check_6d3924ce6023_22 e :=
  met_iff check_6d3924ce6023_22 e
example : tests check_6d3924ce6023_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第九条（节选）　市、县(市、区)、乡(镇)人民政府、有关部门和新闻媒体应当加强城乡规划法律、法规和违法建设治理的宣传。
加强工作力度核对
-/
def check_3d4d48a10e05_9 : Rule := ⟨"市、县(市、区)、乡(镇)人民政府、有关部门和新闻媒体", .strengthen, "加强", "城乡规划法律、法规和违法建设治理的宣传"⟩
theorem rule_3d4d48a10e05_9 (e : Evidence) :
    review check_3d4d48a10e05_9 e = .met ↔ fulfilled check_3d4d48a10e05_9 e :=
  met_iff check_3d4d48a10e05_9 e
example : tests check_3d4d48a10e05_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
