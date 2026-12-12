import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e2c60e2ae236_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e2c60e2ae236_22 (e : Evidence) :
    review check_e2c60e2ae236_22 e = .met ↔ fulfilled check_e2c60e2ae236_22 e :=
  met_iff check_e2c60e2ae236_22 e
example : tests check_e2c60e2ae236_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十四条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e2c60e2ae236_34 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e2c60e2ae236_34 (e : Evidence) :
    review check_e2c60e2ae236_34 e = .met ↔ fulfilled check_e2c60e2ae236_34 e :=
  met_iff check_e2c60e2ae236_34 e
example : tests check_e2c60e2ae236_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四十一条（节选）　常务委员会会议审议法规案，应当邀请有关的人民代表大会代表列席会议，
邀请职责核对
-/
def check_e2c60e2ae236_41 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_e2c60e2ae236_41 (e : Evidence) :
    review check_e2c60e2ae236_41 e = .met ↔ fulfilled check_e2c60e2ae236_41 e :=
  met_iff check_e2c60e2ae236_41 e
example : tests check_e2c60e2ae236_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四十五条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_e2c60e2ae236_45 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e2c60e2ae236_45 (e : Evidence) :
    review check_e2c60e2ae236_45 e = .met ↔ fulfilled check_e2c60e2ae236_45 e :=
  met_iff check_e2c60e2ae236_45 e
example : tests check_e2c60e2ae236_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十二条（节选）　从事邮政、快递、外卖、代驾等业务的企业应当加强从业人员交通安全教育和出行管理，
加强工作力度核对
-/
def check_fadb820f5d6d_42 : Rule := ⟨"从事邮政、快递、外卖、代驾等业务的企业", .strengthen, "加强", "从业人员交通安全教育和出行管理"⟩
theorem rule_fadb820f5d6d_42 (e : Evidence) :
    review check_fadb820f5d6d_42 e = .met ↔ fulfilled check_fadb820f5d6d_42 e :=
  met_iff check_fadb820f5d6d_42 e
example : tests check_fadb820f5d6d_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
