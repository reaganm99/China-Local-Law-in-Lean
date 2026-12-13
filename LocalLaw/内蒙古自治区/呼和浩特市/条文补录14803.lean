import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十二条（节选）　对有义务协助代表执行职务而拒绝履行义务的，故意干扰、阻碍代表执行职务的，有关单位应当予以批评教育直至行政处分。
条件与规范方向核对
-/
def check_271db2382d6f_42 : Rule :=
  ⟨"对有义务协助代表执行职务而拒绝履行义务的，故意干扰、阻碍代表执行职务", .condition, "有关单位", .duty, "予以批评教育直至行政处分"⟩
theorem rule_271db2382d6f_42 (e : Evidence) :
    (review check_271db2382d6f_42 e = .missing ∨ review check_271db2382d6f_42 e = .prohibited) ↔
    conflict check_271db2382d6f_42 e := conflict_iff check_271db2382d6f_42 e
example : tests check_271db2382d6f_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
