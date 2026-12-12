import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十四条（节选）　以市场采购贸易方式委托出口货物的，可以由市场采购贸易经营者或者出口委托方收结汇。
条件授权分支核对
-/
def check_f257573178d3_24 : Rule := ⟨"以市场采购贸易方式委托出口货物的", .caseFact, "", .permission, "由市场采购贸易经营者或者出口委托方收结汇"⟩
theorem rule_f257573178d3_24 (e : Evidence) :
    favorable (review check_f257573178d3_24 e) ↔ supported check_f257573178d3_24 e :=
  review_iff check_f257573178d3_24 e
example : tests check_f257573178d3_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十九条（节选）　有关单位在评定专业技术职称时，可以将专利发明人、设计人的相关专利作为评定依据之一。
当时授权分支核对
-/
def check_22d3c53fcb99_19 : Rule := ⟨"有关单位在评定专业技术职称时", .atEvent, "", .permission, "将专利发明人、设计人的相关专利作为评定依据之一"⟩
theorem rule_22d3c53fcb99_19 (e : Evidence) :
    favorable (review check_22d3c53fcb99_19 e) ↔ supported check_22d3c53fcb99_19 e :=
  review_iff check_22d3c53fcb99_19 e
example : tests check_22d3c53fcb99_19 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十六条（节选）　代表在参加代表主题活动、列席省人民代表大会常务委员会会议期间参加代表座谈会等活动时，以口头发言方式提出建议、批评和意见的，省人民代表大会常务委员会代表工作机构可以协助代表形成符合规范要求的闭会期间建议、批评和意见。
条件授权分支核对
-/
def check_79caa0aa885c_16 : Rule := ⟨"代表在参加代表主题活动、列席省人民代表大会常务委员会会议期间参加代表座谈会等活动时，以口头发言方式提出建议、批评和意见的", .caseFact, "省人民代表大会常务委员会代表工作机构", .permission, "协助代表形成符合规范要求的闭会期间建议、批评和意见"⟩
theorem rule_79caa0aa885c_16 (e : Evidence) :
    favorable (review check_79caa0aa885c_16 e) ↔ supported check_79caa0aa885c_16 e :=
  review_iff check_79caa0aa885c_16 e
example : tests check_79caa0aa885c_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十一条（节选）　常务委员会会议审议议案和有关报告时，省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院应当派有关负责人员到各分组会议和联组会议现场，听取意见，回答询问。
当时履责分支核对
-/
def check_47248d851c8c_31 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院", .duty, "派有关负责人员到各分组会议和联组会议现场，听取意见，回答询问"⟩
theorem rule_47248d851c8c_31 (e : Evidence) :
    favorable (review check_47248d851c8c_31 e) ↔ supported check_47248d851c8c_31 e :=
  review_iff check_47248d851c8c_31 e
example : tests check_47248d851c8c_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十八条（节选）　县级以上人民政府及有关部门对银行业金融机构和地方金融组织开展综合考核评价或者给予奖励支持的，应当将普惠金融创新及实施成效、为制造业中小微企业提供中长期资金支持情况等作为重要指标，在有关考核评价或者奖励中通过加大权重等方式予以激励。
条件履责分支核对
-/
def check_11feac31dc92_38 : Rule := ⟨"县级以上人民政府及有关部门对银行业金融机构和地方金融组织开展综合考核评价或者给予奖励支持的", .caseFact, "", .duty, "将普惠金融创新及实施成效、为制造业中小微企业提供中长期资金支持情况等作为重要指标，在有关考核评价或者奖励中通过加大权重等方式予以激励"⟩
theorem rule_11feac31dc92_38 (e : Evidence) :
    favorable (review check_11feac31dc92_38 e) ↔ supported check_11feac31dc92_38 e :=
  review_iff check_11feac31dc92_38 e
example : tests check_11feac31dc92_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十二条（节选）　研究开发机构、高等院校等事业单位及其所属具有独立法人资格的单位负责人，是职务科技成果主要完成人或者对职务科技成果转化做出直接重要贡献的，可以按照有关规定获取奖励和报酬。
条件授权分支核对
-/
def check_5ba7229fe39b_42 : Rule := ⟨"研究开发机构、高等院校等事业单位及其所属具有独立法人资格的单位负责人，是职务科技成果主要完成人或者对职务科技成果转化做出直接重要贡献的", .caseFact, "", .permission, "按照有关规定获取奖励和报酬"⟩
theorem rule_5ba7229fe39b_42 (e : Evidence) :
    favorable (review check_5ba7229fe39b_42 e) ↔ supported check_5ba7229fe39b_42 e :=
  review_iff check_5ba7229fe39b_42 e
example : tests check_5ba7229fe39b_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十二条（节选）　公共数据主管部门、公共管理和服务机构在处理公共数据过程中，因数据汇聚、关联分析等原因，可能产生涉密、敏感数据的，应当进行安全评估，并根据评估意见采取相应的安全措施。
条件履责分支核对
-/
def check_45e0a4ea979f_42 : Rule := ⟨"公共数据主管部门、公共管理和服务机构在处理公共数据过程中，因数据汇聚、关联分析等原因，可能产生涉密、敏感数据的", .caseFact, "", .duty, "进行安全评估，并根据评估意见采取相应的安全措施"⟩
theorem rule_45e0a4ea979f_42 (e : Evidence) :
    favorable (review check_45e0a4ea979f_42 e) ↔ supported check_45e0a4ea979f_42 e :=
  review_iff check_45e0a4ea979f_42 e
example : tests check_45e0a4ea979f_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十三条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_32640ccc1c9a_13 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_32640ccc1c9a_13 (e : Evidence) :
    favorable (review check_32640ccc1c9a_13 e) ↔ supported check_32640ccc1c9a_13 e :=
  review_iff check_32640ccc1c9a_13 e
example : tests check_32640ccc1c9a_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十八条（节选）　法律服务人员开展公共法律服务工作，需要依法调查核实有关情况的，有关部门、单位应当予以支持和配合。
条件履责分支核对
-/
def check_27f7e175cdb4_38 : Rule := ⟨"法律服务人员开展公共法律服务工作，需要依法调查核实有关情况的", .caseFact, "有关部门、单位", .duty, "予以支持和配合"⟩
theorem rule_27f7e175cdb4_38 (e : Evidence) :
    favorable (review check_27f7e175cdb4_38 e) ↔ supported check_27f7e175cdb4_38 e :=
  review_iff check_27f7e175cdb4_38 e
example : tests check_27f7e175cdb4_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十六条（节选）　对军人军属申请法律援助的，法律援助机构应当及时受理，简化程序，优先提供法律援助。
条件履责分支核对
-/
def check_bf0e4d708f81_26 : Rule := ⟨"对军人军属申请法律援助的", .caseFact, "法律援助机构", .duty, "及时受理，简化程序，优先提供法律援助"⟩
theorem rule_bf0e4d708f81_26 (e : Evidence) :
    favorable (review check_bf0e4d708f81_26 e) ↔ supported check_bf0e4d708f81_26 e :=
  review_iff check_bf0e4d708f81_26 e
example : tests check_bf0e4d708f81_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十九条（节选）　当事人对专门性问题申请鉴定，经仲裁庭同意的，应当协商确定鉴定机构进行鉴定；
条件履责分支核对
-/
def check_ab03911eb670_29 : Rule := ⟨"当事人对专门性问题申请鉴定，经仲裁庭同意的", .caseFact, "", .duty, "协商确定鉴定机构进行鉴定"⟩
theorem rule_ab03911eb670_29 (e : Evidence) :
    favorable (review check_ab03911eb670_29 e) ↔ supported check_ab03911eb670_29 e :=
  review_iff check_ab03911eb670_29 e
example : tests check_ab03911eb670_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四十二条（节选）　劳动人事争议仲裁委员会对发生法律效力的仲裁裁决书、调解书，发现当事人或者其他仲裁参加人在仲裁活动中存在串通、伪造证据或者虚构劳动人事关系等行为，致使仲裁庭作出错误裁决、调解的，应当撤销仲裁裁决书、仲裁调解书。
条件履责分支核对
-/
def check_ab03911eb670_42 : Rule := ⟨"劳动人事争议仲裁委员会对发生法律效力的仲裁裁决书、调解书，发现当事人或者其他仲裁参加人在仲裁活动中存在串通、伪造证据或者虚构劳动人事关系等行为，致使仲裁庭作出错误裁决、调解的", .caseFact, "", .duty, "撤销仲裁裁决书、仲裁调解书"⟩
theorem rule_ab03911eb670_42 (e : Evidence) :
    favorable (review check_ab03911eb670_42 e) ↔ supported check_ab03911eb670_42 e :=
  review_iff check_ab03911eb670_42 e
example : tests check_ab03911eb670_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第八条（节选）　在县（市、区）、乡（镇）人民代表大会代表选举期间，华侨在中国境内的，可以在原户籍所在地或者出国前居住地进行选民登记，依法参加选举。
条件授权分支核对
-/
def check_eeb3a9097f59_8 : Rule := ⟨"在县（市、区）、乡（镇）人民代表大会代表选举期间，华侨在中国境内的", .caseFact, "", .permission, "在原户籍所在地或者出国前居住地进行选民登记，依法参加选举"⟩
theorem rule_eeb3a9097f59_8 (e : Evidence) :
    favorable (review check_eeb3a9097f59_8 e) ↔ supported check_eeb3a9097f59_8 e :=
  review_iff check_eeb3a9097f59_8 e
example : tests check_eeb3a9097f59_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十八条（节选）　在历史文化街区、名镇、名村保护范围内的建设活动，自然资源主管部门依法核发选址意见书、提出规划条件或者核定规划要求前，应当征求同级文物、城乡建设主管部门的意见。
事前履责分支核对
-/
def check_40b7dda35bc5_28 : Rule := ⟨"在历史文化街区、名镇、名村保护范围内的建设活动，自然资源主管部门依法核发选址意见书、提出规划条件或者核定规划要求前", .before, "", .duty, "征求同级文物、城乡建设主管部门的意见"⟩
theorem rule_40b7dda35bc5_28 (e : Evidence) :
    favorable (review check_40b7dda35bc5_28 e) ↔ supported check_40b7dda35bc5_28 e :=
  review_iff check_40b7dda35bc5_28 e
example : tests check_40b7dda35bc5_28 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十二条（节选）　人数不够划为一个选区的，可以就近按系统、按行业划为一个选区，或者与邻近的单位、居民联合划为一个选区。
条件授权分支核对
-/
def check_9ec180083ac7_22 : Rule := ⟨"人数不够划为一个选区的", .caseFact, "", .permission, "就近按系统、按行业划为一个选区，或者与邻近的单位、居民联合划为一个选区"⟩
theorem rule_9ec180083ac7_22 (e : Evidence) :
    favorable (review check_9ec180083ac7_22 e) ↔ supported check_9ec180083ac7_22 e :=
  review_iff check_9ec180083ac7_22 e
example : tests check_9ec180083ac7_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十八条（节选）　专项规划、区域规划与新制定或者调整后的发展规划内容有冲突，或者在实施中经评估需要调整的，应当适时调整。
条件履责分支核对
-/
def check_df5b44209454_28 : Rule := ⟨"专项规划、区域规划与新制定或者调整后的发展规划内容有冲突，或者在实施中经评估需要调整的", .caseFact, "", .duty, "适时调整"⟩
theorem rule_df5b44209454_28 (e : Evidence) :
    favorable (review check_df5b44209454_28 e) ↔ supported check_df5b44209454_28 e :=
  review_iff check_df5b44209454_28 e
example : tests check_df5b44209454_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二条（节选）　台湾同胞在大陆投资设立的企业、其他经济组织作为投资者在本省再投资的，可以视同台湾同胞投资。
条件授权分支核对
-/
def check_68e78f9bb642_2 : Rule := ⟨"台湾同胞在大陆投资设立的企业、其他经济组织作为投资者在本省再投资的", .caseFact, "", .permission, "视同台湾同胞投资"⟩
theorem rule_68e78f9bb642_2 (e : Evidence) :
    favorable (review check_68e78f9bb642_2 e) ↔ supported check_68e78f9bb642_2 e :=
  review_iff check_68e78f9bb642_2 e
example : tests check_68e78f9bb642_2 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三十八条（节选）　进入诉讼程序的案件，当事人要求重新鉴定的，应当经办理案件的机关同意。
条件履责分支核对
-/
def check_e4ea9ff0f7c0_38 : Rule := ⟨"进入诉讼程序的案件，当事人要求重新鉴定的", .caseFact, "", .duty, "经办理案件的机关同意"⟩
theorem rule_e4ea9ff0f7c0_38 (e : Evidence) :
    favorable (review check_e4ea9ff0f7c0_38 e) ↔ supported check_e4ea9ff0f7c0_38 e :=
  review_iff check_e4ea9ff0f7c0_38 e
example : tests check_e4ea9ff0f7c0_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十三条（节选）　年度计划、预算经人民代表大会批准后，在执行过程中因国家政策重大调整或者客观情况重大变化需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_7dd7269b174e_23 : Rule := ⟨"年度计划、预算经人民代表大会批准后，在执行过程中因国家政策重大调整或者客观情况重大变化需要作部分调整的", .caseFact, "县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_7dd7269b174e_23 (e : Evidence) :
    favorable (review check_7dd7269b174e_23 e) ↔ supported check_7dd7269b174e_23 e :=
  review_iff check_7dd7269b174e_23 e
example : tests check_7dd7269b174e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十九条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院、人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_7dd7269b174e_39 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院、人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_7dd7269b174e_39 (e : Evidence) :
    favorable (review check_7dd7269b174e_39 e) ↔ supported check_7dd7269b174e_39 e :=
  review_iff check_7dd7269b174e_39 e
example : tests check_7dd7269b174e_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第九条（节选）　消费者认为格式条款不合理地免除或者减轻经营者责任、加重消费者责任、限制消费者主要权利，损害其合法权益的，可以向市场监督管理部门投诉。
条件授权分支核对
-/
def check_268cbc456468_9 : Rule := ⟨"消费者认为格式条款不合理地免除或者减轻经营者责任、加重消费者责任、限制消费者主要权利，损害其合法权益的", .caseFact, "", .permission, "向市场监督管理部门投诉"⟩
theorem rule_268cbc456468_9 (e : Evidence) :
    favorable (review check_268cbc456468_9 e) ↔ supported check_268cbc456468_9 e :=
  review_iff check_268cbc456468_9 e
example : tests check_268cbc456468_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十二条（节选）　市场监督管理部门对按规定报备案的格式条款发出修改通知，经营者要求听证的，市场监督管理部门应当组织听证。
条件履责分支核对
-/
def check_268cbc456468_12 : Rule := ⟨"市场监督管理部门对按规定报备案的格式条款发出修改通知，经营者要求听证的", .caseFact, "市场监督管理部门", .duty, "组织听证"⟩
theorem rule_268cbc456468_12 (e : Evidence) :
    favorable (review check_268cbc456468_12 e) ↔ supported check_268cbc456468_12 e :=
  review_iff check_268cbc456468_12 e
example : tests check_268cbc456468_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十八条（节选）　有第十六条规定的违法行为，损害国家利益或者社会公共利益的，市场监督管理部门和其他有关行政主管部门应当在各自职权范围内依法查处。
条件履责分支核对
-/
def check_268cbc456468_18 : Rule := ⟨"有第十六条规定的违法行为，损害国家利益或者社会公共利益的", .caseFact, "市场监督管理部门和其他有关行政主管部门", .duty, "在各自职权范围内依法查处"⟩
theorem rule_268cbc456468_18 (e : Evidence) :
    favorable (review check_268cbc456468_18 e) ↔ supported check_268cbc456468_18 e :=
  review_iff check_268cbc456468_18 e
example : tests check_268cbc456468_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第八条（节选）　因旧城区改建需要征收房屋的，房屋征收范围确定后，房屋征收部门应当组织征询被征收人的改建意愿；
事后履责分支核对
-/
def check_384a6841e707_8 : Rule := ⟨"因旧城区改建需要征收房屋的，房屋征收范围确定后", .after, "房屋征收部门", .duty, "组织征询被征收人的改建意愿"⟩
theorem rule_384a6841e707_8 (e : Evidence) :
    favorable (review check_384a6841e707_8 e) ↔ supported check_384a6841e707_8 e :=
  review_iff check_384a6841e707_8 e
example : tests check_384a6841e707_8 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十条（节选）　土地整治项目实施过程中，根据规划设计需要剥离表土的，应当先进行表土剥离，剥离的表土用于该土地整治项目。
条件履责分支核对
-/
def check_0c33a0f57465_20 : Rule := ⟨"土地整治项目实施过程中，根据规划设计需要剥离表土的", .caseFact, "", .duty, "先进行表土剥离，剥离的表土用于该土地整治项目"⟩
theorem rule_0c33a0f57465_20 (e : Evidence) :
    favorable (review check_0c33a0f57465_20 e) ↔ supported check_0c33a0f57465_20 e :=
  review_iff check_0c33a0f57465_20 e
example : tests check_0c33a0f57465_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c36d7bfedabb_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c36d7bfedabb_44 (e : Evidence) :
    favorable (review check_c36d7bfedabb_44 e) ↔ supported check_c36d7bfedabb_44 e :=
  review_iff check_c36d7bfedabb_44 e
example : tests check_c36d7bfedabb_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十四条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的，可以向省人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_c36d7bfedabb_64 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向省人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_c36d7bfedabb_64 (e : Evidence) :
    favorable (review check_c36d7bfedabb_64 e) ↔ supported check_c36d7bfedabb_64 e :=
  review_iff check_c36d7bfedabb_64 e
example : tests check_c36d7bfedabb_64 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府依照本条例第二十四条、第二十七条、第二十八条规定处置确有困难的，可以提请上级人民政府予以协调。
条件授权分支核对
-/
def check_2aa226d2ee0f_29 : Rule := ⟨"设区的市、县（市、区）人民政府依照本条例第二十四条、第二十七条、第二十八条规定处置确有困难的", .caseFact, "", .permission, "提请上级人民政府予以协调"⟩
theorem rule_2aa226d2ee0f_29 (e : Evidence) :
    favorable (review check_2aa226d2ee0f_29 e) ↔ supported check_2aa226d2ee0f_29 e :=
  review_iff check_2aa226d2ee0f_29 e
example : tests check_2aa226d2ee0f_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十一条（节选）　业主依法决定实施拆除重建，并经设区的市、县（市）人民政府批准的，可以享受本条例第三十条规定的优惠政策。
条件授权分支核对
-/
def check_a369c3f6ba6e_31 : Rule := ⟨"业主依法决定实施拆除重建，并经设区的市、县（市）人民政府批准的", .caseFact, "", .permission, "享受本条例第三十条规定的优惠政策"⟩
theorem rule_a369c3f6ba6e_31 (e : Evidence) :
    favorable (review check_a369c3f6ba6e_31 e) ↔ supported check_a369c3f6ba6e_31 e :=
  review_iff check_a369c3f6ba6e_31 e
example : tests check_a369c3f6ba6e_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第三十一条（节选）　相关设区的市、县（市、区）人民政府及其有关部门未按本条例规定履行职责或者履行职责不到位的，省文物行政部门可以约谈相关人民政府负责人。
条件授权分支核对
-/
def check_eba578d8fae2_31 : Rule := ⟨"相关设区的市、县（市、区）人民政府及其有关部门未按本条例规定履行职责或者履行职责不到位的", .caseFact, "省文物行政部门", .permission, "约谈相关人民政府负责人"⟩
theorem rule_eba578d8fae2_31 (e : Evidence) :
    favorable (review check_eba578d8fae2_31 e) ↔ supported check_eba578d8fae2_31 e :=
  review_iff check_eba578d8fae2_31 e
example : tests check_eba578d8fae2_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十五条（节选）　因公共利益需要征收幼儿园房屋的，县（市、区）人民政府应当制定幼儿园调整、重建方案，依法进行货币补偿或者房屋产权调换，并安排学龄前儿童就近进入幼儿园接受保育和教育。
条件履责分支核对
-/
def check_0c1cdcfae74b_15 : Rule := ⟨"因公共利益需要征收幼儿园房屋的", .caseFact, "县（市、区）人民政府", .duty, "制定幼儿园调整、重建方案，依法进行货币补偿或者房屋产权调换，并安排学龄前儿童就近进入幼儿园接受保育和教育"⟩
theorem rule_0c1cdcfae74b_15 (e : Evidence) :
    favorable (review check_0c1cdcfae74b_15 e) ↔ supported check_0c1cdcfae74b_15 e :=
  review_iff check_0c1cdcfae74b_15 e
example : tests check_0c1cdcfae74b_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十三条（节选）　各地在制定或者调整与宗教活动场所有关的游览参观点门票价格时，应当充分听取宗教事务部门、有关宗教团体、游览参观点内宗教活动场所代表等有关方面的意见，维护宗教团体、宗教活动场所的合法权益。
当时履责分支核对
-/
def check_438661073c0e_13 : Rule := ⟨"各地在制定或者调整与宗教活动场所有关的游览参观点门票价格时", .atEvent, "", .duty, "充分听取宗教事务部门、有关宗教团体、游览参观点内宗教活动场所代表等有关方面的意见，维护宗教团体、宗教活动场所的合法权益"⟩
theorem rule_438661073c0e_13 (e : Evidence) :
    favorable (review check_438661073c0e_13 e) ↔ supported check_438661073c0e_13 e :=
  review_iff check_438661073c0e_13 e
example : tests check_438661073c0e_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十一条（节选）　经认定并备案的非本省户籍的宗教教职人员，其户籍需要迁入本省的，应当经有关宗教团体推荐，报设区的市宗教事务部门审核，再按照有关规定办理户籍迁入手续。
条件履责分支核对
-/
def check_438661073c0e_21 : Rule := ⟨"经认定并备案的非本省户籍的宗教教职人员，其户籍需要迁入本省的", .caseFact, "", .duty, "经有关宗教团体推荐，报设区的市宗教事务部门审核，再按照有关规定办理户籍迁入手续"⟩
theorem rule_438661073c0e_21 (e : Evidence) :
    favorable (review check_438661073c0e_21 e) ↔ supported check_438661073c0e_21 e :=
  review_iff check_438661073c0e_21 e
example : tests check_438661073c0e_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十六条（节选）　代表因健康等特殊原因不能出席本级人民代表大会会议的，应当在会议召开前向本级人民代表大会常务委员会主任会议或者乡、民族乡、镇的人民代表大会主席团书面请假，并经批准。
条件履责分支核对
-/
def check_476f77a6b93b_46 : Rule := ⟨"代表因健康等特殊原因不能出席本级人民代表大会会议的", .caseFact, "", .duty, "在会议召开前向本级人民代表大会常务委员会主任会议或者乡、民族乡、镇的人民代表大会主席团书面请假，并经批准"⟩
theorem rule_476f77a6b93b_46 (e : Evidence) :
    favorable (review check_476f77a6b93b_46 e) ↔ supported check_476f77a6b93b_46 e :=
  review_iff check_476f77a6b93b_46 e
example : tests check_476f77a6b93b_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第十四条（节选）　农民技术人员经县（市、区）农业技术推广部门考核后，符合条件的，有关部门应当按有关规定授予相应的技术职称，并发给证书。
条件履责分支核对
-/
def check_f05d2daff2d5_14 : Rule := ⟨"农民技术人员经县（市、区）农业技术推广部门考核后，符合条件的", .caseFact, "有关部门", .duty, "按有关规定授予相应的技术职称，并发给证书"⟩
theorem rule_f05d2daff2d5_14 (e : Evidence) :
    favorable (review check_f05d2daff2d5_14 e) ↔ supported check_f05d2daff2d5_14 e :=
  review_iff check_f05d2daff2d5_14 e
example : tests check_f05d2daff2d5_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十八条（节选）　企业、事业单位、社会组织不缴、欠缴工会经费或者未按规定缴纳建会筹备金的，基层工会或者上级工会可以依法向企业、事业单位、社会组织所在地的人民法院申请支付令或者提起诉讼。
条件授权分支核对
-/
def check_685ed0246023_48 : Rule := ⟨"企业、事业单位、社会组织不缴、欠缴工会经费或者未按规定缴纳建会筹备金的", .caseFact, "基层工会或者上级工会", .permission, "依法向企业、事业单位、社会组织所在地的人民法院申请支付令或者提起诉讼"⟩
theorem rule_685ed0246023_48 (e : Evidence) :
    favorable (review check_685ed0246023_48 e) ↔ supported check_685ed0246023_48 e :=
  review_iff check_685ed0246023_48 e
example : tests check_685ed0246023_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第三十二条（节选）　对在慈善事业发展中做出较大贡献的个人，本人或者其家庭生活遇到困难时，慈善组织可以在同等条件下优先给予帮助。
当时授权分支核对
-/
def check_1d33ab4920b9_32 : Rule := ⟨"对在慈善事业发展中做出较大贡献的个人，本人或者其家庭生活遇到困难时", .atEvent, "慈善组织", .permission, "在同等条件下优先给予帮助"⟩
theorem rule_1d33ab4920b9_32 (e : Evidence) :
    favorable (review check_1d33ab4920b9_32 e) ↔ supported check_1d33ab4920b9_32 e :=
  review_iff check_1d33ab4920b9_32 e
example : tests check_1d33ab4920b9_32 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第二十四条（节选）　消费者因对网上经营者作出负面评价而遭受其骚扰或者威胁的，第三方网络交易平台提供者查证核实后，应当按照平台管理制度采取措施，对该网上经营者作出信用降级、不良行为记录等处理或者停止对其提供平台服务。
事后履责分支核对
-/
def check_6e24f15f4f76_24 : Rule := ⟨"消费者因对网上经营者作出负面评价而遭受其骚扰或者威胁的，第三方网络交易平台提供者查证核实后", .after, "", .duty, "按照平台管理制度采取措施，对该网上经营者作出信用降级、不良行为记录等处理或者停止对其提供平台服务"⟩
theorem rule_6e24f15f4f76_24 (e : Evidence) :
    favorable (review check_6e24f15f4f76_24 e) ↔ supported check_6e24f15f4f76_24 e :=
  review_iff check_6e24f15f4f76_24 e
example : tests check_6e24f15f4f76_24 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三十二条（节选）　老年人因其权益受到侵害而投诉，如因体衰、病残等原因行动不便的，受理部门应当上门调查或者处理。
条件履责分支核对
-/
def check_a606f180ae58_32 : Rule := ⟨"老年人因其权益受到侵害而投诉，如因体衰、病残等原因行动不便的", .caseFact, "受理部门", .duty, "上门调查或者处理"⟩
theorem rule_a606f180ae58_32 (e : Evidence) :
    favorable (review check_a606f180ae58_32 e) ↔ supported check_a606f180ae58_32 e :=
  review_iff check_a606f180ae58_32 e
example : tests check_a606f180ae58_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十八条（节选）　提供居家式家政服务的，家政服务机构应当对拟指派或者居间介绍的家政服务人员核实其是否具有盗窃、赌博、吸毒、侮辱、诽谤、虐待、暴力伤害等违法犯罪行为记录，以及其违法犯罪行为的发生时间、情节轻重等情况，并如实告知家政服务用户。
条件履责分支核对
-/
def check_78ffd45f68da_18 : Rule := ⟨"提供居家式家政服务的", .caseFact, "家政服务机构", .duty, "对拟指派或者居间介绍的家政服务人员核实其是否具有盗窃、赌博、吸毒、侮辱、诽谤、虐待、暴力伤害等违法犯罪行为记录，以及其违法犯罪行为的发生时间、情节轻重等情况，并如实告知家政服务用户"⟩
theorem rule_78ffd45f68da_18 (e : Evidence) :
    favorable (review check_78ffd45f68da_18 e) ↔ supported check_78ffd45f68da_18 e :=
  review_iff check_78ffd45f68da_18 e
example : tests check_78ffd45f68da_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十条（节选）　县级以上人民政府在制定产业、投资、财政、金融、教育、户籍、人才、住房、区域发展等具体政策时，应当落实就业优先原则和要求，实现与就业政策协调联动；
当时履责分支核对
-/
def check_14fe127ce9b8_10 : Rule := ⟨"县级以上人民政府在制定产业、投资、财政、金融、教育、户籍、人才、住房、区域发展等具体政策时", .atEvent, "", .duty, "落实就业优先原则和要求，实现与就业政策协调联动"⟩
theorem rule_14fe127ce9b8_10 (e : Evidence) :
    favorable (review check_14fe127ce9b8_10 e) ↔ supported check_14fe127ce9b8_10 e :=
  review_iff check_14fe127ce9b8_10 e
example : tests check_14fe127ce9b8_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第三十二条（节选）　人力资源服务机构接受用人单位委托招聘人员的，应当要求用人单位提供营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明和招聘简章，并对所提供材料的真实性、合法性进行审查。
条件履责分支核对
-/
def check_14fe127ce9b8_32 : Rule := ⟨"人力资源服务机构接受用人单位委托招聘人员的", .caseFact, "", .duty, "要求用人单位提供营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明和招聘简章，并对所提供材料的真实性、合法性进行审查"⟩
theorem rule_14fe127ce9b8_32 (e : Evidence) :
    favorable (review check_14fe127ce9b8_32 e) ↔ supported check_14fe127ce9b8_32 e :=
  review_iff check_14fe127ce9b8_32 e
example : tests check_14fe127ce9b8_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十九条（节选）　工会劳动法律监督委员会了解情况后，认为用人单位不存在违反劳动法律法规、侵害劳动者合法权益行为的，应当向劳动者说明；
条件履责分支核对
-/
def check_27b8b8410cb3_19 : Rule := ⟨"工会劳动法律监督委员会了解情况后，认为用人单位不存在违反劳动法律法规、侵害劳动者合法权益行为的", .caseFact, "", .duty, "向劳动者说明"⟩
theorem rule_27b8b8410cb3_19 (e : Evidence) :
    favorable (review check_27b8b8410cb3_19 e) ↔ supported check_27b8b8410cb3_19 e :=
  review_iff check_27b8b8410cb3_19 e
example : tests check_27b8b8410cb3_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第三十三条（节选）　广告主、广告经营者、广告发布者隐瞒、销毁、拒不提供有效的广告合同、发票等材料，广告费用无法查清的，应当认定为广告费用无法计算。
条件履责分支核对
-/
def check_f88a3c505d39_33 : Rule := ⟨"广告主、广告经营者、广告发布者隐瞒、销毁、拒不提供有效的广告合同、发票等材料，广告费用无法查清的", .caseFact, "", .duty, "认定为广告费用无法计算"⟩
theorem rule_f88a3c505d39_33 (e : Evidence) :
    favorable (review check_f88a3c505d39_33 e) ↔ supported check_f88a3c505d39_33 e :=
  review_iff check_f88a3c505d39_33 e
example : tests check_f88a3c505d39_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十条（节选）　经抽检，合格率低于百分之九十五的，应当对体格检查合格人员全部进行复检。
条件履责分支核对
-/
def check_639556777e20_20 : Rule := ⟨"经抽检，合格率低于百分之九十五的", .caseFact, "", .duty, "对体格检查合格人员全部进行复检"⟩
theorem rule_639556777e20_20 (e : Evidence) :
    favorable (review check_639556777e20_20 e) ↔ supported check_639556777e20_20 e :=
  review_iff check_639556777e20_20 e
example : tests check_639556777e20_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十五条（节选）　革命烈士和革命伤残军人的子女、兄弟姐妹，本人自愿应征并且符合条件的，应当优先批准服现役。
条件履责分支核对
-/
def check_639556777e20_25 : Rule := ⟨"革命烈士和革命伤残军人的子女、兄弟姐妹，本人自愿应征并且符合条件的", .caseFact, "", .duty, "优先批准服现役"⟩
theorem rule_639556777e20_25 (e : Evidence) :
    favorable (review check_639556777e20_25 e) ↔ supported check_639556777e20_25 e :=
  review_iff check_639556777e20_25 e
example : tests check_639556777e20_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第二十四条（节选）　经鉴定为成片危险房屋的，设区的市、县（市、区）人民政府应当优先将其纳入旧城区改建范围，按照计划组织实施危险房屋改造。
条件履责分支核对
-/
def check_3386188d33d6_24 : Rule := ⟨"经鉴定为成片危险房屋的", .caseFact, "设区的市、县（市、区）人民政府", .duty, "优先将其纳入旧城区改建范围，按照计划组织实施危险房屋改造"⟩
theorem rule_3386188d33d6_24 (e : Evidence) :
    favorable (review check_3386188d33d6_24 e) ↔ supported check_3386188d33d6_24 e :=
  review_iff check_3386188d33d6_24 e
example : tests check_3386188d33d6_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二十五条（节选）　教育督导机构发现被督导单位存在贯彻国家教育方针政策不坚决、履行教育职责不到位、办学不规范、教育教学质量下降、校园安全问题多，或者拒不接受教育督导等情况的，应当约谈被督导单位主要负责人，督促其改进工作。
条件履责分支核对
-/
def check_2c00c8acf75e_25 : Rule := ⟨"教育督导机构发现被督导单位存在贯彻国家教育方针政策不坚决、履行教育职责不到位、办学不规范、教育教学质量下降、校园安全问题多，或者拒不接受教育督导等情况的", .caseFact, "", .duty, "约谈被督导单位主要负责人，督促其改进工作"⟩
theorem rule_2c00c8acf75e_25 (e : Evidence) :
    favorable (review check_2c00c8acf75e_25 e) ↔ supported check_2c00c8acf75e_25 e :=
  review_iff check_2c00c8acf75e_25 e
example : tests check_2c00c8acf75e_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第八条（节选）　申请使用无线电台识别码（含呼号）、业余无线电台识别码（含呼号）的，应当具有明确、具体的用途，符合国家有关规定，具备相应的操作技术能力。
条件履责分支核对
-/
def check_733d5bc98035_8 : Rule := ⟨"申请使用无线电台识别码（含呼号）、业余无线电台识别码（含呼号）的", .caseFact, "", .duty, "具有明确、具体的用途，符合国家有关规定，具备相应的操作技术能力"⟩
theorem rule_733d5bc98035_8 (e : Evidence) :
    favorable (review check_733d5bc98035_8 e) ↔ supported check_733d5bc98035_8 e :=
  review_iff check_733d5bc98035_8 e
example : tests check_733d5bc98035_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十一条（节选）　未成年人的相关违法犯罪记录被依法封存，本人及其法定代理人申请为其出具无犯罪记录证明的，受理单位应当按照国家规定依法出具无犯罪记录的证明。
条件履责分支核对
-/
def check_ccccba7c81f0_61 : Rule := ⟨"未成年人的相关违法犯罪记录被依法封存，本人及其法定代理人申请为其出具无犯罪记录证明的", .caseFact, "受理单位", .duty, "按照国家规定依法出具无犯罪记录的证明"⟩
theorem rule_ccccba7c81f0_61 (e : Evidence) :
    favorable (review check_ccccba7c81f0_61 e) ↔ supported check_ccccba7c81f0_61 e :=
  review_iff check_ccccba7c81f0_61 e
example : tests check_ccccba7c81f0_61 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二十六条（节选）　如遇票数相等不能确定当选人时，应当就得票数相等的人进行再次投票，以得票多的当选。
当时履责分支核对
-/
def check_0a37f9b61e1a_26 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就得票数相等的人进行再次投票，以得票多的当选"⟩
theorem rule_0a37f9b61e1a_26 (e : Evidence) :
    favorable (review check_0a37f9b61e1a_26 e) ↔ supported check_0a37f9b61e1a_26 e :=
  review_iff check_0a37f9b61e1a_26 e
example : tests check_0a37f9b61e1a_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十一条（节选）　推进数字化改革、推动共同富裕以及落实其他重大决策部署，需要统一技术要求的，省、设区的市标准化主管部门和其他有关主管部门应当加快制定相关地方标准。
条件履责分支核对
-/
def check_93dc882ded32_11 : Rule := ⟨"推进数字化改革、推动共同富裕以及落实其他重大决策部署，需要统一技术要求的", .caseFact, "省、设区的市标准化主管部门和其他有关主管部门", .duty, "加快制定相关地方标准"⟩
theorem rule_93dc882ded32_11 (e : Evidence) :
    favorable (review check_93dc882ded32_11 e) ↔ supported check_93dc882ded32_11 e :=
  review_iff check_93dc882ded32_11 e
example : tests check_93dc882ded32_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十四条（节选）　团体标准、企业标准实施取得良好经济社会效益的，在制定地方标准时，可以予以参考或者采用。
当时授权分支核对
-/
def check_93dc882ded32_24 : Rule := ⟨"团体标准、企业标准实施取得良好经济社会效益的，在制定地方标准时", .atEvent, "", .permission, "予以参考或者采用"⟩
theorem rule_93dc882ded32_24 (e : Evidence) :
    favorable (review check_93dc882ded32_24 e) ↔ supported check_93dc882ded32_24 e :=
  review_iff check_93dc882ded32_24 e
example : tests check_93dc882ded32_24 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十二条（节选）　检验机构新增检验服务项目或者其管理体系、适用的检验标准发生实质性变化的，应当就其新增检验服务项目申请计量认证，或者就其发生实质性变化的事项重新申请计量认证。
条件履责分支核对
-/
def check_07db8d648960_12 : Rule := ⟨"检验机构新增检验服务项目或者其管理体系、适用的检验标准发生实质性变化的", .caseFact, "", .duty, "就其新增检验服务项目申请计量认证，或者就其发生实质性变化的事项重新申请计量认证"⟩
theorem rule_07db8d648960_12 (e : Evidence) :
    favorable (review check_07db8d648960_12 e) ↔ supported check_07db8d648960_12 e :=
  review_iff check_07db8d648960_12 e
example : tests check_07db8d648960_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十五条（节选）　经发现确有差错和失误需要更改的，应当按照规定的程序和技术方法更改，并作出相应的标识或者说明。
条件履责分支核对
-/
def check_07db8d648960_25 : Rule := ⟨"经发现确有差错和失误需要更改的", .caseFact, "", .duty, "按照规定的程序和技术方法更改，并作出相应的标识或者说明"⟩
theorem rule_07db8d648960_25 (e : Evidence) :
    favorable (review check_07db8d648960_25 e) ↔ supported check_07db8d648960_25 e :=
  review_iff check_07db8d648960_25 e
example : tests check_07db8d648960_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十六条（节选）　公社化后划归全民所有制单位的，已有协议或者作过处理的，应当予以确认。
条件履责分支核对
-/
def check_1c112990b7c6_46 : Rule := ⟨"公社化后划归全民所有制单位的，已有协议或者作过处理的", .caseFact, "", .duty, "予以确认"⟩
theorem rule_1c112990b7c6_46 (e : Evidence) :
    favorable (review check_1c112990b7c6_46 e) ↔ supported check_1c112990b7c6_46 e :=
  review_iff check_1c112990b7c6_46 e
example : tests check_1c112990b7c6_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十八条（节选）　残疾人申请机动车驾驶证，符合国家规定条件的，有关部门应当给予办理。
条件履责分支核对
-/
def check_b8ea50ba8504_28 : Rule := ⟨"残疾人申请机动车驾驶证，符合国家规定条件的", .caseFact, "有关部门", .duty, "给予办理"⟩
theorem rule_b8ea50ba8504_28 (e : Evidence) :
    favorable (review check_b8ea50ba8504_28 e) ↔ supported check_b8ea50ba8504_28 e :=
  review_iff check_b8ea50ba8504_28 e
example : tests check_b8ea50ba8504_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十二条（节选）　在实施民生实事项目过程中，因不可抗力、政策变化等原因，需要对有关民生实事项目作重大调整或者暂缓、终止实施的，设区的市、县（市、区）、乡镇人民政府应当及时报本级人民代表大会常务委员会、乡镇人民代表大会主席团审议决定。
条件履责分支核对
-/
def check_c7aa86c76a68_22 : Rule := ⟨"在实施民生实事项目过程中，因不可抗力、政策变化等原因，需要对有关民生实事项目作重大调整或者暂缓、终止实施的", .caseFact, "设区的市、县（市、区）、乡镇人民政府", .duty, "及时报本级人民代表大会常务委员会、乡镇人民代表大会主席团审议决定"⟩
theorem rule_c7aa86c76a68_22 (e : Evidence) :
    favorable (review check_c7aa86c76a68_22 e) ↔ supported check_c7aa86c76a68_22 e :=
  review_iff check_c7aa86c76a68_22 e
example : tests check_c7aa86c76a68_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十四条（节选）　广播、电视、报纸、电信、互联网等媒体传播公众气象预报等气象信息的，应当与有关气象主管机构所属气象台站签订协议，明确双方权利和义务。
条件履责分支核对
-/
def check_7934e130489a_14 : Rule := ⟨"广播、电视、报纸、电信、互联网等媒体传播公众气象预报等气象信息的", .caseFact, "", .duty, "与有关气象主管机构所属气象台站签订协议，明确双方权利和义务"⟩
theorem rule_7934e130489a_14 (e : Evidence) :
    favorable (review check_7934e130489a_14 e) ↔ supported check_7934e130489a_14 e :=
  review_iff check_7934e130489a_14 e
example : tests check_7934e130489a_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十二条（节选）　因建（构）筑物和其他设施建设，增加周边雷击风险的，建设单位应当采取相应防护措施。
条件履责分支核对
-/
def check_7934e130489a_22 : Rule := ⟨"因建（构）筑物和其他设施建设，增加周边雷击风险的", .caseFact, "建设单位", .duty, "采取相应防护措施"⟩
theorem rule_7934e130489a_22 (e : Evidence) :
    favorable (review check_7934e130489a_22 e) ↔ supported check_7934e130489a_22 e :=
  review_iff check_7934e130489a_22 e
example : tests check_7934e130489a_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十六条（节选）　自然资源、交通运输、水行政、农业农村、生态环境、林业、渔业等部门和供电、通信等单位设置气象监测设施的，应当符合国家标准或者行业标准，并与气象监测站点规划布局相协调。
条件履责分支核对
-/
def check_97c2d006f5e4_16 : Rule := ⟨"自然资源、交通运输、水行政、农业农村、生态环境、林业、渔业等部门和供电、通信等单位设置气象监测设施的", .caseFact, "", .duty, "符合国家标准或者行业标准，并与气象监测站点规划布局相协调"⟩
theorem rule_97c2d006f5e4_16 (e : Evidence) :
    favorable (review check_97c2d006f5e4_16 e) ↔ supported check_97c2d006f5e4_16 e :=
  review_iff check_97c2d006f5e4_16 e
example : tests check_97c2d006f5e4_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第五十二条（节选）　因实施水利工程管理和保护行为，造成利害关系人合法权益受到损害的，应当依法予以补偿或者赔偿。
条件履责分支核对
-/
def check_5235ea733c1f_52 : Rule := ⟨"因实施水利工程管理和保护行为，造成利害关系人合法权益受到损害的", .caseFact, "", .duty, "依法予以补偿或者赔偿"⟩
theorem rule_5235ea733c1f_52 (e : Evidence) :
    favorable (review check_5235ea733c1f_52 e) ↔ supported check_5235ea733c1f_52 e :=
  review_iff check_5235ea733c1f_52 e
example : tests check_5235ea733c1f_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第九条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、水电开发等方面的规划，在实施过程中涉及土石方开挖、填筑或者堆放、排弃等行为的，应当在规划中提出水土流失预防和治理的对策和措施，在规划报请审批前征求同级水行政主管部门的意见。
条件履责分支核对
-/
def check_db26658be02c_9 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、水电开发等方面的规划，在实施过程中涉及土石方开挖、填筑或者堆放、排弃等行为的", .caseFact, "", .duty, "在规划中提出水土流失预防和治理的对策和措施，在规划报请审批前征求同级水行政主管部门的意见"⟩
theorem rule_db26658be02c_9 (e : Evidence) :
    favorable (review check_db26658be02c_9 e) ↔ supported check_db26658be02c_9 e :=
  review_iff check_db26658be02c_9 e
example : tests check_db26658be02c_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十七条（节选）　占地面积五十公顷以上或者挖填土石方总量五十万立方米以上的生产建设项目，生产建设单位不具备相应监测能力的，应当委托具备水土保持监测技术条件的机构进行监测。
条件履责分支核对
-/
def check_db26658be02c_27 : Rule := ⟨"占地面积五十公顷以上或者挖填土石方总量五十万立方米以上的生产建设项目，生产建设单位不具备相应监测能力的", .caseFact, "", .duty, "委托具备水土保持监测技术条件的机构进行监测"⟩
theorem rule_db26658be02c_27 (e : Evidence) :
    favorable (review check_db26658be02c_27 e) ↔ supported check_db26658be02c_27 e :=
  review_iff check_db26658be02c_27 e
example : tests check_db26658be02c_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十四条（节选）　已建成的大中型水库、水电站、航运枢纽等具有拦蓄水功能的水工程，未设置泄放生态流量设施的，县级以上人民政府应当根据国家和省规定明确水工程不小于基本生态流量的泄放要求，并在规定时限内组织建设泄放生态流量设施和监测设施。
条件履责分支核对
-/
def check_9a4be0f5e2d3_14 : Rule := ⟨"已建成的大中型水库、水电站、航运枢纽等具有拦蓄水功能的水工程，未设置泄放生态流量设施的", .caseFact, "县级以上人民政府", .duty, "根据国家和省规定明确水工程不小于基本生态流量的泄放要求，并在规定时限内组织建设泄放生态流量设施和监测设施"⟩
theorem rule_9a4be0f5e2d3_14 (e : Evidence) :
    favorable (review check_9a4be0f5e2d3_14 e) ↔ supported check_9a4be0f5e2d3_14 e :=
  review_iff check_9a4be0f5e2d3_14 e
example : tests check_9a4be0f5e2d3_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五十条（节选）　违反有关法律法规规定造成河湖生态环境损害的，应当采取补救措施，进行治理修复；
条件履责分支核对
-/
def check_0f4c5c2f849f_50 : Rule := ⟨"违反有关法律法规规定造成河湖生态环境损害的", .caseFact, "", .duty, "采取补救措施，进行治理修复"⟩
theorem rule_0f4c5c2f849f_50 (e : Evidence) :
    favorable (review check_0f4c5c2f849f_50 e) ↔ supported check_0f4c5c2f849f_50 e :=
  review_iff check_0f4c5c2f849f_50 e
example : tests check_0f4c5c2f849f_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十七条（节选）　单位和个人需要使用海域的，应当向该海域所在的县级以上人民政府海洋主管部门提出海域使用申请，并提交申请书、海域使用论证报告书或者报告表、资信证明材料等法律、法规规定的书面材料。
条件履责分支核对
-/
def check_9f30a973ea2c_17 : Rule := ⟨"单位和个人需要使用海域的", .caseFact, "", .duty, "向该海域所在的县级以上人民政府海洋主管部门提出海域使用申请，并提交申请书、海域使用论证报告书或者报告表、资信证明材料等法律、法规规定的书面材料"⟩
theorem rule_9f30a973ea2c_17 (e : Evidence) :
    favorable (review check_9f30a973ea2c_17 e) ↔ supported check_9f30a973ea2c_17 e :=
  review_iff check_9f30a973ea2c_17 e
example : tests check_9f30a973ea2c_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十二条（节选）　海域使用权以招标、拍卖、挂牌方式出让的，县（市、区）海洋主管部门应当在征求有关部门意见后制定出让方案，并按照本条例规定的项目用海审批权限报有批准权的人民政府批准后实施。
条件履责分支核对
-/
def check_9f30a973ea2c_22 : Rule := ⟨"海域使用权以招标、拍卖、挂牌方式出让的", .caseFact, "县（市、区）海洋主管部门", .duty, "在征求有关部门意见后制定出让方案，并按照本条例规定的项目用海审批权限报有批准权的人民政府批准后实施"⟩
theorem rule_9f30a973ea2c_22 (e : Evidence) :
    favorable (review check_9f30a973ea2c_22 e) ↔ supported check_9f30a973ea2c_22 e :=
  review_iff check_9f30a973ea2c_22 e
example : tests check_9f30a973ea2c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第九条（节选）　确需修改的，应当按照本条例规定的规划制定程序报原批准机关批准。
条件履责分支核对
-/
def check_6ee22d207577_9 : Rule := ⟨"确需修改的", .caseFact, "", .duty, "按照本条例规定的规划制定程序报原批准机关批准"⟩
theorem rule_6ee22d207577_9 (e : Evidence) :
    favorable (review check_6ee22d207577_9 e) ↔ supported check_6ee22d207577_9 e :=
  review_iff check_6ee22d207577_9 e
example : tests check_6ee22d207577_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第十七条（节选）　管道燃气经营企业根据特许经营协议终止经营或者因违法经营行为被依法取消特许经营权的，燃气主管部门应当实施临时接管，采取有效措施保证燃气供应和服务。
条件履责分支核对
-/
def check_f8c3d578aea2_17 : Rule := ⟨"管道燃气经营企业根据特许经营协议终止经营或者因违法经营行为被依法取消特许经营权的", .caseFact, "燃气主管部门", .duty, "实施临时接管，采取有效措施保证燃气供应和服务"⟩
theorem rule_f8c3d578aea2_17 (e : Evidence) :
    favorable (review check_f8c3d578aea2_17 e) ↔ supported check_f8c3d578aea2_17 e :=
  review_iff check_f8c3d578aea2_17 e
example : tests check_f8c3d578aea2_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十六条（节选）　确实无法补充配置的，应当按照该物业管理区域内的物业平均销售价格支付不足部分的相应价款，列入专项维修资金或者按照业主大会的决定用于物业管理方面的其他需要。
条件履责分支核对
-/
def check_5c9164b4ade8_26 : Rule := ⟨"确实无法补充配置的", .caseFact, "", .duty, "按照该物业管理区域内的物业平均销售价格支付不足部分的相应价款，列入专项维修资金或者按照业主大会的决定用于物业管理方面的其他需要"⟩
theorem rule_5c9164b4ade8_26 (e : Evidence) :
    favorable (review check_5c9164b4ade8_26 e) ↔ supported check_5c9164b4ade8_26 e :=
  review_iff check_5c9164b4ade8_26 e
example : tests check_5c9164b4ade8_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十一条（节选）　确需修改的，应当按照本条例规定的制定程序报原批准机关批准。
条件履责分支核对
-/
def check_db3c70e51283_11 : Rule := ⟨"确需修改的", .caseFact, "", .duty, "按照本条例规定的制定程序报原批准机关批准"⟩
theorem rule_db3c70e51283_11 (e : Evidence) :
    favorable (review check_db3c70e51283_11 e) ↔ supported check_db3c70e51283_11 e :=
  review_iff check_db3c70e51283_11 e
example : tests check_db3c70e51283_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十四条（节选）　参保人员达到法定退休年龄时，缴费年限不符合按月领取基本养老金规定的，参保人员个人可以按照当地城镇个体劳动者的缴费标准延缴。
条件授权分支核对
-/
def check_e81b1a594a42_34 : Rule := ⟨"参保人员达到法定退休年龄时，缴费年限不符合按月领取基本养老金规定的", .caseFact, "参保人员个人", .permission, "按照当地城镇个体劳动者的缴费标准延缴"⟩
theorem rule_e81b1a594a42_34 (e : Evidence) :
    favorable (review check_e81b1a594a42_34 e) ↔ supported check_e81b1a594a42_34 e :=
  review_iff check_e81b1a594a42_34 e
example : tests check_e81b1a594a42_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十九条（节选）　修建码头、船坞、船台、滑道等临航道建筑物，不符合通航标准和技术规范的，港口主管部门不得批准其使用港口岸线。
条件禁令分支核对
-/
def check_ca370df2a79b_29 : Rule := ⟨"修建码头、船坞、船台、滑道等临航道建筑物，不符合通航标准和技术规范的", .caseFact, "港口主管部门", .ban, "批准其使用港口岸线"⟩
theorem rule_ca370df2a79b_29 (e : Evidence) :
    favorable (review check_ca370df2a79b_29 e) ↔ supported check_ca370df2a79b_29 e :=
  review_iff check_ca370df2a79b_29 e
example : tests check_ca370df2a79b_29 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二十条（节选）　具有城镇廉租住房、经济适用住房申请资格的违法建筑当事人，其违法建筑拆除后无房居住或者住房面积低于本地住房困难标准的，应当将其纳入城镇廉租住房、经济适用住房、公共租赁住房等保障范围予以保障；
条件履责分支核对
-/
def check_da4b94333363_20 : Rule := ⟨"具有城镇廉租住房、经济适用住房申请资格的违法建筑当事人，其违法建筑拆除后无房居住或者住房面积低于本地住房困难标准的", .caseFact, "", .duty, "将其纳入城镇廉租住房、经济适用住房、公共租赁住房等保障范围予以保障"⟩
theorem rule_da4b94333363_20 (e : Evidence) :
    favorable (review check_da4b94333363_20 e) ↔ supported check_da4b94333363_20 e :=
  review_iff check_da4b94333363_20 e
example : tests check_da4b94333363_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第八十三条（节选）　从事非经营性道路危险货物运输的，应当遵守本条例有关经营性道路危险货物运输的规定。
条件履责分支核对
-/
def check_d5b278273081_83 : Rule := ⟨"从事非经营性道路危险货物运输的", .caseFact, "", .duty, "遵守本条例有关经营性道路危险货物运输的规定"⟩
theorem rule_d5b278273081_83 (e : Evidence) :
    favorable (review check_d5b278273081_83 e) ↔ supported check_d5b278273081_83 e :=
  review_iff check_d5b278273081_83 e
example : tests check_d5b278273081_83 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十五条（节选）　在鉴湖特别保护区内进行水上运动等活动的，必须遵守本条例有关规定。
条件履责分支核对
-/
def check_d16b582efcd8_15 : Rule := ⟨"在鉴湖特别保护区内进行水上运动等活动的", .caseFact, "", .duty, "遵守本条例有关规定"⟩
theorem rule_d16b582efcd8_15 (e : Evidence) :
    favorable (review check_d16b582efcd8_15 e) ↔ supported check_d16b582efcd8_15 e :=
  review_iff check_d16b582efcd8_15 e
example : tests check_d16b582efcd8_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十二条（节选）　在铁路线路安全保护区内建造建筑物、构筑物等设施，开展取土、挖砂、挖沟、采空、打桩、基坑施工、地下顶进、架设、吊装、钻探、地基加固等作业，以及堆放、悬挂物品的，应当征得铁路运输企业同意并签订安全协议，遵守保障铁路安全的国家标准、行业标准和施工安全规范，采取措施防止影响铁路运输安全。
条件履责分支核对
-/
def check_e87d283d2616_22 : Rule := ⟨"在铁路线路安全保护区内建造建筑物、构筑物等设施，开展取土、挖砂、挖沟、采空、打桩、基坑施工、地下顶进、架设、吊装、钻探、地基加固等作业，以及堆放、悬挂物品的", .caseFact, "", .duty, "征得铁路运输企业同意并签订安全协议，遵守保障铁路安全的国家标准、行业标准和施工安全规范，采取措施防止影响铁路运输安全"⟩
theorem rule_e87d283d2616_22 (e : Evidence) :
    favorable (review check_e87d283d2616_22 e) ↔ supported check_e87d283d2616_22 e :=
  review_iff check_e87d283d2616_22 e
example : tests check_e87d283d2616_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第二十三条（节选）　每年4月15日前，县级以上人民政府防汛防台抗旱指挥机构应当全面部署防汛防台抗旱工作，按照规定权限公布防汛防台抗旱责任人名单，组织开展防汛防台抗旱知识宣传、必要的应急演练等工作。
事前履责分支核对
-/
def check_95084866da84_23 : Rule := ⟨"每年4月15日前", .before, "县级以上人民政府防汛防台抗旱指挥机构", .duty, "全面部署防汛防台抗旱工作，按照规定权限公布防汛防台抗旱责任人名单，组织开展防汛防台抗旱知识宣传、必要的应急演练等工作"⟩
theorem rule_95084866da84_23 (e : Evidence) :
    favorable (review check_95084866da84_23 e) ↔ supported check_95084866da84_23 e :=
  review_iff check_95084866da84_23 e
example : tests check_95084866da84_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第三十一条（节选）　集体合同有效期限内，集体协商双方协商一致的，可以变更或者解除集体合同。
条件授权分支核对
-/
def check_b368bf21137f_31 : Rule := ⟨"集体合同有效期限内，集体协商双方协商一致的", .caseFact, "", .permission, "变更或者解除集体合同"⟩
theorem rule_b368bf21137f_31 (e : Evidence) :
    favorable (review check_b368bf21137f_31 e) ↔ supported check_b368bf21137f_31 e :=
  review_iff check_b368bf21137f_31 e
example : tests check_b368bf21137f_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十一条（节选）　财政部门在预算编制过程中，应当加强与本级人民代表大会财政经济委员会或者常务委员会预算工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、支出重点等听取意见，及时通报预算编制工作进展情况。
期间履责分支核对
-/
def check_010f64d20836_11 : Rule := ⟨"财政部门在预算编制过程中", .during, "", .duty, "加强与本级人民代表大会财政经济委员会或者常务委员会预算工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、支出重点等听取意见，及时通报预算编制工作进展情况"⟩
theorem rule_010f64d20836_11 (e : Evidence) :
    favorable (review check_010f64d20836_11 e) ↔ supported check_010f64d20836_11 e :=
  review_iff check_010f64d20836_11 e
example : tests check_010f64d20836_11 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十一条（节选）　不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂的有关情况，根据国家有关规定财政部门需要向本级人民政府报告的，应当同时报送本级人民代表大会财政经济委员会或者常务委员会预算工作机构。
条件履责分支核对
-/
def check_010f64d20836_31 : Rule := ⟨"不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂的有关情况，根据国家有关规定财政部门需要向本级人民政府报告的", .caseFact, "", .duty, "同时报送本级人民代表大会财政经济委员会或者常务委员会预算工作机构"⟩
theorem rule_010f64d20836_31 (e : Evidence) :
    favorable (review check_010f64d20836_31 e) ↔ supported check_010f64d20836_31 e :=
  review_iff check_010f64d20836_31 e
example : tests check_010f64d20836_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十五条（节选）　诉讼期间，家庭暴力行为人对受害人继续施暴或者以暴力相威胁妨碍诉讼正常进行的，人民法院应当依法及时采取强制措施，保护受害人的人身安全。
条件履责分支核对
-/
def check_87c4c658a4ee_15 : Rule := ⟨"诉讼期间，家庭暴力行为人对受害人继续施暴或者以暴力相威胁妨碍诉讼正常进行的", .caseFact, "人民法院", .duty, "依法及时采取强制措施，保护受害人的人身安全"⟩
theorem rule_87c4c658a4ee_15 (e : Evidence) :
    favorable (review check_87c4c658a4ee_15 e) ↔ supported check_87c4c658a4ee_15 e :=
  review_iff check_87c4c658a4ee_15 e
example : tests check_87c4c658a4ee_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十条（节选）　已有的饮用水水源地不符合国家有关水质等标准的要求，且不能保障供水安全的，应当重新确定饮用水水源地。
条件履责分支核对
-/
def check_438db5583ffe_10 : Rule := ⟨"已有的饮用水水源地不符合国家有关水质等标准的要求，且不能保障供水安全的", .caseFact, "", .duty, "重新确定饮用水水源地"⟩
theorem rule_438db5583ffe_10 (e : Evidence) :
    favorable (review check_438db5583ffe_10 e) ↔ supported check_438db5583ffe_10 e :=
  review_iff check_438db5583ffe_10 e
example : tests check_438db5583ffe_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
