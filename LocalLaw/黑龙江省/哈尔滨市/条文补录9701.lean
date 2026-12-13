import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十三条（节选）　因形状不规整难以有效利用的土地以及寄宿制学校，应当适当增加中小学校用地面积。
应为事项正反记录核对
-/
def check_88fd3e1c00e3_13 : Rule :=
  ⟨"因形状不规整难以有效利用的土地以及寄宿制学校，", .duty, "适当增加中小学校用地面积"⟩
theorem rule_88fd3e1c00e3_13 (e : Evidence) :
    (review check_88fd3e1c00e3_13 e = present check_88fd3e1c00e3_13.mode ↔ eligible check_88fd3e1c00e3_13 e ∧
      e.confirms check_88fd3e1c00e3_13.conduct = .yes ∧ e.refutes check_88fd3e1c00e3_13.conduct = .no) ∧
    (review check_88fd3e1c00e3_13 e = absent check_88fd3e1c00e3_13.mode ↔ eligible check_88fd3e1c00e3_13 e ∧
      e.confirms check_88fd3e1c00e3_13.conduct = .no ∧ e.refutes check_88fd3e1c00e3_13.conduct = .yes) ∧
    (review check_88fd3e1c00e3_13 e = .conflict ↔ eligible check_88fd3e1c00e3_13 e ∧
      e.confirms check_88fd3e1c00e3_13.conduct = .yes ∧ e.refutes check_88fd3e1c00e3_13.conduct = .yes) :=
  outcomes check_88fd3e1c00e3_13 e
example : tests check_88fd3e1c00e3_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十四条（节选）　在人工影响天气作业期内，作业人员应当坚守岗位，遵守各项管理制度，随时准备进行作业。
应为事项正反记录核对
-/
def check_b2d3751c88c0_24 : Rule :=
  ⟨"在人工影响天气作业期内，作业人员", .duty, "坚守岗位，遵守各项管理制度，随时准备进行作业"⟩
theorem rule_b2d3751c88c0_24 (e : Evidence) :
    (review check_b2d3751c88c0_24 e = present check_b2d3751c88c0_24.mode ↔ eligible check_b2d3751c88c0_24 e ∧
      e.confirms check_b2d3751c88c0_24.conduct = .yes ∧ e.refutes check_b2d3751c88c0_24.conduct = .no) ∧
    (review check_b2d3751c88c0_24 e = absent check_b2d3751c88c0_24.mode ↔ eligible check_b2d3751c88c0_24 e ∧
      e.confirms check_b2d3751c88c0_24.conduct = .no ∧ e.refutes check_b2d3751c88c0_24.conduct = .yes) ∧
    (review check_b2d3751c88c0_24 e = .conflict ↔ eligible check_b2d3751c88c0_24 e ∧
      e.confirms check_b2d3751c88c0_24.conduct = .yes ∧ e.refutes check_b2d3751c88c0_24.conduct = .yes) :=
  outcomes check_b2d3751c88c0_24 e
example : tests check_b2d3751c88c0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为推动本行政区域高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_bfd4409ecff7_6 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为推动本行政区域高质量发展提供法治保障"⟩
theorem rule_bfd4409ecff7_6 (e : Evidence) :
    (review check_bfd4409ecff7_6 e = present check_bfd4409ecff7_6.mode ↔ eligible check_bfd4409ecff7_6 e ∧
      e.confirms check_bfd4409ecff7_6.conduct = .yes ∧ e.refutes check_bfd4409ecff7_6.conduct = .no) ∧
    (review check_bfd4409ecff7_6 e = absent check_bfd4409ecff7_6.mode ↔ eligible check_bfd4409ecff7_6 e ∧
      e.confirms check_bfd4409ecff7_6.conduct = .no ∧ e.refutes check_bfd4409ecff7_6.conduct = .yes) ∧
    (review check_bfd4409ecff7_6 e = .conflict ↔ eligible check_bfd4409ecff7_6 e ∧
      e.confirms check_bfd4409ecff7_6.conduct = .yes ∧ e.refutes check_bfd4409ecff7_6.conduct = .yes) :=
  outcomes check_bfd4409ecff7_6 e
example : tests check_bfd4409ecff7_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第九条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_bfd4409ecff7_9 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_bfd4409ecff7_9 (e : Evidence) :
    (review check_bfd4409ecff7_9 e = present check_bfd4409ecff7_9.mode ↔ eligible check_bfd4409ecff7_9 e ∧
      e.confirms check_bfd4409ecff7_9.conduct = .yes ∧ e.refutes check_bfd4409ecff7_9.conduct = .no) ∧
    (review check_bfd4409ecff7_9 e = absent check_bfd4409ecff7_9.mode ↔ eligible check_bfd4409ecff7_9 e ∧
      e.confirms check_bfd4409ecff7_9.conduct = .no ∧ e.refutes check_bfd4409ecff7_9.conduct = .yes) ∧
    (review check_bfd4409ecff7_9 e = .conflict ↔ eligible check_bfd4409ecff7_9 e ∧
      e.confirms check_bfd4409ecff7_9.conduct = .yes ∧ e.refutes check_bfd4409ecff7_9.conduct = .yes) :=
  outcomes check_bfd4409ecff7_9 e
example : tests check_bfd4409ecff7_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_bfd4409ecff7_10 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_bfd4409ecff7_10 (e : Evidence) :
    (review check_bfd4409ecff7_10 e = present check_bfd4409ecff7_10.mode ↔ eligible check_bfd4409ecff7_10 e ∧
      e.confirms check_bfd4409ecff7_10.conduct = .yes ∧ e.refutes check_bfd4409ecff7_10.conduct = .no) ∧
    (review check_bfd4409ecff7_10 e = absent check_bfd4409ecff7_10.mode ↔ eligible check_bfd4409ecff7_10 e ∧
      e.confirms check_bfd4409ecff7_10.conduct = .no ∧ e.refutes check_bfd4409ecff7_10.conduct = .yes) ∧
    (review check_bfd4409ecff7_10 e = .conflict ↔ eligible check_bfd4409ecff7_10 e ∧
      e.confirms check_bfd4409ecff7_10.conduct = .yes ∧ e.refutes check_bfd4409ecff7_10.conduct = .yes) :=
  outcomes check_bfd4409ecff7_10 e
example : tests check_bfd4409ecff7_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十三条（节选）　保护责任人应当按照历史院落和历史建筑的使用性质对其进行使用，并按照保护规划和年度修缮计划的要求，负责对历史院落或者历史建筑适时进行维护和修缮，并承担相应费用。
应为事项正反记录核对
-/
def check_826390397154_53 : Rule :=
  ⟨"保护责任人", .duty, "按照历史院落和历史建筑的使用性质对其进行使用，并按照保护规划和年度修缮计划的要求，负责对历史院落或者历史建筑适时进行维护和修缮，并承担相应费用"⟩
theorem rule_826390397154_53 (e : Evidence) :
    (review check_826390397154_53 e = present check_826390397154_53.mode ↔ eligible check_826390397154_53 e ∧
      e.confirms check_826390397154_53.conduct = .yes ∧ e.refutes check_826390397154_53.conduct = .no) ∧
    (review check_826390397154_53 e = absent check_826390397154_53.mode ↔ eligible check_826390397154_53 e ∧
      e.confirms check_826390397154_53.conduct = .no ∧ e.refutes check_826390397154_53.conduct = .yes) ∧
    (review check_826390397154_53 e = .conflict ↔ eligible check_826390397154_53 e ∧
      e.confirms check_826390397154_53.conduct = .yes ∧ e.refutes check_826390397154_53.conduct = .yes) :=
  outcomes check_826390397154_53 e
example : tests check_826390397154_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十九条（节选）　露天集贸市场、摊区的开办者或者管理单位应当设置必要的垃圾收集容器和公共厕所，配备清扫保洁人员维护市场、摊区环境卫生。
应为事项正反记录核对
-/
def check_3dc8d3147aba_49 : Rule :=
  ⟨"露天集贸市场、摊区的开办者或者管理单位", .duty, "设置必要的垃圾收集容器和公共厕所，配备清扫保洁人员维护市场、摊区环境卫生"⟩
theorem rule_3dc8d3147aba_49 (e : Evidence) :
    (review check_3dc8d3147aba_49 e = present check_3dc8d3147aba_49.mode ↔ eligible check_3dc8d3147aba_49 e ∧
      e.confirms check_3dc8d3147aba_49.conduct = .yes ∧ e.refutes check_3dc8d3147aba_49.conduct = .no) ∧
    (review check_3dc8d3147aba_49 e = absent check_3dc8d3147aba_49.mode ↔ eligible check_3dc8d3147aba_49 e ∧
      e.confirms check_3dc8d3147aba_49.conduct = .no ∧ e.refutes check_3dc8d3147aba_49.conduct = .yes) ∧
    (review check_3dc8d3147aba_49 e = .conflict ↔ eligible check_3dc8d3147aba_49 e ∧
      e.confirms check_3dc8d3147aba_49.conduct = .yes ∧ e.refutes check_3dc8d3147aba_49.conduct = .yes) :=
  outcomes check_3dc8d3147aba_49 e
example : tests check_3dc8d3147aba_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十二条（节选）　城管执法部门应当自收到移送事项之日起，两个工作日内予以立案，在法定期限内作出处理决定并抄告移送部门。
应为事项正反记录核对
-/
def check_3dc8d3147aba_72 : Rule :=
  ⟨"城管执法部门", .duty, "自收到移送事项之日起，两个工作日内予以立案，在法定期限内作出处理决定并抄告移送部门"⟩
theorem rule_3dc8d3147aba_72 (e : Evidence) :
    (review check_3dc8d3147aba_72 e = present check_3dc8d3147aba_72.mode ↔ eligible check_3dc8d3147aba_72 e ∧
      e.confirms check_3dc8d3147aba_72.conduct = .yes ∧ e.refutes check_3dc8d3147aba_72.conduct = .no) ∧
    (review check_3dc8d3147aba_72 e = absent check_3dc8d3147aba_72.mode ↔ eligible check_3dc8d3147aba_72 e ∧
      e.confirms check_3dc8d3147aba_72.conduct = .no ∧ e.refutes check_3dc8d3147aba_72.conduct = .yes) ∧
    (review check_3dc8d3147aba_72 e = .conflict ↔ eligible check_3dc8d3147aba_72 e ∧
      e.confirms check_3dc8d3147aba_72.conduct = .yes ∧ e.refutes check_3dc8d3147aba_72.conduct = .yes) :=
  outcomes check_3dc8d3147aba_72 e
example : tests check_3dc8d3147aba_72 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十条（节选）　新建、改建、扩建工程项目应当根据需要同时配套建设相应规模的供水设施。
应为事项正反记录核对
-/
def check_5631913bfe46_10 : Rule :=
  ⟨"新建、改建、扩建工程项目", .duty, "根据需要同时配套建设相应规模的供水设施"⟩
theorem rule_5631913bfe46_10 (e : Evidence) :
    (review check_5631913bfe46_10 e = present check_5631913bfe46_10.mode ↔ eligible check_5631913bfe46_10 e ∧
      e.confirms check_5631913bfe46_10.conduct = .yes ∧ e.refutes check_5631913bfe46_10.conduct = .no) ∧
    (review check_5631913bfe46_10 e = absent check_5631913bfe46_10.mode ↔ eligible check_5631913bfe46_10 e ∧
      e.confirms check_5631913bfe46_10.conduct = .no ∧ e.refutes check_5631913bfe46_10.conduct = .yes) ∧
    (review check_5631913bfe46_10 e = .conflict ↔ eligible check_5631913bfe46_10 e ∧
      e.confirms check_5631913bfe46_10.conduct = .yes ∧ e.refutes check_5631913bfe46_10.conduct = .yes) :=
  outcomes check_5631913bfe46_10 e
example : tests check_5631913bfe46_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第十九条（节选）　城市绿化工程的设计单位和施工单位，应当按照规定的技术规范和工程建设标准组织设计和施工。
应为事项正反记录核对
-/
def check_89070957948b_19 : Rule :=
  ⟨"城市绿化工程的设计单位和施工单位，", .duty, "按照规定的技术规范和工程建设标准组织设计和施工"⟩
theorem rule_89070957948b_19 (e : Evidence) :
    (review check_89070957948b_19 e = present check_89070957948b_19.mode ↔ eligible check_89070957948b_19 e ∧
      e.confirms check_89070957948b_19.conduct = .yes ∧ e.refutes check_89070957948b_19.conduct = .no) ∧
    (review check_89070957948b_19 e = absent check_89070957948b_19.mode ↔ eligible check_89070957948b_19 e ∧
      e.confirms check_89070957948b_19.conduct = .no ∧ e.refutes check_89070957948b_19.conduct = .yes) ∧
    (review check_89070957948b_19 e = .conflict ↔ eligible check_89070957948b_19 e ∧
      e.confirms check_89070957948b_19.conduct = .yes ∧ e.refutes check_89070957948b_19.conduct = .yes) :=
  outcomes check_89070957948b_19 e
example : tests check_89070957948b_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第九条（节选）　水泥生产企业配置的散装水泥发放设施应当不低于水泥生产能力的百分之八十。
应为事项正反记录核对
-/
def check_09fb2516b39b_9 : Rule :=
  ⟨"水泥生产企业配置的散装水泥发放设施", .duty, "不低于水泥生产能力的百分之八十"⟩
theorem rule_09fb2516b39b_9 (e : Evidence) :
    (review check_09fb2516b39b_9 e = present check_09fb2516b39b_9.mode ↔ eligible check_09fb2516b39b_9 e ∧
      e.confirms check_09fb2516b39b_9.conduct = .yes ∧ e.refutes check_09fb2516b39b_9.conduct = .no) ∧
    (review check_09fb2516b39b_9 e = absent check_09fb2516b39b_9.mode ↔ eligible check_09fb2516b39b_9 e ∧
      e.confirms check_09fb2516b39b_9.conduct = .no ∧ e.refutes check_09fb2516b39b_9.conduct = .yes) ∧
    (review check_09fb2516b39b_9 e = .conflict ↔ eligible check_09fb2516b39b_9 e ∧
      e.confirms check_09fb2516b39b_9.conduct = .yes ∧ e.refutes check_09fb2516b39b_9.conduct = .yes) :=
  outcomes check_09fb2516b39b_9 e
example : tests check_09fb2516b39b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第十三条（节选）　预拌混凝土使用单位应当使用具有资质企业生产的预拌混凝土。
应为事项正反记录核对
-/
def check_09fb2516b39b_13 : Rule :=
  ⟨"预拌混凝土使用单位", .duty, "使用具有资质企业生产的预拌混凝土"⟩
theorem rule_09fb2516b39b_13 (e : Evidence) :
    (review check_09fb2516b39b_13 e = present check_09fb2516b39b_13.mode ↔ eligible check_09fb2516b39b_13 e ∧
      e.confirms check_09fb2516b39b_13.conduct = .yes ∧ e.refutes check_09fb2516b39b_13.conduct = .no) ∧
    (review check_09fb2516b39b_13 e = absent check_09fb2516b39b_13.mode ↔ eligible check_09fb2516b39b_13 e ∧
      e.confirms check_09fb2516b39b_13.conduct = .no ∧ e.refutes check_09fb2516b39b_13.conduct = .yes) ∧
    (review check_09fb2516b39b_13 e = .conflict ↔ eligible check_09fb2516b39b_13 e ∧
      e.confirms check_09fb2516b39b_13.conduct = .yes ∧ e.refutes check_09fb2516b39b_13.conduct = .yes) :=
  outcomes check_09fb2516b39b_13 e
example : tests check_09fb2516b39b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第三十二条（节选）　房屋交易当事人依据在房地产经纪网上管理和服务平台网签备案的存量房买卖合同和其他登记材料，申请办理不动产转移登记的，不动产登记交易经办机构应当予以受理。
应为事项正反记录核对
-/
def check_149080b38a14_32 : Rule :=
  ⟨"房屋交易当事人依据在房地产经纪网上管理和服务平台网签备案的存量房买卖合同和其他登记材料，申请办理不动产转移登记的，不动产登记交易经办机构", .duty, "予以受理"⟩
theorem rule_149080b38a14_32 (e : Evidence) :
    (review check_149080b38a14_32 e = present check_149080b38a14_32.mode ↔ eligible check_149080b38a14_32 e ∧
      e.confirms check_149080b38a14_32.conduct = .yes ∧ e.refutes check_149080b38a14_32.conduct = .no) ∧
    (review check_149080b38a14_32 e = absent check_149080b38a14_32.mode ↔ eligible check_149080b38a14_32 e ∧
      e.confirms check_149080b38a14_32.conduct = .no ∧ e.refutes check_149080b38a14_32.conduct = .yes) ∧
    (review check_149080b38a14_32 e = .conflict ↔ eligible check_149080b38a14_32 e ∧
      e.confirms check_149080b38a14_32.conduct = .yes ∧ e.refutes check_149080b38a14_32.conduct = .yes) :=
  outcomes check_149080b38a14_32 e
example : tests check_149080b38a14_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持重在养成、奖惩并举，打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象。
应为事项正反记录核对
-/
def check_0f638236db51_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持重在养成、奖惩并举，打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象"⟩
theorem rule_0f638236db51_3 (e : Evidence) :
    (review check_0f638236db51_3 e = present check_0f638236db51_3.mode ↔ eligible check_0f638236db51_3 e ∧
      e.confirms check_0f638236db51_3.conduct = .yes ∧ e.refutes check_0f638236db51_3.conduct = .no) ∧
    (review check_0f638236db51_3 e = absent check_0f638236db51_3.mode ↔ eligible check_0f638236db51_3 e ∧
      e.confirms check_0f638236db51_3.conduct = .no ∧ e.refutes check_0f638236db51_3.conduct = .yes) ∧
    (review check_0f638236db51_3 e = .conflict ↔ eligible check_0f638236db51_3 e ∧
      e.confirms check_0f638236db51_3.conduct = .yes ∧ e.refutes check_0f638236db51_3.conduct = .yes) :=
  outcomes check_0f638236db51_3 e
example : tests check_0f638236db51_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第三条（节选）　松花江新发饮用水水源保护应当坚持科学规划、合理设置，预防为主、防治结合，区域协作、从严保护的原则。
应为事项正反记录核对
-/
def check_56d712278cb2_3 : Rule :=
  ⟨"松花江新发饮用水水源保护", .duty, "坚持科学规划、合理设置，预防为主、防治结合，区域协作、从严保护的原则"⟩
theorem rule_56d712278cb2_3 (e : Evidence) :
    (review check_56d712278cb2_3 e = present check_56d712278cb2_3.mode ↔ eligible check_56d712278cb2_3 e ∧
      e.confirms check_56d712278cb2_3.conduct = .yes ∧ e.refutes check_56d712278cb2_3.conduct = .no) ∧
    (review check_56d712278cb2_3 e = absent check_56d712278cb2_3.mode ↔ eligible check_56d712278cb2_3 e ∧
      e.confirms check_56d712278cb2_3.conduct = .no ∧ e.refutes check_56d712278cb2_3.conduct = .yes) ∧
    (review check_56d712278cb2_3 e = .conflict ↔ eligible check_56d712278cb2_3 e ∧
      e.confirms check_56d712278cb2_3.conduct = .yes ∧ e.refutes check_56d712278cb2_3.conduct = .yes) :=
  outcomes check_56d712278cb2_3 e
example : tests check_56d712278cb2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第三十五条（节选）　本条例确定的松花江新发饮用水水源保护相关制度和机制，市人民政府应当根据工作需要细化落实。
应为事项正反记录核对
-/
def check_56d712278cb2_35 : Rule :=
  ⟨"本条例确定的松花江新发饮用水水源保护相关制度和机制，市人民政府", .duty, "根据工作需要细化落实"⟩
theorem rule_56d712278cb2_35 (e : Evidence) :
    (review check_56d712278cb2_35 e = present check_56d712278cb2_35.mode ↔ eligible check_56d712278cb2_35 e ∧
      e.confirms check_56d712278cb2_35.conduct = .yes ∧ e.refutes check_56d712278cb2_35.conduct = .no) ∧
    (review check_56d712278cb2_35 e = absent check_56d712278cb2_35.mode ↔ eligible check_56d712278cb2_35 e ∧
      e.confirms check_56d712278cb2_35.conduct = .no ∧ e.refutes check_56d712278cb2_35.conduct = .yes) ∧
    (review check_56d712278cb2_35 e = .conflict ↔ eligible check_56d712278cb2_35 e ∧
      e.confirms check_56d712278cb2_35.conduct = .yes ∧ e.refutes check_56d712278cb2_35.conduct = .yes) :=
  outcomes check_56d712278cb2_35 e
example : tests check_56d712278cb2_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十四条（节选）　市人民政府和沿江区、县人民政府应当挖掘农村自然资源、人文资源，突出田园生态、传统民俗、乡村民居的特点，引导开发农家乐、种植体验、果蔬采摘、花卉观赏等乡村休闲旅游项目，加强基础设施建设，推动乡村旅游规范化、品质化、特色化发展。
应为事项正反记录核对
-/
def check_f97717d27600_14 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, "挖掘农村自然资源、人文资源，突出田园生态、传统民俗、乡村民居的特点，引导开发农家乐、种植体验、果蔬采摘、花卉观赏等乡村休闲旅游项目，加强基础设施建设，推动乡村旅游规范化、品质化、特色化发展"⟩
theorem rule_f97717d27600_14 (e : Evidence) :
    (review check_f97717d27600_14 e = present check_f97717d27600_14.mode ↔ eligible check_f97717d27600_14 e ∧
      e.confirms check_f97717d27600_14.conduct = .yes ∧ e.refutes check_f97717d27600_14.conduct = .no) ∧
    (review check_f97717d27600_14 e = absent check_f97717d27600_14.mode ↔ eligible check_f97717d27600_14 e ∧
      e.confirms check_f97717d27600_14.conduct = .no ∧ e.refutes check_f97717d27600_14.conduct = .yes) ∧
    (review check_f97717d27600_14 e = .conflict ↔ eligible check_f97717d27600_14 e ∧
      e.confirms check_f97717d27600_14.conduct = .yes ∧ e.refutes check_f97717d27600_14.conduct = .yes) :=
  outcomes check_f97717d27600_14 e
example : tests check_f97717d27600_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十二条（节选）　市人民政府和沿江区、县人民政府应当鼓励和支持旅游商品创意研发，打造具有本地特色的工艺品、纪念衍生品、文化科技创意产品，借助文旅活动推介或者在交通枢纽地、游客集聚地等设立旅游特色商品展示销售场所，丰富文化旅游内涵，满足多元旅游需求。
应为事项正反记录核对
-/
def check_f97717d27600_22 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, "鼓励和支持旅游商品创意研发，打造具有本地特色的工艺品、纪念衍生品、文化科技创意产品，借助文旅活动推介或者在交通枢纽地、游客集聚地等设立旅游特色商品展示销售场所，丰富文化旅游内涵，满足多元旅游需求"⟩
theorem rule_f97717d27600_22 (e : Evidence) :
    (review check_f97717d27600_22 e = present check_f97717d27600_22.mode ↔ eligible check_f97717d27600_22 e ∧
      e.confirms check_f97717d27600_22.conduct = .yes ∧ e.refutes check_f97717d27600_22.conduct = .no) ∧
    (review check_f97717d27600_22 e = absent check_f97717d27600_22.mode ↔ eligible check_f97717d27600_22 e ∧
      e.confirms check_f97717d27600_22.conduct = .no ∧ e.refutes check_f97717d27600_22.conduct = .yes) ∧
    (review check_f97717d27600_22 e = .conflict ↔ eligible check_f97717d27600_22 e ∧
      e.confirms check_f97717d27600_22.conduct = .yes ∧ e.refutes check_f97717d27600_22.conduct = .yes) :=
  outcomes check_f97717d27600_22 e
example : tests check_f97717d27600_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十四条（节选）　市人民政府和沿江区、县人民政府应当根据旅游业发展情况，在年度财政预算中安排沿江旅游发展专项资金，用于沿江旅游发展相关规划的编制、沿江旅游项目谋划、沿江旅游基础设施和旅游公共服务设施建设维护、旅游宣传、旅游节事活动、旅游管理等。
应为事项正反记录核对
-/
def check_f97717d27600_24 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, "根据旅游业发展情况，在年度财政预算中安排沿江旅游发展专项资金，用于沿江旅游发展相关规划的编制、沿江旅游项目谋划、沿江旅游基础设施和旅游公共服务设施建设维护、旅游宣传、旅游节事活动、旅游管理等"⟩
theorem rule_f97717d27600_24 (e : Evidence) :
    (review check_f97717d27600_24 e = present check_f97717d27600_24.mode ↔ eligible check_f97717d27600_24 e ∧
      e.confirms check_f97717d27600_24.conduct = .yes ∧ e.refutes check_f97717d27600_24.conduct = .no) ∧
    (review check_f97717d27600_24 e = absent check_f97717d27600_24.mode ↔ eligible check_f97717d27600_24 e ∧
      e.confirms check_f97717d27600_24.conduct = .no ∧ e.refutes check_f97717d27600_24.conduct = .yes) ∧
    (review check_f97717d27600_24 e = .conflict ↔ eligible check_f97717d27600_24 e ∧
      e.confirms check_f97717d27600_24.conduct = .yes ∧ e.refutes check_f97717d27600_24.conduct = .yes) :=
  outcomes check_f97717d27600_24 e
example : tests check_f97717d27600_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十三条（节选）　市人民政府和沿江区、县人民政府应当在沿江公共活动空间内按照有关技术标准、规范，配套建设无障碍设施，提高无障碍环境建设的系统化、智能化水平，为残疾人、老年人以及其他有无障碍需求的人群提供便利。
应为事项正反记录核对
-/
def check_f97717d27600_33 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, "在沿江公共活动空间内按照有关技术标准、规范，配套建设无障碍设施，提高无障碍环境建设的系统化、智能化水平，为残疾人、老年人以及其他有无障碍需求的人群提供便利"⟩
theorem rule_f97717d27600_33 (e : Evidence) :
    (review check_f97717d27600_33 e = present check_f97717d27600_33.mode ↔ eligible check_f97717d27600_33 e ∧
      e.confirms check_f97717d27600_33.conduct = .yes ∧ e.refutes check_f97717d27600_33.conduct = .no) ∧
    (review check_f97717d27600_33 e = absent check_f97717d27600_33.mode ↔ eligible check_f97717d27600_33 e ∧
      e.confirms check_f97717d27600_33.conduct = .no ∧ e.refutes check_f97717d27600_33.conduct = .yes) ∧
    (review check_f97717d27600_33 e = .conflict ↔ eligible check_f97717d27600_33 e ∧
      e.confirms check_f97717d27600_33.conduct = .yes ∧ e.refutes check_f97717d27600_33.conduct = .yes) :=
  outcomes check_f97717d27600_33 e
example : tests check_f97717d27600_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第六条（节选）　任何单位和个人不得为除巡游出租汽车以外的其他车辆喷涂专用或者相类似的巡游出租汽车车体颜色图案、安装专用或者相类似的巡游出租汽车营运标识和设施设备。
禁止事项正反记录核对
-/
def check_274815285f86_6 : Rule :=
  ⟨"任何单位和个人", .ban, "为除巡游出租汽车以外的其他车辆喷涂专用或者相类似的巡游出租汽车车体颜色图案、安装专用或者相类似的巡游出租汽车营运标识和设施设备"⟩
theorem rule_274815285f86_6 (e : Evidence) :
    (review check_274815285f86_6 e = present check_274815285f86_6.mode ↔ eligible check_274815285f86_6 e ∧
      e.confirms check_274815285f86_6.conduct = .yes ∧ e.refutes check_274815285f86_6.conduct = .no) ∧
    (review check_274815285f86_6 e = absent check_274815285f86_6.mode ↔ eligible check_274815285f86_6 e ∧
      e.confirms check_274815285f86_6.conduct = .no ∧ e.refutes check_274815285f86_6.conduct = .yes) ∧
    (review check_274815285f86_6 e = .conflict ↔ eligible check_274815285f86_6 e ∧
      e.confirms check_274815285f86_6.conduct = .yes ∧ e.refutes check_274815285f86_6.conduct = .yes) :=
  outcomes check_274815285f86_6 e
example : tests check_274815285f86_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第九条（节选）　外地公民在本市死亡需要将遗体运往户籍所在地火化的，应当由殡仪专用车辆运送。
应为事项正反记录核对
-/
def check_1b7ca53c8619_9 : Rule :=
  ⟨"外地公民在本市死亡需要将遗体运往户籍所在地火化的，", .duty, "由殡仪专用车辆运送"⟩
theorem rule_1b7ca53c8619_9 (e : Evidence) :
    (review check_1b7ca53c8619_9 e = present check_1b7ca53c8619_9.mode ↔ eligible check_1b7ca53c8619_9 e ∧
      e.confirms check_1b7ca53c8619_9.conduct = .yes ∧ e.refutes check_1b7ca53c8619_9.conduct = .no) ∧
    (review check_1b7ca53c8619_9 e = absent check_1b7ca53c8619_9.mode ↔ eligible check_1b7ca53c8619_9 e ∧
      e.confirms check_1b7ca53c8619_9.conduct = .no ∧ e.refutes check_1b7ca53c8619_9.conduct = .yes) ∧
    (review check_1b7ca53c8619_9 e = .conflict ↔ eligible check_1b7ca53c8619_9 e ∧
      e.confirms check_1b7ca53c8619_9.conduct = .yes ∧ e.refutes check_1b7ca53c8619_9.conduct = .yes) :=
  outcomes check_1b7ca53c8619_9 e
example : tests check_1b7ca53c8619_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第三十五条（节选）　殡葬管理工作人员应当认真履行职责，秉公办事，不准利用职权徇私舞弊。
应为事项正反记录核对
-/
def check_1b7ca53c8619_35 : Rule :=
  ⟨"殡葬管理工作人员", .duty, "认真履行职责，秉公办事，不准利用职权徇私舞弊"⟩
theorem rule_1b7ca53c8619_35 (e : Evidence) :
    (review check_1b7ca53c8619_35 e = present check_1b7ca53c8619_35.mode ↔ eligible check_1b7ca53c8619_35 e ∧
      e.confirms check_1b7ca53c8619_35.conduct = .yes ∧ e.refutes check_1b7ca53c8619_35.conduct = .no) ∧
    (review check_1b7ca53c8619_35 e = absent check_1b7ca53c8619_35.mode ↔ eligible check_1b7ca53c8619_35 e ∧
      e.confirms check_1b7ca53c8619_35.conduct = .no ∧ e.refutes check_1b7ca53c8619_35.conduct = .yes) ∧
    (review check_1b7ca53c8619_35 e = .conflict ↔ eligible check_1b7ca53c8619_35 e ∧
      e.confirms check_1b7ca53c8619_35.conduct = .yes ∧ e.refutes check_1b7ca53c8619_35.conduct = .yes) :=
  outcomes check_1b7ca53c8619_35 e
example : tests check_1b7ca53c8619_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四条（节选）　促进社会信用体系建设应当坚持依法推进、保障权益，政府主导、社会共建，信息共享、奖惩结合的原则。
应为事项正反记录核对
-/
def check_94544702489d_4 : Rule :=
  ⟨"促进社会信用体系建设", .duty, "坚持依法推进、保障权益，政府主导、社会共建，信息共享、奖惩结合的原则"⟩
theorem rule_94544702489d_4 (e : Evidence) :
    (review check_94544702489d_4 e = present check_94544702489d_4.mode ↔ eligible check_94544702489d_4 e ∧
      e.confirms check_94544702489d_4.conduct = .yes ∧ e.refutes check_94544702489d_4.conduct = .no) ∧
    (review check_94544702489d_4 e = absent check_94544702489d_4.mode ↔ eligible check_94544702489d_4 e ∧
      e.confirms check_94544702489d_4.conduct = .no ∧ e.refutes check_94544702489d_4.conduct = .yes) ∧
    (review check_94544702489d_4 e = .conflict ↔ eligible check_94544702489d_4 e ∧
      e.confirms check_94544702489d_4.conduct = .yes ∧ e.refutes check_94544702489d_4.conduct = .yes) :=
  outcomes check_94544702489d_4 e
example : tests check_94544702489d_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十六条（节选）　听证陈述人参加听证会，其所在单位应当给予支持，提供方便。
应为事项正反记录核对
-/
def check_38db80434386_46 : Rule :=
  ⟨"听证陈述人参加听证会，其所在单位", .duty, "给予支持，提供方便"⟩
theorem rule_38db80434386_46 (e : Evidence) :
    (review check_38db80434386_46 e = present check_38db80434386_46.mode ↔ eligible check_38db80434386_46 e ∧
      e.confirms check_38db80434386_46.conduct = .yes ∧ e.refutes check_38db80434386_46.conduct = .no) ∧
    (review check_38db80434386_46 e = absent check_38db80434386_46.mode ↔ eligible check_38db80434386_46 e ∧
      e.confirms check_38db80434386_46.conduct = .no ∧ e.refutes check_38db80434386_46.conduct = .yes) ∧
    (review check_38db80434386_46 e = .conflict ↔ eligible check_38db80434386_46 e ∧
      e.confirms check_38db80434386_46.conduct = .yes ∧ e.refutes check_38db80434386_46.conduct = .yes) :=
  outcomes check_38db80434386_46 e
example : tests check_38db80434386_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
