import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十七条（节选）　监督检查部门依照本条例进行罚款时，应当出具市财政部门统一印制的罚没款收据，罚没款全部上缴国库。
事项发生阶段核对
-/
def check_e8af45c92c0a_27 : Rule :=
  ⟨"监督检查部门依照本条例进行罚款", .during, "", .duty, "出具市财政部门统一印制的罚没款收据，罚没款全部上缴国库"⟩
theorem rule_e8af45c92c0a_27 (e : Evidence) :
    (review check_e8af45c92c0a_27 e = .missing ∨ review check_e8af45c92c0a_27 e = .prohibited) ↔
    conflict check_e8af45c92c0a_27 e := conflict_iff check_e8af45c92c0a_27 e
example : tests check_e8af45c92c0a_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
