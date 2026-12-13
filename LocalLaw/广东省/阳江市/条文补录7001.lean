import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十四条（节选）　从事文化娱乐、体育锻炼等活动时，应当控制音量，避免干扰周边居民正常生活；
事项发生阶段核对
-/
def check_f9df0532b0de_14 : Rule :=
  ⟨"从事文化娱乐、体育锻炼等活动", .during, "", .duty, "控制音量，避免干扰周边居民正常生活"⟩
theorem rule_f9df0532b0de_14 (e : Evidence) :
    (review check_f9df0532b0de_14 e = .missing ∨ review check_f9df0532b0de_14 e = .prohibited) ↔
    conflict check_f9df0532b0de_14 e := conflict_iff check_f9df0532b0de_14 e
example : tests check_f9df0532b0de_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
