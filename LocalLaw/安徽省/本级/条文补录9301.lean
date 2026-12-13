import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十六条（节选）　省、片区所在地的市应当采取下列措施促进自贸试验区高端制造业发展、推动自贸试验区制造业转型发展和优化升级、推进战略性新兴产业融合化集群化生态化发展：（一）组织申报重点产业纳入国家先进制造业集群；（二）推进国家新一代人工智能创新发展试验区建设；（三）鼓励国家先进制造产业投资等基金投向新兴产业；（四）实施新型制造工程，加快制造业向智能制造、绿色制造、精品制造、服务型制造转型；（五）建立重大新兴产业专项、重大新兴产业工程、重大新兴产业基地、国家战略性新兴产业集群梯次推进的格局。
按项核对办理要求
-/
def check_9698b9dfea35_46 : Rule :=
  ⟨"省、片区所在地的市应当采取下列措施促进自贸试验区高端制造业发展、推动自贸试验区制造业转型发展和优化升级、推进战略性新兴产业融合化集群化生态化发展：", .duty, ["组织申报重点产业纳入国家先进制造业集群", "推进国家新一代人工智能创新发展试验区建设", "鼓励国家先进制造产业投资等基金投向新兴产业", "实施新型制造工程，加快制造业向智能制造、绿色制造、精品制造、服务型制造转型", "建立重大新兴产业专项、重大新兴产业工程、重大新兴产业基地、国家战略性新兴产业集群梯次推进的格局"]⟩
theorem rule_9698b9dfea35_46 (i : Nat) (e : Evidence) :
    review check_9698b9dfea35_46 i e = positive check_9698b9dfea35_46.mode ↔
    e.scope check_9698b9dfea35_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9698b9dfea35_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9698b9dfea35_46 i e
example : tests check_9698b9dfea35_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第九条（节选）　省人民代表大会专门委员会或者常务委员会工作机构可以根据下列途径了解的情况，拟出专题询问的重点：（一）常务委员会在执法检查中发现的突出问题；（二）常务委员会组成人员和省人民代表大会代表对与询问的议题有关工作进行视察或者专题调查研究中发现的突出问题；（三）常务委员会组成人员就询问的议题提出的比较集中的问题；（四）省人民代表大会代表议案、建议中反映的突出问题；（五）省人民代表大会专门委员会、常务委员会工作机构就询问的议题开展调查研究中发现的突出问题；（六）省人民代表大会专门委员会或者常务委员会工作机构围绕询问的议题，通过代表座谈会、代表接待日、人民来信来访、征求意见函、媒体网络等了解的比较集中的问题；（七）其他途径反映的意见比较集中的问题。
按项核对可选方式
-/
def check_02df75c25954_9 : Rule :=
  ⟨"省人民代表大会专门委员会或者常务委员会工作机构可以根据下列途径了解的情况，拟出专题询问的重点：", .option, ["常务委员会在执法检查中发现的突出问题", "常务委员会组成人员和省人民代表大会代表对与询问的议题有关工作进行视察或者专题调查研究中发现的突出问题", "常务委员会组成人员就询问的议题提出的比较集中的问题", "省人民代表大会代表议案、建议中反映的突出问题", "省人民代表大会专门委员会、常务委员会工作机构就询问的议题开展调查研究中发现的突出问题", "省人民代表大会专门委员会或者常务委员会工作机构围绕询问的议题，通过代表座谈会、代表接待日、人民来信来访、征求意见函、媒体网络等了解的比较集中的问题", "其他途径反映的意见比较集中的问题"]⟩
theorem rule_02df75c25954_9 (i : Nat) (e : Evidence) :
    review check_02df75c25954_9 i e = positive check_02df75c25954_9.mode ↔
    e.scope check_02df75c25954_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02df75c25954_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_02df75c25954_9 i e
example : tests check_02df75c25954_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十五条（节选）　常委会组成人员应当根据下列事项确定等次：（一）执行相关法律、法规情况；（二）专项工作目标的实现及社会效果；（三）报告所反映专项工作情况的真实性、客观性、全面性；（四）报告查找问题的准确性，拟采取措施的可行性；（五）对有关专门委员会交由研究的各方面意见的回应和处理情况；（六）报告机关到会听取意见、回答询问情况；（七）主任会议确定需要进行满意度测评的其他事项。
按项核对办理要求
-/
def check_00c214b84e8b_15 : Rule :=
  ⟨"常委会组成人员应当根据下列事项确定等次：", .duty, ["执行相关法律、法规情况", "专项工作目标的实现及社会效果", "报告所反映专项工作情况的真实性、客观性、全面性", "报告查找问题的准确性，拟采取措施的可行性", "对有关专门委员会交由研究的各方面意见的回应和处理情况", "报告机关到会听取意见、回答询问情况", "主任会议确定需要进行满意度测评的其他事项"]⟩
theorem rule_00c214b84e8b_15 (i : Nat) (e : Evidence) :
    review check_00c214b84e8b_15 i e = positive check_00c214b84e8b_15.mode ↔
    e.scope check_00c214b84e8b_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_00c214b84e8b_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_00c214b84e8b_15 i e
example : tests check_00c214b84e8b_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席若干人，通过主席团成员担任每次全体会议的执行主席名单，并决定下列事项：（一）副秘书长人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_718df954bca4_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，通过主席团成员担任每次全体会议的执行主席名单，并决定下列事项：", .agenda, ["副秘书长人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_718df954bca4_15 (i : Nat) (e : Evidence) :
    review check_718df954bca4_15 i e = positive check_718df954bca4_15.mode ↔
    e.scope check_718df954bca4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_718df954bca4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_718df954bca4_15 i e
example : tests check_718df954bca4_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第九条（节选）　人民调解委员会主要开展以下工作：（一）调解民间纠纷，促进邻里和睦、社会和谐；（二）通过调解民间纠纷宣传法制，弘扬社会公德，预防民间纠纷发生；（三）向乡（镇）人民政府、街道办事处、村（居）民委员会反映民间纠纷和调解工作开展的情况。
按项核对列明工作
-/
def check_d4b4f63cb8ab_9 : Rule :=
  ⟨"人民调解委员会主要开展以下工作：", .task, ["调解民间纠纷，促进邻里和睦、社会和谐", "通过调解民间纠纷宣传法制，弘扬社会公德，预防民间纠纷发生", "向乡（镇）人民政府、街道办事处、村（居）民委员会反映民间纠纷和调解工作开展的情况"]⟩
theorem rule_d4b4f63cb8ab_9 (i : Nat) (e : Evidence) :
    review check_d4b4f63cb8ab_9 i e = positive check_d4b4f63cb8ab_9.mode ↔
    e.scope check_d4b4f63cb8ab_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4b4f63cb8ab_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4b4f63cb8ab_9 i e
example : tests check_d4b4f63cb8ab_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十三条（节选）　乡（镇）、街道人民调解委员会委员可以从下列人员中聘任：（一）乡（镇）、街道辖区内村（居）民委员会设立的人民调解委员会的主任、副主任；（二）乡（镇）、街道的司法助理员；（三）在乡（镇）、街道辖区内居住的其他人员。
按项核对可选方式
-/
def check_d4b4f63cb8ab_13 : Rule :=
  ⟨"乡（镇）、街道人民调解委员会委员可以从下列人员中聘任：", .option, ["乡（镇）、街道辖区内村（居）民委员会设立的人民调解委员会的主任、副主任", "乡（镇）、街道的司法助理员", "在乡（镇）、街道辖区内居住的其他人员"]⟩
theorem rule_d4b4f63cb8ab_13 (i : Nat) (e : Evidence) :
    review check_d4b4f63cb8ab_13 i e = positive check_d4b4f63cb8ab_13.mode ↔
    e.scope check_d4b4f63cb8ab_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4b4f63cb8ab_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4b4f63cb8ab_13 i e
example : tests check_d4b4f63cb8ab_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十三条（节选）　纠纷当事人不履行调解协议或者达成调解协议后又反悔的，人民调解委员会应当按下列情形分别处理：（一）纠纷当事人无正当理由不履行调解协议，做好纠纷当事人的工作，督促其履行；（二）纠纷当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当，在征得纠纷当事人同意后，再次进行调解；（三）对经督促仍不履行调解协议的，告知纠纷当事人可以向人民法院起诉或者通过其他合法途径解决纠纷。
按项核对办理要求
-/
def check_d4b4f63cb8ab_33 : Rule :=
  ⟨"纠纷当事人不履行调解协议或者达成调解协议后又反悔的，人民调解委员会应当按下列情形分别处理：", .duty, ["纠纷当事人无正当理由不履行调解协议，做好纠纷当事人的工作，督促其履行", "纠纷当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当，在征得纠纷当事人同意后，再次进行调解", "对经督促仍不履行调解协议的，告知纠纷当事人可以向人民法院起诉或者通过其他合法途径解决纠纷"]⟩
theorem rule_d4b4f63cb8ab_33 (i : Nat) (e : Evidence) :
    review check_d4b4f63cb8ab_33 i e = positive check_d4b4f63cb8ab_33.mode ↔
    e.scope check_d4b4f63cb8ab_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4b4f63cb8ab_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4b4f63cb8ab_33 i e
example : tests check_d4b4f63cb8ab_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第三十条（节选）　县级以上人民政府行业主管部门、企事业单位应当按照下列规定做好本行业、本单位内部的价格监督工作：（一）组织本行业、本单位的价格自查，发现价格违法行为及时纠正；（二）建立健全价格台账和定价、调价等内部的价格管理制度；（三）协助市场监督管理部门调查处理价格违法案件；（四）在管理权限范围内对价格违法的责任人员进行处理。
按项核对办理要求
-/
def check_5ab207dc2548_30 : Rule :=
  ⟨"县级以上人民政府行业主管部门、企事业单位应当按照下列规定做好本行业、本单位内部的价格监督工作：", .duty, ["组织本行业、本单位的价格自查，发现价格违法行为及时纠正", "建立健全价格台账和定价、调价等内部的价格管理制度", "协助市场监督管理部门调查处理价格违法案件", "在管理权限范围内对价格违法的责任人员进行处理"]⟩
theorem rule_5ab207dc2548_30 (i : Nat) (e : Evidence) :
    review check_5ab207dc2548_30 i e = positive check_5ab207dc2548_30.mode ↔
    e.scope check_5ab207dc2548_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ab207dc2548_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ab207dc2548_30 i e
example : tests check_5ab207dc2548_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十八条（节选）　本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，适用下列规定：（一）建设、设计和施工单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制项目概算、预算和决算；（二）实行招标投标的建设工程，招标人或者招标代理人应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件，投标人应当将使用散装水泥、预拌混凝土和预拌砂浆费用列入投标造价；（三）设计单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求进行设计，并在施工图设计文件中明确散装水泥、预拌混凝土和预拌砂浆的品种和等级；（四）施工图审查机构应当对施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求进行审查；（五）施工单位应当按照施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求进行施工；（六）监理单位应当对项目施工中使用散装水泥、预拌混凝土和预拌砂浆情况进行监理。
按项核对办理要求
-/
def check_ac211aa3058c_28 : Rule :=
  ⟨"本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，适用下列规定：", .duty, ["建设、设计和施工单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制项目概算、预算和决算", "实行招标投标的建设工程，招标人或者招标代理人应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件，投标人应当将使用散装水泥、预拌混凝土和预拌砂浆费用列入投标造价", "设计单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求进行设计，并在施工图设计文件中明确散装水泥、预拌混凝土和预拌砂浆的品种和等级", "施工图审查机构应当对施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求进行审查", "施工单位应当按照施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求进行施工", "监理单位应当对项目施工中使用散装水泥、预拌混凝土和预拌砂浆情况进行监理"]⟩
theorem rule_ac211aa3058c_28 (i : Nat) (e : Evidence) :
    review check_ac211aa3058c_28 i e = positive check_ac211aa3058c_28.mode ↔
    e.scope check_ac211aa3058c_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac211aa3058c_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac211aa3058c_28 i e
example : tests check_ac211aa3058c_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十五条（节选）　发生劳动人事争议，当事人可以到下列调解组织申请调解：（一）用人单位劳动人事争议调解组织；（二）依法设立的基层人民调解组织；（三）在乡镇、街道设立的具有劳动人事争议调解职能的组织；（四）区域性、行业性劳动人事争议调解组织；（五）其他依法设立的具有劳动人事争议调解职能的组织。
按项核对可选方式
-/
def check_5546a2343297_15 : Rule :=
  ⟨"发生劳动人事争议，当事人可以到下列调解组织申请调解：", .option, ["用人单位劳动人事争议调解组织", "依法设立的基层人民调解组织", "在乡镇、街道设立的具有劳动人事争议调解职能的组织", "区域性、行业性劳动人事争议调解组织", "其他依法设立的具有劳动人事争议调解职能的组织"]⟩
theorem rule_5546a2343297_15 (i : Nat) (e : Evidence) :
    review check_5546a2343297_15 i e = positive check_5546a2343297_15.mode ↔
    e.scope check_5546a2343297_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5546a2343297_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5546a2343297_15 i e
example : tests check_5546a2343297_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第六条（节选）　经营者不得采用下列手段假冒他人的注册商标：（一）未经注册商标所有人的许可，在同一种或者类似商品上使用与其注册商标相同或者近似的商标；（二）伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的他人注册商标标识；（三）销售明知是假冒他人注册商标的商品。
按项核对明列禁止
-/
def check_9dac0ab1fb2e_6 : Rule :=
  ⟨"经营者不得采用下列手段假冒他人的注册商标：", .ban, ["未经注册商标所有人的许可，在同一种或者类似商品上使用与其注册商标相同或者近似的商标", "伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的他人注册商标标识", "销售明知是假冒他人注册商标的商品"]⟩
theorem rule_9dac0ab1fb2e_6 (i : Nat) (e : Evidence) :
    review check_9dac0ab1fb2e_6 i e = positive check_9dac0ab1fb2e_6.mode ↔
    e.scope check_9dac0ab1fb2e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dac0ab1fb2e_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9dac0ab1fb2e_6 i e
example : tests check_9dac0ab1fb2e_6 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十条（节选）　经营者不得利用下列手段对商品价格、质量、性能、用途、生产者、制作成份、有效期限、产地、售后服务以及对推销商品、提供服务附带赠送礼品的品种和数量等方面作虚假宣传：（一）广告宣传；（二）雇佣或者伙同他人进行欺骗性的销售诱导；（三）虚假的现场演示和说明；（四）张贴、散发、邮寄虚假的产品说明书和其他宣传材料；（五）利用新闻媒介作虚假的宣传报道。
按项核对明列禁止
-/
def check_9dac0ab1fb2e_10 : Rule :=
  ⟨"经营者不得利用下列手段对商品价格、质量、性能、用途、生产者、制作成份、有效期限、产地、售后服务以及对推销商品、提供服务附带赠送礼品的品种和数量等方面作虚假宣传：", .ban, ["广告宣传", "雇佣或者伙同他人进行欺骗性的销售诱导", "虚假的现场演示和说明", "张贴、散发、邮寄虚假的产品说明书和其他宣传材料", "利用新闻媒介作虚假的宣传报道"]⟩
theorem rule_9dac0ab1fb2e_10 (i : Nat) (e : Evidence) :
    review check_9dac0ab1fb2e_10 i e = positive check_9dac0ab1fb2e_10.mode ↔
    e.scope check_9dac0ab1fb2e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dac0ab1fb2e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9dac0ab1fb2e_10 i e
example : tests check_9dac0ab1fb2e_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十七条（节选）　经营者不得采用下列手段侵犯商业秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密；（二）披露、使用或者允许他人使用以前项手段获取的权利人的商业秘密；（三）违反约定或者违反权利人有关保守商业秘密的要求，披露、使用或者允许他人使用其所掌握权利人的商业秘密。
按项核对明列禁止
-/
def check_9dac0ab1fb2e_17 : Rule :=
  ⟨"经营者不得采用下列手段侵犯商业秘密：", .ban, ["以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密", "披露、使用或者允许他人使用以前项手段获取的权利人的商业秘密", "违反约定或者违反权利人有关保守商业秘密的要求，披露、使用或者允许他人使用其所掌握权利人的商业秘密"]⟩
theorem rule_9dac0ab1fb2e_17 (i : Nat) (e : Evidence) :
    review check_9dac0ab1fb2e_17 i e = positive check_9dac0ab1fb2e_17.mode ↔
    e.scope check_9dac0ab1fb2e_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dac0ab1fb2e_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9dac0ab1fb2e_17 i e
example : tests check_9dac0ab1fb2e_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第八条（节选）　古树按照下列标准分级：（一）树龄500年以上的古树为一级；（二）树龄300年以上不满500年的古树为二级；（三）树龄100年以上不满300年的古树为三级。
按项核对办理规定
-/
def check_9b05e902156a_8 : Rule :=
  ⟨"古树按照下列标准分级：", .standard, ["树龄500年以上的古树为一级", "树龄300年以上不满500年的古树为二级", "树龄100年以上不满300年的古树为三级"]⟩
theorem rule_9b05e902156a_8 (i : Nat) (e : Evidence) :
    review check_9b05e902156a_8 i e = positive check_9b05e902156a_8.mode ↔
    e.scope check_9b05e902156a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b05e902156a_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b05e902156a_8 i e
example : tests check_9b05e902156a_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第七条（节选）　常务委员会可以根据下列途径反映的问题，确定监督司法工作的议题：（一）常务委员会在听取和审议专项工作报告、执法检查等工作中发现的司法工作中的突出问题；（二）本级人民代表大会代表对司法工作提出的比较集中的问题；（三）人民代表大会监察和司法委员会、常务委员会监察和司法工作机构等在调查研究和收到的申诉、控告、检举等涉法涉诉问题中发现的司法工作中的突出问题；（四）人民群众反映比较集中、社会普遍关注的司法工作中的突出问题。
按项核对可选方式
-/
def check_2610cae826b7_7 : Rule :=
  ⟨"常务委员会可以根据下列途径反映的问题，确定监督司法工作的议题：", .option, ["常务委员会在听取和审议专项工作报告、执法检查等工作中发现的司法工作中的突出问题", "本级人民代表大会代表对司法工作提出的比较集中的问题", "人民代表大会监察和司法委员会、常务委员会监察和司法工作机构等在调查研究和收到的申诉、控告、检举等涉法涉诉问题中发现的司法工作中的突出问题", "人民群众反映比较集中、社会普遍关注的司法工作中的突出问题"]⟩
theorem rule_2610cae826b7_7 (i : Nat) (e : Evidence) :
    review check_2610cae826b7_7 i e = positive check_2610cae826b7_7.mode ↔
    e.scope check_2610cae826b7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2610cae826b7_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2610cae826b7_7 i e
example : tests check_2610cae826b7_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第十二条（节选）　常务委员会监察和司法工作机构应当对收到的申诉、控告和检举等涉法涉诉问题登记，分别按下列方式处理：（一）转交本级司法机关处理，有关司法机关按有关规定反馈处理情况；（二）经监察和司法工作机构集体研究，转交本级司法机关处理，有关司法机关一般应当在三个月内告知处理结果；（三）对重大的、群众反映强烈的涉法涉诉问题，向司法机关了解有关情况，督促司法机关依法办理。
按项核对办理要求
-/
def check_2610cae826b7_12 : Rule :=
  ⟨"常务委员会监察和司法工作机构应当对收到的申诉、控告和检举等涉法涉诉问题登记，分别按下列方式处理：", .duty, ["转交本级司法机关处理，有关司法机关按有关规定反馈处理情况", "经监察和司法工作机构集体研究，转交本级司法机关处理，有关司法机关一般应当在三个月内告知处理结果", "对重大的、群众反映强烈的涉法涉诉问题，向司法机关了解有关情况，督促司法机关依法办理"]⟩
theorem rule_2610cae826b7_12 (i : Nat) (e : Evidence) :
    review check_2610cae826b7_12 i e = positive check_2610cae826b7_12.mode ↔
    e.scope check_2610cae826b7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2610cae826b7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2610cae826b7_12 i e
example : tests check_2610cae826b7_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十二条（节选）　质询案应当主要针对下列事项：（一）认为有违反法律、法规的问题；（二）认为有违反上级和本级人民代表大会及其常务委员会的决议、决定的问题；（三）认为行政、监察、审判、检察工作中有失误；（四）认为国家机关工作人员有失职、渎职、徇私枉法行为；（五）人民群众反映强烈的其他问题。
按项核对办理要求
-/
def check_4c700194e7f5_42 : Rule :=
  ⟨"质询案应当主要针对下列事项：", .duty, ["认为有违反法律、法规的问题", "认为有违反上级和本级人民代表大会及其常务委员会的决议、决定的问题", "认为行政、监察、审判、检察工作中有失误", "认为国家机关工作人员有失职、渎职、徇私枉法行为", "人民群众反映强烈的其他问题"]⟩
theorem rule_4c700194e7f5_42 (i : Nat) (e : Evidence) :
    review check_4c700194e7f5_42 i e = positive check_4c700194e7f5_42.mode ↔
    e.scope check_4c700194e7f5_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4c700194e7f5_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4c700194e7f5_42 i e
example : tests check_4c700194e7f5_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第七条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）人民政府制定的规章；（二）人民政府制定的行政规范性文件；（三）监察委员会制定的监察规范性文件；（四）人民法院、人民检察院制定的司法规范性文件；（五）省人民政府、设区的市人民政府及其所属部门对本级人民代表大会常务委员会制定的地方性法规具体应用问题的解释；（六）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b59bc37483d7_7 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["人民政府制定的规章", "人民政府制定的行政规范性文件", "监察委员会制定的监察规范性文件", "人民法院、人民检察院制定的司法规范性文件", "省人民政府、设区的市人民政府及其所属部门对本级人民代表大会常务委员会制定的地方性法规具体应用问题的解释", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_b59bc37483d7_7 (i : Nat) (e : Evidence) :
    review check_b59bc37483d7_7 i e = positive check_b59bc37483d7_7.mode ↔
    e.scope check_b59bc37483d7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b59bc37483d7_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b59bc37483d7_7 i e
example : tests check_b59bc37483d7_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第八条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）人民代表大会制定的规范性文件；（二）人民代表大会常务委员会制定的规范性文件；（三）设区的市人民政府制定的规章；（四）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b59bc37483d7_8 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["人民代表大会制定的规范性文件", "人民代表大会常务委员会制定的规范性文件", "设区的市人民政府制定的规章", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_b59bc37483d7_8 (i : Nat) (e : Evidence) :
    review check_b59bc37483d7_8 i e = positive check_b59bc37483d7_8.mode ↔
    e.scope check_b59bc37483d7_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b59bc37483d7_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b59bc37483d7_8 i e
example : tests check_b59bc37483d7_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十三条（节选）　国有农、林、牧、渔场（含劳改、劳教农场，下同）和国有农业科研单位占用农民集体所有的土地进行农业生产或科研活动的，按下列规定确定土地权属：（一）一九六六年五月十六日以前占用的，其所有权属于国家，使用权属于现用地单位；（二）一九六六年五月十六日至一九八六年十二月三十一日期间占用，经县级以上人民政府批准，或已签订用地协议，或已给予补偿的，其土地所有权属于国家，使用权属于用地单位。
按项核对办理规定
-/
def check_a790cf29f769_13 : Rule :=
  ⟨"国有农、林、牧、渔场（含劳改、劳教农场，下同）和国有农业科研单位占用农民集体所有的土地进行农业生产或科研活动的，按下列规定确定土地权属：", .standard, ["一九六六年五月十六日以前占用的，其所有权属于国家，使用权属于现用地单位", "一九六六年五月十六日至一九八六年十二月三十一日期间占用，经县级以上人民政府批准，或已签订用地协议，或已给予补偿的，其土地所有权属于国家，使用权属于用地单位"]⟩
theorem rule_a790cf29f769_13 (i : Nat) (e : Evidence) :
    review check_a790cf29f769_13 i e = positive check_a790cf29f769_13.mode ↔
    e.scope check_a790cf29f769_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a790cf29f769_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a790cf29f769_13 i e
example : tests check_a790cf29f769_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十六条（节选）　农民或农村集体经济组织将集体土地上的建筑物、其他附着物依法出售给全民所有制单位、城市集体所有制单位及城镇非农业户口居民，其使用范围内的土地权属按下列规定确定：（一）一九八二年五月十四日以前卖房及其他附着物，其土地所有权按国家有关规定确认，使用权属于现用地单位或个人；（二）一九八二年五月十四日至一九八六年十二月三十一日期间卖房及其他附着物的，由买方依法申请补办征地手续后，土地所有权属于国家，使用权属于现使用单位或个人。
按项核对办理规定
-/
def check_a790cf29f769_16 : Rule :=
  ⟨"农民或农村集体经济组织将集体土地上的建筑物、其他附着物依法出售给全民所有制单位、城市集体所有制单位及城镇非农业户口居民，其使用范围内的土地权属按下列规定确定：", .standard, ["一九八二年五月十四日以前卖房及其他附着物，其土地所有权按国家有关规定确认，使用权属于现用地单位或个人", "一九八二年五月十四日至一九八六年十二月三十一日期间卖房及其他附着物的，由买方依法申请补办征地手续后，土地所有权属于国家，使用权属于现使用单位或个人"]⟩
theorem rule_a790cf29f769_16 (i : Nat) (e : Evidence) :
    review check_a790cf29f769_16 i e = positive check_a790cf29f769_16.mode ↔
    e.scope check_a790cf29f769_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a790cf29f769_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a790cf29f769_16 i e
example : tests check_a790cf29f769_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十八条（节选）　国有土地使用权出租、转让发生争议的，按下列规定确定使用权：（一）土地使用权出租或随同地上建筑物、其他附着物出租的，使用权属于出租人；（二）土地使用权转让或随同地上建筑物、其他附着物转让（包括出售、交换、赠与、继承）的，使用权属于受让人；（三）以土地使用权进行联营、联建、入股，或者以其他形式转让土地使用权的，按法律规定和协议确定使用权。
按项核对办理规定
-/
def check_a790cf29f769_18 : Rule :=
  ⟨"国有土地使用权出租、转让发生争议的，按下列规定确定使用权：", .standard, ["土地使用权出租或随同地上建筑物、其他附着物出租的，使用权属于出租人", "土地使用权转让或随同地上建筑物、其他附着物转让（包括出售、交换、赠与、继承）的，使用权属于受让人", "以土地使用权进行联营、联建、入股，或者以其他形式转让土地使用权的，按法律规定和协议确定使用权"]⟩
theorem rule_a790cf29f769_18 (i : Nat) (e : Evidence) :
    review check_a790cf29f769_18 i e = positive check_a790cf29f769_18.mode ↔
    e.scope check_a790cf29f769_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a790cf29f769_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a790cf29f769_18 i e
example : tests check_a790cf29f769_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十一条（节选）　地方金融组织发生下列事项，应当向地方金融监督管理部门备案：（一）设立分支机构；（二）合并、分立；（三）变更名称、经营范围、营业区域、住所、注册资本；（四）变更法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员；（五）法律、法规规定应当备案的其他重大事项。
按项核对办理要求
-/
def check_1397b993d278_11 : Rule :=
  ⟨"地方金融组织发生下列事项，应当向地方金融监督管理部门备案：", .duty, ["设立分支机构", "合并、分立", "变更名称、经营范围、营业区域、住所、注册资本", "变更法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员", "法律、法规规定应当备案的其他重大事项"]⟩
theorem rule_1397b993d278_11 (i : Nat) (e : Evidence) :
    review check_1397b993d278_11 i e = positive check_1397b993d278_11.mode ↔
    e.scope check_1397b993d278_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1397b993d278_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1397b993d278_11 i e
example : tests check_1397b993d278_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十三条（节选）　地方金融组织的业务活动已经形成重大金融风险的，除采取本条例第二十六条规定的措施外，经省地方金融监督管理部门主要负责人批准，还可以采取下列风险处置措施：（一）责令暂停增设分支机构；（二）责令暂停部分业务；（三）限制资金运用的规模和方式；（四）法律、法规和国家规定可以采取的其他风险处置措施。
按项核对可选方式
-/
def check_1397b993d278_33 : Rule :=
  ⟨"地方金融组织的业务活动已经形成重大金融风险的，除采取本条例第二十六条规定的措施外，经省地方金融监督管理部门主要负责人批准，还可以采取下列风险处置措施：", .option, ["责令暂停增设分支机构", "责令暂停部分业务", "限制资金运用的规模和方式", "法律、法规和国家规定可以采取的其他风险处置措施"]⟩
theorem rule_1397b993d278_33 (i : Nat) (e : Evidence) :
    review check_1397b993d278_33 i e = positive check_1397b993d278_33.mode ↔
    e.scope check_1397b993d278_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1397b993d278_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1397b993d278_33 i e
example : tests check_1397b993d278_33 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第二十七条（节选）　因安全、环境保护、卫生、资源分布等原因需要独立选址的国家或者省重点建设项目，建设单位应当进行规划选址专题论证，编制规划选址专题论证报告，按照下列规定经城乡规划主管部门同意后，方可按照规定程序核发选址意见书：（一）建设项目位置在城市行政区域范围内的，需经省人民政府城乡规划主管部门同意；（二）建设项目位置在县行政区域范围内的，需经设区的市人民政府城乡规划主管部门同意。
按项核对办理要求
-/
def check_c6e0413dde15_27 : Rule :=
  ⟨"因安全、环境保护、卫生、资源分布等原因需要独立选址的国家或者省重点建设项目，建设单位应当进行规划选址专题论证，编制规划选址专题论证报告，按照下列规定经城乡规划主管部门同意后，方可按照规定程序核发选址意见书：", .duty, ["建设项目位置在城市行政区域范围内的，需经省人民政府城乡规划主管部门同意", "建设项目位置在县行政区域范围内的，需经设区的市人民政府城乡规划主管部门同意"]⟩
theorem rule_c6e0413dde15_27 (i : Nat) (e : Evidence) :
    review check_c6e0413dde15_27 i e = positive check_c6e0413dde15_27.mode ↔
    e.scope check_c6e0413dde15_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6e0413dde15_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6e0413dde15_27 i e
example : tests check_c6e0413dde15_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十二条（节选）　禁止任何单位或者个人下列行为：（一）擅自在城镇公共供水管网系统上取水；（二）擅自转供城镇公共供水或者将居民生活用水改作其他用水；（三）绕过结算水表接管取水；（四）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；（五）擅自安装、毁坏结算水表或者干扰结算水表正常计量；（六）法律、法规禁止的其他情形。
按项核对明列禁止
-/
def check_d8df6690cc69_42 : Rule :=
  ⟨"禁止任何单位或者个人下列行为：", .ban, ["擅自在城镇公共供水管网系统上取水", "擅自转供城镇公共供水或者将居民生活用水改作其他用水", "绕过结算水表接管取水", "拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印", "擅自安装、毁坏结算水表或者干扰结算水表正常计量", "法律、法规禁止的其他情形"]⟩
theorem rule_d8df6690cc69_42 (i : Nat) (e : Evidence) :
    review check_d8df6690cc69_42 i e = positive check_d8df6690cc69_42.mode ↔
    e.scope check_d8df6690cc69_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8df6690cc69_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d8df6690cc69_42 i e
example : tests check_d8df6690cc69_42 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第九条（节选）　下列耕地应当划入基本农田保护区：（一）县级以上人民政府确定的粮、棉、油、麻生产基地和名、特、优、稀、新农产品生产基地；（二）高产、稳产田和有良好水利条件与水土保持设施的耕地以及经过治理、改造和正在实施改造的中、低产田；（三）城市和独立工矿区蔬菜生产基地和拟建设的蔬菜基地；（四）农业教学、科研、农业技术推广试验示范用地和农作物良种繁育基地；（五）根据需要予以保护的耕地。
按项核对办理要求
-/
def check_65c0a827f5db_9 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区：", .duty, ["县级以上人民政府确定的粮、棉、油、麻生产基地和名、特、优、稀、新农产品生产基地", "高产、稳产田和有良好水利条件与水土保持设施的耕地以及经过治理、改造和正在实施改造的中、低产田", "城市和独立工矿区蔬菜生产基地和拟建设的蔬菜基地", "农业教学、科研、农业技术推广试验示范用地和农作物良种繁育基地", "根据需要予以保护的耕地"]⟩
theorem rule_65c0a827f5db_9 (i : Nat) (e : Evidence) :
    review check_65c0a827f5db_9 i e = positive check_65c0a827f5db_9.mode ↔
    e.scope check_65c0a827f5db_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c0a827f5db_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65c0a827f5db_9 i e
example : tests check_65c0a827f5db_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十五条（节选）　下列土地应当用于调整承包地或者承包给新增人口：（一）集体经济组织依法预留的机动地；（二）发包方依法收回的；（三）承包方依法自愿交回的；（四）通过依法开垦、复垦等方式增加的。
按项核对办理要求
-/
def check_f13257741bc5_25 : Rule :=
  ⟨"下列土地应当用于调整承包地或者承包给新增人口：", .duty, ["集体经济组织依法预留的机动地", "发包方依法收回的", "承包方依法自愿交回的", "通过依法开垦、复垦等方式增加的"]⟩
theorem rule_f13257741bc5_25 (i : Nat) (e : Evidence) :
    review check_f13257741bc5_25 i e = positive check_f13257741bc5_25.mode ↔
    e.scope check_f13257741bc5_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f13257741bc5_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f13257741bc5_25 i e
example : tests check_f13257741bc5_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十一条（节选）　农民专业合作社以其成员为主要服务对象，可以开展以下业务：（一）农业生产资料的购买、使用；（二）农产品的生产、销售、加工、运输、贮藏及其他相关服务；（三）农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等；（四）农业机械作业及维修服务；（五）与农业农村发展有关的劳务服务、托管业务；（六）与农业生产经营有关的技术、信息、设施建设运营等服务。
按项核对可选方式
-/
def check_df2309c455d7_11 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，可以开展以下业务：", .option, ["农业生产资料的购买、使用", "农产品的生产、销售、加工、运输、贮藏及其他相关服务", "农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等", "农业机械作业及维修服务", "与农业农村发展有关的劳务服务、托管业务", "与农业生产经营有关的技术、信息、设施建设运营等服务"]⟩
theorem rule_df2309c455d7_11 (i : Nat) (e : Evidence) :
    review check_df2309c455d7_11 i e = positive check_df2309c455d7_11.mode ↔
    e.scope check_df2309c455d7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df2309c455d7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df2309c455d7_11 i e
example : tests check_df2309c455d7_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第六条（节选）　县级以上人民政府有关部门按照以下规定履行国家通用语言文字使用的管理和监督职责:（一）教育部门负责学校及其他教育机构用语用字的管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容；（二）公务员主管部门负责国家机关工作人员普通话和规范汉字使用的管理和监督；（三）文化、广播影视、新闻出版、信息产业等部门负责广播、电影、电视、报刊、网络等媒体以及汉语文出版物、信息处理和信息技术产品中用语用字的管理和监督；（四）工商行政管理部门负责企业名称、商品名称以及广告中用语用字的管理和监督；（五）民政部门负责社会团体、民办非企业单位名称和地名中用语用字的管理和监督；（六）城市管理部门负责公共场所设施的用语用字的管理和监督；（七）劳动和社会保障部门负责将普通话和规范汉字使用纳入有关职业技能培训的基本内容；（八）质量技术监督部门负责产品标识、说明等用语用字的管理和监督；（九）卫生、体育、旅游、商业、金融、铁路、民航、交通、邮政、电信等负责本部门公共服务行业用语用字的管理和监督。
按项核对办理规定
-/
def check_b5b9dd7015e2_6 : Rule :=
  ⟨"县级以上人民政府有关部门按照以下规定履行国家通用语言文字使用的管理和监督职责:", .standard, ["教育部门负责学校及其他教育机构用语用字的管理和监督，将语言文字规范化纳入教育督导、检查、评估的内容", "公务员主管部门负责国家机关工作人员普通话和规范汉字使用的管理和监督", "文化、广播影视、新闻出版、信息产业等部门负责广播、电影、电视、报刊、网络等媒体以及汉语文出版物、信息处理和信息技术产品中用语用字的管理和监督", "工商行政管理部门负责企业名称、商品名称以及广告中用语用字的管理和监督", "民政部门负责社会团体、民办非企业单位名称和地名中用语用字的管理和监督", "城市管理部门负责公共场所设施的用语用字的管理和监督", "劳动和社会保障部门负责将普通话和规范汉字使用纳入有关职业技能培训的基本内容", "质量技术监督部门负责产品标识、说明等用语用字的管理和监督", "卫生、体育、旅游、商业、金融、铁路、民航、交通、邮政、电信等负责本部门公共服务行业用语用字的管理和监督"]⟩
theorem rule_b5b9dd7015e2_6 (i : Nat) (e : Evidence) :
    review check_b5b9dd7015e2_6 i e = positive check_b5b9dd7015e2_6.mode ↔
    e.scope check_b5b9dd7015e2_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5b9dd7015e2_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5b9dd7015e2_6 i e
example : tests check_b5b9dd7015e2_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十一条（节选）　下列用字应当以规范汉字为基本用字：（一）公文、公用印章、标牌、广告等用字；（二）汉语文出版物、汉语信息处理和信息技术产品用字；（三）影视屏幕用字；（四）商品名称、包装说明、商标标识使用说明用字；（五）地名、公共设施、企业事业组织名称用字；（六）执照、票据、报表、病历、处方、体检报告用字；（七）法律、法规规定的其他情形。
按项核对办理要求
-/
def check_b5b9dd7015e2_11 : Rule :=
  ⟨"下列用字应当以规范汉字为基本用字：", .duty, ["公文、公用印章、标牌、广告等用字", "汉语文出版物、汉语信息处理和信息技术产品用字", "影视屏幕用字", "商品名称、包装说明、商标标识使用说明用字", "地名、公共设施、企业事业组织名称用字", "执照、票据、报表、病历、处方、体检报告用字", "法律、法规规定的其他情形"]⟩
theorem rule_b5b9dd7015e2_11 (i : Nat) (e : Evidence) :
    review check_b5b9dd7015e2_11 i e = positive check_b5b9dd7015e2_11.mode ↔
    e.scope check_b5b9dd7015e2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5b9dd7015e2_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5b9dd7015e2_11 i e
example : tests check_b5b9dd7015e2_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当采取下列措施，推动标准创新：（一）按照国家和省有关规定建立并实施标准创新贡献奖励制度；（二）将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围；（三）鼓励企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标，作为评定专业技术资格的业绩成果。
按项核对办理要求
-/
def check_bf4738d333a2_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当采取下列措施，推动标准创新：", .duty, ["按照国家和省有关规定建立并实施标准创新贡献奖励制度", "将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围", "鼓励企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标，作为评定专业技术资格的业绩成果"]⟩
theorem rule_bf4738d333a2_32 (i : Nat) (e : Evidence) :
    review check_bf4738d333a2_32 i e = positive check_bf4738d333a2_32.mode ↔
    e.scope check_bf4738d333a2_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf4738d333a2_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf4738d333a2_32 i e
example : tests check_bf4738d333a2_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十九条（节选）　在山区、丘陵区、风沙区以及因生产建设活动扰动地表、损坏植被造成轻度以上水土流失的平原区，开办下列生产建设项目，生产建设单位应当编制水土保持方案，报县级以上人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施：（一）铁路、公路、机场、港口、码头、桥梁、通信、市政、水工程等基础设施项目；（二）电力、石油、天然气等能源设施项目；（三）矿产开采、房地产开发、农业开发、旅游开发等项目；（四）可能造成水土流失的其他生产建设项目。
按项核对办理要求
-/
def check_7613982e552a_19 : Rule :=
  ⟨"在山区、丘陵区、风沙区以及因生产建设活动扰动地表、损坏植被造成轻度以上水土流失的平原区，开办下列生产建设项目，生产建设单位应当编制水土保持方案，报县级以上人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施：", .duty, ["铁路、公路、机场、港口、码头、桥梁、通信、市政、水工程等基础设施项目", "电力、石油、天然气等能源设施项目", "矿产开采、房地产开发、农业开发、旅游开发等项目", "可能造成水土流失的其他生产建设项目"]⟩
theorem rule_7613982e552a_19 (i : Nat) (e : Evidence) :
    review check_7613982e552a_19 i e = positive check_7613982e552a_19.mode ↔
    e.scope check_7613982e552a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7613982e552a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7613982e552a_19 i e
example : tests check_7613982e552a_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十九条（节选）　建设项目的环境影响评价按照以下规定实行分类管理：（一）可能造成重大环境影响的，应当编制环境影响报告书，对产生的环境影响进行全面评价；（二）可能造成轻度环境影响的，应当编制环境影响报告表，对产生的环境影响进行分析或者专项评价；（三）对环境影响很小、不需要进行环境影响评价的，应当填报环境影响登记表。
按项核对办理规定
-/
def check_ae52862f7280_19 : Rule :=
  ⟨"建设项目的环境影响评价按照以下规定实行分类管理：", .standard, ["可能造成重大环境影响的，应当编制环境影响报告书，对产生的环境影响进行全面评价", "可能造成轻度环境影响的，应当编制环境影响报告表，对产生的环境影响进行分析或者专项评价", "对环境影响很小、不需要进行环境影响评价的，应当填报环境影响登记表"]⟩
theorem rule_ae52862f7280_19 (i : Nat) (e : Evidence) :
    review check_ae52862f7280_19 i e = positive check_ae52862f7280_19.mode ↔
    e.scope check_ae52862f7280_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae52862f7280_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae52862f7280_19 i e
example : tests check_ae52862f7280_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十六条（节选）　在拆迁范围内，除本项目外，任何单位和个人不得实施以下可能导致拆迁成本扩大或者影响项目建设的行为：（一）未经批准，新建、改建和扩建项目，新开发土地和建设房屋；（二）拆迁通知公告后，违反通知要求修建大棚、禽畜养殖场，新栽种多年生经济作物和林木。
按项核对明列禁止
-/
def check_b06286f3bb1d_16 : Rule :=
  ⟨"在拆迁范围内，除本项目外，任何单位和个人不得实施以下可能导致拆迁成本扩大或者影响项目建设的行为：", .ban, ["未经批准，新建、改建和扩建项目，新开发土地和建设房屋", "拆迁通知公告后，违反通知要求修建大棚、禽畜养殖场，新栽种多年生经济作物和林木"]⟩
theorem rule_b06286f3bb1d_16 (i : Nat) (e : Evidence) :
    review check_b06286f3bb1d_16 i e = positive check_b06286f3bb1d_16.mode ↔
    e.scope check_b06286f3bb1d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b06286f3bb1d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b06286f3bb1d_16 i e
example : tests check_b06286f3bb1d_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十一条（节选）　建设与航道有关的工程，依法需要进行航道通航条件影响评价的，建设单位应当按照下列规定报有审核权的交通运输主管部门审核：（一）国务院或者国务院有关部门批准、核准的建设项目，以及与国务院交通运输主管部门直接管理的航道有关的建设项目的航道通航条件影响评价，依法报国务院交通运输主管部门审核；（二）江淮干线航道（包括沙颍河、江淮沟通段、兆西河线、菜子湖线、合裕线、芜太运河）、淮河干线航道上的建设工程，以及其他规划四级以上航道上的永久性拦河闸坝、专用航道交叉口和跨越、穿越航道的桥梁、隧道、渡槽、地涵的建设工程，报省人民政府交通运输主管部门审核；（三）除本条第一项、第二项所列航道上的建设工程以外的其他需要进行航道通航条件影响评价的建设工程，报设区的市人民政府交通运输主管部门审核。
按项核对办理要求
-/
def check_b3248b2e4633_21 : Rule :=
  ⟨"建设与航道有关的工程，依法需要进行航道通航条件影响评价的，建设单位应当按照下列规定报有审核权的交通运输主管部门审核：", .duty, ["国务院或者国务院有关部门批准、核准的建设项目，以及与国务院交通运输主管部门直接管理的航道有关的建设项目的航道通航条件影响评价，依法报国务院交通运输主管部门审核", "江淮干线航道（包括沙颍河、江淮沟通段、兆西河线、菜子湖线、合裕线、芜太运河）、淮河干线航道上的建设工程，以及其他规划四级以上航道上的永久性拦河闸坝、专用航道交叉口和跨越、穿越航道的桥梁、隧道、渡槽、地涵的建设工程，报省人民政府交通运输主管部门审核", "除本条第一项、第二项所列航道上的建设工程以外的其他需要进行航道通航条件影响评价的建设工程，报设区的市人民政府交通运输主管部门审核"]⟩
theorem rule_b3248b2e4633_21 (i : Nat) (e : Evidence) :
    review check_b3248b2e4633_21 i e = positive check_b3248b2e4633_21.mode ↔
    e.scope check_b3248b2e4633_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3248b2e4633_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3248b2e4633_21 i e
example : tests check_b3248b2e4633_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第七条（节选）　防洪规划应当依据流域综合规划、区域综合规划，按照以下规定编制：（一）长江、淮河和其他跨省的江河、河段、湖泊防洪规划的编制、审批按《防洪法》第十条执行；（二）省确定的跨市的重要江河、河段、湖泊的防洪规划由省水行政主管部门会同有关部门和地区编制，报省人民政府批准，并报国务院水行政主管部门备案；（三）其他跨市的江河、河段、湖泊防洪规划，由有关市水行政主管部门会同有关部门和县（含不设区的市、区，下同）分别编制，经省水行政主管部门审查后，报省人民政府批准；（四）跨县的江河、河段、湖泊的防洪规划，由市水行政主管部门会同有关部门和县编制，报市人民政府批准，并报省水行政主管部门备案；（五）其他江河、河段、湖泊的防洪规划，由县水行政主管部门会同有关部门编制，报县人民政府批准，并报市水行政主管部门备案；（六）城市防洪规划，由城市人民政府组织水行政主管部门、建设部门和其他有关部门编制，按国务院规定审批后，纳入城市总体规划；（七）有防洪任务的镇的防洪规划，由县水行政主管部门会同有关部门编制，报县人民政府批准后，纳入镇总体规划。
按项核对办理要求
-/
def check_e15fc4cfeab0_7 : Rule :=
  ⟨"防洪规划应当依据流域综合规划、区域综合规划，按照以下规定编制：", .duty, ["长江、淮河和其他跨省的江河、河段、湖泊防洪规划的编制、审批按《防洪法》第十条执行", "省确定的跨市的重要江河、河段、湖泊的防洪规划由省水行政主管部门会同有关部门和地区编制，报省人民政府批准，并报国务院水行政主管部门备案", "其他跨市的江河、河段、湖泊防洪规划，由有关市水行政主管部门会同有关部门和县（含不设区的市、区，下同）分别编制，经省水行政主管部门审查后，报省人民政府批准", "跨县的江河、河段、湖泊的防洪规划，由市水行政主管部门会同有关部门和县编制，报市人民政府批准，并报省水行政主管部门备案", "其他江河、河段、湖泊的防洪规划，由县水行政主管部门会同有关部门编制，报县人民政府批准，并报市水行政主管部门备案", "城市防洪规划，由城市人民政府组织水行政主管部门、建设部门和其他有关部门编制，按国务院规定审批后，纳入城市总体规划", "有防洪任务的镇的防洪规划，由县水行政主管部门会同有关部门编制，报县人民政府批准后，纳入镇总体规划"]⟩
theorem rule_e15fc4cfeab0_7 (i : Nat) (e : Evidence) :
    review check_e15fc4cfeab0_7 i e = positive check_e15fc4cfeab0_7.mode ↔
    e.scope check_e15fc4cfeab0_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e15fc4cfeab0_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e15fc4cfeab0_7 i e
example : tests check_e15fc4cfeab0_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十条（节选）　规划治导线按照以下规定拟定：（一）长江、淮河和其他跨省江河、河段的规划治导线的拟定和批准，按《防洪法》第十九条的规定执行；（二）省确定的跨市的重要江河、河段规划治导线，由省水行政主管部门拟定，报省人民政府批准；（三）其他跨市的江河、河段规划治导线，由有关市水行政主管部门分别拟定，经省水行政主管部门审查后，报省人民政府批准；（四）跨县的江河、河段规划治导线，由市水行政主管部门拟定，报市人民政府批准；（五）其他江河、河段规划治导线由县人民政府水行政主管部门拟定，报县人民政府批准。
按项核对办理规定
-/
def check_e15fc4cfeab0_10 : Rule :=
  ⟨"规划治导线按照以下规定拟定：", .standard, ["长江、淮河和其他跨省江河、河段的规划治导线的拟定和批准，按《防洪法》第十九条的规定执行", "省确定的跨市的重要江河、河段规划治导线，由省水行政主管部门拟定，报省人民政府批准", "其他跨市的江河、河段规划治导线，由有关市水行政主管部门分别拟定，经省水行政主管部门审查后，报省人民政府批准", "跨县的江河、河段规划治导线，由市水行政主管部门拟定，报市人民政府批准", "其他江河、河段规划治导线由县人民政府水行政主管部门拟定，报县人民政府批准"]⟩
theorem rule_e15fc4cfeab0_10 (i : Nat) (e : Evidence) :
    review check_e15fc4cfeab0_10 i e = positive check_e15fc4cfeab0_10.mode ↔
    e.scope check_e15fc4cfeab0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e15fc4cfeab0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e15fc4cfeab0_10 i e
example : tests check_e15fc4cfeab0_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十六条（节选）　县级以上地方人民政府应当每年向本级人民代表大会常务委员会作以下报告：（一）本级人民政府预算执行和其他财政收支情况的审计工作报告以及上年度审计工作报告中提出的重大问题的整改情况；（二）已经实施的对本级各部门财政收支、财务收支效益审计的工作报告。
按项核对办理要求
-/
def check_21f3867fc71d_16 : Rule :=
  ⟨"县级以上地方人民政府应当每年向本级人民代表大会常务委员会作以下报告：", .duty, ["本级人民政府预算执行和其他财政收支情况的审计工作报告以及上年度审计工作报告中提出的重大问题的整改情况", "已经实施的对本级各部门财政收支、财务收支效益审计的工作报告"]⟩
theorem rule_21f3867fc71d_16 (i : Nat) (e : Evidence) :
    review check_21f3867fc71d_16 i e = positive check_21f3867fc71d_16.mode ↔
    e.scope check_21f3867fc71d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21f3867fc71d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21f3867fc71d_16 i e
example : tests check_21f3867fc71d_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十五条（节选）　下列建设工程必须实行监理：（一）国家重点建设工程；（二）大中型公用事业工程；（三）成片开发建设的住宅小区工程；（四）利用外国政府或者国际组织贷款、援助资金的工程；（五）国家规定必须实行监理的其他工程。
按项核对办理要求
-/
def check_7e4076edc1b0_45 : Rule :=
  ⟨"下列建设工程必须实行监理：", .duty, ["国家重点建设工程", "大中型公用事业工程", "成片开发建设的住宅小区工程", "利用外国政府或者国际组织贷款、援助资金的工程", "国家规定必须实行监理的其他工程"]⟩
theorem rule_7e4076edc1b0_45 (i : Nat) (e : Evidence) :
    review check_7e4076edc1b0_45 i e = positive check_7e4076edc1b0_45.mode ↔
    e.scope check_7e4076edc1b0_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e4076edc1b0_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7e4076edc1b0_45 i e
example : tests check_7e4076edc1b0_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十九条（节选）　工程完工后，应当按照下列规定进行竣工结算：（一）承包方应当客观、真实地编制竣工结算文件，并按合同约定的期限提交竣工结算文件；（二）发包方应当对竣工结算文件进行审核，并在合同约定期限内向承包方提出审核意见，逾期未答复的，按合同约定视为认可竣工结算文件；（三）承包方对发包方提出的竣工结算审核意见有异议的，可以向工程造价管理机构或者行业协会申请调解，也可以依法申请仲裁或者向人民法院提起诉讼。
按项核对办理要求
-/
def check_49976b2cb930_19 : Rule :=
  ⟨"工程完工后，应当按照下列规定进行竣工结算：", .duty, ["承包方应当客观、真实地编制竣工结算文件，并按合同约定的期限提交竣工结算文件", "发包方应当对竣工结算文件进行审核，并在合同约定期限内向承包方提出审核意见，逾期未答复的，按合同约定视为认可竣工结算文件", "承包方对发包方提出的竣工结算审核意见有异议的，可以向工程造价管理机构或者行业协会申请调解，也可以依法申请仲裁或者向人民法院提起诉讼"]⟩
theorem rule_49976b2cb930_19 (i : Nat) (e : Evidence) :
    review check_49976b2cb930_19 i e = positive check_49976b2cb930_19.mode ↔
    e.scope check_49976b2cb930_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_49976b2cb930_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_49976b2cb930_19 i e
example : tests check_49976b2cb930_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第三条（节选）　实施教育督导应当坚持党的领导，落实立德树人根本任务，并坚持以下原则：（一）以提高教育教学质量为中心；（二）遵循教育规律；（三）遵守教育法律、法规、规章和国家教育方针、政策的规定；（四）对政府的督导与对学校的督导并重，监督与指导并重；（五）实事求是、客观公正。
按项核对办理要求
-/
def check_96c7bb66ac1e_3 : Rule :=
  ⟨"实施教育督导应当坚持党的领导，落实立德树人根本任务，并坚持以下原则：", .duty, ["以提高教育教学质量为中心", "遵循教育规律", "遵守教育法律、法规、规章和国家教育方针、政策的规定", "对政府的督导与对学校的督导并重，监督与指导并重", "实事求是、客观公正"]⟩
theorem rule_96c7bb66ac1e_3 (i : Nat) (e : Evidence) :
    review check_96c7bb66ac1e_3 i e = positive check_96c7bb66ac1e_3.mode ↔
    e.scope check_96c7bb66ac1e_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96c7bb66ac1e_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_96c7bb66ac1e_3 i e
example : tests check_96c7bb66ac1e_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十三条（节选）　鼓励和支持社会组织、社会工作者开展下列未成年人保护相关专业服务：（一）科学普及服务；（二）家庭教育指导服务；（三）职业技能培训服务；（四）心理辅导、康复救助、监护及收养评估等服务；（五）其他有利于未成年人身心健康的专业服务。
按项核对政策支持
-/
def check_c64f875be52e_33 : Rule :=
  ⟨"鼓励和支持社会组织、社会工作者开展下列未成年人保护相关专业服务：", .support, ["科学普及服务", "家庭教育指导服务", "职业技能培训服务", "心理辅导、康复救助、监护及收养评估等服务", "其他有利于未成年人身心健康的专业服务"]⟩
theorem rule_c64f875be52e_33 (i : Nat) (e : Evidence) :
    review check_c64f875be52e_33 i e = positive check_c64f875be52e_33.mode ↔
    e.scope check_c64f875be52e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c64f875be52e_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c64f875be52e_33 i e
example : tests check_c64f875be52e_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第三十二条（节选）　林权争议处理申请符合下列规定的，林权争议处理机构应当予以受理：（一）申请人与争议有直接利害关系；（二）有明确的被申请人；（三）有具体的请求和事实、理由；（四）属于林权争议处理机构的受理范围。
按项核对办理要求
-/
def check_bad1e7055965_32 : Rule :=
  ⟨"林权争议处理申请符合下列规定的，林权争议处理机构应当予以受理：", .duty, ["申请人与争议有直接利害关系", "有明确的被申请人", "有具体的请求和事实、理由", "属于林权争议处理机构的受理范围"]⟩
theorem rule_bad1e7055965_32 (i : Nat) (e : Evidence) :
    review check_bad1e7055965_32 i e = positive check_bad1e7055965_32.mode ↔
    e.scope check_bad1e7055965_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bad1e7055965_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bad1e7055965_32 i e
example : tests check_bad1e7055965_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第九条（节选）　鼓励和支持符合条件的个人作为法律援助志愿者，依法提供下列志愿服务：（一）法律咨询、代拟法律文书等法律援助服务；（二）外语、少数民族语言翻译等相关服务；（三）盲文、手语翻译等无障碍服务；（四）心理疏导等相关服务；（五）参与法律援助的宣传、培训、理论研究等工作。
按项核对政策支持
-/
def check_fedb2f4f837a_9 : Rule :=
  ⟨"鼓励和支持符合条件的个人作为法律援助志愿者，依法提供下列志愿服务：", .support, ["法律咨询、代拟法律文书等法律援助服务", "外语、少数民族语言翻译等相关服务", "盲文、手语翻译等无障碍服务", "心理疏导等相关服务", "参与法律援助的宣传、培训、理论研究等工作"]⟩
theorem rule_fedb2f4f837a_9 (i : Nat) (e : Evidence) :
    review check_fedb2f4f837a_9 i e = positive check_fedb2f4f837a_9.mode ↔
    e.scope check_fedb2f4f837a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fedb2f4f837a_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fedb2f4f837a_9 i e
example : tests check_fedb2f4f837a_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十二条（节选）　消费者享有下列监督权利：（一）对经营者的侵权行为，向有关行政部门投诉、举报，或者如实向大众传播媒介反映；（二）对行业协会制定或者经营者约定的规则中不利于消费者合法权益保护的内容，提出修改意见和建议；（三）对消费者权益保护委员会和其他消费者组织的工作，提出意见和建议；（四）对国家机关保护消费者合法权益的工作，提出批评、建议；（五）对国家机关及其工作人员在保护消费者合法权益工作中的违法、失职行为，进行检举、控告；（六）法律、法规、规章规定的其他监督权利。
按项核对权利行使
-/
def check_eb3019d1c5c5_12 : Rule :=
  ⟨"消费者享有下列监督权利：", .right, ["对经营者的侵权行为，向有关行政部门投诉、举报，或者如实向大众传播媒介反映", "对行业协会制定或者经营者约定的规则中不利于消费者合法权益保护的内容，提出修改意见和建议", "对消费者权益保护委员会和其他消费者组织的工作，提出意见和建议", "对国家机关保护消费者合法权益的工作，提出批评、建议", "对国家机关及其工作人员在保护消费者合法权益工作中的违法、失职行为，进行检举、控告", "法律、法规、规章规定的其他监督权利"]⟩
theorem rule_eb3019d1c5c5_12 (i : Nat) (e : Evidence) :
    review check_eb3019d1c5c5_12 i e = positive check_eb3019d1c5c5_12.mode ↔
    e.scope check_eb3019d1c5c5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb3019d1c5c5_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb3019d1c5c5_12 i e
example : tests check_eb3019d1c5c5_12 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十四条（节选）　业主大会议事规则应当就以下事项作出约定：（一）业主大会的议事方式；（二）业主大会的表决程序；（三）业主委员会的组成和成员任期；（四）业主大会、业主委员会定期会议召开的时间或者次数；（五）其他有关事项。
按项核对办理要求
-/
def check_4e5abe519af4_34 : Rule :=
  ⟨"业主大会议事规则应当就以下事项作出约定：", .duty, ["业主大会的议事方式", "业主大会的表决程序", "业主委员会的组成和成员任期", "业主大会、业主委员会定期会议召开的时间或者次数", "其他有关事项"]⟩
theorem rule_4e5abe519af4_34 (i : Nat) (e : Evidence) :
    review check_4e5abe519af4_34 i e = positive check_4e5abe519af4_34.mode ↔
    e.scope check_4e5abe519af4_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e5abe519af4_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4e5abe519af4_34 i e
example : tests check_4e5abe519af4_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六十五条（节选）　物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业服务区域，并按照法律、法规规定和合同约定，向业主委员会移交下列资料和财物：（一）本条例第五十一条规定的资料；（二）物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案；（三）物业服务用房和物业共用部位、共用设施设备；（四）清算预收、代收的有关费用及相关账册、票据；（五）由前期物业管理开办费购买的物业办公设备等固定资产；（六）物业费中单列的未使用完的资金；（七）法律、法规规定的应当移交的其他事项。
按项核对办理要求
-/
def check_4e5abe519af4_65 : Rule :=
  ⟨"物业服务合同终止的，原物业服务企业应当在约定期限或者合理期限内退出物业服务区域，并按照法律、法规规定和合同约定，向业主委员会移交下列资料和财物：", .duty, ["本条例第五十一条规定的资料", "物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案", "物业服务用房和物业共用部位、共用设施设备", "清算预收、代收的有关费用及相关账册、票据", "由前期物业管理开办费购买的物业办公设备等固定资产", "物业费中单列的未使用完的资金", "法律、法规规定的应当移交的其他事项"]⟩
theorem rule_4e5abe519af4_65 (i : Nat) (e : Evidence) :
    review check_4e5abe519af4_65 i e = positive check_4e5abe519af4_65.mode ↔
    e.scope check_4e5abe519af4_65.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e5abe519af4_65 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4e5abe519af4_65 i e
example : tests check_4e5abe519af4_65 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十六条（节选）　特种行业的从业人员在经营活动中，应当验视下列物品，登记相关物品信息：（一）交易物品或者承揽物品的名称、数量、规格和新旧程度等；（二）生产性废旧金属的来源证明；（三）旧机动车的品牌、车型、颜色、牌照号码、发动机号码和车架号码等；（四）旧移动电话、旧电脑的品牌、型号、颜色和串号等。
按项核对办理要求
-/
def check_87282fd196db_16 : Rule :=
  ⟨"特种行业的从业人员在经营活动中，应当验视下列物品，登记相关物品信息：", .duty, ["交易物品或者承揽物品的名称、数量、规格和新旧程度等", "生产性废旧金属的来源证明", "旧机动车的品牌、车型、颜色、牌照号码、发动机号码和车架号码等", "旧移动电话、旧电脑的品牌、型号、颜色和串号等"]⟩
theorem rule_87282fd196db_16 (i : Nat) (e : Evidence) :
    review check_87282fd196db_16 i e = positive check_87282fd196db_16.mode ↔
    e.scope check_87282fd196db_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87282fd196db_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87282fd196db_16 i e
example : tests check_87282fd196db_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十条（节选）　窃电量按照下列方法确定：（一）在供电企业的供电设施或者其他用户的用电设施上擅自接线用电的，所窃电量按照私接设备额定容量（千伏安视同千瓦）乘以实际窃电时间计算确定；（二）以其他方式窃电的，所窃电量按照计费电能表标定电流值（对装有限流器的，按照限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃电时间计算确定。
按项核对办理规定
-/
def check_d623e5a040e0_30 : Rule :=
  ⟨"窃电量按照下列方法确定：", .standard, ["在供电企业的供电设施或者其他用户的用电设施上擅自接线用电的，所窃电量按照私接设备额定容量（千伏安视同千瓦）乘以实际窃电时间计算确定", "以其他方式窃电的，所窃电量按照计费电能表标定电流值（对装有限流器的，按照限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃电时间计算确定"]⟩
theorem rule_d623e5a040e0_30 (i : Nat) (e : Evidence) :
    review check_d623e5a040e0_30 i e = positive check_d623e5a040e0_30.mode ↔
    e.scope check_d623e5a040e0_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d623e5a040e0_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d623e5a040e0_30 i e
example : tests check_d623e5a040e0_30 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十条（节选）　保护责任人按照下列规定确定：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人或者使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专人负责保护管理。
按项核对办理规定
-/
def check_e62c607305a7_20 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人或者使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专人负责保护管理"]⟩
theorem rule_e62c607305a7_20 (i : Nat) (e : Evidence) :
    review check_e62c607305a7_20 i e = positive check_e62c607305a7_20.mode ↔
    e.scope check_e62c607305a7_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e62c607305a7_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e62c607305a7_20 i e
example : tests check_e62c607305a7_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十二条（节选）　县级以上人民政府应当结合本地绿色建筑发展实际，统筹安排资金，重点用于下列工作：（一）绿色建筑技术、产品的研究开发与推广；（二）绿色建筑相关标准制定；（三）绿色建筑评价标识、合同能源管理、可再生能源建筑应用、超低能耗建筑、装配式建筑、既有民用建筑改造等项目示范和区域示范；（四）绿色建筑政策法规、技术标准等培训和公共信息服务；（五）绿色建筑发展宣传。
按项核对办理要求
-/
def check_f0a440e9a47d_32 : Rule :=
  ⟨"县级以上人民政府应当结合本地绿色建筑发展实际，统筹安排资金，重点用于下列工作：", .duty, ["绿色建筑技术、产品的研究开发与推广", "绿色建筑相关标准制定", "绿色建筑评价标识、合同能源管理、可再生能源建筑应用、超低能耗建筑、装配式建筑、既有民用建筑改造等项目示范和区域示范", "绿色建筑政策法规、技术标准等培训和公共信息服务", "绿色建筑发展宣传"]⟩
theorem rule_f0a440e9a47d_32 (i : Nat) (e : Evidence) :
    review check_f0a440e9a47d_32 i e = positive check_f0a440e9a47d_32.mode ↔
    e.scope check_f0a440e9a47d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0a440e9a47d_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0a440e9a47d_32 i e
example : tests check_f0a440e9a47d_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十二条（节选）　禁止经销下列计量器具：（一）国家明令禁止使用的；（二）无合格印、证和制造计量器具许可证标志及编号、生产厂厂名、厂址的；（三）使用残次计量器具零配件组装和修理的计量器具；（四）第三十一条规定应当报检而未报检或者经检定不合格的；（五）其他以欺骗消费者为目的的。
按项核对明列禁止
-/
def check_e8ba5ef856ed_32 : Rule :=
  ⟨"禁止经销下列计量器具：", .ban, ["国家明令禁止使用的", "无合格印、证和制造计量器具许可证标志及编号、生产厂厂名、厂址的", "使用残次计量器具零配件组装和修理的计量器具", "第三十一条规定应当报检而未报检或者经检定不合格的", "其他以欺骗消费者为目的的"]⟩
theorem rule_e8ba5ef856ed_32 (i : Nat) (e : Evidence) :
    review check_e8ba5ef856ed_32 i e = positive check_e8ba5ef856ed_32.mode ↔
    e.scope check_e8ba5ef856ed_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e8ba5ef856ed_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e8ba5ef856ed_32 i e
example : tests check_e8ba5ef856ed_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十四条（节选）　财政部门应当按照注重预防和规范管理的原则，对下列事项进行监督检查：（一）本部门内部各业务管理机构和派出机构履行财政管理职责；（二）本部门及其所属单位预算、财务与资产管理；（三）本部门内部控制情况；（四）其他需要监督检查的事项。
按项核对办理要求
-/
def check_76ddd516d4d6_14 : Rule :=
  ⟨"财政部门应当按照注重预防和规范管理的原则，对下列事项进行监督检查：", .duty, ["本部门内部各业务管理机构和派出机构履行财政管理职责", "本部门及其所属单位预算、财务与资产管理", "本部门内部控制情况", "其他需要监督检查的事项"]⟩
theorem rule_76ddd516d4d6_14 (i : Nat) (e : Evidence) :
    review check_76ddd516d4d6_14 i e = positive check_76ddd516d4d6_14.mode ↔
    e.scope check_76ddd516d4d6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76ddd516d4d6_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76ddd516d4d6_14 i e
example : tests check_76ddd516d4d6_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十条（节选）　班线客运的经营期限按照下列规定执行：（一）高速公路的班线客运经营期限为六年；（二）其他道路的省际班线客运经营期限为五年，省内客运班线经营期限为四年。
按项核对办理规定
-/
def check_36842c2a0965_10 : Rule :=
  ⟨"班线客运的经营期限按照下列规定执行：", .standard, ["高速公路的班线客运经营期限为六年", "其他道路的省际班线客运经营期限为五年，省内客运班线经营期限为四年"]⟩
theorem rule_36842c2a0965_10 (i : Nat) (e : Evidence) :
    review check_36842c2a0965_10 i e = positive check_36842c2a0965_10.mode ↔
    e.scope check_36842c2a0965_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36842c2a0965_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36842c2a0965_10 i e
example : tests check_36842c2a0965_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织通过下列方式，参与非物质文化遗产的传承与传播：（一）设立非物质文化遗产展示和传承场所，展示和传承代表性项目；（二）将其持有的非物质文化遗产实物和资料捐赠或者委托给政府设立的公共文化机构收藏、保管、展出；（三）捐赠或者设立基金会，资助非物质文化遗产的传承与传播。
按项核对政策支持
-/
def check_68013b865e6c_27 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式，参与非物质文化遗产的传承与传播：", .support, ["设立非物质文化遗产展示和传承场所，展示和传承代表性项目", "将其持有的非物质文化遗产实物和资料捐赠或者委托给政府设立的公共文化机构收藏、保管、展出", "捐赠或者设立基金会，资助非物质文化遗产的传承与传播"]⟩
theorem rule_68013b865e6c_27 (i : Nat) (e : Evidence) :
    review check_68013b865e6c_27 i e = positive check_68013b865e6c_27.mode ↔
    e.scope check_68013b865e6c_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68013b865e6c_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68013b865e6c_27 i e
example : tests check_68013b865e6c_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第十七条（节选）　对预算草案及其报告、预算执行情况的报告审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合预算法及本条例的规定；（三）预算安排是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行；（四）重点支出和重大投资项目的预算安排是否适当；（五）预算的编制是否完整、细化；（六）对下级人民政府的转移性支出预算是否规范、适当；（七）预算安排举借的债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源；（八）预算收支平衡情况；（九）预算绩效目标的编制、完成情况；（十）编制程序的合法性、合理性；（十一）为实现预算拟采取的措施是否合法、可行；（十二）需要审查的其他内容。
按项核对审议与决定事项
-/
def check_b59635758246_17 : Rule :=
  ⟨"对预算草案及其报告、预算执行情况的报告审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合预算法及本条例的规定", "预算安排是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行", "重点支出和重大投资项目的预算安排是否适当", "预算的编制是否完整、细化", "对下级人民政府的转移性支出预算是否规范、适当", "预算安排举借的债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源", "预算收支平衡情况", "预算绩效目标的编制、完成情况", "编制程序的合法性、合理性", "为实现预算拟采取的措施是否合法、可行", "需要审查的其他内容"]⟩
theorem rule_b59635758246_17 (i : Nat) (e : Evidence) :
    review check_b59635758246_17 i e = positive check_b59635758246_17.mode ↔
    e.scope check_b59635758246_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b59635758246_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b59635758246_17 i e
example : tests check_b59635758246_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四十二条（节选）　对本级决算草案，主要审查以下内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）结转资金的使用情况；（四）资金结余情况；（五）本级预算调整及执行情况；（六）上级转移支付资金的安排和使用情况、对下级转移支付情况；（七）经批准的地方政府债券发行规模、期限结构、规定用途和偿还情况；（八）本级预算周转金规模和使用情况；（九）本级预备费使用情况；（十）超收收入安排使用情况，预算稳定调节基金的规模和使用情况；（十一）本级人民代表大会批准的预算决议落实情况；（十二）部门决算编制及预决算衔接情况；（十三）项目资金支出台账制度建立和执行情况；（十四）其他与决算有关的重要情况。
按项核对审议与决定事项
-/
def check_b59635758246_42 : Rule :=
  ⟨"对本级决算草案，主要审查以下内容：", .agenda, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "本级预算调整及执行情况", "上级转移支付资金的安排和使用情况、对下级转移支付情况", "经批准的地方政府债券发行规模、期限结构、规定用途和偿还情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排使用情况，预算稳定调节基金的规模和使用情况", "本级人民代表大会批准的预算决议落实情况", "部门决算编制及预决算衔接情况", "项目资金支出台账制度建立和执行情况", "其他与决算有关的重要情况"]⟩
theorem rule_b59635758246_42 (i : Nat) (e : Evidence) :
    review check_b59635758246_42 i e = positive check_b59635758246_42.mode ↔
    e.scope check_b59635758246_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b59635758246_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b59635758246_42 i e
example : tests check_b59635758246_42 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
