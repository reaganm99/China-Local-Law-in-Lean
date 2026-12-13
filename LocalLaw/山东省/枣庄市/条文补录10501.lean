import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_fbddfb168f8a_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_fbddfb168f8a_43 (e : Evidence) (action : String) :
    (review check_fbddfb168f8a_43 e = .refer check_fbddfb168f8a_43.referral ↔
      ready check_fbddfb168f8a_43 e ∧ e.provision check_fbddfb168f8a_43.sources check_fbddfb168f8a_43.criterion = .yes) ∧
    (review check_fbddfb168f8a_43 e = .applyLocal action ↔ ready check_fbddfb168f8a_43 e ∧
      e.provision check_fbddfb168f8a_43.sources check_fbddfb168f8a_43.criterion = .no ∧
      ∃ c, check_fbddfb168f8a_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fbddfb168f8a_43 e action
example : tests check_fbddfb168f8a_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_47f0f1481999_35 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_47f0f1481999_35 (e : Evidence) (action : String) :
    (review check_47f0f1481999_35 e = .refer check_47f0f1481999_35.referral ↔
      ready check_47f0f1481999_35 e ∧ e.provision check_47f0f1481999_35.sources check_47f0f1481999_35.criterion = .yes) ∧
    (review check_47f0f1481999_35 e = .applyLocal action ↔ ready check_47f0f1481999_35 e ∧
      e.provision check_47f0f1481999_35.sources check_47f0f1481999_35.criterion = .no ∧
      ∃ c, check_47f0f1481999_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_47f0f1481999_35 e action
example : tests check_47f0f1481999_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
