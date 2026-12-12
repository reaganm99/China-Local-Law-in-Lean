import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十二条（节选）　请求市专利管理部门处理专利侵权纠纷的,应当提交请求书和有关证据,并按照被请求人的人数提交请求书副本。
并列行为核对
-/
def check_46af0c27b3cf_12 : Rule := ⟨"请求市专利管理部门处理专利侵权纠纷的,", "提交请求书和有关证据,", .none, "按照被请求人的人数提交请求书副本"⟩
theorem rule_46af0c27b3cf_12 (e : Evidence) :
    review check_46af0c27b3cf_12 e = .met ↔ fulfilled check_46af0c27b3cf_12 e :=
  met_iff check_46af0c27b3cf_12 e
example : tests check_46af0c27b3cf_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十七条（节选）　商业银行应当根据国家产业政策和信贷原则向个体工商户和私营企业提供贷款支持,并加强对个体工商户和私营企业在贷款方面的业务指导和服务工作。
并列行为核对
-/
def check_f5bed2c6b44f_17 : Rule := ⟨"商业银行", "根据国家产业政策和信贷原则向个体工商户和私营企业提供贷款支持,", .none, "加强对个体工商户和私营企业在贷款方面的业务指导和服务工作"⟩
theorem rule_f5bed2c6b44f_17 (e : Evidence) :
    review check_f5bed2c6b44f_17 e = .met ↔ fulfilled check_f5bed2c6b44f_17 e :=
  met_iff check_f5bed2c6b44f_17 e
example : tests check_f5bed2c6b44f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十六条（节选）　配套建设的公办初中、小学，建设单位应当在竣工验收合格后三个月内，将校舍场地和相关建设资料全部移交给学校所隶属的教育行政部门，并协助学校办理校舍产权登记。
并列行为核对
-/
def check_ac34d7313b31_16 : Rule := ⟨"配套建设的公办初中、小学，建设单位", "在竣工验收合格后三个月内，将校舍场地和相关建设资料全部移交给学校所隶属的教育行政部门", .none, "协助学校办理校舍产权登记"⟩
theorem rule_ac34d7313b31_16 (e : Evidence) :
    review check_ac34d7313b31_16 e = .met ↔ fulfilled check_ac34d7313b31_16 e :=
  met_iff check_ac34d7313b31_16 e
example : tests check_ac34d7313b31_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三条（节选）　承办单位应当坚持以人民为中心，依照有关法律法规和方针政策认真研究办理落实，并在规定的期限内答复代表。
并列行为核对
-/
def check_7c242b95790f_3 : Rule := ⟨"承办单位", "坚持以人民为中心，依照有关法律法规和方针政策认真研究办理落实", .none, "在规定的期限内答复代表"⟩
theorem rule_7c242b95790f_3 (e : Evidence) :
    review check_7c242b95790f_3 e = .met ↔ fulfilled check_7c242b95790f_3 e :=
  met_iff check_7c242b95790f_3 e
example : tests check_7c242b95790f_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第十八条（节选）　价格监测工作人员从事价格监测工作应当具备相应的专业知识，并取得价格监测调查证。
并列行为核对
-/
def check_daec50664faf_18 : Rule := ⟨"价格监测工作人员从事价格监测工作", "具备相应的专业知识", .none, "取得价格监测调查证"⟩
theorem rule_daec50664faf_18 (e : Evidence) :
    review check_daec50664faf_18 e = .met ↔ fulfilled check_daec50664faf_18 e :=
  met_iff check_daec50664faf_18 e
example : tests check_daec50664faf_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十条（节选）　价格主管部门在实施日常监测时，应当对价格监测定点单位和其他相关单位、个人提供的价格信息进行审查、核实、综合分析，形成价格监测报告，并按照规定时限报送本级人民政府和上级主管部门。
并列行为核对
-/
def check_daec50664faf_20 : Rule := ⟨"价格主管部门在实施日常监测时，", "对价格监测定点单位和其他相关单位、个人提供的价格信息进行审查、核实、综合分析，形成价格监测报告", .none, "按照规定时限报送本级人民政府和上级主管部门"⟩
theorem rule_daec50664faf_20 (e : Evidence) :
    review check_daec50664faf_20 e = .met ↔ fulfilled check_daec50664faf_20 e :=
  met_iff check_daec50664faf_20 e
example : tests check_daec50664faf_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十六条（节选）　在公路用地范围内设置非公路标志及广告设施,必须经公路管理机构批准,并按照规定缴纳有关费用。
并列行为核对
-/
def check_f40cfcc2e551_16 : Rule := ⟨"在公路用地范围内设置非公路标志及广告设施,", "经公路管理机构批准,", .none, "按照规定缴纳有关费用"⟩
theorem rule_f40cfcc2e551_16 (e : Evidence) :
    review check_f40cfcc2e551_16 e = .met ↔ fulfilled check_f40cfcc2e551_16 e :=
  met_iff check_f40cfcc2e551_16 e
example : tests check_f40cfcc2e551_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供有关的资料。
并列行为核对
-/
def check_031b63057dbd_42 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供有关的资料"⟩
theorem rule_031b63057dbd_42 (e : Evidence) :
    review check_031b63057dbd_42 e = .met ↔ fulfilled check_031b63057dbd_42 e :=
  met_iff check_031b63057dbd_42 e
example : tests check_031b63057dbd_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十七条（节选）　征收补偿协议应当经公证机关公证，并办理被征收房屋的证据保全公证。
并列行为核对
-/
def check_a5073362bb07_27 : Rule := ⟨"征收补偿协议", "经公证机关公证", .none, "办理被征收房屋的证据保全公证"⟩
theorem rule_a5073362bb07_27 (e : Evidence) :
    review check_a5073362bb07_27 e = .met ↔ fulfilled check_a5073362bb07_27 e :=
  met_iff check_a5073362bb07_27 e
example : tests check_a5073362bb07_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十二条（节选）　配建设施应当统一规划、系统建设，并按照规划要求和建设计划交付使用。
并列行为核对
-/
def check_01de1bcc0d36_22 : Rule := ⟨"配建设施", "统一规划、系统建设", .none, "按照规划要求和建设计划交付使用"⟩
theorem rule_01de1bcc0d36_22 (e : Evidence) :
    review check_01de1bcc0d36_22 e = .met ↔ fulfilled check_01de1bcc0d36_22 e :=
  met_iff check_01de1bcc0d36_22 e
example : tests check_01de1bcc0d36_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十七条（节选）　附着地面建筑进行地下工程建设，应当随地面建筑一并向城乡规划主管部门申请办理有关规划许可。
并列行为核对
-/
def check_01de1bcc0d36_37 : Rule := ⟨"附着地面建筑进行地下工程建设，", "随地面建筑一", .none, "向城乡规划主管部门申请办理有关规划许可"⟩
theorem rule_01de1bcc0d36_37 (e : Evidence) :
    review check_01de1bcc0d36_37 e = .met ↔ fulfilled check_01de1bcc0d36_37 e :=
  met_iff check_01de1bcc0d36_37 e
example : tests check_01de1bcc0d36_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十三条（节选）　住宅小区等群体房地产开发项目竣工，应当取得供水、供电、供热、供气、排水、通讯等基础设施投入使用的证明文件并报城乡建设行政主管部门备案。
并列行为核对
-/
def check_3758a3a7b6e2_23 : Rule := ⟨"住宅小区等群体房地产开发项目竣工，", "取得供水、供电、供热、供气、排水、通讯等基础设施投入使用的证明文件", .none, "报城乡建设行政主管部门备案"⟩
theorem rule_3758a3a7b6e2_23 (e : Evidence) :
    review check_3758a3a7b6e2_23 e = .met ↔ fulfilled check_3758a3a7b6e2_23 e :=
  met_iff check_3758a3a7b6e2_23 e
example : tests check_3758a3a7b6e2_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十条（节选）　对历史文化名城保护规划确定的历史风貌道路，应当保护其沿街界面、空间尺度，保持道路的红线宽度和转弯半径，并在控制性详细规划中明确两侧建筑的具体高度控制要求。
并列行为核对
-/
def check_f8e0212388ad_40 : Rule := ⟨"对历史文化名城保护规划确定的历史风貌道路，", "保护其沿街界面、空间尺度，保持道路的红线宽度和转弯半径", .none, "在控制性详细规划中明确两侧建筑的具体高度控制要求"⟩
theorem rule_f8e0212388ad_40 (e : Evidence) :
    review check_f8e0212388ad_40 e = .met ↔ fulfilled check_f8e0212388ad_40 e :=
  met_iff check_f8e0212388ad_40 e
example : tests check_f8e0212388ad_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第二十条（节选）　从事餐饮、汽车修理、洗车、海水浴场冲淋、建材冲洗、工程施工等活动的排水单位和个人，应当按照国家技术规范建设相应的隔油池、沉砂池，并定期清疏，
并列时效核对
-/
def check_4b3429cc2146_20 : Rule := ⟨"从事餐饮、汽车修理、洗车、海水浴场冲淋、建材冲洗、工程施工等活动的排水单位和个人，", "按照国家技术规范建设相应的隔油池、沉砂池", .timing "定期", "清疏"⟩
theorem rule_4b3429cc2146_20 (e : Evidence) :
    review check_4b3429cc2146_20 e = .met ↔ fulfilled check_4b3429cc2146_20 e :=
  met_iff check_4b3429cc2146_20 e
example : tests check_4b3429cc2146_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四十四条（节选）　排水主管部门应当对污水处理设施运营情况进行监督和考核，并将监督考核情况向社会公布。
并列行为核对
-/
def check_4b3429cc2146_44 : Rule := ⟨"排水主管部门", "对污水处理设施运营情况进行监督和考核", .none, "将监督考核情况向社会公布"⟩
theorem rule_4b3429cc2146_44 (e : Evidence) :
    review check_4b3429cc2146_44 e = .met ↔ fulfilled check_4b3429cc2146_44 e :=
  met_iff check_4b3429cc2146_44 e
example : tests check_4b3429cc2146_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十一条（节选）　配套建设的幼儿园，建设单位应当在工程竣工验收合格后三个月内，将园舍、场地和有关建设资料全部移交给所在区（市）教育行政部门，并协助办理园舍产权登记。
并列行为核对
-/
def check_a2ace94286c2_11 : Rule := ⟨"配套建设的幼儿园，建设单位", "在工程竣工验收合格后三个月内，将园舍、场地和有关建设资料全部移交给所在区（市）教育行政部门", .none, "协助办理园舍产权登记"⟩
theorem rule_a2ace94286c2_11 (e : Evidence) :
    review check_a2ace94286c2_11 e = .met ↔ fulfilled check_a2ace94286c2_11 e :=
  met_iff check_a2ace94286c2_11 e
example : tests check_a2ace94286c2_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十一条（节选）　幼儿园及其举办者应当依法保障幼儿园工作人员的工资、福利待遇，并依法缴纳社会保险费和住房公积金。
并列依据核对
-/
def check_a2ace94286c2_21 : Rule := ⟨"幼儿园及其举办者", "依法保障幼儿园工作人员的工资、福利待遇", .legalBasis "依法", "缴纳社会保险费和住房公积金"⟩
theorem rule_a2ace94286c2_21 (e : Evidence) :
    review check_a2ace94286c2_21 e = .met ↔ fulfilled check_a2ace94286c2_21 e :=
  met_iff check_a2ace94286c2_21 e
example : tests check_a2ace94286c2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十四条（节选）　幼儿园应当将招生方案报所在区（市）教育行政部门审批，并按照规定设置班额。
并列行为核对
-/
def check_a2ace94286c2_24 : Rule := ⟨"幼儿园", "将招生方案报所在区（市）教育行政部门审批", .none, "按照规定设置班额"⟩
theorem rule_a2ace94286c2_24 (e : Evidence) :
    review check_a2ace94286c2_24 e = .met ↔ fulfilled check_a2ace94286c2_24 e :=
  met_iff check_a2ace94286c2_24 e
example : tests check_a2ace94286c2_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十八条（节选）　幼儿园应当以游戏为基本活动形式，注重活动的生活性、趣味性和多样性，并保障幼儿安全。
并列行为核对
-/
def check_a2ace94286c2_28 : Rule := ⟨"幼儿园", "以游戏为基本活动形式，注重活动的生活性、趣味性和多样性", .none, "保障幼儿安全"⟩
theorem rule_a2ace94286c2_28 (e : Evidence) :
    review check_a2ace94286c2_28 e = .met ↔ fulfilled check_a2ace94286c2_28 e :=
  met_iff check_a2ace94286c2_28 e
example : tests check_a2ace94286c2_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六条（节选）　镇人民政府、街道办事处应当明确安全生产监督管理机构，配备监督检查人员，依法对本辖区内的安全生产工作进行综合监督管理，并指导村民委员会、居民委员会做好安全生产工作。
并列行为核对
-/
def check_95956739203e_6 : Rule := ⟨"镇人民政府、街道办事处", "明确安全生产监督管理机构，配备监督检查人员，依法对本辖区内的安全生产工作进行综合监督管理", .none, "指导村民委员会、居民委员会做好安全生产工作"⟩
theorem rule_95956739203e_6 (e : Evidence) :
    review check_95956739203e_6 e = .met ↔ fulfilled check_95956739203e_6 e :=
  met_iff check_95956739203e_6 e
example : tests check_95956739203e_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第二十条（节选）　建设单位使用建筑废弃物再生产品的，在设计招标时应当将使用建筑废弃物再生产品的相关要求列入设计招标文件，并按照设计文件的要求使用建筑废弃物再生产品。
并列行为核对
-/
def check_47a0a6bebe7d_20 : Rule := ⟨"建设单位使用建筑废弃物再生产品的，在设计招标时", "将使用建筑废弃物再生产品的相关要求列入设计招标文件", .none, "按照设计文件的要求使用建筑废弃物再生产品"⟩
theorem rule_47a0a6bebe7d_20 (e : Evidence) :
    review check_47a0a6bebe7d_20 e = .met ↔ fulfilled check_47a0a6bebe7d_20 e :=
  met_iff check_47a0a6bebe7d_20 e
example : tests check_47a0a6bebe7d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十条（节选）　教育督导机构应当根据上级教育督导机构和本级人民政府的工作安排，结合本行政区域教育工作实际，制定教育督导工作计划并组织实施。
并列行为核对
-/
def check_b1ab4f580d0f_20 : Rule := ⟨"教育督导机构", "根据上级教育督导机构和本级人民政府的工作安排，结合本行政区域教育工作实际，制定教育督导工作计划", .none, "组织实施"⟩
theorem rule_b1ab4f580d0f_20 (e : Evidence) :
    review check_b1ab4f580d0f_20 e = .met ↔ fulfilled check_b1ab4f580d0f_20 e :=
  met_iff check_b1ab4f580d0f_20 e
example : tests check_b1ab4f580d0f_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十七条（节选）　旅游客运车辆应当投保法定强制保险，配备具有相应资格的驾驶人员和安全设施、设备，规范设置和使用导游专座，并在车辆显著位置明示旅游客运专用标识、经营者和驾驶人信息、服务监督电话等事项。
并列行为核对
-/
def check_bf7935d78eee_37 : Rule := ⟨"旅游客运车辆", "投保法定强制保险，配备具有相应资格的驾驶人员和安全设施、设备，规范设置和使用导游专座", .none, "在车辆显著位置明示旅游客运专用标识、经营者和驾驶人信息、服务监督电话等事项"⟩
theorem rule_bf7935d78eee_37 (e : Evidence) :
    review check_bf7935d78eee_37 e = .met ↔ fulfilled check_bf7935d78eee_37 e :=
  met_iff check_bf7935d78eee_37 e
example : tests check_bf7935d78eee_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第十四条（节选）　培训经营者需要终止经营的，应当向社会公告，妥善安置在训学员，并在终止经营三十日前到原许可机构办理注销手续。
并列行为核对
-/
def check_9b9ed1827e16_14 : Rule := ⟨"培训经营者需要终止经营的，", "向社会公告，妥善安置在训学员", .none, "在终止经营三十日前到原许可机构办理注销手续"⟩
theorem rule_9b9ed1827e16_14 (e : Evidence) :
    review check_9b9ed1827e16_14 e = .met ↔ fulfilled check_9b9ed1827e16_14 e :=
  met_iff check_9b9ed1827e16_14 e
example : tests check_9b9ed1827e16_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三十六条（节选）　道路运输管理机构和交通稽查机构实施现场监督检查，应当指派二名以上执法人员参加，并向当事人出示行政执法证件。
并列行为核对
-/
def check_9b9ed1827e16_36 : Rule := ⟨"道路运输管理机构和交通稽查机构实施现场监督检查，", "指派二名以上执法人员参加", .none, "向当事人出示行政执法证件"⟩
theorem rule_9b9ed1827e16_36 (e : Evidence) :
    review check_9b9ed1827e16_36 e = .met ↔ fulfilled check_9b9ed1827e16_36 e :=
  met_iff check_9b9ed1827e16_36 e
example : tests check_9b9ed1827e16_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十条（节选）　国家机关、社会团体、国有企业、事业单位和国家控股的企业的档案归国家所有,列入国有资产的管理范围,各单位应当按规定向档案行政管理部门或主管部门进行档案登记,并报送有关资料。
并列行为核对
-/
def check_51c366a4ef51_20 : Rule := ⟨"国家机关、社会团体、国有企业、事业单位和国家控股的企业的档案归国家所有,列入国有资产的管理范围,各单位", "按规定向档案行政管理部门或主管部门进行档案登记,", .none, "报送有关资料"⟩
theorem rule_51c366a4ef51_20 (e : Evidence) :
    review check_51c366a4ef51_20 e = .met ↔ fulfilled check_51c366a4ef51_20 e :=
  met_iff check_51c366a4ef51_20 e
example : tests check_51c366a4ef51_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十七条（节选）　单位档案机构调整和档案人员变动时,交接双方应当对保管的档案进行清点、登记,并办理移交手续。
并列行为核对
-/
def check_51c366a4ef51_27 : Rule := ⟨"单位档案机构调整和档案人员变动时,交接双方", "对保管的档案进行清点、登记,", .none, "办理移交手续"⟩
theorem rule_51c366a4ef51_27 (e : Evidence) :
    review check_51c366a4ef51_27 e = .met ↔ fulfilled check_51c366a4ef51_27 e :=
  met_iff check_51c366a4ef51_27 e
example : tests check_51c366a4ef51_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十二条（节选）　综合档案馆、专门档案馆应当按有关规定向社会开放档案,分期分批公布开放档案的目录,并提供检索工具。
并列行为核对
-/
def check_51c366a4ef51_32 : Rule := ⟨"综合档案馆、专门档案馆", "按有关规定向社会开放档案,分期分批公布开放档案的目录,", .none, "提供检索工具"⟩
theorem rule_51c366a4ef51_32 (e : Evidence) :
    review check_51c366a4ef51_32 e = .met ↔ fulfilled check_51c366a4ef51_32 e :=
  met_iff check_51c366a4ef51_32 e
example : tests check_51c366a4ef51_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十八条（节选）　森林高火险期内，进入森林高火险区的，应当经当地区（市）人民政府批准，严格按照批准的时间、地点、范围活动，并接受当地林业、园林主管部门的监督管理。
并列行为核对
-/
def check_2dab0be2905e_18 : Rule := ⟨"森林高火险期内，进入森林高火险区的，", "经当地区（市）人民政府批准，严格按照批准的时间、地点、范围活动", .none, "接受当地林业、园林主管部门的监督管理"⟩
theorem rule_2dab0be2905e_18 (e : Evidence) :
    review check_2dab0be2905e_18 e = .met ↔ fulfilled check_2dab0be2905e_18 e :=
  met_iff check_2dab0be2905e_18 e
example : tests check_2dab0be2905e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十四条（节选）　组织者应当为其办理意外伤害保险，并按照规定给予工资性补贴和其他补助。
并列行为核对
-/
def check_99d386e0fb91_34 : Rule := ⟨"组织者", "为其办理意外伤害保险", .none, "按照规定给予工资性补贴和其他补助"⟩
theorem rule_99d386e0fb91_34 (e : Evidence) :
    review check_99d386e0fb91_34 e = .met ↔ fulfilled check_99d386e0fb91_34 e :=
  met_iff check_99d386e0fb91_34 e
example : tests check_99d386e0fb91_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十一条（节选）　国土资源房管部门制定轮候排序计分规则时，应当考虑残疾人因素，确定加分标准，并征求同级残疾人联合会意见。
并列行为核对
-/
def check_99d386e0fb91_41 : Rule := ⟨"国土资源房管部门制定轮候排序计分规则时，", "考虑残疾人因素，确定加分标准", .none, "征求同级残疾人联合会意见"⟩
theorem rule_99d386e0fb91_41 (e : Evidence) :
    review check_99d386e0fb91_41 e = .met ↔ fulfilled check_99d386e0fb91_41 e :=
  met_iff check_99d386e0fb91_41 e
example : tests check_99d386e0fb91_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十三条（节选）　本市新建十二层以下的居住建筑和实行集中供应热水的医院、学校、宾馆、游泳池、公共浴室等公共建筑，建设单位应当采用太阳能热水系统与建筑一体化技术设计，并按照相关规定和技术标准配置太阳能热水系统。
并列行为核对
-/
def check_f571ba7bf12b_33 : Rule := ⟨"本市新建十二层以下的居住建筑和实行集中供应热水的医院、学校、宾馆、游泳池、公共浴室等公共建筑，建设单位", "采用太阳能热水系统与建筑一体化技术设计", .none, "按照相关规定和技术标准配置太阳能热水系统"⟩
theorem rule_f571ba7bf12b_33 (e : Evidence) :
    review check_f571ba7bf12b_33 e = .met ↔ fulfilled check_f571ba7bf12b_33 e :=
  met_iff check_f571ba7bf12b_33 e
example : tests check_f571ba7bf12b_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十七条（节选）　气象灾害应急处置工作结束后，市、区（市）人民政府应当组织有关部门对气象灾害造成的损失进行调查、核实、评估，组织受灾地区尽快恢复生产生活和社会秩序，制定恢复重建计划，并向上一级人民政府报告。
并列行为核对
-/
def check_b8060134f688_37 : Rule := ⟨"气象灾害应急处置工作结束后，市、区（市）人民政府", "组织有关部门对气象灾害造成的损失进行调查、核实、评估，组织受灾地区尽快恢复生产生活和社会秩序，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_b8060134f688_37 (e : Evidence) :
    review check_b8060134f688_37 e = .met ↔ fulfilled check_b8060134f688_37 e :=
  met_iff check_b8060134f688_37 e
example : tests check_b8060134f688_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十八条（节选）　因自然灾害出现影响河势稳定和防洪安全的情形，需要在河道管理范围内暂停从事相关活动时，河道主管机关应当发布通告并监督检查，
并列行为核对
-/
def check_a4849ce809c9_28 : Rule := ⟨"因自然灾害出现影响河势稳定和防洪安全的情形，需要在河道管理范围内暂停从事相关活动时，河道主管机关", "发布通告", .none, "监督检查"⟩
theorem rule_a4849ce809c9_28 (e : Evidence) :
    review check_a4849ce809c9_28 e = .met ↔ fulfilled check_a4849ce809c9_28 e :=
  met_iff check_a4849ce809c9_28 e
example : tests check_a4849ce809c9_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十七条（节选）　经营者应当按照规定的经营服务场所和经营服务范围进行经营，并对其经营区域内的环境卫生、安全保障等工作负责。
并列行为核对
-/
def check_a10912f5ae98_37 : Rule := ⟨"经营者", "按照规定的经营服务场所和经营服务范围进行经营", .none, "对其经营区域内的环境卫生、安全保障等工作负责"⟩
theorem rule_a10912f5ae98_37 (e : Evidence) :
    review check_a10912f5ae98_37 e = .met ↔ fulfilled check_a10912f5ae98_37 e :=
  met_iff check_a10912f5ae98_37 e
example : tests check_a10912f5ae98_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十四条（节选）　对船舶上各种机械设备应当经常维修检查,并保证各种安全设施的完好齐全。
并列行为核对
-/
def check_0072a0012f50_34 : Rule := ⟨"对船舶上各种机械设备", "经常维修检查,", .none, "保证各种安全设施的完好齐全"⟩
theorem rule_0072a0012f50_34 (e : Evidence) :
    review check_0072a0012f50_34 e = .met ↔ fulfilled check_0072a0012f50_34 e :=
  met_iff check_0072a0012f50_34 e
example : tests check_0072a0012f50_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十七条（节选）　从事渔业船舶修造的企业应当经过国家渔业船舶检验机构认可,并按照认可的资质受理渔业船舶的修造业务。
并列行为核对
-/
def check_0072a0012f50_37 : Rule := ⟨"从事渔业船舶修造的企业", "经过国家渔业船舶检验机构认可,", .none, "按照认可的资质受理渔业船舶的修造业务"⟩
theorem rule_0072a0012f50_37 (e : Evidence) :
    review check_0072a0012f50_37 e = .met ↔ fulfilled check_0072a0012f50_37 e :=
  met_iff check_0072a0012f50_37 e
example : tests check_0072a0012f50_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十七条（节选）　生态环境主管部门在依法审批建设项目生态环境影响报告书、生态环境影响报告表时，应当对建设项目可能造成的海洋生态环境影响及相关保护、补偿等措施进行重点审查，提出审批意见，并监督实施。
并列行为核对
-/
def check_aaa49c3aa5b6_17 : Rule := ⟨"生态环境主管部门在依法审批建设项目生态环境影响报告书、生态环境影响报告表时，", "对建设项目可能造成的海洋生态环境影响及相关保护、补偿等措施进行重点审查，提出审批意见", .none, "监督实施"⟩
theorem rule_aaa49c3aa5b6_17 (e : Evidence) :
    review check_aaa49c3aa5b6_17 e = .met ↔ fulfilled check_aaa49c3aa5b6_17 e :=
  met_iff check_aaa49c3aa5b6_17 e
example : tests check_aaa49c3aa5b6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十八条（节选）　市、区（市）人民政府应当支持科技成果转化所需的应用场景建设，推动新技术、新产品、新业态、新模式的测试、试用、应用，并依法提供其所需的公共数据资源、基础设施、检测标准、示范应用等服务，
并列依据核对
-/
def check_ab0717cf7995_18 : Rule := ⟨"市、区（市）人民政府", "支持科技成果转化所需的应用场景建设，推动新技术、新产品、新业态、新模式的测试、试用、应用", .legalBasis "依法", "提供其所需的公共数据资源、基础设施、检测标准、示范应用等服务"⟩
theorem rule_ab0717cf7995_18 (e : Evidence) :
    review check_ab0717cf7995_18 e = .met ↔ fulfilled check_ab0717cf7995_18 e :=
  met_iff check_ab0717cf7995_18 e
example : tests check_ab0717cf7995_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十二条（节选）　职业学校发布的招生广告、招生简章，应当真实合法，并按照规定报教育、人力资源社会保障部门备案。
并列行为核对
-/
def check_7b4a8b7eb0a5_22 : Rule := ⟨"职业学校发布的招生广告、招生简章，", "真实合法", .none, "按照规定报教育、人力资源社会保障部门备案"⟩
theorem rule_7b4a8b7eb0a5_22 (e : Evidence) :
    review check_7b4a8b7eb0a5_22 e = .met ↔ fulfilled check_7b4a8b7eb0a5_22 e :=
  met_iff check_7b4a8b7eb0a5_22 e
example : tests check_7b4a8b7eb0a5_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十九条（节选）　市和环胶州湾各区（市）人民政府、经济功能区管理机构应当针对胶州湾内各海洋功能区的水质现状，分别确定治理期限，并采取措施，
并列行为核对
-/
def check_d42550b1628a_29 : Rule := ⟨"市和环胶州湾各区（市）人民政府、经济功能区管理机构", "针对胶州湾内各海洋功能区的水质现状，分别确定治理期限", .none, "采取措施"⟩
theorem rule_d42550b1628a_29 (e : Evidence) :
    review check_d42550b1628a_29 e = .met ↔ fulfilled check_d42550b1628a_29 e :=
  met_iff check_d42550b1628a_29 e
example : tests check_d42550b1628a_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十五条（节选）　轨道交通施工单位、轨道交通经营单位应当分别制定突发事件应急和处置方案，并定期组织应急演练。
并列时效核对
-/
def check_b80a31a8a63a_45 : Rule := ⟨"轨道交通施工单位、轨道交通经营单位", "分别制定突发事件应急和处置方案", .timing "定期", "组织应急演练"⟩
theorem rule_b80a31a8a63a_45 (e : Evidence) :
    review check_b80a31a8a63a_45 e = .met ↔ fulfilled check_b80a31a8a63a_45 e :=
  met_iff check_b80a31a8a63a_45 e
example : tests check_b80a31a8a63a_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第八条（节选）　广播、电视、报刊、互联网等媒体应当加强违法建设治理工作的宣传报道，并对违法建设进行舆论监督。
并列行为核对
-/
def check_c24146af72c0_8 : Rule := ⟨"广播、电视、报刊、互联网等媒体", "加强违法建设治理工作的宣传报道", .none, "对违法建设进行舆论监督"⟩
theorem rule_c24146af72c0_8 (e : Evidence) :
    review check_c24146af72c0_8 e = .met ↔ fulfilled check_c24146af72c0_8 e :=
  met_iff check_c24146af72c0_8 e
example : tests check_c24146af72c0_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十八条（节选）　市、区（市）人民政府及有关部门应当支持符合条件的企业上市融资，提供企业上市各环节的服务，并按照有关规定给予补助。
并列行为核对
-/
def check_c7aa265ed432_18 : Rule := ⟨"市、区（市）人民政府及有关部门", "支持符合条件的企业上市融资，提供企业上市各环节的服务", .none, "按照有关规定给予补助"⟩
theorem rule_c7aa265ed432_18 (e : Evidence) :
    review check_c7aa265ed432_18 e = .met ↔ fulfilled check_c7aa265ed432_18 e :=
  met_iff check_c7aa265ed432_18 e
example : tests check_c7aa265ed432_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四十条（节选）　决算草案应当按照市人民代表大会批准的各类预算所列科目编制，按预算数、调整预算数、决算数分别列出，与上一年度决算数作比较，并作出说明。
并列行为核对
-/
def check_b6efe121ab1a_40 : Rule := ⟨"决算草案", "按照市人民代表大会批准的各类预算所列科目编制，按预算数、调整预算数、决算数分别列出，与上一年度决算数作比较", .none, "作出说明"⟩
theorem rule_b6efe121ab1a_40 (e : Evidence) :
    review check_b6efe121ab1a_40 e = .met ↔ fulfilled check_b6efe121ab1a_40 e :=
  met_iff check_b6efe121ab1a_40 e
example : tests check_b6efe121ab1a_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十一条（节选）　财政部门应当按照规定对其项目、资金安排进行预算评审、决算审查，并将评审及决算结果作为安排预算和批复决算的重要依据。
并列行为核对
-/
def check_a4cb8e30f921_11 : Rule := ⟨"财政部门", "按照规定对其项目、资金安排进行预算评审、决算审查", .none, "将评审及决算结果作为安排预算和批复决算的重要依据"⟩
theorem rule_a4cb8e30f921_11 (e : Evidence) :
    review check_a4cb8e30f921_11 e = .met ↔ fulfilled check_a4cb8e30f921_11 e :=
  met_iff check_a4cb8e30f921_11 e
example : tests check_a4cb8e30f921_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十二条（节选）　镇人民政府、街道办事处应当组织和指导村民委员会、居民委员会对分散式饮用水水源进行巡查，发现问题的，及时采取措施并向有关主管部门报告。
并列行为核对
-/
def check_018cd44129b4_32 : Rule := ⟨"镇人民政府、街道办事处", "组织和指导村民委员会、居民委员会对分散式饮用水水源进行巡查，发现问题的，及时采取措施", .none, "向有关主管部门报告"⟩
theorem rule_018cd44129b4_32 (e : Evidence) :
    review check_018cd44129b4_32 e = .met ↔ fulfilled check_018cd44129b4_32 e :=
  met_iff check_018cd44129b4_32 e
example : tests check_018cd44129b4_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十五条（节选）　跨行政区域河流交界断面入境水质低于水功能区划规定的标准，影响饮用水水源安全的，下游地区区（市）人民政府应当向市人民政府报告，并向上游地区区（市）人民政府通报；
并列行为核对
-/
def check_018cd44129b4_35 : Rule := ⟨"跨行政区域河流交界断面入境水质低于水功能区划规定的标准，影响饮用水水源安全的，下游地区区（市）人民政府", "向市人民政府报告", .none, "向上游地区区（市）人民政府通报"⟩
theorem rule_018cd44129b4_35 (e : Evidence) :
    review check_018cd44129b4_35 e = .met ↔ fulfilled check_018cd44129b4_35 e :=
  met_iff check_018cd44129b4_35 e
example : tests check_018cd44129b4_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
