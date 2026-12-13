import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当公布惠企政策清单，主动向企业精准推送惠企政策。
主语或事项与履行记录
-/
def check_51c0390a6eaf_35 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", .subject, "应当公布惠企政策清单，主动向企业精准推送惠企政策"⟩
theorem rule_51c0390a6eaf_35 (e : Evidence) :
    review check_51c0390a6eaf_35 e = .supports ↔ e.scope check_51c0390a6eaf_35.lead = .yes ∧
      e.subject check_51c0390a6eaf_35.lead = .yes ∧ frameMatches check_51c0390a6eaf_35 e = .yes ∧ e.excepted = .no ∧
      found check_51c0390a6eaf_35 e true = true ∧ found check_51c0390a6eaf_35 e false = false :=
  support_iff check_51c0390a6eaf_35 e
example : tests check_51c0390a6eaf_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第六条（节选）　制定地方性法规，应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_0d01e7fd8e81_6 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_0d01e7fd8e81_6 (e : Evidence) :
    review check_0d01e7fd8e81_6 e = .supports ↔ e.scope check_0d01e7fd8e81_6.lead = .yes ∧
      e.subject check_0d01e7fd8e81_6.lead = .yes ∧ frameMatches check_0d01e7fd8e81_6 e = .yes ∧ e.excepted = .no ∧
      found check_0d01e7fd8e81_6 e true = true ∧ found check_0d01e7fd8e81_6 e false = false :=
  support_iff check_0d01e7fd8e81_6 e
example : tests check_0d01e7fd8e81_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十二条（节选）　公园绿地内适当配置游览、休憩、健身、科普宣传等设施，建设具有城市海绵体功能的雨水滞留设施，内部道路、广场的铺装应当透气、透水。
主语或事项与履行记录
-/
def check_ff61b9dc1ac9_12 : Rule :=
  ⟨"公园绿地内适当配置游览、休憩、健身、科普宣传等设施，建设具有城市海绵体功能的雨水滞留设施，内部道路、广场的铺装", .subject, "应当透气、透水"⟩
theorem rule_ff61b9dc1ac9_12 (e : Evidence) :
    review check_ff61b9dc1ac9_12 e = .supports ↔ e.scope check_ff61b9dc1ac9_12.lead = .yes ∧
      e.subject check_ff61b9dc1ac9_12.lead = .yes ∧ frameMatches check_ff61b9dc1ac9_12 e = .yes ∧ e.excepted = .no ∧
      found check_ff61b9dc1ac9_12 e true = true ∧ found check_ff61b9dc1ac9_12 e false = false :=
  support_iff check_ff61b9dc1ac9_12 e
example : tests check_ff61b9dc1ac9_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十四条（节选）　城市绿化应当以乔木为主，选用经济实用的乡土适生树种，提高市树、市花种植比例，控制易产生飞絮等污染物的植物品种，保护植物多样性，符合生态要求，体现地方特色。
主语或事项与履行记录
-/
def check_ff61b9dc1ac9_14 : Rule :=
  ⟨"城市绿化", .subject, "应当以乔木为主，选用经济实用的乡土适生树种，提高市树、市花种植比例，控制易产生飞絮等污染物的植物品种，保护植物多样性，符合生态要求，体现地方特色"⟩
theorem rule_ff61b9dc1ac9_14 (e : Evidence) :
    review check_ff61b9dc1ac9_14 e = .supports ↔ e.scope check_ff61b9dc1ac9_14.lead = .yes ∧
      e.subject check_ff61b9dc1ac9_14.lead = .yes ∧ frameMatches check_ff61b9dc1ac9_14 e = .yes ∧ e.excepted = .no ∧
      found check_ff61b9dc1ac9_14 e true = true ∧ found check_ff61b9dc1ac9_14 e false = false :=
  support_iff check_ff61b9dc1ac9_14 e
example : tests check_ff61b9dc1ac9_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十六条（节选）　大运河岸线控制利用区内合理控制或者降低岸线开发利用强度，开发建设项目必须经过严格论证，降低开发建设对防洪安全、遗产安全、供水安全、航运稳定等带来的不利影响。
主语或事项与履行记录
-/
def check_461c8651c8b6_16 : Rule :=
  ⟨"大运河岸线控制利用区内合理控制或者降低岸线开发利用强度，开发建设项目", .subject, "必须经过严格论证，降低开发建设对防洪安全、遗产安全、供水安全、航运稳定等带来的不利影响"⟩
theorem rule_461c8651c8b6_16 (e : Evidence) :
    review check_461c8651c8b6_16 e = .supports ↔ e.scope check_461c8651c8b6_16.lead = .yes ∧
      e.subject check_461c8651c8b6_16.lead = .yes ∧ frameMatches check_461c8651c8b6_16 e = .yes ∧ e.excepted = .no ∧
      found check_461c8651c8b6_16 e true = true ∧ found check_461c8651c8b6_16 e false = false :=
  support_iff check_461c8651c8b6_16 e
example : tests check_461c8651c8b6_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十六条（节选）　电信运营商应当扩大宽带网络覆盖范围，拓展互联网出口带宽，提高宽带网络服务质量。
主语或事项与履行记录
-/
def check_9749cb09df81_16 : Rule :=
  ⟨"电信运营商", .subject, "应当扩大宽带网络覆盖范围，拓展互联网出口带宽，提高宽带网络服务质量"⟩
theorem rule_9749cb09df81_16 (e : Evidence) :
    review check_9749cb09df81_16 e = .supports ↔ e.scope check_9749cb09df81_16.lead = .yes ∧
      e.subject check_9749cb09df81_16.lead = .yes ∧ frameMatches check_9749cb09df81_16 e = .yes ∧ e.excepted = .no ∧
      found check_9749cb09df81_16 e true = true ∧ found check_9749cb09df81_16 e false = false :=
  support_iff check_9749cb09df81_16 e
example : tests check_9749cb09df81_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十七条（节选）　新建、改建、扩建市政基础设施工程应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，科学补给城市地下水。
主语或事项与履行记录
-/
def check_037a28b8c8f0_37 : Rule :=
  ⟨"新建、改建、扩建市政基础设施工程", .subject, "应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，科学补给城市地下水"⟩
theorem rule_037a28b8c8f0_37 (e : Evidence) :
    review check_037a28b8c8f0_37 e = .supports ↔ e.scope check_037a28b8c8f0_37.lead = .yes ∧
      e.subject check_037a28b8c8f0_37.lead = .yes ∧ frameMatches check_037a28b8c8f0_37 e = .yes ∧ e.excepted = .no ∧
      found check_037a28b8c8f0_37 e true = true ∧ found check_037a28b8c8f0_37 e false = false :=
  support_iff check_037a28b8c8f0_37 e
example : tests check_037a28b8c8f0_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十九条（节选）　在污水管网覆盖范围内，建设项目应当建设雨水、污水分排设施。
主语或事项与履行记录
-/
def check_037a28b8c8f0_49 : Rule :=
  ⟨"在污水管网覆盖范围内，建设项目", .subject, "应当建设雨水、污水分排设施"⟩
theorem rule_037a28b8c8f0_49 (e : Evidence) :
    review check_037a28b8c8f0_49 e = .supports ↔ e.scope check_037a28b8c8f0_49.lead = .yes ∧
      e.subject check_037a28b8c8f0_49.lead = .yes ∧ frameMatches check_037a28b8c8f0_49 e = .yes ∧ e.excepted = .no ∧
      found check_037a28b8c8f0_49 e true = true ∧ found check_037a28b8c8f0_49 e false = false :=
  support_iff check_037a28b8c8f0_49 e
example : tests check_037a28b8c8f0_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十六条（节选）　泗河开发建设与综合利用应当在总体规划指导下，按照专项规划，坚持政府主导、社会参与、市场运作的原则，统筹推进、分步实施。
主语或事项与履行记录
-/
def check_e4bb4907277a_16 : Rule :=
  ⟨"泗河开发建设与综合利用", .subject, "应当在总体规划指导下，按照专项规划，坚持政府主导、社会参与、市场运作的原则，统筹推进、分步实施"⟩
theorem rule_e4bb4907277a_16 (e : Evidence) :
    review check_e4bb4907277a_16 e = .supports ↔ e.scope check_e4bb4907277a_16.lead = .yes ∧
      e.subject check_e4bb4907277a_16.lead = .yes ∧ frameMatches check_e4bb4907277a_16 e = .yes ∧ e.excepted = .no ∧
      found check_e4bb4907277a_16 e true = true ∧ found check_e4bb4907277a_16 e false = false :=
  support_iff check_e4bb4907277a_16 e
example : tests check_e4bb4907277a_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十三条（节选）　广播、电视、报刊、互联网等媒体，应当发挥积极作用，引导社会正向舆论，加强对鱼台大米产业、品牌和文化的宣传推广，扩大鱼台大米影响力。
主语或事项与履行记录
-/
def check_5592ea641fa4_13 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体，", .subject, "应当发挥积极作用，引导社会正向舆论，加强对鱼台大米产业、品牌和文化的宣传推广，扩大鱼台大米影响力"⟩
theorem rule_5592ea641fa4_13 (e : Evidence) :
    review check_5592ea641fa4_13 e = .supports ↔ e.scope check_5592ea641fa4_13.lead = .yes ∧
      e.subject check_5592ea641fa4_13.lead = .yes ∧ frameMatches check_5592ea641fa4_13 e = .yes ∧ e.excepted = .no ∧
      found check_5592ea641fa4_13 e true = true ∧ found check_5592ea641fa4_13 e false = false :=
  support_iff check_5592ea641fa4_13 e
example : tests check_5592ea641fa4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
