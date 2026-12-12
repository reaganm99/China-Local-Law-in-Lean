import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十三条（节选）　市人民政府应当支持各类主体参与停车设施建设与经营，
支持职责核对
-/
def check_e7e4a3396f0b_13 : Rule := ⟨"市人民政府", .assistance, "支持", "各类主体参与停车设施建设与经营"⟩
theorem rule_e7e4a3396f0b_13 (e : Evidence) :
    review check_e7e4a3396f0b_13 e = .met ↔ fulfilled check_e7e4a3396f0b_13 e :=
  met_iff check_e7e4a3396f0b_13 e
example : tests check_e7e4a3396f0b_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第九条（节选）　县级人民代表大会常务委员会应当配合开展征集法规项目、立法调研、征求法规草案意见和组织人民代表大会代表集中研读讨论等工作。
配合职责核对
-/
def check_76a43f957cc2_9 : Rule := ⟨"县级人民代表大会常务委员会", .assistance, "配合", "开展征集法规项目、立法调研、征求法规草案意见和组织人民代表大会代表集中研读讨论等工作"⟩
theorem rule_76a43f957cc2_9 (e : Evidence) :
    review check_76a43f957cc2_9 e = .met ↔ fulfilled check_76a43f957cc2_9 e :=
  met_iff check_76a43f957cc2_9 e
example : tests check_76a43f957cc2_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第二十一条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_76a43f957cc2_21 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_76a43f957cc2_21 (e : Evidence) :
    review check_76a43f957cc2_21 e = .met ↔ fulfilled check_76a43f957cc2_21 e :=
  met_iff check_76a43f957cc2_21 e
example : tests check_76a43f957cc2_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十三条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_76a43f957cc2_33 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_76a43f957cc2_33 (e : Evidence) :
    review check_76a43f957cc2_33 e = .met ↔ fulfilled check_76a43f957cc2_33 e :=
  met_iff check_76a43f957cc2_33 e
example : tests check_76a43f957cc2_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第四十条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_76a43f957cc2_40 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_76a43f957cc2_40 (e : Evidence) :
    review check_76a43f957cc2_40 e = .met ↔ fulfilled check_76a43f957cc2_40 e :=
  met_iff check_76a43f957cc2_40 e
example : tests check_76a43f957cc2_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第四十四条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_76a43f957cc2_44 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_76a43f957cc2_44 (e : Evidence) :
    review check_76a43f957cc2_44 e = .met ↔ fulfilled check_76a43f957cc2_44 e :=
  met_iff check_76a43f957cc2_44 e
example : tests check_76a43f957cc2_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第七条（节选）　居（村）民委员会应当协助做好养犬管理工作，
协助职责核对
-/
def check_7050ce6b1e91_7 : Rule := ⟨"居（村）民委员会", .assistance, "协助", "做好养犬管理工作"⟩
theorem rule_7050ce6b1e91_7 (e : Evidence) :
    review check_7050ce6b1e91_7 e = .met ↔ fulfilled check_7050ce6b1e91_7 e :=
  met_iff check_7050ce6b1e91_7 e
example : tests check_7050ce6b1e91_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第二十八条（节选）　报刊、广播、电视、网络等媒体应当加强对不文明行为的舆论监督，
加强工作力度核对
-/
def check_de46115e1705_28 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "对不文明行为的舆论监督"⟩
theorem rule_de46115e1705_28 (e : Evidence) :
    review check_de46115e1705_28 e = .met ↔ fulfilled check_de46115e1705_28 e :=
  met_iff check_de46115e1705_28 e
example : tests check_de46115e1705_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
