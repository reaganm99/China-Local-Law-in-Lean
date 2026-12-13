import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第二十二条（节选）　建设或者开采资源等行为造成仙女寨区域生态环境破坏的，从事建设、开采资源等行为的单位或者个人应当负责治理修复。
条件与规范方向核对
-/
def check_4f09f67f024d_22 : Rule :=
  ⟨"建设或者开采资源等行为造成仙女寨区域生态环境破坏", .condition, "从事建设、开采资源等行为的单位或者个人", .duty, "负责治理修复"⟩
theorem rule_4f09f67f024d_22 (e : Evidence) :
    (review check_4f09f67f024d_22 e = .missing ∨ review check_4f09f67f024d_22 e = .prohibited) ↔
    conflict check_4f09f67f024d_22 e := conflict_iff check_4f09f67f024d_22 e
example : tests check_4f09f67f024d_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
