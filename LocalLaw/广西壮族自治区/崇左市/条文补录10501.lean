import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_5f4d92354701_27 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有法律责任规定的", "依照其规定处理", none⟩
theorem rule_5f4d92354701_27 (e : Evidence) (action : String) :
    (review check_5f4d92354701_27 e = .refer check_5f4d92354701_27.referral ↔
      ready check_5f4d92354701_27 e ∧ e.provision check_5f4d92354701_27.sources check_5f4d92354701_27.criterion = .yes) ∧
    (review check_5f4d92354701_27 e = .applyLocal action ↔ ready check_5f4d92354701_27 e ∧
      e.provision check_5f4d92354701_27.sources check_5f4d92354701_27.criterion = .no ∧
      ∃ c, check_5f4d92354701_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5f4d92354701_27 e action
example : tests check_5f4d92354701_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
