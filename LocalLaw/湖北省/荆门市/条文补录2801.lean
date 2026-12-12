import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fcaf3647d60e_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fcaf3647d60e_21 (e : Evidence) :
    review check_fcaf3647d60e_21 e = .met ↔ fulfilled check_fcaf3647d60e_21 e :=
  met_iff check_fcaf3647d60e_21 e
example : tests check_fcaf3647d60e_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fcaf3647d60e_33 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fcaf3647d60e_33 (e : Evidence) :
    review check_fcaf3647d60e_33 e = .met ↔ fulfilled check_fcaf3647d60e_33 e :=
  met_iff check_fcaf3647d60e_33 e
example : tests check_fcaf3647d60e_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十条（节选）　应当邀请有关的人民代表大会代表列席会议，
邀请职责核对
-/
def check_fcaf3647d60e_40 : Rule := ⟨"", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_fcaf3647d60e_40 (e : Evidence) :
    review check_fcaf3647d60e_40 e = .met ↔ fulfilled check_fcaf3647d60e_40 e :=
  met_iff check_fcaf3647d60e_40 e
example : tests check_fcaf3647d60e_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十四条（节选）　拟提请常务委员会会议表决的地方性法规案，常务委员会工作机构应当组织对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_fcaf3647d60e_44 : Rule := ⟨"拟提请常务委员会会议表决的地方性法规案，常务委员会工作机构", .coordination, "组织", "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_fcaf3647d60e_44 (e : Evidence) :
    review check_fcaf3647d60e_44 e = .met ↔ fulfilled check_fcaf3647d60e_44 e :=
  met_iff check_fcaf3647d60e_44 e
example : tests check_fcaf3647d60e_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三条（节选）　农业面源污染防治应当统筹考虑保护农业生态环境与促进农业经济发展的需要，
统筹职责核对
-/
def check_ac4e1145cbad_3 : Rule := ⟨"农业面源污染防治", .coordination, "统筹", "考虑保护农业生态环境与促进农业经济发展的需要"⟩
theorem rule_ac4e1145cbad_3 (e : Evidence) :
    review check_ac4e1145cbad_3 e = .met ↔ fulfilled check_ac4e1145cbad_3 e :=
  met_iff check_ac4e1145cbad_3 e
example : tests check_ac4e1145cbad_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十五条（节选）　县级以上农业农村、生态环境、自然规划等有关部门，应当指导农业生产经营者采取农艺调控、替代种植、轮作休耕、调整种植结构等措施，
指导职责核对
-/
def check_ac4e1145cbad_35 : Rule := ⟨"县级以上农业农村、生态环境、自然规划等有关部门，", .assistance, "指导", "农业生产经营者采取农艺调控、替代种植、轮作休耕、调整种植结构等措施"⟩
theorem rule_ac4e1145cbad_35 (e : Evidence) :
    review check_ac4e1145cbad_35 e = .met ↔ fulfilled check_ac4e1145cbad_35 e :=
  met_iff check_ac4e1145cbad_35 e
example : tests check_ac4e1145cbad_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第七条（节选）　财政、文化、审计等主管部门应当加强对非物质文化遗产保护专项资金使用的监督管理。
加强工作力度核对
-/
def check_06aadd6bd363_7 : Rule := ⟨"财政、文化、审计等主管部门", .strengthen, "加强", "对非物质文化遗产保护专项资金使用的监督管理"⟩
theorem rule_06aadd6bd363_7 (e : Evidence) :
    review check_06aadd6bd363_7 e = .met ↔ fulfilled check_06aadd6bd363_7 e :=
  met_iff check_06aadd6bd363_7 e
example : tests check_06aadd6bd363_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十六条（节选）　司法行政部门应当引导人民调解组织、基层法律服务所、律师事务所等参与争议调处。
引导职责核对
-/
def check_4f107cc1857d_16 : Rule := ⟨"司法行政部门", .promotion, "引导", "人民调解组织、基层法律服务所、律师事务所等参与争议调处"⟩
theorem rule_4f107cc1857d_16 (e : Evidence) :
    review check_4f107cc1857d_16 e = .met ↔ fulfilled check_4f107cc1857d_16 e :=
  met_iff check_4f107cc1857d_16 e
example : tests check_4f107cc1857d_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
