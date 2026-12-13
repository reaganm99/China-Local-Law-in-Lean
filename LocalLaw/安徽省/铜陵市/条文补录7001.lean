import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第十二条（节选）　在室外温度高于25摄氏度或者低于5摄氏度时，驾驶员应当开启空调；
事项发生阶段核对
-/
def check_aac4e6e41bc1_12 : Rule :=
  ⟨"在室外温度高于25摄氏度或者低于5摄氏度", .during, "驾驶员", .duty, "开启空调"⟩
theorem rule_aac4e6e41bc1_12 (e : Evidence) :
    (review check_aac4e6e41bc1_12 e = .missing ∨ review check_aac4e6e41bc1_12 e = .prohibited) ↔
    conflict check_aac4e6e41bc1_12 e := conflict_iff check_aac4e6e41bc1_12 e
example : tests check_aac4e6e41bc1_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
