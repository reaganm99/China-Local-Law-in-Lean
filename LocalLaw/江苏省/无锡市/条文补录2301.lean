import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十六条（节选）　学校校舍应当达到重点设防类抗震设防标准，并符合对洪水、台风、火灾等灾害的防灾避险安全要求。
并列行为核对
-/
def check_823bd5d3c5d8_16 : Rule := ⟨"学校校舍", "达到重点设防类抗震设防标准", .none, "符合对洪水、台风、火灾等灾害的防灾避险安全要求"⟩
theorem rule_823bd5d3c5d8_16 (e : Evidence) :
    review check_823bd5d3c5d8_16 e = .met ↔ fulfilled check_823bd5d3c5d8_16 e :=
  met_iff check_823bd5d3c5d8_16 e
example : tests check_823bd5d3c5d8_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十一条（节选）　县级市、区人民政府应当按照中小学教职工编制标准，根据本行政区域内学校学生数，核定义务教育阶段学校教职工编制，并实行动态管理。
并列行为核对
-/
def check_823bd5d3c5d8_21 : Rule := ⟨"县级市、区人民政府", "按照中小学教职工编制标准，根据本行政区域内学校学生数，核定义务教育阶段学校教职工编制", .none, "实行动态管理"⟩
theorem rule_823bd5d3c5d8_21 (e : Evidence) :
    review check_823bd5d3c5d8_21 e = .met ↔ fulfilled check_823bd5d3c5d8_21 e :=
  met_iff check_823bd5d3c5d8_21 e
example : tests check_823bd5d3c5d8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第二十二条（节选）　上一级工会应当对职工协商代表进行指导，并对协商的过程进行监督。
并列行为核对
-/
def check_6678eb062d16_22 : Rule := ⟨"上一级工会", "对职工协商代表进行指导", .none, "对协商的过程进行监督"⟩
theorem rule_6678eb062d16_22 (e : Evidence) :
    review check_6678eb062d16_22 e = .met ↔ fulfilled check_6678eb062d16_22 e :=
  met_iff check_6678eb062d16_22 e
example : tests check_6678eb062d16_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第六条（节选）　经营者应当将体育设施、器材的使用说明张贴于所在区域显著位置，并做好体育设施、器材的维修保养工作，
并列行为核对
-/
def check_5ca36d02107e_6 : Rule := ⟨"经营者", "将体育设施、器材的使用说明张贴于所在区域显著位置", .none, "做好体育设施、器材的维修保养工作"⟩
theorem rule_5ca36d02107e_6 (e : Evidence) :
    review check_5ca36d02107e_6 e = .met ↔ fulfilled check_5ca36d02107e_6 e :=
  met_iff check_5ca36d02107e_6 e
example : tests check_5ca36d02107e_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十五条（节选）　居民生活用水价格的确定，应当依法组织听证，并向社会公布价格构成。
并列公开核对
-/
def check_6c0c2b241c1d_35 : Rule := ⟨"居民生活用水价格的确定，", "依法组织听证", .audience "向社会", "公布价格构成"⟩
theorem rule_6c0c2b241c1d_35 (e : Evidence) :
    review check_6c0c2b241c1d_35 e = .met ↔ fulfilled check_6c0c2b241c1d_35 e :=
  met_iff check_6c0c2b241c1d_35 e
example : tests check_6c0c2b241c1d_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十七条（节选）　计划用水户应当依法开展水平衡测试，并将水平衡测试报告书送交供水行政主管部门备案。
并列行为核对
-/
def check_6c0c2b241c1d_47 : Rule := ⟨"计划用水户", "依法开展水平衡测试", .none, "将水平衡测试报告书送交供水行政主管部门备案"⟩
theorem rule_6c0c2b241c1d_47 (e : Evidence) :
    review check_6c0c2b241c1d_47 e = .met ↔ fulfilled check_6c0c2b241c1d_47 e :=
  met_iff check_6c0c2b241c1d_47 e
example : tests check_6c0c2b241c1d_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四十七条（节选）　市、县级市、区人民政府应当依法定期组织开展对促进中小企业发展的专项资金、中小企业发展基金、转贷应急资金使用效果的评价和评估，并将评价和评估情况及时向社会公布，
并列行为核对
-/
def check_f3e718aa6b43_47 : Rule := ⟨"市、县级市、区人民政府", "依法定期组织开展对促进中小企业发展的专项资金、中小企业发展基金、转贷应急资金使用效果的评价和评估", .none, "将评价和评估情况及时向社会公布"⟩
theorem rule_f3e718aa6b43_47 (e : Evidence) :
    review check_f3e718aa6b43_47 e = .met ↔ fulfilled check_f3e718aa6b43_47 e :=
  met_iff check_f3e718aa6b43_47 e
example : tests check_f3e718aa6b43_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十五条（节选）　列入立法计划的项目，负责起草的机关应当成立有起草机关负责人、从事实际工作的人员和有关专家参加的起草小组，并制定起草工作方案。
并列行为核对
-/
def check_277a9dd402aa_15 : Rule := ⟨"列入立法计划的项目，负责起草的机关", "成立有起草机关负责人、从事实际工作的人员和有关专家参加的起草小组", .none, "制定起草工作方案"⟩
theorem rule_277a9dd402aa_15 (e : Evidence) :
    review check_277a9dd402aa_15 e = .met ↔ fulfilled check_277a9dd402aa_15 e :=
  met_iff check_277a9dd402aa_15 e
example : tests check_277a9dd402aa_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第七条（节选）　人大常委会会议和主任会议提出的意见，司法机关应当认真办理，并报告办理情况。
并列行为核对
-/
def check_1a3fe46da0c2_7 : Rule := ⟨"人大常委会会议和主任会议提出的意见，司法机关", "认真办理", .none, "报告办理情况"⟩
theorem rule_1a3fe46da0c2_7 (e : Evidence) :
    review check_1a3fe46da0c2_7 e = .met ↔ fulfilled check_1a3fe46da0c2_7 e :=
  met_iff check_1a3fe46da0c2_7 e
example : tests check_1a3fe46da0c2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十二条（节选）　被评议机关应当根据代表提出的评议意见，切实改进工作，及时报告处理情况并答复代表。
并列行为核对
-/
def check_1a3fe46da0c2_12 : Rule := ⟨"被评议机关", "根据代表提出的评议意见，切实改进工作，及时报告处理情况", .none, "答复代表"⟩
theorem rule_1a3fe46da0c2_12 (e : Evidence) :
    review check_1a3fe46da0c2_12 e = .met ↔ fulfilled check_1a3fe46da0c2_12 e :=
  met_iff check_1a3fe46da0c2_12 e
example : tests check_1a3fe46da0c2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三十条（节选）　镇人民政府、街道办事处和村（居）民委员会应当协同推进村庄道路建设，实施路面硬化工程，配套建设入户道路和排水、照明设施，并按照相关规范在通村道路、村庄主干道设置交通标志。
并列行为核对
-/
def check_11cef00b7965_30 : Rule := ⟨"镇人民政府、街道办事处和村（居）民委员会", "协同推进村庄道路建设，实施路面硬化工程，配套建设入户道路和排水、照明设施", .none, "按照相关规范在通村道路、村庄主干道设置交通标志"⟩
theorem rule_11cef00b7965_30 (e : Evidence) :
    review check_11cef00b7965_30 e = .met ↔ fulfilled check_11cef00b7965_30 e :=
  met_iff check_11cef00b7965_30 e
example : tests check_11cef00b7965_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第八条（节选）　政府投资及以其他方式建设城市道路，应当按照基本建设程序实施，并明确建成后的管理和养护单位。
并列行为核对
-/
def check_c208b48f7dc5_8 : Rule := ⟨"政府投资及以其他方式建设城市道路，", "按照基本建设程序实施", .none, "明确建成后的管理和养护单位"⟩
theorem rule_c208b48f7dc5_8 (e : Evidence) :
    review check_c208b48f7dc5_8 e = .met ↔ fulfilled check_c208b48f7dc5_8 e :=
  met_iff check_c208b48f7dc5_8 e
example : tests check_c208b48f7dc5_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第九条（节选）　依附于城市道路的各类管（杆）线等设施建设工程的竣工资料和信息数据，建设单位应当依法向有关部门移交，并报市政行政主管部门备案。
并列行为核对
-/
def check_c208b48f7dc5_9 : Rule := ⟨"依附于城市道路的各类管（杆）线等设施建设工程的竣工资料和信息数据，建设单位", "依法向有关部门移交", .none, "报市政行政主管部门备案"⟩
theorem rule_c208b48f7dc5_9 (e : Evidence) :
    review check_c208b48f7dc5_9 e = .met ↔ fulfilled check_c208b48f7dc5_9 e :=
  met_iff check_c208b48f7dc5_9 e
example : tests check_c208b48f7dc5_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十一条（节选）　其他负有安全生产监督管理职责的部门制定的安全生产年度监督检查计划，应当于每年第一季度报送本级安全生产委员会备案并向社会公开。
并列公开核对
-/
def check_3f1138a69e6d_41 : Rule := ⟨"其他负有安全生产监督管理职责的部门制定的安全生产年度监督检查计划，", "于每年第一季度报送本级安全生产委员会备案", .audience "向社会", "公开"⟩
theorem rule_3f1138a69e6d_41 (e : Evidence) :
    review check_3f1138a69e6d_41 e = .met ↔ fulfilled check_3f1138a69e6d_41 e :=
  met_iff check_3f1138a69e6d_41 e
example : tests check_3f1138a69e6d_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十三条（节选）　安全生产委员会办公室应当在事故批复结案后十个月至一年内，组织有关部门对事故整改和防范措施落实情况进行评估，并向社会公布结果。
并列公开核对
-/
def check_3f1138a69e6d_73 : Rule := ⟨"安全生产委员会办公室", "在事故批复结案后十个月至一年内，组织有关部门对事故整改和防范措施落实情况进行评估", .audience "向社会", "公布结果"⟩
theorem rule_3f1138a69e6d_73 (e : Evidence) :
    review check_3f1138a69e6d_73 e = .met ↔ fulfilled check_3f1138a69e6d_73 e :=
  met_iff check_3f1138a69e6d_73 e
example : tests check_3f1138a69e6d_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十八条（节选）　市、县级市、区人民政府应当将市容环卫管理的有关要求纳入城市精细化管理评价工作体系并组织实施。
并列行为核对
-/
def check_c19bf90261c5_38 : Rule := ⟨"市、县级市、区人民政府", "将市容环卫管理的有关要求纳入城市精细化管理评价工作体系", .none, "组织实施"⟩
theorem rule_c19bf90261c5_38 (e : Evidence) :
    review check_c19bf90261c5_38 e = .met ↔ fulfilled check_c19bf90261c5_38 e :=
  met_iff check_c19bf90261c5_38 e
example : tests check_c19bf90261c5_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第六条（节选）　建筑、装饰装修、物业管理、建筑垃圾处理等相关行业协会应当依照法律、法规和章程的规定，参与制定并推动实施建筑垃圾管理有关的行业标准、技术规范，
并列行为核对
-/
def check_48608b8dc31b_6 : Rule := ⟨"建筑、装饰装修、物业管理、建筑垃圾处理等相关行业协会", "依照法律、法规和章程的规定，参与制定", .none, "推动实施建筑垃圾管理有关的行业标准、技术规范"⟩
theorem rule_48608b8dc31b_6 (e : Evidence) :
    review check_48608b8dc31b_6 e = .met ↔ fulfilled check_48608b8dc31b_6 e :=
  met_iff check_48608b8dc31b_6 e
example : tests check_48608b8dc31b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十一条（节选）　市、县级市、区人民政府应当支持建筑垃圾资源化利用企业发展，组织相关部门确定建筑垃圾资源化利用产品使用范围，并按照国家和省有关规定将资源化利用产品的使用情况纳入工程建设项目奖项评选范畴。
并列行为核对
-/
def check_48608b8dc31b_31 : Rule := ⟨"市、县级市、区人民政府", "支持建筑垃圾资源化利用企业发展，组织相关部门确定建筑垃圾资源化利用产品使用范围", .none, "按照国家和省有关规定将资源化利用产品的使用情况纳入工程建设项目奖项评选范畴"⟩
theorem rule_48608b8dc31b_31 (e : Evidence) :
    review check_48608b8dc31b_31 e = .met ↔ fulfilled check_48608b8dc31b_31 e :=
  met_iff check_48608b8dc31b_31 e
example : tests check_48608b8dc31b_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十条（节选）　对建筑企业进行安全生产评价的单位应当按照评价项目进行审核评价，并对评价结果负责。
并列行为核对
-/
def check_ba9e1a2068c9_20 : Rule := ⟨"对建筑企业进行安全生产评价的单位", "按照评价项目进行审核评价", .none, "对评价结果负责"⟩
theorem rule_ba9e1a2068c9_20 (e : Evidence) :
    review check_ba9e1a2068c9_20 e = .met ↔ fulfilled check_ba9e1a2068c9_20 e :=
  met_iff check_ba9e1a2068c9_20 e
example : tests check_ba9e1a2068c9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十条（节选）　预拌混凝土生产单位对产品质量负责，应当按照规定配备技术管理人员和检验、试验设备，对原材料、配合比、混凝土质量等进行检验，并向采购方提供真实、有效和完整的质量证明文件。
并列行为核对
-/
def check_baea46f1855e_20 : Rule := ⟨"预拌混凝土生产单位对产品质量负责，", "按照规定配备技术管理人员和检验、试验设备，对原材料、配合比、混凝土质量等进行检验", .none, "向采购方提供真实、有效和完整的质量证明文件"⟩
theorem rule_baea46f1855e_20 (e : Evidence) :
    review check_baea46f1855e_20 e = .met ↔ fulfilled check_baea46f1855e_20 e :=
  met_iff check_baea46f1855e_20 e
example : tests check_baea46f1855e_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十一条（节选）　建设工程质量检测机构对检测质量负责，应当按照规定配备检测人员和仪器设备，在许可和认证范围内承接业务，开展检测活动，并对检测数据的真实性、准确性负责。
并列行为核对
-/
def check_baea46f1855e_21 : Rule := ⟨"建设工程质量检测机构对检测质量负责，", "按照规定配备检测人员和仪器设备，在许可和认证范围内承接业务，开展检测活动", .none, "对检测数据的真实性、准确性负责"⟩
theorem rule_baea46f1855e_21 (e : Evidence) :
    review check_baea46f1855e_21 e = .met ↔ fulfilled check_baea46f1855e_21 e :=
  met_iff check_baea46f1855e_21 e
example : tests check_baea46f1855e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十四条（节选）　从事建筑活动的专业技术人员，应当依法取得相应的执业资格证书，在执业资格证书许可的范围内从事建筑活动，并对签署的技术文件真实性和准确性负责，
并列行为核对
-/
def check_baea46f1855e_24 : Rule := ⟨"从事建筑活动的专业技术人员，", "依法取得相应的执业资格证书，在执业资格证书许可的范围内从事建筑活动", .none, "对签署的技术文件真实性和准确性负责"⟩
theorem rule_baea46f1855e_24 (e : Evidence) :
    review check_baea46f1855e_24 e = .met ↔ fulfilled check_baea46f1855e_24 e :=
  met_iff check_baea46f1855e_24 e
example : tests check_baea46f1855e_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十五条（节选）　建设工程质量检测机构应当按照相关技术标准编制检测方案并负责实施，
并列行为核对
-/
def check_baea46f1855e_35 : Rule := ⟨"建设工程质量检测机构", "按照相关技术标准编制检测方案", .none, "负责实施"⟩
theorem rule_baea46f1855e_35 (e : Evidence) :
    review check_baea46f1855e_35 e = .met ↔ fulfilled check_baea46f1855e_35 e :=
  met_iff check_baea46f1855e_35 e
example : tests check_baea46f1855e_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第八条（节选）　镇人民政府、街道办事处应当指定人员负责管理本机关的档案，并对所属单位、社区居民委员会、村民委员会的档案工作实行监督和指导。
并列行为核对
-/
def check_494774c1e335_8 : Rule := ⟨"镇人民政府、街道办事处", "指定人员负责管理本机关的档案", .none, "对所属单位、社区居民委员会、村民委员会的档案工作实行监督和指导"⟩
theorem rule_494774c1e335_8 (e : Evidence) :
    review check_494774c1e335_8 e = .met ↔ fulfilled check_494774c1e335_8 e :=
  met_iff check_494774c1e335_8 e
example : tests check_494774c1e335_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十九条（节选）　综合档案馆应当按照档案开放和涉密档案解密的规定，定期对馆藏档案进行开放鉴定和档案解密，通过媒体、网络等形式向社会公布，并提供查阅服务。
并列行为核对
-/
def check_494774c1e335_29 : Rule := ⟨"综合档案馆", "按照档案开放和涉密档案解密的规定，定期对馆藏档案进行开放鉴定和档案解密，通过媒体、网络等形式向社会公布", .none, "提供查阅服务"⟩
theorem rule_494774c1e335_29 (e : Evidence) :
    review check_494774c1e335_29 e = .met ↔ fulfilled check_494774c1e335_29 e :=
  met_iff check_494774c1e335_29 e
example : tests check_494774c1e335_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十一条（节选）　市、县级市残疾人联合会应当会同同级卫生计生、财政等部门，依托有专业资质的第三方机构，对残疾人康复机构运行、康复效果进行评估，并将评估结论作为政府购买康复服务的依据。
并列行为核对
-/
def check_cd04728146cd_41 : Rule := ⟨"市、县级市残疾人联合会", "会同同级卫生计生、财政等部门，依托有专业资质的第三方机构，对残疾人康复机构运行、康复效果进行评估", .none, "将评估结论作为政府购买康复服务的依据"⟩
theorem rule_cd04728146cd_41 (e : Evidence) :
    review check_cd04728146cd_41 e = .met ↔ fulfilled check_cd04728146cd_41 e :=
  met_iff check_cd04728146cd_41 e
example : tests check_cd04728146cd_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十三条（节选）　各级人民政府对残疾人应当从物质、文化、公共设施等方面给予关心扶助，并采取措施，
并列行为核对
-/
def check_cd04728146cd_43 : Rule := ⟨"各级人民政府对残疾人", "从物质、文化、公共设施等方面给予关心扶助", .none, "采取措施"⟩
theorem rule_cd04728146cd_43 (e : Evidence) :
    review check_cd04728146cd_43 e = .met ↔ fulfilled check_cd04728146cd_43 e :=
  met_iff check_cd04728146cd_43 e
example : tests check_cd04728146cd_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第二十二条（节选）　市、县级市、区人民政府应当组织相关部门，依法编制本行政区域的城镇污水处理设施建设相关规划，并按照规划组织建设城镇污水集中处理设施及配套管网、污泥无害化处理处置等设施。
并列行为核对
-/
def check_163d6b0a7b41_22 : Rule := ⟨"市、县级市、区人民政府", "组织相关部门，依法编制本行政区域的城镇污水处理设施建设相关规划", .none, "按照规划组织建设城镇污水集中处理设施及配套管网、污泥无害化处理处置等设施"⟩
theorem rule_163d6b0a7b41_22 (e : Evidence) :
    review check_163d6b0a7b41_22 e = .met ↔ fulfilled check_163d6b0a7b41_22 e :=
  met_iff check_163d6b0a7b41_22 e
example : tests check_163d6b0a7b41_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十六条（节选）　市、县级市、区人民政府应当依据用水总量和强度控制指标，制定本行政区域年度用水计划，并组织实施。
并列行为核对
-/
def check_163d6b0a7b41_36 : Rule := ⟨"市、县级市、区人民政府", "依据用水总量和强度控制指标，制定本行政区域年度用水计划", .none, "组织实施"⟩
theorem rule_163d6b0a7b41_36 (e : Evidence) :
    review check_163d6b0a7b41_36 e = .met ↔ fulfilled check_163d6b0a7b41_36 e :=
  met_iff check_163d6b0a7b41_36 e
example : tests check_163d6b0a7b41_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十二条（节选）　饮用水供水单位应当根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报所在地市、县级市人民政府备案，并定期进行演练。
并列时效核对
-/
def check_163d6b0a7b41_42 : Rule := ⟨"饮用水供水单位", "根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报所在地市、县级市人民政府备案", .timing "定期", "进行演练"⟩
theorem rule_163d6b0a7b41_42 (e : Evidence) :
    review check_163d6b0a7b41_42 e = .met ↔ fulfilled check_163d6b0a7b41_42 e :=
  met_iff check_163d6b0a7b41_42 e
example : tests check_163d6b0a7b41_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十条（节选）　编制国土空间总体规划，应当编列水资源保护与利用条目，并征求水行政主管部门意见；
并列行为核对
-/
def check_27c77244cd8b_30 : Rule := ⟨"编制国土空间总体规划，", "编列水资源保护与利用条目", .none, "征求水行政主管部门意见"⟩
theorem rule_27c77244cd8b_30 (e : Evidence) :
    review check_27c77244cd8b_30 e = .met ↔ fulfilled check_27c77244cd8b_30 e :=
  met_iff check_27c77244cd8b_30 e
example : tests check_27c77244cd8b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十一条（节选）　市、县级市、区湿地行政主管部门应当会同有关部门，按照规定组织编制湿地保护规划，经本级人民政府批准后公布并组织实施。
并列行为核对
-/
def check_11af47361a40_11 : Rule := ⟨"市、县级市、区湿地行政主管部门", "会同有关部门，按照规定组织编制湿地保护规划，经本级人民政府批准后公布", .none, "组织实施"⟩
theorem rule_11af47361a40_11 (e : Evidence) :
    review check_11af47361a40_11 e = .met ↔ fulfilled check_11af47361a40_11 e :=
  met_iff check_11af47361a40_11 e
example : tests check_11af47361a40_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四十五条（节选）　易产生杂散电流的轨道交通、高压输电等建设项目，可能造成地下燃气管线腐蚀影响的，建设单位应当会同管道燃气经营企业按照燃气设施保护相关标准和技术规范做好设计分析评价、效果验证等工作，并采取相应保护措施。
并列行为核对
-/
def check_4034f05c8b82_45 : Rule := ⟨"易产生杂散电流的轨道交通、高压输电等建设项目，可能造成地下燃气管线腐蚀影响的，建设单位", "会同管道燃气经营企业按照燃气设施保护相关标准和技术规范做好设计分析评价、效果验证等工作", .none, "采取相应保护措施"⟩
theorem rule_4034f05c8b82_45 (e : Evidence) :
    review check_4034f05c8b82_45 e = .met ↔ fulfilled check_4034f05c8b82_45 e :=
  met_iff check_4034f05c8b82_45 e
example : tests check_4034f05c8b82_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六条（节选）　街道办事处（镇人民政府）应当指导物业服务人开展应对工作，并给予物资和资金支持。
并列行为核对
-/
def check_0ff0fc08b1af_6 : Rule := ⟨"街道办事处（镇人民政府）", "指导物业服务人开展应对工作", .none, "给予物资和资金支持"⟩
theorem rule_0ff0fc08b1af_6 (e : Evidence) :
    review check_0ff0fc08b1af_6 e = .met ↔ fulfilled check_0ff0fc08b1af_6 e :=
  met_iff check_0ff0fc08b1af_6 e
example : tests check_0ff0fc08b1af_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十一条（节选）　献血者在献血时应当出示本人有效身份证件，并如实提供健康信息。
并列方式核对
-/
def check_9dd445fd9ce9_21 : Rule := ⟨"献血者在献血时", "出示本人有效身份证件", .form "如实", "提供健康信息"⟩
theorem rule_9dd445fd9ce9_21 (e : Evidence) :
    review check_9dd445fd9ce9_21 e = .met ↔ fulfilled check_9dd445fd9ce9_21 e :=
  met_iff check_9dd445fd9ce9_21 e
example : tests check_9dd445fd9ce9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十七条（节选）　电梯检验、检测机构应当按照法律、法规和安全技术规范要求开展检验、检测和安全评估工作，客观、及时出具报告，对检验、检测结果和评估结论负责，并按照要求通过数据信息交换系统将报告提交市场监督管理部门。
并列行为核对
-/
def check_899c1a097606_37 : Rule := ⟨"电梯检验、检测机构", "按照法律、法规和安全技术规范要求开展检验、检测和安全评估工作，客观、及时出具报告，对检验、检测结果和评估结论负责", .none, "按照要求通过数据信息交换系统将报告提交市场监督管理部门"⟩
theorem rule_899c1a097606_37 (e : Evidence) :
    review check_899c1a097606_37 e = .met ↔ fulfilled check_899c1a097606_37 e :=
  met_iff check_899c1a097606_37 e
example : tests check_899c1a097606_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十九条（节选）　市、县级市、区人民政府应当支持企业、高等学校、科研院所、个人等各类创新主体积极开展科技创新活动，并依法保障各类创新主体获取科技创新资源，
并列依据核对
-/
def check_89eadd110cc4_29 : Rule := ⟨"市、县级市、区人民政府", "支持企业、高等学校、科研院所、个人等各类创新主体积极开展科技创新活动", .legalBasis "依法", "保障各类创新主体获取科技创新资源"⟩
theorem rule_89eadd110cc4_29 (e : Evidence) :
    review check_89eadd110cc4_29 e = .met ↔ fulfilled check_89eadd110cc4_29 e :=
  met_iff check_89eadd110cc4_29 e
example : tests check_89eadd110cc4_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十一条（节选）　在蠡湖景区内从事工程项目的建设单位、施工单位，应当严格按照经批准的建设方案组织施工，并采取有效措施，
并列行为核对
-/
def check_1c39d13e45bf_11 : Rule := ⟨"在蠡湖景区内从事工程项目的建设单位、施工单位，", "严格按照经批准的建设方案组织施工", .none, "采取有效措施"⟩
theorem rule_1c39d13e45bf_11 (e : Evidence) :
    review check_1c39d13e45bf_11 e = .met ↔ fulfilled check_1c39d13e45bf_11 e :=
  met_iff check_1c39d13e45bf_11 e
example : tests check_1c39d13e45bf_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第四十二条（节选）　智能网联汽车示范应用与商业运营主体应当对服务对象明示可能存在的风险，并采取必要的安全措施。
并列行为核对
-/
def check_1449a441bb63_42 : Rule := ⟨"智能网联汽车示范应用与商业运营主体", "对服务对象明示可能存在的风险", .none, "采取必要的安全措施"⟩
theorem rule_1449a441bb63_42 (e : Evidence) :
    review check_1449a441bb63_42 e = .met ↔ fulfilled check_1449a441bb63_42 e :=
  met_iff check_1449a441bb63_42 e
example : tests check_1449a441bb63_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十五条（节选）　司法机关查处职务犯罪案件，应当对因制度不健全、管理混乱等问题而发生职务犯罪案件的单位提出检察建议、司法建议，制作建议书，并抄送其上级主管部门，
并列行为核对
-/
def check_5aa3f0165e47_25 : Rule := ⟨"司法机关查处职务犯罪案件，", "对因制度不健全、管理混乱等问题而发生职务犯罪案件的单位提出检察建议、司法建议，制作建议书", .none, "抄送其上级主管部门"⟩
theorem rule_5aa3f0165e47_25 (e : Evidence) :
    review check_5aa3f0165e47_25 e = .met ↔ fulfilled check_5aa3f0165e47_25 e :=
  met_iff check_5aa3f0165e47_25 e
example : tests check_5aa3f0165e47_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
