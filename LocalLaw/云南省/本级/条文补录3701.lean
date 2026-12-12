import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十三条（节选）　人力资源社会保障部门和有关单位在进行专业技术职称评定时，被评定人的专业技术中涉及已授权专利的，应当将其作为优先的评审条件之一；
条件履责分支核对
-/
def check_8db0bf5a8a17_23 : Rule := ⟨"人力资源社会保障部门和有关单位在进行专业技术职称评定时，被评定人的专业技术中涉及已授权专利的", .caseFact, "", .duty, "将其作为优先的评审条件之一"⟩
theorem rule_8db0bf5a8a17_23 (e : Evidence) :
    favorable (review check_8db0bf5a8a17_23 e) ↔ supported check_8db0bf5a8a17_23 e :=
  review_iff check_8db0bf5a8a17_23 e
example : tests check_8db0bf5a8a17_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十七条（节选）　常务委员会对报请批准的自治州、自治县的自治条例、单行条例，符合立法法和本条例第五十六条规定的，应当在6个月内作出决议，予以批准。
条件履责分支核对
-/
def check_97c3cc85b930_57 : Rule := ⟨"常务委员会对报请批准的自治州、自治县的自治条例、单行条例，符合立法法和本条例第五十六条规定的", .caseFact, "", .duty, "在6个月内作出决议，予以批准"⟩
theorem rule_97c3cc85b930_57 (e : Evidence) :
    favorable (review check_97c3cc85b930_57 e) ↔ supported check_97c3cc85b930_57 e :=
  review_iff check_97c3cc85b930_57 e
example : tests check_97c3cc85b930_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十一条（节选）　报请批准的地方性法规和自治条例、单行条例在起草阶段或者初次审议期间，民族委员会、法制工作委员会可以提前参与相关调研、论证、修改等工作，提出意见和建议。
期间授权分支核对
-/
def check_97c3cc85b930_61 : Rule := ⟨"报请批准的地方性法规和自治条例、单行条例在起草阶段或者初次审议期间", .during, "民族委员会、法制工作委员会", .permission, "提前参与相关调研、论证、修改等工作，提出意见和建议"⟩
theorem rule_97c3cc85b930_61 (e : Evidence) :
    favorable (review check_97c3cc85b930_61 e) ↔ supported check_97c3cc85b930_61 e :=
  review_iff check_97c3cc85b930_61 e
example : tests check_97c3cc85b930_61 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十四条（节选）　在省人民代表大会闭会期间，省人大常委会组成人员如工作需要担任国家行政机关、监察机关、审判机关、检察机关职务的，应当向省人大常委会辞去省人大常委会的职务。
条件履责分支核对
-/
def check_07c036b9f43e_24 : Rule := ⟨"在省人民代表大会闭会期间，省人大常委会组成人员如工作需要担任国家行政机关、监察机关、审判机关、检察机关职务的", .caseFact, "", .duty, "向省人大常委会辞去省人大常委会的职务"⟩
theorem rule_07c036b9f43e_24 (e : Evidence) :
    favorable (review check_07c036b9f43e_24 e) ↔ supported check_07c036b9f43e_24 e :=
  review_iff check_07c036b9f43e_24 e
example : tests check_07c036b9f43e_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十三条（节选）　年度计划经省人民代表大会批准后，在执行过程中需要作部分调整的，省人民政府应当将调整方案提请省人大常委会审查和批准。
条件履责分支核对
-/
def check_45e8c844b237_13 : Rule := ⟨"年度计划经省人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "省人民政府", .duty, "将调整方案提请省人大常委会审查和批准"⟩
theorem rule_45e8c844b237_13 (e : Evidence) :
    favorable (review check_45e8c844b237_13 e) ↔ supported check_45e8c844b237_13 e :=
  review_iff check_45e8c844b237_13 e
example : tests check_45e8c844b237_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十八条（节选）　职工因依法加入工会或者参加工会活动而被企业解除劳动合同的，企业工会工作人员因依法履行职责而被企业解除劳动合同的，上一级工会应当支持职工、工会工作人员向人力资源和社会保障行政部门举报或者帮助其依法申请仲裁、提起诉讼。
条件履责分支核对
-/
def check_7f8c9d6542a0_38 : Rule := ⟨"职工因依法加入工会或者参加工会活动而被企业解除劳动合同的，企业工会工作人员因依法履行职责而被企业解除劳动合同的", .caseFact, "上一级工会", .duty, "支持职工、工会工作人员向人力资源和社会保障行政部门举报或者帮助其依法申请仲裁、提起诉讼"⟩
theorem rule_7f8c9d6542a0_38 (e : Evidence) :
    favorable (review check_7f8c9d6542a0_38 e) ↔ supported check_7f8c9d6542a0_38 e :=
  review_iff check_7f8c9d6542a0_38 e
example : tests check_7f8c9d6542a0_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十条（节选）　企业方确因本企业利润降低、生产经营状况发生重大变化不能履行工资专项集体合同的，可以提出不增加工资或者降低工资的方案，与职工方进行协商。
条件授权分支核对
-/
def check_0cffaca70271_20 : Rule := ⟨"企业方确因本企业利润降低、生产经营状况发生重大变化不能履行工资专项集体合同的", .caseFact, "", .permission, "提出不增加工资或者降低工资的方案，与职工方进行协商"⟩
theorem rule_0cffaca70271_20 (e : Evidence) :
    favorable (review check_0cffaca70271_20 e) ↔ supported check_0cffaca70271_20 e :=
  review_iff check_0cffaca70271_20 e
example : tests check_0cffaca70271_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第三十条（节选）　用人单位违反劳动和社会保障法律、法规规定，给劳动者造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_3721f41a2614_30 : Rule := ⟨"用人单位违反劳动和社会保障法律、法规规定，给劳动者造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_3721f41a2614_30 (e : Evidence) :
    favorable (review check_3721f41a2614_30 e) ↔ supported check_3721f41a2614_30 e :=
  review_iff check_3721f41a2614_30 e
example : tests check_3721f41a2614_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第三条（节选）　县级以上地方各级人民代表大会举行会议期间，大会秘书处和各代表团应当为代表提出建议、批评和意见做好服务。
期间履责分支核对
-/
def check_e934690c6559_3 : Rule := ⟨"县级以上地方各级人民代表大会举行会议期间", .during, "大会秘书处和各代表团", .duty, "为代表提出建议、批评和意见做好服务"⟩
theorem rule_e934690c6559_3 (e : Evidence) :
    favorable (review check_e934690c6559_3 e) ↔ supported check_e934690c6559_3 e :=
  review_iff check_e934690c6559_3 e
example : tests check_e934690c6559_3 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门对发展规划的实施情况进行监督检查时，被监督检查的单位应当予以配合，提供与监督事项有关的文件、资料，就监督事项涉及的问题作出解释和说明。
当时履责分支核对
-/
def check_d41f376829e3_26 : Rule := ⟨"县级以上人民政府及其有关部门对发展规划的实施情况进行监督检查时", .atEvent, "被监督检查的单位", .duty, "予以配合，提供与监督事项有关的文件、资料，就监督事项涉及的问题作出解释和说明"⟩
theorem rule_d41f376829e3_26 (e : Evidence) :
    favorable (review check_d41f376829e3_26 e) ↔ supported check_d41f376829e3_26 e :=
  review_iff check_d41f376829e3_26 e
example : tests check_d41f376829e3_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十三条（节选）　宗教活动场所属于文物保护单位，或者保存有文物及相关构成的，其管理组织应当负责文物安全及保护管理工作，并接受文物行政部门的监督管理。
条件履责分支核对
-/
def check_e4e4c62831a2_23 : Rule := ⟨"宗教活动场所属于文物保护单位，或者保存有文物及相关构成的", .caseFact, "其管理组织", .duty, "负责文物安全及保护管理工作，并接受文物行政部门的监督管理"⟩
theorem rule_e4e4c62831a2_23 (e : Evidence) :
    favorable (review check_e4e4c62831a2_23 e) ↔ supported check_e4e4c62831a2_23 e :=
  review_iff check_e4e4c62831a2_23 e
example : tests check_e4e4c62831a2_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十七条（节选）　代表参加视察、专题调研活动时，可以向有关机关、组织提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_45c62a798ac7_27 : Rule := ⟨"代表参加视察、专题调研活动时", .atEvent, "", .permission, "向有关机关、组织提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_45c62a798ac7_27 (e : Evidence) :
    favorable (review check_45c62a798ac7_27 e) ↔ supported check_45c62a798ac7_27 e :=
  review_iff check_45c62a798ac7_27 e
example : tests check_45c62a798ac7_27 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十八条（节选）　企业、事业单位、社会组织未按规定拨缴或者少缴、逾期拨缴工会经费的，经基层工会或者上级工会催缴且逾期三个月仍未补缴的，基层工会或者上级工会可以向当地人民法院申请支付令；
条件授权分支核对
-/
def check_422f3b11db0d_28 : Rule := ⟨"企业、事业单位、社会组织未按规定拨缴或者少缴、逾期拨缴工会经费的，经基层工会或者上级工会催缴且逾期三个月仍未补缴的", .caseFact, "基层工会或者上级工会", .permission, "向当地人民法院申请支付令"⟩
theorem rule_422f3b11db0d_28 (e : Evidence) :
    favorable (review check_422f3b11db0d_28 e) ↔ supported check_422f3b11db0d_28 e :=
  review_iff check_422f3b11db0d_28 e
example : tests check_422f3b11db0d_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十六条（节选）　侵占工会经费和财产拒不返还的，工会可以依法向人民法院提起诉讼，要求返还并赔偿损失。
条件授权分支核对
-/
def check_422f3b11db0d_36 : Rule := ⟨"侵占工会经费和财产拒不返还的", .caseFact, "工会", .permission, "依法向人民法院提起诉讼，要求返还并赔偿损失"⟩
theorem rule_422f3b11db0d_36 (e : Evidence) :
    favorable (review check_422f3b11db0d_36 e) ↔ supported check_422f3b11db0d_36 e :=
  review_iff check_422f3b11db0d_36 e
example : tests check_422f3b11db0d_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十七条（节选）　有关单位或者个人违反本办法规定，损害职工或者工会权益的，各级总工会可以通过工会劳动法律监督意见书、劳动法律监督建议书等形式，予以督促整改或者提出依法查处的建议。
条件授权分支核对
-/
def check_422f3b11db0d_37 : Rule := ⟨"有关单位或者个人违反本办法规定，损害职工或者工会权益的", .caseFact, "各级总工会", .permission, "通过工会劳动法律监督意见书、劳动法律监督建议书等形式，予以督促整改或者提出依法查处的建议"⟩
theorem rule_422f3b11db0d_37 (e : Evidence) :
    favorable (review check_422f3b11db0d_37 e) ↔ supported check_422f3b11db0d_37 e :=
  review_iff check_422f3b11db0d_37 e
example : tests check_422f3b11db0d_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十七条（节选）　有关部门或者单位接到分办、转办事项后，应当采取应急措施及时办理，限期答复当事人。
事后履责分支核对
-/
def check_56303d26da9f_37 : Rule := ⟨"有关部门或者单位接到分办、转办事项后", .after, "", .duty, "采取应急措施及时办理，限期答复当事人"⟩
theorem rule_56303d26da9f_37 (e : Evidence) :
    favorable (review check_56303d26da9f_37 e) ↔ supported check_56303d26da9f_37 e :=
  review_iff check_56303d26da9f_37 e
example : tests check_56303d26da9f_37 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十六条（节选）　县级以上人民政府水行政主管部门以及其他有关部门在制定水资源开发、利用规划和调度水资源时，应当注意维持江河的合理流量和湖泊、水库以及地下水的合理水位，维护水体的自然净化能力。
当时履责分支核对
-/
def check_69744c08ff10_16 : Rule := ⟨"县级以上人民政府水行政主管部门以及其他有关部门在制定水资源开发、利用规划和调度水资源时", .atEvent, "", .duty, "注意维持江河的合理流量和湖泊、水库以及地下水的合理水位，维护水体的自然净化能力"⟩
theorem rule_69744c08ff10_16 (e : Evidence) :
    favorable (review check_69744c08ff10_16 e) ↔ supported check_69744c08ff10_16 e :=
  review_iff check_69744c08ff10_16 e
example : tests check_69744c08ff10_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十二条（节选）　报考师范类专业的考生，熟练掌握一种少数民族语言并经少数民族语言测试合格的，应当优先录取。
条件履责分支核对
-/
def check_8eb53944d164_12 : Rule := ⟨"报考师范类专业的考生，熟练掌握一种少数民族语言并经少数民族语言测试合格的", .caseFact, "", .duty, "优先录取"⟩
theorem rule_8eb53944d164_12 (e : Evidence) :
    favorable (review check_8eb53944d164_12 e) ↔ supported check_8eb53944d164_12 e :=
  review_iff check_8eb53944d164_12 e
example : tests check_8eb53944d164_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十三条（节选）　县级以上人民政府人力资源社会保障等有关行政部门接到《工会劳动法律监督建议书》后，应当进行审查，依法调查处理，及时向发出建议书的工会反馈调查处理结果。
事后履责分支核对
-/
def check_b1b055269ebd_23 : Rule := ⟨"县级以上人民政府人力资源社会保障等有关行政部门接到《工会劳动法律监督建议书》后", .after, "", .duty, "进行审查，依法调查处理，及时向发出建议书的工会反馈调查处理结果"⟩
theorem rule_b1b055269ebd_23 (e : Evidence) :
    favorable (review check_b1b055269ebd_23 e) ↔ supported check_b1b055269ebd_23 e :=
  review_iff check_b1b055269ebd_23 e
example : tests check_b1b055269ebd_23 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第四十一条（节选）　建设工程竣工验收合格后，发包方未在规定时间内办理结算或支付工程价款的，应当承担违约责任。
条件履责分支核对
-/
def check_5ef6de54a6c4_41 : Rule := ⟨"建设工程竣工验收合格后，发包方未在规定时间内办理结算或支付工程价款的", .caseFact, "", .duty, "承担违约责任"⟩
theorem rule_5ef6de54a6c4_41 (e : Evidence) :
    favorable (review check_5ef6de54a6c4_41 e) ↔ supported check_5ef6de54a6c4_41 e :=
  review_iff check_5ef6de54a6c4_41 e
example : tests check_5ef6de54a6c4_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十条（节选）　地震发生后，建设、交通、水利、电力、铁路、民航等有关部门应当组织专家，对破坏程度超出工程建设强制性标准允许范围的建设工程进行破坏原因调查、鉴定和责任认定。
事后履责分支核对
-/
def check_6f45621a6835_30 : Rule := ⟨"地震发生后", .after, "建设、交通、水利、电力、铁路、民航等有关部门", .duty, "组织专家，对破坏程度超出工程建设强制性标准允许范围的建设工程进行破坏原因调查、鉴定和责任认定"⟩
theorem rule_6f45621a6835_30 (e : Evidence) :
    favorable (review check_6f45621a6835_30 e) ↔ supported check_6f45621a6835_30 e :=
  review_iff check_6f45621a6835_30 e
example : tests check_6f45621a6835_30 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十八条（节选）　改变建（构）筑物使用功能导致需要提高抗震设防类别或者装修改造涉及承重构件的，产权人应当委托具有相应资质的设计、检测、施工单位，进行抗震验算、检测、修复和加固。
条件履责分支核对
-/
def check_6f45621a6835_38 : Rule := ⟨"改变建（构）筑物使用功能导致需要提高抗震设防类别或者装修改造涉及承重构件的", .caseFact, "产权人", .duty, "委托具有相应资质的设计、检测、施工单位，进行抗震验算、检测、修复和加固"⟩
theorem rule_6f45621a6835_38 (e : Evidence) :
    favorable (review check_6f45621a6835_38 e) ↔ supported check_6f45621a6835_38 e :=
  review_iff check_6f45621a6835_38 e
example : tests check_6f45621a6835_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十五条（节选）　建设单位在取得施工许可证后，建设工程开工前，应当向建设工程质量监督机构办理质量监督手续。
事前履责分支核对
-/
def check_4b13c7f8c6f2_15 : Rule := ⟨"建设单位在取得施工许可证后，建设工程开工前", .before, "", .duty, "向建设工程质量监督机构办理质量监督手续"⟩
theorem rule_4b13c7f8c6f2_15 (e : Evidence) :
    favorable (review check_4b13c7f8c6f2_15 e) ↔ supported check_4b13c7f8c6f2_15 e :=
  review_iff check_4b13c7f8c6f2_15 e
example : tests check_4b13c7f8c6f2_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十二条（节选）　经抽查，不合格率超过2％的，应当全部进行复查；
条件履责分支核对
-/
def check_4cf538d97d2c_22 : Rule := ⟨"经抽查，不合格率超过2％的", .caseFact, "", .duty, "全部进行复查"⟩
theorem rule_4cf538d97d2c_22 (e : Evidence) :
    favorable (review check_4cf538d97d2c_22 e) ↔ supported check_4cf538d97d2c_22 e :=
  review_iff check_4cf538d97d2c_22 e
example : tests check_4cf538d97d2c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十八条（节选）　革命烈士和革命伤残军人的子女、兄弟姐妹，本人自愿应征并且符合条件的，应当优先批准服现役。
条件履责分支核对
-/
def check_4cf538d97d2c_28 : Rule := ⟨"革命烈士和革命伤残军人的子女、兄弟姐妹，本人自愿应征并且符合条件的", .caseFact, "", .duty, "优先批准服现役"⟩
theorem rule_4cf538d97d2c_28 (e : Evidence) :
    favorable (review check_4cf538d97d2c_28 e) ↔ supported check_4cf538d97d2c_28 e :=
  review_iff check_4cf538d97d2c_28 e
example : tests check_4cf538d97d2c_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三十三条（节选）　对在慈善事业发展中做出较大贡献的个人，本人或者其家庭生活遇到困难时，慈善组织可以在同等条件下优先给予帮助。
当时授权分支核对
-/
def check_df51939f6279_33 : Rule := ⟨"对在慈善事业发展中做出较大贡献的个人，本人或者其家庭生活遇到困难时", .atEvent, "慈善组织", .permission, "在同等条件下优先给予帮助"⟩
theorem rule_df51939f6279_33 (e : Evidence) :
    favorable (review check_df51939f6279_33 e) ↔ supported check_df51939f6279_33 e :=
  review_iff check_df51939f6279_33 e
example : tests check_df51939f6279_33 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十六条（节选）　当事人不愿通过协商、调解解决争议或者协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，向约定的仲裁机构申请仲裁。
条件授权分支核对
-/
def check_082ac1a05497_26 : Rule := ⟨"当事人不愿通过协商、调解解决争议或者协商、调解不成的", .caseFact, "", .permission, "依据合同中的仲裁条款或者事后达成的书面仲裁协议，向约定的仲裁机构申请仲裁"⟩
theorem rule_082ac1a05497_26 (e : Evidence) :
    favorable (review check_082ac1a05497_26 e) ↔ supported check_082ac1a05497_26 e :=
  review_iff check_082ac1a05497_26 e
example : tests check_082ac1a05497_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十三条（节选）　符合本条例第九条规定现场搅拌混凝土、砂浆的，应当遵守环境保护和城市市容管理的规定，确保噪声、粉尘、废水等排放符合有关标准。
条件履责分支核对
-/
def check_8d5c6e2b6953_23 : Rule := ⟨"符合本条例第九条规定现场搅拌混凝土、砂浆的", .caseFact, "", .duty, "遵守环境保护和城市市容管理的规定，确保噪声、粉尘、废水等排放符合有关标准"⟩
theorem rule_8d5c6e2b6953_23 (e : Evidence) :
    favorable (review check_8d5c6e2b6953_23 e) ↔ supported check_8d5c6e2b6953_23 e :=
  review_iff check_8d5c6e2b6953_23 e
example : tests check_8d5c6e2b6953_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十八条（节选）　导游人员上岗时，应当佩戴导游证和等级评定标志，携带委派旅行社的团队行程单；
当时履责分支核对
-/
def check_2b4b74dd4243_28 : Rule := ⟨"导游人员上岗时", .atEvent, "", .duty, "佩戴导游证和等级评定标志，携带委派旅行社的团队行程单"⟩
theorem rule_2b4b74dd4243_28 (e : Evidence) :
    favorable (review check_2b4b74dd4243_28 e) ↔ supported check_2b4b74dd4243_28 e :=
  review_iff check_2b4b74dd4243_28 e
example : tests check_2b4b74dd4243_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十七条（节选）　在保护区内从事生态旅游、种植业和畜牧业或者其他生产经营活动的，应当符合保护区规划，接受保护区管理机构的管理。
条件履责分支核对
-/
def check_073a43434952_17 : Rule := ⟨"在保护区内从事生态旅游、种植业和畜牧业或者其他生产经营活动的", .caseFact, "", .duty, "符合保护区规划，接受保护区管理机构的管理"⟩
theorem rule_073a43434952_17 (e : Evidence) :
    favorable (review check_073a43434952_17 e) ↔ supported check_073a43434952_17 e :=
  review_iff check_073a43434952_17 e
example : tests check_073a43434952_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十条（节选）　建设项目在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的污染防治设施进行验收。
事前履责分支核对
-/
def check_073a43434952_20 : Rule := ⟨"建设项目在投入生产或者使用前", .before, "建设单位", .duty, "按照国家规定，对配套建设的污染防治设施进行验收"⟩
theorem rule_073a43434952_20 (e : Evidence) :
    favorable (review check_073a43434952_20 e) ↔ supported check_073a43434952_20 e :=
  review_iff check_073a43434952_20 e
example : tests check_073a43434952_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十八条（节选）　建设项目在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的污染防治设施进行验收。
事前履责分支核对
-/
def check_bd7f344690f6_18 : Rule := ⟨"建设项目在投入生产或者使用前", .before, "建设单位", .duty, "按照国家规定，对配套建设的污染防治设施进行验收"⟩
theorem rule_bd7f344690f6_18 (e : Evidence) :
    favorable (review check_bd7f344690f6_18 e) ↔ supported check_bd7f344690f6_18 e :=
  review_iff check_bd7f344690f6_18 e
example : tests check_bd7f344690f6_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第八条（节选）　建设单位沿城市规划道路的建设用地，涉及到城市总体规划及控制性详细规划中有关公厕、垃圾中转站等公共设施用地的，应当服从城市规划要求。
条件履责分支核对
-/
def check_1b5e79f708cb_8 : Rule := ⟨"建设单位沿城市规划道路的建设用地，涉及到城市总体规划及控制性详细规划中有关公厕、垃圾中转站等公共设施用地的", .caseFact, "", .duty, "服从城市规划要求"⟩
theorem rule_1b5e79f708cb_8 (e : Evidence) :
    favorable (review check_1b5e79f708cb_8 e) ↔ supported check_1b5e79f708cb_8 e :=
  review_iff check_1b5e79f708cb_8 e
example : tests check_1b5e79f708cb_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第四十六条（节选）　货车、公路客运车辆、拖拉机、摩托车、专项作业车等车辆需在城市建成区行驶的，应当持城区通行证，按照指定的时间、路线行驶。
条件履责分支核对
-/
def check_1b5e79f708cb_46 : Rule := ⟨"货车、公路客运车辆、拖拉机、摩托车、专项作业车等车辆需在城市建成区行驶的", .caseFact, "", .duty, "持城区通行证，按照指定的时间、路线行驶"⟩
theorem rule_1b5e79f708cb_46 (e : Evidence) :
    favorable (review check_1b5e79f708cb_46 e) ↔ supported check_1b5e79f708cb_46 e :=
  review_iff check_1b5e79f708cb_46 e
example : tests check_1b5e79f708cb_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十九条（节选）　选举结束后，村民选举委员会应当封存选票，建立包括封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存。
事后履责分支核对
-/
def check_b17795a7fa49_29 : Rule := ⟨"选举结束后", .after, "村民选举委员会", .duty, "封存选票，建立包括封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存"⟩
theorem rule_b17795a7fa49_29 (e : Evidence) :
    favorable (review check_b17795a7fa49_29 e) ↔ supported check_b17795a7fa49_29 e :=
  review_iff check_b17795a7fa49_29 e
example : tests check_b17795a7fa49_29 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十五条（节选）　占用、征收、征用林地的，县级人民政府林业主管部门应当组织现场查验，按照有关规定填写使用林地现场查验表或者形成现场查验报告。
条件履责分支核对
-/
def check_728fa0ad8392_35 : Rule := ⟨"占用、征收、征用林地的", .caseFact, "县级人民政府林业主管部门", .duty, "组织现场查验，按照有关规定填写使用林地现场查验表或者形成现场查验报告"⟩
theorem rule_728fa0ad8392_35 (e : Evidence) :
    favorable (review check_728fa0ad8392_35 e) ↔ supported check_728fa0ad8392_35 e :=
  review_iff check_728fa0ad8392_35 e
example : tests check_728fa0ad8392_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十八条（节选）　当年未用完的薪材、自用材采伐限额，经省林业行政主管部门审核，并报国务院林业行政主管部门批准后，可以结转为下年度商品材的采伐限额。
事后授权分支核对
-/
def check_92400f06f3dc_28 : Rule := ⟨"当年未用完的薪材、自用材采伐限额，经省林业行政主管部门审核，并报国务院林业行政主管部门批准后", .after, "", .permission, "结转为下年度商品材的采伐限额"⟩
theorem rule_92400f06f3dc_28 (e : Evidence) :
    favorable (review check_92400f06f3dc_28 e) ↔ supported check_92400f06f3dc_28 e :=
  review_iff check_92400f06f3dc_28 e
example : tests check_92400f06f3dc_28 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十四条（节选）　出县交易的，应当经乡级林业站审核，到县级林业行政主管部门或者其依法委托的乡级林业站办理木材运输证明。
条件履责分支核对
-/
def check_92400f06f3dc_34 : Rule := ⟨"出县交易的", .caseFact, "", .duty, "经乡级林业站审核，到县级林业行政主管部门或者其依法委托的乡级林业站办理木材运输证明"⟩
theorem rule_92400f06f3dc_34 (e : Evidence) :
    favorable (review check_92400f06f3dc_34 e) ↔ supported check_92400f06f3dc_34 e :=
  review_iff check_92400f06f3dc_34 e
example : tests check_92400f06f3dc_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十四条（节选）　当事人对行政机关依照本条例作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_92400f06f3dc_44 : Rule := ⟨"当事人对行政机关依照本条例作出的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_92400f06f3dc_44 (e : Evidence) :
    favorable (review check_92400f06f3dc_44 e) ↔ supported check_92400f06f3dc_44 e :=
  review_iff check_92400f06f3dc_44 e
example : tests check_92400f06f3dc_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十条（节选）　上级国家机关在为民族乡配备和录用公务员时，应当照顾建立民族乡的民族和其他少数民族，积极培养和使用少数民族妇女干部。
当时履责分支核对
-/
def check_31b103bfedbe_10 : Rule := ⟨"上级国家机关在为民族乡配备和录用公务员时", .atEvent, "", .duty, "照顾建立民族乡的民族和其他少数民族，积极培养和使用少数民族妇女干部"⟩
theorem rule_31b103bfedbe_10 (e : Evidence) :
    favorable (review check_31b103bfedbe_10 e) ↔ supported check_31b103bfedbe_10 e :=
  review_iff check_31b103bfedbe_10 e
example : tests check_31b103bfedbe_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十五条（节选）　县级以上人民政府及其有关行政部门在安排各项专项资金时，应当重点照顾民族乡，帮助民族乡发展特色经济和社会事业。
当时履责分支核对
-/
def check_31b103bfedbe_15 : Rule := ⟨"县级以上人民政府及其有关行政部门在安排各项专项资金时", .atEvent, "", .duty, "重点照顾民族乡，帮助民族乡发展特色经济和社会事业"⟩
theorem rule_31b103bfedbe_15 (e : Evidence) :
    favorable (review check_31b103bfedbe_15 e) ↔ supported check_31b103bfedbe_15 e :=
  review_iff check_31b103bfedbe_15 e
example : tests check_31b103bfedbe_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第五条（节选）　外国组织和个人与本省合作进行科研、生产、考察等活动，需我方提供气象资料的，应当按国家规定报省气象主管部门审批。
条件履责分支核对
-/
def check_c062fce615cc_5 : Rule := ⟨"外国组织和个人与本省合作进行科研、生产、考察等活动，需我方提供气象资料的", .caseFact, "", .duty, "按国家规定报省气象主管部门审批"⟩
theorem rule_c062fce615cc_5 (e : Evidence) :
    favorable (review check_c062fce615cc_5 e) ↔ supported check_c062fce615cc_5 e :=
  review_iff check_c062fce615cc_5 e
example : tests check_c062fce615cc_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十四条（节选）　省、市、县人民政府及其有关部门在编制涉及泸沽湖流域相关规划时，应当加强与四川省同级人民政府的沟通，做好相关规划目标的协调统一和规划措施的相互衔接。
当时履责分支核对
-/
def check_73344a18beca_64 : Rule := ⟨"省、市、县人民政府及其有关部门在编制涉及泸沽湖流域相关规划时", .atEvent, "", .duty, "加强与四川省同级人民政府的沟通，做好相关规划目标的协调统一和规划措施的相互衔接"⟩
theorem rule_73344a18beca_64 (e : Evidence) :
    favorable (review check_73344a18beca_64 e) ↔ supported check_73344a18beca_64 e :=
  review_iff check_73344a18beca_64 e
example : tests check_73344a18beca_64 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十五条（节选）　流动人口的合法权益受法律保护，其合法权益受到侵害时，有关部门应当及时处理，依法维护。
当时履责分支核对
-/
def check_9b5ad3b45515_25 : Rule := ⟨"流动人口的合法权益受法律保护，其合法权益受到侵害时", .atEvent, "有关部门", .duty, "及时处理，依法维护"⟩
theorem rule_9b5ad3b45515_25 (e : Evidence) :
    favorable (review check_9b5ad3b45515_25 e) ↔ supported check_9b5ad3b45515_25 e :=
  review_iff check_9b5ad3b45515_25 e
example : tests check_9b5ad3b45515_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第九条（节选）　经营者在提供商品或者服务时，应当符合规定的质量、数量、安全、卫生标准，提供必要的警示标志、技术指导、使用演示或者说明书、保修凭证、购货凭证或者服务单据、商品检验合格证明，明示有效期限、服务项目、收费价格。
当时履责分支核对
-/
def check_213c6e873c81_9 : Rule := ⟨"经营者在提供商品或者服务时", .atEvent, "", .duty, "符合规定的质量、数量、安全、卫生标准，提供必要的警示标志、技术指导、使用演示或者说明书、保修凭证、购货凭证或者服务单据、商品检验合格证明，明示有效期限、服务项目、收费价格"⟩
theorem rule_213c6e873c81_9 (e : Evidence) :
    favorable (review check_213c6e873c81_9 e) ↔ supported check_213c6e873c81_9 e :=
  review_iff check_213c6e873c81_9 e
example : tests check_213c6e873c81_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十二条（节选）　因经营者违反约定需要返工、重作的，应当返工、重作，返工、重作的费用由经营者承担。
条件履责分支核对
-/
def check_213c6e873c81_32 : Rule := ⟨"因经营者违反约定需要返工、重作的", .caseFact, "", .duty, "返工、重作，返工、重作的费用由经营者承担"⟩
theorem rule_213c6e873c81_32 (e : Evidence) :
    favorable (review check_213c6e873c81_32 e) ↔ supported check_213c6e873c81_32 e :=
  review_iff check_213c6e873c81_32 e
example : tests check_213c6e873c81_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四十八条（节选）　经营者提供商品和服务给消费者造成精神损害的，应当停止侵害、恢复名誉、消除影响、赔礼道歉，承担精神损害赔偿责任。
条件履责分支核对
-/
def check_213c6e873c81_48 : Rule := ⟨"经营者提供商品和服务给消费者造成精神损害的", .caseFact, "", .duty, "停止侵害、恢复名誉、消除影响、赔礼道歉，承担精神损害赔偿责任"⟩
theorem rule_213c6e873c81_48 (e : Evidence) :
    favorable (review check_213c6e873c81_48 e) ↔ supported check_213c6e873c81_48 e :=
  review_iff check_213c6e873c81_48 e
example : tests check_213c6e873c81_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第五十七条（节选）　消防救援机构按照规定聘用的消防文职人员，经培训合格后，可以协助消防救援机构开展消防监督管理工作。
事后授权分支核对
-/
def check_0495550ab552_57 : Rule := ⟨"消防救援机构按照规定聘用的消防文职人员，经培训合格后", .after, "", .permission, "协助消防救援机构开展消防监督管理工作"⟩
theorem rule_0495550ab552_57 (e : Evidence) :
    favorable (review check_0495550ab552_57 e) ↔ supported check_0495550ab552_57 e :=
  review_iff check_0495550ab552_57 e
example : tests check_0495550ab552_57 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十九条（节选）　当事人在法定期限内不申请行政复议或者提起行政诉讼，又不自行拆除或者申请拆除违法建筑的，县级以上人民政府可以责成违法建筑处置部门或者乡（镇）人民政府组织强制拆除。
条件授权分支核对
-/
def check_4ed51133e6c5_19 : Rule := ⟨"当事人在法定期限内不申请行政复议或者提起行政诉讼，又不自行拆除或者申请拆除违法建筑的", .caseFact, "县级以上人民政府", .permission, "责成违法建筑处置部门或者乡（镇）人民政府组织强制拆除"⟩
theorem rule_4ed51133e6c5_19 (e : Evidence) :
    favorable (review check_4ed51133e6c5_19 e) ↔ supported check_4ed51133e6c5_19 e :=
  review_iff check_4ed51133e6c5_19 e
example : tests check_4ed51133e6c5_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十七条（节选）　在道路上单方发生交通事故，仅造成肇事一方财产损失的，当事人应当先行撤离现场、自行处理或者报警等候处理。
条件履责分支核对
-/
def check_3448b42a8954_57 : Rule := ⟨"在道路上单方发生交通事故，仅造成肇事一方财产损失的", .caseFact, "当事人", .duty, "先行撤离现场、自行处理或者报警等候处理"⟩
theorem rule_3448b42a8954_57 (e : Evidence) :
    favorable (review check_3448b42a8954_57 e) ↔ supported check_3448b42a8954_57 e :=
  review_iff check_3448b42a8954_57 e
example : tests check_3448b42a8954_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第六条（节选）　从事道路旅客运输经营、货物运输经营、道路运输站（场）经营的，应当具备法律、法规规定的条件，依法取得经营许可。
条件履责分支核对
-/
def check_6110da471c08_6 : Rule := ⟨"从事道路旅客运输经营、货物运输经营、道路运输站（场）经营的", .caseFact, "", .duty, "具备法律、法规规定的条件，依法取得经营许可"⟩
theorem rule_6110da471c08_6 (e : Evidence) :
    favorable (review check_6110da471c08_6 e) ↔ supported check_6110da471c08_6 e :=
  review_iff check_6110da471c08_6 e
example : tests check_6110da471c08_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十八条（节选）　非营运车辆出境，按照我国签订的双边协定或者对方国家的要求，需要办理国际道路运输手续的，应当向口岸国际道路运输管理机构申请办理相关手续。
条件履责分支核对
-/
def check_6110da471c08_28 : Rule := ⟨"非营运车辆出境，按照我国签订的双边协定或者对方国家的要求，需要办理国际道路运输手续的", .caseFact, "", .duty, "向口岸国际道路运输管理机构申请办理相关手续"⟩
theorem rule_6110da471c08_28 (e : Evidence) :
    favorable (review check_6110da471c08_28 e) ↔ supported check_6110da471c08_28 e :=
  review_iff check_6110da471c08_28 e
example : tests check_6110da471c08_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十五条（节选）　铁路线路安全保护区内既有的建（构）筑物危及铁路运输安全的，其所有人、管理人或者使用人应当采取必要的安全防护措施，及时排除安全隐患。
条件履责分支核对
-/
def check_89d26a5e34bd_15 : Rule := ⟨"铁路线路安全保护区内既有的建（构）筑物危及铁路运输安全的", .caseFact, "其所有人、管理人或者使用人", .duty, "采取必要的安全防护措施，及时排除安全隐患"⟩
theorem rule_89d26a5e34bd_15 (e : Evidence) :
    favorable (review check_89d26a5e34bd_15 e) ↔ supported check_89d26a5e34bd_15 e :=
  review_iff check_89d26a5e34bd_15 e
example : tests check_89d26a5e34bd_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十一条（节选）　因铁路建设需要新建、改建、还建的交通设施及其附属安全设施，竣工验收合格后，铁路建设单位或者铁路运输企业应当按照规定和协议移交有关单位管理维护。
事后履责分支核对
-/
def check_89d26a5e34bd_21 : Rule := ⟨"因铁路建设需要新建、改建、还建的交通设施及其附属安全设施，竣工验收合格后", .after, "铁路建设单位或者铁路运输企业", .duty, "按照规定和协议移交有关单位管理维护"⟩
theorem rule_89d26a5e34bd_21 (e : Evidence) :
    favorable (review check_89d26a5e34bd_21 e) ↔ supported check_89d26a5e34bd_21 e :=
  review_iff check_89d26a5e34bd_21 e
example : tests check_89d26a5e34bd_21 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十二条（节选）　非物质文化遗产项目的保护责任单位，因保护项目所在地行政区划变更、单位撤销等客观原因，无法继续履行保护职责的，县级以上人民政府应当重新认定保护责任单位。
条件履责分支核对
-/
def check_f5ea3bef7e3b_12 : Rule := ⟨"非物质文化遗产项目的保护责任单位，因保护项目所在地行政区划变更、单位撤销等客观原因，无法继续履行保护职责的", .caseFact, "县级以上人民政府", .duty, "重新认定保护责任单位"⟩
theorem rule_f5ea3bef7e3b_12 (e : Evidence) :
    favorable (review check_f5ea3bef7e3b_12 e) ↔ supported check_f5ea3bef7e3b_12 e :=
  review_iff check_f5ea3bef7e3b_12 e
example : tests check_f5ea3bef7e3b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十一条（节选）　非物质文化遗产项目代表性传承人丧失传承能力，难以履行传承义务的，文化行政主管部门应当重新认定该项目的代表性传承人。
条件履责分支核对
-/
def check_f5ea3bef7e3b_21 : Rule := ⟨"非物质文化遗产项目代表性传承人丧失传承能力，难以履行传承义务的", .caseFact, "文化行政主管部门", .duty, "重新认定该项目的代表性传承人"⟩
theorem rule_f5ea3bef7e3b_21 (e : Evidence) :
    favorable (review check_f5ea3bef7e3b_21 e) ↔ supported check_f5ea3bef7e3b_21 e :=
  review_iff check_f5ea3bef7e3b_21 e
example : tests check_f5ea3bef7e3b_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十六条（节选）　县级以上人民代表大会批准本级预算后，本级人民政府财政部门应当将批复本级各部门预算和下达下级人民政府的转移支付预算，抄送本级人大财经委、人大常委会预算工委，并及时报告批复和下达的汇总分析情况。
事后履责分支核对
-/
def check_e7cdf2e70fbc_26 : Rule := ⟨"县级以上人民代表大会批准本级预算后", .after, "本级人民政府财政部门", .duty, "将批复本级各部门预算和下达下级人民政府的转移支付预算，抄送本级人大财经委、人大常委会预算工委，并及时报告批复和下达的汇总分析情况"⟩
theorem rule_e7cdf2e70fbc_26 (e : Evidence) :
    favorable (review check_e7cdf2e70fbc_26 e) ↔ supported check_e7cdf2e70fbc_26 e :=
  review_iff check_e7cdf2e70fbc_26 e
example : tests check_e7cdf2e70fbc_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十六条（节选）　未成年学生偷窃少量财物，或者有殴打、辱骂、恐吓、强行索要财物等学生欺凌行为，情节轻微的，可以由学校依照本条例第二十五条规定采取相应的管理教育措施。
条件授权分支核对
-/
def check_ad2cf94bfbcd_26 : Rule := ⟨"未成年学生偷窃少量财物，或者有殴打、辱骂、恐吓、强行索要财物等学生欺凌行为，情节轻微的", .caseFact, "", .permission, "由学校依照本条例第二十五条规定采取相应的管理教育措施"⟩
theorem rule_ad2cf94bfbcd_26 (e : Evidence) :
    favorable (review check_ad2cf94bfbcd_26 e) ↔ supported check_ad2cf94bfbcd_26 e :=
  review_iff check_ad2cf94bfbcd_26 e
example : tests check_ad2cf94bfbcd_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
