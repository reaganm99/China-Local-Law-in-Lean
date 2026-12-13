import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已作出明确处罚规定的，依其规定执行。
有外部责任规定时转引
-/
def check_d349e684a890_41 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "已作出明确处罚规定的", "依其规定执行", none⟩
theorem rule_d349e684a890_41 (e : Evidence) (action : String) :
    (review check_d349e684a890_41 e = .refer check_d349e684a890_41.referral ↔
      ready check_d349e684a890_41 e ∧ e.provision check_d349e684a890_41.sources check_d349e684a890_41.criterion = .yes) ∧
    (review check_d349e684a890_41 e = .applyLocal action ↔ ready check_d349e684a890_41 e ∧
      e.provision check_d349e684a890_41.sources check_d349e684a890_41.criterion = .no ∧
      ∃ c, check_d349e684a890_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d349e684a890_41 e action
example : tests check_d349e684a890_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
