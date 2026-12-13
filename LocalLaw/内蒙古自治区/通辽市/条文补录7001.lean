import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十六条（节选）　本条例规定的违法情形造成公共财产损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_a49dbf7bc2f6_46 : Rule :=
  ⟨"本条例规定的违法情形造成公共财产损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_a49dbf7bc2f6_46 (e : Evidence) :
    (review check_a49dbf7bc2f6_46 e = .missing ∨ review check_a49dbf7bc2f6_46 e = .prohibited) ↔
    conflict check_a49dbf7bc2f6_46 e := conflict_iff check_a49dbf7bc2f6_46 e
example : tests check_a49dbf7bc2f6_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十三条（节选）　发布肉牛种源广告的，广告主应当持有或者提供种畜禽生产经营许可证和营业执照。
条件与规范方向核对
-/
def check_0c2dd2b2e6f6_13 : Rule :=
  ⟨"发布肉牛种源广告", .condition, "广告主", .duty, "持有或者提供种畜禽生产经营许可证和营业执照"⟩
theorem rule_0c2dd2b2e6f6_13 (e : Evidence) :
    (review check_0c2dd2b2e6f6_13 e = .missing ∨ review check_0c2dd2b2e6f6_13 e = .prohibited) ↔
    conflict check_0c2dd2b2e6f6_13 e := conflict_iff check_0c2dd2b2e6f6_13 e
example : tests check_0c2dd2b2e6f6_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
