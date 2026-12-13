import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十三条（节选）　建设项目依法改变使用功能，达不到功能改变后停车设施配置标准的，应当按照功能改变后相关标准增加建设；
条件与规范方向核对
-/
def check_b966712276a8_13 : Rule :=
  ⟨"建设项目依法改变使用功能，达不到功能改变后停车设施配置标准", .condition, "", .duty, "按照功能改变后相关标准增加建设"⟩
theorem rule_b966712276a8_13 (e : Evidence) :
    (review check_b966712276a8_13 e = .missing ∨ review check_b966712276a8_13 e = .prohibited) ↔
    conflict check_b966712276a8_13 e := conflict_iff check_b966712276a8_13 e
example : tests check_b966712276a8_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十六条（节选）　未设停放区的，非机动车停放不得妨碍其他车辆和行人通行。
条件与规范方向核对
-/
def check_b966712276a8_36 : Rule :=
  ⟨"未设停放区", .condition, "非机动车停放", .ban, "妨碍其他车辆和行人通行"⟩
theorem rule_b966712276a8_36 (e : Evidence) :
    (review check_b966712276a8_36 e = .missing ∨ review check_b966712276a8_36 e = .prohibited) ↔
    conflict check_b966712276a8_36 e := conflict_iff check_b966712276a8_36 e
example : tests check_b966712276a8_36 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十二条（节选）　列入常务委员会会议议程的法规案，交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告即行终止审议。
条件与规范方向核对
-/
def check_9c707c404940_52 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，交付表决前，提案人要求撤回", .condition, "", .duty, "说明理由，经主任会议同意，并向常务委员会报告即行终止审议"⟩
theorem rule_9c707c404940_52 (e : Evidence) :
    (review check_9c707c404940_52 e = .missing ∨ review check_9c707c404940_52 e = .prohibited) ↔
    conflict check_9c707c404940_52 e := conflict_iff check_9c707c404940_52 e
example : tests check_9c707c404940_52 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十七条（节选）　更新项目实施方案经批准后，更新项目实施主体应当依法申请办理项目的立项、用地、规划、建设等审批或者备案。
事项发生阶段核对
-/
def check_f15c3b689913_17 : Rule :=
  ⟨"更新项目实施方案经批准", .after, "更新项目实施主体", .duty, "依法申请办理项目的立项、用地、规划、建设等审批或者备案"⟩
theorem rule_f15c3b689913_17 (e : Evidence) :
    (review check_f15c3b689913_17 e = .missing ∨ review check_f15c3b689913_17 e = .prohibited) ↔
    conflict check_f15c3b689913_17 e := conflict_iff check_f15c3b689913_17 e
example : tests check_f15c3b689913_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
