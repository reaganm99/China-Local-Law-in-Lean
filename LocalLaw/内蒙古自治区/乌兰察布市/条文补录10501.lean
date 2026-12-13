import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十七条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区农用薄膜污染防治条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_011a6b502191_17 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《内蒙古自治区农用薄膜污染防治条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_011a6b502191_17 (e : Evidence) (action : String) :
    (review check_011a6b502191_17 e = .refer check_011a6b502191_17.referral ↔
      ready check_011a6b502191_17 e ∧ e.provision check_011a6b502191_17.sources check_011a6b502191_17.criterion = .yes) ∧
    (review check_011a6b502191_17 e = .applyLocal action ↔ ready check_011a6b502191_17 e ∧
      e.provision check_011a6b502191_17.sources check_011a6b502191_17.criterion = .no ∧
      ∃ c, check_011a6b502191_17.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_011a6b502191_17 e action
example : tests check_011a6b502191_17 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十八条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》《内蒙古自治区城乡规划条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_4e29d5ce8ad7_48 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国城乡规划法》《内蒙古自治区城乡规划条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_4e29d5ce8ad7_48 (e : Evidence) (action : String) :
    (review check_4e29d5ce8ad7_48 e = .refer check_4e29d5ce8ad7_48.referral ↔
      ready check_4e29d5ce8ad7_48 e ∧ e.provision check_4e29d5ce8ad7_48.sources check_4e29d5ce8ad7_48.criterion = .yes) ∧
    (review check_4e29d5ce8ad7_48 e = .applyLocal action ↔ ready check_4e29d5ce8ad7_48 e ∧
      e.provision check_4e29d5ce8ad7_48.sources check_4e29d5ce8ad7_48.criterion = .no ∧
      ∃ c, check_4e29d5ce8ad7_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4e29d5ce8ad7_48 e action
example : tests check_4e29d5ce8ad7_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_2eef9ef52d6b_31 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_2eef9ef52d6b_31 (e : Evidence) (action : String) :
    (review check_2eef9ef52d6b_31 e = .refer check_2eef9ef52d6b_31.referral ↔
      ready check_2eef9ef52d6b_31 e ∧ e.provision check_2eef9ef52d6b_31.sources check_2eef9ef52d6b_31.criterion = .yes) ∧
    (review check_2eef9ef52d6b_31 e = .applyLocal action ↔ ready check_2eef9ef52d6b_31 e ∧
      e.provision check_2eef9ef52d6b_31.sources check_2eef9ef52d6b_31.criterion = .no ∧
      ∃ c, check_2eef9ef52d6b_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2eef9ef52d6b_31 e action
example : tests check_2eef9ef52d6b_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二十四条（节选）　违反本条例规定的行为，《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_bdf1d6c99213_24 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_bdf1d6c99213_24 (e : Evidence) (action : String) :
    (review check_bdf1d6c99213_24 e = .refer check_bdf1d6c99213_24.referral ↔
      ready check_bdf1d6c99213_24 e ∧ e.provision check_bdf1d6c99213_24.sources check_bdf1d6c99213_24.criterion = .yes) ∧
    (review check_bdf1d6c99213_24 e = .applyLocal action ↔ ready check_bdf1d6c99213_24 e ∧
      e.provision check_bdf1d6c99213_24.sources check_bdf1d6c99213_24.criterion = .no ∧
      ∃ c, check_bdf1d6c99213_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bdf1d6c99213_24 e action
example : tests check_bdf1d6c99213_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十九条（节选）　违反本条例规定的行为，国务院《物业管理条例》《内蒙古自治区物业管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_2220f4bfd8f0_39 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《物业管理条例》《内蒙古自治区物业管理条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_2220f4bfd8f0_39 (e : Evidence) (action : String) :
    (review check_2220f4bfd8f0_39 e = .refer check_2220f4bfd8f0_39.referral ↔
      ready check_2220f4bfd8f0_39 e ∧ e.provision check_2220f4bfd8f0_39.sources check_2220f4bfd8f0_39.criterion = .yes) ∧
    (review check_2220f4bfd8f0_39 e = .applyLocal action ↔ ready check_2220f4bfd8f0_39 e ∧
      e.provision check_2220f4bfd8f0_39.sources check_2220f4bfd8f0_39.criterion = .no ∧
      ∃ c, check_2220f4bfd8f0_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2220f4bfd8f0_39 e action
example : tests check_2220f4bfd8f0_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第二十六条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_0caaa235db99_26 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_0caaa235db99_26 (e : Evidence) (action : String) :
    (review check_0caaa235db99_26 e = .refer check_0caaa235db99_26.referral ↔
      ready check_0caaa235db99_26 e ∧ e.provision check_0caaa235db99_26.sources check_0caaa235db99_26.criterion = .yes) ∧
    (review check_0caaa235db99_26 e = .applyLocal action ↔ ready check_0caaa235db99_26 e ∧
      e.provision check_0caaa235db99_26.sources check_0caaa235db99_26.criterion = .no ∧
      ∃ c, check_0caaa235db99_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0caaa235db99_26 e action
example : tests check_0caaa235db99_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十三条（节选）　违反本条例规定的行为，《内蒙古自治区见义勇为人员奖励和保护条例》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9905b1f4c055_23 : Rule :=
  ⟨"违反本条例规定的行为", "《内蒙古自治区见义勇为人员奖励和保护条例》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9905b1f4c055_23 (e : Evidence) (action : String) :
    (review check_9905b1f4c055_23 e = .refer check_9905b1f4c055_23.referral ↔
      ready check_9905b1f4c055_23 e ∧ e.provision check_9905b1f4c055_23.sources check_9905b1f4c055_23.criterion = .yes) ∧
    (review check_9905b1f4c055_23 e = .applyLocal action ↔ ready check_9905b1f4c055_23 e ∧
      e.provision check_9905b1f4c055_23.sources check_9905b1f4c055_23.criterion = .no ∧
      ∃ c, check_9905b1f4c055_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9905b1f4c055_23 e action
example : tests check_9905b1f4c055_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十九条（节选）　违反本条例规定的行为，《中华人民共和国草原法》《中华人民共和国自然保护区条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_7453f5508b8e_19 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国草原法》《中华人民共和国自然保护区条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_7453f5508b8e_19 (e : Evidence) (action : String) :
    (review check_7453f5508b8e_19 e = .refer check_7453f5508b8e_19.referral ↔
      ready check_7453f5508b8e_19 e ∧ e.provision check_7453f5508b8e_19.sources check_7453f5508b8e_19.criterion = .yes) ∧
    (review check_7453f5508b8e_19 e = .applyLocal action ↔ ready check_7453f5508b8e_19 e ∧
      e.provision check_7453f5508b8e_19.sources check_7453f5508b8e_19.criterion = .no ∧
      ∃ c, check_7453f5508b8e_19.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7453f5508b8e_19 e action
example : tests check_7453f5508b8e_19 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
