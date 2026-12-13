import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十六条（节选）　向市人民代表大会提出的地方性法规案，在列入会议议程前，提案人有权撤回；
事项发生阶段核对
-/
def check_689b32c685c6_26 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_689b32c685c6_26 (e : Evidence) :
    (review check_689b32c685c6_26 e = .missing ∨ review check_689b32c685c6_26 e = .prohibited) ↔
    conflict check_689b32c685c6_26 e := conflict_iff check_689b32c685c6_26 e
example : tests check_689b32c685c6_26 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十九条（节选）　海洋工程、海岸工程建设项目环境影响报告书（表）未经批准的，建设项目不得开工建设。
条件与规范方向核对
-/
def check_413127287423_19 : Rule :=
  ⟨"海洋工程、海岸工程建设项目环境影响报告书（表）未经批准", .condition, "建设项目", .ban, "开工建设"⟩
theorem rule_413127287423_19 (e : Evidence) :
    (review check_413127287423_19 e = .missing ∨ review check_413127287423_19 e = .prohibited) ↔
    conflict check_413127287423_19 e := conflict_iff check_413127287423_19 e
example : tests check_413127287423_19 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
