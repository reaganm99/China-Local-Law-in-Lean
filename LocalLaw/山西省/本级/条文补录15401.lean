import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十七条（节选）　用人单位不得招聘下列人员:（一）正在承担国家或者省重点工程、科学研究项目的技术和管理工作的主要人员，未经所在单位或者主管部门同意的;（二）由国家统一派到新疆、西藏等地工作未满轮换年限的;（三）正在从事涉及国家安全、重要机密的工作，或者曾经从事涉及国家安全、重要机密的工作尚在规定保密期的;（四）有违法、违纪嫌疑正在接受审查尚未结案的;（五）由主管部门或者资产控股方任命、委派的管理人员、专业技术人员，未经主管部门或者资产控股方同意的;（六）国家规定有最低服务期限，期限未满的。
连续编号分项核对·列举禁令的行为命中
-/
def check_e0cc60f4ad96_27 : Rule :=
  ⟨"用人单位不得招聘下列人员:", .prohibited, ["正在承担国家或者省重点工程、科学研究项目的技术和管理工作的主要人员，未经所在单位或者主管部门同意的", "由国家统一派到新疆、西藏等地工作未满轮换年限的", "正在从事涉及国家安全、重要机密的工作，或者曾经从事涉及国家安全、重要机密的工作尚在规定保密期的", "有违法、违纪嫌疑正在接受审查尚未结案的", "由主管部门或者资产控股方任命、委派的管理人员、专业技术人员，未经主管部门或者资产控股方同意的", "国家规定有最低服务期限，期限未满的"]⟩
theorem rule_e0cc60f4ad96_27 (e : Evidence) :
    confirmed check_e0cc60f4ad96_27 e = true ↔ e.sameCase = true ∧ e.common check_e0cc60f4ad96_27.head = .yes ∧
      (∃ s ∈ check_e0cc60f4ad96_27.items, matched check_e0cc60f4ad96_27 e s = true) ∧
      (requiresAll check_e0cc60f4ad96_27.mode = true → ∀ s ∈ check_e0cc60f4ad96_27.items, accounted check_e0cc60f4ad96_27 e s = true) :=
  confirmed_iff check_e0cc60f4ad96_27 e
set_option maxRecDepth 4096 in
example : tests check_e0cc60f4ad96_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二十五条（节选）　答复意见应当按照下列要求回复：（一）所提问题已经解决或者所提意见和建议已经采纳、部分采纳的，应当将解决和采纳的情况答复代表；所提问题在本年度内能够基本解决的，应当明确答复代表并尽快解决；所提问题已有规定的，应当明确说明有关情况；（二）所提问题已经列入工作计划、规划的，应当将解决问题的方案、路径和完成时间明确答复代表，并按年度报告办理进展情况；（三）所提问题暂时难以解决，但是对加强和改进工作具有参考价值，拟在工作中研究参考的，应当将有关情况和理由答复代表；所提问题因法律和政策的规定或者目前条件不具备确实无法解决的，应当明确答复代表，并向代表说明原因，做好解释工作。
连续编号分项核对·列举事项的分项归属
-/
def check_3cdd77cc9c63_25 : Rule :=
  ⟨"答复意见应当按照下列要求回复：", .candidate, ["所提问题已经解决或者所提意见和建议已经采纳、部分采纳的，应当将解决和采纳的情况答复代表；所提问题在本年度内能够基本解决的，应当明确答复代表并尽快解决；所提问题已有规定的，应当明确说明有关情况", "所提问题已经列入工作计划、规划的，应当将解决问题的方案、路径和完成时间明确答复代表，并按年度报告办理进展情况", "所提问题暂时难以解决，但是对加强和改进工作具有参考价值，拟在工作中研究参考的，应当将有关情况和理由答复代表；所提问题因法律和政策的规定或者目前条件不具备确实无法解决的，应当明确答复代表，并向代表说明原因，做好解释工作"]⟩
theorem rule_3cdd77cc9c63_25 (e : Evidence) :
    confirmed check_3cdd77cc9c63_25 e = true ↔ e.sameCase = true ∧ e.common check_3cdd77cc9c63_25.head = .yes ∧
      (∃ s ∈ check_3cdd77cc9c63_25.items, matched check_3cdd77cc9c63_25 e s = true) ∧
      (requiresAll check_3cdd77cc9c63_25.mode = true → ∀ s ∈ check_3cdd77cc9c63_25.items, accounted check_3cdd77cc9c63_25 e s = true) :=
  confirmed_iff check_3cdd77cc9c63_25 e
set_option maxRecDepth 4096 in
example : tests check_3cdd77cc9c63_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第六条（节选）　有关机关向常务委员会报告下列重大事项，常务委员会必要时可以作出决议、决定：（一）贯彻执行法律、行政法规、地方性法规和开展的重要执法检查情况；（二）执行省人民代表大会及其常务委员会决议、决定的情况；（三）省本级财政预算执行及其他财政收支的审计工作情况、专项审计调查情况；（四）省本级财政预算执行中的重大问题；（五）国民经济体制改革的重大措施和产业结构调整的重大情况；（六）关系本省经济全局和长远发展或者对生态环境有影响的已经列入国民经济和社会发展计划中的重大工程的建设情况；（七）涉及人民群众切身利益的劳动、住房、社会保障、医疗、分配等制度的重大改革情况以及人民群众普遍关心和迫切要求解决的社会治安、廉政建设等社会热点问题；（八）依法需要向常务委员会报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d67a9f2765f5_6 : Rule :=
  ⟨"有关机关向常务委员会报告下列重大事项，常务委员会必要时可以作出决议、决定：", .candidate, ["贯彻执行法律、行政法规、地方性法规和开展的重要执法检查情况", "执行省人民代表大会及其常务委员会决议、决定的情况", "省本级财政预算执行及其他财政收支的审计工作情况、专项审计调查情况", "省本级财政预算执行中的重大问题", "国民经济体制改革的重大措施和产业结构调整的重大情况", "关系本省经济全局和长远发展或者对生态环境有影响的已经列入国民经济和社会发展计划中的重大工程的建设情况", "涉及人民群众切身利益的劳动、住房、社会保障、医疗、分配等制度的重大改革情况以及人民群众普遍关心和迫切要求解决的社会治安、廉政建设等社会热点问题", "依法需要向常务委员会报告的其他事项"]⟩
theorem rule_d67a9f2765f5_6 (e : Evidence) :
    confirmed check_d67a9f2765f5_6 e = true ↔ e.sameCase = true ∧ e.common check_d67a9f2765f5_6.head = .yes ∧
      (∃ s ∈ check_d67a9f2765f5_6.items, matched check_d67a9f2765f5_6 e s = true) ∧
      (requiresAll check_d67a9f2765f5_6.mode = true → ∀ s ∈ check_d67a9f2765f5_6.items, accounted check_d67a9f2765f5_6 e s = true) :=
  confirmed_iff check_d67a9f2765f5_6 e
set_option maxRecDepth 4096 in
example : tests check_d67a9f2765f5_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第七条（节选）　下列重大事项报常务委员会备案：（一）省人民政府工作部门设定、变更的实施方案；（二）乡、镇以上行政区划调整、变更的实施方案；（三）与国外建立省际友好关系的意见；（四）社会反映强烈的重特大突发性事件、对人民群众生命财产造成重大危害或者损失的重特大事故和重特大自然灾害及其处理情况；（五）需要报常务委员会备案的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d67a9f2765f5_7 : Rule :=
  ⟨"下列重大事项报常务委员会备案：", .candidate, ["省人民政府工作部门设定、变更的实施方案", "乡、镇以上行政区划调整、变更的实施方案", "与国外建立省际友好关系的意见", "社会反映强烈的重特大突发性事件、对人民群众生命财产造成重大危害或者损失的重特大事故和重特大自然灾害及其处理情况", "需要报常务委员会备案的其他事项"]⟩
theorem rule_d67a9f2765f5_7 (e : Evidence) :
    confirmed check_d67a9f2765f5_7 e = true ↔ e.sameCase = true ∧ e.common check_d67a9f2765f5_7.head = .yes ∧
      (∃ s ∈ check_d67a9f2765f5_7.items, matched check_d67a9f2765f5_7 e s = true) ∧
      (requiresAll check_d67a9f2765f5_7.mode = true → ∀ s ∈ check_d67a9f2765f5_7.items, accounted check_d67a9f2765f5_7 e s = true) :=
  confirmed_iff check_d67a9f2765f5_7 e
set_option maxRecDepth 4096 in
example : tests check_d67a9f2765f5_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十七条（节选）　工资集体协商双方就下列内容进行协商：（一）工资分配办法，包括岗位工资、绩效工资、辅助工资、奖励性工资等工资标准及津贴补贴标准、工资支付方式和支付时间等；（二）本企业或者本区域、本行业协商确定的最低工资标准；（三）职工年度平均工资水平及调整幅度；（四）计时工资、计件单价、劳动定额等标准；（五）试用期和病事假以及女职工孕期、产期、哺乳期的工资待遇；（六）拖欠工资的清偿办法；（七）离岗职工的生活费；（八）双方认为应当协商的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_fa111cf5f5b2_17 : Rule :=
  ⟨"工资集体协商双方就下列内容进行协商：", .candidate, ["工资分配办法，包括岗位工资、绩效工资、辅助工资、奖励性工资等工资标准及津贴补贴标准、工资支付方式和支付时间等", "本企业或者本区域、本行业协商确定的最低工资标准", "职工年度平均工资水平及调整幅度", "计时工资、计件单价、劳动定额等标准", "试用期和病事假以及女职工孕期、产期、哺乳期的工资待遇", "拖欠工资的清偿办法", "离岗职工的生活费", "双方认为应当协商的其他内容"]⟩
theorem rule_fa111cf5f5b2_17 (e : Evidence) :
    confirmed check_fa111cf5f5b2_17 e = true ↔ e.sameCase = true ∧ e.common check_fa111cf5f5b2_17.head = .yes ∧
      (∃ s ∈ check_fa111cf5f5b2_17.items, matched check_fa111cf5f5b2_17 e s = true) ∧
      (requiresAll check_fa111cf5f5b2_17.mode = true → ∀ s ∈ check_fa111cf5f5b2_17.items, accounted check_fa111cf5f5b2_17 e s = true) :=
  confirmed_iff check_fa111cf5f5b2_17 e
set_option maxRecDepth 4096 in
example : tests check_fa111cf5f5b2_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第七条（节选）　国有企业和国有控股企业职工（代表）大会行使下列职权:（一）听取和审议企业法定代表人关于企业的经营方针、长远规划和年度计划，基本建设方案，重大技术改造方案，年度财务预算和决算，职工培训计划，企业改制、改组和破产等生产经营和管理情况的报告，提出意见和建议;（二）审查同意或者否决集体合同草案，职工工资调整、奖金分配、企业改制、改组和破产时职工的安置等方案，以及劳动安全卫生和女职工特殊保护措施、职工奖惩办法等重要规章制度;（三）监督集体合同的履行以及养老、失业、医疗、工伤、生育等社会保险费用的缴纳和工会经费的拨缴;（四）审议并决定职工福利基金使用方案、职工住房出售方案等有关职工生活福利的重大事项;（五）评议、监督企业各级行政领导人员，并提出奖惩和任免建议;（六）选举、变更职工董事、职工监事、职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督;（七）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_eae9ad3893a9_7 : Rule :=
  ⟨"国有企业和国有控股企业职工（代表）大会行使下列职权:", .candidate, ["听取和审议企业法定代表人关于企业的经营方针、长远规划和年度计划，基本建设方案，重大技术改造方案，年度财务预算和决算，职工培训计划，企业改制、改组和破产等生产经营和管理情况的报告，提出意见和建议", "审查同意或者否决集体合同草案，职工工资调整、奖金分配、企业改制、改组和破产时职工的安置等方案，以及劳动安全卫生和女职工特殊保护措施、职工奖惩办法等重要规章制度", "监督集体合同的履行以及养老、失业、医疗、工伤、生育等社会保险费用的缴纳和工会经费的拨缴", "审议并决定职工福利基金使用方案、职工住房出售方案等有关职工生活福利的重大事项", "评议、监督企业各级行政领导人员，并提出奖惩和任免建议", "选举、变更职工董事、职工监事、职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督", "法律、法规规定的其他职权"]⟩
theorem rule_eae9ad3893a9_7 (e : Evidence) :
    confirmed check_eae9ad3893a9_7 e = true ↔ e.sameCase = true ∧ e.common check_eae9ad3893a9_7.head = .yes ∧
      (∃ s ∈ check_eae9ad3893a9_7.items, matched check_eae9ad3893a9_7 e s = true) ∧
      (requiresAll check_eae9ad3893a9_7.mode = true → ∀ s ∈ check_eae9ad3893a9_7.items, accounted check_eae9ad3893a9_7 e s = true) :=
  confirmed_iff check_eae9ad3893a9_7 e
set_option maxRecDepth 4096 in
example : tests check_eae9ad3893a9_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第八条（节选）　集体所有制企业职工（代表）大会行使下列职权:（一）制定、修改企业章程和其他重要规章制度;（二）选举、罢免、聘用、解聘经理（厂长）、副经理（副厂长）;（三）审议经理（厂长）提交的各项议案，决定企业经营管理的重大问题;（四）审议通过企业集体合同草案，改制、裁员、破产方案以及劳动安全卫生和女职工特殊保护措施;（五）审议并决定企业工资分配和调整方案、奖金和分红方案、职工住房出售方案等有关职工生活福利的重大事项;（六）监督养老、失业、医疗、工伤、生育等社会保险费用的缴纳和工会经费的拨缴;（七）选举、变更职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督;（八）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_eae9ad3893a9_8 : Rule :=
  ⟨"集体所有制企业职工（代表）大会行使下列职权:", .candidate, ["制定、修改企业章程和其他重要规章制度", "选举、罢免、聘用、解聘经理（厂长）、副经理（副厂长）", "审议经理（厂长）提交的各项议案，决定企业经营管理的重大问题", "审议通过企业集体合同草案，改制、裁员、破产方案以及劳动安全卫生和女职工特殊保护措施", "审议并决定企业工资分配和调整方案、奖金和分红方案、职工住房出售方案等有关职工生活福利的重大事项", "监督养老、失业、医疗、工伤、生育等社会保险费用的缴纳和工会经费的拨缴", "选举、变更职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督", "法律、法规规定的其他职权"]⟩
theorem rule_eae9ad3893a9_8 (e : Evidence) :
    confirmed check_eae9ad3893a9_8 e = true ↔ e.sameCase = true ∧ e.common check_eae9ad3893a9_8.head = .yes ∧
      (∃ s ∈ check_eae9ad3893a9_8.items, matched check_eae9ad3893a9_8 e s = true) ∧
      (requiresAll check_eae9ad3893a9_8.mode = true → ∀ s ∈ check_eae9ad3893a9_8.items, accounted check_eae9ad3893a9_8 e s = true) :=
  confirmed_iff check_eae9ad3893a9_8 e
set_option maxRecDepth 4096 in
example : tests check_eae9ad3893a9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十一条（节选）　本条例第三十条规定以外的企业实行企务公开，除公开本条例第九条规定的内容外，还应当公开下列内容:（一）企业的规章制度;（二）辞退、处分职工的情况和理由;（三）评选劳动模范和优秀职工的条件、名额和结果。
连续编号分项核对·逐项要求的履行记录
-/
def check_eae9ad3893a9_31 : Rule :=
  ⟨"本条例第三十条规定以外的企业实行企务公开，除公开本条例第九条规定的内容外，还应当公开下列内容:", .duty, ["企业的规章制度", "辞退、处分职工的情况和理由", "评选劳动模范和优秀职工的条件、名额和结果"]⟩
theorem rule_eae9ad3893a9_31 (e : Evidence) :
    confirmed check_eae9ad3893a9_31 e = true ↔ e.sameCase = true ∧ e.common check_eae9ad3893a9_31.head = .yes ∧
      (∃ s ∈ check_eae9ad3893a9_31.items, matched check_eae9ad3893a9_31 e s = true) ∧
      (requiresAll check_eae9ad3893a9_31.mode = true → ∀ s ∈ check_eae9ad3893a9_31.items, accounted check_eae9ad3893a9_31 e s = true) :=
  confirmed_iff check_eae9ad3893a9_31 e
set_option maxRecDepth 4096 in
example : tests check_eae9ad3893a9_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第七条（节选）　对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以优先支持：（一）能够调整经济结构，提高企业信息化和智能化水平，有利于促进资源型经济转型发展的；（二）能够合理开发和利用资源、节约能源、降低消耗，为能源革命提供技术支撑的；（三）能够防治环境污染、保护生态，显著提升生态环境建设质量的；（四）能够发展高产、优质、高效、生态、安全的现代农业，加快农村经济社会进步的；（五）能够提高公共医疗水平、保障食品安全，改善民生的；（六）能够促进和推动文化旅游产业发展，有利于传承和创新优秀传统文化的；（七）能够显著提高国家安全能力和提升公共安全水平的；（八）其他需要优先支持的科技成果转化项目。
连续编号分项核对·列举事项的分项归属
-/
def check_fdba6997c789_7 : Rule :=
  ⟨"对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以优先支持：", .candidate, ["能够调整经济结构，提高企业信息化和智能化水平，有利于促进资源型经济转型发展的", "能够合理开发和利用资源、节约能源、降低消耗，为能源革命提供技术支撑的", "能够防治环境污染、保护生态，显著提升生态环境建设质量的", "能够发展高产、优质、高效、生态、安全的现代农业，加快农村经济社会进步的", "能够提高公共医疗水平、保障食品安全，改善民生的", "能够促进和推动文化旅游产业发展，有利于传承和创新优秀传统文化的", "能够显著提高国家安全能力和提升公共安全水平的", "其他需要优先支持的科技成果转化项目"]⟩
theorem rule_fdba6997c789_7 (e : Evidence) :
    confirmed check_fdba6997c789_7 e = true ↔ e.sameCase = true ∧ e.common check_fdba6997c789_7.head = .yes ∧
      (∃ s ∈ check_fdba6997c789_7.items, matched check_fdba6997c789_7 e s = true) ∧
      (requiresAll check_fdba6997c789_7.mode = true → ∀ s ∈ check_fdba6997c789_7.items, accounted check_fdba6997c789_7 e s = true) :=
  confirmed_iff check_fdba6997c789_7 e
set_option maxRecDepth 4096 in
example : tests check_fdba6997c789_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十三条（节选）　政府设立的公共图书馆应当定期优化馆藏结构，结合自身功能定位、馆藏特点及读者需求等因素开展评估，按照国家和省有关规定对下列馆藏文献信息进行处置，提升文献信息利用效能及空间使用效率：（一）损坏严重或者存储格式过时的；（二）复本量过多的；（三）流通率过低的；（四）内容过时的；（五）涉及盘亏以及非正常损失的；（六）因自然灾害等不可抗力造成毁损、灭失的；（七）因馆藏发展策略调整而需要进行处置的；（八）其他因故需处置的。
连续编号分项核对·列举事项的分项归属
-/
def check_64d1420e8d2b_23 : Rule :=
  ⟨"政府设立的公共图书馆应当定期优化馆藏结构，结合自身功能定位、馆藏特点及读者需求等因素开展评估，按照国家和省有关规定对下列馆藏文献信息进行处置，提升文献信息利用效能及空间使用效率：", .candidate, ["损坏严重或者存储格式过时的", "复本量过多的", "流通率过低的", "内容过时的", "涉及盘亏以及非正常损失的", "因自然灾害等不可抗力造成毁损、灭失的", "因馆藏发展策略调整而需要进行处置的", "其他因故需处置的"]⟩
theorem rule_64d1420e8d2b_23 (e : Evidence) :
    confirmed check_64d1420e8d2b_23 e = true ↔ e.sameCase = true ∧ e.common check_64d1420e8d2b_23.head = .yes ∧
      (∃ s ∈ check_64d1420e8d2b_23.items, matched check_64d1420e8d2b_23 e s = true) ∧
      (requiresAll check_64d1420e8d2b_23.mode = true → ∀ s ∈ check_64d1420e8d2b_23.items, accounted check_64d1420e8d2b_23 e s = true) :=
  confirmed_iff check_64d1420e8d2b_23 e
set_option maxRecDepth 4096 in
example : tests check_64d1420e8d2b_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三十条（节选）　劳动者在本单位因工负伤或者患职业病，经设区的市以上劳动能力鉴定委员会确认丧失或者部分丧失劳动能力的，劳动合同按下列规定执行:（一）被鉴定为1级至4级伤残的，用人单位不得与劳动者解除或者终止劳动合同，劳动合同应当延续至其法定退休年龄为止;（二）被鉴定为5级、6级伤残的，保留与用人单位的劳动关系，由用人单位安排适当工作。
连续编号分项核对·列举事项的分项归属
-/
def check_7eb5d47f2ead_30 : Rule :=
  ⟨"劳动者在本单位因工负伤或者患职业病，经设区的市以上劳动能力鉴定委员会确认丧失或者部分丧失劳动能力的，劳动合同按下列规定执行:", .candidate, ["被鉴定为1级至4级伤残的，用人单位不得与劳动者解除或者终止劳动合同，劳动合同应当延续至其法定退休年龄为止", "被鉴定为5级、6级伤残的，保留与用人单位的劳动关系，由用人单位安排适当工作"]⟩
theorem rule_7eb5d47f2ead_30 (e : Evidence) :
    confirmed check_7eb5d47f2ead_30 e = true ↔ e.sameCase = true ∧ e.common check_7eb5d47f2ead_30.head = .yes ∧
      (∃ s ∈ check_7eb5d47f2ead_30.items, matched check_7eb5d47f2ead_30 e s = true) ∧
      (requiresAll check_7eb5d47f2ead_30.mode = true → ∀ s ∈ check_7eb5d47f2ead_30.items, accounted check_7eb5d47f2ead_30 e s = true) :=
  confirmed_iff check_7eb5d47f2ead_30 e
set_option maxRecDepth 4096 in
example : tests check_7eb5d47f2ead_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第五条（节选）　常务委员会通过听取专项工作报告、执法检查、询问、视察等方式对司法机关履行下列职责情况实施监督：（一）执行法律、法规以及上级或者本级人民代表大会及其常务委员会决议、决定的情况；（二）审判机关对诉讼制度落实情况,案件审判、判决和裁定执行的情况；（三）检察机关对诉讼活动法律监督的工作情况和自侦案件的办理情况；（四）公安机关规范执法行为的情况；（五）国家安全机关执行国家安全法律、法规的有关情况；（六）司法行政机关刑罚执行的情况；（七）司法机关相互之间监督制约机制的运行情况；（八）司法机关错案和执法过错责任追究的情况；（九）司法机关开展预防职务犯罪工作的情况；（十）人民代表大会及其常务委员会选举、任命的司法工作人员履行职责的情况；（十一）人大代表提出的有关司法工作的建议、批评和意见的办理情况；（十二）其他依法需要监督的司法工作。
连续编号分项核对·列举事项的分项归属
-/
def check_2645c4bd67ee_5 : Rule :=
  ⟨"常务委员会通过听取专项工作报告、执法检查、询问、视察等方式对司法机关履行下列职责情况实施监督：", .candidate, ["执行法律、法规以及上级或者本级人民代表大会及其常务委员会决议、决定的情况", "审判机关对诉讼制度落实情况,案件审判、判决和裁定执行的情况", "检察机关对诉讼活动法律监督的工作情况和自侦案件的办理情况", "公安机关规范执法行为的情况", "国家安全机关执行国家安全法律、法规的有关情况", "司法行政机关刑罚执行的情况", "司法机关相互之间监督制约机制的运行情况", "司法机关错案和执法过错责任追究的情况", "司法机关开展预防职务犯罪工作的情况", "人民代表大会及其常务委员会选举、任命的司法工作人员履行职责的情况", "人大代表提出的有关司法工作的建议、批评和意见的办理情况", "其他依法需要监督的司法工作"]⟩
theorem rule_2645c4bd67ee_5 (e : Evidence) :
    confirmed check_2645c4bd67ee_5 e = true ↔ e.sameCase = true ∧ e.common check_2645c4bd67ee_5.head = .yes ∧
      (∃ s ∈ check_2645c4bd67ee_5.items, matched check_2645c4bd67ee_5 e s = true) ∧
      (requiresAll check_2645c4bd67ee_5.mode = true → ∀ s ∈ check_2645c4bd67ee_5.items, accounted check_2645c4bd67ee_5 e s = true) :=
  confirmed_iff check_2645c4bd67ee_5 e
set_option maxRecDepth 4096 in
example : tests check_2645c4bd67ee_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第三十八条（节选）　制定机关未按照书面审查意见修改或者废止规范性文件的，备案审查工作机构依法提出下列建议，由主任会议决定提请常委会会议审议：（一）要求制定机关限期修改或者废止；（二）依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_53cb005f1437_38 : Rule :=
  ⟨"制定机关未按照书面审查意见修改或者废止规范性文件的，备案审查工作机构依法提出下列建议，由主任会议决定提请常委会会议审议：", .candidate, ["要求制定机关限期修改或者废止", "依法予以撤销"]⟩
theorem rule_53cb005f1437_38 (e : Evidence) :
    confirmed check_53cb005f1437_38 e = true ↔ e.sameCase = true ∧ e.common check_53cb005f1437_38.head = .yes ∧
      (∃ s ∈ check_53cb005f1437_38.items, matched check_53cb005f1437_38 e s = true) ∧
      (requiresAll check_53cb005f1437_38.mode = true → ∀ s ∈ check_53cb005f1437_38.items, accounted check_53cb005f1437_38 e s = true) :=
  confirmed_iff check_53cb005f1437_38 e
set_option maxRecDepth 4096 in
example : tests check_53cb005f1437_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十五条（节选）　分类后的生活垃圾，采取下列方式进行处理：（一）可回收物由资源化利用企业进行回收利用；（二）厨余垃圾采用生化处理、焚烧等方式进行资源化利用、无害化处理；（三）有害垃圾按照国家和本省有关规定进行无害化处理，属于危险废物的，按照危险废物处理；（四）其他垃圾采用焚烧等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_87fdbc05e6f0_25 : Rule :=
  ⟨"分类后的生活垃圾，采取下列方式进行处理：", .candidate, ["可回收物由资源化利用企业进行回收利用", "厨余垃圾采用生化处理、焚烧等方式进行资源化利用、无害化处理", "有害垃圾按照国家和本省有关规定进行无害化处理，属于危险废物的，按照危险废物处理", "其他垃圾采用焚烧等方式进行无害化处理"]⟩
theorem rule_87fdbc05e6f0_25 (e : Evidence) :
    confirmed check_87fdbc05e6f0_25 e = true ↔ e.sameCase = true ∧ e.common check_87fdbc05e6f0_25.head = .yes ∧
      (∃ s ∈ check_87fdbc05e6f0_25.items, matched check_87fdbc05e6f0_25 e s = true) ∧
      (requiresAll check_87fdbc05e6f0_25.mode = true → ∀ s ∈ check_87fdbc05e6f0_25.items, accounted check_87fdbc05e6f0_25 e s = true) :=
  confirmed_iff check_87fdbc05e6f0_25 e
set_option maxRecDepth 4096 in
example : tests check_87fdbc05e6f0_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十一条（节选）　经本人提出，用人单位应当给予经期女职工下列保护：（一）从事国家规定的高处、低温、冷水作业和第三级以上体力劳动强度作业的，暂时安排其他合适工作；（二）从事连续四个小时以上站立劳动的，安排二十分钟工间休息；（三）医疗机构证明患有痛经或者经量过多的,给予一至二日的休息。
连续编号分项核对·列举事项的分项归属
-/
def check_3dd6d638f74d_11 : Rule :=
  ⟨"经本人提出，用人单位应当给予经期女职工下列保护：", .candidate, ["从事国家规定的高处、低温、冷水作业和第三级以上体力劳动强度作业的，暂时安排其他合适工作", "从事连续四个小时以上站立劳动的，安排二十分钟工间休息", "医疗机构证明患有痛经或者经量过多的,给予一至二日的休息"]⟩
theorem rule_3dd6d638f74d_11 (e : Evidence) :
    confirmed check_3dd6d638f74d_11 e = true ↔ e.sameCase = true ∧ e.common check_3dd6d638f74d_11.head = .yes ∧
      (∃ s ∈ check_3dd6d638f74d_11.items, matched check_3dd6d638f74d_11 e s = true) ∧
      (requiresAll check_3dd6d638f74d_11.mode = true → ∀ s ∈ check_3dd6d638f74d_11.items, accounted check_3dd6d638f74d_11 e s = true) :=
  confirmed_iff check_3dd6d638f74d_11 e
set_option maxRecDepth 4096 in
example : tests check_3dd6d638f74d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十三条（节选）　用人单位应当给予孕期女职工下列保护：（一）在劳动时间内进行产前检查，所需时间计入劳动时间；（二）经本人提出，不能适应原劳动岗位的，予以减轻劳动量或者安排其他能够适应的岗位；（三）需要休息的，经用人单位指定医疗机构证明，准予休息；（四）对怀孕三个月以内和七个月以上的，不得延长劳动时间或者安排夜班劳动，并每日安排一小时以上工间休息；有劳动定额的，减轻相应的劳动量；（五）不得安排孕期禁忌从事的劳动。
连续编号分项核对·列举事项的分项归属
-/
def check_3dd6d638f74d_13 : Rule :=
  ⟨"用人单位应当给予孕期女职工下列保护：", .candidate, ["在劳动时间内进行产前检查，所需时间计入劳动时间", "经本人提出，不能适应原劳动岗位的，予以减轻劳动量或者安排其他能够适应的岗位", "需要休息的，经用人单位指定医疗机构证明，准予休息", "对怀孕三个月以内和七个月以上的，不得延长劳动时间或者安排夜班劳动，并每日安排一小时以上工间休息；有劳动定额的，减轻相应的劳动量", "不得安排孕期禁忌从事的劳动"]⟩
theorem rule_3dd6d638f74d_13 (e : Evidence) :
    confirmed check_3dd6d638f74d_13 e = true ↔ e.sameCase = true ∧ e.common check_3dd6d638f74d_13.head = .yes ∧
      (∃ s ∈ check_3dd6d638f74d_13.items, matched check_3dd6d638f74d_13 e s = true) ∧
      (requiresAll check_3dd6d638f74d_13.mode = true → ∀ s ∈ check_3dd6d638f74d_13.items, accounted check_3dd6d638f74d_13 e s = true) :=
  confirmed_iff check_3dd6d638f74d_13 e
set_option maxRecDepth 4096 in
example : tests check_3dd6d638f74d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十六条（节选）　县级以上人民政府市场监督管理部门负责下列学校安全工作：（一）对学校食品和药品安全进行监督管理和执法检查；（二）对生产、流通领域的教学用具、学生用品和运动器材的产品质量进行监督管理；（三）对学校及周边特种设备安全实施监督管理；（四）对学校周边各类经营单位涉及市场监管领域的经营行为进行监督检查和专项治理；（五）法律、法规规定的其他职责。
连续编号分项核对·列举事项的分项归属
-/
def check_e27fb7a7b4a1_16 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门负责下列学校安全工作：", .candidate, ["对学校食品和药品安全进行监督管理和执法检查", "对生产、流通领域的教学用具、学生用品和运动器材的产品质量进行监督管理", "对学校及周边特种设备安全实施监督管理", "对学校周边各类经营单位涉及市场监管领域的经营行为进行监督检查和专项治理", "法律、法规规定的其他职责"]⟩
theorem rule_e27fb7a7b4a1_16 (e : Evidence) :
    confirmed check_e27fb7a7b4a1_16 e = true ↔ e.sameCase = true ∧ e.common check_e27fb7a7b4a1_16.head = .yes ∧
      (∃ s ∈ check_e27fb7a7b4a1_16.items, matched check_e27fb7a7b4a1_16 e s = true) ∧
      (requiresAll check_e27fb7a7b4a1_16.mode = true → ∀ s ∈ check_e27fb7a7b4a1_16.items, accounted check_e27fb7a7b4a1_16 e s = true) :=
  confirmed_iff check_e27fb7a7b4a1_16 e
set_option maxRecDepth 4096 in
example : tests check_e27fb7a7b4a1_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十八条（节选）　生产经营单位从业人员依法享有下列权利：（一）与生产经营单位依法签订劳动合同，合同中载明有关保障劳动安全、防止职业危害、办理工伤保险等事项；（二）享有工作所需的符合国家标准或者行业标准的安全工作环境、设施和劳动防护用品；（三）参加安全生产教育和培训，掌握工作岗位所必需的安全生产知识和技能；（四）了解作业场所、工作岗位存在的危险因素、防范措施以及事故应急措施；（五）对本单位安全生产提出建议，对存在的问题提出意见、检举和控告；（六）发现直接危及人身安全的紧急情况，停止作业或者采取可能的应急措施后撤离作业现场；（七）因生产安全事故受到损害的，依法享有工伤保险并有依照有关法律获得赔偿的权利；（八）拒绝违章指挥或者强令冒险作业；（九）法律、行政法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_d5ea0dcba52e_48 : Rule :=
  ⟨"生产经营单位从业人员依法享有下列权利：", .candidate, ["与生产经营单位依法签订劳动合同，合同中载明有关保障劳动安全、防止职业危害、办理工伤保险等事项", "享有工作所需的符合国家标准或者行业标准的安全工作环境、设施和劳动防护用品", "参加安全生产教育和培训，掌握工作岗位所必需的安全生产知识和技能", "了解作业场所、工作岗位存在的危险因素、防范措施以及事故应急措施", "对本单位安全生产提出建议，对存在的问题提出意见、检举和控告", "发现直接危及人身安全的紧急情况，停止作业或者采取可能的应急措施后撤离作业现场", "因生产安全事故受到损害的，依法享有工伤保险并有依照有关法律获得赔偿的权利", "拒绝违章指挥或者强令冒险作业", "法律、行政法规规定的其他权利"]⟩
theorem rule_d5ea0dcba52e_48 (e : Evidence) :
    confirmed check_d5ea0dcba52e_48 e = true ↔ e.sameCase = true ∧ e.common check_d5ea0dcba52e_48.head = .yes ∧
      (∃ s ∈ check_d5ea0dcba52e_48.items, matched check_d5ea0dcba52e_48 e s = true) ∧
      (requiresAll check_d5ea0dcba52e_48.mode = true → ∀ s ∈ check_d5ea0dcba52e_48.items, accounted check_d5ea0dcba52e_48 e s = true) :=
  confirmed_iff check_d5ea0dcba52e_48 e
set_option maxRecDepth 4096 in
example : tests check_d5ea0dcba52e_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十九条（节选）　1954年1月1日以后出生的下列人员，其普通话水平应当分别达到国家规定的等级标准:（一）国家机关工作人员的普通话应当达到三级甲等以上水平;（二）学校及其他教育机构的教师的普通话应当达到二级以上水平，其中语文教师和对外汉语教学教师的普通话应当达到二级甲等以上水平，普通话教师和语音教师的普通话应当达到一级水平;（三）广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话应当达到一级水平，其中省级电台、电视台播音员和节目主持人的普通话应当达到一级甲等水平;（四）公共服务行业从业人员的普通话应当达到三级以上水平，其中播音员、解说员、导游员、话务员等特定岗位人员的普通话应当达到二级以上水平;（五）大中专学生毕业时的普通话应当达到三级甲等以上水平，其中师范类中文专业学生毕业时的普通话应当达到二级甲等以上水平，师范类其他专业学生毕业时的普通话应当达到二级以上水平。
连续编号分项核对·列举事项的分项归属
-/
def check_9d43749ef6bb_19 : Rule :=
  ⟨"1954年1月1日以后出生的下列人员，其普通话水平应当分别达到国家规定的等级标准:", .candidate, ["国家机关工作人员的普通话应当达到三级甲等以上水平", "学校及其他教育机构的教师的普通话应当达到二级以上水平，其中语文教师和对外汉语教学教师的普通话应当达到二级甲等以上水平，普通话教师和语音教师的普通话应当达到一级水平", "广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话应当达到一级水平，其中省级电台、电视台播音员和节目主持人的普通话应当达到一级甲等水平", "公共服务行业从业人员的普通话应当达到三级以上水平，其中播音员、解说员、导游员、话务员等特定岗位人员的普通话应当达到二级以上水平", "大中专学生毕业时的普通话应当达到三级甲等以上水平，其中师范类中文专业学生毕业时的普通话应当达到二级甲等以上水平，师范类其他专业学生毕业时的普通话应当达到二级以上水平"]⟩
theorem rule_9d43749ef6bb_19 (e : Evidence) :
    confirmed check_9d43749ef6bb_19 e = true ↔ e.sameCase = true ∧ e.common check_9d43749ef6bb_19.head = .yes ∧
      (∃ s ∈ check_9d43749ef6bb_19.items, matched check_9d43749ef6bb_19 e s = true) ∧
      (requiresAll check_9d43749ef6bb_19.mode = true → ∀ s ∈ check_9d43749ef6bb_19.items, accounted check_9d43749ef6bb_19 e s = true) :=
  confirmed_iff check_9d43749ef6bb_19 e
set_option maxRecDepth 4096 in
example : tests check_9d43749ef6bb_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十条（节选）　省自然资源督察机构对设区的市、县（市、区）人民政府下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家和本省有关土地管理重大决策落实情况；（五）土地管理法律、法规规定的土地利用和土地管理的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_d2a70db78af1_40 : Rule :=
  ⟨"省自然资源督察机构对设区的市、县（市、区）人民政府下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "国家和本省有关土地管理重大决策落实情况", "土地管理法律、法规规定的土地利用和土地管理的其他情况"]⟩
theorem rule_d2a70db78af1_40 (e : Evidence) :
    confirmed check_d2a70db78af1_40 e = true ↔ e.sameCase = true ∧ e.common check_d2a70db78af1_40.head = .yes ∧
      (∃ s ∈ check_d2a70db78af1_40.items, matched check_d2a70db78af1_40 e s = true) ∧
      (requiresAll check_d2a70db78af1_40.mode = true → ∀ s ∈ check_d2a70db78af1_40.items, accounted check_d2a70db78af1_40 e s = true) :=
  confirmed_iff check_d2a70db78af1_40 e
set_option maxRecDepth 4096 in
example : tests check_d2a70db78af1_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十六条（节选）　国有企业、集体企业以外的其他企业，开展生产、经营、管理中的下列事项，应当依法提请职工代表大会或者职工大会审议、通过或者决定：（一）直接涉及劳动者切身利益的规章制度或者重大事项方案；（二）集体合同草案；（三）社会保险费、住房公积金缴纳比例；（四）劳动模范推荐人选；（五）职工董事或者职工监事人选；（六）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d71271ee31c6_26 : Rule :=
  ⟨"国有企业、集体企业以外的其他企业，开展生产、经营、管理中的下列事项，应当依法提请职工代表大会或者职工大会审议、通过或者决定：", .candidate, ["直接涉及劳动者切身利益的规章制度或者重大事项方案", "集体合同草案", "社会保险费、住房公积金缴纳比例", "劳动模范推荐人选", "职工董事或者职工监事人选", "法律、法规规定的其他事项"]⟩
theorem rule_d71271ee31c6_26 (e : Evidence) :
    confirmed check_d71271ee31c6_26 e = true ↔ e.sameCase = true ∧ e.common check_d71271ee31c6_26.head = .yes ∧
      (∃ s ∈ check_d71271ee31c6_26.items, matched check_d71271ee31c6_26 e s = true) ∧
      (requiresAll check_d71271ee31c6_26.mode = true → ∀ s ∈ check_d71271ee31c6_26.items, accounted check_d71271ee31c6_26 e s = true) :=
  confirmed_iff check_d71271ee31c6_26 e
set_option maxRecDepth 4096 in
example : tests check_d71271ee31c6_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三十一条（节选）　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘:（一）故意不完成教育教学任务给教育教学工作造成损失的;（二）体罚学生，经教育不改的;（三）品行不良、侮辱学生，影响恶劣的;（四）有其他违法违纪行为的。
连续编号分项核对·择一事由的触发
-/
def check_5f6d882f3b18_31 : Rule :=
  ⟨"教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘:", .reason, ["故意不完成教育教学任务给教育教学工作造成损失的", "体罚学生，经教育不改的", "品行不良、侮辱学生，影响恶劣的", "有其他违法违纪行为的"]⟩
theorem rule_5f6d882f3b18_31 (e : Evidence) :
    confirmed check_5f6d882f3b18_31 e = true ↔ e.sameCase = true ∧ e.common check_5f6d882f3b18_31.head = .yes ∧
      (∃ s ∈ check_5f6d882f3b18_31.items, matched check_5f6d882f3b18_31 e s = true) ∧
      (requiresAll check_5f6d882f3b18_31.mode = true → ∀ s ∈ check_5f6d882f3b18_31.items, accounted check_5f6d882f3b18_31 e s = true) :=
  confirmed_iff check_5f6d882f3b18_31 e
set_option maxRecDepth 4096 in
example : tests check_5f6d882f3b18_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十五条（节选）　国家建设需要使用已经确定使用权人的全民所有水域、滩地，建设单位应当按照下列标准予以补偿：（一）处于开发阶段，尚未投产取得效益的，按全部投资予以补偿；（二）已经投产取得效益的，除补偿养殖水域开发、建设的全部投资外，投产三年以上的，按前三年平均产值的三倍予以补偿；投产三年以下不满三年的，按前一年实际产值的二倍予以补偿。
连续编号分项核对·列举事项的分项归属
-/
def check_5926530a6f55_15 : Rule :=
  ⟨"国家建设需要使用已经确定使用权人的全民所有水域、滩地，建设单位应当按照下列标准予以补偿：", .candidate, ["处于开发阶段，尚未投产取得效益的，按全部投资予以补偿", "已经投产取得效益的，除补偿养殖水域开发、建设的全部投资外，投产三年以上的，按前三年平均产值的三倍予以补偿；投产三年以下不满三年的，按前一年实际产值的二倍予以补偿"]⟩
theorem rule_5926530a6f55_15 (e : Evidence) :
    confirmed check_5926530a6f55_15 e = true ↔ e.sameCase = true ∧ e.common check_5926530a6f55_15.head = .yes ∧
      (∃ s ∈ check_5926530a6f55_15.items, matched check_5926530a6f55_15 e s = true) ∧
      (requiresAll check_5926530a6f55_15.mode = true → ∀ s ∈ check_5926530a6f55_15.items, accounted check_5926530a6f55_15 e s = true) :=
  confirmed_iff check_5926530a6f55_15 e
set_option maxRecDepth 4096 in
example : tests check_5926530a6f55_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十三条（节选）　水库、湖泊、河流等增殖水域主要经济类水生动物的采捕标准是：（一）青鱼、草鱼一千克以上，鲢鱼、鳙鱼、鲤鱼五百克以上，鳊鱼、鲂鱼三百克以上；（二）秀丽白虾二厘米以上，中华小长臂虾三厘米以上，中华绒毛蟹一百克以上，甲鱼二百五十克以上。
连续编号分项核对·列举事项的分项归属
-/
def check_5926530a6f55_23 : Rule :=
  ⟨"水库、湖泊、河流等增殖水域主要经济类水生动物的采捕标准是：", .candidate, ["青鱼、草鱼一千克以上，鲢鱼、鳙鱼、鲤鱼五百克以上，鳊鱼、鲂鱼三百克以上", "秀丽白虾二厘米以上，中华小长臂虾三厘米以上，中华绒毛蟹一百克以上，甲鱼二百五十克以上"]⟩
theorem rule_5926530a6f55_23 (e : Evidence) :
    confirmed check_5926530a6f55_23 e = true ↔ e.sameCase = true ∧ e.common check_5926530a6f55_23.head = .yes ∧
      (∃ s ∈ check_5926530a6f55_23.items, matched check_5926530a6f55_23 e s = true) ∧
      (requiresAll check_5926530a6f55_23.mode = true → ∀ s ∈ check_5926530a6f55_23.items, accounted check_5926530a6f55_23 e s = true) :=
  confirmed_iff check_5926530a6f55_23 e
set_option maxRecDepth 4096 in
example : tests check_5926530a6f55_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三十六条（节选）　老年人享受下列优待：（一）进入本省国有及国有控股的旅游景区免头道门票，进入其他旅游景区享受头道门票半价优惠；（二）免费进入公园、公共图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、纪念性陵园等公共文化设施；（三）优先购买车票、船票、飞机票，优先托运行李、物品；（四）在各类医疗机构优先就诊、化验、检查、交费、取药、住院；（五）免除乡村公益事业的劳务和出资义务；（六）免费使用公共厕所；（七）其他优待事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d192356ce639_36 : Rule :=
  ⟨"老年人享受下列优待：", .candidate, ["进入本省国有及国有控股的旅游景区免头道门票，进入其他旅游景区享受头道门票半价优惠", "免费进入公园、公共图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、纪念性陵园等公共文化设施", "优先购买车票、船票、飞机票，优先托运行李、物品", "在各类医疗机构优先就诊、化验、检查、交费、取药、住院", "免除乡村公益事业的劳务和出资义务", "免费使用公共厕所", "其他优待事项"]⟩
theorem rule_d192356ce639_36 (e : Evidence) :
    confirmed check_d192356ce639_36 e = true ↔ e.sameCase = true ∧ e.common check_d192356ce639_36.head = .yes ∧
      (∃ s ∈ check_d192356ce639_36.items, matched check_d192356ce639_36 e s = true) ∧
      (requiresAll check_d192356ce639_36.mode = true → ∀ s ∈ check_d192356ce639_36.items, accounted check_d192356ce639_36 e s = true) :=
  confirmed_iff check_d192356ce639_36 e
set_option maxRecDepth 4096 in
example : tests check_d192356ce639_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九十条（节选）　行为人有下列行为之一，尚不构成犯罪的，由公安机关交通管理部门处二千元罚款，可以并处十五日以下拘留:（一）造成交通事故后逃逸的;（二）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成道路交通事故的;（三）故意损毁、移动、涂改交通设施，造成危害后果的。
连续编号分项核对·择一事由的触发
-/
def check_4729a5747ba5_90 : Rule :=
  ⟨"行为人有下列行为之一，尚不构成犯罪的，由公安机关交通管理部门处二千元罚款，可以并处十五日以下拘留:", .reason, ["造成交通事故后逃逸的", "强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成道路交通事故的", "故意损毁、移动、涂改交通设施，造成危害后果的"]⟩
theorem rule_4729a5747ba5_90 (e : Evidence) :
    confirmed check_4729a5747ba5_90 e = true ↔ e.sameCase = true ∧ e.common check_4729a5747ba5_90.head = .yes ∧
      (∃ s ∈ check_4729a5747ba5_90.items, matched check_4729a5747ba5_90 e s = true) ∧
      (requiresAll check_4729a5747ba5_90.mode = true → ∀ s ∈ check_4729a5747ba5_90.items, accounted check_4729a5747ba5_90 e s = true) :=
  confirmed_iff check_4729a5747ba5_90 e
set_option maxRecDepth 4096 in
example : tests check_4729a5747ba5_90 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第八条（节选）　集会、游行、示威申请书应载明以下事项：（一）负责人的姓名、性别、年龄、职业、住址、所在单位和职务、证件号码以及公安机关送达通知书地址；（二）集会、游行、示威的目的、方式、标语、口号、人数、标语牌规格及其他宣传品的内容；（三）集会、游行、示威的日期、起止时间、地点（包括集合地和解散地）及行进的路线；（四）各种车辆数、机动车辆的车型及牌照号码；（五）使用的音响设备的种类和数量；（六）维持秩序的人数及佩带的标志；（七）负责人认为需要说明的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_0e4272cdcfeb_8 : Rule :=
  ⟨"集会、游行、示威申请书应载明以下事项：", .duty, ["负责人的姓名、性别、年龄、职业、住址、所在单位和职务、证件号码以及公安机关送达通知书地址", "集会、游行、示威的目的、方式、标语、口号、人数、标语牌规格及其他宣传品的内容", "集会、游行、示威的日期、起止时间、地点（包括集合地和解散地）及行进的路线", "各种车辆数、机动车辆的车型及牌照号码", "使用的音响设备的种类和数量", "维持秩序的人数及佩带的标志", "负责人认为需要说明的其他事项"]⟩
theorem rule_0e4272cdcfeb_8 (e : Evidence) :
    confirmed check_0e4272cdcfeb_8 e = true ↔ e.sameCase = true ∧ e.common check_0e4272cdcfeb_8.head = .yes ∧
      (∃ s ∈ check_0e4272cdcfeb_8.items, matched check_0e4272cdcfeb_8 e s = true) ∧
      (requiresAll check_0e4272cdcfeb_8.mode = true → ∀ s ∈ check_0e4272cdcfeb_8.items, accounted check_0e4272cdcfeb_8 e s = true) :=
  confirmed_iff check_0e4272cdcfeb_8 e
set_option maxRecDepth 4096 in
example : tests check_0e4272cdcfeb_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十七条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依法申请或者未获许可的；（二）未按照公安机关许可的目的、方式、标语、口号、起止时间、地点、路线、人数进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_0e4272cdcfeb_27 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依法申请或者未获许可的", "未按照公安机关许可的目的、方式、标语、口号、起止时间、地点、路线、人数进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_0e4272cdcfeb_27 (e : Evidence) :
    confirmed check_0e4272cdcfeb_27 e = true ↔ e.sameCase = true ∧ e.common check_0e4272cdcfeb_27.head = .yes ∧
      (∃ s ∈ check_0e4272cdcfeb_27.items, matched check_0e4272cdcfeb_27 e s = true) ∧
      (requiresAll check_0e4272cdcfeb_27.mode = true → ∀ s ∈ check_0e4272cdcfeb_27.items, accounted check_0e4272cdcfeb_27 e s = true) :=
  confirmed_iff check_0e4272cdcfeb_27 e
set_option maxRecDepth 4096 in
example : tests check_0e4272cdcfeb_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十一条（节选）　省、市、县人民政府应当按照保护规划采取下列措施，完善基础设施，建设宜居、宜业、生态古城：（一）健全古城地下管网，建设通信、供水、供电、供气、供热和污水处理等设施；（二）配套完善教育、医疗、养老、社区服务等公共服务设施；（三）配套建设公共绿地、庭院绿化，改善居住环境，恢复古城水系湿地。
连续编号分项核对·列举事项的分项归属
-/
def check_5b7b12dccc7e_11 : Rule :=
  ⟨"省、市、县人民政府应当按照保护规划采取下列措施，完善基础设施，建设宜居、宜业、生态古城：", .candidate, ["健全古城地下管网，建设通信、供水、供电、供气、供热和污水处理等设施", "配套完善教育、医疗、养老、社区服务等公共服务设施", "配套建设公共绿地、庭院绿化，改善居住环境，恢复古城水系湿地"]⟩
theorem rule_5b7b12dccc7e_11 (e : Evidence) :
    confirmed check_5b7b12dccc7e_11 e = true ↔ e.sameCase = true ∧ e.common check_5b7b12dccc7e_11.head = .yes ∧
      (∃ s ∈ check_5b7b12dccc7e_11.items, matched check_5b7b12dccc7e_11 e s = true) ∧
      (requiresAll check_5b7b12dccc7e_11.mode = true → ∀ s ∈ check_5b7b12dccc7e_11.items, accounted check_5b7b12dccc7e_11 e s = true) :=
  confirmed_iff check_5b7b12dccc7e_11 e
set_option maxRecDepth 4096 in
example : tests check_5b7b12dccc7e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十二条（节选）　编制建设工程勘察、设计文件应当以下列文件和规定为依据：（一）项目批准文件；（二）城乡规划要求；（三）工程建设强制性标准；（四）国家关于建设工程勘察、设计文件编制深度的要求；（五）建设工程勘察、设计合同。
连续编号分项核对·列举事项的分项归属
-/
def check_b38087747f40_22 : Rule :=
  ⟨"编制建设工程勘察、设计文件应当以下列文件和规定为依据：", .candidate, ["项目批准文件", "城乡规划要求", "工程建设强制性标准", "国家关于建设工程勘察、设计文件编制深度的要求", "建设工程勘察、设计合同"]⟩
theorem rule_b38087747f40_22 (e : Evidence) :
    confirmed check_b38087747f40_22 e = true ↔ e.sameCase = true ∧ e.common check_b38087747f40_22.head = .yes ∧
      (∃ s ∈ check_b38087747f40_22.items, matched check_b38087747f40_22 e s = true) ∧
      (requiresAll check_b38087747f40_22.mode = true → ∀ s ∈ check_b38087747f40_22.items, accounted check_b38087747f40_22 e s = true) :=
  confirmed_iff check_b38087747f40_22 e
set_option maxRecDepth 4096 in
example : tests check_b38087747f40_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十一条（节选）　地震工作主管部门应当对下列抗震设防情况进行监督检查：（一）重大建设工程和可能产生严重次生灾害的建设工程的地震安全性评价情况；（二）建设工程选址避让活动断层和其他地震地质灾害危险区情况；（三）建设工程的抗震设计与抗震设防要求相衔接的情况；（四）已竣工验收的建设工程抗震设防要求的执行情况;（五）依法应当进行监督检查的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_638e27c35494_31 : Rule :=
  ⟨"地震工作主管部门应当对下列抗震设防情况进行监督检查：", .candidate, ["重大建设工程和可能产生严重次生灾害的建设工程的地震安全性评价情况", "建设工程选址避让活动断层和其他地震地质灾害危险区情况", "建设工程的抗震设计与抗震设防要求相衔接的情况", "已竣工验收的建设工程抗震设防要求的执行情况", "依法应当进行监督检查的其他情况"]⟩
theorem rule_638e27c35494_31 (e : Evidence) :
    confirmed check_638e27c35494_31 e = true ↔ e.sameCase = true ∧ e.common check_638e27c35494_31.head = .yes ∧
      (∃ s ∈ check_638e27c35494_31.items, matched check_638e27c35494_31 e s = true) ∧
      (requiresAll check_638e27c35494_31.mode = true → ∀ s ∈ check_638e27c35494_31.items, accounted check_638e27c35494_31 e s = true) :=
  confirmed_iff check_638e27c35494_31 e
set_option maxRecDepth 4096 in
example : tests check_638e27c35494_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第十四条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施督导：（一）贯彻执行教育法律、法规、规章和国家教育方针政策情况；（二）制定和实施教育发展规划，统筹推进各级各类教育发展情况；（三）推行学校评价工作，纠正片面追求升学率倾向情况；（四）校长队伍建设和教师配备、管理及待遇保障情况；（五）教育经费投入、管理与使用情况；（六）促进学前教育普及普惠发展、义务教育优质均衡发展、普通高中特色发展、特殊教育融合发展，促进现代职业教育发展，促进高等学校学科、专业以及教学、科研发展，深化产教融合发展等情况；（七）支持和规范民办教育发展情况；（八）校外培训机构治理，落实减轻义务教育阶段学生作业负担和校外培训负担情况；（九）解决教育突出问题，处置教育群体性事件，建立风险防控体系情况；（十）法律、法规、规章和国家教育方针政策规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_27bb3d4d71c2_14 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施督导：", .candidate, ["贯彻执行教育法律、法规、规章和国家教育方针政策情况", "制定和实施教育发展规划，统筹推进各级各类教育发展情况", "推行学校评价工作，纠正片面追求升学率倾向情况", "校长队伍建设和教师配备、管理及待遇保障情况", "教育经费投入、管理与使用情况", "促进学前教育普及普惠发展、义务教育优质均衡发展、普通高中特色发展、特殊教育融合发展，促进现代职业教育发展，促进高等学校学科、专业以及教学、科研发展，深化产教融合发展等情况", "支持和规范民办教育发展情况", "校外培训机构治理，落实减轻义务教育阶段学生作业负担和校外培训负担情况", "解决教育突出问题，处置教育群体性事件，建立风险防控体系情况", "法律、法规、规章和国家教育方针政策规定的其他事项"]⟩
theorem rule_27bb3d4d71c2_14 (e : Evidence) :
    confirmed check_27bb3d4d71c2_14 e = true ↔ e.sameCase = true ∧ e.common check_27bb3d4d71c2_14.head = .yes ∧
      (∃ s ∈ check_27bb3d4d71c2_14.items, matched check_27bb3d4d71c2_14 e s = true) ∧
      (requiresAll check_27bb3d4d71c2_14.mode = true → ∀ s ∈ check_27bb3d4d71c2_14.items, accounted check_27bb3d4d71c2_14 e s = true) :=
  confirmed_iff check_27bb3d4d71c2_14 e
set_option maxRecDepth 4096 in
example : tests check_27bb3d4d71c2_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第十五条（节选）　教育督导机构应当根据学校类型、办学特点，对学校的下列事项实施分级、分类督导：（一）依法办学情况；（二）坚持立德树人，促进学生德智体美劳全面发展情况；（三）学生社会主义核心价值观培塑、人格培育、心理健康教育等情况；（四）落实国家课程方案和课程标准，规范教材使用，减轻义务教育阶段学生作业负担情况；（五）师德师风等教师队伍建设情况；（六）教育收费、经费管理和使用情况；（七）教学和生活设施设备的配备、管理与使用情况；（八）招生、就业、学生资助、学籍管理等情况；（九）校园安全、食品安全、卫生健康、师生权益保护、家校共育等制度建设与执行情况；（十）法律、法规、规章和国家教育方针政策规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_27bb3d4d71c2_15 : Rule :=
  ⟨"教育督导机构应当根据学校类型、办学特点，对学校的下列事项实施分级、分类督导：", .candidate, ["依法办学情况", "坚持立德树人，促进学生德智体美劳全面发展情况", "学生社会主义核心价值观培塑、人格培育、心理健康教育等情况", "落实国家课程方案和课程标准，规范教材使用，减轻义务教育阶段学生作业负担情况", "师德师风等教师队伍建设情况", "教育收费、经费管理和使用情况", "教学和生活设施设备的配备、管理与使用情况", "招生、就业、学生资助、学籍管理等情况", "校园安全、食品安全、卫生健康、师生权益保护、家校共育等制度建设与执行情况", "法律、法规、规章和国家教育方针政策规定的其他事项"]⟩
theorem rule_27bb3d4d71c2_15 (e : Evidence) :
    confirmed check_27bb3d4d71c2_15 e = true ↔ e.sameCase = true ∧ e.common check_27bb3d4d71c2_15.head = .yes ∧
      (∃ s ∈ check_27bb3d4d71c2_15.items, matched check_27bb3d4d71c2_15 e s = true) ∧
      (requiresAll check_27bb3d4d71c2_15.mode = true → ∀ s ∈ check_27bb3d4d71c2_15.items, accounted check_27bb3d4d71c2_15 e s = true) :=
  confirmed_iff check_27bb3d4d71c2_15 e
set_option maxRecDepth 4096 in
example : tests check_27bb3d4d71c2_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第十七条（节选）　根据教育发展现状和实际需要，教育督导机构对下列事项组织开展评估监测：（一）幼儿园办园行为、义务教育各学科学习质量、普通高中学校办学质量情况；（二）中等职业学校（含技工学校）办学能力、高等职业学校适应社会需求能力，普通（职业）本科教育教学质量评估，本科学位论文（毕业设计）、博士硕士研究生学位论文质量抽检情况；（三）法律、法规、规章和国家教育政策方针规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_27bb3d4d71c2_17 : Rule :=
  ⟨"根据教育发展现状和实际需要，教育督导机构对下列事项组织开展评估监测：", .candidate, ["幼儿园办园行为、义务教育各学科学习质量、普通高中学校办学质量情况", "中等职业学校（含技工学校）办学能力、高等职业学校适应社会需求能力，普通（职业）本科教育教学质量评估，本科学位论文（毕业设计）、博士硕士研究生学位论文质量抽检情况", "法律、法规、规章和国家教育政策方针规定的其他事项"]⟩
theorem rule_27bb3d4d71c2_17 (e : Evidence) :
    confirmed check_27bb3d4d71c2_17 e = true ↔ e.sameCase = true ∧ e.common check_27bb3d4d71c2_17.head = .yes ∧
      (∃ s ∈ check_27bb3d4d71c2_17.items, matched check_27bb3d4d71c2_17 e s = true) ∧
      (requiresAll check_27bb3d4d71c2_17.mode = true → ∀ s ∈ check_27bb3d4d71c2_17.items, accounted check_27bb3d4d71c2_17 e s = true) :=
  confirmed_iff check_27bb3d4d71c2_17 e
set_option maxRecDepth 4096 in
example : tests check_27bb3d4d71c2_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十五条（节选）　村民委员会选举前，应当对下列人员进行登记，列入选民名单:（一）户籍在本村并且在本村居住的村民;（二）户籍在本村，不在本村居住，本人表示参加选举的村民;（三）户籍不在本村，在本村居住一年以上，本人提出书面申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民;（四）结婚后在配偶户籍所在的村居住但户口未迁入，本人要求在居住的村参加选举的，经户籍所在的村出具选民资格证明和未在户籍所在的村进行选民登记的证明，并经配偶户籍所在村的村民选举委员会确认的村民。
连续编号分项核对·列举事项的分项归属
-/
def check_f0dd1ae32a6b_15 : Rule :=
  ⟨"村民委员会选举前，应当对下列人员进行登记，列入选民名单:", .candidate, ["户籍在本村并且在本村居住的村民", "户籍在本村，不在本村居住，本人表示参加选举的村民", "户籍不在本村，在本村居住一年以上，本人提出书面申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民", "结婚后在配偶户籍所在的村居住但户口未迁入，本人要求在居住的村参加选举的，经户籍所在的村出具选民资格证明和未在户籍所在的村进行选民登记的证明，并经配偶户籍所在村的村民选举委员会确认的村民"]⟩
theorem rule_f0dd1ae32a6b_15 (e : Evidence) :
    confirmed check_f0dd1ae32a6b_15 e = true ↔ e.sameCase = true ∧ e.common check_f0dd1ae32a6b_15.head = .yes ∧
      (∃ s ∈ check_f0dd1ae32a6b_15.items, matched check_f0dd1ae32a6b_15 e s = true) ∧
      (requiresAll check_f0dd1ae32a6b_15.mode = true → ∀ s ∈ check_f0dd1ae32a6b_15.items, accounted check_f0dd1ae32a6b_15 e s = true) :=
  confirmed_iff check_f0dd1ae32a6b_15 e
set_option maxRecDepth 4096 in
example : tests check_f0dd1ae32a6b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十九条（节选）　在永久性生态公益林范围内，除法律法规规定禁止开展生产经营活动的区域外，对下列森林、林木、林地采取措施进行修复、培育：（一）疏林地、宜林地、迹地，采取封山育林、人工促进天然更新或者人工造林等修复措施，增加森林植被；（二）密度较大、林木竞争激烈、生长发育显著不良的永久性生态公益林，采取抚育采伐等措施，提高森林质量；（三）灌木林和生态防护功能低下的低效林、退化林、残次林、疏林，采取综合改造和补植改造等措施，增强防护功能；（四）成过熟林，采取择伐、渐伐的更新措施，促进天然更新。
连续编号分项核对·列举事项的分项归属
-/
def check_52ff6c746df4_29 : Rule :=
  ⟨"在永久性生态公益林范围内，除法律法规规定禁止开展生产经营活动的区域外，对下列森林、林木、林地采取措施进行修复、培育：", .candidate, ["疏林地、宜林地、迹地，采取封山育林、人工促进天然更新或者人工造林等修复措施，增加森林植被", "密度较大、林木竞争激烈、生长发育显著不良的永久性生态公益林，采取抚育采伐等措施，提高森林质量", "灌木林和生态防护功能低下的低效林、退化林、残次林、疏林，采取综合改造和补植改造等措施，增强防护功能", "成过熟林，采取择伐、渐伐的更新措施，促进天然更新"]⟩
theorem rule_52ff6c746df4_29 (e : Evidence) :
    confirmed check_52ff6c746df4_29 e = true ↔ e.sameCase = true ∧ e.common check_52ff6c746df4_29.head = .yes ∧
      (∃ s ∈ check_52ff6c746df4_29.items, matched check_52ff6c746df4_29 e s = true) ∧
      (requiresAll check_52ff6c746df4_29.mode = true → ∀ s ∈ check_52ff6c746df4_29.items, accounted check_52ff6c746df4_29 e s = true) :=
  confirmed_iff check_52ff6c746df4_29 e
set_option maxRecDepth 4096 in
example : tests check_52ff6c746df4_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第三十五条（节选）　省人民政府林业主管部门建立永久性生态公益林保护效益监测体系，组织开展下列工作：（一）监测永久性生态公益林涵养水源、保育土壤、固碳释氧、积累营养物质、净化大气环境、生物多样性保护等情况；（二）调查永久性生态公益林面积、地类和森林质量等变化情况；（三）评估永久性生态公益林保护实施方案执行情况；（四）发布监测结果。
连续编号分项核对·列举事项的分项归属
-/
def check_52ff6c746df4_35 : Rule :=
  ⟨"省人民政府林业主管部门建立永久性生态公益林保护效益监测体系，组织开展下列工作：", .candidate, ["监测永久性生态公益林涵养水源、保育土壤、固碳释氧、积累营养物质、净化大气环境、生物多样性保护等情况", "调查永久性生态公益林面积、地类和森林质量等变化情况", "评估永久性生态公益林保护实施方案执行情况", "发布监测结果"]⟩
theorem rule_52ff6c746df4_35 (e : Evidence) :
    confirmed check_52ff6c746df4_35 e = true ↔ e.sameCase = true ∧ e.common check_52ff6c746df4_35.head = .yes ∧
      (∃ s ∈ check_52ff6c746df4_35.items, matched check_52ff6c746df4_35 e s = true) ∧
      (requiresAll check_52ff6c746df4_35.mode = true → ∀ s ∈ check_52ff6c746df4_35.items, accounted check_52ff6c746df4_35 e s = true) :=
  confirmed_iff check_52ff6c746df4_35 e
set_option maxRecDepth 4096 in
example : tests check_52ff6c746df4_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第十一条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇、社会救助或者发放抚恤金；（三）请求给付赡养费、抚养费、扶养费；（四）请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金；（五）请求认定公民无民事行为能力或者限制民事行为能力；（六）请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿；（七）请求支付劳务报酬或者因提供劳务造成的人身损害赔偿；（八）请求环境污染、生态破坏、产品质量、农业生产资料损害赔偿；（九）因婚姻家庭纠纷主张民事权益；（十）因农村土地承包经营权纠纷、土地权属纠纷、林权纠纷、宅基地纠纷主张民事权益；（十一）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_5b0efa5aada2_11 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇、社会救助或者发放抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿", "请求支付劳务报酬或者因提供劳务造成的人身损害赔偿", "请求环境污染、生态破坏、产品质量、农业生产资料损害赔偿", "因婚姻家庭纠纷主张民事权益", "因农村土地承包经营权纠纷、土地权属纠纷、林权纠纷、宅基地纠纷主张民事权益", "法律、法规、规章规定的其他情形"]⟩
theorem rule_5b0efa5aada2_11 (e : Evidence) :
    confirmed check_5b0efa5aada2_11 e = true ↔ e.sameCase = true ∧ e.common check_5b0efa5aada2_11.head = .yes ∧
      (∃ s ∈ check_5b0efa5aada2_11.items, matched check_5b0efa5aada2_11 e s = true) ∧
      (requiresAll check_5b0efa5aada2_11.mode = true → ∀ s ∈ check_5b0efa5aada2_11.items, accounted check_5b0efa5aada2_11 e s = true) :=
  confirmed_iff check_5b0efa5aada2_11 e
set_option maxRecDepth 4096 in
example : tests check_5b0efa5aada2_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第二十一条（节选）　法律援助机构对法律援助申请材料进行审查，并按照下列情形办理：（一）申请材料齐全、符合法律援助条件的，在三日内作出给予法律援助的决定；涉及疑难事项需要调查核实的，在七日内作出给予法律援助的决定；（二）申请材料不齐全的，一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人补充材料的时间不计入审查时限；申请人未按照要求补充材料或者作出说明的，视为撤回申请；（三）不符合法律援助条件的，在三日内书面告知申请人并说明理由。
连续编号分项核对·列举事项的分项归属
-/
def check_5b0efa5aada2_21 : Rule :=
  ⟨"法律援助机构对法律援助申请材料进行审查，并按照下列情形办理：", .candidate, ["申请材料齐全、符合法律援助条件的，在三日内作出给予法律援助的决定；涉及疑难事项需要调查核实的，在七日内作出给予法律援助的决定", "申请材料不齐全的，一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人补充材料的时间不计入审查时限；申请人未按照要求补充材料或者作出说明的，视为撤回申请", "不符合法律援助条件的，在三日内书面告知申请人并说明理由"]⟩
theorem rule_5b0efa5aada2_21 (e : Evidence) :
    confirmed check_5b0efa5aada2_21 e = true ↔ e.sameCase = true ∧ e.common check_5b0efa5aada2_21.head = .yes ∧
      (∃ s ∈ check_5b0efa5aada2_21.items, matched check_5b0efa5aada2_21 e s = true) ∧
      (requiresAll check_5b0efa5aada2_21.mode = true → ∀ s ∈ check_5b0efa5aada2_21.items, accounted check_5b0efa5aada2_21 e s = true) :=
  confirmed_iff check_5b0efa5aada2_21 e
set_option maxRecDepth 4096 in
example : tests check_5b0efa5aada2_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十二条（节选）　经营者提供商品或者服务，应当用清晰、明白的语言或者文字向消费者作出真实、全面的介绍和说明，就消费者的询问作出真实、明确的答复，主动向消费者告知下列情况或者出示书面文件：（一）商品的价格、计价单位、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、售后服务等；（二）服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等；（三）可能危及人身、财产安全的说明、警示以及防止危害发生的方法等；（四）法律、行政法规规定的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_1e40c6ff9d63_12 : Rule :=
  ⟨"经营者提供商品或者服务，应当用清晰、明白的语言或者文字向消费者作出真实、全面的介绍和说明，就消费者的询问作出真实、明确的答复，主动向消费者告知下列情况或者出示书面文件：", .candidate, ["商品的价格、计价单位、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、售后服务等", "服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等", "可能危及人身、财产安全的说明、警示以及防止危害发生的方法等", "法律、行政法规规定的其他内容"]⟩
theorem rule_1e40c6ff9d63_12 (e : Evidence) :
    confirmed check_1e40c6ff9d63_12 e = true ↔ e.sameCase = true ∧ e.common check_1e40c6ff9d63_12.head = .yes ∧
      (∃ s ∈ check_1e40c6ff9d63_12.items, matched check_1e40c6ff9d63_12 e s = true) ∧
      (requiresAll check_1e40c6ff9d63_12.mode = true → ∀ s ∈ check_1e40c6ff9d63_12.items, accounted check_1e40c6ff9d63_12 e s = true) :=
  confirmed_iff check_1e40c6ff9d63_12 e
set_option maxRecDepth 4096 in
example : tests check_1e40c6ff9d63_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第八条（节选）　电力设施突发事件发生后，电力设施所有权人应当按照有关规定立即向当地人民政府和上级单位报告，启动应急预案，并采取下列措施：（一）消除危险源，控制事故扩大；（二）对遭受破坏的电力设施进行抢修、排除障碍；（三）其他应急措施。
连续编号分项核对·列举事项的分项归属
-/
def check_4992678c1e0e_8 : Rule :=
  ⟨"电力设施突发事件发生后，电力设施所有权人应当按照有关规定立即向当地人民政府和上级单位报告，启动应急预案，并采取下列措施：", .candidate, ["消除危险源，控制事故扩大", "对遭受破坏的电力设施进行抢修、排除障碍", "其他应急措施"]⟩
theorem rule_4992678c1e0e_8 (e : Evidence) :
    confirmed check_4992678c1e0e_8 e = true ↔ e.sameCase = true ∧ e.common check_4992678c1e0e_8.head = .yes ∧
      (∃ s ∈ check_4992678c1e0e_8.items, matched check_4992678c1e0e_8 e s = true) ∧
      (requiresAll check_4992678c1e0e_8.mode = true → ∀ s ∈ check_4992678c1e0e_8.items, accounted check_4992678c1e0e_8 e s = true) :=
  confirmed_iff check_4992678c1e0e_8 e
set_option maxRecDepth 4096 in
example : tests check_4992678c1e0e_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十五条（节选）　利用电动自行车从事餐饮外卖、同城急送、商超配送等即时配送服务活动的经营企业，应当建立健全道路交通安全责任制度，并遵守下列规定：（一）建立健全从业人员以及车辆管理制度和信息档案；（二）依法参加工伤保险等社会保险；（三）使用的车辆符合国家标准；（四）为从业人员配备符合国家标准的乘员头盔，并督促其规范佩戴；（五）定期组织从业人员进行道路交通安全、消防安全等法律、法规和安全常识的培训、考核；（六）结合有关部门通报的道路交通安全违法、事故情况，完善奖励惩戒机制；（七）督促从业人员规范使用充换电设施；（八）如实记录并向有关主管部门提供为核实道路交通安全违法行为、交通事故所需的车辆行驶数据；（九）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_dadaa28b07cc_35 : Rule :=
  ⟨"利用电动自行车从事餐饮外卖、同城急送、商超配送等即时配送服务活动的经营企业，应当建立健全道路交通安全责任制度，并遵守下列规定：", .duty, ["建立健全从业人员以及车辆管理制度和信息档案", "依法参加工伤保险等社会保险", "使用的车辆符合国家标准", "为从业人员配备符合国家标准的乘员头盔，并督促其规范佩戴", "定期组织从业人员进行道路交通安全、消防安全等法律、法规和安全常识的培训、考核", "结合有关部门通报的道路交通安全违法、事故情况，完善奖励惩戒机制", "督促从业人员规范使用充换电设施", "如实记录并向有关主管部门提供为核实道路交通安全违法行为、交通事故所需的车辆行驶数据", "法律、法规的其他规定"]⟩
theorem rule_dadaa28b07cc_35 (e : Evidence) :
    confirmed check_dadaa28b07cc_35 e = true ↔ e.sameCase = true ∧ e.common check_dadaa28b07cc_35.head = .yes ∧
      (∃ s ∈ check_dadaa28b07cc_35.items, matched check_dadaa28b07cc_35 e s = true) ∧
      (requiresAll check_dadaa28b07cc_35.mode = true → ∀ s ∈ check_dadaa28b07cc_35.items, accounted check_dadaa28b07cc_35 e s = true) :=
  confirmed_iff check_dadaa28b07cc_35 e
set_option maxRecDepth 4096 in
example : tests check_dadaa28b07cc_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第二条（节选）　本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：（一）作品；（二）发明、实用新型、外观设计；（三）商标；（四）地理标志；（五）商业秘密；（六）集成电路布图设计；（七）植物新品种；（八）法律规定的其他客体。
连续编号分项核对·列举事项的分项归属
-/
def check_89a4654f3225_2 : Rule :=
  ⟨"本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：", .candidate, ["作品", "发明、实用新型、外观设计", "商标", "地理标志", "商业秘密", "集成电路布图设计", "植物新品种", "法律规定的其他客体"]⟩
theorem rule_89a4654f3225_2 (e : Evidence) :
    confirmed check_89a4654f3225_2 e = true ↔ e.sameCase = true ∧ e.common check_89a4654f3225_2.head = .yes ∧
      (∃ s ∈ check_89a4654f3225_2.items, matched check_89a4654f3225_2 e s = true) ∧
      (requiresAll check_89a4654f3225_2.mode = true → ∀ s ∈ check_89a4654f3225_2.items, accounted check_89a4654f3225_2 e s = true) :=
  confirmed_iff check_89a4654f3225_2 e
set_option maxRecDepth 4096 in
example : tests check_89a4654f3225_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十六条（节选）　县级以上人民政府应当安排绿色建筑发展资金支持下列活动：(一)绿色建筑相关的新技术、新工艺、新材料、新设备的研究和推广应用；(二)二星级以上绿色建筑、装配式建筑、超低能耗建筑、近零能耗建筑、零能耗建筑、低碳建筑、零碳建筑，以及可再生能源建筑应用、既有民用建筑绿色化改造项目示范和推广；(三)其他应当支持的绿色建筑发展活动。
连续编号分项核对·列举事项的分项归属
-/
def check_604cbc00275b_36 : Rule :=
  ⟨"县级以上人民政府应当安排绿色建筑发展资金支持下列活动：", .candidate, ["绿色建筑相关的新技术、新工艺、新材料、新设备的研究和推广应用", "二星级以上绿色建筑、装配式建筑、超低能耗建筑、近零能耗建筑、零能耗建筑、低碳建筑、零碳建筑，以及可再生能源建筑应用、既有民用建筑绿色化改造项目示范和推广", "其他应当支持的绿色建筑发展活动"]⟩
theorem rule_604cbc00275b_36 (e : Evidence) :
    confirmed check_604cbc00275b_36 e = true ↔ e.sameCase = true ∧ e.common check_604cbc00275b_36.head = .yes ∧
      (∃ s ∈ check_604cbc00275b_36.items, matched check_604cbc00275b_36 e s = true) ∧
      (requiresAll check_604cbc00275b_36.mode = true → ∀ s ∈ check_604cbc00275b_36.items, accounted check_604cbc00275b_36 e s = true) :=
  confirmed_iff check_604cbc00275b_36 e
set_option maxRecDepth 4096 in
example : tests check_604cbc00275b_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第八条（节选）　符合本条例第二条规定，有下列行为之一的，应当确认为见义勇为行为:（一）主动同正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的;（二）主动同正在实施的侵害国家、集体财产或者他人的人身、财产安全的违法犯罪行为作斗争的;（三）扭送在逃或者被通缉的罪犯、犯罪嫌疑人至公安、司法机关或者协助公安、司法机关将其抓获的;（四）在发生自然灾害、事故灾难、公共卫生、社会安全等重大突发事件或者他人遇险时，抢险、救灾、救人的。
连续编号分项核对·择一事由的触发
-/
def check_bc1593e02c5e_8 : Rule :=
  ⟨"符合本条例第二条规定，有下列行为之一的，应当确认为见义勇为行为:", .reason, ["主动同正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的", "主动同正在实施的侵害国家、集体财产或者他人的人身、财产安全的违法犯罪行为作斗争的", "扭送在逃或者被通缉的罪犯、犯罪嫌疑人至公安、司法机关或者协助公安、司法机关将其抓获的", "在发生自然灾害、事故灾难、公共卫生、社会安全等重大突发事件或者他人遇险时，抢险、救灾、救人的"]⟩
theorem rule_bc1593e02c5e_8 (e : Evidence) :
    confirmed check_bc1593e02c5e_8 e = true ↔ e.sameCase = true ∧ e.common check_bc1593e02c5e_8.head = .yes ∧
      (∃ s ∈ check_bc1593e02c5e_8.items, matched check_bc1593e02c5e_8 e s = true) ∧
      (requiresAll check_bc1593e02c5e_8.mode = true → ∀ s ∈ check_bc1593e02c5e_8.items, accounted check_bc1593e02c5e_8 e s = true) :=
  confirmed_iff check_bc1593e02c5e_8 e
set_option maxRecDepth 4096 in
example : tests check_bc1593e02c5e_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十二条（节选）　对见义勇为人员给予下列单项或者多项奖励:（一）授予荣誉称号;（二）颁发奖金;（三）其他奖励。
连续编号分项核对·列举事项的分项归属
-/
def check_bc1593e02c5e_22 : Rule :=
  ⟨"对见义勇为人员给予下列单项或者多项奖励:", .candidate, ["授予荣誉称号", "颁发奖金", "其他奖励"]⟩
theorem rule_bc1593e02c5e_22 (e : Evidence) :
    confirmed check_bc1593e02c5e_22 e = true ↔ e.sameCase = true ∧ e.common check_bc1593e02c5e_22.head = .yes ∧
      (∃ s ∈ check_bc1593e02c5e_22.items, matched check_bc1593e02c5e_22 e s = true) ∧
      (requiresAll check_bc1593e02c5e_22.mode = true → ∀ s ∈ check_bc1593e02c5e_22.items, accounted check_bc1593e02c5e_22 e s = true) :=
  confirmed_iff check_bc1593e02c5e_22 e
set_option maxRecDepth 4096 in
example : tests check_bc1593e02c5e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第十六条（节选）　辅警享有下列权利：（一）获得履行职责必需的工作条件；（二）依法获得劳动报酬，享受福利、社会保险待遇；（三）参加警务技能培训和业务知识培训；（四）对所在单位的工作提出意见和建议；（五）依法对侵害自身合法权益的行为提出申诉；（六）依法解除劳动合同；（七）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_ffd170fc038b_16 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履行职责必需的工作条件", "依法获得劳动报酬，享受福利、社会保险待遇", "参加警务技能培训和业务知识培训", "对所在单位的工作提出意见和建议", "依法对侵害自身合法权益的行为提出申诉", "依法解除劳动合同", "法律、法规规定的其他权利"]⟩
theorem rule_ffd170fc038b_16 (e : Evidence) :
    confirmed check_ffd170fc038b_16 e = true ↔ e.sameCase = true ∧ e.common check_ffd170fc038b_16.head = .yes ∧
      (∃ s ∈ check_ffd170fc038b_16.items, matched check_ffd170fc038b_16 e s = true) ∧
      (requiresAll check_ffd170fc038b_16.mode = true → ∀ s ∈ check_ffd170fc038b_16.items, accounted check_ffd170fc038b_16 e s = true) :=
  confirmed_iff check_ffd170fc038b_16 e
set_option maxRecDepth 4096 in
example : tests check_ffd170fc038b_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十一条（节选）　预防职务犯罪工作的重点是:（一）国家工作人员的招聘、录用和选拔任用;（二）司法机关的司法活动;（三）行政审批和行政执法活动;（四）财政资金和其他资金的管理使用及国有公司、企业、事业单位的财务管理;（五）国有企业重组、改制、上市和破产等活动;（六）银行、保险、证券等金融机构的经营管理活动;（七）煤炭、电力等能源资源开发和生态环境保护活动;（八）公共投资项目的规划和建设、政府采购、土地使用权出让、产权交易、招标投标等活动;（九）医药采购、教育招生、劳动就业、安全生产、食品药品监管等涉及人民群众直接利益的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_cbf45a24c78a_11 : Rule :=
  ⟨"预防职务犯罪工作的重点是:", .candidate, ["国家工作人员的招聘、录用和选拔任用", "司法机关的司法活动", "行政审批和行政执法活动", "财政资金和其他资金的管理使用及国有公司、企业、事业单位的财务管理", "国有企业重组、改制、上市和破产等活动", "银行、保险、证券等金融机构的经营管理活动", "煤炭、电力等能源资源开发和生态环境保护活动", "公共投资项目的规划和建设、政府采购、土地使用权出让、产权交易、招标投标等活动", "医药采购、教育招生、劳动就业、安全生产、食品药品监管等涉及人民群众直接利益的活动"]⟩
theorem rule_cbf45a24c78a_11 (e : Evidence) :
    confirmed check_cbf45a24c78a_11 e = true ↔ e.sameCase = true ∧ e.common check_cbf45a24c78a_11.head = .yes ∧
      (∃ s ∈ check_cbf45a24c78a_11.items, matched check_cbf45a24c78a_11 e s = true) ∧
      (requiresAll check_cbf45a24c78a_11.mode = true → ∀ s ∈ check_cbf45a24c78a_11.items, accounted check_cbf45a24c78a_11 e s = true) :=
  confirmed_iff check_cbf45a24c78a_11 e
set_option maxRecDepth 4096 in
example : tests check_cbf45a24c78a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第二十五条（节选）　检察机关、监察机关、审计机关开展预防职务犯罪工作，可以采取下列措施:（一）要求有关单位和人员如实、及时地提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者复制;（二）要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明;（三）责令有关单位和人员停止违反法律、法规和行政纪律的行为;（四）建议有关机关对有违反法律、法规或者严重违反行政纪律嫌疑的人员暂停其执行职务。
连续编号分项核对·列举事项的分项归属
-/
def check_cbf45a24c78a_25 : Rule :=
  ⟨"检察机关、监察机关、审计机关开展预防职务犯罪工作，可以采取下列措施:", .candidate, ["要求有关单位和人员如实、及时地提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者复制", "要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明", "责令有关单位和人员停止违反法律、法规和行政纪律的行为", "建议有关机关对有违反法律、法规或者严重违反行政纪律嫌疑的人员暂停其执行职务"]⟩
theorem rule_cbf45a24c78a_25 (e : Evidence) :
    confirmed check_cbf45a24c78a_25 e = true ↔ e.sameCase = true ∧ e.common check_cbf45a24c78a_25.head = .yes ∧
      (∃ s ∈ check_cbf45a24c78a_25.items, matched check_cbf45a24c78a_25 e s = true) ∧
      (requiresAll check_cbf45a24c78a_25.mode = true → ∀ s ∈ check_cbf45a24c78a_25.items, accounted check_cbf45a24c78a_25 e s = true) :=
  confirmed_iff check_cbf45a24c78a_25 e
set_option maxRecDepth 4096 in
example : tests check_cbf45a24c78a_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第二十二条（节选）　食品小作坊不得生产加工下列食品：（一）保健食品；（二）特殊医学用途配方食品；（三）婴幼儿配方食品，专供婴幼儿、孕产妇等特定人群的主辅食品；（四）乳制品；（五）国家和本省规定禁止生产的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_e87f9fb5337d_22 : Rule :=
  ⟨"食品小作坊不得生产加工下列食品：", .prohibited, ["保健食品", "特殊医学用途配方食品", "婴幼儿配方食品，专供婴幼儿、孕产妇等特定人群的主辅食品", "乳制品", "国家和本省规定禁止生产的其他食品"]⟩
theorem rule_e87f9fb5337d_22 (e : Evidence) :
    confirmed check_e87f9fb5337d_22 e = true ↔ e.sameCase = true ∧ e.common check_e87f9fb5337d_22.head = .yes ∧
      (∃ s ∈ check_e87f9fb5337d_22.items, matched check_e87f9fb5337d_22 e s = true) ∧
      (requiresAll check_e87f9fb5337d_22.mode = true → ∀ s ∈ check_e87f9fb5337d_22.items, accounted check_e87f9fb5337d_22 e s = true) :=
  confirmed_iff check_e87f9fb5337d_22 e
set_option maxRecDepth 4096 in
example : tests check_e87f9fb5337d_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
