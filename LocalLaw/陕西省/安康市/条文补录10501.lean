import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_70263bde4585_50 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_70263bde4585_50 (e : Evidence) (action : String) :
    (review check_70263bde4585_50 e = .refer check_70263bde4585_50.referral ↔
      ready check_70263bde4585_50 e ∧ e.provision check_70263bde4585_50.sources check_70263bde4585_50.criterion = .yes) ∧
    (review check_70263bde4585_50 e = .applyLocal action ↔ ready check_70263bde4585_50 e ∧
      e.provision check_70263bde4585_50.sources check_70263bde4585_50.criterion = .no ∧
      ∃ c, check_70263bde4585_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_70263bde4585_50 e action
example : tests check_70263bde4585_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
