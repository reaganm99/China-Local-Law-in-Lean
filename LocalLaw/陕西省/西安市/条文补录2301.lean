import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十五条（节选）　机关、团体、企业事业单位、宗教活动场所等占用和使用的不可移动文物，应当按照不可移动文物的类型，分别登记造册，建立档案，并接受文物行政部门对不可移动文物保护工作的指导和监督。
并列行为核对
-/
def check_01dfc3440344_45 : Rule := ⟨"机关、团体、企业事业单位、宗教活动场所等占用和使用的不可移动文物，", "按照不可移动文物的类型，分别登记造册，建立档案", .none, "接受文物行政部门对不可移动文物保护工作的指导和监督"⟩
theorem rule_01dfc3440344_45 (e : Evidence) :
    review check_01dfc3440344_45 e = .met ↔ fulfilled check_01dfc3440344_45 e :=
  met_iff check_01dfc3440344_45 e
example : tests check_01dfc3440344_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第七条（节选）　学校举办者应当为学校配备相应的安全保卫人员，并保障其经费。
并列行为核对
-/
def check_143a44566586_7 : Rule := ⟨"学校举办者", "为学校配备相应的安全保卫人员", .none, "保障其经费"⟩
theorem rule_143a44566586_7 (e : Evidence) :
    review check_143a44566586_7 e = .met ↔ fulfilled check_143a44566586_7 e :=
  met_iff check_143a44566586_7 e
example : tests check_143a44566586_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十五条（节选）　从事特种作业的职工必须经过培训，并取得特种作业资格。
并列行为核对
-/
def check_ab9b3469abc2_35 : Rule := ⟨"从事特种作业的职工", "经过培训", .none, "取得特种作业资格"⟩
theorem rule_ab9b3469abc2_35 (e : Evidence) :
    review check_ab9b3469abc2_35 e = .met ↔ fulfilled check_ab9b3469abc2_35 e :=
  met_iff check_ab9b3469abc2_35 e
example : tests check_ab9b3469abc2_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十六条（节选）　职工董事、职工监事应当积极履行职责，听取职工的意见和建议，并向职工代表大会报告参与公司决策、监督的情况，
并列行为核对
-/
def check_fbb1087d55a0_46 : Rule := ⟨"职工董事、职工监事", "积极履行职责，听取职工的意见和建议", .none, "向职工代表大会报告参与公司决策、监督的情况"⟩
theorem rule_fbb1087d55a0_46 (e : Evidence) :
    review check_fbb1087d55a0_46 e = .met ↔ fulfilled check_fbb1087d55a0_46 e :=
  met_iff check_fbb1087d55a0_46 e
example : tests check_fbb1087d55a0_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三十九条（节选）　举办单位、场馆单位和会展服务单位收集个人信息的，应当公开个人信息处理规则，明示处理的目的、方式和范围，并取得个人的同意。
并列行为核对
-/
def check_e3e6db7db8c6_39 : Rule := ⟨"举办单位、场馆单位和会展服务单位收集个人信息的，", "公开个人信息处理规则，明示处理的目的、方式和范围", .none, "取得个人的同意"⟩
theorem rule_e3e6db7db8c6_39 (e : Evidence) :
    review check_e3e6db7db8c6_39 e = .met ↔ fulfilled check_e3e6db7db8c6_39 e :=
  met_iff check_e3e6db7db8c6_39 e
example : tests check_e3e6db7db8c6_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十八条（节选）　管理中心及受委托银行应当向缴存单位和缴存职工提供准确、便捷的住房公积金账户信息查询服务，并向社会公布查询的途径和方法。
并列公开核对
-/
def check_aa3fb0c3dd9d_38 : Rule := ⟨"管理中心及受委托银行", "向缴存单位和缴存职工提供准确、便捷的住房公积金账户信息查询服务", .audience "向社会", "公布查询的途径和方法"⟩
theorem rule_aa3fb0c3dd9d_38 (e : Evidence) :
    review check_aa3fb0c3dd9d_38 e = .met ↔ fulfilled check_aa3fb0c3dd9d_38 e :=
  met_iff check_aa3fb0c3dd9d_38 e
example : tests check_aa3fb0c3dd9d_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十五条（节选）　消费者进行投诉、申诉，应当实事求是，并提供相应的证据。
并列行为核对
-/
def check_7193f0a2cdcc_35 : Rule := ⟨"消费者进行投诉、申诉，", "实事求是", .none, "提供相应的证据"⟩
theorem rule_7193f0a2cdcc_35 (e : Evidence) :
    review check_7193f0a2cdcc_35 e = .met ↔ fulfilled check_7193f0a2cdcc_35 e :=
  met_iff check_7193f0a2cdcc_35 e
example : tests check_7193f0a2cdcc_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第五十条（节选）　公园内的游乐设施应当设置安全警示标识、标志，配备专业技术人员和操作人员，并定期检查保养，
并列时效核对
-/
def check_429505fb179b_50 : Rule := ⟨"公园内的游乐设施", "设置安全警示标识、标志，配备专业技术人员和操作人员", .timing "定期", "检查保养"⟩
theorem rule_429505fb179b_50 (e : Evidence) :
    review check_429505fb179b_50 e = .met ↔ fulfilled check_429505fb179b_50 e :=
  met_iff check_429505fb179b_50 e
example : tests check_429505fb179b_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十条（节选）　民政部门应当督促养老机构实施安置方案并提供帮助。
并列行为核对
-/
def check_9d9c457ca49c_40 : Rule := ⟨"民政部门", "督促养老机构实施安置方案", .none, "提供帮助"⟩
theorem rule_9d9c457ca49c_40 (e : Evidence) :
    review check_9d9c457ca49c_40 e = .met ↔ fulfilled check_9d9c457ca49c_40 e :=
  met_iff check_9d9c457ca49c_40 e
example : tests check_9d9c457ca49c_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十二条（节选）　捐赠临近保质期食品，应当显著标示并明确告知。
并列行为核对
-/
def check_c8d13dc5f9ba_22 : Rule := ⟨"捐赠临近保质期食品，", "显著标示", .none, "明确告知"⟩
theorem rule_c8d13dc5f9ba_22 (e : Evidence) :
    review check_c8d13dc5f9ba_22 e = .met ↔ fulfilled check_c8d13dc5f9ba_22 e :=
  met_iff check_c8d13dc5f9ba_22 e
example : tests check_c8d13dc5f9ba_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十一条（节选）　各级人民政府制定城乡建设规划，应当根据文物保护的需要，事先由资源规划主管部门会同文物行政部门商定对遗址的保护措施，并纳入规划。
并列行为核对
-/
def check_ae25c5f531da_11 : Rule := ⟨"各级人民政府制定城乡建设规划，", "根据文物保护的需要，事先由资源规划主管部门会同文物行政部门商定对遗址的保护措施", .none, "纳入规划"⟩
theorem rule_ae25c5f531da_11 (e : Evidence) :
    review check_ae25c5f531da_11 e = .met ↔ fulfilled check_ae25c5f531da_11 e :=
  met_iff check_ae25c5f531da_11 e
example : tests check_ae25c5f531da_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十条（节选）　无正当理由超过两个交费周期拒不交纳水费的，城市供水企业应当向欠费用户发出催缴通知并送达用户，
并列行为核对
-/
def check_ae05c865e4a8_40 : Rule := ⟨"无正当理由超过两个交费周期拒不交纳水费的，城市供水企业", "向欠费用户发出催缴通知", .none, "送达用户"⟩
theorem rule_ae05c865e4a8_40 (e : Evidence) :
    review check_ae05c865e4a8_40 e = .met ↔ fulfilled check_ae05c865e4a8_40 e :=
  met_iff check_ae05c865e4a8_40 e
example : tests check_ae05c865e4a8_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十六条（节选）　市容环境卫生、园林绿化等公共事业用水和景观用水，应当签定用水协议，优先使用再生水，并按规定缴纳水费。
并列行为核对
-/
def check_ae05c865e4a8_46 : Rule := ⟨"市容环境卫生、园林绿化等公共事业用水和景观用水，", "签定用水协议，优先使用再生水", .none, "按规定缴纳水费"⟩
theorem rule_ae05c865e4a8_46 (e : Evidence) :
    review check_ae05c865e4a8_46 e = .met ↔ fulfilled check_ae05c865e4a8_46 e :=
  met_iff check_ae05c865e4a8_46 e
example : tests check_ae05c865e4a8_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十条（节选）　城市绿化工程的设计、施工，应当执行城市绿化工程设计和施工规范，确保质量，并接受城市管理部门的监督、检查和指导。
并列行为核对
-/
def check_b6800c02fabb_20 : Rule := ⟨"城市绿化工程的设计、施工，", "执行城市绿化工程设计和施工规范，确保质量", .none, "接受城市管理部门的监督、检查和指导"⟩
theorem rule_b6800c02fabb_20 (e : Evidence) :
    review check_b6800c02fabb_20 e = .met ↔ fulfilled check_b6800c02fabb_20 e :=
  met_iff check_b6800c02fabb_20 e
example : tests check_b6800c02fabb_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十四条（节选）　市、区县人民政府应当根据上级人民政府下达的大气污染物排放总量控制指标，制定大气污染物排放总量控制计划，并组织实施。
并列行为核对
-/
def check_cb6296618fdc_14 : Rule := ⟨"市、区县人民政府", "根据上级人民政府下达的大气污染物排放总量控制指标，制定大气污染物排放总量控制计划", .none, "组织实施"⟩
theorem rule_cb6296618fdc_14 (e : Evidence) :
    review check_cb6296618fdc_14 e = .met ↔ fulfilled check_cb6296618fdc_14 e :=
  met_iff check_cb6296618fdc_14 e
example : tests check_cb6296618fdc_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十五条（节选）　新建、改建、扩建排放重点大气污染物的建设项目，建设单位应当在报请生态环境主管部门审批环境影响评价文件前，取得重点大气污染物排放总量控制指标，并明确指标来源。
并列行为核对
-/
def check_cb6296618fdc_15 : Rule := ⟨"新建、改建、扩建排放重点大气污染物的建设项目，建设单位", "在报请生态环境主管部门审批环境影响评价文件前，取得重点大气污染物排放总量控制指标", .none, "明确指标来源"⟩
theorem rule_cb6296618fdc_15 (e : Evidence) :
    review check_cb6296618fdc_15 e = .met ↔ fulfilled check_cb6296618fdc_15 e :=
  met_iff check_cb6296618fdc_15 e
example : tests check_cb6296618fdc_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十一条（节选）　市政工程设施的设计、施工、监理应当由具备相应资质的单位承担，并按照国家规定实行招投标。
并列行为核对
-/
def check_138cc67b1861_11 : Rule := ⟨"市政工程设施的设计、施工、监理", "由具备相应资质的单位承担", .none, "按照国家规定实行招投标"⟩
theorem rule_138cc67b1861_11 (e : Evidence) :
    review check_138cc67b1861_11 e = .met ↔ fulfilled check_138cc67b1861_11 e :=
  met_iff check_138cc67b1861_11 e
example : tests check_138cc67b1861_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十三条（节选）　市政工程设施及其附属设施养护、维修责任人应当按照有关市政工程设施养护、维修技术规范和标准，及时养护、维修市政工程设施，并接受市政工程设施管理部门的监督、检查。
并列行为核对
-/
def check_138cc67b1861_13 : Rule := ⟨"市政工程设施及其附属设施养护、维修责任人", "按照有关市政工程设施养护、维修技术规范和标准，及时养护、维修市政工程设施", .none, "接受市政工程设施管理部门的监督、检查"⟩
theorem rule_138cc67b1861_13 (e : Evidence) :
    review check_138cc67b1861_13 e = .met ↔ fulfilled check_138cc67b1861_13 e :=
  met_iff check_138cc67b1861_13 e
example : tests check_138cc67b1861_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十三条（节选）　经批准利用城市桥梁下空间设立停车场等设施的，应当预留桥梁检修通道、空间，并设置保护桥梁墩柱、排水管道等的设施，
并列行为核对
-/
def check_138cc67b1861_33 : Rule := ⟨"经批准利用城市桥梁下空间设立停车场等设施的，", "预留桥梁检修通道、空间", .none, "设置保护桥梁墩柱、排水管道等的设施"⟩
theorem rule_138cc67b1861_33 (e : Evidence) :
    review check_138cc67b1861_33 e = .met ↔ fulfilled check_138cc67b1861_33 e :=
  met_iff check_138cc67b1861_33 e
example : tests check_138cc67b1861_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十三条（节选）　施工期间应当采取安全保障措施，并在现场明显位置设置警示标志。
并列行为核对
-/
def check_99a294d7202d_33 : Rule := ⟨"施工期间", "采取安全保障措施", .none, "在现场明显位置设置警示标志"⟩
theorem rule_99a294d7202d_33 (e : Evidence) :
    review check_99a294d7202d_33 e = .met ↔ fulfilled check_99a294d7202d_33 e :=
  met_iff check_99a294d7202d_33 e
example : tests check_99a294d7202d_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十四条（节选）　户外广告设施竣工后，设置权人应当组织设计、施工、监理等单位，依据有关国家标准、设施技术规范对工程质量进行验收，出具竣工验收报告，并将竣工验收报告向户外广告设置行政主管部门备案。
并列行为核对
-/
def check_99a294d7202d_34 : Rule := ⟨"户外广告设施竣工后，设置权人", "组织设计、施工、监理等单位，依据有关国家标准、设施技术规范对工程质量进行验收，出具竣工验收报告", .none, "将竣工验收报告向户外广告设置行政主管部门备案"⟩
theorem rule_99a294d7202d_34 (e : Evidence) :
    review check_99a294d7202d_34 e = .met ↔ fulfilled check_99a294d7202d_34 e :=
  met_iff check_99a294d7202d_34 e
example : tests check_99a294d7202d_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十三条（节选）　制定涉及公众利益的重大改革创新工作计划及方案，应当进行调查研究，并组织专家论证、技术咨询和预期效果评估。
并列行为核对
-/
def check_9d14d03d1de7_13 : Rule := ⟨"制定涉及公众利益的重大改革创新工作计划及方案，", "进行调查研究", .none, "组织专家论证、技术咨询和预期效果评估"⟩
theorem rule_9d14d03d1de7_13 (e : Evidence) :
    review check_9d14d03d1de7_13 e = .met ↔ fulfilled check_9d14d03d1de7_13 e :=
  met_iff check_9d14d03d1de7_13 e
example : tests check_9d14d03d1de7_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第八条（节选）　机场、火车站、长途汽车站和地铁站等交通场所应当为老年人提供便利服务，设置老年人购票专用窗口和等待专区，并在醒目位置设置标志、标识，
并列行为核对
-/
def check_6506d34250ff_8 : Rule := ⟨"机场、火车站、长途汽车站和地铁站等交通场所", "为老年人提供便利服务，设置老年人购票专用窗口和等待专区", .none, "在醒目位置设置标志、标识"⟩
theorem rule_6506d34250ff_8 (e : Evidence) :
    review check_6506d34250ff_8 e = .met ↔ fulfilled check_6506d34250ff_8 e :=
  met_iff check_6506d34250ff_8 e
example : tests check_6506d34250ff_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十六条（节选）　景区应当设置区域界限标识、服务设施标识和游览导向标识，并在醒目位置公示旅游咨询、投诉和救助电话。
并列行为核对
-/
def check_14146639e4df_46 : Rule := ⟨"景区", "设置区域界限标识、服务设施标识和游览导向标识", .none, "在醒目位置公示旅游咨询、投诉和救助电话"⟩
theorem rule_14146639e4df_46 (e : Evidence) :
    review check_14146639e4df_46 e = .met ↔ fulfilled check_14146639e4df_46 e :=
  met_iff check_14146639e4df_46 e
example : tests check_14146639e4df_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十一条（节选）　旅游客运车辆应当配备符合规定的驾驶人员，配置安全防护、消防、救生、定位装置和内部监控等设施设备，并保证安全设施设备正常使用。
并列行为核对
-/
def check_14146639e4df_61 : Rule := ⟨"旅游客运车辆", "配备符合规定的驾驶人员，配置安全防护、消防、救生、定位装置和内部监控等设施设备", .none, "保证安全设施设备正常使用"⟩
theorem rule_14146639e4df_61 (e : Evidence) :
    review check_14146639e4df_61 e = .met ↔ fulfilled check_14146639e4df_61 e :=
  met_iff check_14146639e4df_61 e
example : tests check_14146639e4df_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十七条（节选）　公共停车场、向社会提供经营服务的专用停车场和道路路内停车泊位的管理员应当经过岗前培训，统一着装、佩戴工作牌、仪容整洁、文明服务，按照规定收费，并出具合法的票据。
并列行为核对
-/
def check_e298ba20766e_47 : Rule := ⟨"公共停车场、向社会提供经营服务的专用停车场和道路路内停车泊位的管理员", "经过岗前培训，统一着装、佩戴工作牌、仪容整洁、文明服务，按照规定收费", .none, "出具合法的票据"⟩
theorem rule_e298ba20766e_47 (e : Evidence) :
    review check_e298ba20766e_47 e = .met ↔ fulfilled check_e298ba20766e_47 e :=
  met_iff check_e298ba20766e_47 e
example : tests check_e298ba20766e_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十二条（节选）　本市生产企业生产的机动车和非道路移动机械应当达到国家规定的污染物排放标准，并按照规定公开环保信息。
并列行为核对
-/
def check_ae33cec9d551_12 : Rule := ⟨"本市生产企业生产的机动车和非道路移动机械", "达到国家规定的污染物排放标准", .none, "按照规定公开环保信息"⟩
theorem rule_ae33cec9d551_12 (e : Evidence) :
    review check_ae33cec9d551_12 e = .met ↔ fulfilled check_ae33cec9d551_12 e :=
  met_iff check_ae33cec9d551_12 e
example : tests check_ae33cec9d551_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十一条（节选）　从事非道路移动机械排放检验的机构应当按照规定的检验方法和技术规范开展排放检验，出具真实、准确的排放检验报告，并向市生态环境主管部门传输检验数据。
并列行为核对
-/
def check_ae33cec9d551_41 : Rule := ⟨"从事非道路移动机械排放检验的机构", "按照规定的检验方法和技术规范开展排放检验，出具真实、准确的排放检验报告", .none, "向市生态环境主管部门传输检验数据"⟩
theorem rule_ae33cec9d551_41 (e : Evidence) :
    review check_ae33cec9d551_41 e = .met ↔ fulfilled check_ae33cec9d551_41 e :=
  met_iff check_ae33cec9d551_41 e
example : tests check_ae33cec9d551_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十三条（节选）　从事非道路移动机械治理的维修企业应当提供安全可靠、质量合格、符合要求的维修治理产品和设备，配备专业维修技术人员和必要的排放检测及诊断维修设备，确保维修后的非道路移动机械稳定达标排放，并妥善保存维修记录。
并列行为核对
-/
def check_ae33cec9d551_43 : Rule := ⟨"从事非道路移动机械治理的维修企业", "提供安全可靠、质量合格、符合要求的维修治理产品和设备，配备专业维修技术人员和必要的排放检测及诊断维修设备，确保维修后的非道路移动机械稳定达标排放", .none, "妥善保存维修记录"⟩
theorem rule_ae33cec9d551_43 (e : Evidence) :
    review check_ae33cec9d551_43 e = .met ↔ fulfilled check_ae33cec9d551_43 e :=
  met_iff check_ae33cec9d551_43 e
example : tests check_ae33cec9d551_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十二条（节选）　既有国家机关办公建筑节能改造费用应当列入本级人民政府的财政预算，并按照财政预算严格执行。
并列行为核对
-/
def check_954c46650cc6_32 : Rule := ⟨"既有国家机关办公建筑节能改造费用", "列入本级人民政府的财政预算", .none, "按照财政预算严格执行"⟩
theorem rule_954c46650cc6_32 (e : Evidence) :
    review check_954c46650cc6_32 e = .met ↔ fulfilled check_954c46650cc6_32 e :=
  met_iff check_954c46650cc6_32 e
example : tests check_954c46650cc6_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十二条（节选）　工业集聚区应当配套建设具备相应处理能力的污水集中处理设施，安装自动监测设备，与生态环境主管部门的监控设备联网，并保证监测设备正常运行。
并列行为核对
-/
def check_13c7196527c7_32 : Rule := ⟨"工业集聚区", "配套建设具备相应处理能力的污水集中处理设施，安装自动监测设备，与生态环境主管部门的监控设备联网", .none, "保证监测设备正常运行"⟩
theorem rule_13c7196527c7_32 (e : Evidence) :
    review check_13c7196527c7_32 e = .met ↔ fulfilled check_13c7196527c7_32 e :=
  met_iff check_13c7196527c7_32 e
example : tests check_13c7196527c7_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十五条（节选）　城镇污水集中处理设施的运营单位应当按照国家有关规定检测进出水水质，向城市污水处理管理部门和生态环境主管部门报送污水处理水质和水量、主要污染物削减量等信息，并按照有关规定和维护运营合同，
并列行为核对
-/
def check_13c7196527c7_35 : Rule := ⟨"城镇污水集中处理设施的运营单位", "按照国家有关规定检测进出水水质，向城市污水处理管理部门和生态环境主管部门报送污水处理水质和水量、主要污染物削减量等信息", .none, "按照有关规定和维护运营合同"⟩
theorem rule_13c7196527c7_35 (e : Evidence) :
    review check_13c7196527c7_35 e = .met ↔ fulfilled check_13c7196527c7_35 e :=
  met_iff check_13c7196527c7_35 e
example : tests check_13c7196527c7_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十条（节选）　市、区县人民政府应当按照湿地保护规划，对自然退化和遭到破坏的湿地进行科学评估，制定恢复补救方案并组织实施。
并列行为核对
-/
def check_216763adea20_30 : Rule := ⟨"市、区县人民政府", "按照湿地保护规划，对自然退化和遭到破坏的湿地进行科学评估，制定恢复补救方案", .none, "组织实施"⟩
theorem rule_216763adea20_30 (e : Evidence) :
    review check_216763adea20_30 e = .met ↔ fulfilled check_216763adea20_30 e :=
  met_iff check_216763adea20_30 e
example : tests check_216763adea20_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第九条（节选）　灞河重点区域内的绿地符合永久性绿地条件的，市人民政府应当予以确认，向社会公布，并报市人民代表大会常务委员会备案。
并列行为核对
-/
def check_fb8aa0af7602_9 : Rule := ⟨"灞河重点区域内的绿地符合永久性绿地条件的，市人民政府", "予以确认，向社会公布", .none, "报市人民代表大会常务委员会备案"⟩
theorem rule_fb8aa0af7602_9 (e : Evidence) :
    review check_fb8aa0af7602_9 e = .met ↔ fulfilled check_fb8aa0af7602_9 e :=
  met_iff check_fb8aa0af7602_9 e
example : tests check_fb8aa0af7602_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十一条（节选）　从事燃气设施工程勘察、设计、施工、监理活动的单位，应当具有相应的资质，并在其资质等级许可范围内依法承揽相关业务。
并列行为核对
-/
def check_4e370f67cd8c_11 : Rule := ⟨"从事燃气设施工程勘察、设计、施工、监理活动的单位，", "具有相应的资质", .none, "在其资质等级许可范围内依法承揽相关业务"⟩
theorem rule_4e370f67cd8c_11 (e : Evidence) :
    review check_4e370f67cd8c_11 e = .met ↔ fulfilled check_4e370f67cd8c_11 e :=
  met_iff check_4e370f67cd8c_11 e
example : tests check_4e370f67cd8c_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十八条（节选）　幼儿园、学校及其他单位使用广播、音响器材的，应当合理安排时间，并采取降低音量等措施，
并列行为核对
-/
def check_0ca721803c3d_18 : Rule := ⟨"幼儿园、学校及其他单位使用广播、音响器材的，", "合理安排时间", .none, "采取降低音量等措施"⟩
theorem rule_0ca721803c3d_18 (e : Evidence) :
    review check_0ca721803c3d_18 e = .met ↔ fulfilled check_0ca721803c3d_18 e :=
  met_iff check_0ca721803c3d_18 e
example : tests check_0ca721803c3d_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十二条（节选）　市水行政主管部门应当会同有关部门，制定各区县用水总量和用水强度控制指标，并按照规定报送省水行政主管部门。
并列行为核对
-/
def check_4cd559c5f47e_12 : Rule := ⟨"市水行政主管部门", "会同有关部门，制定各区县用水总量和用水强度控制指标", .none, "按照规定报送省水行政主管部门"⟩
theorem rule_4cd559c5f47e_12 (e : Evidence) :
    review check_4cd559c5f47e_12 e = .met ↔ fulfilled check_4cd559c5f47e_12 e :=
  met_iff check_4cd559c5f47e_12 e
example : tests check_4cd559c5f47e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十条（节选）　市、区县蔬菜行政管理部门应当对划定的蔬菜基地设立标志，逐级建立档案，并负责监督管理。
并列行为核对
-/
def check_3b62a3db8c7f_10 : Rule := ⟨"市、区县蔬菜行政管理部门", "对划定的蔬菜基地设立标志，逐级建立档案", .none, "负责监督管理"⟩
theorem rule_3b62a3db8c7f_10 (e : Evidence) :
    review check_3b62a3db8c7f_10 e = .met ↔ fulfilled check_3b62a3db8c7f_10 e :=
  met_iff check_3b62a3db8c7f_10 e
example : tests check_3b62a3db8c7f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十五条（节选）　供热企业应当于每年集中供热期结束后至六月三十日前通知用户并办理退费。
并列行为核对
-/
def check_e4c0864c3966_35 : Rule := ⟨"供热企业", "于每年集中供热期结束后至六月三十日前通知用户", .none, "办理退费"⟩
theorem rule_e4c0864c3966_35 (e : Evidence) :
    review check_e4c0864c3966_35 e = .met ↔ fulfilled check_e4c0864c3966_35 e :=
  met_iff check_e4c0864c3966_35 e
example : tests check_e4c0864c3966_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
