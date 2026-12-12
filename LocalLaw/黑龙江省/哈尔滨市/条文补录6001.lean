import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十条（节选）　中小学校用地应当在地质安全、形状规整、交通便利、公共设施完善的地段选址，不得毗邻危及学校安全、影响教育教学和师生身心健康的场所。
同案履行及禁止核对
-/
def check_88fd3e1c00e3_10 : Rule :=
  ⟨"中小学校用地应当", "在地质安全、形状规整、交通便利、公共设施完善的地段选址", "不得", "毗邻危及学校安全、影响教育教学和师生身心健康的场所", .mustNot⟩
theorem rule_88fd3e1c00e3_10 (e : Evidence) :
    review check_88fd3e1c00e3_10 e = .met ↔ complete check_88fd3e1c00e3_10 e :=
  met_iff check_88fd3e1c00e3_10 e
example : tests check_88fd3e1c00e3_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十五条（节选）　机关、企事业单位、社会团体及其他组织应当为本单位职工体育健身活动提供时间、场所、设施等基本条件，并根据各自特点组织开展广播体操及其他体育健身活动。
同案两步履行核对
-/
def check_9caed8fef630_15 : Rule :=
  ⟨"机关、企事业单位、社会团体及其他组织应当", "为本单位职工体育健身活动提供时间、场所、设施等基本条件", "并", "根据各自特点组织开展广播体操及其他体育健身活动", .must⟩
theorem rule_9caed8fef630_15 (e : Evidence) :
    review check_9caed8fef630_15 e = .met ↔ complete check_9caed8fef630_15 e :=
  met_iff check_9caed8fef630_15 e
example : tests check_9caed8fef630_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四十一条（节选）　交易犬只应当在依法设立的专门交易场所进行，不得流动售犬或者占道售犬。
同案履行及禁止核对
-/
def check_fe3a14d16910_41 : Rule :=
  ⟨"交易犬只应当", "在依法设立的专门交易场所进行", "不得", "流动售犬或者占道售犬", .mustNot⟩
theorem rule_fe3a14d16910_41 (e : Evidence) :
    review check_fe3a14d16910_41 e = .met ↔ complete check_fe3a14d16910_41 e :=
  met_iff check_fe3a14d16910_41 e
example : tests check_fe3a14d16910_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十九条（节选）　受赠款项应当专项用于历史文化名城保护，不得挪作他用。
同案履行及禁止核对
-/
def check_826390397154_59 : Rule :=
  ⟨"受赠款项应当", "专项用于历史文化名城保护", "不得", "挪作他用", .mustNot⟩
theorem rule_826390397154_59 (e : Evidence) :
    review check_826390397154_59 e = .met ↔ complete check_826390397154_59 e :=
  met_iff check_826390397154_59 e
example : tests check_826390397154_59 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十七条（节选）　分期建设的住宅项目，应当合理划分配套设施、绿地和需配建的保障性住房建设，并优先安排。
同案两步履行核对
-/
def check_74a9f6ad62ef_47 : Rule :=
  ⟨"分期建设的住宅项目，应当", "合理划分配套设施、绿地和需配建的保障性住房建设", "并", "优先安排", .must⟩
theorem rule_74a9f6ad62ef_47 (e : Evidence) :
    review check_74a9f6ad62ef_47 e = .met ↔ complete check_74a9f6ad62ef_47 e :=
  met_iff check_74a9f6ad62ef_47 e
example : tests check_74a9f6ad62ef_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十七条（节选）　用户应当缴纳水费，不得拖欠或者拒付。
同案履行及禁止核对
-/
def check_5631913bfe46_37 : Rule :=
  ⟨"用户应当", "缴纳水费", "不得", "拖欠或者拒付", .mustNot⟩
theorem rule_5631913bfe46_37 (e : Evidence) :
    review check_5631913bfe46_37 e = .met ↔ complete check_5631913bfe46_37 e :=
  met_iff check_5631913bfe46_37 e
example : tests check_5631913bfe46_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十五条（节选）　洗浴、洗车等非居民用户用水，影响居民生活用水时，其产权所有者、经营者和二次供水设施维护单位，应当配合供水单位设置专用供水管道，保障居民生活用水。
并列行动分别核对
-/
def check_5631913bfe46_45 : Rule :=
  ⟨"洗浴、洗车等非居民用户用水，影响居民生活用水时，其产权所有者、经营者和二次供水设施维护单位，应当", "配合供水单位设置专用供水管道", "", "保障居民生活用水", .must⟩
theorem rule_5631913bfe46_45 (e : Evidence) :
    review check_5631913bfe46_45 e = .met ↔ complete check_5631913bfe46_45 e :=
  met_iff check_5631913bfe46_45 e
example : tests check_5631913bfe46_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第二十八条（节选）　公共汽车、电车和轮渡船发生安全事故时，驾驶员、乘务员、水手应当采取救援措施，并及时报告有关行政管理部门和所在公交企业。
同案两步履行核对
-/
def check_b5fb1aad4ce3_28 : Rule :=
  ⟨"公共汽车、电车和轮渡船发生安全事故时，驾驶员、乘务员、水手应当", "采取救援措施", "并", "及时报告有关行政管理部门和所在公交企业", .must⟩
theorem rule_b5fb1aad4ce3_28 (e : Evidence) :
    review check_b5fb1aad4ce3_28 e = .met ↔ complete check_b5fb1aad4ce3_28 e :=
  met_iff check_b5fb1aad4ce3_28 e
example : tests check_b5fb1aad4ce3_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十五条（节选）　排水户应当接受监测，如实提供有关资料。
并列行动分别核对
-/
def check_36aa82c3d685_25 : Rule :=
  ⟨"排水户应当", "接受监测", "", "如实提供有关资料", .must⟩
theorem rule_36aa82c3d685_25 (e : Evidence) :
    review check_36aa82c3d685_25 e = .met ↔ complete check_36aa82c3d685_25 e :=
  met_iff check_36aa82c3d685_25 e
example : tests check_36aa82c3d685_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十一条（节选）　城市轨道交通涉及公共安全方面的设施设备和场地、用房、系统、装备等，应当与城市轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理。
同案两步履行核对
-/
def check_8bb90a4ad258_11 : Rule :=
  ⟨"城市轨道交通涉及公共安全方面的设施设备和场地、用房、系统、装备等，应当", "与城市轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用", "并", "加强运行维护管理", .must⟩
theorem rule_8bb90a4ad258_11 (e : Evidence) :
    review check_8bb90a4ad258_11 e = .met ↔ complete check_8bb90a4ad258_11 e :=
  met_iff check_8bb90a4ad258_11 e
example : tests check_8bb90a4ad258_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第四十三条（节选）　发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件时，客运出租汽车经营者和驾驶员应当服从交通运输部门的统一指挥和调度，完成指令性运输任务。
并列行动分别核对
-/
def check_cde91cab2cd8_43 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件时，客运出租汽车经营者和驾驶员应当", "服从交通运输部门的统一指挥和调度", "", "完成指令性运输任务", .must⟩
theorem rule_cde91cab2cd8_43 (e : Evidence) :
    review check_cde91cab2cd8_43 e = .met ↔ complete check_cde91cab2cd8_43 e :=
  met_iff check_cde91cab2cd8_43 e
example : tests check_cde91cab2cd8_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第十四条（节选）　广告经营者或者发布者应当查验技术广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致，不得设计、制作、代理和发布内容不实或者证明文件不全的技术广告。
同案履行及禁止核对
-/
def check_4bb0702fabce_14 : Rule :=
  ⟨"广告经营者或者发布者应当", "查验技术广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致", "不得", "设计、制作、代理和发布内容不实或者证明文件不全的技术广告", .mustNot⟩
theorem rule_4bb0702fabce_14 (e : Evidence) :
    review check_4bb0702fabce_14 e = .met ↔ complete check_4bb0702fabce_14 e :=
  met_iff check_4bb0702fabce_14 e
example : tests check_4bb0702fabce_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十四条（节选）　从事水生态监测活动的单位和人员，应当按照规定及时、准确地报送水生态监测资料，不得漏报、迟报、瞒报、虚报。
同案履行及禁止核对
-/
def check_06f057ae29d9_14 : Rule :=
  ⟨"从事水生态监测活动的单位和人员，应当", "按照规定及时、准确地报送水生态监测资料", "不得", "漏报、迟报、瞒报、虚报", .mustNot⟩
theorem rule_06f057ae29d9_14 (e : Evidence) :
    review check_06f057ae29d9_14 e = .met ↔ complete check_06f057ae29d9_14 e :=
  met_iff check_06f057ae29d9_14 e
example : tests check_06f057ae29d9_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十二条（节选）　河道整治所增加的土地属国家所有，应当纳入城市规划和土地利用规划，并根据需要优先安排河道管理和防汛物资仓储用地。
同案两步履行核对
-/
def check_1011717703fe_12 : Rule :=
  ⟨"河道整治所增加的土地属国家所有，应当", "纳入城市规划和土地利用规划", "并", "根据需要优先安排河道管理和防汛物资仓储用地", .must⟩
theorem rule_1011717703fe_12 (e : Evidence) :
    review check_1011717703fe_12 e = .met ↔ complete check_1011717703fe_12 e :=
  met_iff check_1011717703fe_12 e
example : tests check_1011717703fe_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十四条（节选）　新建、改建或者扩建住宅、公共建筑、公共设施等建设工程，应当按照国家标准配套建设生活垃圾分类收集设施，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_c24cfc0948b1_14 : Rule :=
  ⟨"新建、改建或者扩建住宅、公共建筑、公共设施等建设工程，应当", "按照国家标准配套建设生活垃圾分类收集设施", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_c24cfc0948b1_14 (e : Evidence) :
    review check_c24cfc0948b1_14 e = .met ↔ complete check_c24cfc0948b1_14 e :=
  met_iff check_c24cfc0948b1_14 e
example : tests check_c24cfc0948b1_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十条（节选）　市、区县（市）人民政府和有关部门在招商引资、政府采购、招标投标等方面，应当履行向市场主体依法作出的承诺以及依法订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由拒绝履行。
同案履行及禁止核对
-/
def check_94544702489d_10 : Rule :=
  ⟨"市、区县（市）人民政府和有关部门在招商引资、政府采购、招标投标等方面，应当", "履行向市场主体依法作出的承诺以及依法订立的合同", "不得", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由拒绝履行", .mustNot⟩
theorem rule_94544702489d_10 (e : Evidence) :
    review check_94544702489d_10 e = .met ↔ complete check_94544702489d_10 e :=
  met_iff check_94544702489d_10 e
example : tests check_94544702489d_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
