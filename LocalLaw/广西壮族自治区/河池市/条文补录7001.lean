import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十一条（节选）　提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议前，提案人应当对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好论证工作。
事项发生阶段核对
-/
def check_905f717b5231_21 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议", .before, "提案人", .duty, "对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好论证工作"⟩
theorem rule_905f717b5231_21 (e : Evidence) :
    (review check_905f717b5231_21 e = .missing ∨ review check_905f717b5231_21 e = .prohibited) ↔
    conflict check_905f717b5231_21 e := conflict_iff check_905f717b5231_21 e
example : tests check_905f717b5231_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
