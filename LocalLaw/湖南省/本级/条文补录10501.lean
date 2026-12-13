import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，依照相关法律、行政法规处罚。
有外部责任规定时转引
-/
def check_2190882a59d1_34 : Rule :=
  ⟨"违反本条例规定", "法律、行政法规", "已有处罚规定的", "依照相关法律、行政法规处罚", none⟩
theorem rule_2190882a59d1_34 (e : Evidence) (action : String) :
    (review check_2190882a59d1_34 e = .refer check_2190882a59d1_34.referral ↔
      ready check_2190882a59d1_34 e ∧ e.provision check_2190882a59d1_34.sources check_2190882a59d1_34.criterion = .yes) ∧
    (review check_2190882a59d1_34 e = .applyLocal action ↔ ready check_2190882a59d1_34 e ∧
      e.provision check_2190882a59d1_34.sources check_2190882a59d1_34.criterion = .no ∧
      ∃ c, check_2190882a59d1_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2190882a59d1_34 e action
example : tests check_2190882a59d1_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e35dfb48d30c_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e35dfb48d30c_47 (e : Evidence) (action : String) :
    (review check_e35dfb48d30c_47 e = .refer check_e35dfb48d30c_47.referral ↔
      ready check_e35dfb48d30c_47 e ∧ e.provision check_e35dfb48d30c_47.sources check_e35dfb48d30c_47.criterion = .yes) ∧
    (review check_e35dfb48d30c_47 e = .applyLocal action ↔ ready check_e35dfb48d30c_47 e ∧
      e.provision check_e35dfb48d30c_47.sources check_e35dfb48d30c_47.criterion = .no ∧
      ∃ c, check_e35dfb48d30c_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e35dfb48d30c_47 e action
example : tests check_e35dfb48d30c_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
