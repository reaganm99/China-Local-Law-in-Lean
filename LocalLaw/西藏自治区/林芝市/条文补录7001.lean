import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十九条（节选）　常务委员会会议审议议案和有关报告时，有关机关负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_31051b4ec6b7_29 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告", .during, "有关机关负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_31051b4ec6b7_29 (e : Evidence) :
    (review check_31051b4ec6b7_29 e = .missing ∨ review check_31051b4ec6b7_29 e = .prohibited) ↔
    conflict check_31051b4ec6b7_29 e := conflict_iff check_31051b4ec6b7_29 e
example : tests check_31051b4ec6b7_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十一条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_bbf407120c28_61 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_bbf407120c28_61 (e : Evidence) :
    (review check_bbf407120c28_61 e = .missing ∨ review check_bbf407120c28_61 e = .prohibited) ↔
    conflict check_bbf407120c28_61 e := conflict_iff check_bbf407120c28_61 e
example : tests check_bbf407120c28_61 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十六条（节选）　市人民代表大会常务委员会会议审议法规草案时，提案人应当到会听取意见，回答询问；
事项发生阶段核对
-/
def check_50e926db5f3d_36 : Rule :=
  ⟨"市人民代表大会常务委员会会议审议法规草案", .during, "提案人", .duty, "到会听取意见，回答询问"⟩
theorem rule_50e926db5f3d_36 (e : Evidence) :
    (review check_50e926db5f3d_36 e = .missing ∨ review check_50e926db5f3d_36 e = .prohibited) ↔
    conflict check_50e926db5f3d_36 e := conflict_iff check_50e926db5f3d_36 e
example : tests check_50e926db5f3d_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十三条（节选）　占用公共场地开展娱乐、健身活动时，组织者、领舞（队）者、音响器材等设施设备提供者以及其他参与者应当保持公共场地环境卫生整洁、设施设备完好。
事项发生阶段核对
-/
def check_c6fdfacb15a4_33 : Rule :=
  ⟨"占用公共场地开展娱乐、健身活动", .during, "组织者、领舞（队）者、音响器材等设施设备提供者以及其他参与者", .duty, "保持公共场地环境卫生整洁、设施设备完好"⟩
theorem rule_c6fdfacb15a4_33 (e : Evidence) :
    (review check_c6fdfacb15a4_33 e = .missing ∨ review check_c6fdfacb15a4_33 e = .prohibited) ↔
    conflict check_c6fdfacb15a4_33 e := conflict_iff check_c6fdfacb15a4_33 e
example : tests check_c6fdfacb15a4_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
