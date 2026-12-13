import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十八条（节选）　超过规定期限报运出口的，必须重新报验。
条件与规范方向核对
-/
def check_f48e19602511_18 : Rule :=
  ⟨"超过规定期限报运出口", .condition, "", .duty, "重新报验"⟩
theorem rule_f48e19602511_18 (e : Evidence) :
    (review check_f48e19602511_18 e = .missing ∨ review check_f48e19602511_18 e = .prohibited) ↔
    conflict check_f48e19602511_18 e := conflict_iff check_f48e19602511_18 e
example : tests check_f48e19602511_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
