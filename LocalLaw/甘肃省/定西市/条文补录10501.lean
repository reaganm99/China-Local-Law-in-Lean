import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，依照其规定执行。
有外部责任规定时转引
-/
def check_f61ebcd47d51_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处罚规定的", "依照其规定执行", none⟩
theorem rule_f61ebcd47d51_29 (e : Evidence) (action : String) :
    (review check_f61ebcd47d51_29 e = .refer check_f61ebcd47d51_29.referral ↔
      ready check_f61ebcd47d51_29 e ∧ e.provision check_f61ebcd47d51_29.sources check_f61ebcd47d51_29.criterion = .yes) ∧
    (review check_f61ebcd47d51_29 e = .applyLocal action ↔ ready check_f61ebcd47d51_29 e ∧
      e.provision check_f61ebcd47d51_29.sources check_f61ebcd47d51_29.criterion = .no ∧
      ∃ c, check_f61ebcd47d51_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f61ebcd47d51_29 e action
example : tests check_f61ebcd47d51_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
