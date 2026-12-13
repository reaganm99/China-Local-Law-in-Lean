import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十七条（节选）　下列流动人员的人事档案可以由县级以上人事行政部门所属的人才交流机构负责管理：（一）流动到外商投资企业、乡镇企业、私营企业的人员；（二）辞职、辞退的人员；（三）自动离职或者被单位除名的人员。
列举事项的分项归属
-/
def check_0f5246af47fb_17 : Rule :=
  ⟨"下列流动人员的人事档案可以由县级以上人事行政部门所属的人才交流机构负责管理：", .candidate, ["流动到外商投资企业、乡镇企业、私营企业的人员", "辞职、辞退的人员", "自动离职或者被单位除名的人员"]⟩
theorem rule_0f5246af47fb_17 (e : Evidence) :
    confirmed check_0f5246af47fb_17 e = true ↔ e.sameCase = true ∧ e.common check_0f5246af47fb_17.head = .yes ∧
      (∃ s ∈ check_0f5246af47fb_17.items, matched check_0f5246af47fb_17 e s = true) ∧
      (requiresAll check_0f5246af47fb_17.mode = true → ∀ s ∈ check_0f5246af47fb_17.items, accounted check_0f5246af47fb_17 e s = true) :=
  confirmed_iff check_0f5246af47fb_17 e
set_option maxRecDepth 4096 in
example : tests check_0f5246af47fb_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第四条（节选）　人才资源开发的重点是：（一）在国内外有较高声誉的人才；（二）在省内各学科或者技术领域具有领先水平的学术技术带头人及其起骨干作用的后备人才、创新人才；（三）能力和业绩突出的公务员、企业事业单位的中级和高级管理人才；（四）在省内具有较高水平的高技能人才和农村实用人才；（五）民族民间文化人才；（六）本省经济社会发展急需的其他人才。
列举事项的分项归属
-/
def check_f96a3e24ac96_4 : Rule :=
  ⟨"人才资源开发的重点是：", .candidate, ["在国内外有较高声誉的人才", "在省内各学科或者技术领域具有领先水平的学术技术带头人及其起骨干作用的后备人才、创新人才", "能力和业绩突出的公务员、企业事业单位的中级和高级管理人才", "在省内具有较高水平的高技能人才和农村实用人才", "民族民间文化人才", "本省经济社会发展急需的其他人才"]⟩
theorem rule_f96a3e24ac96_4 (e : Evidence) :
    confirmed check_f96a3e24ac96_4 e = true ↔ e.sameCase = true ∧ e.common check_f96a3e24ac96_4.head = .yes ∧
      (∃ s ∈ check_f96a3e24ac96_4.items, matched check_f96a3e24ac96_4 e s = true) ∧
      (requiresAll check_f96a3e24ac96_4.mode = true → ∀ s ∈ check_f96a3e24ac96_4.items, accounted check_f96a3e24ac96_4 e s = true) :=
  confirmed_iff check_f96a3e24ac96_4 e
set_option maxRecDepth 4096 in
example : tests check_f96a3e24ac96_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十条（节选）　下列人才的评价重点为：（一）公务员重在工作实绩考核和群众认可；（二）专业技术人才重在社会和业内认可及相关领域的创新、创业实绩考核；（三）企业经营管理人才重在市场和出资者认可及经营管理业绩考核；（四）技能人才重在各专业的操作技能和实践创新技能及工作业绩考核；（五）农村实用人才重在农业技术推广和劳动生产率、经济效益提高及农村市场开拓实绩考核；（六）民族民间文化人才重在通晓民族民间文化活动内涵、形式、组织、规程，熟练掌握民族民间传统文化技艺，收藏民族民间珍贵文献、实物、资料的考核；（七）其他急需人才和特殊人才根据本省经济社会发展需要与其能力、贡献、业绩单列评价。
列举事项的分项归属
-/
def check_f96a3e24ac96_20 : Rule :=
  ⟨"下列人才的评价重点为：", .candidate, ["公务员重在工作实绩考核和群众认可", "专业技术人才重在社会和业内认可及相关领域的创新、创业实绩考核", "企业经营管理人才重在市场和出资者认可及经营管理业绩考核", "技能人才重在各专业的操作技能和实践创新技能及工作业绩考核", "农村实用人才重在农业技术推广和劳动生产率、经济效益提高及农村市场开拓实绩考核", "民族民间文化人才重在通晓民族民间文化活动内涵、形式、组织、规程，熟练掌握民族民间传统文化技艺，收藏民族民间珍贵文献、实物、资料的考核", "其他急需人才和特殊人才根据本省经济社会发展需要与其能力、贡献、业绩单列评价"]⟩
theorem rule_f96a3e24ac96_20 (e : Evidence) :
    confirmed check_f96a3e24ac96_20 e = true ↔ e.sameCase = true ∧ e.common check_f96a3e24ac96_20.head = .yes ∧
      (∃ s ∈ check_f96a3e24ac96_20.items, matched check_f96a3e24ac96_20 e s = true) ∧
      (requiresAll check_f96a3e24ac96_20.mode = true → ∀ s ∈ check_f96a3e24ac96_20.items, accounted check_f96a3e24ac96_20 e s = true) :=
  confirmed_iff check_f96a3e24ac96_20 e
set_option maxRecDepth 4096 in
example : tests check_f96a3e24ac96_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止和解释地方性法规；（二）需要由省人大及其常委会决定的涉及法律、法规贯彻实施中的重大问题；（三）涉及省人大及其常委会决议、决定在贯彻实施中的重大问题；（四）应当由省人大及其常委会列入会议议程进行审议、决定或者批准的其他事项。
列举事项的分项归属
-/
def check_e9109e2158a0_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止和解释地方性法规", "需要由省人大及其常委会决定的涉及法律、法规贯彻实施中的重大问题", "涉及省人大及其常委会决议、决定在贯彻实施中的重大问题", "应当由省人大及其常委会列入会议议程进行审议、决定或者批准的其他事项"]⟩
theorem rule_e9109e2158a0_5 (e : Evidence) :
    confirmed check_e9109e2158a0_5 e = true ↔ e.sameCase = true ∧ e.common check_e9109e2158a0_5.head = .yes ∧
      (∃ s ∈ check_e9109e2158a0_5.items, matched check_e9109e2158a0_5 e s = true) ∧
      (requiresAll check_e9109e2158a0_5.mode = true → ∀ s ∈ check_e9109e2158a0_5.items, accounted check_e9109e2158a0_5 e s = true) :=
  confirmed_iff check_e9109e2158a0_5 e
set_option maxRecDepth 4096 in
example : tests check_e9109e2158a0_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十三条（节选）　省人大常委会对经济运行情况监督的重点为：（一）经济运行总体情况；（二）主要经济指标完成情况；（三）经济运行中存在的主要问题及解决措施；（四）经济运行中国家调控政策措施的落实情况。
列举事项的分项归属
-/
def check_45e8c844b237_23 : Rule :=
  ⟨"省人大常委会对经济运行情况监督的重点为：", .candidate, ["经济运行总体情况", "主要经济指标完成情况", "经济运行中存在的主要问题及解决措施", "经济运行中国家调控政策措施的落实情况"]⟩
theorem rule_45e8c844b237_23 (e : Evidence) :
    confirmed check_45e8c844b237_23 e = true ↔ e.sameCase = true ∧ e.common check_45e8c844b237_23.head = .yes ∧
      (∃ s ∈ check_45e8c844b237_23.items, matched check_45e8c844b237_23 e s = true) ∧
      (requiresAll check_45e8c844b237_23.mode = true → ∀ s ∈ check_45e8c844b237_23.items, accounted check_45e8c844b237_23 e s = true) :=
  confirmed_iff check_45e8c844b237_23 e
set_option maxRecDepth 4096 in
example : tests check_45e8c844b237_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十三条（节选）　劳动监察的内容：（一）用人单位内部的劳动和社会保障制度的制定和执行情况；（二）招用劳动者的情况；（三）订立与履行劳动合同和集体合同的情况；（四）遵守工作时间和休息休假制度的情况；（五）支付工资的情况；（六）女职工、未成年工和残疾人员劳动权益的保障情况；（七）参加社会保险和缴纳社会保险费的情况；（八）遵守职业介绍、职业培训规定的情况；（九）收取抵押金的情况；（十）法律、法规规定的其他内容。
列举事项的分项归属
-/
def check_3721f41a2614_13 : Rule :=
  ⟨"劳动监察的内容：", .candidate, ["用人单位内部的劳动和社会保障制度的制定和执行情况", "招用劳动者的情况", "订立与履行劳动合同和集体合同的情况", "遵守工作时间和休息休假制度的情况", "支付工资的情况", "女职工、未成年工和残疾人员劳动权益的保障情况", "参加社会保险和缴纳社会保险费的情况", "遵守职业介绍、职业培训规定的情况", "收取抵押金的情况", "法律、法规规定的其他内容"]⟩
theorem rule_3721f41a2614_13 (e : Evidence) :
    confirmed check_3721f41a2614_13 e = true ↔ e.sameCase = true ∧ e.common check_3721f41a2614_13.head = .yes ∧
      (∃ s ∈ check_3721f41a2614_13.items, matched check_3721f41a2614_13 e s = true) ∧
      (requiresAll check_3721f41a2614_13.mode = true → ∀ s ∈ check_3721f41a2614_13.items, accounted check_3721f41a2614_13 e s = true) :=
  confirmed_iff check_3721f41a2614_13 e
set_option maxRecDepth 4096 in
example : tests check_3721f41a2614_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十一条（节选）　选区领导小组在选举日前的准备工作：（一）对选民名单再次进行核对；（二）投票选举的程序安排；（三）印制选票，制作票箱；（四）宣传投票选举的注意事项，动员选民参加选举。
列举事项的分项归属
-/
def check_dbd3652ddcc7_41 : Rule :=
  ⟨"选区领导小组在选举日前的准备工作：", .candidate, ["对选民名单再次进行核对", "投票选举的程序安排", "印制选票，制作票箱", "宣传投票选举的注意事项，动员选民参加选举"]⟩
theorem rule_dbd3652ddcc7_41 (e : Evidence) :
    confirmed check_dbd3652ddcc7_41 e = true ↔ e.sameCase = true ∧ e.common check_dbd3652ddcc7_41.head = .yes ∧
      (∃ s ∈ check_dbd3652ddcc7_41.items, matched check_dbd3652ddcc7_41 e s = true) ∧
      (requiresAll check_dbd3652ddcc7_41.mode = true → ∀ s ∈ check_dbd3652ddcc7_41.items, accounted check_dbd3652ddcc7_41 e s = true) :=
  confirmed_iff check_dbd3652ddcc7_41 e
set_option maxRecDepth 4096 in
example : tests check_dbd3652ddcc7_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十条（节选）　下列材料可以作为申请人身安全保护令的证明材料：（一）出警记录、告诫书、伤情鉴定意见、诊疗记录；（二）证人证言、加害人保证书；（三）文档、图片、手机短信、电子邮件、即时通信记录等电子数据和视听资料；（四）其他可以作为申请人身安全保护令的证明材料。
列举事项的分项归属
-/
def check_169c35ea7c19_40 : Rule :=
  ⟨"下列材料可以作为申请人身安全保护令的证明材料：", .candidate, ["出警记录、告诫书、伤情鉴定意见、诊疗记录", "证人证言、加害人保证书", "文档、图片、手机短信、电子邮件、即时通信记录等电子数据和视听资料", "其他可以作为申请人身安全保护令的证明材料"]⟩
theorem rule_169c35ea7c19_40 (e : Evidence) :
    confirmed check_169c35ea7c19_40 e = true ↔ e.sameCase = true ∧ e.common check_169c35ea7c19_40.head = .yes ∧
      (∃ s ∈ check_169c35ea7c19_40.items, matched check_169c35ea7c19_40 e s = true) ∧
      (requiresAll check_169c35ea7c19_40.mode = true → ∀ s ∈ check_169c35ea7c19_40.items, accounted check_169c35ea7c19_40 e s = true) :=
  confirmed_iff check_169c35ea7c19_40 e
set_option maxRecDepth 4096 in
example : tests check_169c35ea7c19_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第八条（节选）　其主要内容为：（一）发展基础和条件；（二）区域定位、发展战略和目标；（三）区域发展的空间结构框架；（四）区域基础设施、产业布局、市场体系、公共服务、城乡建设、生态建设和环境保护等一体化发展的重点内容；（五）区域协调机制等规划实施的保障措施。
列举事项的分项归属
-/
def check_d41f376829e3_8 : Rule :=
  ⟨"其主要内容为：", .candidate, ["发展基础和条件", "区域定位、发展战略和目标", "区域发展的空间结构框架", "区域基础设施、产业布局、市场体系、公共服务、城乡建设、生态建设和环境保护等一体化发展的重点内容", "区域协调机制等规划实施的保障措施"]⟩
theorem rule_d41f376829e3_8 (e : Evidence) :
    confirmed check_d41f376829e3_8 e = true ↔ e.sameCase = true ∧ e.common check_d41f376829e3_8.head = .yes ∧
      (∃ s ∈ check_d41f376829e3_8.items, matched check_d41f376829e3_8 e s = true) ∧
      (requiresAll check_d41f376829e3_8.mode = true → ∀ s ∈ check_d41f376829e3_8.items, accounted check_d41f376829e3_8 e s = true) :=
  confirmed_iff check_d41f376829e3_8 e
set_option maxRecDepth 4096 in
example : tests check_d41f376829e3_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第九条（节选）　下列领域可以编制专项发展规划：（一）基础设施建设；（二）重要资源的开发利用和保护；（三）生态建设、环境保护和防灾减灾；（四）公共事业和公共服务；（五）产业发展和结构调整；（六）体制改革和对外开放；（七）法律、法规规定和县级以上人民政府确定的其他领域。
列举事项的分项归属
-/
def check_d41f376829e3_9 : Rule :=
  ⟨"下列领域可以编制专项发展规划：", .candidate, ["基础设施建设", "重要资源的开发利用和保护", "生态建设、环境保护和防灾减灾", "公共事业和公共服务", "产业发展和结构调整", "体制改革和对外开放", "法律、法规规定和县级以上人民政府确定的其他领域"]⟩
theorem rule_d41f376829e3_9 (e : Evidence) :
    confirmed check_d41f376829e3_9 e = true ↔ e.sameCase = true ∧ e.common check_d41f376829e3_9.head = .yes ∧
      (∃ s ∈ check_d41f376829e3_9.items, matched check_d41f376829e3_9 e s = true) ∧
      (requiresAll check_d41f376829e3_9.mode = true → ∀ s ∈ check_d41f376829e3_9.items, accounted check_d41f376829e3_9 e s = true) :=
  confirmed_iff check_d41f376829e3_9 e
set_option maxRecDepth 4096 in
example : tests check_d41f376829e3_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第十二条（节选）　申请司法鉴定执业的人员，应当具备下列条件之一：（一）具有与所申请从事司法鉴定业务相关的高级专业技术职称；（二）具有与所申请从事司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关专业工作5年以上经历；（三）申请从事经验鉴定型或者技能鉴定型司法鉴定业务的，应当具备相关专业工作10年以上经历，具有较强的专业技能。
择一事由的触发
-/
def check_1e78d0a27883_12 : Rule :=
  ⟨"申请司法鉴定执业的人员，应当具备下列条件之一：", .reason, ["具有与所申请从事司法鉴定业务相关的高级专业技术职称", "具有与所申请从事司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关专业工作5年以上经历", "申请从事经验鉴定型或者技能鉴定型司法鉴定业务的，应当具备相关专业工作10年以上经历，具有较强的专业技能"]⟩
theorem rule_1e78d0a27883_12 (e : Evidence) :
    confirmed check_1e78d0a27883_12 e = true ↔ e.sameCase = true ∧ e.common check_1e78d0a27883_12.head = .yes ∧
      (∃ s ∈ check_1e78d0a27883_12.items, matched check_1e78d0a27883_12 e s = true) ∧
      (requiresAll check_1e78d0a27883_12.mode = true → ∀ s ∈ check_1e78d0a27883_12.items, accounted check_1e78d0a27883_12 e s = true) :=
  confirmed_iff check_1e78d0a27883_12 e
set_option maxRecDepth 4096 in
example : tests check_1e78d0a27883_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第四条（节选）　代表资格审查委员会的职责：（一）依法审查补选的本级本届人民代表大会代表和选举的本级下一届人民代表大会代表的代表资格是否有效；（二）审查本级人民代表大会代表暂时停止执行代表职务和代表资格终止是否符合法律规定；（三）办理本级人民代表大会常务委员会或者乡级人民代表大会主席团交办的有关事项。
职责清单中适用项目的记录
-/
def check_123ccfc81673_4 : Rule :=
  ⟨"代表资格审查委员会的职责：", .role, ["依法审查补选的本级本届人民代表大会代表和选举的本级下一届人民代表大会代表的代表资格是否有效", "审查本级人民代表大会代表暂时停止执行代表职务和代表资格终止是否符合法律规定", "办理本级人民代表大会常务委员会或者乡级人民代表大会主席团交办的有关事项"]⟩
theorem rule_123ccfc81673_4 (e : Evidence) :
    confirmed check_123ccfc81673_4 e = true ↔ e.sameCase = true ∧ e.common check_123ccfc81673_4.head = .yes ∧
      (∃ s ∈ check_123ccfc81673_4.items, matched check_123ccfc81673_4 e s = true) ∧
      (requiresAll check_123ccfc81673_4.mode = true → ∀ s ∈ check_123ccfc81673_4.items, accounted check_123ccfc81673_4 e s = true) :=
  confirmed_iff check_123ccfc81673_4 e
set_option maxRecDepth 4096 in
example : tests check_123ccfc81673_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十五条（节选）　失业人员同时具备下列条件可以领取失业保险金：（一）按照规定参加失业保险，所在用人单位和本人已履行缴费义务累计满1年的；（二）非因本人意愿中断就业的；（三）已办理失业登记，并有求职要求的。
列举事项的分项归属
-/
def check_5613db692789_15 : Rule :=
  ⟨"失业人员同时具备下列条件可以领取失业保险金：", .candidate, ["按照规定参加失业保险，所在用人单位和本人已履行缴费义务累计满1年的", "非因本人意愿中断就业的", "已办理失业登记，并有求职要求的"]⟩
theorem rule_5613db692789_15 (e : Evidence) :
    confirmed check_5613db692789_15 e = true ↔ e.sameCase = true ∧ e.common check_5613db692789_15.head = .yes ∧
      (∃ s ∈ check_5613db692789_15.items, matched check_5613db692789_15 e s = true) ∧
      (requiresAll check_5613db692789_15.mode = true → ∀ s ∈ check_5613db692789_15.items, accounted check_5613db692789_15 e s = true) :=
  confirmed_iff check_5613db692789_15 e
set_option maxRecDepth 4096 in
example : tests check_5613db692789_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十六条（节选）　村务监督委员会的主要职责:（一）督促村民委员会建立、健全村民自治的各项制度，参与制定本村集体经济的财务计划和各项财务管理制度；（二）检查、督促村民委员会和村民小组落实村民会议、村民代表会议作出的决定；（三）监督村、村民小组集体经济负责人和财会人员执行财务制度、遵守财经纪律的情况，检查、审核财务账目及相关的经济活动事项；（四）检查、监督村民委员会村务公开和村民小组组务公开的内容、时间、形式和程序；（五）反映村民的合理意见、建议，督促村民委员会、村民小组及时办理；（六）主持村民会议或者村民代表会议对村民委员会成员以及聘用人员的民主评议，受理罢免村民委员会成员的有关事项。
职责清单中适用项目的记录
-/
def check_338b9f9fd12f_16 : Rule :=
  ⟨"村务监督委员会的主要职责:", .role, ["督促村民委员会建立、健全村民自治的各项制度，参与制定本村集体经济的财务计划和各项财务管理制度", "检查、督促村民委员会和村民小组落实村民会议、村民代表会议作出的决定", "监督村、村民小组集体经济负责人和财会人员执行财务制度、遵守财经纪律的情况，检查、审核财务账目及相关的经济活动事项", "检查、监督村民委员会村务公开和村民小组组务公开的内容、时间、形式和程序", "反映村民的合理意见、建议，督促村民委员会、村民小组及时办理", "主持村民会议或者村民代表会议对村民委员会成员以及聘用人员的民主评议，受理罢免村民委员会成员的有关事项"]⟩
theorem rule_338b9f9fd12f_16 (e : Evidence) :
    confirmed check_338b9f9fd12f_16 e = true ↔ e.sameCase = true ∧ e.common check_338b9f9fd12f_16.head = .yes ∧
      (∃ s ∈ check_338b9f9fd12f_16.items, matched check_338b9f9fd12f_16 e s = true) ∧
      (requiresAll check_338b9f9fd12f_16.mode = true → ∀ s ∈ check_338b9f9fd12f_16.items, accounted check_338b9f9fd12f_16 e s = true) :=
  confirmed_iff check_338b9f9fd12f_16 e
set_option maxRecDepth 4096 in
example : tests check_338b9f9fd12f_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十五条（节选）　村民小组组长、副组长的主要职责:（一）为本小组村民生产、生活提供服务，管理本小组财务；（二）传达和执行村民委员会作出的有关决定，组织完成村民委员会下达的工作任务；（三）听取并反映本小组村民的意见、建议；（四）召集村民小组会议讨论决定属于小组集体所有的土地、企业、其他财产的经营管理和公益事项的办理以及其他有关事项。
职责清单中适用项目的记录
-/
def check_338b9f9fd12f_25 : Rule :=
  ⟨"村民小组组长、副组长的主要职责:", .role, ["为本小组村民生产、生活提供服务，管理本小组财务", "传达和执行村民委员会作出的有关决定，组织完成村民委员会下达的工作任务", "听取并反映本小组村民的意见、建议", "召集村民小组会议讨论决定属于小组集体所有的土地、企业、其他财产的经营管理和公益事项的办理以及其他有关事项"]⟩
theorem rule_338b9f9fd12f_25 (e : Evidence) :
    confirmed check_338b9f9fd12f_25 e = true ↔ e.sameCase = true ∧ e.common check_338b9f9fd12f_25.head = .yes ∧
      (∃ s ∈ check_338b9f9fd12f_25.items, matched check_338b9f9fd12f_25 e s = true) ∧
      (requiresAll check_338b9f9fd12f_25.mode = true → ∀ s ∈ check_338b9f9fd12f_25.items, accounted check_338b9f9fd12f_25 e s = true) :=
  confirmed_iff check_338b9f9fd12f_25 e
set_option maxRecDepth 4096 in
example : tests check_338b9f9fd12f_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十五条（节选）　下列建设工程勘察、设计，经住房城乡建设行政主管部门或者有关主管部门批准，可以邀请招标发包：（一）技术性、专业性较强，或者环境资源条件特殊的；（二）建设条件受自然因素限制，采用公开招标发包，将影响建设工程实施时机的。
列举事项的分项归属
-/
def check_15849bb47fa9_15 : Rule :=
  ⟨"下列建设工程勘察、设计，经住房城乡建设行政主管部门或者有关主管部门批准，可以邀请招标发包：", .candidate, ["技术性、专业性较强，或者环境资源条件特殊的", "建设条件受自然因素限制，采用公开招标发包，将影响建设工程实施时机的"]⟩
theorem rule_15849bb47fa9_15 (e : Evidence) :
    confirmed check_15849bb47fa9_15 e = true ↔ e.sameCase = true ∧ e.common check_15849bb47fa9_15.head = .yes ∧
      (∃ s ∈ check_15849bb47fa9_15.items, matched check_15849bb47fa9_15 e s = true) ∧
      (requiresAll check_15849bb47fa9_15.mode = true → ∀ s ∈ check_15849bb47fa9_15.items, accounted check_15849bb47fa9_15 e s = true) :=
  confirmed_iff check_15849bb47fa9_15 e
set_option maxRecDepth 4096 in
example : tests check_15849bb47fa9_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第四十二条（节选）　建设行政主管部门、地震工作主管部门和其他有关行业主管部门履行监督检查职责时，有权采取下列措施：（一）对有关单位进行实地检查，了解情况，调查取证；（二）查阅或者复制建设工程抗震设防的有关资料；（三）责令单位和个人停止违法行为；（四）对违法行为进行查处。
列举事项的分项归属
-/
def check_6f45621a6835_42 : Rule :=
  ⟨"建设行政主管部门、地震工作主管部门和其他有关行业主管部门履行监督检查职责时，有权采取下列措施：", .candidate, ["对有关单位进行实地检查，了解情况，调查取证", "查阅或者复制建设工程抗震设防的有关资料", "责令单位和个人停止违法行为", "对违法行为进行查处"]⟩
theorem rule_6f45621a6835_42 (e : Evidence) :
    confirmed check_6f45621a6835_42 e = true ↔ e.sameCase = true ∧ e.common check_6f45621a6835_42.head = .yes ∧
      (∃ s ∈ check_6f45621a6835_42.items, matched check_6f45621a6835_42 e s = true) ∧
      (requiresAll check_6f45621a6835_42.mode = true → ∀ s ∈ check_6f45621a6835_42.items, accounted check_6f45621a6835_42 e s = true) :=
  confirmed_iff check_6f45621a6835_42 e
set_option maxRecDepth 4096 in
example : tests check_6f45621a6835_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十三条（节选）　下列事项由同级机构编制管理机关审批：（一）本行政区域内行政编制和事业编制的总体分配；（二）机关的部分职能、内设机构、人员编制的确定和调整；（三）事业单位职责任务、内设机构、人员编制的确定和调整。
列举事项的分项归属
-/
def check_9e3bf129cc3b_33 : Rule :=
  ⟨"下列事项由同级机构编制管理机关审批：", .candidate, ["本行政区域内行政编制和事业编制的总体分配", "机关的部分职能、内设机构、人员编制的确定和调整", "事业单位职责任务、内设机构、人员编制的确定和调整"]⟩
theorem rule_9e3bf129cc3b_33 (e : Evidence) :
    confirmed check_9e3bf129cc3b_33 e = true ↔ e.sameCase = true ∧ e.common check_9e3bf129cc3b_33.head = .yes ∧
      (∃ s ∈ check_9e3bf129cc3b_33.items, matched check_9e3bf129cc3b_33 e s = true) ∧
      (requiresAll check_9e3bf129cc3b_33.mode = true → ∀ s ∈ check_9e3bf129cc3b_33.items, accounted check_9e3bf129cc3b_33 e s = true) :=
  confirmed_iff check_9e3bf129cc3b_33 e
set_option maxRecDepth 4096 in
example : tests check_9e3bf129cc3b_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第九条（节选）　村民选举委员会的职责:（一）主持村民委员会的选举；（二）宣传、执行有关选举的法律、法规，解答选民询问，受理选民申诉；（三）拟定选举工作实施方案、选举细则，提请村民会议或者村民代表会议讨论通过后公布；（四）确定和培训本村选举工作人员，登记选民，审查、确认选民资格，公布选民名单，发放选民证；（五）公布选举方式、选举日和投票时间、地点；（六）依法组织产生候选人，公布候选人名单，组织候选人介绍履行职责设想；（七）组织投票和计票，确认、公布选举结果；（八）总结、上报选举情况，整理、移交选举档案；（九）办理有关选举工作的其他事项。
职责清单中适用项目的记录
-/
def check_b17795a7fa49_9 : Rule :=
  ⟨"村民选举委员会的职责:", .role, ["主持村民委员会的选举", "宣传、执行有关选举的法律、法规，解答选民询问，受理选民申诉", "拟定选举工作实施方案、选举细则，提请村民会议或者村民代表会议讨论通过后公布", "确定和培训本村选举工作人员，登记选民，审查、确认选民资格，公布选民名单，发放选民证", "公布选举方式、选举日和投票时间、地点", "依法组织产生候选人，公布候选人名单，组织候选人介绍履行职责设想", "组织投票和计票，确认、公布选举结果", "总结、上报选举情况，整理、移交选举档案", "办理有关选举工作的其他事项"]⟩
theorem rule_b17795a7fa49_9 (e : Evidence) :
    confirmed check_b17795a7fa49_9 e = true ↔ e.sameCase = true ∧ e.common check_b17795a7fa49_9.head = .yes ∧
      (∃ s ∈ check_b17795a7fa49_9.items, matched check_b17795a7fa49_9 e s = true) ∧
      (requiresAll check_b17795a7fa49_9.mode = true → ∀ s ∈ check_b17795a7fa49_9.items, accounted check_b17795a7fa49_9 e s = true) :=
  confirmed_iff check_b17795a7fa49_9 e
set_option maxRecDepth 4096 in
example : tests check_b17795a7fa49_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第五条（节选）　以非法占用电能为目的，实施下列不计或者少计电量行为的，属于窃电行为：（一）擅自在供用电设施上接线用电；（二）伪造用电计量装置封印用电；（三）擅自开启计量鉴定机构或经授权的供电企业加封的用电计量装置用电；（四）绕越或者损坏用电计量装置用电；（五）虽不损坏用电计量装置，但致使用电计量装置计量不准或者失效；（六）安装窃电装置用电；（七）采用其他方式窃电。
列举事项的分项归属
-/
def check_14a00067ac08_5 : Rule :=
  ⟨"以非法占用电能为目的，实施下列不计或者少计电量行为的，属于窃电行为：", .candidate, ["擅自在供用电设施上接线用电", "伪造用电计量装置封印用电", "擅自开启计量鉴定机构或经授权的供电企业加封的用电计量装置用电", "绕越或者损坏用电计量装置用电", "虽不损坏用电计量装置，但致使用电计量装置计量不准或者失效", "安装窃电装置用电", "采用其他方式窃电"]⟩
theorem rule_14a00067ac08_5 (e : Evidence) :
    confirmed check_14a00067ac08_5 e = true ↔ e.sameCase = true ∧ e.common check_14a00067ac08_5.head = .yes ∧
      (∃ s ∈ check_14a00067ac08_5.items, matched check_14a00067ac08_5 e s = true) ∧
      (requiresAll check_14a00067ac08_5.mode = true → ∀ s ∈ check_14a00067ac08_5.items, accounted check_14a00067ac08_5 e s = true) :=
  confirmed_iff check_14a00067ac08_5 e
set_option maxRecDepth 4096 in
example : tests check_14a00067ac08_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十条（节选）　有下列行为的，县级以上人民政府及其有关部门可以将其纳入社会诚信体系进行管理：（一）对老年人负有赡养、扶养义务而拒绝赡养、扶养的；（二）歧视、侮辱、虐待或者遗弃老年人的；（三）干涉老年人婚姻自由的；（四）侵害老年人财产权利、居住权利的；（五）其他严重损害老年人权益的。
列举事项的分项归属
-/
def check_7f478852bd49_50 : Rule :=
  ⟨"有下列行为的，县级以上人民政府及其有关部门可以将其纳入社会诚信体系进行管理：", .candidate, ["对老年人负有赡养、扶养义务而拒绝赡养、扶养的", "歧视、侮辱、虐待或者遗弃老年人的", "干涉老年人婚姻自由的", "侵害老年人财产权利、居住权利的", "其他严重损害老年人权益的"]⟩
theorem rule_7f478852bd49_50 (e : Evidence) :
    confirmed check_7f478852bd49_50 e = true ↔ e.sameCase = true ∧ e.common check_7f478852bd49_50.head = .yes ∧
      (∃ s ∈ check_7f478852bd49_50.items, matched check_7f478852bd49_50 e s = true) ∧
      (requiresAll check_7f478852bd49_50.mode = true → ∀ s ∈ check_7f478852bd49_50.items, accounted check_7f478852bd49_50 e s = true) :=
  confirmed_iff check_7f478852bd49_50 e
set_option maxRecDepth 4096 in
example : tests check_7f478852bd49_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第六条（节选）　县以上物价行政主管部门在行政事业性收费管理中的主要职责是:（一）贯彻落实有关行政事业性收费的法律、法规和方针、政策。（二）省物价行政主管部门会同同级财政行政主管部门，负责审批行政事业性收费标准；地、州、市、县物价行政主管部门会同同级财政行政主管部门，负责初审行政事业性收费标准，报上一级物价、财政行政主管部门。（三）省物价行政主管部门配合同级财政行政主管部门审批行政事业性收费项目；地、州、市、县物价行政主管部门配合同级财政行政主管部门初审行政事业性收费项目，报上一级财政、物价行政主管部门。（四）纠正同级政府部门越权制定收费项目或标准的行为。（五）指导、协调、管理各行政事业性收费单位做好收费工作。（六）监督检查行政事业性收费有关的法律、法规的实施，查处违反行政事业性收费管理规定的行为。
职责清单中适用项目的记录
-/
def check_fc47210bdaa4_6 : Rule :=
  ⟨"县以上物价行政主管部门在行政事业性收费管理中的主要职责是:", .role, ["贯彻落实有关行政事业性收费的法律、法规和方针、政策", "省物价行政主管部门会同同级财政行政主管部门，负责审批行政事业性收费标准；地、州、市、县物价行政主管部门会同同级财政行政主管部门，负责初审行政事业性收费标准，报上一级物价、财政行政主管部门", "省物价行政主管部门配合同级财政行政主管部门审批行政事业性收费项目；地、州、市、县物价行政主管部门配合同级财政行政主管部门初审行政事业性收费项目，报上一级财政、物价行政主管部门", "纠正同级政府部门越权制定收费项目或标准的行为", "指导、协调、管理各行政事业性收费单位做好收费工作", "监督检查行政事业性收费有关的法律、法规的实施，查处违反行政事业性收费管理规定的行为"]⟩
theorem rule_fc47210bdaa4_6 (e : Evidence) :
    confirmed check_fc47210bdaa4_6 e = true ↔ e.sameCase = true ∧ e.common check_fc47210bdaa4_6.head = .yes ∧
      (∃ s ∈ check_fc47210bdaa4_6.items, matched check_fc47210bdaa4_6 e s = true) ∧
      (requiresAll check_fc47210bdaa4_6.mode = true → ∀ s ∈ check_fc47210bdaa4_6.items, accounted check_fc47210bdaa4_6 e s = true) :=
  confirmed_iff check_fc47210bdaa4_6 e
set_option maxRecDepth 4096 in
example : tests check_fc47210bdaa4_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第七条（节选）　县以上财政行政主管部门在行政事业性收费管理中的主要职责是:（一）贯彻落实有关行政事业性收费的法律、法规和方针、政策。（二）省财政行政主管部门会同同级物价行政主管部门，审批行政事业性收费项目；地、州、市、县财政行政主管部门会同同级物价行政主管部门，初审行政事业性收费项目，报上一级财政、物价行政主管部门。（三）省财政行政主管部门配合同级物价行政主管部门审批行政事业性收费标准；地、州、市、县财政行政主管部门配合同级物价行政主管部门初审行政事业性收费标准，报上一级物价、财政行政主管部门。（四）负责行政事业性收费票据的管理工作。（五）负责行政事业性收费资金的收、支管理工作。（六）纠正同级政府部门越权制定收费项目或标准的行为。（七）监督检查行政事业性收费有关的法律法规的实施，查处违反行政事业性收费管理规定的行为。
职责清单中适用项目的记录
-/
def check_fc47210bdaa4_7 : Rule :=
  ⟨"县以上财政行政主管部门在行政事业性收费管理中的主要职责是:", .role, ["贯彻落实有关行政事业性收费的法律、法规和方针、政策", "省财政行政主管部门会同同级物价行政主管部门，审批行政事业性收费项目；地、州、市、县财政行政主管部门会同同级物价行政主管部门，初审行政事业性收费项目，报上一级财政、物价行政主管部门", "省财政行政主管部门配合同级物价行政主管部门审批行政事业性收费标准；地、州、市、县财政行政主管部门配合同级物价行政主管部门初审行政事业性收费标准，报上一级物价、财政行政主管部门", "负责行政事业性收费票据的管理工作", "负责行政事业性收费资金的收、支管理工作", "纠正同级政府部门越权制定收费项目或标准的行为", "监督检查行政事业性收费有关的法律法规的实施，查处违反行政事业性收费管理规定的行为"]⟩
theorem rule_fc47210bdaa4_7 (e : Evidence) :
    confirmed check_fc47210bdaa4_7 e = true ↔ e.sameCase = true ∧ e.common check_fc47210bdaa4_7.head = .yes ∧
      (∃ s ∈ check_fc47210bdaa4_7.items, matched check_fc47210bdaa4_7 e s = true) ∧
      (requiresAll check_fc47210bdaa4_7.mode = true → ∀ s ∈ check_fc47210bdaa4_7.items, accounted check_fc47210bdaa4_7 e s = true) :=
  confirmed_iff check_fc47210bdaa4_7 e
set_option maxRecDepth 4096 in
example : tests check_fc47210bdaa4_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第八条（节选）　县级以上人民政府及其所属部门行政执法监督的范围：（一）制定和发布的规范性文件是否合法、适当；（二）具体行政行为是否合法、适当；（三）行政执法组织的执法主体资格及其行使职权是否合法；（四）行政执法的有关制度的执行情况；（五）行政执法人员的执法资格及其执法证件的使用和管理；（六）法律、法规规定的其他应当进行监督的事项。
列举事项的分项归属
-/
def check_c082dad216e7_8 : Rule :=
  ⟨"县级以上人民政府及其所属部门行政执法监督的范围：", .candidate, ["制定和发布的规范性文件是否合法、适当", "具体行政行为是否合法、适当", "行政执法组织的执法主体资格及其行使职权是否合法", "行政执法的有关制度的执行情况", "行政执法人员的执法资格及其执法证件的使用和管理", "法律、法规规定的其他应当进行监督的事项"]⟩
theorem rule_c082dad216e7_8 (e : Evidence) :
    confirmed check_c082dad216e7_8 e = true ↔ e.sameCase = true ∧ e.common check_c082dad216e7_8.head = .yes ∧
      (∃ s ∈ check_c082dad216e7_8.items, matched check_c082dad216e7_8 e s = true) ∧
      (requiresAll check_c082dad216e7_8.mode = true → ∀ s ∈ check_c082dad216e7_8.items, accounted check_c082dad216e7_8 e s = true) :=
  confirmed_iff check_c082dad216e7_8 e
set_option maxRecDepth 4096 in
example : tests check_c082dad216e7_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
