import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十七条（节选）　度假区内的企业歇业，应当依照法定程序办理有关歇业注销登记手续，并对其资产和债权债务进行清算。
并列行为核对
-/
def check_c878bac02b72_17 : Rule := ⟨"度假区内的企业歇业，", "依照法定程序办理有关歇业注销登记手续", .none, "对其资产和债权债务进行清算"⟩
theorem rule_c878bac02b72_17 (e : Evidence) :
    review check_c878bac02b72_17 e = .met ↔ fulfilled check_c878bac02b72_17 e :=
  met_iff check_c878bac02b72_17 e
example : tests check_c878bac02b72_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四条（节选）　市和区、县（市）人民政府应当将乡村建设作为乡村振兴工作的重要内容，纳入国民经济和社会发展规划纲要，并将乡村建设实施情况作为乡村振兴考核评价、工作年度报告、监督检查的内容。
并列行为核对
-/
def check_b5495c42a799_4 : Rule := ⟨"市和区、县（市）人民政府", "将乡村建设作为乡村振兴工作的重要内容，纳入国民经济和社会发展规划纲要", .none, "将乡村建设实施情况作为乡村振兴考核评价、工作年度报告、监督检查的内容"⟩
theorem rule_b5495c42a799_4 (e : Evidence) :
    review check_b5495c42a799_4 e = .met ↔ fulfilled check_b5495c42a799_4 e :=
  met_iff check_b5495c42a799_4 e
example : tests check_b5495c42a799_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十八条（节选）　公共汽车客运服务设施的设计、施工和监理，建设单位应当委托具有相应资质的单位实施，并严格执行有关技术标准和规范。
并列行为核对
-/
def check_817154cf3755_18 : Rule := ⟨"公共汽车客运服务设施的设计、施工和监理，建设单位", "委托具有相应资质的单位实施", .none, "严格执行有关技术标准和规范"⟩
theorem rule_817154cf3755_18 (e : Evidence) :
    review check_817154cf3755_18 e = .met ↔ fulfilled check_817154cf3755_18 e :=
  met_iff check_817154cf3755_18 e
example : tests check_817154cf3755_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十四条（节选）　运输物体高度超过电车触线网、馈线网的，应当事先与公共汽车客运经营者协商，并在公共汽车客运经营者的配合下，
并列行为核对
-/
def check_817154cf3755_24 : Rule := ⟨"运输物体高度超过电车触线网、馈线网的，", "事先与公共汽车客运经营者协商", .none, "在公共汽车客运经营者的配合下"⟩
theorem rule_817154cf3755_24 (e : Evidence) :
    review check_817154cf3755_24 e = .met ↔ fulfilled check_817154cf3755_24 e :=
  met_iff check_817154cf3755_24 e
example : tests check_817154cf3755_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十九条（节选）　区、县（市）人民政府应当明确本行政区域内农村公路养护最低投入标准并执行动态调整，
并列行为核对
-/
def check_70255d153d62_29 : Rule := ⟨"区、县（市）人民政府", "明确本行政区域内农村公路养护最低投入标准", .none, "执行动态调整"⟩
theorem rule_70255d153d62_29 (e : Evidence) :
    review check_70255d153d62_29 e = .met ↔ fulfilled check_70255d153d62_29 e :=
  met_iff check_70255d153d62_29 e
example : tests check_70255d153d62_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十二条（节选）　区、县（市）交通运输主管部门应当会同发展和改革、财政等部门，根据农村公路路况巡查、技术状况检测和评定结果，组织编制农村公路年度养护计划，并报市交通运输主管部门备案。
并列行为核对
-/
def check_70255d153d62_32 : Rule := ⟨"区、县（市）交通运输主管部门", "会同发展和改革、财政等部门，根据农村公路路况巡查、技术状况检测和评定结果，组织编制农村公路年度养护计划", .none, "报市交通运输主管部门备案"⟩
theorem rule_70255d153d62_32 (e : Evidence) :
    review check_70255d153d62_32 e = .met ↔ fulfilled check_70255d153d62_32 e :=
  met_iff check_70255d153d62_32 e
example : tests check_70255d153d62_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第九条（节选）　可分配收益应当优先弥补以前年度亏损，并且按照章程规定比例计提公积公益金，
并列行为核对
-/
def check_e52333f8db5c_9 : Rule := ⟨"可分配收益", "优先弥补以前年度亏损", .none, "按照章程规定比例计提公积公益金"⟩
theorem rule_e52333f8db5c_9 (e : Evidence) :
    review check_e52333f8db5c_9 e = .met ↔ fulfilled check_e52333f8db5c_9 e :=
  met_iff check_e52333f8db5c_9 e
example : tests check_e52333f8db5c_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十二条（节选）　绿化工程的设计、施工等工作应当由具有相应资质的单位承担，并符合有关技术标准和规范。
并列行为核对
-/
def check_1b4dd39acc1e_12 : Rule := ⟨"绿化工程的设计、施工等工作", "由具有相应资质的单位承担", .none, "符合有关技术标准和规范"⟩
theorem rule_1b4dd39acc1e_12 (e : Evidence) :
    review check_1b4dd39acc1e_12 e = .met ↔ fulfilled check_1b4dd39acc1e_12 e :=
  met_iff check_1b4dd39acc1e_12 e
example : tests check_1b4dd39acc1e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二十七条（节选）　与桥涵相联接的通道，应当按照有关规定和要求建设，建成后由产权单位负责养护、管理，并接受市政设施主管部门的监督。
并列行为核对
-/
def check_8afb9d0ad596_27 : Rule := ⟨"与桥涵相联接的通道，", "按照有关规定和要求建设，建成后由产权单位负责养护、管理", .none, "接受市政设施主管部门的监督"⟩
theorem rule_8afb9d0ad596_27 (e : Evidence) :
    review check_8afb9d0ad596_27 e = .met ↔ fulfilled check_8afb9d0ad596_27 e :=
  met_iff check_8afb9d0ad596_27 e
example : tests check_8afb9d0ad596_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十一条（节选）　区、县（市）人民政府应当根据建筑垃圾污染环境防治工作规划、环境卫生专项规划、城乡建设用地竖向规划等，依法组织建设本行政区域内建筑垃圾中转场地、利用处置场所，并将相关信息在建筑垃圾综合监管服务系统上公开发布。
并列行为核对
-/
def check_e93747391600_11 : Rule := ⟨"区、县（市）人民政府", "根据建筑垃圾污染环境防治工作规划、环境卫生专项规划、城乡建设用地竖向规划等，依法组织建设本行政区域内建筑垃圾中转场地、利用处置场所", .none, "将相关信息在建筑垃圾综合监管服务系统上公开发布"⟩
theorem rule_e93747391600_11 (e : Evidence) :
    review check_e93747391600_11 e = .met ↔ fulfilled check_e93747391600_11 e :=
  met_iff check_e93747391600_11 e
example : tests check_e93747391600_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十一条（节选）　桩基、深基坑、隧道等工程施工前，建设单位应当按规定委托有相应资质的机构做好施工区周边可能被损坏的建筑物、构筑物的安全鉴定，并将安全鉴定资料提供给施工、监理等单位，
并列行为核对
-/
def check_9068ab1e158f_11 : Rule := ⟨"桩基、深基坑、隧道等工程施工前，建设单位", "按规定委托有相应资质的机构做好施工区周边可能被损坏的建筑物、构筑物的安全鉴定", .none, "将安全鉴定资料提供给施工、监理等单位"⟩
theorem rule_9068ab1e158f_11 (e : Evidence) :
    review check_9068ab1e158f_11 e = .met ↔ fulfilled check_9068ab1e158f_11 e :=
  met_iff check_9068ab1e158f_11 e
example : tests check_9068ab1e158f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第六条（节选）　被补偿人应当在规定的签约期限内完成签约并按照协议约定搬迁。
并列行为核对
-/
def check_ba0a3112b7a6_6 : Rule := ⟨"被补偿人", "在规定的签约期限内完成签约", .none, "按照协议约定搬迁"⟩
theorem rule_ba0a3112b7a6_6 (e : Evidence) :
    review check_ba0a3112b7a6_6 e = .met ↔ fulfilled check_ba0a3112b7a6_6 e :=
  met_iff check_ba0a3112b7a6_6 e
example : tests check_ba0a3112b7a6_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第八条（节选）　志愿服务组织在开展志愿服务活动前应当将志愿服务计划报志愿服务工作委员会备案，并在志愿服务活动结束后三十天内，
并列行为核对
-/
def check_1798c800d825_8 : Rule := ⟨"志愿服务组织在开展志愿服务活动前", "将志愿服务计划报志愿服务工作委员会备案", .none, "在志愿服务活动结束后三十天内"⟩
theorem rule_1798c800d825_8 (e : Evidence) :
    review check_1798c800d825_8 e = .met ↔ fulfilled check_1798c800d825_8 e :=
  met_iff check_1798c800d825_8 e
example : tests check_1798c800d825_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四条（节选）　市人民政府应当完善政策措施，发挥政府投资资金的引导和带动作用，并建立政府投资范围定期评估调整机制，
并列行为核对
-/
def check_97a4c46834ed_4 : Rule := ⟨"市人民政府", "完善政策措施，发挥政府投资资金的引导和带动作用", .none, "建立政府投资范围定期评估调整机制"⟩
theorem rule_97a4c46834ed_4 (e : Evidence) :
    review check_97a4c46834ed_4 e = .met ↔ fulfilled check_97a4c46834ed_4 e :=
  met_iff check_97a4c46834ed_4 e
example : tests check_97a4c46834ed_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第十三条（节选）　市发展和改革部门应当对项目建议书提出的项目建设必要性进行审查并作出决定。
并列行为核对
-/
def check_97a4c46834ed_13 : Rule := ⟨"市发展和改革部门", "对项目建议书提出的项目建设必要性进行审查", .none, "作出决定"⟩
theorem rule_97a4c46834ed_13 (e : Evidence) :
    review check_97a4c46834ed_13 e = .met ↔ fulfilled check_97a4c46834ed_13 e :=
  met_iff check_97a4c46834ed_13 e
example : tests check_97a4c46834ed_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十七条（节选）　项目实施过程中，因政策调整、价格上涨、地质条件发生重大变化等因素导致投资概算增加的，项目单位应当分析超过概算的原因和责任，提出调整方案及资金来源，并向原概算审批机关申请概算调整。
并列行为核对
-/
def check_97a4c46834ed_27 : Rule := ⟨"项目实施过程中，因政策调整、价格上涨、地质条件发生重大变化等因素导致投资概算增加的，项目单位", "分析超过概算的原因和责任，提出调整方案及资金来源", .none, "向原概算审批机关申请概算调整"⟩
theorem rule_97a4c46834ed_27 (e : Evidence) :
    review check_97a4c46834ed_27 e = .met ↔ fulfilled check_97a4c46834ed_27 e :=
  met_iff check_97a4c46834ed_27 e
example : tests check_97a4c46834ed_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十一条（节选）　政府投资项目应当按照国家规定合理确定建设工期并严格执行，
并列行为核对
-/
def check_97a4c46834ed_31 : Rule := ⟨"政府投资项目", "按照国家规定合理确定建设工期", .none, "严格执行"⟩
theorem rule_97a4c46834ed_31 (e : Evidence) :
    review check_97a4c46834ed_31 e = .met ↔ fulfilled check_97a4c46834ed_31 e :=
  met_iff check_97a4c46834ed_31 e
example : tests check_97a4c46834ed_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十二条（节选）　政府投资项目工程竣工验收合格后形成的固定资产，应当依法办理产权登记，并按照规定完成国有资产备案、资产移交和入账。
并列行为核对
-/
def check_97a4c46834ed_32 : Rule := ⟨"政府投资项目工程竣工验收合格后形成的固定资产，", "依法办理产权登记", .none, "按照规定完成国有资产备案、资产移交和入账"⟩
theorem rule_97a4c46834ed_32 (e : Evidence) :
    review check_97a4c46834ed_32 e = .met ↔ fulfilled check_97a4c46834ed_32 e :=
  met_iff check_97a4c46834ed_32 e
example : tests check_97a4c46834ed_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四十条（节选）　政府投资年度计划和政府投资项目的审批、实施、绩效评价、监督的信息应当依法公开，并接受社会公众的监督。
并列行为核对
-/
def check_97a4c46834ed_40 : Rule := ⟨"政府投资年度计划和政府投资项目的审批、实施、绩效评价、监督的信息", "依法公开", .none, "接受社会公众的监督"⟩
theorem rule_97a4c46834ed_40 (e : Evidence) :
    review check_97a4c46834ed_40 e = .met ↔ fulfilled check_97a4c46834ed_40 e :=
  met_iff check_97a4c46834ed_40 e
example : tests check_97a4c46834ed_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十六条（节选）　经营文物和文物监管物品的单位和个人，必须持有省文物行政管理部门核发的文物（或文物监管物品）经营许可证、工商行政管理部门颁发的营业执照，并在规定的经营范围和经营地点内经营。
并列行为核对
-/
def check_a32a112b6f94_16 : Rule := ⟨"经营文物和文物监管物品的单位和个人，", "持有省文物行政管理部门核发的文物（或文物监管物品）经营许可证、工商行政管理部门颁发的营业执照", .none, "在规定的经营范围和经营地点内经营"⟩
theorem rule_a32a112b6f94_16 (e : Evidence) :
    review check_a32a112b6f94_16 e = .met ↔ fulfilled check_a32a112b6f94_16 e :=
  met_iff check_a32a112b6f94_16 e
example : tests check_a32a112b6f94_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十二条（节选）　区、县（市）旅游主管部门应当结合本地旅游特色，确定本地旅游宣传形象并对外推广。
并列行为核对
-/
def check_03816d55ea45_12 : Rule := ⟨"区、县（市）旅游主管部门", "结合本地旅游特色，确定本地旅游宣传形象", .none, "对外推广"⟩
theorem rule_03816d55ea45_12 (e : Evidence) :
    review check_03816d55ea45_12 e = .met ↔ fulfilled check_03816d55ea45_12 e :=
  met_iff check_03816d55ea45_12 e
example : tests check_03816d55ea45_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十四条（节选）　旅游区（点）以及具有旅游功能的重点项目的开发、建设应当符合旅游发展规划并按照规定办理有关手续。
并列行为核对
-/
def check_03816d55ea45_34 : Rule := ⟨"旅游区（点）以及具有旅游功能的重点项目的开发、建设", "符合旅游发展规划", .none, "按照规定办理有关手续"⟩
theorem rule_03816d55ea45_34 (e : Evidence) :
    review check_03816d55ea45_34 e = .met ↔ fulfilled check_03816d55ea45_34 e :=
  met_iff check_03816d55ea45_34 e
example : tests check_03816d55ea45_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十五条（节选）　承担旅游运输的车辆、船舶，应当配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备，并保持安全设施设备正常使用。
并列行为核对
-/
def check_03816d55ea45_45 : Rule := ⟨"承担旅游运输的车辆、船舶，", "配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备", .none, "保持安全设施设备正常使用"⟩
theorem rule_03816d55ea45_45 (e : Evidence) :
    review check_03816d55ea45_45 e = .met ↔ fulfilled check_03816d55ea45_45 e :=
  met_iff check_03816d55ea45_45 e
example : tests check_03816d55ea45_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十七条（节选）　市和区、县（市）人民政府建设行政管理和公共服务智慧应用系统，应当通过招标等方式统一购买云计算服务，并实施集中管理。
并列行为核对
-/
def check_f7d7a0ce10e0_47 : Rule := ⟨"市和区、县（市）人民政府建设行政管理和公共服务智慧应用系统，", "通过招标等方式统一购买云计算服务", .none, "实施集中管理"⟩
theorem rule_f7d7a0ce10e0_47 (e : Evidence) :
    review check_f7d7a0ce10e0_47 e = .met ↔ fulfilled check_f7d7a0ce10e0_47 e :=
  met_iff check_f7d7a0ce10e0_47 e
example : tests check_f7d7a0ce10e0_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第十条（节选）　淳安县人民政府应当依法划定千岛湖保护范围，并向社会公告，
并列公开核对
-/
def check_a1529ebaba4b_10 : Rule := ⟨"淳安县人民政府", "依法划定千岛湖保护范围", .audience "向社会", "公告"⟩
theorem rule_a1529ebaba4b_10 (e : Evidence) :
    review check_a1529ebaba4b_10 e = .met ↔ fulfilled check_a1529ebaba4b_10 e :=
  met_iff check_a1529ebaba4b_10 e
example : tests check_a1529ebaba4b_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四十八条（节选）　前期物业服务合同履行期间，物业服务人应当开设共有收入专门账户，定期将共有收入使用、管理的详细情况向全体业主公布，并按照规定在本市物业管理信息网络系统填报相关信息；
并列行为核对
-/
def check_2b7f3803d975_48 : Rule := ⟨"前期物业服务合同履行期间，物业服务人", "开设共有收入专门账户，定期将共有收入使用、管理的详细情况向全体业主公布", .none, "按照规定在本市物业管理信息网络系统填报相关信息"⟩
theorem rule_2b7f3803d975_48 (e : Evidence) :
    review check_2b7f3803d975_48 e = .met ↔ fulfilled check_2b7f3803d975_48 e :=
  met_iff check_2b7f3803d975_48 e
example : tests check_2b7f3803d975_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十三条（节选）　生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，应当按照职责分工对其管辖范围内的噪声进行监测，并依法对其管辖范围内排放噪声的单位和个人进行现场监督检查，
并列依据核对
-/
def check_3c3f403e91cb_13 : Rule := ⟨"生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，", "按照职责分工对其管辖范围内的噪声进行监测", .legalBasis "依法", "对其管辖范围内排放噪声的单位和个人进行现场监督检查"⟩
theorem rule_3c3f403e91cb_13 (e : Evidence) :
    review check_3c3f403e91cb_13 e = .met ↔ fulfilled check_3c3f403e91cb_13 e :=
  met_iff check_3c3f403e91cb_13 e
example : tests check_3c3f403e91cb_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当完善对科普产业的公共服务，营造发展环境，鼓励单位和个人兴办科普产业，并给予政策扶持。
并列行为核对
-/
def check_beb278225c00_33 : Rule := ⟨"市和区、县（市）人民政府", "完善对科普产业的公共服务，营造发展环境，鼓励单位和个人兴办科普产业", .none, "给予政策扶持"⟩
theorem rule_beb278225c00_33 (e : Evidence) :
    review check_beb278225c00_33 e = .met ↔ fulfilled check_beb278225c00_33 e :=
  met_iff check_beb278225c00_33 e
example : tests check_beb278225c00_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十一条（节选）　起草地方性法规草案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_5a09125f22fb_11 : Rule := ⟨"起草地方性法规草案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_5a09125f22fb_11 (e : Evidence) :
    review check_5a09125f22fb_11 e = .met ↔ fulfilled check_5a09125f22fb_11 e :=
  met_iff check_5a09125f22fb_11 e
example : tests check_5a09125f22fb_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第八条（节选）　湘湖度假区规划的修改，应当依照法律、法规规定的修改条件和程序进行，并按照原审批权限审批。
并列行为核对
-/
def check_88206e577cde_8 : Rule := ⟨"湘湖度假区规划的修改，", "依照法律、法规规定的修改条件和程序进行", .none, "按照原审批权限审批"⟩
theorem rule_88206e577cde_8 (e : Evidence) :
    review check_88206e577cde_8 e = .met ↔ fulfilled check_88206e577cde_8 e :=
  met_iff check_88206e577cde_8 e
example : tests check_88206e577cde_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十条（节选）　度假区管委会应当完善湘湖度假区内的道路、停车场、码头、船舶停泊区等交通基础设施，并建设必要的车船污染物接收装置。
并列行为核对
-/
def check_88206e577cde_20 : Rule := ⟨"度假区管委会", "完善湘湖度假区内的道路、停车场、码头、船舶停泊区等交通基础设施", .none, "建设必要的车船污染物接收装置"⟩
theorem rule_88206e577cde_20 (e : Evidence) :
    review check_88206e577cde_20 e = .met ↔ fulfilled check_88206e577cde_20 e :=
  met_iff check_88206e577cde_20 e
example : tests check_88206e577cde_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十条（节选）　市和区、县（市）人民政府应当优先发展公共交通，并加强对慢行交通系统的研究，
并列行为核对
-/
def check_77762c64847f_20 : Rule := ⟨"市和区、县（市）人民政府", "优先发展公共交通", .none, "加强对慢行交通系统的研究"⟩
theorem rule_77762c64847f_20 (e : Evidence) :
    review check_77762c64847f_20 e = .met ↔ fulfilled check_77762c64847f_20 e :=
  met_iff check_77762c64847f_20 e
example : tests check_77762c64847f_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十六条（节选）　西湖文化景观遗产区内的生产经营服务活动所产生的废水、废气、固体废物等污染物应当按照国家规定的标准排放，并逐步削减污染物排放总量。
并列行为核对
-/
def check_e0a9b96423fb_16 : Rule := ⟨"西湖文化景观遗产区内的生产经营服务活动所产生的废水、废气、固体废物等污染物", "按照国家规定的标准排放", .none, "逐步削减污染物排放总量"⟩
theorem rule_e0a9b96423fb_16 (e : Evidence) :
    review check_e0a9b96423fb_16 e = .met ↔ fulfilled check_e0a9b96423fb_16 e :=
  met_iff check_e0a9b96423fb_16 e
example : tests check_e0a9b96423fb_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第七条（节选）　风景区内的所有单位涉及风景区的工作和活动，应当服从风景区的规划要求并接受风景区管委会的统一管理。
并列行为核对
-/
def check_c7039608f55f_7 : Rule := ⟨"风景区内的所有单位涉及风景区的工作和活动，", "服从风景区的规划要求", .none, "接受风景区管委会的统一管理"⟩
theorem rule_c7039608f55f_7 (e : Evidence) :
    review check_c7039608f55f_7 e = .met ↔ fulfilled check_c7039608f55f_7 e :=
  met_iff check_c7039608f55f_7 e
example : tests check_c7039608f55f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十一条（节选）　钱塘新区应当为创新创业人才在创业投资、户籍办理、子女入学、社会保险、住房保障等方面提供便利，并按照规定给予相应的优惠待遇。
并列行为核对
-/
def check_00a0a3d1088b_21 : Rule := ⟨"钱塘新区", "为创新创业人才在创业投资、户籍办理、子女入学、社会保险、住房保障等方面提供便利", .none, "按照规定给予相应的优惠待遇"⟩
theorem rule_00a0a3d1088b_21 (e : Evidence) :
    review check_00a0a3d1088b_21 e = .met ↔ fulfilled check_00a0a3d1088b_21 e :=
  met_iff check_00a0a3d1088b_21 e
example : tests check_00a0a3d1088b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第四条（节选）　天目山保护区的保护、建设、利用和管理应当坚持严格保护、统一规划、科学利用、多方参与、永续发展的原则，并妥善处理与当地经济建设和居民生产、生活的关系。
并列行为核对
-/
def check_8ae7a8bb0dd5_4 : Rule := ⟨"天目山保护区的保护、建设、利用和管理", "坚持严格保护、统一规划、科学利用、多方参与、永续发展的原则", .none, "妥善处理与当地经济建设和居民生产、生活的关系"⟩
theorem rule_8ae7a8bb0dd5_4 (e : Evidence) :
    review check_8ae7a8bb0dd5_4 e = .met ↔ fulfilled check_8ae7a8bb0dd5_4 e :=
  met_iff check_8ae7a8bb0dd5_4 e
example : tests check_8ae7a8bb0dd5_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
