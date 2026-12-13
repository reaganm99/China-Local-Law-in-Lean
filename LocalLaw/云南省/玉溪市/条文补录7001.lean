import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十二条（节选）　市人民政府拟提出的地方性法规案，涉及到主管部门之间职责界限不明确，或者意见分歧较大的，市人民政府应当负责协调，形成统一意见或者作出决定后再依法提出地方性法规案。
条件与规范方向核对
-/
def check_9585e9b28bbf_12 : Rule :=
  ⟨"市人民政府拟提出的地方性法规案，涉及到主管部门之间职责界限不明确，或者意见分歧较大", .condition, "市人民政府", .duty, "负责协调，形成统一意见或者作出决定后再依法提出地方性法规案"⟩
theorem rule_9585e9b28bbf_12 (e : Evidence) :
    (review check_9585e9b28bbf_12 e = .missing ∨ review check_9585e9b28bbf_12 e = .prohibited) ↔
    conflict check_9585e9b28bbf_12 e := conflict_iff check_9585e9b28bbf_12 e
example : tests check_9585e9b28bbf_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十二条（节选）　五年期满或者涉及转让需要变更用地主体和土地用途的，可以按照本条例第三十一条的规定办理；
条件与规范方向核对
-/
def check_bf961083adc0_32 : Rule :=
  ⟨"五年期满或者涉及转让需要变更用地主体和土地用途", .condition, "", .option, "按照本条例第三十一条的规定办理"⟩
theorem rule_bf961083adc0_32 (e : Evidence) :
    (review check_bf961083adc0_32 e = .missing ∨ review check_bf961083adc0_32 e = .prohibited) ↔
    conflict check_bf961083adc0_32 e := conflict_iff check_bf961083adc0_32 e
example : tests check_bf961083adc0_32 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
