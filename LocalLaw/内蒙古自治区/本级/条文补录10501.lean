import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_53686dbd0bf8_33 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_53686dbd0bf8_33 (e : Evidence) (action : String) :
    (review check_53686dbd0bf8_33 e = .refer check_53686dbd0bf8_33.referral ↔
      ready check_53686dbd0bf8_33 e ∧ e.provision check_53686dbd0bf8_33.sources check_53686dbd0bf8_33.criterion = .yes) ∧
    (review check_53686dbd0bf8_33 e = .applyLocal action ↔ ready check_53686dbd0bf8_33 e ∧
      e.provision check_53686dbd0bf8_33.sources check_53686dbd0bf8_33.criterion = .no ∧
      ∃ c, check_53686dbd0bf8_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_53686dbd0bf8_33 e action
example : tests check_53686dbd0bf8_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国气象法》、国务院《人工影响天气管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_7472505594c4_33 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国气象法》、国务院《人工影响天气管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_7472505594c4_33 (e : Evidence) (action : String) :
    (review check_7472505594c4_33 e = .refer check_7472505594c4_33.referral ↔
      ready check_7472505594c4_33 e ∧ e.provision check_7472505594c4_33.sources check_7472505594c4_33.criterion = .yes) ∧
    (review check_7472505594c4_33 e = .applyLocal action ↔ ready check_7472505594c4_33 e ∧
      e.provision check_7472505594c4_33.sources check_7472505594c4_33.criterion = .no ∧
      ∃ c, check_7472505594c4_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7472505594c4_33 e action
example : tests check_7472505594c4_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四十六条（节选）　违反本条例规定的行为，《中华人民共和国企业国有资产法》《中华人民共和国公司法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f2e590ff8ada_46 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国企业国有资产法》《中华人民共和国公司法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f2e590ff8ada_46 (e : Evidence) (action : String) :
    (review check_f2e590ff8ada_46 e = .refer check_f2e590ff8ada_46.referral ↔
      ready check_f2e590ff8ada_46 e ∧ e.provision check_f2e590ff8ada_46.sources check_f2e590ff8ada_46.criterion = .yes) ∧
    (review check_f2e590ff8ada_46 e = .applyLocal action ↔ ready check_f2e590ff8ada_46 e ∧
      e.provision check_f2e590ff8ada_46.sources check_f2e590ff8ada_46.criterion = .no ∧
      ∃ c, check_f2e590ff8ada_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f2e590ff8ada_46 e action
example : tests check_f2e590ff8ada_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国工会法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_29dc5e47fe27_28 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国工会法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_29dc5e47fe27_28 (e : Evidence) (action : String) :
    (review check_29dc5e47fe27_28 e = .refer check_29dc5e47fe27_28.referral ↔
      ready check_29dc5e47fe27_28 e ∧ e.provision check_29dc5e47fe27_28.sources check_29dc5e47fe27_28.criterion = .yes) ∧
    (review check_29dc5e47fe27_28 e = .applyLocal action ↔ ready check_29dc5e47fe27_28 e ∧
      e.provision check_29dc5e47fe27_28.sources check_29dc5e47fe27_28.criterion = .no ∧
      ∃ c, check_29dc5e47fe27_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_29dc5e47fe27_28 e action
example : tests check_29dc5e47fe27_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国促进科技成果转化法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f430d07044b0_38 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国促进科技成果转化法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f430d07044b0_38 (e : Evidence) (action : String) :
    (review check_f430d07044b0_38 e = .refer check_f430d07044b0_38.referral ↔
      ready check_f430d07044b0_38 e ∧ e.provision check_f430d07044b0_38.sources check_f430d07044b0_38.criterion = .yes) ∧
    (review check_f430d07044b0_38 e = .applyLocal action ↔ ready check_f430d07044b0_38 e ∧
      e.provision check_f430d07044b0_38.sources check_f430d07044b0_38.criterion = .no ∧
      ∃ c, check_f430d07044b0_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f430d07044b0_38 e action
example : tests check_f430d07044b0_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国劳动法》、《保障农民工工资支付条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_fc13c1e6f29c_47 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国劳动法》、《保障农民工工资支付条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_fc13c1e6f29c_47 (e : Evidence) (action : String) :
    (review check_fc13c1e6f29c_47 e = .refer check_fc13c1e6f29c_47.referral ↔
      ready check_fc13c1e6f29c_47 e ∧ e.provision check_fc13c1e6f29c_47.sources check_fc13c1e6f29c_47.criterion = .yes) ∧
    (review check_fc13c1e6f29c_47 e = .applyLocal action ↔ ready check_fc13c1e6f29c_47 e ∧
      e.provision check_fc13c1e6f29c_47.sources check_fc13c1e6f29c_47.criterion = .no ∧
      ∃ c, check_fc13c1e6f29c_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fc13c1e6f29c_47 e action
example : tests check_fc13c1e6f29c_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_853764cc5acd_34 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国文物保护法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_853764cc5acd_34 (e : Evidence) (action : String) :
    (review check_853764cc5acd_34 e = .refer check_853764cc5acd_34.referral ↔
      ready check_853764cc5acd_34 e ∧ e.provision check_853764cc5acd_34.sources check_853764cc5acd_34.criterion = .yes) ∧
    (review check_853764cc5acd_34 e = .applyLocal action ↔ ready check_853764cc5acd_34 e ∧
      e.provision check_853764cc5acd_34.sources check_853764cc5acd_34.criterion = .no ∧
      ∃ c, check_853764cc5acd_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_853764cc5acd_34 e action
example : tests check_853764cc5acd_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第四十六条（节选）　违反本条例规定的行为，《中华人民共和国公路法》、国务院《建设工程质量管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_a1c634755d37_46 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公路法》、国务院《建设工程质量管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_a1c634755d37_46 (e : Evidence) (action : String) :
    (review check_a1c634755d37_46 e = .refer check_a1c634755d37_46.referral ↔
      ready check_a1c634755d37_46 e ∧ e.provision check_a1c634755d37_46.sources check_a1c634755d37_46.criterion = .yes) ∧
    (review check_a1c634755d37_46 e = .applyLocal action ↔ ready check_a1c634755d37_46 e ∧
      e.provision check_a1c634755d37_46.sources check_a1c634755d37_46.criterion = .no ∧
      ∃ c, check_a1c634755d37_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a1c634755d37_46 e action
example : tests check_a1c634755d37_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十三条（节选）　违反本条例规定的行为，《中华人民共和国公路法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_4efbf2d4673e_43 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公路法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_4efbf2d4673e_43 (e : Evidence) (action : String) :
    (review check_4efbf2d4673e_43 e = .refer check_4efbf2d4673e_43.referral ↔
      ready check_4efbf2d4673e_43 e ∧ e.provision check_4efbf2d4673e_43.sources check_4efbf2d4673e_43.criterion = .yes) ∧
    (review check_4efbf2d4673e_43 e = .applyLocal action ↔ ready check_4efbf2d4673e_43 e ∧
      e.provision check_4efbf2d4673e_43.sources check_4efbf2d4673e_43.criterion = .no ∧
      ∃ c, check_4efbf2d4673e_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4efbf2d4673e_43 e action
example : tests check_4efbf2d4673e_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第七十三条（节选）　违反本条例规定的行为，《中华人民共和国老年人权益保障法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_91f81fe3da07_73 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国老年人权益保障法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_91f81fe3da07_73 (e : Evidence) (action : String) :
    (review check_91f81fe3da07_73 e = .refer check_91f81fe3da07_73.referral ↔
      ready check_91f81fe3da07_73 e ∧ e.provision check_91f81fe3da07_73.sources check_91f81fe3da07_73.criterion = .yes) ∧
    (review check_91f81fe3da07_73 e = .applyLocal action ↔ ready check_91f81fe3da07_73 e ∧
      e.provision check_91f81fe3da07_73.sources check_91f81fe3da07_73.criterion = .no ∧
      ∃ c, check_91f81fe3da07_73.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_91f81fe3da07_73 e action
example : tests check_91f81fe3da07_73 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十六条（节选）　违反本条例规定的行为，《中华人民共和国公路法》、国务院《公路安全保护条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_96b796410faf_56 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公路法》、国务院《公路安全保护条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_96b796410faf_56 (e : Evidence) (action : String) :
    (review check_96b796410faf_56 e = .refer check_96b796410faf_56.referral ↔
      ready check_96b796410faf_56 e ∧ e.provision check_96b796410faf_56.sources check_96b796410faf_56.criterion = .yes) ∧
    (review check_96b796410faf_56 e = .applyLocal action ↔ ready check_96b796410faf_56 e ∧
      e.provision check_96b796410faf_56.sources check_96b796410faf_56.criterion = .no ∧
      ∃ c, check_96b796410faf_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_96b796410faf_56 e action
example : tests check_96b796410faf_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第三十一条（节选）　违反本条例规定，《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_0448ab8b6778_31 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_0448ab8b6778_31 (e : Evidence) (action : String) :
    (review check_0448ab8b6778_31 e = .refer check_0448ab8b6778_31.referral ↔
      ready check_0448ab8b6778_31 e ∧ e.provision check_0448ab8b6778_31.sources check_0448ab8b6778_31.criterion = .yes) ∧
    (review check_0448ab8b6778_31 e = .applyLocal action ↔ ready check_0448ab8b6778_31 e ∧
      e.provision check_0448ab8b6778_31.sources check_0448ab8b6778_31.criterion = .no ∧
      ∃ c, check_0448ab8b6778_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0448ab8b6778_31 e action
example : tests check_0448ab8b6778_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第三十条（节选）　违反本条例规定的行为，《中华人民共和国母婴保健法》、《中华人民共和国人口与计划生育法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_196bc935b676_30 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国母婴保健法》、《中华人民共和国人口与计划生育法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_196bc935b676_30 (e : Evidence) (action : String) :
    (review check_196bc935b676_30 e = .refer check_196bc935b676_30.referral ↔
      ready check_196bc935b676_30 e ∧ e.provision check_196bc935b676_30.sources check_196bc935b676_30.criterion = .yes) ∧
    (review check_196bc935b676_30 e = .applyLocal action ↔ ready check_196bc935b676_30 e ∧
      e.provision check_196bc935b676_30.sources check_196bc935b676_30.criterion = .no ∧
      ∃ c, check_196bc935b676_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_196bc935b676_30 e action
example : tests check_196bc935b676_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_66d365ca3cf3_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_66d365ca3cf3_40 (e : Evidence) (action : String) :
    (review check_66d365ca3cf3_40 e = .refer check_66d365ca3cf3_40.referral ↔
      ready check_66d365ca3cf3_40 e ∧ e.provision check_66d365ca3cf3_40.sources check_66d365ca3cf3_40.criterion = .yes) ∧
    (review check_66d365ca3cf3_40 e = .applyLocal action ↔ ready check_66d365ca3cf3_40 e ∧
      e.provision check_66d365ca3cf3_40.sources check_66d365ca3cf3_40.criterion = .no ∧
      ∃ c, check_66d365ca3cf3_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_66d365ca3cf3_40 e action
example : tests check_66d365ca3cf3_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第五十条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_36263f3e8730_50 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_36263f3e8730_50 (e : Evidence) (action : String) :
    (review check_36263f3e8730_50 e = .refer check_36263f3e8730_50.referral ↔
      ready check_36263f3e8730_50 e ∧ e.provision check_36263f3e8730_50.sources check_36263f3e8730_50.criterion = .yes) ∧
    (review check_36263f3e8730_50 e = .applyLocal action ↔ ready check_36263f3e8730_50 e ∧
      e.provision check_36263f3e8730_50.sources check_36263f3e8730_50.criterion = .no ∧
      ∃ c, check_36263f3e8730_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_36263f3e8730_50 e action
example : tests check_36263f3e8730_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9e57b1f6a8cd_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9e57b1f6a8cd_40 (e : Evidence) (action : String) :
    (review check_9e57b1f6a8cd_40 e = .refer check_9e57b1f6a8cd_40.referral ↔
      ready check_9e57b1f6a8cd_40 e ∧ e.provision check_9e57b1f6a8cd_40.sources check_9e57b1f6a8cd_40.criterion = .yes) ∧
    (review check_9e57b1f6a8cd_40 e = .applyLocal action ↔ ready check_9e57b1f6a8cd_40 e ∧
      e.provision check_9e57b1f6a8cd_40.sources check_9e57b1f6a8cd_40.criterion = .no ∧
      ∃ c, check_9e57b1f6a8cd_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9e57b1f6a8cd_40 e action
example : tests check_9e57b1f6a8cd_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_68fb8c479f28_35 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_68fb8c479f28_35 (e : Evidence) (action : String) :
    (review check_68fb8c479f28_35 e = .refer check_68fb8c479f28_35.referral ↔
      ready check_68fb8c479f28_35 e ∧ e.provision check_68fb8c479f28_35.sources check_68fb8c479f28_35.criterion = .yes) ∧
    (review check_68fb8c479f28_35 e = .applyLocal action ↔ ready check_68fb8c479f28_35 e ∧
      e.provision check_68fb8c479f28_35.sources check_68fb8c479f28_35.criterion = .no ∧
      ∃ c, check_68fb8c479f28_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_68fb8c479f28_35 e action
example : tests check_68fb8c479f28_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五十九条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_cb61adabdd67_59 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国城乡规划法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_cb61adabdd67_59 (e : Evidence) (action : String) :
    (review check_cb61adabdd67_59 e = .refer check_cb61adabdd67_59.referral ↔
      ready check_cb61adabdd67_59 e ∧ e.provision check_cb61adabdd67_59.sources check_cb61adabdd67_59.criterion = .yes) ∧
    (review check_cb61adabdd67_59 e = .applyLocal action ↔ ready check_cb61adabdd67_59 e ∧
      e.provision check_cb61adabdd67_59.sources check_cb61adabdd67_59.criterion = .no ∧
      ∃ c, check_cb61adabdd67_59.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cb61adabdd67_59 e action
example : tests check_cb61adabdd67_59 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第四十九条（节选）　违反本条例规定的行为，国务院《城市绿化条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_06852a159302_49 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《城市绿化条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_06852a159302_49 (e : Evidence) (action : String) :
    (review check_06852a159302_49 e = .refer check_06852a159302_49.referral ↔
      ready check_06852a159302_49 e ∧ e.provision check_06852a159302_49.sources check_06852a159302_49.criterion = .yes) ∧
    (review check_06852a159302_49 e = .applyLocal action ↔ ready check_06852a159302_49 e ∧
      e.provision check_06852a159302_49.sources check_06852a159302_49.criterion = .no ∧
      ∃ c, check_06852a159302_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_06852a159302_49 e action
example : tests check_06852a159302_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十五条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_d4b55fb3a4a9_65 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_d4b55fb3a4a9_65 (e : Evidence) (action : String) :
    (review check_d4b55fb3a4a9_65 e = .refer check_d4b55fb3a4a9_65.referral ↔
      ready check_d4b55fb3a4a9_65 e ∧ e.provision check_d4b55fb3a4a9_65.sources check_d4b55fb3a4a9_65.criterion = .yes) ∧
    (review check_d4b55fb3a4a9_65 e = .applyLocal action ↔ ready check_d4b55fb3a4a9_65 e ∧
      e.provision check_d4b55fb3a4a9_65.sources check_d4b55fb3a4a9_65.criterion = .no ∧
      ∃ c, check_d4b55fb3a4a9_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d4b55fb3a4a9_65 e action
example : tests check_d4b55fb3a4a9_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f312c8f03281_31 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f312c8f03281_31 (e : Evidence) (action : String) :
    (review check_f312c8f03281_31 e = .refer check_f312c8f03281_31.referral ↔
      ready check_f312c8f03281_31 e ∧ e.provision check_f312c8f03281_31.sources check_f312c8f03281_31.criterion = .yes) ∧
    (review check_f312c8f03281_31 e = .applyLocal action ↔ ready check_f312c8f03281_31 e ∧
      e.provision check_f312c8f03281_31.sources check_f312c8f03281_31.criterion = .no ∧
      ∃ c, check_f312c8f03281_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f312c8f03281_31 e action
example : tests check_f312c8f03281_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第五十二条（节选）　违反本办法规定的行为，《中华人民共和国体育法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_35eaa63dfc74_52 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国体育法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_35eaa63dfc74_52 (e : Evidence) (action : String) :
    (review check_35eaa63dfc74_52 e = .refer check_35eaa63dfc74_52.referral ↔
      ready check_35eaa63dfc74_52 e ∧ e.provision check_35eaa63dfc74_52.sources check_35eaa63dfc74_52.criterion = .yes) ∧
    (review check_35eaa63dfc74_52 e = .applyLocal action ↔ ready check_35eaa63dfc74_52 e ∧
      e.provision check_35eaa63dfc74_52.sources check_35eaa63dfc74_52.criterion = .no ∧
      ∃ c, check_35eaa63dfc74_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_35eaa63dfc74_52 e action
example : tests check_35eaa63dfc74_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十六条（节选）　违反本办法规定的行为，《中华人民共和国农村土地承包法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_b4e427d19eb2_36 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国农村土地承包法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_b4e427d19eb2_36 (e : Evidence) (action : String) :
    (review check_b4e427d19eb2_36 e = .refer check_b4e427d19eb2_36.referral ↔
      ready check_b4e427d19eb2_36 e ∧ e.provision check_b4e427d19eb2_36.sources check_b4e427d19eb2_36.criterion = .yes) ∧
    (review check_b4e427d19eb2_36 e = .applyLocal action ↔ ready check_b4e427d19eb2_36 e ∧
      e.provision check_b4e427d19eb2_36.sources check_b4e427d19eb2_36.criterion = .no ∧
      ∃ c, check_b4e427d19eb2_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b4e427d19eb2_36 e action
example : tests check_b4e427d19eb2_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十七条（节选）　违反本办法规定的行为，《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_6e04ed47fe64_67 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_6e04ed47fe64_67 (e : Evidence) (action : String) :
    (review check_6e04ed47fe64_67 e = .refer check_6e04ed47fe64_67.referral ↔
      ready check_6e04ed47fe64_67 e ∧ e.provision check_6e04ed47fe64_67.sources check_6e04ed47fe64_67.criterion = .yes) ∧
    (review check_6e04ed47fe64_67 e = .applyLocal action ↔ ready check_6e04ed47fe64_67 e ∧
      e.provision check_6e04ed47fe64_67.sources check_6e04ed47fe64_67.criterion = .no ∧
      ∃ c, check_6e04ed47fe64_67.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6e04ed47fe64_67 e action
example : tests check_6e04ed47fe64_67 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十八条（节选）　违反本办法规定的行为，《中华人民共和国妇女权益保障法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f4b089e6a679_68 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国妇女权益保障法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f4b089e6a679_68 (e : Evidence) (action : String) :
    (review check_f4b089e6a679_68 e = .refer check_f4b089e6a679_68.referral ↔
      ready check_f4b089e6a679_68 e ∧ e.provision check_f4b089e6a679_68.sources check_f4b089e6a679_68.criterion = .yes) ∧
    (review check_f4b089e6a679_68 e = .applyLocal action ↔ ready check_f4b089e6a679_68 e ∧
      e.provision check_f4b089e6a679_68.sources check_f4b089e6a679_68.criterion = .no ∧
      ∃ c, check_f4b089e6a679_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f4b089e6a679_68 e action
example : tests check_f4b089e6a679_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十七条（节选）　违反本办法规定的行为，《中华人民共和国工会法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f543a1a9dfc6_47 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国工会法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f543a1a9dfc6_47 (e : Evidence) (action : String) :
    (review check_f543a1a9dfc6_47 e = .refer check_f543a1a9dfc6_47.referral ↔
      ready check_f543a1a9dfc6_47 e ∧ e.provision check_f543a1a9dfc6_47.sources check_f543a1a9dfc6_47.criterion = .yes) ∧
    (review check_f543a1a9dfc6_47 e = .applyLocal action ↔ ready check_f543a1a9dfc6_47 e ∧
      e.provision check_f543a1a9dfc6_47.sources check_f543a1a9dfc6_47.criterion = .no ∧
      ∃ c, check_f543a1a9dfc6_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f543a1a9dfc6_47 e action
example : tests check_f543a1a9dfc6_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第二十一条（节选）　违反本办法规定的行为，《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_a6b2de6fe3bb_21 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_a6b2de6fe3bb_21 (e : Evidence) (action : String) :
    (review check_a6b2de6fe3bb_21 e = .refer check_a6b2de6fe3bb_21.referral ↔
      ready check_a6b2de6fe3bb_21 e ∧ e.provision check_a6b2de6fe3bb_21.sources check_a6b2de6fe3bb_21.criterion = .yes) ∧
    (review check_a6b2de6fe3bb_21 e = .applyLocal action ↔ ready check_a6b2de6fe3bb_21 e ∧
      e.provision check_a6b2de6fe3bb_21.sources check_a6b2de6fe3bb_21.criterion = .no ∧
      ∃ c, check_a6b2de6fe3bb_21.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a6b2de6fe3bb_21 e action
example : tests check_a6b2de6fe3bb_21 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十三条（节选）　违反本办法规定的行为，教师法和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_ffca3d5b83f3_23 : Rule :=
  ⟨"违反本办法规定的行为", "教师法和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_ffca3d5b83f3_23 (e : Evidence) (action : String) :
    (review check_ffca3d5b83f3_23 e = .refer check_ffca3d5b83f3_23.referral ↔
      ready check_ffca3d5b83f3_23 e ∧ e.provision check_ffca3d5b83f3_23.sources check_ffca3d5b83f3_23.criterion = .yes) ∧
    (review check_ffca3d5b83f3_23 e = .applyLocal action ↔ ready check_ffca3d5b83f3_23 e ∧
      e.provision check_ffca3d5b83f3_23.sources check_ffca3d5b83f3_23.criterion = .no ∧
      ∃ c, check_ffca3d5b83f3_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ffca3d5b83f3_23 e action
example : tests check_ffca3d5b83f3_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五十二条（节选）　违反本办法规定的行为，《中华人民共和国森林法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_b5fc6387a56f_52 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国森林法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_b5fc6387a56f_52 (e : Evidence) (action : String) :
    (review check_b5fc6387a56f_52 e = .refer check_b5fc6387a56f_52.referral ↔
      ready check_b5fc6387a56f_52 e ∧ e.provision check_b5fc6387a56f_52.sources check_b5fc6387a56f_52.criterion = .yes) ∧
    (review check_b5fc6387a56f_52 e = .applyLocal action ↔ ready check_b5fc6387a56f_52 e ∧
      e.provision check_b5fc6387a56f_52.sources check_b5fc6387a56f_52.criterion = .no ∧
      ∃ c, check_b5fc6387a56f_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b5fc6387a56f_52 e action
example : tests check_b5fc6387a56f_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第五十二条（节选）　违反本办法规定的行为，《中华人民共和国残疾人保障法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_19b0aed66228_52 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国残疾人保障法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_19b0aed66228_52 (e : Evidence) (action : String) :
    (review check_19b0aed66228_52 e = .refer check_19b0aed66228_52.referral ↔
      ready check_19b0aed66228_52 e ∧ e.provision check_19b0aed66228_52.sources check_19b0aed66228_52.criterion = .yes) ∧
    (review check_19b0aed66228_52 e = .applyLocal action ↔ ready check_19b0aed66228_52 e ∧
      e.provision check_19b0aed66228_52.sources check_19b0aed66228_52.criterion = .no ∧
      ∃ c, check_19b0aed66228_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_19b0aed66228_52 e action
example : tests check_19b0aed66228_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第三十条（节选）　违反本办法规定的行为，《中华人民共和国母婴保健法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_1465f11e94df_30 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国母婴保健法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_1465f11e94df_30 (e : Evidence) (action : String) :
    (review check_1465f11e94df_30 e = .refer check_1465f11e94df_30.referral ↔
      ready check_1465f11e94df_30 e ∧ e.provision check_1465f11e94df_30.sources check_1465f11e94df_30.criterion = .yes) ∧
    (review check_1465f11e94df_30 e = .applyLocal action ↔ ready check_1465f11e94df_30 e ∧
      e.provision check_1465f11e94df_30.sources check_1465f11e94df_30.criterion = .no ∧
      ∃ c, check_1465f11e94df_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1465f11e94df_30 e action
example : tests check_1465f11e94df_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十八条（节选）　违反本办法规定的行为，《中华人民共和国水法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f3810f119ebd_38 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国水法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f3810f119ebd_38 (e : Evidence) (action : String) :
    (review check_f3810f119ebd_38 e = .refer check_f3810f119ebd_38.referral ↔
      ready check_f3810f119ebd_38 e ∧ e.provision check_f3810f119ebd_38.sources check_f3810f119ebd_38.criterion = .yes) ∧
    (review check_f3810f119ebd_38 e = .applyLocal action ↔ ready check_f3810f119ebd_38 e ∧
      e.provision check_f3810f119ebd_38.sources check_f3810f119ebd_38.criterion = .no ∧
      ∃ c, check_f3810f119ebd_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f3810f119ebd_38 e action
example : tests check_f3810f119ebd_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十八条（节选）　违反本办法规定的行为，《中华人民共和国献血法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_e00354ccbff2_18 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国献血法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_e00354ccbff2_18 (e : Evidence) (action : String) :
    (review check_e00354ccbff2_18 e = .refer check_e00354ccbff2_18.referral ↔
      ready check_e00354ccbff2_18 e ∧ e.provision check_e00354ccbff2_18.sources check_e00354ccbff2_18.criterion = .yes) ∧
    (review check_e00354ccbff2_18 e = .applyLocal action ↔ ready check_e00354ccbff2_18 e ∧
      e.provision check_e00354ccbff2_18.sources check_e00354ccbff2_18.criterion = .no ∧
      ∃ c, check_e00354ccbff2_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e00354ccbff2_18 e action
example : tests check_e00354ccbff2_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十四条（节选）　违反本办法规定的行为，《中华人民共和国节约能源法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_bba3928a378a_54 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国节约能源法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_bba3928a378a_54 (e : Evidence) (action : String) :
    (review check_bba3928a378a_54 e = .refer check_bba3928a378a_54.referral ↔
      ready check_bba3928a378a_54 e ∧ e.provision check_bba3928a378a_54.sources check_bba3928a378a_54.criterion = .yes) ∧
    (review check_bba3928a378a_54 e = .applyLocal action ↔ ready check_bba3928a378a_54 e ∧
      e.provision check_bba3928a378a_54.sources check_bba3928a378a_54.criterion = .no ∧
      ∃ c, check_bba3928a378a_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bba3928a378a_54 e action
example : tests check_bba3928a378a_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第四十一条（节选）　违反本条例规定的行为，《中华人民共和国就业促进法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_2f69495977ac_41 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国就业促进法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_2f69495977ac_41 (e : Evidence) (action : String) :
    (review check_2f69495977ac_41 e = .refer check_2f69495977ac_41.referral ↔
      ready check_2f69495977ac_41 e ∧ e.provision check_2f69495977ac_41.sources check_2f69495977ac_41.criterion = .yes) ∧
    (review check_2f69495977ac_41 e = .applyLocal action ↔ ready check_2f69495977ac_41 e ∧
      e.provision check_2f69495977ac_41.sources check_2f69495977ac_41.criterion = .no ∧
      ∃ c, check_2f69495977ac_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2f69495977ac_41 e action
example : tests check_2f69495977ac_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第二十四条（节选）　违反本条例规定的行为，《中华人民共和国水法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_41255d3280e0_24 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_41255d3280e0_24 (e : Evidence) (action : String) :
    (review check_41255d3280e0_24 e = .refer check_41255d3280e0_24.referral ↔
      ready check_41255d3280e0_24 e ∧ e.provision check_41255d3280e0_24.sources check_41255d3280e0_24.criterion = .yes) ∧
    (review check_41255d3280e0_24 e = .applyLocal action ↔ ready check_41255d3280e0_24 e ∧
      e.provision check_41255d3280e0_24.sources check_41255d3280e0_24.criterion = .no ∧
      ∃ c, check_41255d3280e0_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_41255d3280e0_24 e action
example : tests check_41255d3280e0_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第五十条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_7a8372014cb8_50 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_7a8372014cb8_50 (e : Evidence) (action : String) :
    (review check_7a8372014cb8_50 e = .refer check_7a8372014cb8_50.referral ↔
      ready check_7a8372014cb8_50 e ∧ e.provision check_7a8372014cb8_50.sources check_7a8372014cb8_50.criterion = .yes) ∧
    (review check_7a8372014cb8_50 e = .applyLocal action ↔ ready check_7a8372014cb8_50 e ∧
      e.provision check_7a8372014cb8_50.sources check_7a8372014cb8_50.criterion = .no ∧
      ∃ c, check_7a8372014cb8_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7a8372014cb8_50 e action
example : tests check_7a8372014cb8_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第六十五条（节选）　违反本条例规定的行为，《中华人民共和国旅游法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_0a3696357db0_65 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国旅游法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_0a3696357db0_65 (e : Evidence) (action : String) :
    (review check_0a3696357db0_65 e = .refer check_0a3696357db0_65.referral ↔
      ready check_0a3696357db0_65 e ∧ e.provision check_0a3696357db0_65.sources check_0a3696357db0_65.criterion = .yes) ∧
    (review check_0a3696357db0_65 e = .applyLocal action ↔ ready check_0a3696357db0_65 e ∧
      e.provision check_0a3696357db0_65.sources check_0a3696357db0_65.criterion = .no ∧
      ∃ c, check_0a3696357db0_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0a3696357db0_65 e action
example : tests check_0a3696357db0_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第四十二条（节选）　违反本条例规定的行为，《中华人民共和国无障碍环境建设法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_98fb0441b9e6_42 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国无障碍环境建设法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_98fb0441b9e6_42 (e : Evidence) (action : String) :
    (review check_98fb0441b9e6_42 e = .refer check_98fb0441b9e6_42.referral ↔
      ready check_98fb0441b9e6_42 e ∧ e.provision check_98fb0441b9e6_42.sources check_98fb0441b9e6_42.criterion = .yes) ∧
    (review check_98fb0441b9e6_42 e = .applyLocal action ↔ ready check_98fb0441b9e6_42 e ∧
      e.provision check_98fb0441b9e6_42.sources check_98fb0441b9e6_42.criterion = .no ∧
      ∃ c, check_98fb0441b9e6_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_98fb0441b9e6_42 e action
example : tests check_98fb0441b9e6_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国标准化法》和国家有关法律、法规已作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_b8d13eb8ca14_35 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国标准化法》和国家有关法律、法规", "已作出具体处罚规定的", "从其规定", none⟩
theorem rule_b8d13eb8ca14_35 (e : Evidence) (action : String) :
    (review check_b8d13eb8ca14_35 e = .refer check_b8d13eb8ca14_35.referral ↔
      ready check_b8d13eb8ca14_35 e ∧ e.provision check_b8d13eb8ca14_35.sources check_b8d13eb8ca14_35.criterion = .yes) ∧
    (review check_b8d13eb8ca14_35 e = .applyLocal action ↔ ready check_b8d13eb8ca14_35 e ∧
      e.provision check_b8d13eb8ca14_35.sources check_b8d13eb8ca14_35.criterion = .no ∧
      ∃ c, check_b8d13eb8ca14_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b8d13eb8ca14_35 e action
example : tests check_b8d13eb8ca14_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十五条（节选）　违反本条例规定的行为，《中华人民共和国档案法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_83290b3f8b79_55 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国档案法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_83290b3f8b79_55 (e : Evidence) (action : String) :
    (review check_83290b3f8b79_55 e = .refer check_83290b3f8b79_55.referral ↔
      ready check_83290b3f8b79_55 e ∧ e.provision check_83290b3f8b79_55.sources check_83290b3f8b79_55.criterion = .yes) ∧
    (review check_83290b3f8b79_55 e = .applyLocal action ↔ ready check_83290b3f8b79_55 e ∧
      e.provision check_83290b3f8b79_55.sources check_83290b3f8b79_55.criterion = .no ∧
      ∃ c, check_83290b3f8b79_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_83290b3f8b79_55 e action
example : tests check_83290b3f8b79_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十五条（节选）　违反本条例规定的行为，《中华人民共和国民营经济促进法》和国家有关法律、法规已经有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_0905180b55ea_55 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国民营经济促进法》和国家有关法律、法规", "已经有法律责任规定的", "从其规定", none⟩
theorem rule_0905180b55ea_55 (e : Evidence) (action : String) :
    (review check_0905180b55ea_55 e = .refer check_0905180b55ea_55.referral ↔
      ready check_0905180b55ea_55 e ∧ e.provision check_0905180b55ea_55.sources check_0905180b55ea_55.criterion = .yes) ∧
    (review check_0905180b55ea_55 e = .applyLocal action ↔ ready check_0905180b55ea_55 e ∧
      e.provision check_0905180b55ea_55.sources check_0905180b55ea_55.criterion = .no ∧
      ∃ c, check_0905180b55ea_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0905180b55ea_55 e action
example : tests check_0905180b55ea_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国气象法》《气象灾害防御条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_eb56db333575_31 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国气象法》《气象灾害防御条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_eb56db333575_31 (e : Evidence) (action : String) :
    (review check_eb56db333575_31 e = .refer check_eb56db333575_31.referral ↔
      ready check_eb56db333575_31 e ∧ e.provision check_eb56db333575_31.sources check_eb56db333575_31.criterion = .yes) ∧
    (review check_eb56db333575_31 e = .applyLocal action ↔ ready check_eb56db333575_31 e ∧
      e.provision check_eb56db333575_31.sources check_eb56db333575_31.criterion = .no ∧
      ∃ c, check_eb56db333575_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_eb56db333575_31 e action
example : tests check_eb56db333575_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十九条（节选）　违反本条例规定的行为，《中华人民共和国气象法》《气象灾害防御条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_4fe28eddcb00_39 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国气象法》《气象灾害防御条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_4fe28eddcb00_39 (e : Evidence) (action : String) :
    (review check_4fe28eddcb00_39 e = .refer check_4fe28eddcb00_39.referral ↔
      ready check_4fe28eddcb00_39 e ∧ e.provision check_4fe28eddcb00_39.sources check_4fe28eddcb00_39.criterion = .yes) ∧
    (review check_4fe28eddcb00_39 e = .applyLocal action ↔ ready check_4fe28eddcb00_39 e ∧
      e.provision check_4fe28eddcb00_39.sources check_4fe28eddcb00_39.criterion = .no ∧
      ∃ c, check_4fe28eddcb00_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4fe28eddcb00_39 e action
example : tests check_4fe28eddcb00_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_5119914f213f_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_5119914f213f_40 (e : Evidence) (action : String) :
    (review check_5119914f213f_40 e = .refer check_5119914f213f_40.referral ↔
      ready check_5119914f213f_40 e ∧ e.provision check_5119914f213f_40.sources check_5119914f213f_40.criterion = .yes) ∧
    (review check_5119914f213f_40 e = .applyLocal action ↔ ready check_5119914f213f_40 e ∧
      e.provision check_5119914f213f_40.sources check_5119914f213f_40.criterion = .no ∧
      ∃ c, check_5119914f213f_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5119914f213f_40 e action
example : tests check_5119914f213f_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_1e405dbf05f4_54 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_1e405dbf05f4_54 (e : Evidence) (action : String) :
    (review check_1e405dbf05f4_54 e = .refer check_1e405dbf05f4_54.referral ↔
      ready check_1e405dbf05f4_54 e ∧ e.provision check_1e405dbf05f4_54.sources check_1e405dbf05f4_54.criterion = .yes) ∧
    (review check_1e405dbf05f4_54 e = .applyLocal action ↔ ready check_1e405dbf05f4_54 e ∧
      e.provision check_1e405dbf05f4_54.sources check_1e405dbf05f4_54.criterion = .no ∧
      ∃ c, check_1e405dbf05f4_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1e405dbf05f4_54 e action
example : tests check_1e405dbf05f4_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国水法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9e9a8bd937d9_32 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9e9a8bd937d9_32 (e : Evidence) (action : String) :
    (review check_9e9a8bd937d9_32 e = .refer check_9e9a8bd937d9_32.referral ↔
      ready check_9e9a8bd937d9_32 e ∧ e.provision check_9e9a8bd937d9_32.sources check_9e9a8bd937d9_32.criterion = .yes) ∧
    (review check_9e9a8bd937d9_32 e = .applyLocal action ↔ ready check_9e9a8bd937d9_32 e ∧
      e.provision check_9e9a8bd937d9_32.sources check_9e9a8bd937d9_32.criterion = .no ∧
      ∃ c, check_9e9a8bd937d9_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9e9a8bd937d9_32 e action
example : tests check_9e9a8bd937d9_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十五条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_a1bf5b9fc344_45 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_a1bf5b9fc344_45 (e : Evidence) (action : String) :
    (review check_a1bf5b9fc344_45 e = .refer check_a1bf5b9fc344_45.referral ↔
      ready check_a1bf5b9fc344_45 e ∧ e.provision check_a1bf5b9fc344_45.sources check_a1bf5b9fc344_45.criterion = .yes) ∧
    (review check_a1bf5b9fc344_45 e = .applyLocal action ↔ ready check_a1bf5b9fc344_45 e ∧
      e.provision check_a1bf5b9fc344_45.sources check_a1bf5b9fc344_45.criterion = .no ∧
      ∃ c, check_a1bf5b9fc344_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a1bf5b9fc344_45 e action
example : tests check_a1bf5b9fc344_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十四条（节选）　违反本条例规定的行为，《中华人民共和国煤炭法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_907ec407a9dd_44 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国煤炭法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_907ec407a9dd_44 (e : Evidence) (action : String) :
    (review check_907ec407a9dd_44 e = .refer check_907ec407a9dd_44.referral ↔
      ready check_907ec407a9dd_44 e ∧ e.provision check_907ec407a9dd_44.sources check_907ec407a9dd_44.criterion = .yes) ∧
    (review check_907ec407a9dd_44 e = .applyLocal action ↔ ready check_907ec407a9dd_44 e ∧
      e.provision check_907ec407a9dd_44.sources check_907ec407a9dd_44.criterion = .no ∧
      ∃ c, check_907ec407a9dd_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_907ec407a9dd_44 e action
example : tests check_907ec407a9dd_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十三条（节选）　违反本条例规定的行为，国务院《物业管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_3a4804a65aff_73 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《物业管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_3a4804a65aff_73 (e : Evidence) (action : String) :
    (review check_3a4804a65aff_73 e = .refer check_3a4804a65aff_73.referral ↔
      ready check_3a4804a65aff_73 e ∧ e.provision check_3a4804a65aff_73.sources check_3a4804a65aff_73.criterion = .yes) ∧
    (review check_3a4804a65aff_73 e = .applyLocal action ↔ ready check_3a4804a65aff_73 e ∧
      e.provision check_3a4804a65aff_73.sources check_3a4804a65aff_73.criterion = .no ∧
      ∃ c, check_3a4804a65aff_73.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3a4804a65aff_73 e action
example : tests check_3a4804a65aff_73 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十八条（节选）　违反本条例规定，《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9e1afc177b30_48 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9e1afc177b30_48 (e : Evidence) (action : String) :
    (review check_9e1afc177b30_48 e = .refer check_9e1afc177b30_48.referral ↔
      ready check_9e1afc177b30_48 e ∧ e.provision check_9e1afc177b30_48.sources check_9e1afc177b30_48.criterion = .yes) ∧
    (review check_9e1afc177b30_48 e = .applyLocal action ↔ ready check_9e1afc177b30_48 e ∧
      e.provision check_9e1afc177b30_48.sources check_9e1afc177b30_48.criterion = .no ∧
      ∃ c, check_9e1afc177b30_48.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9e1afc177b30_48 e action
example : tests check_9e1afc177b30_48 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9dc84a2dd00b_68 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9dc84a2dd00b_68 (e : Evidence) (action : String) :
    (review check_9dc84a2dd00b_68 e = .refer check_9dc84a2dd00b_68.referral ↔
      ready check_9dc84a2dd00b_68 e ∧ e.provision check_9dc84a2dd00b_68.sources check_9dc84a2dd00b_68.criterion = .yes) ∧
    (review check_9dc84a2dd00b_68 e = .applyLocal action ↔ ready check_9dc84a2dd00b_68 e ∧
      e.provision check_9dc84a2dd00b_68.sources check_9dc84a2dd00b_68.criterion = .no ∧
      ∃ c, check_9dc84a2dd00b_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9dc84a2dd00b_68 e action
example : tests check_9dc84a2dd00b_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三十条（节选）　违反本条例规定的行为，《中华人民共和国电力法》、国务院《电力设施保护条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_cf1ce8b61574_30 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国电力法》、国务院《电力设施保护条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_cf1ce8b61574_30 (e : Evidence) (action : String) :
    (review check_cf1ce8b61574_30 e = .refer check_cf1ce8b61574_30.referral ↔
      ready check_cf1ce8b61574_30 e ∧ e.provision check_cf1ce8b61574_30.sources check_cf1ce8b61574_30.criterion = .yes) ∧
    (review check_cf1ce8b61574_30 e = .applyLocal action ↔ ready check_cf1ce8b61574_30 e ∧
      e.provision check_cf1ce8b61574_30.sources check_cf1ce8b61574_30.criterion = .no ∧
      ∃ c, check_cf1ce8b61574_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cf1ce8b61574_30 e action
example : tests check_cf1ce8b61574_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国道路交通安全法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_9139632c2e46_38 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国道路交通安全法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_9139632c2e46_38 (e : Evidence) (action : String) :
    (review check_9139632c2e46_38 e = .refer check_9139632c2e46_38.referral ↔
      ready check_9139632c2e46_38 e ∧ e.provision check_9139632c2e46_38.sources check_9139632c2e46_38.criterion = .yes) ∧
    (review check_9139632c2e46_38 e = .applyLocal action ↔ ready check_9139632c2e46_38 e ∧
      e.provision check_9139632c2e46_38.sources check_9139632c2e46_38.criterion = .no ∧
      ∃ c, check_9139632c2e46_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9139632c2e46_38 e action
example : tests check_9139632c2e46_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第五十三条（节选）　违反本条例规定的行为，《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_4b2c6d067d90_53 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_4b2c6d067d90_53 (e : Evidence) (action : String) :
    (review check_4b2c6d067d90_53 e = .refer check_4b2c6d067d90_53.referral ↔
      ready check_4b2c6d067d90_53 e ∧ e.provision check_4b2c6d067d90_53.sources check_4b2c6d067d90_53.criterion = .yes) ∧
    (review check_4b2c6d067d90_53 e = .applyLocal action ↔ ready check_4b2c6d067d90_53 e ∧
      e.provision check_4b2c6d067d90_53.sources check_4b2c6d067d90_53.criterion = .no ∧
      ∃ c, check_4b2c6d067d90_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4b2c6d067d90_53 e action
example : tests check_4b2c6d067d90_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十四条（节选）　违反本条例规定的行为，《中华人民共和国科学技术进步法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_455e1f8db19a_74 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国科学技术进步法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_455e1f8db19a_74 (e : Evidence) (action : String) :
    (review check_455e1f8db19a_74 e = .refer check_455e1f8db19a_74.referral ↔
      ready check_455e1f8db19a_74 e ∧ e.provision check_455e1f8db19a_74.sources check_455e1f8db19a_74.criterion = .yes) ∧
    (review check_455e1f8db19a_74 e = .applyLocal action ↔ ready check_455e1f8db19a_74 e ∧
      e.provision check_455e1f8db19a_74.sources check_455e1f8db19a_74.criterion = .no ∧
      ∃ c, check_455e1f8db19a_74.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_455e1f8db19a_74 e action
example : tests check_455e1f8db19a_74 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第六十二条（节选）　违反本条例规定的行为，《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_feef28811da8_62 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_feef28811da8_62 (e : Evidence) (action : String) :
    (review check_feef28811da8_62 e = .refer check_feef28811da8_62.referral ↔
      ready check_feef28811da8_62 e ∧ e.provision check_feef28811da8_62.sources check_feef28811da8_62.criterion = .yes) ∧
    (review check_feef28811da8_62 e = .applyLocal action ↔ ready check_feef28811da8_62 e ∧
      e.provision check_feef28811da8_62.sources check_feef28811da8_62.criterion = .no ∧
      ∃ c, check_feef28811da8_62.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_feef28811da8_62 e action
example : tests check_feef28811da8_62 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第四十三条（节选）　违反本条例规定的行为，《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_ca4ab8dafed7_43 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_ca4ab8dafed7_43 (e : Evidence) (action : String) :
    (review check_ca4ab8dafed7_43 e = .refer check_ca4ab8dafed7_43.referral ↔
      ready check_ca4ab8dafed7_43 e ∧ e.provision check_ca4ab8dafed7_43.sources check_ca4ab8dafed7_43.criterion = .yes) ∧
    (review check_ca4ab8dafed7_43 e = .applyLocal action ↔ ready check_ca4ab8dafed7_43 e ∧
      e.provision check_ca4ab8dafed7_43.sources check_ca4ab8dafed7_43.criterion = .no ∧
      ∃ c, check_ca4ab8dafed7_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ca4ab8dafed7_43 e action
example : tests check_ca4ab8dafed7_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六十一条（节选）　违反本条例规定的行为，《中华人民共和国草原法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_0a9b6a3c3d84_61 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国草原法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_0a9b6a3c3d84_61 (e : Evidence) (action : String) :
    (review check_0a9b6a3c3d84_61 e = .refer check_0a9b6a3c3d84_61.referral ↔
      ready check_0a9b6a3c3d84_61 e ∧ e.provision check_0a9b6a3c3d84_61.sources check_0a9b6a3c3d84_61.criterion = .yes) ∧
    (review check_0a9b6a3c3d84_61 e = .applyLocal action ↔ ready check_0a9b6a3c3d84_61 e ∧
      e.provision check_0a9b6a3c3d84_61.sources check_0a9b6a3c3d84_61.criterion = .no ∧
      ∃ c, check_0a9b6a3c3d84_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0a9b6a3c3d84_61 e action
example : tests check_0a9b6a3c3d84_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十九条（节选）　违反本条例规定的行为，《中华人民共和国计量法》等国家有关法律、法规已作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_67c8054eef66_29 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国计量法》等国家有关法律、法规", "已作出具体处罚规定的", "从其规定", none⟩
theorem rule_67c8054eef66_29 (e : Evidence) (action : String) :
    (review check_67c8054eef66_29 e = .refer check_67c8054eef66_29.referral ↔
      ready check_67c8054eef66_29 e ∧ e.provision check_67c8054eef66_29.sources check_67c8054eef66_29.criterion = .yes) ∧
    (review check_67c8054eef66_29 e = .applyLocal action ↔ ready check_67c8054eef66_29 e ∧
      e.provision check_67c8054eef66_29.sources check_67c8054eef66_29.criterion = .no ∧
      ∃ c, check_67c8054eef66_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_67c8054eef66_29 e action
example : tests check_67c8054eef66_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_bb974b80623e_34 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_bb974b80623e_34 (e : Evidence) (action : String) :
    (review check_bb974b80623e_34 e = .refer check_bb974b80623e_34.referral ↔
      ready check_bb974b80623e_34 e ∧ e.provision check_bb974b80623e_34.sources check_bb974b80623e_34.criterion = .yes) ∧
    (review check_bb974b80623e_34 e = .applyLocal action ↔ ready check_bb974b80623e_34 e ∧
      e.provision check_bb974b80623e_34.sources check_bb974b80623e_34.criterion = .no ∧
      ∃ c, check_bb974b80623e_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bb974b80623e_34 e action
example : tests check_bb974b80623e_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十六条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_2076cf565ee9_46 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国文物保护法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_2076cf565ee9_46 (e : Evidence) (action : String) :
    (review check_2076cf565ee9_46 e = .refer check_2076cf565ee9_46.referral ↔
      ready check_2076cf565ee9_46 e ∧ e.provision check_2076cf565ee9_46.sources check_2076cf565ee9_46.criterion = .yes) ∧
    (review check_2076cf565ee9_46 e = .applyLocal action ↔ ready check_2076cf565ee9_46 e ∧
      e.provision check_2076cf565ee9_46.sources check_2076cf565ee9_46.criterion = .no ∧
      ∃ c, check_2076cf565ee9_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2076cf565ee9_46 e action
example : tests check_2076cf565ee9_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第四十二条（节选）　违反本条例规定的行为，《中华人民共和国预算法》、《中华人民共和国预算法实施条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_dab818efd14d_42 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国预算法》、《中华人民共和国预算法实施条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_dab818efd14d_42 (e : Evidence) (action : String) :
    (review check_dab818efd14d_42 e = .refer check_dab818efd14d_42.referral ↔
      ready check_dab818efd14d_42 e ∧ e.provision check_dab818efd14d_42.sources check_dab818efd14d_42.criterion = .yes) ∧
    (review check_dab818efd14d_42 e = .applyLocal action ↔ ready check_dab818efd14d_42 e ∧
      e.provision check_dab818efd14d_42.sources check_dab818efd14d_42.criterion = .no ∧
      ∃ c, check_dab818efd14d_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_dab818efd14d_42 e action
example : tests check_dab818efd14d_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_c8d78feeb680_35 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国水法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_c8d78feeb680_35 (e : Evidence) (action : String) :
    (review check_c8d78feeb680_35 e = .refer check_c8d78feeb680_35.referral ↔
      ready check_c8d78feeb680_35 e ∧ e.provision check_c8d78feeb680_35.sources check_c8d78feeb680_35.criterion = .yes) ∧
    (review check_c8d78feeb680_35 e = .applyLocal action ↔ ready check_c8d78feeb680_35 e ∧
      e.provision check_c8d78feeb680_35.sources check_c8d78feeb680_35.criterion = .no ∧
      ∃ c, check_c8d78feeb680_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c8d78feeb680_35 e action
example : tests check_c8d78feeb680_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国公路法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_3e52f676acb8_54 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公路法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_3e52f676acb8_54 (e : Evidence) (action : String) :
    (review check_3e52f676acb8_54 e = .refer check_3e52f676acb8_54.referral ↔
      ready check_3e52f676acb8_54 e ∧ e.provision check_3e52f676acb8_54.sources check_3e52f676acb8_54.criterion = .yes) ∧
    (review check_3e52f676acb8_54 e = .applyLocal action ↔ ready check_3e52f676acb8_54 e ∧
      e.provision check_3e52f676acb8_54.sources check_3e52f676acb8_54.criterion = .no ∧
      ∃ c, check_3e52f676acb8_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3e52f676acb8_54 e action
example : tests check_3e52f676acb8_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国黑土地保护法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_25dcaf5699e7_47 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国黑土地保护法》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_25dcaf5699e7_47 (e : Evidence) (action : String) :
    (review check_25dcaf5699e7_47 e = .refer check_25dcaf5699e7_47.referral ↔
      ready check_25dcaf5699e7_47 e ∧ e.provision check_25dcaf5699e7_47.sources check_25dcaf5699e7_47.criterion = .yes) ∧
    (review check_25dcaf5699e7_47 e = .applyLocal action ↔ ready check_25dcaf5699e7_47 e ∧
      e.provision check_25dcaf5699e7_47.sources check_25dcaf5699e7_47.criterion = .no ∧
      ∃ c, check_25dcaf5699e7_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_25dcaf5699e7_47 e action
example : tests check_25dcaf5699e7_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
