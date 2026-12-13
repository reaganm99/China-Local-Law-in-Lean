import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第八条（节选）　违反本规定发布的小广告涉嫌办假证、诈骗、涉黄等违法内容的，城市管理行政执法部门依据本规定第七条作出处理决定后，应当将有关线索通报同级有关部门。
事项发生阶段核对
-/
def check_c4fd5cca57f8_8 : Rule :=
  ⟨"违反本规定发布的小广告涉嫌办假证、诈骗、涉黄等违法内容的，城市管理行政执法部门依据本规定第七条作出处理决定", .after, "", .duty, "将有关线索通报同级有关部门"⟩
theorem rule_c4fd5cca57f8_8 (e : Evidence) :
    (review check_c4fd5cca57f8_8 e = .missing ∨ review check_c4fd5cca57f8_8 e = .prohibited) ↔
    conflict check_c4fd5cca57f8_8 e := conflict_iff check_c4fd5cca57f8_8 e
example : tests check_c4fd5cca57f8_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
