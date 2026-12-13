import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十八条（节选）　属于违法行为的，应当及时予以制止，报告有关行政执法部门，并协助取证。
条件与规范方向核对
-/
def check_f63ef00251ed_18 : Rule :=
  ⟨"属于违法行为", .condition, "", .duty, "及时予以制止，报告有关行政执法部门，并协助取证"⟩
theorem rule_f63ef00251ed_18 (e : Evidence) :
    (review check_f63ef00251ed_18 e = .missing ∨ review check_f63ef00251ed_18 e = .prohibited) ↔
    conflict check_f63ef00251ed_18 e := conflict_iff check_f63ef00251ed_18 e
example : tests check_f63ef00251ed_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
