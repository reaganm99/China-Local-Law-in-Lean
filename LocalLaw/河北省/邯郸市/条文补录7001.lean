import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十二条（节选）　城市供热工程以及建设项目配套供热设施竣工后，应当按国家有关规定进行验收，合格后方可使用。
事项发生阶段核对
-/
def check_f0c5a083d1f8_12 : Rule :=
  ⟨"城市供热工程以及建设项目配套供热设施竣工", .after, "", .duty, "按国家有关规定进行验收，合格后方可使用"⟩
theorem rule_f0c5a083d1f8_12 (e : Evidence) :
    (review check_f0c5a083d1f8_12 e = .missing ∨ review check_f0c5a083d1f8_12 e = .prohibited) ↔
    conflict check_f0c5a083d1f8_12 e := conflict_iff check_f0c5a083d1f8_12 e
example : tests check_f0c5a083d1f8_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十八条（节选）　城市更新项目实施方案经联合审查通过后，项目实施主体应当依法办理项目的立项、用地、规划、建设等行政许可或者备案手续。
事项发生阶段核对
-/
def check_6e7ba13f4f1d_18 : Rule :=
  ⟨"城市更新项目实施方案经联合审查通过", .after, "项目实施主体", .duty, "依法办理项目的立项、用地、规划、建设等行政许可或者备案手续"⟩
theorem rule_6e7ba13f4f1d_18 (e : Evidence) :
    (review check_6e7ba13f4f1d_18 e = .missing ∨ review check_6e7ba13f4f1d_18 e = .prohibited) ↔
    conflict check_6e7ba13f4f1d_18 e := conflict_iff check_6e7ba13f4f1d_18 e
example : tests check_6e7ba13f4f1d_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十条（节选）　逾期不改正，造成损失的，应当承担赔偿责任。
条件与规范方向核对
-/
def check_1639ddf492bc_30 : Rule :=
  ⟨"逾期不改正，造成损失", .condition, "", .duty, "承担赔偿责任"⟩
theorem rule_1639ddf492bc_30 (e : Evidence) :
    (review check_1639ddf492bc_30 e = .missing ∨ review check_1639ddf492bc_30 e = .prohibited) ↔
    conflict check_1639ddf492bc_30 e := conflict_iff check_1639ddf492bc_30 e
example : tests check_1639ddf492bc_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十三条（节选）　因交通或者其他意外事故，造成城市树木、绿地损失的，事故责任者应当承担赔偿责任。
条件与规范方向核对
-/
def check_1639ddf492bc_33 : Rule :=
  ⟨"因交通或者其他意外事故，造成城市树木、绿地损失", .condition, "事故责任者", .duty, "承担赔偿责任"⟩
theorem rule_1639ddf492bc_33 (e : Evidence) :
    (review check_1639ddf492bc_33 e = .missing ∨ review check_1639ddf492bc_33 e = .prohibited) ↔
    conflict check_1639ddf492bc_33 e := conflict_iff check_1639ddf492bc_33 e
example : tests check_1639ddf492bc_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二十四条（节选）　对水利工程造成损害的，应当采取补救措施，赔偿损失。
条件与规范方向核对
-/
def check_caa4d2abf55d_24 : Rule :=
  ⟨"对水利工程造成损害", .condition, "", .duty, "采取补救措施，赔偿损失"⟩
theorem rule_caa4d2abf55d_24 (e : Evidence) :
    (review check_caa4d2abf55d_24 e = .missing ∨ review check_caa4d2abf55d_24 e = .prohibited) ↔
    conflict check_caa4d2abf55d_24 e := conflict_iff check_caa4d2abf55d_24 e
example : tests check_caa4d2abf55d_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
