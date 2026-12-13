import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十四条（节选）　对已列入保护名录的保护对象，因保护和管理不善，致使真实性、完整性和延续性受到损害的，应当列入警示名单。
条件与规范方向核对
-/
def check_123e0dc55969_14 : Rule :=
  ⟨"对已列入保护名录的保护对象，因保护和管理不善，致使真实性、完整性和延续性受到损害", .condition, "", .duty, "列入警示名单"⟩
theorem rule_123e0dc55969_14 (e : Evidence) :
    (review check_123e0dc55969_14 e = .missing ∨ review check_123e0dc55969_14 e = .prohibited) ↔
    conflict check_123e0dc55969_14 e := conflict_iff check_123e0dc55969_14 e
example : tests check_123e0dc55969_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
