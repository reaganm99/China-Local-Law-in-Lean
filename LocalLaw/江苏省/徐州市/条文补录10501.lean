import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_80715d826da0_75 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有处罚规定的", "依照其规定处罚", none⟩
theorem rule_80715d826da0_75 (e : Evidence) (action : String) :
    (review check_80715d826da0_75 e = .refer check_80715d826da0_75.referral ↔
      ready check_80715d826da0_75 e ∧ e.provision check_80715d826da0_75.sources check_80715d826da0_75.criterion = .yes) ∧
    (review check_80715d826da0_75 e = .applyLocal action ↔ ready check_80715d826da0_75 e ∧
      e.provision check_80715d826da0_75.sources check_80715d826da0_75.criterion = .no ∧
      ∃ c, check_80715d826da0_75.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_80715d826da0_75 e action
example : tests check_80715d826da0_75 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
