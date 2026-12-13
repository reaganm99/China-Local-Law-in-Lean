import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十四条（节选）　常务委员会审议撤销市人民政府规章的议案时，市人民政府应当派人到会听取意见，回答询问。
事项发生阶段核对
-/
def check_b974e8d83f89_64 : Rule :=
  ⟨"常务委员会审议撤销市人民政府规章的议案", .during, "市人民政府", .duty, "派人到会听取意见，回答询问"⟩
theorem rule_b974e8d83f89_64 (e : Evidence) :
    (review check_b974e8d83f89_64 e = .missing ∨ review check_b974e8d83f89_64 e = .prohibited) ↔
    conflict check_b974e8d83f89_64 e := conflict_iff check_b974e8d83f89_64 e
example : tests check_b974e8d83f89_64 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第十六条（节选）　本条例施行前购买的符合强制性国家标准的电动自行车未经登记的，应当自本条例施行之日起三个月内按照规定申请登记。
条件与规范方向核对
-/
def check_0d4b833aeb67_16 : Rule :=
  ⟨"本条例施行前购买的符合强制性国家标准的电动自行车未经登记", .condition, "", .duty, "自本条例施行之日起三个月内按照规定申请登记"⟩
theorem rule_0d4b833aeb67_16 (e : Evidence) :
    (review check_0d4b833aeb67_16 e = .missing ∨ review check_0d4b833aeb67_16 e = .prohibited) ↔
    conflict check_0d4b833aeb67_16 e := conflict_iff check_0d4b833aeb67_16 e
example : tests check_0d4b833aeb67_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
