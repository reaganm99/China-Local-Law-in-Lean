import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第三十三条（节选）　违反本条例规定的行为，国务院《历史文化名城名镇名村保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_52afc730ab25_33 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《历史文化名城名镇名村保护条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_52afc730ab25_33 (e : Evidence) (action : String) :
    (review check_52afc730ab25_33 e = .refer check_52afc730ab25_33.referral ↔
      ready check_52afc730ab25_33 e ∧ e.provision check_52afc730ab25_33.sources check_52afc730ab25_33.criterion = .yes) ∧
    (review check_52afc730ab25_33 e = .applyLocal action ↔ ready check_52afc730ab25_33 e ∧
      e.provision check_52afc730ab25_33.sources check_52afc730ab25_33.criterion = .no ∧
      ∃ c, check_52afc730ab25_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_52afc730ab25_33 e action
example : tests check_52afc730ab25_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十三条（节选）　违反本条例规定的行为，国务院《城市绿化条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_716b915a4f5e_33 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《城市绿化条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_716b915a4f5e_33 (e : Evidence) (action : String) :
    (review check_716b915a4f5e_33 e = .refer check_716b915a4f5e_33.referral ↔
      ready check_716b915a4f5e_33 e ∧ e.provision check_716b915a4f5e_33.sources check_716b915a4f5e_33.criterion = .yes) ∧
    (review check_716b915a4f5e_33 e = .applyLocal action ↔ ready check_716b915a4f5e_33 e ∧
      e.provision check_716b915a4f5e_33.sources check_716b915a4f5e_33.criterion = .no ∧
      ∃ c, check_716b915a4f5e_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_716b915a4f5e_33 e action
example : tests check_716b915a4f5e_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_41f11edd2e60_37 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_41f11edd2e60_37 (e : Evidence) (action : String) :
    (review check_41f11edd2e60_37 e = .refer check_41f11edd2e60_37.referral ↔
      ready check_41f11edd2e60_37 e ∧ e.provision check_41f11edd2e60_37.sources check_41f11edd2e60_37.criterion = .yes) ∧
    (review check_41f11edd2e60_37 e = .applyLocal action ↔ ready check_41f11edd2e60_37 e ∧
      e.provision check_41f11edd2e60_37.sources check_41f11edd2e60_37.criterion = .no ∧
      ∃ c, check_41f11edd2e60_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_41f11edd2e60_37 e action
example : tests check_41f11edd2e60_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第十九条（节选）　违反本条例规定的行为，《中华人民共和国森林法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_4df1c9f4b6f0_19 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国森林法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_4df1c9f4b6f0_19 (e : Evidence) (action : String) :
    (review check_4df1c9f4b6f0_19 e = .refer check_4df1c9f4b6f0_19.referral ↔
      ready check_4df1c9f4b6f0_19 e ∧ e.provision check_4df1c9f4b6f0_19.sources check_4df1c9f4b6f0_19.criterion = .yes) ∧
    (review check_4df1c9f4b6f0_19 e = .applyLocal action ↔ ready check_4df1c9f4b6f0_19 e ∧
      e.provision check_4df1c9f4b6f0_19.sources check_4df1c9f4b6f0_19.criterion = .no ∧
      ∃ c, check_4df1c9f4b6f0_19.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4df1c9f4b6f0_19 e action
example : tests check_4df1c9f4b6f0_19 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十九条（节选）　违反本条例规定的行为，《中华人民共和国特种设备安全法》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_cfd7fc1dd184_39 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国特种设备安全法》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_cfd7fc1dd184_39 (e : Evidence) (action : String) :
    (review check_cfd7fc1dd184_39 e = .refer check_cfd7fc1dd184_39.referral ↔
      ready check_cfd7fc1dd184_39 e ∧ e.provision check_cfd7fc1dd184_39.sources check_cfd7fc1dd184_39.criterion = .yes) ∧
    (review check_cfd7fc1dd184_39 e = .applyLocal action ↔ ready check_cfd7fc1dd184_39 e ∧
      e.provision check_cfd7fc1dd184_39.sources check_cfd7fc1dd184_39.criterion = .no ∧
      ∃ c, check_cfd7fc1dd184_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cfd7fc1dd184_39 e action
example : tests check_cfd7fc1dd184_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
