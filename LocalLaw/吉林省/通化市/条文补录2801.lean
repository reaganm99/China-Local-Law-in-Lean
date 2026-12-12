import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第七条（节选）　水源周边村民委员会应当协助各级人民政府依法做好水源保护的相关工作。
协助职责核对
-/
def check_b376b9c9558a_7 : Rule := ⟨"水源周边村民委员会", .assistance, "协助", "各级人民政府依法做好水源保护的相关工作"⟩
theorem rule_b376b9c9558a_7 (e : Evidence) :
    review check_b376b9c9558a_7 e = .met ↔ fulfilled check_b376b9c9558a_7 e :=
  met_iff check_b376b9c9558a_7 e
example : tests check_b376b9c9558a_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十条（节选）　市、县、区人民政府及其有关部门、可能发生水污染事故的企业事业单位，应当组织编制水源污染事故应急预案，
组织职责核对
-/
def check_b376b9c9558a_30 : Rule := ⟨"市、县、区人民政府及其有关部门、可能发生水污染事故的企业事业单位，", .coordination, "组织", "编制水源污染事故应急预案"⟩
theorem rule_b376b9c9558a_30 (e : Evidence) :
    review check_b376b9c9558a_30 e = .met ↔ fulfilled check_b376b9c9558a_30 e :=
  met_iff check_b376b9c9558a_30 e
example : tests check_b376b9c9558a_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1eeca84e8c15_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1eeca84e8c15_23 (e : Evidence) :
    review check_1eeca84e8c15_23 e = .met ↔ fulfilled check_1eeca84e8c15_23 e :=
  met_iff check_1eeca84e8c15_23 e
example : tests check_1eeca84e8c15_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的省、市人民代表大会代表列席会议，
邀请职责核对
-/
def check_1eeca84e8c15_34 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的省、市人民代表大会代表列席会议"⟩
theorem rule_1eeca84e8c15_34 (e : Evidence) :
    review check_1eeca84e8c15_34 e = .met ↔ fulfilled check_1eeca84e8c15_34 e :=
  met_iff check_1eeca84e8c15_34 e
example : tests check_1eeca84e8c15_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十二条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1eeca84e8c15_42 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1eeca84e8c15_42 (e : Evidence) :
    review check_1eeca84e8c15_42 e = .met ↔ fulfilled check_1eeca84e8c15_42 e :=
  met_iff check_1eeca84e8c15_42 e
example : tests check_1eeca84e8c15_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三十条（节选）　市、县两级人民政府应当统筹规划浑江流域生态保护与修复，
统筹职责核对
-/
def check_8f5c0d76b74b_30 : Rule := ⟨"市、县两级人民政府", .coordination, "统筹", "规划浑江流域生态保护与修复"⟩
theorem rule_8f5c0d76b74b_30 (e : Evidence) :
    review check_8f5c0d76b74b_30 e = .met ↔ fulfilled check_8f5c0d76b74b_30 e :=
  met_iff check_8f5c0d76b74b_30 e
example : tests check_8f5c0d76b74b_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十七条（节选）　县（市、区）人民政府应当强化对网格长、网格员、楼栋长、单元长工作的激励和保障，
加强工作力度核对
-/
def check_4c18786bd49a_17 : Rule := ⟨"县（市、区）人民政府", .strengthen, "强化", "对网格长、网格员、楼栋长、单元长工作的激励和保障"⟩
theorem rule_4c18786bd49a_17 (e : Evidence) :
    review check_4c18786bd49a_17 e = .met ↔ fulfilled check_4c18786bd49a_17 e :=
  met_iff check_4c18786bd49a_17 e
example : tests check_4c18786bd49a_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十条（节选）　县（市、区）人民政府及街道办事处应当指导社区健全完善矛盾纠纷多元化解和心理疏导服务机制，
指导职责核对
-/
def check_4c18786bd49a_20 : Rule := ⟨"县（市、区）人民政府及街道办事处", .assistance, "指导", "社区健全完善矛盾纠纷多元化解和心理疏导服务机制"⟩
theorem rule_4c18786bd49a_20 (e : Evidence) :
    review check_4c18786bd49a_20 e = .met ↔ fulfilled check_4c18786bd49a_20 e :=
  met_iff check_4c18786bd49a_20 e
example : tests check_4c18786bd49a_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十二条（节选）　县（市、区）人民政府应当指导社区开展法治宣传教育，
指导职责核对
-/
def check_4c18786bd49a_22 : Rule := ⟨"县（市、区）人民政府", .assistance, "指导", "社区开展法治宣传教育"⟩
theorem rule_4c18786bd49a_22 (e : Evidence) :
    review check_4c18786bd49a_22 e = .met ↔ fulfilled check_4c18786bd49a_22 e :=
  met_iff check_4c18786bd49a_22 e
example : tests check_4c18786bd49a_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十二条（节选）　市、县两级人民政府及其有关部门在编制和调整与红色旅游相关的其他规划时，应当征求文化和旅游、文物主管部门意见，
征求职责核对
-/
def check_910aefe264df_12 : Rule := ⟨"市、县两级人民政府及其有关部门在编制和调整与红色旅游相关的其他规划时，", .procedure, "征求", "文化和旅游、文物主管部门意见"⟩
theorem rule_910aefe264df_12 (e : Evidence) :
    review check_910aefe264df_12 e = .met ↔ fulfilled check_910aefe264df_12 e :=
  met_iff check_910aefe264df_12 e
example : tests check_910aefe264df_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十四条（节选）　市、县两级人民政府应当推动红色旅游与康养、文化、农业、工业、交通、体育、教育等融合发展。
推动职责核对
-/
def check_910aefe264df_14 : Rule := ⟨"市、县两级人民政府", .promotion, "推动", "红色旅游与康养、文化、农业、工业、交通、体育、教育等融合发展"⟩
theorem rule_910aefe264df_14 (e : Evidence) :
    review check_910aefe264df_14 e = .met ↔ fulfilled check_910aefe264df_14 e :=
  met_iff check_910aefe264df_14 e
example : tests check_910aefe264df_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十五条（节选）　市、县两级人民政府应当统筹协调本行政区域内的红色旅游资源，
统筹协调职责核对
-/
def check_910aefe264df_15 : Rule := ⟨"市、县两级人民政府", .coordination, "统筹协调", "本行政区域内的红色旅游资源"⟩
theorem rule_910aefe264df_15 (e : Evidence) :
    review check_910aefe264df_15 e = .met ↔ fulfilled check_910aefe264df_15 e :=
  met_iff check_910aefe264df_15 e
example : tests check_910aefe264df_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十条（节选）　新闻出版等部门应当支持红色文化研究成果、红色主题出版物的出版发行和宣传推广。
支持职责核对
-/
def check_910aefe264df_20 : Rule := ⟨"新闻出版等部门", .assistance, "支持", "红色文化研究成果、红色主题出版物的出版发行和宣传推广"⟩
theorem rule_910aefe264df_20 (e : Evidence) :
    review check_910aefe264df_20 e = .met ↔ fulfilled check_910aefe264df_20 e :=
  met_iff check_910aefe264df_20 e
example : tests check_910aefe264df_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
