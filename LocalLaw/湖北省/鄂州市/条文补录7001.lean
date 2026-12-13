import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十八条（节选）　建立犬只领养制度，弃养、没收或者无人认领的犬只，经检验合格的，可以由符合条件的单位和个人按照有关规定领养。
条件与规范方向核对
-/
def check_ed78a2cbabdc_28 : Rule :=
  ⟨"建立犬只领养制度，弃养、没收或者无人认领的犬只，经检验合格", .condition, "", .option, "由符合条件的单位和个人按照有关规定领养"⟩
theorem rule_ed78a2cbabdc_28 (e : Evidence) :
    (review check_ed78a2cbabdc_28 e = .missing ∨ review check_ed78a2cbabdc_28 e = .prohibited) ↔
    conflict check_ed78a2cbabdc_28 e := conflict_iff check_ed78a2cbabdc_28 e
example : tests check_ed78a2cbabdc_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
