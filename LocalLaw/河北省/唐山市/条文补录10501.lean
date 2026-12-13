import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1880feb9a82f_49 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1880feb9a82f_49 (e : Evidence) (action : String) :
    (review check_1880feb9a82f_49 e = .refer check_1880feb9a82f_49.referral ↔
      ready check_1880feb9a82f_49 e ∧ e.provision check_1880feb9a82f_49.sources check_1880feb9a82f_49.criterion = .yes) ∧
    (review check_1880feb9a82f_49 e = .applyLocal action ↔ ready check_1880feb9a82f_49 e ∧
      e.provision check_1880feb9a82f_49.sources check_1880feb9a82f_49.criterion = .no ∧
      ∃ c, check_1880feb9a82f_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1880feb9a82f_49 e action
example : tests check_1880feb9a82f_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规和部门规章已有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_339beb2e424b_49 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规和部门规章", "已有法律责任规定的", "适用其规定", none⟩
theorem rule_339beb2e424b_49 (e : Evidence) (action : String) :
    (review check_339beb2e424b_49 e = .refer check_339beb2e424b_49.referral ↔
      ready check_339beb2e424b_49 e ∧ e.provision check_339beb2e424b_49.sources check_339beb2e424b_49.criterion = .yes) ∧
    (review check_339beb2e424b_49 e = .applyLocal action ↔ ready check_339beb2e424b_49 e ∧
      e.provision check_339beb2e424b_49.sources check_339beb2e424b_49.criterion = .no ∧
      ∃ c, check_339beb2e424b_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_339beb2e424b_49 e action
example : tests check_339beb2e424b_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_25c00395baee_75 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_25c00395baee_75 (e : Evidence) (action : String) :
    (review check_25c00395baee_75 e = .refer check_25c00395baee_75.referral ↔
      ready check_25c00395baee_75 e ∧ e.provision check_25c00395baee_75.sources check_25c00395baee_75.criterion = .yes) ∧
    (review check_25c00395baee_75 e = .applyLocal action ↔ ready check_25c00395baee_75 e ∧
      e.provision check_25c00395baee_75.sources check_25c00395baee_75.criterion = .no ∧
      ∃ c, check_25c00395baee_75.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_25c00395baee_75 e action
example : tests check_25c00395baee_75 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十五条（节选）　违反本条例规定，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_81ba530044de_45 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_81ba530044de_45 (e : Evidence) (action : String) :
    (review check_81ba530044de_45 e = .refer check_81ba530044de_45.referral ↔
      ready check_81ba530044de_45 e ∧ e.provision check_81ba530044de_45.sources check_81ba530044de_45.criterion = .yes) ∧
    (review check_81ba530044de_45 e = .applyLocal action ↔ ready check_81ba530044de_45 e ∧
      e.provision check_81ba530044de_45.sources check_81ba530044de_45.criterion = .no ∧
      ∃ c, check_81ba530044de_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_81ba530044de_45 e action
example : tests check_81ba530044de_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
