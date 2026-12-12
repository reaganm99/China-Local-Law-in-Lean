import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十三条（节选）　鼓励和支持行业协会、商会依法成立行业性、专业性调解组织，开展专利纠纷调解工作，引导当事人通过调解方式解决纠纷。
两项政策用词核对
-/
def check_aeb4c8f906f4_23 : Rule :=
  ⟨"", "行业协会、商会依法成立行业性、专业性调解组织，开展专利纠纷调解工作，引导当事人通过调解方式解决纠纷", .encourage, (some .support)⟩
theorem rule_aeb4c8f906f4_23 (e : Evidence) (t : Term) :
    review check_aeb4c8f906f4_23 e t = .stated ↔
    e.applies check_aeb4c8f906f4_23 = .yes ∧ e.matchesTopic check_aeb4c8f906f4_23 = .yes ∧
    (t = check_aeb4c8f906f4_23.main ∨ check_aeb4c8f906f4_23.paired = some t) :=
  stated_iff check_aeb4c8f906f4_23 e t
example : tests check_aeb4c8f906f4_23 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十五条（节选）　鼓励保险机构开发动物疫病相关保险，扩大承保的动物疫病种类和范围。
单项政策用词核对
-/
def check_00325e101a4f_25 : Rule :=
  ⟨"", "保险机构开发动物疫病相关保险，扩大承保的动物疫病种类和范围", .encourage, none⟩
theorem rule_00325e101a4f_25 (e : Evidence) (t : Term) :
    review check_00325e101a4f_25 e t = .stated ↔
    e.applies check_00325e101a4f_25 = .yes ∧ e.matchesTopic check_00325e101a4f_25 = .yes ∧
    (t = check_00325e101a4f_25.main ∨ check_00325e101a4f_25.paired = some t) :=
  stated_iff check_00325e101a4f_25 e t
example : tests check_00325e101a4f_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第二十二条（节选）　倡导餐饮、娱乐、宾馆、洗浴等服务性企业不主动提供一次性用品，并采取环保提示等措施，引导消费者减少使用一次性用品。
单项政策用词核对
-/
def check_a8790f13aa39_22 : Rule :=
  ⟨"", "餐饮、娱乐、宾馆、洗浴等服务性企业不主动提供一次性用品，并采取环保提示等措施，引导消费者减少使用一次性用品", .advocate, none⟩
theorem rule_a8790f13aa39_22 (e : Evidence) (t : Term) :
    review check_a8790f13aa39_22 e t = .stated ↔
    e.applies check_a8790f13aa39_22 = .yes ∧ e.matchesTopic check_a8790f13aa39_22 = .yes ∧
    (t = check_a8790f13aa39_22.main ∨ check_a8790f13aa39_22.paired = some t) :=
  stated_iff check_a8790f13aa39_22 e t
example : tests check_a8790f13aa39_22 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十六条（节选）　鼓励和支持高等院校、科研院所、企业开展枸杞种质资源保护与良种选育、先进耕作栽培、新型机具装备等与枸杞产业有关的技术研究和推广。
两项政策用词核对
-/
def check_bc22e5c01edd_16 : Rule :=
  ⟨"", "高等院校、科研院所、企业开展枸杞种质资源保护与良种选育、先进耕作栽培、新型机具装备等与枸杞产业有关的技术研究和推广", .encourage, (some .support)⟩
theorem rule_bc22e5c01edd_16 (e : Evidence) (t : Term) :
    review check_bc22e5c01edd_16 e t = .stated ↔
    e.applies check_bc22e5c01edd_16 = .yes ∧ e.matchesTopic check_bc22e5c01edd_16 = .yes ∧
    (t = check_bc22e5c01edd_16.main ∨ check_bc22e5c01edd_16.paired = some t) :=
  stated_iff check_bc22e5c01edd_16 e t
example : tests check_bc22e5c01edd_16 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十九条（节选）　鼓励和支持枸杞产业与特色旅游、休闲度假、观光体验、健康养生等产业融合发展，科学引导建设枸杞主题公园、特色村镇等，发展枸杞旅游休闲项目。
两项政策用词核对
-/
def check_bc22e5c01edd_39 : Rule :=
  ⟨"", "枸杞产业与特色旅游、休闲度假、观光体验、健康养生等产业融合发展，科学引导建设枸杞主题公园、特色村镇等，发展枸杞旅游休闲项目", .encourage, (some .support)⟩
theorem rule_bc22e5c01edd_39 (e : Evidence) (t : Term) :
    review check_bc22e5c01edd_39 e t = .stated ↔
    e.applies check_bc22e5c01edd_39 = .yes ∧ e.matchesTopic check_bc22e5c01edd_39 = .yes ∧
    (t = check_bc22e5c01edd_39.main ∨ check_bc22e5c01edd_39.paired = some t) :=
  stated_iff check_bc22e5c01edd_39 e t
example : tests check_bc22e5c01edd_39 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十七条（节选）　鼓励符合条件的高速公路服务区、医院、学校、体育场、城市核心商务区等，根据需要设立直升机起降点。
单项政策用词核对
-/
def check_a87929740bc3_17 : Rule :=
  ⟨"", "符合条件的高速公路服务区、医院、学校、体育场、城市核心商务区等，根据需要设立直升机起降点", .encourage, none⟩
theorem rule_a87929740bc3_17 (e : Evidence) (t : Term) :
    review check_a87929740bc3_17 e t = .stated ↔
    e.applies check_a87929740bc3_17 = .yes ∧ e.matchesTopic check_a87929740bc3_17 = .yes ∧
    (t = check_a87929740bc3_17.main ∨ check_a87929740bc3_17.paired = some t) :=
  stated_iff check_a87929740bc3_17 e t
example : tests check_a87929740bc3_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十五条（节选）　鼓励在符合条件的地区按照有关规定建设分布式风电项目。
单项政策用词核对
-/
def check_949359fca10f_15 : Rule :=
  ⟨"", "在符合条件的地区按照有关规定建设分布式风电项目", .encourage, none⟩
theorem rule_949359fca10f_15 (e : Evidence) (t : Term) :
    review check_949359fca10f_15 e t = .stated ↔
    e.applies check_949359fca10f_15 = .yes ∧ e.matchesTopic check_949359fca10f_15 = .yes ∧
    (t = check_949359fca10f_15.main ∨ check_949359fca10f_15.paired = some t) :=
  stated_iff check_949359fca10f_15 e t
example : tests check_949359fca10f_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四十五条（节选）　提倡商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、通讯、邮政、快递等与老年人日常生活密切相关的服务行业为老年人提供优先、便利服务。
单项政策用词核对
-/
def check_c62b7ada4f1a_45 : Rule :=
  ⟨"", "商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、通讯、邮政、快递等与老年人日常生活密切相关的服务行业为老年人提供优先、便利服务", .promote, none⟩
theorem rule_c62b7ada4f1a_45 (e : Evidence) (t : Term) :
    review check_c62b7ada4f1a_45 e t = .stated ↔
    e.applies check_c62b7ada4f1a_45 = .yes ∧ e.matchesTopic check_c62b7ada4f1a_45 = .yes ∧
    (t = check_c62b7ada4f1a_45.main ∨ check_c62b7ada4f1a_45.paired = some t) :=
  stated_iff check_c62b7ada4f1a_45 e t
example : tests check_c62b7ada4f1a_45 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
