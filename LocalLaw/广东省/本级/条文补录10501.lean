import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十八条（节选）　违反本条例规定的其他行为，《中华人民共和国海域使用管理法》等有关法律法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_fc170a2f30e4_38 : Rule :=
  ⟨"违反本条例规定的其他行为", "《中华人民共和国海域使用管理法》等有关法律法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_fc170a2f30e4_38 (e : Evidence) (action : String) :
    (review check_fc170a2f30e4_38 e = .refer check_fc170a2f30e4_38.referral ↔
      ready check_fc170a2f30e4_38 e ∧ e.provision check_fc170a2f30e4_38.sources check_fc170a2f30e4_38.criterion = .yes) ∧
    (review check_fc170a2f30e4_38 e = .applyLocal action ↔ ready check_fc170a2f30e4_38 e ∧
      e.provision check_fc170a2f30e4_38.sources check_fc170a2f30e4_38.criterion = .no ∧
      ∃ c, check_fc170a2f30e4_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fc170a2f30e4_38 e action
example : tests check_fc170a2f30e4_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_61ad0282761c_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_61ad0282761c_28 (e : Evidence) (action : String) :
    (review check_61ad0282761c_28 e = .refer check_61ad0282761c_28.referral ↔
      ready check_61ad0282761c_28 e ∧ e.provision check_61ad0282761c_28.sources check_61ad0282761c_28.criterion = .yes) ∧
    (review check_61ad0282761c_28 e = .applyLocal action ↔ ready check_61ad0282761c_28 e ∧
      e.provision check_61ad0282761c_28.sources check_61ad0282761c_28.criterion = .no ∧
      ∃ c, check_61ad0282761c_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_61ad0282761c_28 e action
example : tests check_61ad0282761c_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
