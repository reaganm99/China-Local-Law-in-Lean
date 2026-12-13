import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，按照相关规定处理。
有外部责任规定时转引
-/
def check_96e70077625b_54 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有法律责任规定的", "按照相关规定处理", none⟩
theorem rule_96e70077625b_54 (e : Evidence) (action : String) :
    (review check_96e70077625b_54 e = .refer check_96e70077625b_54.referral ↔
      ready check_96e70077625b_54 e ∧ e.provision check_96e70077625b_54.sources check_96e70077625b_54.criterion = .yes) ∧
    (review check_96e70077625b_54 e = .applyLocal action ↔ ready check_96e70077625b_54 e ∧
      e.provision check_96e70077625b_54.sources check_96e70077625b_54.criterion = .no ∧
      ∃ c, check_96e70077625b_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_96e70077625b_54 e action
example : tests check_96e70077625b_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
