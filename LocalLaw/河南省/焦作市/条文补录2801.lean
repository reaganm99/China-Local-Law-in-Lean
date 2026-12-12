import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第十六条（节选）　市、县（市）、区人民政府应当组织有关部门、乡镇人民政府、街道办事处开展预防学生溺水综合治理工作，
组织职责核对
-/
def check_f3cca04da104_16 : Rule := ⟨"市、县（市）、区人民政府", .coordination, "组织", "有关部门、乡镇人民政府、街道办事处开展预防学生溺水综合治理工作"⟩
theorem rule_f3cca04da104_16 (e : Evidence) :
    review check_f3cca04da104_16 e = .met ↔ fulfilled check_f3cca04da104_16 e :=
  met_iff check_f3cca04da104_16 e
example : tests check_f3cca04da104_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十二条（节选）　市、县（市、区）人民政府应当统筹安排旅游发展专项资金，
统筹职责核对
-/
def check_0c77b42616b3_12 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排旅游发展专项资金"⟩
theorem rule_0c77b42616b3_12 (e : Evidence) :
    review check_0c77b42616b3_12 e = .met ↔ fulfilled check_0c77b42616b3_12 e :=
  met_iff check_0c77b42616b3_12 e
example : tests check_0c77b42616b3_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第六条（节选）　市、县（市）、区人民政府及其有关部门和乡镇人民政府、街道办事处应当加强农村公路交通安全宣传教育，
加强工作力度核对
-/
def check_80e786fd73f1_6 : Rule := ⟨"市、县（市）、区人民政府及其有关部门和乡镇人民政府、街道办事处", .strengthen, "加强", "农村公路交通安全宣传教育"⟩
theorem rule_80e786fd73f1_6 (e : Evidence) :
    review check_80e786fd73f1_6 e = .met ↔ fulfilled check_80e786fd73f1_6 e :=
  met_iff check_80e786fd73f1_6 e
example : tests check_80e786fd73f1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十三条（节选）　市、相关县（市）、区人民政府应当加强对北山范围内矿产资源开发利用的监督管理，
加强工作力度核对
-/
def check_1083206f7556_33 : Rule := ⟨"市、相关县（市）、区人民政府", .strengthen, "加强", "对北山范围内矿产资源开发利用的监督管理"⟩
theorem rule_1083206f7556_33 (e : Evidence) :
    review check_1083206f7556_33 e = .met ↔ fulfilled check_1083206f7556_33 e :=
  met_iff check_1083206f7556_33 e
example : tests check_1083206f7556_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2171a2ca3155_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2171a2ca3155_29 (e : Evidence) :
    review check_2171a2ca3155_29 e = .met ↔ fulfilled check_2171a2ca3155_29 e :=
  met_iff check_2171a2ca3155_29 e
example : tests check_2171a2ca3155_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第三十九条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_2171a2ca3155_39 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_2171a2ca3155_39 (e : Evidence) :
    review check_2171a2ca3155_39 e = .met ↔ fulfilled check_2171a2ca3155_39 e :=
  met_iff check_2171a2ca3155_39 e
example : tests check_2171a2ca3155_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2171a2ca3155_40 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2171a2ca3155_40 (e : Evidence) :
    review check_2171a2ca3155_40 e = .met ↔ fulfilled check_2171a2ca3155_40 e :=
  met_iff check_2171a2ca3155_40 e
example : tests check_2171a2ca3155_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第八条（节选）　市、县（市）人民政府编制国土空间总体规划、详细规划以及有关专项规划时，应当统筹养老、托幼、助残、医疗、文体、购物、垃圾分类等公共服务设施的配置，
统筹职责核对
-/
def check_0adaa575d7d1_8 : Rule := ⟨"市、县（市）人民政府编制国土空间总体规划、详细规划以及有关专项规划时，", .coordination, "统筹", "养老、托幼、助残、医疗、文体、购物、垃圾分类等公共服务设施的配置"⟩
theorem rule_0adaa575d7d1_8 (e : Evidence) :
    review check_0adaa575d7d1_8 e = .met ↔ fulfilled check_0adaa575d7d1_8 e :=
  met_iff check_0adaa575d7d1_8 e
example : tests check_0adaa575d7d1_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十六条（节选）　市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处应当组织动员群众深入开展新时代爱国卫生运动，
组织职责核对
-/
def check_0adaa575d7d1_16 : Rule := ⟨"市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处", .coordination, "组织", "动员群众深入开展新时代爱国卫生运动"⟩
theorem rule_0adaa575d7d1_16 (e : Evidence) :
    review check_0adaa575d7d1_16 e = .met ↔ fulfilled check_0adaa575d7d1_16 e :=
  met_iff check_0adaa575d7d1_16 e
example : tests check_0adaa575d7d1_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十一条（节选）　市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处应当指导支持村（居）民委员会建立突发事件应对机制，
指导职责核对
-/
def check_0adaa575d7d1_21 : Rule := ⟨"市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处", .assistance, "指导", "支持村（居）民委员会建立突发事件应对机制"⟩
theorem rule_0adaa575d7d1_21 (e : Evidence) :
    review check_0adaa575d7d1_21 e = .met ↔ fulfilled check_0adaa575d7d1_21 e :=
  met_iff check_0adaa575d7d1_21 e
example : tests check_0adaa575d7d1_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十五条（节选）　市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处应当推进城乡社区公共法律服务工作室建设，
推进职责核对
-/
def check_0adaa575d7d1_25 : Rule := ⟨"市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处", .promotion, "推进", "城乡社区公共法律服务工作室建设"⟩
theorem rule_0adaa575d7d1_25 (e : Evidence) :
    review check_0adaa575d7d1_25 e = .met ↔ fulfilled check_0adaa575d7d1_25 e :=
  met_iff check_0adaa575d7d1_25 e
example : tests check_0adaa575d7d1_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十三条（节选）　市、县（市）、区应当加强社区工作者职业体系建设，
加强工作力度核对
-/
def check_0adaa575d7d1_33 : Rule := ⟨"市、县（市）、区", .strengthen, "加强", "社区工作者职业体系建设"⟩
theorem rule_0adaa575d7d1_33 (e : Evidence) :
    review check_0adaa575d7d1_33 e = .met ↔ fulfilled check_0adaa575d7d1_33 e :=
  met_iff check_0adaa575d7d1_33 e
example : tests check_0adaa575d7d1_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第八条（节选）　市、县（市、区）市容环境卫生行政主管部门和教育、卫生健康、文化广电和旅游等有关部门，以及车站、旅游景点等公共场所的经营管理单位，应当加强城市市容和环境卫生的宣传教育，
加强工作力度核对
-/
def check_207f9aafe634_8 : Rule := ⟨"市、县（市、区）市容环境卫生行政主管部门和教育、卫生健康、文化广电和旅游等有关部门，以及车站、旅游景点等公共场所的经营管理单位，", .strengthen, "加强", "城市市容和环境卫生的宣传教育"⟩
theorem rule_207f9aafe634_8 (e : Evidence) :
    review check_207f9aafe634_8 e = .met ↔ fulfilled check_207f9aafe634_8 e :=
  met_iff check_207f9aafe634_8 e
example : tests check_207f9aafe634_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强城市建成区内裸露地面的扬尘治理。
加强工作力度核对
-/
def check_0abe56a7124d_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "城市建成区内裸露地面的扬尘治理"⟩
theorem rule_0abe56a7124d_23 (e : Evidence) :
    review check_0abe56a7124d_23 e = .met ↔ fulfilled check_0abe56a7124d_23 e :=
  met_iff check_0abe56a7124d_23 e
example : tests check_0abe56a7124d_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当鼓励和支持发展装配式建筑，
鼓励支持职责核对
-/
def check_0abe56a7124d_29 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "发展装配式建筑"⟩
theorem rule_0abe56a7124d_29 (e : Evidence) :
    review check_0abe56a7124d_29 e = .met ↔ fulfilled check_0abe56a7124d_29 e :=
  met_iff check_0abe56a7124d_29 e
example : tests check_0abe56a7124d_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
