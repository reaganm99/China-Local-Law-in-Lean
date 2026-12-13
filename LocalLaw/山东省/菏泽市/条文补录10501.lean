import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0a599f01b7f1_48 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0a599f01b7f1_48 (e : Evidence) (action : String) :
    (review check_0a599f01b7f1_48 e = .refer check_0a599f01b7f1_48.referral ↔
      ready check_0a599f01b7f1_48 e ∧ e.provision check_0a599f01b7f1_48.sources check_0a599f01b7f1_48.criterion = .yes) ∧
    (review check_0a599f01b7f1_48 e = .applyLocal action ↔ ready check_0a599f01b7f1_48 e ∧
      e.provision check_0a599f01b7f1_48.sources check_0a599f01b7f1_48.criterion = .no ∧
      ∃ c, check_0a599f01b7f1_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0a599f01b7f1_48 e action
example : tests check_0a599f01b7f1_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_8097b877f607_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_8097b877f607_38 (e : Evidence) (action : String) :
    (review check_8097b877f607_38 e = .refer check_8097b877f607_38.referral ↔
      ready check_8097b877f607_38 e ∧ e.provision check_8097b877f607_38.sources check_8097b877f607_38.criterion = .yes) ∧
    (review check_8097b877f607_38 e = .applyLocal action ↔ ready check_8097b877f607_38 e ∧
      e.provision check_8097b877f607_38.sources check_8097b877f607_38.criterion = .no ∧
      ∃ c, check_8097b877f607_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8097b877f607_38 e action
example : tests check_8097b877f607_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五十二条（节选）　违反本条例规定，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_27cc98f88101_52 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_27cc98f88101_52 (e : Evidence) (action : String) :
    (review check_27cc98f88101_52 e = .refer check_27cc98f88101_52.referral ↔
      ready check_27cc98f88101_52 e ∧ e.provision check_27cc98f88101_52.sources check_27cc98f88101_52.criterion = .yes) ∧
    (review check_27cc98f88101_52 e = .applyLocal action ↔ ready check_27cc98f88101_52 e ∧
      e.provision check_27cc98f88101_52.sources check_27cc98f88101_52.criterion = .no ∧
      ∃ c, check_27cc98f88101_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_27cc98f88101_52 e action
example : tests check_27cc98f88101_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_a34fb5399ec2_18 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", some ("法律、法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_a34fb5399ec2_18 (e : Evidence) (action : String) :
    (review check_a34fb5399ec2_18 e = .refer check_a34fb5399ec2_18.referral ↔
      ready check_a34fb5399ec2_18 e ∧ e.provision check_a34fb5399ec2_18.sources check_a34fb5399ec2_18.criterion = .yes) ∧
    (review check_a34fb5399ec2_18 e = .applyLocal action ↔ ready check_a34fb5399ec2_18 e ∧
      e.provision check_a34fb5399ec2_18.sources check_a34fb5399ec2_18.criterion = .no ∧
      ∃ c, check_a34fb5399ec2_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a34fb5399ec2_18 e action
example : tests check_a34fb5399ec2_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文节选
第十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_2939248d8d4e_14 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", some ("法律、法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_2939248d8d4e_14 (e : Evidence) (action : String) :
    (review check_2939248d8d4e_14 e = .refer check_2939248d8d4e_14.referral ↔
      ready check_2939248d8d4e_14 e ∧ e.provision check_2939248d8d4e_14.sources check_2939248d8d4e_14.criterion = .yes) ∧
    (review check_2939248d8d4e_14 e = .applyLocal action ↔ ready check_2939248d8d4e_14 e ∧
      e.provision check_2939248d8d4e_14.sources check_2939248d8d4e_14.criterion = .no ∧
      ∃ c, check_2939248d8d4e_14.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2939248d8d4e_14 e action
example : tests check_2939248d8d4e_14 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_051a3892848a_22 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", some ("法律、法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_051a3892848a_22 (e : Evidence) (action : String) :
    (review check_051a3892848a_22 e = .refer check_051a3892848a_22.referral ↔
      ready check_051a3892848a_22 e ∧ e.provision check_051a3892848a_22.sources check_051a3892848a_22.criterion = .yes) ∧
    (review check_051a3892848a_22 e = .applyLocal action ↔ ready check_051a3892848a_22 e ∧
      e.provision check_051a3892848a_22.sources check_051a3892848a_22.criterion = .no ∧
      ∃ c, check_051a3892848a_22.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_051a3892848a_22 e action
example : tests check_051a3892848a_22 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_e7f621587c86_22 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_e7f621587c86_22 (e : Evidence) (action : String) :
    (review check_e7f621587c86_22 e = .refer check_e7f621587c86_22.referral ↔
      ready check_e7f621587c86_22 e ∧ e.provision check_e7f621587c86_22.sources check_e7f621587c86_22.criterion = .yes) ∧
    (review check_e7f621587c86_22 e = .applyLocal action ↔ ready check_e7f621587c86_22 e ∧
      e.provision check_e7f621587c86_22.sources check_e7f621587c86_22.criterion = .no ∧
      ∃ c, check_e7f621587c86_22.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e7f621587c86_22 e action
example : tests check_e7f621587c86_22 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
