import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第二十七条（节选）　物业承接查验后，建设单位应当与物业服务人签订物业承接查验协议，物业承接查验协议作为前期物业服务合同的补充协议。
事项发生阶段核对
-/
def check_8a1feecfd901_27 : Rule :=
  ⟨"物业承接查验", .after, "建设单位", .duty, "与物业服务人签订物业承接查验协议，物业承接查验协议作为前期物业服务合同的补充协议"⟩
theorem rule_8a1feecfd901_27 (e : Evidence) :
    (review check_8a1feecfd901_27 e = .missing ∨ review check_8a1feecfd901_27 e = .prohibited) ↔
    conflict check_8a1feecfd901_27 e := conflict_iff check_8a1feecfd901_27 e
example : tests check_8a1feecfd901_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
