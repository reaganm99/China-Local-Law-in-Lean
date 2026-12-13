import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_ef5102b19337_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处罚", none⟩
theorem rule_ef5102b19337_38 (e : Evidence) (action : String) :
    (review check_ef5102b19337_38 e = .refer check_ef5102b19337_38.referral ↔
      ready check_ef5102b19337_38 e ∧ e.provision check_ef5102b19337_38.sources check_ef5102b19337_38.criterion = .yes) ∧
    (review check_ef5102b19337_38 e = .applyLocal action ↔ ready check_ef5102b19337_38 e ∧
      e.provision check_ef5102b19337_38.sources check_ef5102b19337_38.criterion = .no ∧
      ∃ c, check_ef5102b19337_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ef5102b19337_38 e action
example : tests check_ef5102b19337_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
