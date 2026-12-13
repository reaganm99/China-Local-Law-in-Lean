import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二十一条（节选）　确实无法避让的，建设单位在施工前应当会同城市管理部门，研究处置方案，制定保护措施。
条件与规范方向核对
-/
def check_20e99a3c1324_21 : Rule :=
  ⟨"确实无法避让", .condition, "建设单位在施工前", .duty, "会同城市管理部门，研究处置方案，制定保护措施"⟩
theorem rule_20e99a3c1324_21 (e : Evidence) :
    (review check_20e99a3c1324_21 e = .missing ∨ review check_20e99a3c1324_21 e = .prohibited) ↔
    conflict check_20e99a3c1324_21 e := conflict_iff check_20e99a3c1324_21 e
example : tests check_20e99a3c1324_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
