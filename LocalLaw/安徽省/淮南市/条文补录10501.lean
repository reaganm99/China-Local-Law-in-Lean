import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_418d09fd4e43_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处罚", none⟩
theorem rule_418d09fd4e43_32 (e : Evidence) (action : String) :
    (review check_418d09fd4e43_32 e = .refer check_418d09fd4e43_32.referral ↔
      ready check_418d09fd4e43_32 e ∧ e.provision check_418d09fd4e43_32.sources check_418d09fd4e43_32.criterion = .yes) ∧
    (review check_418d09fd4e43_32 e = .applyLocal action ↔ ready check_418d09fd4e43_32 e ∧
      e.provision check_418d09fd4e43_32.sources check_418d09fd4e43_32.criterion = .no ∧
      ∃ c, check_418d09fd4e43_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_418d09fd4e43_32 e action
example : tests check_418d09fd4e43_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_946d9b13395d_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处罚", none⟩
theorem rule_946d9b13395d_30 (e : Evidence) (action : String) :
    (review check_946d9b13395d_30 e = .refer check_946d9b13395d_30.referral ↔
      ready check_946d9b13395d_30 e ∧ e.provision check_946d9b13395d_30.sources check_946d9b13395d_30.criterion = .yes) ∧
    (review check_946d9b13395d_30 e = .applyLocal action ↔ ready check_946d9b13395d_30 e ∧
      e.provision check_946d9b13395d_30.sources check_946d9b13395d_30.criterion = .no ∧
      ∃ c, check_946d9b13395d_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_946d9b13395d_30 e action
example : tests check_946d9b13395d_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
