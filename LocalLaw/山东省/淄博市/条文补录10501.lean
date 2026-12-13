import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4e77e667146b_53 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_4e77e667146b_53 (e : Evidence) (action : String) :
    (review check_4e77e667146b_53 e = .refer check_4e77e667146b_53.referral ↔
      ready check_4e77e667146b_53 e ∧ e.provision check_4e77e667146b_53.sources check_4e77e667146b_53.criterion = .yes) ∧
    (review check_4e77e667146b_53 e = .applyLocal action ↔ ready check_4e77e667146b_53 e ∧
      e.provision check_4e77e667146b_53.sources check_4e77e667146b_53.criterion = .no ∧
      ∃ c, check_4e77e667146b_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4e77e667146b_53 e action
example : tests check_4e77e667146b_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_9e3a5f471a41_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_9e3a5f471a41_29 (e : Evidence) (action : String) :
    (review check_9e3a5f471a41_29 e = .refer check_9e3a5f471a41_29.referral ↔
      ready check_9e3a5f471a41_29 e ∧ e.provision check_9e3a5f471a41_29.sources check_9e3a5f471a41_29.criterion = .yes) ∧
    (review check_9e3a5f471a41_29 e = .applyLocal action ↔ ready check_9e3a5f471a41_29 e ∧
      e.provision check_9e3a5f471a41_29.sources check_9e3a5f471a41_29.criterion = .no ∧
      ∃ c, check_9e3a5f471a41_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9e3a5f471a41_29 e action
example : tests check_9e3a5f471a41_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_027ede070cb1_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_027ede070cb1_43 (e : Evidence) (action : String) :
    (review check_027ede070cb1_43 e = .refer check_027ede070cb1_43.referral ↔
      ready check_027ede070cb1_43 e ∧ e.provision check_027ede070cb1_43.sources check_027ede070cb1_43.criterion = .yes) ∧
    (review check_027ede070cb1_43 e = .applyLocal action ↔ ready check_027ede070cb1_43 e ∧
      e.provision check_027ede070cb1_43.sources check_027ede070cb1_43.criterion = .no ∧
      ∃ c, check_027ede070cb1_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_027ede070cb1_43 e action
example : tests check_027ede070cb1_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a706f4520460_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_a706f4520460_44 (e : Evidence) (action : String) :
    (review check_a706f4520460_44 e = .refer check_a706f4520460_44.referral ↔
      ready check_a706f4520460_44 e ∧ e.provision check_a706f4520460_44.sources check_a706f4520460_44.criterion = .yes) ∧
    (review check_a706f4520460_44 e = .applyLocal action ↔ ready check_a706f4520460_44 e ∧
      e.provision check_a706f4520460_44.sources check_a706f4520460_44.criterion = .no ∧
      ∃ c, check_a706f4520460_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a706f4520460_44 e action
example : tests check_a706f4520460_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a18af50f8859_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_a18af50f8859_44 (e : Evidence) (action : String) :
    (review check_a18af50f8859_44 e = .refer check_a18af50f8859_44.referral ↔
      ready check_a18af50f8859_44 e ∧ e.provision check_a18af50f8859_44.sources check_a18af50f8859_44.criterion = .yes) ∧
    (review check_a18af50f8859_44 e = .applyLocal action ↔ ready check_a18af50f8859_44 e ∧
      e.provision check_a18af50f8859_44.sources check_a18af50f8859_44.criterion = .no ∧
      ∃ c, check_a18af50f8859_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a18af50f8859_44 e action
example : tests check_a18af50f8859_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4acb9d271eeb_18 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4acb9d271eeb_18 (e : Evidence) (action : String) :
    (review check_4acb9d271eeb_18 e = .refer check_4acb9d271eeb_18.referral ↔
      ready check_4acb9d271eeb_18 e ∧ e.provision check_4acb9d271eeb_18.sources check_4acb9d271eeb_18.criterion = .yes) ∧
    (review check_4acb9d271eeb_18 e = .applyLocal action ↔ ready check_4acb9d271eeb_18 e ∧
      e.provision check_4acb9d271eeb_18.sources check_4acb9d271eeb_18.criterion = .no ∧
      ∃ c, check_4acb9d271eeb_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4acb9d271eeb_18 e action
example : tests check_4acb9d271eeb_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例的规定执行。
转引和本地补充规定
-/
def check_67190466cbb5_48 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", some ("法律、法规未规定法律责任的", "依照本条例的规定执行")⟩
theorem rule_67190466cbb5_48 (e : Evidence) (action : String) :
    (review check_67190466cbb5_48 e = .refer check_67190466cbb5_48.referral ↔
      ready check_67190466cbb5_48 e ∧ e.provision check_67190466cbb5_48.sources check_67190466cbb5_48.criterion = .yes) ∧
    (review check_67190466cbb5_48 e = .applyLocal action ↔ ready check_67190466cbb5_48 e ∧
      e.provision check_67190466cbb5_48.sources check_67190466cbb5_48.criterion = .no ∧
      ∃ c, check_67190466cbb5_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_67190466cbb5_48 e action
example : tests check_67190466cbb5_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_8036a5a74981_23 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_8036a5a74981_23 (e : Evidence) (action : String) :
    (review check_8036a5a74981_23 e = .refer check_8036a5a74981_23.referral ↔
      ready check_8036a5a74981_23 e ∧ e.provision check_8036a5a74981_23.sources check_8036a5a74981_23.criterion = .yes) ∧
    (review check_8036a5a74981_23 e = .applyLocal action ↔ ready check_8036a5a74981_23 e ∧
      e.provision check_8036a5a74981_23.sources check_8036a5a74981_23.criterion = .no ∧
      ∃ c, check_8036a5a74981_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8036a5a74981_23 e action
example : tests check_8036a5a74981_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
