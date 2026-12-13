import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第二十三条（节选）　电梯使用单位接到电梯制造单位、维护保养单位、检验机构、检测机构有关电梯存在事故隐患的书面告知后，应当对电梯进行全面检查，消除事故隐患，方可继续使用。
事项发生阶段核对
-/
def check_a3a0b2eb69ac_23 : Rule :=
  ⟨"电梯使用单位接到电梯制造单位、维护保养单位、检验机构、检测机构有关电梯存在事故隐患的书面告知", .after, "", .duty, "对电梯进行全面检查，消除事故隐患，方可继续使用"⟩
theorem rule_a3a0b2eb69ac_23 (e : Evidence) :
    (review check_a3a0b2eb69ac_23 e = .missing ∨ review check_a3a0b2eb69ac_23 e = .prohibited) ↔
    conflict check_a3a0b2eb69ac_23 e := conflict_iff check_a3a0b2eb69ac_23 e
example : tests check_a3a0b2eb69ac_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
