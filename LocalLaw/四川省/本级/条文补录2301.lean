import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十七条（节选）　农民专业合作社应当实行社务公开，每年定期向本社成员公布经营状况、财务状况、成员权益，及时公布申报及实施项目、接受财政补助、接受他人捐赠等重大事项，并接受本社成员监督。
并列行为核对
-/
def check_9c84d3cee64d_17 : Rule := ⟨"农民专业合作社", "实行社务公开，每年定期向本社成员公布经营状况、财务状况、成员权益，及时公布申报及实施项目、接受财政补助、接受他人捐赠等重大事项", .none, "接受本社成员监督"⟩
theorem rule_9c84d3cee64d_17 (e : Evidence) :
    review check_9c84d3cee64d_17 e = .met ↔ fulfilled check_9c84d3cee64d_17 e :=
  met_iff check_9c84d3cee64d_17 e
example : tests check_9c84d3cee64d_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三十一条（节选）　在乡村从事动物诊疗服务活动的人员,应当向当地县级兽医主管部门申请登记,取得乡村兽医登记证,并在规定的乡（镇）从事动物诊疗服务活动。
并列行为核对
-/
def check_971ca9ff90e5_31 : Rule := ⟨"在乡村从事动物诊疗服务活动的人员,", "向当地县级兽医主管部门申请登记,取得乡村兽医登记证,", .none, "在规定的乡（镇）从事动物诊疗服务活动"⟩
theorem rule_971ca9ff90e5_31 (e : Evidence) :
    review check_971ca9ff90e5_31 e = .met ↔ fulfilled check_971ca9ff90e5_31 e :=
  met_iff check_971ca9ff90e5_31 e
example : tests check_971ca9ff90e5_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十二条（节选）　居民委员会组织和兴办的经济实体、便民利民社区服务业，各级市场监管、税务、卫生健康等部门应当积极支持，并依法进行管理。
并列依据核对
-/
def check_28a1b24ab163_12 : Rule := ⟨"居民委员会组织和兴办的经济实体、便民利民社区服务业，各级市场监管、税务、卫生健康等部门", "积极支持", .legalBasis "依法", "进行管理"⟩
theorem rule_28a1b24ab163_12 (e : Evidence) :
    review check_28a1b24ab163_12 e = .met ↔ fulfilled check_28a1b24ab163_12 e :=
  met_iff check_28a1b24ab163_12 e
example : tests check_28a1b24ab163_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十三条（节选）　地方各级人民政府开发的适合残疾人就业的公益性岗位，应当按不低于10%的比例优先安排残疾人就业，并按照国家和地方性规定给予公益性岗位补贴和社会保险补贴。
并列行为核对
-/
def check_37f5db8a9828_23 : Rule := ⟨"地方各级人民政府开发的适合残疾人就业的公益性岗位，", "按不低于10%的比例优先安排残疾人就业", .none, "按照国家和地方性规定给予公益性岗位补贴和社会保险补贴"⟩
theorem rule_37f5db8a9828_23 (e : Evidence) :
    review check_37f5db8a9828_23 e = .met ↔ fulfilled check_37f5db8a9828_23 e :=
  met_iff check_37f5db8a9828_23 e
example : tests check_37f5db8a9828_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第十八条（节选）　举办者对民办学校的投入应当委托具有资质的验资机构进行验资并出具验资报告。
并列行为核对
-/
def check_2d6dc5288e99_18 : Rule := ⟨"举办者对民办学校的投入", "委托具有资质的验资机构进行验资", .none, "出具验资报告"⟩
theorem rule_2d6dc5288e99_18 (e : Evidence) :
    review check_2d6dc5288e99_18 e = .met ↔ fulfilled check_2d6dc5288e99_18 e :=
  met_iff check_2d6dc5288e99_18 e
example : tests check_2d6dc5288e99_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十七条（节选）　在地下水超采地区，县级以上地方人民政府应当采取措施，严格控制地下水开采并逐步削减地下水开采量达到采补平衡。
并列行为核对
-/
def check_86573cdf3649_17 : Rule := ⟨"在地下水超采地区，县级以上地方人民政府", "采取措施，严格控制地下水开采", .none, "逐步削减地下水开采量达到采补平衡"⟩
theorem rule_86573cdf3649_17 (e : Evidence) :
    review check_86573cdf3649_17 e = .met ↔ fulfilled check_86573cdf3649_17 e :=
  met_iff check_86573cdf3649_17 e
example : tests check_86573cdf3649_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十一条（节选）　因建设确需占用的，应当征求水工程管理单位的意见，经有管辖权的水行政主管部门同意，并依法给予补偿，
并列依据核对
-/
def check_86573cdf3649_21 : Rule := ⟨"因建设确需占用的，", "征求水工程管理单位的意见，经有管辖权的水行政主管部门同意", .legalBasis "依法", "给予补偿"⟩
theorem rule_86573cdf3649_21 (e : Evidence) :
    review check_86573cdf3649_21 e = .met ↔ fulfilled check_86573cdf3649_21 e :=
  met_iff check_86573cdf3649_21 e
example : tests check_86573cdf3649_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十条（节选）　县级以上地方人民政府林业草原主管部门，应当按照土地沙化监测技术规程，对沙化土地进行监测，并将监测结果向本级人民政府及上一级林业草原主管部门报告。
并列行为核对
-/
def check_5b0557a60770_10 : Rule := ⟨"县级以上地方人民政府林业草原主管部门，", "按照土地沙化监测技术规程，对沙化土地进行监测", .none, "将监测结果向本级人民政府及上一级林业草原主管部门报告"⟩
theorem rule_5b0557a60770_10 (e : Evidence) :
    review check_5b0557a60770_10 e = .met ↔ fulfilled check_5b0557a60770_10 e :=
  met_iff check_5b0557a60770_10 e
example : tests check_5b0557a60770_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十二条（节选）　列入《世界遗产名录》之日起一年内，世界遗产所在地县（市、区）人民政府应当按照批准的世界遗产保护范围和管控分区，设立界碑、界桩、界牌等界线标识，并在醒目位置设置世界遗产徽志。
并列行为核对
-/
def check_bd567fc22f64_22 : Rule := ⟨"列入《世界遗产名录》之日起一年内，世界遗产所在地县（市、区）人民政府", "按照批准的世界遗产保护范围和管控分区，设立界碑、界桩、界牌等界线标识", .none, "在醒目位置设置世界遗产徽志"⟩
theorem rule_bd567fc22f64_22 (e : Evidence) :
    review check_bd567fc22f64_22 e = .met ↔ fulfilled check_bd567fc22f64_22 e :=
  met_iff check_bd567fc22f64_22 e
example : tests check_bd567fc22f64_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十九条（节选）　对世界遗产地的文物古迹进行修缮、修复、保养时，应当遵守不改变文物原状及其风貌的原则，并按照有关法律法规的规定履行报批程序。
并列行为核对
-/
def check_bd567fc22f64_39 : Rule := ⟨"对世界遗产地的文物古迹进行修缮、修复、保养时，", "遵守不改变文物原状及其风貌的原则", .none, "按照有关法律法规的规定履行报批程序"⟩
theorem rule_bd567fc22f64_39 (e : Evidence) :
    review check_bd567fc22f64_39 e = .met ↔ fulfilled check_bd567fc22f64_39 e :=
  met_iff check_bd567fc22f64_39 e
example : tests check_bd567fc22f64_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十条（节选）　交通运输主管部门应当建立违法行为投诉举报受理制度，向社会公布统一的受理渠道，并按照规定核查处理。
并列行为核对
-/
def check_97e1d47f77c0_10 : Rule := ⟨"交通运输主管部门", "建立违法行为投诉举报受理制度，向社会公布统一的受理渠道", .none, "按照规定核查处理"⟩
theorem rule_97e1d47f77c0_10 (e : Evidence) :
    review check_97e1d47f77c0_10 e = .met ↔ fulfilled check_97e1d47f77c0_10 e :=
  met_iff check_97e1d47f77c0_10 e
example : tests check_97e1d47f77c0_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十六条（节选）　交通运输综合行政执法人员在执法过程中应当做到语言文明、行为规范，并按照规定统一着装、佩戴标志标识。
并列行为核对
-/
def check_97e1d47f77c0_16 : Rule := ⟨"交通运输综合行政执法人员在执法过程中", "做到语言文明、行为规范", .none, "按照规定统一着装、佩戴标志标识"⟩
theorem rule_97e1d47f77c0_16 (e : Evidence) :
    review check_97e1d47f77c0_16 e = .met ↔ fulfilled check_97e1d47f77c0_16 e :=
  met_iff check_97e1d47f77c0_16 e
example : tests check_97e1d47f77c0_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十六条（节选）　代表建议、批评和意见，应当根据有关法律法规的规定和有关机关、组织的职责分工，按照分级负责、归口办理的原则，交由有关机关、组织研究办理并负责答复。
并列行为核对
-/
def check_fd90b509d8b8_16 : Rule := ⟨"代表建议、批评和意见，", "根据有关法律法规的规定和有关机关、组织的职责分工，按照分级负责、归口办理的原则，交由有关机关、组织研究办理", .none, "负责答复"⟩
theorem rule_fd90b509d8b8_16 (e : Evidence) :
    review check_fd90b509d8b8_16 e = .met ↔ fulfilled check_fd90b509d8b8_16 e :=
  met_iff check_fd90b509d8b8_16 e
example : tests check_fd90b509d8b8_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十三条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请省人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_1760ab9b4aa8_13 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请省人民代表大会常务委员会审议的时间"⟩
theorem rule_1760ab9b4aa8_13 (e : Evidence) :
    review check_1760ab9b4aa8_13 e = .met ↔ fulfilled check_1760ab9b4aa8_13 e :=
  met_iff check_1760ab9b4aa8_13 e
example : tests check_1760ab9b4aa8_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十八条（节选）　设区的市和自治州人民代表大会常务委员会制定年度立法计划应当加强与省人民代表大会常务委员会法制工作机构的沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_1760ab9b4aa8_18 : Rule := ⟨"设区的市和自治州人民代表大会常务委员会制定年度立法计划", "加强与省人民代表大会常务委员会法制工作机构的沟通", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_1760ab9b4aa8_18 (e : Evidence) :
    review check_1760ab9b4aa8_18 e = .met ↔ fulfilled check_1760ab9b4aa8_18 e :=
  met_iff check_1760ab9b4aa8_18 e
example : tests check_1760ab9b4aa8_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十一条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、省人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_1760ab9b4aa8_21 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、省人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_1760ab9b4aa8_21 (e : Evidence) :
    review check_1760ab9b4aa8_21 e = .met ↔ fulfilled check_1760ab9b4aa8_21 e :=
  met_iff check_1760ab9b4aa8_21 e
example : tests check_1760ab9b4aa8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证情况、听证情况等必要的参阅材料。
并列行为核对
-/
def check_1760ab9b4aa8_22 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证情况、听证情况等必要的参阅材料"⟩
theorem rule_1760ab9b4aa8_22 (e : Evidence) :
    review check_1760ab9b4aa8_22 e = .met ↔ fulfilled check_1760ab9b4aa8_22 e :=
  met_iff check_1760ab9b4aa8_22 e
example : tests check_1760ab9b4aa8_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_1760ab9b4aa8_30 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_1760ab9b4aa8_30 (e : Evidence) :
    review check_1760ab9b4aa8_30 e = .met ↔ fulfilled check_1760ab9b4aa8_30 e :=
  met_iff check_1760ab9b4aa8_30 e
example : tests check_1760ab9b4aa8_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十八条（节选）　有关国家机关对省人民代表大会常务委员会讨论、决定重大事项作出的决议、决定，应当认真组织实施并在要求时限内报告实施结果。
并列行为核对
-/
def check_efa39aeb7dc5_18 : Rule := ⟨"有关国家机关对省人民代表大会常务委员会讨论、决定重大事项作出的决议、决定，", "认真组织实施", .none, "在要求时限内报告实施结果"⟩
theorem rule_efa39aeb7dc5_18 (e : Evidence) :
    review check_efa39aeb7dc5_18 e = .met ↔ fulfilled check_efa39aeb7dc5_18 e :=
  met_iff check_efa39aeb7dc5_18 e
example : tests check_efa39aeb7dc5_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十九条（节选）　省、市（州）人民政府住房城乡建设主管部门应当会同相关部门，组织和指导本行政区内传统村落保护发展规划的制定，监督规划的实施和保护措施的落实，并对传统村落保护发展规划实施情况进行动态管理。
并列行为核对
-/
def check_2faf9ab3acd2_19 : Rule := ⟨"省、市（州）人民政府住房城乡建设主管部门", "会同相关部门，组织和指导本行政区内传统村落保护发展规划的制定，监督规划的实施和保护措施的落实", .none, "对传统村落保护发展规划实施情况进行动态管理"⟩
theorem rule_2faf9ab3acd2_19 (e : Evidence) :
    review check_2faf9ab3acd2_19 e = .met ↔ fulfilled check_2faf9ab3acd2_19 e :=
  met_iff check_2faf9ab3acd2_19 e
example : tests check_2faf9ab3acd2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十八条（节选）　体育健身设施应当按照国家有关标准进行设计和建设，符合实用、安全、科学、美观的要求，并采取无障碍措施，
并列行为核对
-/
def check_b9927828a38e_18 : Rule := ⟨"体育健身设施", "按照国家有关标准进行设计和建设，符合实用、安全、科学、美观的要求", .none, "采取无障碍措施"⟩
theorem rule_b9927828a38e_18 (e : Evidence) :
    review check_b9927828a38e_18 e = .met ↔ fulfilled check_b9927828a38e_18 e :=
  met_iff check_b9927828a38e_18 e
example : tests check_b9927828a38e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四十五条（节选）　省人民政府文化及其他有关部门在国家规定范围内编制省级政府购买公共文化服务指导性目录，市（州）、县（市、区）人民政府文化及其他有关部门应当根据省级目录，结合实际情况，确定购买的具体项目和内容，并按规定及时向社会公布。
并列行为核对
-/
def check_82476df2b9e5_45 : Rule := ⟨"省人民政府文化及其他有关部门在国家规定范围内编制省级政府购买公共文化服务指导性目录，市（州）、县（市、区）人民政府文化及其他有关部门", "根据省级目录，结合实际情况，确定购买的具体项目和内容", .none, "按规定及时向社会公布"⟩
theorem rule_82476df2b9e5_45 (e : Evidence) :
    review check_82476df2b9e5_45 e = .met ↔ fulfilled check_82476df2b9e5_45 e :=
  met_iff check_82476df2b9e5_45 e
example : tests check_82476df2b9e5_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第六十五条（节选）　养老机构应当合理确定并公示养老服务费收取标准。
并列行为核对
-/
def check_45cf83735c66_65 : Rule := ⟨"养老机构", "合理确定", .none, "公示养老服务费收取标准"⟩
theorem rule_45cf83735c66_65 (e : Evidence) :
    review check_45cf83735c66_65 e = .met ↔ fulfilled check_45cf83735c66_65 e :=
  met_iff check_45cf83735c66_65 e
example : tests check_45cf83735c66_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十九条（节选）　内部审计机构依法进行内部审计时，被审计对象应当予以配合，按照要求提供相关资料，并对所提供资料的及时性、真实性、完整性负责。
并列行为核对
-/
def check_d6cd9254226c_19 : Rule := ⟨"内部审计机构依法进行内部审计时，被审计对象", "予以配合，按照要求提供相关资料", .none, "对所提供资料的及时性、真实性、完整性负责"⟩
theorem rule_d6cd9254226c_19 (e : Evidence) :
    review check_d6cd9254226c_19 e = .met ↔ fulfilled check_d6cd9254226c_19 e :=
  met_iff check_d6cd9254226c_19 e
example : tests check_d6cd9254226c_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二十条（节选）　农业机械试验鉴定机构应当按照规定对农业机械产品进行适用性、安全性和可靠性检测，作出技术评价，并公布检测结果，
并列行为核对
-/
def check_bd4995be051a_20 : Rule := ⟨"农业机械试验鉴定机构", "按照规定对农业机械产品进行适用性、安全性和可靠性检测，作出技术评价", .none, "公布检测结果"⟩
theorem rule_bd4995be051a_20 (e : Evidence) :
    review check_bd4995be051a_20 e = .met ↔ fulfilled check_bd4995be051a_20 e :=
  met_iff check_bd4995be051a_20 e
example : tests check_bd4995be051a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十二条（节选）　受赠人接受捐赠后，应当向捐赠人出具合法、有效的凭证，并登记造册，
并列行为核对
-/
def check_98f9dab39c31_12 : Rule := ⟨"受赠人接受捐赠后，", "向捐赠人出具合法、有效的凭证", .none, "登记造册"⟩
theorem rule_98f9dab39c31_12 (e : Evidence) :
    review check_98f9dab39c31_12 e = .met ↔ fulfilled check_98f9dab39c31_12 e :=
  met_iff check_98f9dab39c31_12 e
example : tests check_98f9dab39c31_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十七条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_7247cfc6f78e_47 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_7247cfc6f78e_47 (e : Evidence) :
    review check_7247cfc6f78e_47 e = .met ↔ fulfilled check_7247cfc6f78e_47 e :=
  met_iff check_7247cfc6f78e_47 e
example : tests check_7247cfc6f78e_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十八条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档。
并列行为核对
-/
def check_7247cfc6f78e_48 : Rule := ⟨"规范性文件备案审查工作结束后，备案审查工作机构、相关专工委", "做好相关资料的整理工作", .none, "移交人民代表大会常务委员会办公厅（室）存档"⟩
theorem rule_7247cfc6f78e_48 (e : Evidence) :
    review check_7247cfc6f78e_48 e = .met ↔ fulfilled check_7247cfc6f78e_48 e :=
  met_iff check_7247cfc6f78e_48 e
example : tests check_7247cfc6f78e_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十三条（节选）　制定土壤污染风险管控地方标准，应当组织专家进行审查和论证，并征求有关部门、行业协会、企业事业单位和公众等方面的意见。
并列行为核对
-/
def check_bc2c28dcaf05_13 : Rule := ⟨"制定土壤污染风险管控地方标准，", "组织专家进行审查和论证", .none, "征求有关部门、行业协会、企业事业单位和公众等方面的意见"⟩
theorem rule_bc2c28dcaf05_13 (e : Evidence) :
    review check_bc2c28dcaf05_13 e = .met ↔ fulfilled check_bc2c28dcaf05_13 e :=
  met_iff check_bc2c28dcaf05_13 e
example : tests check_bc2c28dcaf05_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十一条（节选）　对安全利用类农用地地块，县级以上地方人民政府农业农村、林业草原主管部门应当结合主要作物品种和种植习惯等情况，按照国家规定制定并实施安全利用方案。
并列行为核对
-/
def check_bc2c28dcaf05_41 : Rule := ⟨"对安全利用类农用地地块，县级以上地方人民政府农业农村、林业草原主管部门", "结合主要作物品种和种植习惯等情况，按照国家规定制定", .none, "实施安全利用方案"⟩
theorem rule_bc2c28dcaf05_41 (e : Evidence) :
    review check_bc2c28dcaf05_41 e = .met ↔ fulfilled check_bc2c28dcaf05_41 e :=
  met_iff check_bc2c28dcaf05_41 e
example : tests check_bc2c28dcaf05_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十八条（节选）　对土壤污染责任人和土地使用权人暂时无法认定的土壤污染实施污染风险管控和修复后，后期能够认定土壤污染责任人的，县级以上地方人民政府应当向其追偿，并将追偿所得纳入土壤污染防治基金。
并列行为核对
-/
def check_bc2c28dcaf05_58 : Rule := ⟨"对土壤污染责任人和土地使用权人暂时无法认定的土壤污染实施污染风险管控和修复后，后期能够认定土壤污染责任人的，县级以上地方人民政府", "向其追偿", .none, "将追偿所得纳入土壤污染防治基金"⟩
theorem rule_bc2c28dcaf05_58 (e : Evidence) :
    review check_bc2c28dcaf05_58 e = .met ↔ fulfilled check_bc2c28dcaf05_58 e :=
  met_iff check_bc2c28dcaf05_58 e
example : tests check_bc2c28dcaf05_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十条（节选）　在破坏性地震、森林火灾发生后和强降雨（雪）、冰冻天气等地质灾害重点防范期内，应当加强巡回检查并做好安全防护。
并列行为核对
-/
def check_8e7ec063d542_20 : Rule := ⟨"在破坏性地震、森林火灾发生后和强降雨（雪）、冰冻天气等地质灾害重点防范期内，", "加强巡回检查", .none, "做好安全防护"⟩
theorem rule_8e7ec063d542_20 (e : Evidence) :
    review check_8e7ec063d542_20 e = .met ↔ fulfilled check_8e7ec063d542_20 e :=
  met_iff check_8e7ec063d542_20 e
example : tests check_8e7ec063d542_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十二条（节选）　城市供水设施建设，应当由具备相应资质的勘察、设计、施工、监理单位承担，并符合国家和省的相关技术标准和规范。
并列行为核对
-/
def check_c9d1e62c7bd2_22 : Rule := ⟨"城市供水设施建设，", "由具备相应资质的勘察、设计、施工、监理单位承担", .none, "符合国家和省的相关技术标准和规范"⟩
theorem rule_c9d1e62c7bd2_22 (e : Evidence) :
    review check_c9d1e62c7bd2_22 e = .met ↔ fulfilled check_c9d1e62c7bd2_22 e :=
  met_iff check_c9d1e62c7bd2_22 e
example : tests check_c9d1e62c7bd2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十六条（节选）　工程建设等需要临时使用城市供水的，建设单位应当在城市供水行政主管部门办理用水计划后，与供水企业签订临时用水协议，并按照约定使用。
并列行为核对
-/
def check_c9d1e62c7bd2_46 : Rule := ⟨"工程建设等需要临时使用城市供水的，建设单位", "在城市供水行政主管部门办理用水计划后，与供水企业签订临时用水协议", .none, "按照约定使用"⟩
theorem rule_c9d1e62c7bd2_46 (e : Evidence) :
    review check_c9d1e62c7bd2_46 e = .met ↔ fulfilled check_c9d1e62c7bd2_46 e :=
  met_iff check_c9d1e62c7bd2_46 e
example : tests check_c9d1e62c7bd2_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十二条（节选）　城市人民政府园林绿化行政主管部门对各单位的园林绿地建设应当监督检查，并给予技术指导。
并列行为核对
-/
def check_69c6da57150c_22 : Rule := ⟨"城市人民政府园林绿化行政主管部门对各单位的园林绿地建设", "监督检查", .none, "给予技术指导"⟩
theorem rule_69c6da57150c_22 (e : Evidence) :
    review check_69c6da57150c_22 e = .met ↔ fulfilled check_69c6da57150c_22 e :=
  met_iff check_69c6da57150c_22 e
example : tests check_69c6da57150c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十七条（节选）　城镇排水主管部门委托的排水监测机构，应当对排水户排放污水的水质和水量进行监测，并建立排水监测档案。
并列行为核对
-/
def check_54a1352e089c_17 : Rule := ⟨"城镇排水主管部门委托的排水监测机构，", "对排水户排放污水的水质和水量进行监测", .none, "建立排水监测档案"⟩
theorem rule_54a1352e089c_17 (e : Evidence) :
    review check_54a1352e089c_17 e = .met ↔ fulfilled check_54a1352e089c_17 e :=
  met_iff check_54a1352e089c_17 e
example : tests check_54a1352e089c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十七条（节选）　省内宗教教职人员跨县（市、区）主持宗教活动，应当经活动举办地宗教团体同意，并报县级人民政府宗教事务部门备案。
并列行为核对
-/
def check_41b71eea06fb_47 : Rule := ⟨"省内宗教教职人员跨县（市、区）主持宗教活动，", "经活动举办地宗教团体同意", .none, "报县级人民政府宗教事务部门备案"⟩
theorem rule_41b71eea06fb_47 (e : Evidence) :
    review check_41b71eea06fb_47 e = .met ↔ fulfilled check_41b71eea06fb_47 e :=
  met_iff check_41b71eea06fb_47 e
example : tests check_41b71eea06fb_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十三条（节选）　施工图审查机构对审查合格的施工图设计文件，应当出具审查合格书，并报建设工程项目所在地住房城乡建设主管部门备案；
并列行为核对
-/
def check_0173abf23bc5_23 : Rule := ⟨"施工图审查机构对审查合格的施工图设计文件，", "出具审查合格书", .none, "报建设工程项目所在地住房城乡建设主管部门备案"⟩
theorem rule_0173abf23bc5_23 (e : Evidence) :
    review check_0173abf23bc5_23 e = .met ↔ fulfilled check_0173abf23bc5_23 e :=
  met_iff check_0173abf23bc5_23 e
example : tests check_0173abf23bc5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第六条（节选）　省、市（州）、县（市、区）应当设定志愿服务指导机构，负责规划、指导、协调和促进本行政区域内的志愿服务活动，并确定相应单位承担日常工作。
并列行为核对
-/
def check_1daca8618902_6 : Rule := ⟨"省、市（州）、县（市、区）", "设定志愿服务指导机构，负责规划、指导、协调和促进本行政区域内的志愿服务活动", .none, "确定相应单位承担日常工作"⟩
theorem rule_1daca8618902_6 (e : Evidence) :
    review check_1daca8618902_6 e = .met ↔ fulfilled check_1daca8618902_6 e :=
  met_iff check_1daca8618902_6 e
example : tests check_1daca8618902_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十四条（节选）　志愿服务活动的组织者应当对志愿者发放志愿服务活动的标识，并对服务情况进行记录，
并列行为核对
-/
def check_1daca8618902_24 : Rule := ⟨"志愿服务活动的组织者", "对志愿者发放志愿服务活动的标识", .none, "对服务情况进行记录"⟩
theorem rule_1daca8618902_24 (e : Evidence) :
    review check_1daca8618902_24 e = .met ↔ fulfilled check_1daca8618902_24 e :=
  met_iff check_1daca8618902_24 e
example : tests check_1daca8618902_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三十三条（节选）　对履行教育职责不到位、整改不力、出现重特大教育安全事故、有弄虚作假行为的单位和个人，教育督导机构应当对有关责任人进行通报批评，并提出给予处理的建议。
并列行为核对
-/
def check_caffaa55116a_33 : Rule := ⟨"对履行教育职责不到位、整改不力、出现重特大教育安全事故、有弄虚作假行为的单位和个人，教育督导机构", "对有关责任人进行通报批评", .none, "提出给予处理的建议"⟩
theorem rule_caffaa55116a_33 (e : Evidence) :
    review check_caffaa55116a_33 e = .met ↔ fulfilled check_caffaa55116a_33 e :=
  met_iff check_caffaa55116a_33 e
example : tests check_caffaa55116a_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第八条（节选）　市（州）、县（市、区）人民政府对符合城乡规划、土地利用规划的预拌混凝土和预拌砂浆生产企业用地，应当予以保障并在土地利用年度计划内安排。
并列行为核对
-/
def check_94f90ffcbcdb_8 : Rule := ⟨"市（州）、县（市、区）人民政府对符合城乡规划、土地利用规划的预拌混凝土和预拌砂浆生产企业用地，", "予以保障", .none, "在土地利用年度计划内安排"⟩
theorem rule_94f90ffcbcdb_8 (e : Evidence) :
    review check_94f90ffcbcdb_8 e = .met ↔ fulfilled check_94f90ffcbcdb_8 e :=
  met_iff check_94f90ffcbcdb_8 e
example : tests check_94f90ffcbcdb_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十七条（节选）　编制旅游发展规划和专项规划应当凸显地方特色，遵循整体布局、严格保护、合理开发、优化利用和可持续发展原则，广泛听取公众意见，并依法依规开展环境影响评价。
并列依据核对
-/
def check_c49cfdfca5ba_17 : Rule := ⟨"编制旅游发展规划和专项规划", "凸显地方特色，遵循整体布局、严格保护、合理开发、优化利用和可持续发展原则，广泛听取公众意见", .legalBasis "依法", "依规开展环境影响评价"⟩
theorem rule_c49cfdfca5ba_17 (e : Evidence) :
    review check_c49cfdfca5ba_17 e = .met ↔ fulfilled check_c49cfdfca5ba_17 e :=
  met_iff check_c49cfdfca5ba_17 e
example : tests check_c49cfdfca5ba_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十八条（节选）　残疾人联合会应当会同卫生健康、民政等有关部门健全完善残疾未成年人康复服务保障机制，并按照各自职责加强对康复服务机构的监督管理，
并列行为核对
-/
def check_fc14fff78fca_98 : Rule := ⟨"残疾人联合会", "会同卫生健康、民政等有关部门健全完善残疾未成年人康复服务保障机制", .none, "按照各自职责加强对康复服务机构的监督管理"⟩
theorem rule_fc14fff78fca_98 (e : Evidence) :
    review check_fc14fff78fca_98 e = .met ↔ fulfilled check_fc14fff78fca_98 e :=
  met_iff check_fc14fff78fca_98 e
example : tests check_fc14fff78fca_98 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十三条（节选）　从事船舶设计、制造和维修的专业技术人员和技术工人，应当依法取得国家规定的相应资格和等级证书，并在规定的范围内从事船舶设计、制造和维修活动。
并列行为核对
-/
def check_034771c40f9d_33 : Rule := ⟨"从事船舶设计、制造和维修的专业技术人员和技术工人，", "依法取得国家规定的相应资格和等级证书", .none, "在规定的范围内从事船舶设计、制造和维修活动"⟩
theorem rule_034771c40f9d_33 (e : Evidence) :
    review check_034771c40f9d_33 e = .met ↔ fulfilled check_034771c40f9d_33 e :=
  met_iff check_034771c40f9d_33 e
example : tests check_034771c40f9d_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十四条（节选）　从事水资源调查评价的单位，应当具备法律法规规定的条件，遵守有关技术标准、规范和规程，并在规定的业务范围内开展工作。
并列行为核对
-/
def check_4a58e0a5b1a2_24 : Rule := ⟨"从事水资源调查评价的单位，", "具备法律法规规定的条件，遵守有关技术标准、规范和规程", .none, "在规定的业务范围内开展工作"⟩
theorem rule_4a58e0a5b1a2_24 (e : Evidence) :
    review check_4a58e0a5b1a2_24 e = .met ↔ fulfilled check_4a58e0a5b1a2_24 e :=
  met_iff check_4a58e0a5b1a2_24 e
example : tests check_4a58e0a5b1a2_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十一条（节选）　凡在通航水域内从事水上水下施工、作业或开展水上文娱、体育活动的单位或个人，应当按规定设置信号，并在航务管理机构发布的航行警告或航行通告核准的范围和时间内进行。
并列行为核对
-/
def check_5395ba9b949f_21 : Rule := ⟨"凡在通航水域内从事水上水下施工、作业或开展水上文娱、体育活动的单位或个人，", "按规定设置信号", .none, "在航务管理机构发布的航行警告或航行通告核准的范围和时间内进行"⟩
theorem rule_5395ba9b949f_21 (e : Evidence) :
    review check_5395ba9b949f_21 e = .met ↔ fulfilled check_5395ba9b949f_21 e :=
  met_iff check_5395ba9b949f_21 e
example : tests check_5395ba9b949f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五条（节选）　上级河湖长应当对下一级河湖长履行职责及年度目标任务完成情况进行督导和考核，并将考核结果作为对其综合考核评价的重要依据。
并列行为核对
-/
def check_faf4e3e98b56_5 : Rule := ⟨"上级河湖长", "对下一级河湖长履行职责及年度目标任务完成情况进行督导和考核", .none, "将考核结果作为对其综合考核评价的重要依据"⟩
theorem rule_faf4e3e98b56_5 (e : Evidence) :
    review check_faf4e3e98b56_5 e = .met ↔ fulfilled check_faf4e3e98b56_5 e :=
  met_iff check_faf4e3e98b56_5 e
example : tests check_faf4e3e98b56_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十九条（节选）　自治州、县人民政府自然资源主管部门应当会同生态环境、水行政、农业农村、林业和草原、气象等部门定期组织开展泸沽湖土地、矿产、水流、森林、湿地、气候等自然资源状况调查，建立自然资源基础数据库和信息共享平台，开展资源环境承载能力评价，并向社会公布。
并列公开核对
-/
def check_1c156a77d699_29 : Rule := ⟨"自治州、县人民政府自然资源主管部门", "会同生态环境、水行政、农业农村、林业和草原、气象等部门定期组织开展泸沽湖土地、矿产、水流、森林、湿地、气候等自然资源状况调查，建立自然资源基础数据库和信息共享平台，开展资源环境承载能力评价", .audience "向社会", "公布"⟩
theorem rule_1c156a77d699_29 (e : Evidence) :
    review check_1c156a77d699_29 e = .met ↔ fulfilled check_1c156a77d699_29 e :=
  met_iff check_1c156a77d699_29 e
example : tests check_1c156a77d699_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第三十八条（节选）　从事测绘活动的单位，应当具备国家规定的条件，并依法取得相应等级的测绘资质证书。
并列依据核对
-/
def check_1e26ca2df728_38 : Rule := ⟨"从事测绘活动的单位，", "具备国家规定的条件", .legalBasis "依法", "取得相应等级的测绘资质证书"⟩
theorem rule_1e26ca2df728_38 (e : Evidence) :
    review check_1e26ca2df728_38 e = .met ↔ fulfilled check_1e26ca2df728_38 e :=
  met_iff check_1e26ca2df728_38 e
example : tests check_1e26ca2df728_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十二条（节选）　经营者对有可能危及消费者人身、财产安全的经营场地、服务设施、店堂装潢、商品陈列等，应当采取相关防范措施并设置明显的警示标志。
并列行为核对
-/
def check_4ba3cd5029e6_12 : Rule := ⟨"经营者对有可能危及消费者人身、财产安全的经营场地、服务设施、店堂装潢、商品陈列等，", "采取相关防范措施", .none, "设置明显的警示标志"⟩
theorem rule_4ba3cd5029e6_12 (e : Evidence) :
    review check_4ba3cd5029e6_12 e = .met ↔ fulfilled check_4ba3cd5029e6_12 e :=
  met_iff check_4ba3cd5029e6_12 e
example : tests check_4ba3cd5029e6_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十一条（节选）　国家综合性消防救援队、专职消防队应当制定、落实业务训练计划，维护、保养装备，并严格执行执勤备勤制度。
并列行为核对
-/
def check_f0d06874fe7c_51 : Rule := ⟨"国家综合性消防救援队、专职消防队", "制定、落实业务训练计划，维护、保养装备", .none, "严格执行执勤备勤制度"⟩
theorem rule_f0d06874fe7c_51 (e : Evidence) :
    review check_f0d06874fe7c_51 e = .met ↔ fulfilled check_f0d06874fe7c_51 e :=
  met_iff check_f0d06874fe7c_51 e
example : tests check_f0d06874fe7c_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十八条（节选）　从事港口经营应当依法取得港口经营许可证，并依法办理工商登记。
并列依据核对
-/
def check_23adc7135764_18 : Rule := ⟨"从事港口经营", "依法取得港口经营许可证", .legalBasis "依法", "办理工商登记"⟩
theorem rule_23adc7135764_18 (e : Evidence) :
    review check_23adc7135764_18 e = .met ↔ fulfilled check_23adc7135764_18 e :=
  met_iff check_23adc7135764_18 e
example : tests check_23adc7135764_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第三十条（节选）　船舶在港口区域内应当按照规定停泊，并按照相关规定建立船舶值守制度，
并列行为核对
-/
def check_23adc7135764_30 : Rule := ⟨"船舶在港口区域内", "按照规定停泊", .none, "按照相关规定建立船舶值守制度"⟩
theorem rule_23adc7135764_30 (e : Evidence) :
    review check_23adc7135764_30 e = .met ↔ fulfilled check_23adc7135764_30 e :=
  met_iff check_23adc7135764_30 e
example : tests check_23adc7135764_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十三条（节选）　非居民用户应当接受燃气企业的业务指导，并对从事燃气设施运行、维护和安全管理的人员依法定期进行安全生产教育和培训，
并列行为核对
-/
def check_ce5c5d4d2554_43 : Rule := ⟨"非居民用户", "接受燃气企业的业务指导", .none, "对从事燃气设施运行、维护和安全管理的人员依法定期进行安全生产教育和培训"⟩
theorem rule_ce5c5d4d2554_43 (e : Evidence) :
    review check_ce5c5d4d2554_43 e = .met ↔ fulfilled check_ce5c5d4d2554_43 e :=
  met_iff check_ce5c5d4d2554_43 e
example : tests check_ce5c5d4d2554_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十九条（节选）　燃气经营企业、燃气充装企业使用的压力容器（含气瓶）、压力管道等特种设备，应当按照国家规定申报法定检验，并按照特种设备相关安全技术规范、标准进行操作及维护保养。
并列行为核对
-/
def check_ce5c5d4d2554_49 : Rule := ⟨"燃气经营企业、燃气充装企业使用的压力容器（含气瓶）、压力管道等特种设备，", "按照国家规定申报法定检验", .none, "按照特种设备相关安全技术规范、标准进行操作及维护保养"⟩
theorem rule_ce5c5d4d2554_49 (e : Evidence) :
    review check_ce5c5d4d2554_49 e = .met ↔ fulfilled check_ce5c5d4d2554_49 e :=
  met_iff check_ce5c5d4d2554_49 e
example : tests check_ce5c5d4d2554_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第七条（节选）　省、市（州）人民政府及其有关部门组织编制的专项规划，应当在规划编制过程中进行生态环境影响评价，并编制生态环境影响报告书。
并列行为核对
-/
def check_138321ee86d2_7 : Rule := ⟨"省、市（州）人民政府及其有关部门组织编制的专项规划，", "在规划编制过程中进行生态环境影响评价", .none, "编制生态环境影响报告书"⟩
theorem rule_138321ee86d2_7 (e : Evidence) :
    review check_138321ee86d2_7 e = .met ↔ fulfilled check_138321ee86d2_7 e :=
  met_iff check_138321ee86d2_7 e
example : tests check_138321ee86d2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十七条（节选）　探矿权人、采矿权人应当在开工前持勘查许可证、采矿许可证等资料到勘查作业区、矿区所在地的县级地质矿产行政主管部门办理探矿权、采矿权验证手续，并接受其日常的监督管理。
并列行为核对
-/
def check_0f49f4e0d995_27 : Rule := ⟨"探矿权人、采矿权人", "在开工前持勘查许可证、采矿许可证等资料到勘查作业区、矿区所在地的县级地质矿产行政主管部门办理探矿权、采矿权验证手续", .none, "接受其日常的监督管理"⟩
theorem rule_0f49f4e0d995_27 (e : Evidence) :
    review check_0f49f4e0d995_27 e = .met ↔ fulfilled check_0f49f4e0d995_27 e :=
  met_iff check_0f49f4e0d995_27 e
example : tests check_0f49f4e0d995_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十五条（节选）　红十字会每年应当将捐赠财产的接受和使用情况委托独立第三方机构进行审计，将审计结果向红十字会理事会和监事会报告，并定期向社会公布。
并列时效核对
-/
def check_1228c84fcc44_35 : Rule := ⟨"红十字会每年", "将捐赠财产的接受和使用情况委托独立第三方机构进行审计，将审计结果向红十字会理事会和监事会报告", .timing "定期", "向社会公布"⟩
theorem rule_1228c84fcc44_35 (e : Evidence) :
    review check_1228c84fcc44_35 e = .met ↔ fulfilled check_1228c84fcc44_35 e :=
  met_iff check_1228c84fcc44_35 e
example : tests check_1228c84fcc44_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十三条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府水行政主管部门应当维持水库合理水位，确保饮用水取水位和取水量满足取水要求，并保障基本生态用水，
并列行为核对
-/
def check_e9444439b58a_33 : Rule := ⟨"成都市、资阳市以及水源所在地的县（市、区）人民政府水行政主管部门", "维持水库合理水位，确保饮用水取水位和取水量满足取水要求", .none, "保障基本生态用水"⟩
theorem rule_e9444439b58a_33 (e : Evidence) :
    review check_e9444439b58a_33 e = .met ↔ fulfilled check_e9444439b58a_33 e :=
  met_iff check_e9444439b58a_33 e
example : tests check_e9444439b58a_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二十二条（节选）　赤水河流域水资源的保护利用应当符合水功能区划、生态流量管控指标的要求，优先满足城乡居民生活用水，保障基本生态用水，并统筹农业、工业用水等方面的需要。
并列行为核对
-/
def check_f328f43bb027_22 : Rule := ⟨"赤水河流域水资源的保护利用", "符合水功能区划、生态流量管控指标的要求，优先满足城乡居民生活用水，保障基本生态用水", .none, "统筹农业、工业用水等方面的需要"⟩
theorem rule_f328f43bb027_22 (e : Evidence) :
    review check_f328f43bb027_22 e = .met ↔ fulfilled check_f328f43bb027_22 e :=
  met_iff check_f328f43bb027_22 e
example : tests check_f328f43bb027_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二十六条（节选）　因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的，应当依法办理审批手续，并给予公平、合理的补偿。
并列行为核对
-/
def check_f328f43bb027_26 : Rule := ⟨"因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的，", "依法办理审批手续", .none, "给予公平、合理的补偿"⟩
theorem rule_f328f43bb027_26 (e : Evidence) :
    review check_f328f43bb027_26 e = .met ↔ fulfilled check_f328f43bb027_26 e :=
  met_iff check_f328f43bb027_26 e
example : tests check_f328f43bb027_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十三条（节选）　执行航空应急救援行动的通用航空单位，应当具备与应急救援行动相适应的航空器和航空人员，并符合法律、行政法规的相关规定。
并列行为核对
-/
def check_1cce285f864f_13 : Rule := ⟨"执行航空应急救援行动的通用航空单位，", "具备与应急救援行动相适应的航空器和航空人员", .none, "符合法律、行政法规的相关规定"⟩
theorem rule_1cce285f864f_13 (e : Evidence) :
    review check_1cce285f864f_13 e = .met ↔ fulfilled check_1cce285f864f_13 e :=
  met_iff check_1cce285f864f_13 e
example : tests check_1cce285f864f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十三条（节选）　从事通用航空飞行活动的单位和个人，应当依法依规取得相应资格，并遵守与空域和飞行管理相关的法律、行政法规和国家有关规定。
并列行为核对
-/
def check_1cce285f864f_33 : Rule := ⟨"从事通用航空飞行活动的单位和个人，", "依法依规取得相应资格", .none, "遵守与空域和飞行管理相关的法律、行政法规和国家有关规定"⟩
theorem rule_1cce285f864f_33 (e : Evidence) :
    review check_1cce285f864f_33 e = .met ↔ fulfilled check_1cce285f864f_33 e :=
  met_iff check_1cce285f864f_33 e
example : tests check_1cce285f864f_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十九条（节选）　客货运输车辆的技术等级和客运车辆的类型等级应当符合国家有关规定并定期核验。
并列时效核对
-/
def check_64d4165d6897_29 : Rule := ⟨"客货运输车辆的技术等级和客运车辆的类型等级", "符合国家有关规定", .timing "定期", "核验"⟩
theorem rule_64d4165d6897_29 (e : Evidence) :
    review check_64d4165d6897_29 e = .met ↔ fulfilled check_64d4165d6897_29 e :=
  met_iff check_64d4165d6897_29 e
example : tests check_64d4165d6897_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十二条（节选）　城市街道、广场、公园等公共场所按照方便群众的原则设置信筒（箱）、报刊亭等邮政设施，应当征求邮政企业意见并纳入当地城市建设规划，
并列行为核对
-/
def check_128215ca4c03_12 : Rule := ⟨"城市街道、广场、公园等公共场所按照方便群众的原则设置信筒（箱）、报刊亭等邮政设施，", "征求邮政企业意见", .none, "纳入当地城市建设规划"⟩
theorem rule_128215ca4c03_12 (e : Evidence) :
    review check_128215ca4c03_12 e = .met ↔ fulfilled check_128215ca4c03_12 e :=
  met_iff check_128215ca4c03_12 e
example : tests check_128215ca4c03_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十一条（节选）　水量的分配和调度，应当保障城乡居民生活用水，提供农业用水和工业用水，兼顾生态环境用水，并统筹兼顾、综合平衡平原灌区、丘陵灌区用水需求。
并列行为核对
-/
def check_5cd03b01ac95_31 : Rule := ⟨"水量的分配和调度，", "保障城乡居民生活用水，提供农业用水和工业用水，兼顾生态环境用水", .none, "统筹兼顾、综合平衡平原灌区、丘陵灌区用水需求"⟩
theorem rule_5cd03b01ac95_31 (e : Evidence) :
    review check_5cd03b01ac95_31 e = .met ↔ fulfilled check_5cd03b01ac95_31 e :=
  met_iff check_5cd03b01ac95_31 e
example : tests check_5cd03b01ac95_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十三条（节选）　年份酒生产者应当在配料表中标注各类基础酒、调味酒贮存年份及量比，并留存追溯、查验材料。
并列行为核对
-/
def check_c970b2b2d406_13 : Rule := ⟨"年份酒生产者", "在配料表中标注各类基础酒、调味酒贮存年份及量比", .none, "留存追溯、查验材料"⟩
theorem rule_c970b2b2d406_13 (e : Evidence) :
    review check_c970b2b2d406_13 e = .met ↔ fulfilled check_c970b2b2d406_13 e :=
  met_iff check_c970b2b2d406_13 e
example : tests check_c970b2b2d406_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三十八条（节选）　承担地震安全性评价工作的单位和个人，应当具有地震安全性评价资质，并在资质许可范围从事地震安全性评价工作。
并列行为核对
-/
def check_e6dde9287e30_38 : Rule := ⟨"承担地震安全性评价工作的单位和个人，", "具有地震安全性评价资质", .none, "在资质许可范围从事地震安全性评价工作"⟩
theorem rule_e6dde9287e30_38 (e : Evidence) :
    review check_e6dde9287e30_38 e = .met ↔ fulfilled check_e6dde9287e30_38 e :=
  met_iff check_e6dde9287e30_38 e
example : tests check_e6dde9287e30_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第四条（节选）　非税收入应当纳入政府预算，坚持依法征收的原则，实行分级、分类管理，并按照政府预算管理的规定解缴、存储和核算，
并列行为核对
-/
def check_9285a0a8458d_4 : Rule := ⟨"非税收入", "纳入政府预算，坚持依法征收的原则，实行分级、分类管理", .none, "按照政府预算管理的规定解缴、存储和核算"⟩
theorem rule_9285a0a8458d_4 (e : Evidence) :
    review check_9285a0a8458d_4 e = .met ↔ fulfilled check_9285a0a8458d_4 e :=
  met_iff check_9285a0a8458d_4 e
example : tests check_9285a0a8458d_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
