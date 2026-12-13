import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_2f3a3e84ee96_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_2f3a3e84ee96_40 (e : Evidence) (action : String) :
    (review check_2f3a3e84ee96_40 e = .refer check_2f3a3e84ee96_40.referral ↔
      ready check_2f3a3e84ee96_40 e ∧ e.provision check_2f3a3e84ee96_40.sources check_2f3a3e84ee96_40.criterion = .yes) ∧
    (review check_2f3a3e84ee96_40 e = .applyLocal action ↔ ready check_2f3a3e84ee96_40 e ∧
      e.provision check_2f3a3e84ee96_40.sources check_2f3a3e84ee96_40.criterion = .no ∧
      ∃ c, check_2f3a3e84ee96_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2f3a3e84ee96_40 e action
example : tests check_2f3a3e84ee96_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
