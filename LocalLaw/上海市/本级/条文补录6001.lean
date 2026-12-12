import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第八条（节选）　上述经费应当专款专用，不得用于与中华鲟保护管理无关的事项。
同案履行及禁止核对
-/
def check_33c7f98e845e_8 : Rule :=
  ⟨"上述经费应当", "专款专用", "不得", "用于与中华鲟保护管理无关的事项", .mustNot⟩
theorem rule_33c7f98e845e_8 (e : Evidence) :
    review check_33c7f98e845e_8 e = .met ↔ complete check_33c7f98e845e_8 e :=
  met_iff check_33c7f98e845e_8 e
example : tests check_33c7f98e845e_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十九条（节选）　村民自治章程和村规民约应当以社会主义核心价值观为引领，不得侵犯村民合法权益。
同案履行及禁止核对
-/
def check_94f4eb59eabd_39 : Rule :=
  ⟨"村民自治章程和村规民约应当", "以社会主义核心价值观为引领", "不得", "侵犯村民合法权益", .mustNot⟩
theorem rule_94f4eb59eabd_39 (e : Evidence) :
    review check_94f4eb59eabd_39 e = .met ↔ complete check_94f4eb59eabd_39 e :=
  met_iff check_94f4eb59eabd_39 e
example : tests check_94f4eb59eabd_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十六条（节选）　各级国家机关收到信访人提出的建议、意见或者投诉请求，应当予以登记，并根据不同情况作出受理、转送、交办、解释、告知等处理。
同案两步履行核对
-/
def check_aed97cad5d74_26 : Rule :=
  ⟨"各级国家机关收到信访人提出的建议、意见或者投诉请求，应当", "予以登记", "并", "根据不同情况作出受理、转送、交办、解释、告知等处理", .must⟩
theorem rule_aed97cad5d74_26 (e : Evidence) :
    review check_aed97cad5d74_26 e = .met ↔ complete check_aed97cad5d74_26 e :=
  met_iff check_aed97cad5d74_26 e
example : tests check_aed97cad5d74_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第十八条（节选）　取得线路经营权的经营者，应当配备符合要求的营运车辆，并将车辆基本信息报送市运输管理处或者区运输管理机构。
同案两步履行核对
-/
def check_af824487afce_18 : Rule :=
  ⟨"取得线路经营权的经营者，应当", "配备符合要求的营运车辆", "并", "将车辆基本信息报送市运输管理处或者区运输管理机构", .must⟩
theorem rule_af824487afce_18 (e : Evidence) :
    review check_af824487afce_18 e = .met ↔ complete check_af824487afce_18 e :=
  met_iff check_af824487afce_18 e
example : tests check_af824487afce_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第八条（节选）　经营者应当遵守国家法律、法规和本条例，维护乘客、用户的合法权益和从业人员的正当权益。
并列行动分别核对
-/
def check_b73823c17155_8 : Rule :=
  ⟨"经营者应当", "遵守国家法律、法规和本条例", "", "维护乘客、用户的合法权益和从业人员的正当权益", .must⟩
theorem rule_b73823c17155_8 (e : Evidence) :
    review check_b73823c17155_8 e = .met ↔ complete check_b73823c17155_8 e :=
  met_iff check_b73823c17155_8 e
example : tests check_b73823c17155_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十二条（节选）　无法行使选举权利的精神病患者和其他无行为能力的人，不列入选民名单，但应当取得医院的证明或者征得其监护人的同意，并经选举委员会确认。
同案两步履行核对
-/
def check_c4eb1675a11e_22 : Rule :=
  ⟨"无法行使选举权利的精神病患者和其他无行为能力的人，不列入选民名单，但应当", "取得医院的证明或者征得其监护人的同意", "并", "经选举委员会确认", .must⟩
theorem rule_c4eb1675a11e_22 (e : Evidence) :
    review check_c4eb1675a11e_22 e = .met ↔ complete check_c4eb1675a11e_22 e :=
  met_iff check_c4eb1675a11e_22 e
example : tests check_c4eb1675a11e_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十一条（节选）　归纳整理后的审议意见应当全面、准确反映常务委员会组成人员的意见，并根据实际情况附问题清单。
同案两步履行核对
-/
def check_c63def2813fc_61 : Rule :=
  ⟨"归纳整理后的审议意见应当", "全面、准确反映常务委员会组成人员的意见", "并", "根据实际情况附问题清单", .must⟩
theorem rule_c63def2813fc_61 (e : Evidence) :
    review check_c63def2813fc_61 e = .met ↔ complete check_c63def2813fc_61 e :=
  met_iff check_c63def2813fc_61 e
example : tests check_c63def2813fc_61 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第五条（节选）　提供方应当遵循公平原则确定当事人之间的权利和义务，不得滥用优势地位作出对消费者不公平、不合理的规定。
同案履行及禁止核对
-/
def check_c6cf1b4271b6_5 : Rule :=
  ⟨"提供方应当", "遵循公平原则确定当事人之间的权利和义务", "不得", "滥用优势地位作出对消费者不公平、不合理的规定", .mustNot⟩
theorem rule_c6cf1b4271b6_5 (e : Evidence) :
    review check_c6cf1b4271b6_5 e = .met ↔ complete check_c6cf1b4271b6_5 e :=
  met_iff check_c6cf1b4271b6_5 e
example : tests check_c6cf1b4271b6_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三十条（节选）　金融机构、地方金融组织以外的企业（以下简称一般登记注册企业）应当遵守国家有关规定，不得从事或者变相从事法定金融业务活动。
同案履行及禁止核对
-/
def check_973b23b2ff80_30 : Rule :=
  ⟨"金融机构、地方金融组织以外的企业（以下简称一般登记注册企业）应当", "遵守国家有关规定", "不得", "从事或者变相从事法定金融业务活动", .mustNot⟩
theorem rule_973b23b2ff80_30 (e : Evidence) :
    review check_973b23b2ff80_30 e = .met ↔ complete check_973b23b2ff80_30 e :=
  met_iff check_973b23b2ff80_30 e
example : tests check_973b23b2ff80_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四条（节选）　城乡规划的编制应当依据国民经济和社会发展规划，并与土地利用总体规划相衔接。
同案两步履行核对
-/
def check_f9563f9fdfd6_4 : Rule :=
  ⟨"城乡规划的编制应当", "依据国民经济和社会发展规划", "并", "与土地利用总体规划相衔接", .must⟩
theorem rule_f9563f9fdfd6_4 (e : Evidence) :
    review check_f9563f9fdfd6_4 e = .met ↔ complete check_f9563f9fdfd6_4 e :=
  met_iff check_f9563f9fdfd6_4 e
example : tests check_f9563f9fdfd6_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十一条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_60170d42a2fb_51 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_60170d42a2fb_51 (e : Evidence) :
    review check_60170d42a2fb_51 e = .met ↔ complete check_60170d42a2fb_51 e :=
  met_iff check_60170d42a2fb_51 e
example : tests check_60170d42a2fb_51 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第十条（节选）　对符合录取条件的刑释解矫人员，学校应当予以录取，不得歧视。
同案履行及禁止核对
-/
def check_892a2dba3afb_10 : Rule :=
  ⟨"对符合录取条件的刑释解矫人员，学校应当", "予以录取", "不得", "歧视", .mustNot⟩
theorem rule_892a2dba3afb_10 (e : Evidence) :
    review check_892a2dba3afb_10 e = .met ↔ complete check_892a2dba3afb_10 e :=
  met_iff check_892a2dba3afb_10 e
example : tests check_892a2dba3afb_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十四条（节选）　宗教团体、宗教院校、宗教活动场所从事经营活动以及接受捐赠等取得的财产和收入，应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_d24e8c610dab_44 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所从事经营活动以及接受捐赠等取得的财产和收入，应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_d24e8c610dab_44 (e : Evidence) :
    review check_d24e8c610dab_44 e = .met ↔ complete check_d24e8c610dab_44 e :=
  met_iff check_d24e8c610dab_44 e
example : tests check_d24e8c610dab_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十一条（节选）　各级人民政府在财政预算内应当保障用于农业技术推广的资金，并逐年增长。
同案两步履行核对
-/
def check_ddc7d9b8d56c_21 : Rule :=
  ⟨"各级人民政府在财政预算内应当", "保障用于农业技术推广的资金", "并", "逐年增长", .must⟩
theorem rule_ddc7d9b8d56c_21 (e : Evidence) :
    review check_ddc7d9b8d56c_21 e = .met ↔ complete check_ddc7d9b8d56c_21 e :=
  met_iff check_ddc7d9b8d56c_21 e
example : tests check_ddc7d9b8d56c_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十一条（节选）　农民专业合作社对于国家财政直接补助形成的财产和他人捐赠的财产，应当建立单独的台账，并接受有关部门的审计或者捐赠人的监督。
同案两步履行核对
-/
def check_e04cbaf9dbe2_21 : Rule :=
  ⟨"农民专业合作社对于国家财政直接补助形成的财产和他人捐赠的财产，应当", "建立单独的台账", "并", "接受有关部门的审计或者捐赠人的监督", .must⟩
theorem rule_e04cbaf9dbe2_21 (e : Evidence) :
    review check_e04cbaf9dbe2_21 e = .met ↔ complete check_e04cbaf9dbe2_21 e :=
  met_iff check_e04cbaf9dbe2_21 e
example : tests check_e04cbaf9dbe2_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第四条（节选）　市人民政府各部门，区人民政府及其各部门和乡、镇人民政府的财政收支，国有的金融机构和企业事业组织的财务收支，以及其他依照法律、行政法规和本条例规定应当接受审计的财政收支、财务收支，依法接受审计监督。
并列行动分别核对
-/
def check_6bc15019d46f_4 : Rule :=
  ⟨"市人民政府各部门，区人民政府及其各部门和乡、镇人民政府的财政收支，国有的金融机构和企业事业组织的财务收支，以及其他依照法律、行政法规和本条例规定应当", "接受审计的财政收支、财务收支", "", "依法接受审计监督", .must⟩
theorem rule_6bc15019d46f_4 (e : Evidence) :
    review check_6bc15019d46f_4 e = .met ↔ complete check_6bc15019d46f_4 e :=
  met_iff check_6bc15019d46f_4 e
example : tests check_6bc15019d46f_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第四十五条（节选）　市建设行政管理部门或者其他有关部门应当加强对审查机构和审查人员的监督检查，并定期公开监督检查结果。
同案两步履行核对
-/
def check_0520e5e1d2ae_45 : Rule :=
  ⟨"市建设行政管理部门或者其他有关部门应当", "加强对审查机构和审查人员的监督检查", "并", "定期公开监督检查结果", .must⟩
theorem rule_0520e5e1d2ae_45 (e : Evidence) :
    review check_0520e5e1d2ae_45 e = .met ↔ complete check_0520e5e1d2ae_45 e :=
  met_iff check_0520e5e1d2ae_45 e
example : tests check_0520e5e1d2ae_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十条（节选）　在营业性文化娱乐场所演出，当事人各方应当就演出内容、时间、场次、收入分成以及违约责任等签订书面演出合同，并向市或者区、县文化行政管理部门备案。
同案两步履行核对
-/
def check_108575d75441_20 : Rule :=
  ⟨"在营业性文化娱乐场所演出，当事人各方应当", "就演出内容、时间、场次、收入分成以及违约责任等签订书面演出合同", "并", "向市或者区、县文化行政管理部门备案", .must⟩
theorem rule_108575d75441_20 (e : Evidence) :
    review check_108575d75441_20 e = .met ↔ complete check_108575d75441_20 e :=
  met_iff check_108575d75441_20 e
example : tests check_108575d75441_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十八条（节选）　本市有关部门应当做好进口博览会志愿者招募、培训、管理、嘉许等工作，依法保障志愿者权益。
并列行动分别核对
-/
def check_ef47906d77e0_18 : Rule :=
  ⟨"本市有关部门应当", "做好进口博览会志愿者招募、培训、管理、嘉许等工作", "", "依法保障志愿者权益", .must⟩
theorem rule_ef47906d77e0_18 (e : Evidence) :
    review check_ef47906d77e0_18 e = .met ↔ complete check_ef47906d77e0_18 e :=
  met_iff check_ef47906d77e0_18 e
example : tests check_ef47906d77e0_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十九条（节选）　市综合档案馆应当收集本市其他档案馆或者档案保管单位的开放档案目录，并依法向社会公布。
同案两步履行核对
-/
def check_d5645e67f5b6_29 : Rule :=
  ⟨"市综合档案馆应当", "收集本市其他档案馆或者档案保管单位的开放档案目录", "并", "依法向社会公布", .must⟩
theorem rule_d5645e67f5b6_29 (e : Evidence) :
    review check_d5645e67f5b6_29 e = .met ↔ complete check_d5645e67f5b6_29 e :=
  met_iff check_d5645e67f5b6_29 e
example : tests check_d5645e67f5b6_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三条（节选）　对消费者合法权益的保护应当方便消费者行使权利，并与社会经济发展的水平相适应。
同案两步履行核对
-/
def check_f4f5dee5a30b_3 : Rule :=
  ⟨"对消费者合法权益的保护应当", "方便消费者行使权利", "并", "与社会经济发展的水平相适应", .must⟩
theorem rule_f4f5dee5a30b_3 (e : Evidence) :
    review check_f4f5dee5a30b_3 e = .met ↔ complete check_f4f5dee5a30b_3 e :=
  met_iff check_f4f5dee5a30b_3 e
example : tests check_f4f5dee5a30b_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十一条（节选）　消防车、消防艇前往执行火灾扑救或者应急救援任务，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和指挥信号的限制，其他车辆、船舶以及行人应当让行，不得穿插超越。
同案履行及禁止核对
-/
def check_7fa2c991aff9_61 : Rule :=
  ⟨"消防车、消防艇前往执行火灾扑救或者应急救援任务，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和指挥信号的限制，其他车辆、船舶以及行人应当", "让行", "不得", "穿插超越", .mustNot⟩
theorem rule_7fa2c991aff9_61 (e : Evidence) :
    review check_7fa2c991aff9_61 e = .met ↔ complete check_7fa2c991aff9_61 e :=
  met_iff check_7fa2c991aff9_61 e
example : tests check_7fa2c991aff9_61 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十四条（节选）　生产、经营清真食品的企业和个体工商户不再生产、经营清真食品的，应当向市或者区、县民族事务行政主管部门和商业行政主管部门备案，并将清真标志牌交回原核发部门；
同案两步履行核对
-/
def check_75d74e810280_14 : Rule :=
  ⟨"生产、经营清真食品的企业和个体工商户不再生产、经营清真食品的，应当", "向市或者区、县民族事务行政主管部门和商业行政主管部门备案", "并", "将清真标志牌交回原核发部门", .must⟩
theorem rule_75d74e810280_14 (e : Evidence) :
    review check_75d74e810280_14 e = .met ↔ complete check_75d74e810280_14 e :=
  met_iff check_75d74e810280_14 e
example : tests check_75d74e810280_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十六条（节选）　清真食品的主辅原料应当符合清真要求，并附有效证明。
同案两步履行核对
-/
def check_75d74e810280_16 : Rule :=
  ⟨"清真食品的主辅原料应当", "符合清真要求", "并", "附有效证明", .must⟩
theorem rule_75d74e810280_16 (e : Evidence) :
    review check_75d74e810280_16 e = .met ↔ complete check_75d74e810280_16 e :=
  met_iff check_75d74e810280_16 e
example : tests check_75d74e810280_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十七条（节选）　清真食品的运输车辆、计量器具、储藏容器和加工、储存、销售的场地应当保证专用，不得运送、称量、存放清真禁忌食品或者物品。
同案履行及禁止核对
-/
def check_75d74e810280_17 : Rule :=
  ⟨"清真食品的运输车辆、计量器具、储藏容器和加工、储存、销售的场地应当", "保证专用", "不得", "运送、称量、存放清真禁忌食品或者物品", .mustNot⟩
theorem rule_75d74e810280_17 (e : Evidence) :
    review check_75d74e810280_17 e = .met ↔ complete check_75d74e810280_17 e :=
  met_iff check_75d74e810280_17 e
example : tests check_75d74e810280_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十八条（节选）　市公共信用信息服务中心应当制定并公布服务规范,合理设置公共信用信息查询窗口，向社会提供便捷的查询服务。
并列行动分别核对
-/
def check_a75a1106ebe2_18 : Rule :=
  ⟨"市公共信用信息服务中心应当", "制定并公布服务规范,合理设置公共信用信息查询窗口", "", "向社会提供便捷的查询服务", .must⟩
theorem rule_a75a1106ebe2_18 (e : Evidence) :
    review check_a75a1106ebe2_18 e = .met ↔ complete check_a75a1106ebe2_18 e :=
  met_iff check_a75a1106ebe2_18 e
example : tests check_a75a1106ebe2_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十八条（节选）　区、乡镇人民政府以及街道办事处应当加强辖区内红色旧址、遗址、纪念设施或者场所的秩序管理，并对周边道路、街区景观进行环境综合整治。
同案两步履行核对
-/
def check_37432314a98e_38 : Rule :=
  ⟨"区、乡镇人民政府以及街道办事处应当", "加强辖区内红色旧址、遗址、纪念设施或者场所的秩序管理", "并", "对周边道路、街区景观进行环境综合整治", .must⟩
theorem rule_37432314a98e_38 (e : Evidence) :
    review check_37432314a98e_38 e = .met ↔ complete check_37432314a98e_38 e :=
  met_iff check_37432314a98e_38 e
example : tests check_37432314a98e_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第五条（节选）　开发区内的企业、单位和个人，必须遵守中华人民共和国法律、法规，不得损害社会公共利益。
同案履行及禁止核对
-/
def check_7e9c7fa3b794_5 : Rule :=
  ⟨"开发区内的企业、单位和个人，必须", "遵守中华人民共和国法律、法规", "不得", "损害社会公共利益", .mustNot⟩
theorem rule_7e9c7fa3b794_5 (e : Evidence) :
    review check_7e9c7fa3b794_5 e = .met ↔ complete check_7e9c7fa3b794_5 e :=
  met_iff check_7e9c7fa3b794_5 e
example : tests check_7e9c7fa3b794_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十七条（节选）　企业、农村集体经济组织以及其他组织自行投资建设的防汛工程设施，应当符合本条例有关防汛工程设施建设、养护运行、安全鉴定、保护管理、设施废除等规定，并接受水行政主管部门的监督管理。
同案两步履行核对
-/
def check_80cb2a349fed_27 : Rule :=
  ⟨"企业、农村集体经济组织以及其他组织自行投资建设的防汛工程设施，应当", "符合本条例有关防汛工程设施建设、养护运行、安全鉴定、保护管理、设施废除等规定", "并", "接受水行政主管部门的监督管理", .must⟩
theorem rule_80cb2a349fed_27 (e : Evidence) :
    review check_80cb2a349fed_27 e = .met ↔ complete check_80cb2a349fed_27 e :=
  met_iff check_80cb2a349fed_27 e
example : tests check_80cb2a349fed_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十七条（节选）　储备的防汛抢险物资，应当加强管理，及时做好回收和补充工作。
并列行动分别核对
-/
def check_80cb2a349fed_47 : Rule :=
  ⟨"储备的防汛抢险物资，应当", "加强管理", "", "及时做好回收和补充工作", .must⟩
theorem rule_80cb2a349fed_47 (e : Evidence) :
    review check_80cb2a349fed_47 e = .met ↔ complete check_80cb2a349fed_47 e :=
  met_iff check_80cb2a349fed_47 e
example : tests check_80cb2a349fed_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十九条（节选）　人民检察院对在工作中发现或者其他部门移送的涉及未成年人不良行为、严重不良行为和违法犯罪行为的线索，应当依法办理，并督促未成年人的父母或者其他监护人、学校、居民委员会、村民委员会、相关部门对未成年人进行帮助和教育；
同案两步履行核对
-/
def check_861079669184_29 : Rule :=
  ⟨"人民检察院对在工作中发现或者其他部门移送的涉及未成年人不良行为、严重不良行为和违法犯罪行为的线索，应当", "依法办理", "并", "督促未成年人的父母或者其他监护人、学校、居民委员会、村民委员会、相关部门对未成年人进行帮助和教育", .must⟩
theorem rule_861079669184_29 (e : Evidence) :
    review check_861079669184_29 e = .met ↔ complete check_861079669184_29 e :=
  met_iff check_861079669184_29 e
example : tests check_861079669184_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第十条（节选）　在本市设立高等学校，应当具备法律法规规定的条件，并符合国家战略、本市城市功能定位以及本市高等教育发展规划。
同案两步履行核对
-/
def check_5afeaa5b644d_10 : Rule :=
  ⟨"在本市设立高等学校，应当", "具备法律法规规定的条件", "并", "符合国家战略、本市城市功能定位以及本市高等教育发展规划", .must⟩
theorem rule_5afeaa5b644d_10 (e : Evidence) :
    review check_5afeaa5b644d_10 e = .met ↔ complete check_5afeaa5b644d_10 e :=
  met_iff check_5afeaa5b644d_10 e
example : tests check_5afeaa5b644d_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十四条（节选）　滨水公共空间内的指示标识设施应当完整、连续，并按照规定标注符合译写规范或者通行惯例的外国文字。
同案两步履行核对
-/
def check_4eb9d9312d05_34 : Rule :=
  ⟨"滨水公共空间内的指示标识设施应当", "完整、连续", "并", "按照规定标注符合译写规范或者通行惯例的外国文字", .must⟩
theorem rule_4eb9d9312d05_34 (e : Evidence) :
    review check_4eb9d9312d05_34 e = .met ↔ complete check_4eb9d9312d05_34 e :=
  met_iff check_4eb9d9312d05_34 e
example : tests check_4eb9d9312d05_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
