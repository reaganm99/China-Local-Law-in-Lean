import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第三十五条（节选）　公共场所以及确实不具备上门分类收集条件的，乡镇人民政府、街道办事处应当规划设置分类投放点。
条件与规范方向核对
-/
def check_e94d9ca5beb4_35 : Rule :=
  ⟨"公共场所以及确实不具备上门分类收集条件", .condition, "乡镇人民政府、街道办事处", .duty, "规划设置分类投放点"⟩
theorem rule_e94d9ca5beb4_35 (e : Evidence) :
    (review check_e94d9ca5beb4_35 e = .missing ∨ review check_e94d9ca5beb4_35 e = .prohibited) ↔
    conflict check_e94d9ca5beb4_35 e := conflict_iff check_e94d9ca5beb4_35 e
example : tests check_e94d9ca5beb4_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四十八条（节选）　单独表决的条款未获常务委员会全体组成人员过半数通过的，该法规草案应当暂不付表决，交法制委员会进一步审议。
条件与规范方向核对
-/
def check_6fd0924362eb_48 : Rule :=
  ⟨"单独表决的条款未获常务委员会全体组成人员过半数通过", .condition, "该法规草案", .duty, "暂不付表决，交法制委员会进一步审议"⟩
theorem rule_6fd0924362eb_48 (e : Evidence) :
    (review check_6fd0924362eb_48 e = .missing ∨ review check_6fd0924362eb_48 e = .prohibited) ↔
    conflict check_6fd0924362eb_48 e := conflict_iff check_6fd0924362eb_48 e
example : tests check_6fd0924362eb_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十九条（节选）　乡村建设工程规划许可证核发前，建设方案应当经镇、乡城乡规划执行委员会审议。
事项发生阶段核对
-/
def check_adfa622165bf_39 : Rule :=
  ⟨"乡村建设工程规划许可证核发", .before, "建设方案", .duty, "经镇、乡城乡规划执行委员会审议"⟩
theorem rule_adfa622165bf_39 (e : Evidence) :
    (review check_adfa622165bf_39 e = .missing ∨ review check_adfa622165bf_39 e = .prohibited) ↔
    conflict check_adfa622165bf_39 e := conflict_iff check_adfa622165bf_39 e
example : tests check_adfa622165bf_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
