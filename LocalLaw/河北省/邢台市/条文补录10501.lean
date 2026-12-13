import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_14e16e130e0d_45 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_14e16e130e0d_45 (e : Evidence) (action : String) :
    (review check_14e16e130e0d_45 e = .refer check_14e16e130e0d_45.referral ↔
      ready check_14e16e130e0d_45 e ∧ e.provision check_14e16e130e0d_45.sources check_14e16e130e0d_45.criterion = .yes) ∧
    (review check_14e16e130e0d_45 e = .applyLocal action ↔ ready check_14e16e130e0d_45 e ∧
      e.provision check_14e16e130e0d_45.sources check_14e16e130e0d_45.criterion = .no ∧
      ∃ c, check_14e16e130e0d_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_14e16e130e0d_45 e action
example : tests check_14e16e130e0d_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和本省地方性法规已有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_fe77a4f81f68_35 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和本省地方性法规", "已有处罚规定的", "适用其规定", none⟩
theorem rule_fe77a4f81f68_35 (e : Evidence) (action : String) :
    (review check_fe77a4f81f68_35 e = .refer check_fe77a4f81f68_35.referral ↔
      ready check_fe77a4f81f68_35 e ∧ e.provision check_fe77a4f81f68_35.sources check_fe77a4f81f68_35.criterion = .yes) ∧
    (review check_fe77a4f81f68_35 e = .applyLocal action ↔ ready check_fe77a4f81f68_35 e ∧
      e.provision check_fe77a4f81f68_35.sources check_fe77a4f81f68_35.criterion = .no ∧
      ∃ c, check_fe77a4f81f68_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fe77a4f81f68_35 e action
example : tests check_fe77a4f81f68_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
