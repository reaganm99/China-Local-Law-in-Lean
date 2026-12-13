import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第七条（节选）　乡、民族乡、镇的人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：（一）检查、督促宪法、法律、法规及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定在本行政区域内的遵守和执行；（二）听取和审议本级人民政府的经济、教育、科学、文化、卫生、民政、民族、社会治安等工作情况的报告，监督本级人民政府的工作；（三）根据本级人民政府的建议，决定对本行政区域内的国民经济和社会发展计划、财政预算的部分变更；（四）检查、督促本级人民政府及有关单位办理本级人民代表大会代表提出的建议、批评、意见；（五）组织本级人民代表大会代表对本级国家机关和有关单位的工作进行评议和视察；（六）联系本级人民代表大会代表和接受上一级人民代表大会常务委员会的委托，联系本行政区域内的上级人民代表大会代表，组织代表小组开展活动；（七）受理人民群众对本级国家机关和工作人员的申诉和意见；（八）根据乡长、镇长的提名，决定副乡长、副镇长的个别任免，并报本级人民代表大会备案；（九）受理乡镇人大主席团成员、乡长、副乡长、镇长、副镇长的辞职；决定接受辞职的，报本级人民代表大会备案。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d5ca48b12460_7 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：", .role, ["检查、督促宪法、法律、法规及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定在本行政区域内的遵守和执行", "听取和审议本级人民政府的经济、教育、科学、文化、卫生、民政、民族、社会治安等工作情况的报告，监督本级人民政府的工作", "根据本级人民政府的建议，决定对本行政区域内的国民经济和社会发展计划、财政预算的部分变更", "检查、督促本级人民政府及有关单位办理本级人民代表大会代表提出的建议、批评、意见", "组织本级人民代表大会代表对本级国家机关和有关单位的工作进行评议和视察", "联系本级人民代表大会代表和接受上一级人民代表大会常务委员会的委托，联系本行政区域内的上级人民代表大会代表，组织代表小组开展活动", "受理人民群众对本级国家机关和工作人员的申诉和意见", "根据乡长、镇长的提名，决定副乡长、副镇长的个别任免，并报本级人民代表大会备案", "受理乡镇人大主席团成员、乡长、副乡长、镇长、副镇长的辞职；决定接受辞职的，报本级人民代表大会备案"]⟩
theorem rule_d5ca48b12460_7 (e : Evidence) :
    confirmed check_d5ca48b12460_7 e = true ↔ e.sameCase = true ∧ e.common check_d5ca48b12460_7.head = .yes ∧
      (∃ s ∈ check_d5ca48b12460_7.items, matched check_d5ca48b12460_7 e s = true) ∧
      (requiresAll check_d5ca48b12460_7.mode = true → ∀ s ∈ check_d5ca48b12460_7.items, accounted check_d5ca48b12460_7 e s = true) :=
  confirmed_iff check_d5ca48b12460_7 e
set_option maxRecDepth 4096 in
example : tests check_d5ca48b12460_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十一条（节选）　产品质量监督检查所需费用按下列规定处理:（一）技术监督管理部门组织的监督抽查，所需检验费用由同级财政列支；其他有关部门组织的检查所需费用由部门自有资金中开支；（二）技术监督管理部门组织的统一监督检查、定期监督检查按国家规定的收费标准收取检验费；（三）售前报检的检验费用由报检单位承担；（四）仲裁检验和复验费用由责任方承担。
连续编号分项核对·列举事项的分项归属
-/
def check_a038fca6cae9_11 : Rule :=
  ⟨"产品质量监督检查所需费用按下列规定处理:", .candidate, ["技术监督管理部门组织的监督抽查，所需检验费用由同级财政列支；其他有关部门组织的检查所需费用由部门自有资金中开支", "技术监督管理部门组织的统一监督检查、定期监督检查按国家规定的收费标准收取检验费", "售前报检的检验费用由报检单位承担", "仲裁检验和复验费用由责任方承担"]⟩
theorem rule_a038fca6cae9_11 (e : Evidence) :
    confirmed check_a038fca6cae9_11 e = true ↔ e.sameCase = true ∧ e.common check_a038fca6cae9_11.head = .yes ∧
      (∃ s ∈ check_a038fca6cae9_11.items, matched check_a038fca6cae9_11 e s = true) ∧
      (requiresAll check_a038fca6cae9_11.mode = true → ∀ s ∈ check_a038fca6cae9_11.items, accounted check_a038fca6cae9_11 e s = true) :=
  confirmed_iff check_a038fca6cae9_11 e
set_option maxRecDepth 4096 in
example : tests check_a038fca6cae9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第六条（节选）　下列事项不应当作为代表议案提出：（一）属于省人民政府行政管理职权范围内的事项；（二）应当由州（市）、县（市、区）人大及其常委会和同级人民政府处理的事项；（三）属于人民法院审判权和人民检察院检察权范围内的事项；（四）属于政党、社会团体、企业事业单位、组织和个人的事务；（五）其他不属于省人大及其常委会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e9109e2158a0_6 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["属于省人民政府行政管理职权范围内的事项", "应当由州（市）、县（市、区）人大及其常委会和同级人民政府处理的事项", "属于人民法院审判权和人民检察院检察权范围内的事项", "属于政党、社会团体、企业事业单位、组织和个人的事务", "其他不属于省人大及其常委会职权范围内的事项"]⟩
theorem rule_e9109e2158a0_6 (e : Evidence) :
    confirmed check_e9109e2158a0_6 e = true ↔ e.sameCase = true ∧ e.common check_e9109e2158a0_6.head = .yes ∧
      (∃ s ∈ check_e9109e2158a0_6.items, matched check_e9109e2158a0_6 e s = true) ∧
      (requiresAll check_e9109e2158a0_6.mode = true → ∀ s ∈ check_e9109e2158a0_6.items, accounted check_e9109e2158a0_6 e s = true) :=
  confirmed_iff check_e9109e2158a0_6 e
set_option maxRecDepth 4096 in
example : tests check_e9109e2158a0_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第六条（节选）　省人大常委会决定任免省人民政府下列人员：（一）在省人民代表大会闭会期间，省长因故不能担任职务的时候，由省人大常委会主任会议从副省长中提名，决定代理省长；（二）在省人民代表大会闭会期间，根据省长或者代理省长提名，决定任免个别副省长；（三）根据省长或者代理省长提名，决定任免省人民政府秘书长、省人民政府组成部门的主任、厅长，由省人民政府报国务院备案。
连续编号分项核对·列举事项的分项归属
-/
def check_07c036b9f43e_6 : Rule :=
  ⟨"省人大常委会决定任免省人民政府下列人员：", .candidate, ["在省人民代表大会闭会期间，省长因故不能担任职务的时候，由省人大常委会主任会议从副省长中提名，决定代理省长", "在省人民代表大会闭会期间，根据省长或者代理省长提名，决定任免个别副省长", "根据省长或者代理省长提名，决定任免省人民政府秘书长、省人民政府组成部门的主任、厅长，由省人民政府报国务院备案"]⟩
theorem rule_07c036b9f43e_6 (e : Evidence) :
    confirmed check_07c036b9f43e_6 e = true ↔ e.sameCase = true ∧ e.common check_07c036b9f43e_6.head = .yes ∧
      (∃ s ∈ check_07c036b9f43e_6.items, matched check_07c036b9f43e_6 e s = true) ∧
      (requiresAll check_07c036b9f43e_6.mode = true → ∀ s ∈ check_07c036b9f43e_6.items, accounted check_07c036b9f43e_6 e s = true) :=
  confirmed_iff check_07c036b9f43e_6 e
set_option maxRecDepth 4096 in
example : tests check_07c036b9f43e_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第七条（节选）　省人大常委会任免省监察委员会下列人员：（一）在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，由省人大常委会主任会议从省监察委员会副主任中提名，决定代理主任；（二）根据省监察委员会主任或者代理主任提名，任免省监察委员会副主任、委员。
连续编号分项核对·列举事项的分项归属
-/
def check_07c036b9f43e_7 : Rule :=
  ⟨"省人大常委会任免省监察委员会下列人员：", .candidate, ["在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，由省人大常委会主任会议从省监察委员会副主任中提名，决定代理主任", "根据省监察委员会主任或者代理主任提名，任免省监察委员会副主任、委员"]⟩
theorem rule_07c036b9f43e_7 (e : Evidence) :
    confirmed check_07c036b9f43e_7 e = true ↔ e.sameCase = true ∧ e.common check_07c036b9f43e_7.head = .yes ∧
      (∃ s ∈ check_07c036b9f43e_7.items, matched check_07c036b9f43e_7 e s = true) ∧
      (requiresAll check_07c036b9f43e_7.mode = true → ∀ s ∈ check_07c036b9f43e_7.items, accounted check_07c036b9f43e_7 e s = true) :=
  confirmed_iff check_07c036b9f43e_7 e
set_option maxRecDepth 4096 in
example : tests check_07c036b9f43e_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第八条（节选）　省人大常委会任免省高级人民法院下列人员：（一）在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，由省人大常委会主任会议从省高级人民法院副院长中提名，决定代理院长；（二）根据省高级人民法院院长或者代理院长提名，任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员；（三）根据省高级人民法院院长或者代理院长提名，任免昆明铁路运输中级法院、昆明铁路运输法院、开远铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
连续编号分项核对·列举事项的分项归属
-/
def check_07c036b9f43e_8 : Rule :=
  ⟨"省人大常委会任免省高级人民法院下列人员：", .candidate, ["在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，由省人大常委会主任会议从省高级人民法院副院长中提名，决定代理院长", "根据省高级人民法院院长或者代理院长提名，任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员", "根据省高级人民法院院长或者代理院长提名，任免昆明铁路运输中级法院、昆明铁路运输法院、开远铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员"]⟩
theorem rule_07c036b9f43e_8 (e : Evidence) :
    confirmed check_07c036b9f43e_8 e = true ↔ e.sameCase = true ∧ e.common check_07c036b9f43e_8.head = .yes ∧
      (∃ s ∈ check_07c036b9f43e_8.items, matched check_07c036b9f43e_8 e s = true) ∧
      (requiresAll check_07c036b9f43e_8.mode = true → ∀ s ∈ check_07c036b9f43e_8.items, accounted check_07c036b9f43e_8 e s = true) :=
  confirmed_iff check_07c036b9f43e_8 e
set_option maxRecDepth 4096 in
example : tests check_07c036b9f43e_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第九条（节选）　省人大常委会任免省人民检察院下列人员：（一）在省人民代表大会闭会期间，省人民检察院检察长因故不能担任职务的时候，由省人大常委会主任会议从省人民检察院副检察长中提名，决定代理检察长，并分别由省人民检察院报最高人民检察院、省人大常委会报全国人民代表大会常务委员会备案；（二）根据省人民检察院检察长或者代理检察长提名，任免省人民检察院副检察长、检察委员会委员、检察员；（三）根据省人民检察院检察长或者代理检察长提名，任免省人民检察院昆明铁路运输分院、昆明铁路运输检察院、开远铁路运输检察院检察长、副检察长、检察委员会委员、检察员；（四）根据省人民检察院检察长或者代理检察长提请，批准任免州（市）人民检察院检察长。
连续编号分项核对·列举事项的分项归属
-/
def check_07c036b9f43e_9 : Rule :=
  ⟨"省人大常委会任免省人民检察院下列人员：", .candidate, ["在省人民代表大会闭会期间，省人民检察院检察长因故不能担任职务的时候，由省人大常委会主任会议从省人民检察院副检察长中提名，决定代理检察长，并分别由省人民检察院报最高人民检察院、省人大常委会报全国人民代表大会常务委员会备案", "根据省人民检察院检察长或者代理检察长提名，任免省人民检察院副检察长、检察委员会委员、检察员", "根据省人民检察院检察长或者代理检察长提名，任免省人民检察院昆明铁路运输分院、昆明铁路运输检察院、开远铁路运输检察院检察长、副检察长、检察委员会委员、检察员", "根据省人民检察院检察长或者代理检察长提请，批准任免州（市）人民检察院检察长"]⟩
theorem rule_07c036b9f43e_9 (e : Evidence) :
    confirmed check_07c036b9f43e_9 e = true ↔ e.sameCase = true ∧ e.common check_07c036b9f43e_9.head = .yes ∧
      (∃ s ∈ check_07c036b9f43e_9.items, matched check_07c036b9f43e_9 e s = true) ∧
      (requiresAll check_07c036b9f43e_9.mode = true → ∀ s ∈ check_07c036b9f43e_9.items, accounted check_07c036b9f43e_9 e s = true) :=
  confirmed_iff check_07c036b9f43e_9 e
set_option maxRecDepth 4096 in
example : tests check_07c036b9f43e_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第四条（节选）　省人大常委会对省人民政府下列经济工作实施监督：（一）国民经济和社会发展总体规划（以下简称总体规划）、国民经济和社会发展年度计划（以下简称年度计划）的编制、执行及调整情况；（二）重大经济事项；（三）经济运行调控情况；（四）有关法律、法规和重大经济政策的贯彻执行情况；（五）法律、法规或者省人民代表大会授权实施监督的其他经济工作事项。
连续编号分项核对·列举事项的分项归属
-/
def check_45e8c844b237_4 : Rule :=
  ⟨"省人大常委会对省人民政府下列经济工作实施监督：", .candidate, ["国民经济和社会发展总体规划（以下简称总体规划）、国民经济和社会发展年度计划（以下简称年度计划）的编制、执行及调整情况", "重大经济事项", "经济运行调控情况", "有关法律、法规和重大经济政策的贯彻执行情况", "法律、法规或者省人民代表大会授权实施监督的其他经济工作事项"]⟩
theorem rule_45e8c844b237_4 (e : Evidence) :
    confirmed check_45e8c844b237_4 e = true ↔ e.sameCase = true ∧ e.common check_45e8c844b237_4.head = .yes ∧
      (∃ s ∈ check_45e8c844b237_4.items, matched check_45e8c844b237_4 e s = true) ∧
      (requiresAll check_45e8c844b237_4.mode = true → ∀ s ∈ check_45e8c844b237_4.items, accounted check_45e8c844b237_4 e s = true) :=
  confirmed_iff check_45e8c844b237_4 e
set_option maxRecDepth 4096 in
example : tests check_45e8c844b237_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十七条（节选）　有权提出议案的组织和人员可以向省人大常委会提出对重大经济事项监督的议案，并按下列程序提请审议：（一）主任会议提出的，由省人大常委会会议审议；（二）省人民政府提出的，由主任会议先交有关专门委员会或者委托有关工作委员会审议并提出报告，再决定提请省人大常委会会议审议；（三）省人民代表大会有关专门委员会提出的，由主任会议决定提请省人大常委会会议审议；（四）省人大常委会组成人员联名提出的，由主任会议决定是否提请省人大常委会会议审议，或者先交有关专门委员会审议并提出报告，也可以委托有关工作委员会审议并提出报告，再由主任会议决定是否提请省人大常委会会议审议。
连续编号分项核对·列举事项的分项归属
-/
def check_45e8c844b237_17 : Rule :=
  ⟨"有权提出议案的组织和人员可以向省人大常委会提出对重大经济事项监督的议案，并按下列程序提请审议：", .candidate, ["主任会议提出的，由省人大常委会会议审议", "省人民政府提出的，由主任会议先交有关专门委员会或者委托有关工作委员会审议并提出报告，再决定提请省人大常委会会议审议", "省人民代表大会有关专门委员会提出的，由主任会议决定提请省人大常委会会议审议", "省人大常委会组成人员联名提出的，由主任会议决定是否提请省人大常委会会议审议，或者先交有关专门委员会审议并提出报告，也可以委托有关工作委员会审议并提出报告，再由主任会议决定是否提请省人大常委会会议审议"]⟩
theorem rule_45e8c844b237_17 (e : Evidence) :
    confirmed check_45e8c844b237_17 e = true ↔ e.sameCase = true ∧ e.common check_45e8c844b237_17.head = .yes ∧
      (∃ s ∈ check_45e8c844b237_17.items, matched check_45e8c844b237_17 e s = true) ∧
      (requiresAll check_45e8c844b237_17.mode = true → ∀ s ∈ check_45e8c844b237_17.items, accounted check_45e8c844b237_17 e s = true) :=
  confirmed_iff check_45e8c844b237_17 e
set_option maxRecDepth 4096 in
example : tests check_45e8c844b237_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第五条（节选）　下列重大事项，省人民政府、省高级人民法院、省人民检察院应当向省人大常委会报告，省人大常委会应当提出审议意见，必要时，可以作出决议、决定:（一）省域城镇体系规划的制定和修改；（二）跨州（市）行政区域的省级区域发展规划实施的重要情况；（三）国有资产监管的重要情况；（四）有省级财政资金投入或者政府融资的重大项目；（五）教育、医疗卫生、社会保障、就业等民生方面的重要情况；（六）经济建设和社会发展的重要情况；（七）审判、检察工作中的重要情况；（八）省人大常委会认为需要报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0669701bbd59_5 : Rule :=
  ⟨"下列重大事项，省人民政府、省高级人民法院、省人民检察院应当向省人大常委会报告，省人大常委会应当提出审议意见，必要时，可以作出决议、决定:", .candidate, ["省域城镇体系规划的制定和修改", "跨州（市）行政区域的省级区域发展规划实施的重要情况", "国有资产监管的重要情况", "有省级财政资金投入或者政府融资的重大项目", "教育、医疗卫生、社会保障、就业等民生方面的重要情况", "经济建设和社会发展的重要情况", "审判、检察工作中的重要情况", "省人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_0669701bbd59_5 (e : Evidence) :
    confirmed check_0669701bbd59_5 e = true ↔ e.sameCase = true ∧ e.common check_0669701bbd59_5.head = .yes ∧
      (∃ s ∈ check_0669701bbd59_5.items, matched check_0669701bbd59_5 e s = true) ∧
      (requiresAll check_0669701bbd59_5.mode = true → ∀ s ∈ check_0669701bbd59_5.items, accounted check_0669701bbd59_5 e s = true) :=
  confirmed_iff check_0669701bbd59_5 e
set_option maxRecDepth 4096 in
example : tests check_0669701bbd59_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第八条（节选）　县级以上人民政府应当对下列科技成果转化项目，采取政府采购、研究开发资助、研发后补助、发布产业技术指导目录、示范推广等方式给予支持：（一）能够促进高质量跨越式发展新业态、新商业模式的；（二）能够加快民族地区、边境地区、贫困地区社会经济发展的；（三）能够提高生态修复、水污染防治、电磁污染防治等环境保护能力和防灾减灾能力，促进绿色技术发展的；（四）能够促进面向南亚东南亚科技创新中心建设的；（五）能够促进高原特色现代农业发展或者乡村振兴的；（六）能够改善民生和促进健康云南建设的；（七）能够促进军民科技成果相互转化的；（八）法律法规规定的其他项目。
连续编号分项核对·列举事项的分项归属
-/
def check_063ba18f75c9_8 : Rule :=
  ⟨"县级以上人民政府应当对下列科技成果转化项目，采取政府采购、研究开发资助、研发后补助、发布产业技术指导目录、示范推广等方式给予支持：", .candidate, ["能够促进高质量跨越式发展新业态、新商业模式的", "能够加快民族地区、边境地区、贫困地区社会经济发展的", "能够提高生态修复、水污染防治、电磁污染防治等环境保护能力和防灾减灾能力，促进绿色技术发展的", "能够促进面向南亚东南亚科技创新中心建设的", "能够促进高原特色现代农业发展或者乡村振兴的", "能够改善民生和促进健康云南建设的", "能够促进军民科技成果相互转化的", "法律法规规定的其他项目"]⟩
theorem rule_063ba18f75c9_8 (e : Evidence) :
    confirmed check_063ba18f75c9_8 e = true ↔ e.sameCase = true ∧ e.common check_063ba18f75c9_8.head = .yes ∧
      (∃ s ∈ check_063ba18f75c9_8.items, matched check_063ba18f75c9_8 e s = true) ∧
      (requiresAll check_063ba18f75c9_8.mode = true → ∀ s ∈ check_063ba18f75c9_8.items, accounted check_063ba18f75c9_8 e s = true) :=
  confirmed_iff check_063ba18f75c9_8 e
set_option maxRecDepth 4096 in
example : tests check_063ba18f75c9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第二十一条（节选）　从事电子交易服务的单位应当建立投诉、受理机制，对经营主体利用其网站从事的经营活动负责监督，并负有下列职责：（一）定期核验经营主体的身份信息、经营凭证和信用程度；（二）采取数据备份、故障恢复等措施，保障电子交易数据的安全、完整和准确；（三）对要求保密的信息采取安全保密措施；（四）其他保障正常经营活动的措施。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e153af2ce67c_21 : Rule :=
  ⟨"从事电子交易服务的单位应当建立投诉、受理机制，对经营主体利用其网站从事的经营活动负责监督，并负有下列职责：", .role, ["定期核验经营主体的身份信息、经营凭证和信用程度", "采取数据备份、故障恢复等措施，保障电子交易数据的安全、完整和准确", "对要求保密的信息采取安全保密措施", "其他保障正常经营活动的措施"]⟩
theorem rule_e153af2ce67c_21 (e : Evidence) :
    confirmed check_e153af2ce67c_21 e = true ↔ e.sameCase = true ∧ e.common check_e153af2ce67c_21.head = .yes ∧
      (∃ s ∈ check_e153af2ce67c_21.items, matched check_e153af2ce67c_21 e s = true) ∧
      (requiresAll check_e153af2ce67c_21.mode = true → ∀ s ∈ check_e153af2ce67c_21.items, accounted check_e153af2ce67c_21 e s = true) :=
  confirmed_iff check_e153af2ce67c_21 e
set_option maxRecDepth 4096 in
example : tests check_e153af2ce67c_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第四条（节选）　本条例所称的全民健身体育设施是指下列体育训练、竞技和健身的运动场所和固定设备：（一）国家投资或者彩票公益金投资建设的体育设施；（二）社会筹资兴建的体育设施；（三）机关、企业事业单位和其他社会组织的内部体育设施；（四）城市社区和农村的体育设施；（五）各类经营性体育设施。
连续编号分项核对·列举事项的分项归属
-/
def check_f94b97ff836f_4 : Rule :=
  ⟨"本条例所称的全民健身体育设施是指下列体育训练、竞技和健身的运动场所和固定设备：", .candidate, ["国家投资或者彩票公益金投资建设的体育设施", "社会筹资兴建的体育设施", "机关、企业事业单位和其他社会组织的内部体育设施", "城市社区和农村的体育设施", "各类经营性体育设施"]⟩
theorem rule_f94b97ff836f_4 (e : Evidence) :
    confirmed check_f94b97ff836f_4 e = true ↔ e.sameCase = true ∧ e.common check_f94b97ff836f_4.head = .yes ∧
      (∃ s ∈ check_f94b97ff836f_4.items, matched check_f94b97ff836f_4 e s = true) ∧
      (requiresAll check_f94b97ff836f_4.mode = true → ∀ s ∈ check_f94b97ff836f_4.items, accounted check_f94b97ff836f_4 e s = true) :=
  confirmed_iff check_f94b97ff836f_4 e
set_option maxRecDepth 4096 in
example : tests check_f94b97ff836f_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二十一条（节选）　警务辅助人员享有下列权利：（一）获得履行职责必要的工作条件；（二）依法获得劳动报酬，享受法定福利、保险待遇；（三）依法参加工会；（四）接受教育培训；（五）对所在单位的工作提出意见和建议；（六）对侵害自身合法权益的行为，依法提出申诉或者控告；（七）法律、法规、规章规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_78a7762085a8_21 : Rule :=
  ⟨"警务辅助人员享有下列权利：", .candidate, ["获得履行职责必要的工作条件", "依法获得劳动报酬，享受法定福利、保险待遇", "依法参加工会", "接受教育培训", "对所在单位的工作提出意见和建议", "对侵害自身合法权益的行为，依法提出申诉或者控告", "法律、法规、规章规定和劳动合同约定的其他权利"]⟩
theorem rule_78a7762085a8_21 (e : Evidence) :
    confirmed check_78a7762085a8_21 e = true ↔ e.sameCase = true ∧ e.common check_78a7762085a8_21.head = .yes ∧
      (∃ s ∈ check_78a7762085a8_21.items, matched check_78a7762085a8_21 e s = true) ∧
      (requiresAll check_78a7762085a8_21.mode = true → ∀ s ∈ check_78a7762085a8_21.items, accounted check_78a7762085a8_21 e s = true) :=
  confirmed_iff check_78a7762085a8_21 e
set_option maxRecDepth 4096 in
example : tests check_78a7762085a8_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十条（节选）　警务辅助人员在履行职责过程中，有下列情形之一的，应当回避：（一）是案（事）件的当事人或者其近亲属的；（二）本人或者其近亲属与案（事）件有利害关系的；（三）与案（事）件当事人有其他关系，可能影响公正处理的。
连续编号分项核对·择一事由的触发
-/
def check_78a7762085a8_30 : Rule :=
  ⟨"警务辅助人员在履行职责过程中，有下列情形之一的，应当回避：", .reason, ["是案（事）件的当事人或者其近亲属的", "本人或者其近亲属与案（事）件有利害关系的", "与案（事）件当事人有其他关系，可能影响公正处理的"]⟩
theorem rule_78a7762085a8_30 (e : Evidence) :
    confirmed check_78a7762085a8_30 e = true ↔ e.sameCase = true ∧ e.common check_78a7762085a8_30.head = .yes ∧
      (∃ s ∈ check_78a7762085a8_30.items, matched check_78a7762085a8_30 e s = true) ∧
      (requiresAll check_78a7762085a8_30.mode = true → ∀ s ∈ check_78a7762085a8_30.items, accounted check_78a7762085a8_30 e s = true) :=
  confirmed_iff check_78a7762085a8_30 e
set_option maxRecDepth 4096 in
example : tests check_78a7762085a8_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第八条（节选）　农药经营者不得经营下列农药：（一）无农药登记证或者农药临时登记证的；（二）无农药生产许可证或者生产批准文件的；（三）无产品质量合格证的；（四）假冒、劣质的；（五）包装上未附标签、标签残缺不清或者擅自修改标签内容的；（六）国家明令禁止生产或者撤销登记的；（七）省农业行政主管部门明文规定禁止经营的。
连续编号分项核对·列举禁令的行为命中
-/
def check_7d44156e580f_8 : Rule :=
  ⟨"农药经营者不得经营下列农药：", .prohibited, ["无农药登记证或者农药临时登记证的", "无农药生产许可证或者生产批准文件的", "无产品质量合格证的", "假冒、劣质的", "包装上未附标签、标签残缺不清或者擅自修改标签内容的", "国家明令禁止生产或者撤销登记的", "省农业行政主管部门明文规定禁止经营的"]⟩
theorem rule_7d44156e580f_8 (e : Evidence) :
    confirmed check_7d44156e580f_8 e = true ↔ e.sameCase = true ∧ e.common check_7d44156e580f_8.head = .yes ∧
      (∃ s ∈ check_7d44156e580f_8.items, matched check_7d44156e580f_8 e s = true) ∧
      (requiresAll check_7d44156e580f_8.mode = true → ∀ s ∈ check_7d44156e580f_8.items, accounted check_7d44156e580f_8 e s = true) :=
  confirmed_iff check_7d44156e580f_8 e
set_option maxRecDepth 4096 in
example : tests check_7d44156e580f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第七条（节选）　人力资源社会保障行政部门履行下列劳动监察职责：（一）宣传贯彻劳动和社会保障法律、法规；（二）监督检查用人单位、中介服务机构遵守劳动和社会保障法律、法规的情况，依法纠正和查处违法行为；（三）受理对违反劳动和社会保障法律、法规行为的举报；参与处理因劳动纠纷引起的突发事件；参与并监督破产企业、被兼并企业欠发职工工资、社会保险费用和职工安置的处理；（四）指导和监督下级人力资源社会保障行政部门的劳动监察工作；培训、管理劳动监察人员；（五）法律、法规规定的其他监察职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3721f41a2614_7 : Rule :=
  ⟨"人力资源社会保障行政部门履行下列劳动监察职责：", .role, ["宣传贯彻劳动和社会保障法律、法规", "监督检查用人单位、中介服务机构遵守劳动和社会保障法律、法规的情况，依法纠正和查处违法行为", "受理对违反劳动和社会保障法律、法规行为的举报；参与处理因劳动纠纷引起的突发事件；参与并监督破产企业、被兼并企业欠发职工工资、社会保险费用和职工安置的处理", "指导和监督下级人力资源社会保障行政部门的劳动监察工作；培训、管理劳动监察人员", "法律、法规规定的其他监察职责"]⟩
theorem rule_3721f41a2614_7 (e : Evidence) :
    confirmed check_3721f41a2614_7 e = true ↔ e.sameCase = true ∧ e.common check_3721f41a2614_7.head = .yes ∧
      (∃ s ∈ check_3721f41a2614_7.items, matched check_3721f41a2614_7 e s = true) ∧
      (requiresAll check_3721f41a2614_7.mode = true → ∀ s ∈ check_3721f41a2614_7.items, accounted check_3721f41a2614_7 e s = true) :=
  confirmed_iff check_3721f41a2614_7 e
set_option maxRecDepth 4096 in
example : tests check_3721f41a2614_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第五条（节选）　人大街道工委根据县级人大常委会的安排和交办，做好下列工作：（一）组织街道辖区内的县级人大代表听取和讨论街道办事处、县级国家机关在街道设立的派出机构有关专项工作报告；（二）组织街道辖区内的县级人大代表听取街道办事处预算执行、国有资产管理情况的报告，对预算执行和国有资产管理进行监督；（三）组织街道辖区内的县级人大代表对街道办事处以及县级国家机关在街道设立的派出机构的工作进行评议；（四）组织街道辖区内的县级人大代表对落实民生实事等工作情况开展监督；（五）组织街道辖区内的县级人大代表对法律、法规或者相关法律制度在街道辖区内的实施情况开展执法检查；（六）组织街道辖区内的县级人大代表开展视察调研、联系选民、向原选区选民报告履职情况等活动，协助县级人大常委会建立县级人大代表履职档案；（七）开展人大基层立法联系工作，收集法律、法规实施中的问题和意见建议，反映人民群众立法诉求；（八）协助做好街道辖区内县级人大代表的选举、罢免、补选等有关工作；（九）办理县级人大常委会交办的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_e59ace26e153_5 : Rule :=
  ⟨"人大街道工委根据县级人大常委会的安排和交办，做好下列工作：", .candidate, ["组织街道辖区内的县级人大代表听取和讨论街道办事处、县级国家机关在街道设立的派出机构有关专项工作报告", "组织街道辖区内的县级人大代表听取街道办事处预算执行、国有资产管理情况的报告，对预算执行和国有资产管理进行监督", "组织街道辖区内的县级人大代表对街道办事处以及县级国家机关在街道设立的派出机构的工作进行评议", "组织街道辖区内的县级人大代表对落实民生实事等工作情况开展监督", "组织街道辖区内的县级人大代表对法律、法规或者相关法律制度在街道辖区内的实施情况开展执法检查", "组织街道辖区内的县级人大代表开展视察调研、联系选民、向原选区选民报告履职情况等活动，协助县级人大常委会建立县级人大代表履职档案", "开展人大基层立法联系工作，收集法律、法规实施中的问题和意见建议，反映人民群众立法诉求", "协助做好街道辖区内县级人大代表的选举、罢免、补选等有关工作", "办理县级人大常委会交办的其他工作"]⟩
theorem rule_e59ace26e153_5 (e : Evidence) :
    confirmed check_e59ace26e153_5 e = true ↔ e.sameCase = true ∧ e.common check_e59ace26e153_5.head = .yes ∧
      (∃ s ∈ check_e59ace26e153_5.items, matched check_e59ace26e153_5 e s = true) ∧
      (requiresAll check_e59ace26e153_5.mode = true → ∀ s ∈ check_e59ace26e153_5.items, accounted check_e59ace26e153_5 e s = true) :=
  confirmed_iff check_e59ace26e153_5 e
set_option maxRecDepth 4096 in
example : tests check_e59ace26e153_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第六条（节选）　下列情况不应当作为代表建议、批评和意见提出：（一）涉及解决代表本人及其亲属个人问题的；（二）代转人民群众来信的；（三）属于学术探讨、产品推介的；（四）缺少实际内容的；（五）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_e934690c6559_6 : Rule :=
  ⟨"下列情况不应当作为代表建议、批评和意见提出：", .candidate, ["涉及解决代表本人及其亲属个人问题的", "代转人民群众来信的", "属于学术探讨、产品推介的", "缺少实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_e934690c6559_6 (e : Evidence) :
    confirmed check_e934690c6559_6 e = true ↔ e.sameCase = true ∧ e.common check_e934690c6559_6.head = .yes ∧
      (∃ s ∈ check_e934690c6559_6.items, matched check_e934690c6559_6 e s = true) ∧
      (requiresAll check_e934690c6559_6.mode = true → ∀ s ∈ check_e934690c6559_6.items, accounted check_e934690c6559_6 e s = true) :=
  confirmed_iff check_e934690c6559_6 e
set_option maxRecDepth 4096 in
example : tests check_e934690c6559_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十九条（节选）　制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_82e591382a37_39 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "依法予以撤销"]⟩
theorem rule_82e591382a37_39 (e : Evidence) :
    confirmed check_82e591382a37_39 e = true ↔ e.sameCase = true ∧ e.common check_82e591382a37_39.head = .yes ∧
      (∃ s ∈ check_82e591382a37_39.items, matched check_82e591382a37_39 e s = true) ∧
      (requiresAll check_82e591382a37_39.mode = true → ∀ s ∈ check_82e591382a37_39.items, accounted check_82e591382a37_39 e s = true) :=
  confirmed_iff check_82e591382a37_39 e
set_option maxRecDepth 4096 in
example : tests check_82e591382a37_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十九条（节选）　省人民政府授权的机构依照有关法律、法规的规定，对州（市）人民政府下列土地利用和土地管理情况进行督查：（一）耕地保护情况；（二）土地开发利用和节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家和省有关土地管理重大决策落实情况；（五）土地管理法律、法规执行情况；（六）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_05f6355fd45e_59 : Rule :=
  ⟨"省人民政府授权的机构依照有关法律、法规的规定，对州（市）人民政府下列土地利用和土地管理情况进行督查：", .candidate, ["耕地保护情况", "土地开发利用和节约集约利用情况", "国土空间规划编制和实施情况", "国家和省有关土地管理重大决策落实情况", "土地管理法律、法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_05f6355fd45e_59 (e : Evidence) :
    confirmed check_05f6355fd45e_59 e = true ↔ e.sameCase = true ∧ e.common check_05f6355fd45e_59.head = .yes ∧
      (∃ s ∈ check_05f6355fd45e_59.items, matched check_05f6355fd45e_59 e s = true) ∧
      (requiresAll check_05f6355fd45e_59.mode = true → ∀ s ∈ check_05f6355fd45e_59.items, accounted check_05f6355fd45e_59 e s = true) :=
  confirmed_iff check_05f6355fd45e_59 e
set_option maxRecDepth 4096 in
example : tests check_05f6355fd45e_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第七条（节选）　失业保险基金由下列各项构成：（一）用人单位和职工缴纳的失业保险费；（二）失业保险基金的利息；（三）按规定收取的失业保险费滞纳金；（四）财政补贴；（五）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_5613db692789_7 : Rule :=
  ⟨"失业保险基金由下列各项构成：", .candidate, ["用人单位和职工缴纳的失业保险费", "失业保险基金的利息", "按规定收取的失业保险费滞纳金", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_5613db692789_7 (e : Evidence) :
    confirmed check_5613db692789_7 e = true ↔ e.sameCase = true ∧ e.common check_5613db692789_7.head = .yes ∧
      (∃ s ∈ check_5613db692789_7.items, matched check_5613db692789_7 e s = true) ∧
      (requiresAll check_5613db692789_7.mode = true → ∀ s ∈ check_5613db692789_7.items, accounted check_5613db692789_7 e s = true) :=
  confirmed_iff check_5613db692789_7 e
set_option maxRecDepth 4096 in
example : tests check_5613db692789_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十二条（节选）　失业保险基金用于下列支出：（一）失业保险金；（二）领取失业保险金期间的医疗补助金；（三）领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属抚恤金；（四）领取失业保险金的失业人员的职业培训、职业介绍补贴；（五）领取失业保险金期间自谋职业人员的创业补助；（六）为实施失业调控的就业补助；（七）国务院规定或者批准的与失业保险有关的其他支出。
连续编号分项核对·列举事项的分项归属
-/
def check_5613db692789_12 : Rule :=
  ⟨"失业保险基金用于下列支出：", .candidate, ["失业保险金", "领取失业保险金期间的医疗补助金", "领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属抚恤金", "领取失业保险金的失业人员的职业培训、职业介绍补贴", "领取失业保险金期间自谋职业人员的创业补助", "为实施失业调控的就业补助", "国务院规定或者批准的与失业保险有关的其他支出"]⟩
theorem rule_5613db692789_12 (e : Evidence) :
    confirmed check_5613db692789_12 e = true ↔ e.sameCase = true ∧ e.common check_5613db692789_12.head = .yes ∧
      (∃ s ∈ check_5613db692789_12.items, matched check_5613db692789_12 e s = true) ∧
      (requiresAll check_5613db692789_12.mode = true → ∀ s ∈ check_5613db692789_12.items, accounted check_5613db692789_12 e s = true) :=
  confirmed_iff check_5613db692789_12 e
set_option maxRecDepth 4096 in
example : tests check_5613db692789_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十六条（节选）　失业人员在领取失业保险金期间出现下列情形之一的，停止发放失业保险金，并同时停止享受其他失业保险待遇：（一）重新就业的；（二）应征服兵役的；（三）移居境外的；（四）享受基本养老保险待遇的；（五）被判刑收监执行或者被劳动教养的；（六）无正当理由拒不接受劳动就业服务机构介绍工作的；（七）有法律、法规规定的其他情形的。
连续编号分项核对·择一事由的触发
-/
def check_5613db692789_16 : Rule :=
  ⟨"失业人员在领取失业保险金期间出现下列情形之一的，停止发放失业保险金，并同时停止享受其他失业保险待遇：", .reason, ["重新就业的", "应征服兵役的", "移居境外的", "享受基本养老保险待遇的", "被判刑收监执行或者被劳动教养的", "无正当理由拒不接受劳动就业服务机构介绍工作的", "有法律、法规规定的其他情形的"]⟩
theorem rule_5613db692789_16 (e : Evidence) :
    confirmed check_5613db692789_16 e = true ↔ e.sameCase = true ∧ e.common check_5613db692789_16.head = .yes ∧
      (∃ s ∈ check_5613db692789_16.items, matched check_5613db692789_16 e s = true) ∧
      (requiresAll check_5613db692789_16.mode = true → ∀ s ∈ check_5613db692789_16.items, accounted check_5613db692789_16 e s = true) :=
  confirmed_iff check_5613db692789_16 e
set_option maxRecDepth 4096 in
example : tests check_5613db692789_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十七条（节选）　下列情形下发生的造成学生人身损害后果的事故，学校行为并无不当的，应当依法免除其事故责任：（一）在学生自行上学、放学、返校、离校途中发生的；（二）在学生自行外出或者擅自离校期间发生的；（三）其他在学校管理职责范围外发生的。
连续编号分项核对·列举事项的分项归属
-/
def check_97b28c9ae061_47 : Rule :=
  ⟨"下列情形下发生的造成学生人身损害后果的事故，学校行为并无不当的，应当依法免除其事故责任：", .candidate, ["在学生自行上学、放学、返校、离校途中发生的", "在学生自行外出或者擅自离校期间发生的", "其他在学校管理职责范围外发生的"]⟩
theorem rule_97b28c9ae061_47 (e : Evidence) :
    confirmed check_97b28c9ae061_47 e = true ↔ e.sameCase = true ∧ e.common check_97b28c9ae061_47.head = .yes ∧
      (∃ s ∈ check_97b28c9ae061_47.items, matched check_97b28c9ae061_47 e s = true) ∧
      (requiresAll check_97b28c9ae061_47.mode = true → ∀ s ∈ check_97b28c9ae061_47.items, accounted check_97b28c9ae061_47 e s = true) :=
  confirmed_iff check_97b28c9ae061_47 e
set_option maxRecDepth 4096 in
example : tests check_97b28c9ae061_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二十条（节选）　本办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3bc990566fe4_20 : Rule :=
  ⟨"本办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_3bc990566fe4_20 (e : Evidence) :
    confirmed check_3bc990566fe4_20 e = true ↔ e.sameCase = true ∧ e.common check_3bc990566fe4_20.head = .yes ∧
      (∃ s ∈ check_3bc990566fe4_20.items, matched check_3bc990566fe4_20 e s = true) ∧
      (requiresAll check_3bc990566fe4_20.mode = true → ∀ s ∈ check_3bc990566fe4_20.items, accounted check_3bc990566fe4_20 e s = true) :=
  confirmed_iff check_3bc990566fe4_20 e
set_option maxRecDepth 4096 in
example : tests check_3bc990566fe4_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十二条（节选）　村民委员会的主要职责:（一）宣传和执行法律、法规和政策，负责本村自治管理制度建设，拟定村民自治章程、村规民约草案，教育和引导村民遵纪守法，履行法律义务；（二）负责召集村民会议、村民代表会议，执行会议作出的决定，维护村民的合法权益；（三）编制和组织实施本村经济社会发展规划、年度计划，协助编制、实施村庄建设规划；（四）管理本村集体所有的土地和其他财产以及村级财务，承担本村生产的服务和协调工作，支持和组织村民依法发展合作经济和其他经济，支持集体经济组织依法独立自主进行的经济活动，维护以家庭承包经营为基础、统分结合的双层经营体制；（五）办理本村公共事务和公益事业，引导村民合理利用自然资源，保护和改善生态环境；（六）调解民间纠纷，促进团结互助和家庭和睦，开展崇尚科学、移风易俗等社会主义精神文明建设活动；（七）协助人民政府做好社会治安、社会保障、民族宗教、义务教育、计划生育等方面的工作，向人民政府反映村民的意见、建议。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_338b9f9fd12f_12 : Rule :=
  ⟨"村民委员会的主要职责:", .role, ["宣传和执行法律、法规和政策，负责本村自治管理制度建设，拟定村民自治章程、村规民约草案，教育和引导村民遵纪守法，履行法律义务", "负责召集村民会议、村民代表会议，执行会议作出的决定，维护村民的合法权益", "编制和组织实施本村经济社会发展规划、年度计划，协助编制、实施村庄建设规划", "管理本村集体所有的土地和其他财产以及村级财务，承担本村生产的服务和协调工作，支持和组织村民依法发展合作经济和其他经济，支持集体经济组织依法独立自主进行的经济活动，维护以家庭承包经营为基础、统分结合的双层经营体制", "办理本村公共事务和公益事业，引导村民合理利用自然资源，保护和改善生态环境", "调解民间纠纷，促进团结互助和家庭和睦，开展崇尚科学、移风易俗等社会主义精神文明建设活动", "协助人民政府做好社会治安、社会保障、民族宗教、义务教育、计划生育等方面的工作，向人民政府反映村民的意见、建议"]⟩
theorem rule_338b9f9fd12f_12 (e : Evidence) :
    confirmed check_338b9f9fd12f_12 e = true ↔ e.sameCase = true ∧ e.common check_338b9f9fd12f_12.head = .yes ∧
      (∃ s ∈ check_338b9f9fd12f_12.items, matched check_338b9f9fd12f_12 e s = true) ∧
      (requiresAll check_338b9f9fd12f_12.mode = true → ∀ s ∈ check_338b9f9fd12f_12.items, accounted check_338b9f9fd12f_12 e s = true) :=
  confirmed_iff check_338b9f9fd12f_12 e
set_option maxRecDepth 4096 in
example : tests check_338b9f9fd12f_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十七条（节选）　有下列成绩的地区、单位和个人，由各级人民政府给予奖励和表彰：（一）宣传和贯彻执行水土保持法律、法规，组织实施水土保持工作成绩显著的；（二）防治水土流失成效显著的；（三）在水土保持科学研究、技术推广、技术服务和水土保持教学、人才培训工作中成绩显著的；（四）在水土保持监督检查工作中坚持原则、秉公执法成绩显著的；（五）检举破坏水土资源行为有功的。
连续编号分项核对·列举事项的分项归属
-/
def check_0ce113956418_27 : Rule :=
  ⟨"有下列成绩的地区、单位和个人，由各级人民政府给予奖励和表彰：", .candidate, ["宣传和贯彻执行水土保持法律、法规，组织实施水土保持工作成绩显著的", "防治水土流失成效显著的", "在水土保持科学研究、技术推广、技术服务和水土保持教学、人才培训工作中成绩显著的", "在水土保持监督检查工作中坚持原则、秉公执法成绩显著的", "检举破坏水土资源行为有功的"]⟩
theorem rule_0ce113956418_27 (e : Evidence) :
    confirmed check_0ce113956418_27 e = true ↔ e.sameCase = true ∧ e.common check_0ce113956418_27.head = .yes ∧
      (∃ s ∈ check_0ce113956418_27.items, matched check_0ce113956418_27 e s = true) ∧
      (requiresAll check_0ce113956418_27.mode = true → ∀ s ∈ check_0ce113956418_27.items, accounted check_0ce113956418_27 e s = true) :=
  confirmed_iff check_0ce113956418_27 e
set_option maxRecDepth 4096 in
example : tests check_0ce113956418_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十条（节选）　工会劳动法律监督委员会对调查情况进行审查，并根据具体情况作出下列处理:（一）认为用人单位不存在违反劳动法律、法规行为或者经督促已经改正的，应当向情况反映者说明；（二）认为用人单位存在违反劳动法律、法规行为的，提请工会主席审签《工会劳动法律监督意见书》后，向用人单位发出。
连续编号分项核对·列举事项的分项归属
-/
def check_b1b055269ebd_20 : Rule :=
  ⟨"工会劳动法律监督委员会对调查情况进行审查，并根据具体情况作出下列处理:", .candidate, ["认为用人单位不存在违反劳动法律、法规行为或者经督促已经改正的，应当向情况反映者说明", "认为用人单位存在违反劳动法律、法规行为的，提请工会主席审签《工会劳动法律监督意见书》后，向用人单位发出"]⟩
theorem rule_b1b055269ebd_20 (e : Evidence) :
    confirmed check_b1b055269ebd_20 e = true ↔ e.sameCase = true ∧ e.common check_b1b055269ebd_20.head = .yes ∧
      (∃ s ∈ check_b1b055269ebd_20.items, matched check_b1b055269ebd_20 e s = true) ∧
      (requiresAll check_b1b055269ebd_20.mode = true → ∀ s ∈ check_b1b055269ebd_20.items, accounted check_b1b055269ebd_20 e s = true) :=
  confirmed_iff check_b1b055269ebd_20 e
set_option maxRecDepth 4096 in
example : tests check_b1b055269ebd_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四十条（节选）　建设监理单位违反本条例，有下列行为之一的，按照下列规定处罚：（一）转让监理业务的，由县以上建设行政主管部门责令改正，没收违法所得，可以责令停业整顿，由省建设行政主管部门降低资质等级或者吊销资质证书；（二）无证或者超越资质等级承接监理业务，转让、转借监理资质证书的，由县以上建设行政主管部门责令限期改正，没收违法所得，处违法所得二倍以下的罚款，由省建设行政主管部门降低资质等级或者吊销资质证书；（三）建设监理单位与勘察、设计、施工、建设工程质量监督机构等单位有隶属关系或者是受监理工程的施工、设备、制造和材料供应单位或者上述单位的合伙经营者的，由省建设行政主管部门责令限期改正，逾期不改的，降低资质等级或者吊销资质证书。
连续编号分项核对·择一事由的触发
-/
def check_4b13c7f8c6f2_40 : Rule :=
  ⟨"建设监理单位违反本条例，有下列行为之一的，按照下列规定处罚：", .reason, ["转让监理业务的，由县以上建设行政主管部门责令改正，没收违法所得，可以责令停业整顿，由省建设行政主管部门降低资质等级或者吊销资质证书", "无证或者超越资质等级承接监理业务，转让、转借监理资质证书的，由县以上建设行政主管部门责令限期改正，没收违法所得，处违法所得二倍以下的罚款，由省建设行政主管部门降低资质等级或者吊销资质证书", "建设监理单位与勘察、设计、施工、建设工程质量监督机构等单位有隶属关系或者是受监理工程的施工、设备、制造和材料供应单位或者上述单位的合伙经营者的，由省建设行政主管部门责令限期改正，逾期不改的，降低资质等级或者吊销资质证书"]⟩
theorem rule_4b13c7f8c6f2_40 (e : Evidence) :
    confirmed check_4b13c7f8c6f2_40 e = true ↔ e.sameCase = true ∧ e.common check_4b13c7f8c6f2_40.head = .yes ∧
      (∃ s ∈ check_4b13c7f8c6f2_40.items, matched check_4b13c7f8c6f2_40 e s = true) ∧
      (requiresAll check_4b13c7f8c6f2_40.mode = true → ∀ s ∈ check_4b13c7f8c6f2_40.items, accounted check_4b13c7f8c6f2_40 e s = true) :=
  confirmed_iff check_4b13c7f8c6f2_40 e
set_option maxRecDepth 4096 in
example : tests check_4b13c7f8c6f2_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三条（节选）　慈善活动，是指自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：（一）扶贫、济困；（二）扶老、救孤、恤病、助残、优抚；（三）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害；（四）促进教育、科学、文化、卫生、体育等事业的发展；（五）防治污染和其他公害，保护和改善生态环境；（六）符合慈善法规定的其他公益活动。
连续编号分项核对·列举事项的分项归属
-/
def check_df51939f6279_3 : Rule :=
  ⟨"慈善活动，是指自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：", .candidate, ["扶贫、济困", "扶老、救孤、恤病、助残、优抚", "救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害", "促进教育、科学、文化、卫生、体育等事业的发展", "防治污染和其他公害，保护和改善生态环境", "符合慈善法规定的其他公益活动"]⟩
theorem rule_df51939f6279_3 (e : Evidence) :
    confirmed check_df51939f6279_3 e = true ↔ e.sameCase = true ∧ e.common check_df51939f6279_3.head = .yes ∧
      (∃ s ∈ check_df51939f6279_3.items, matched check_df51939f6279_3 e s = true) ∧
      (requiresAll check_df51939f6279_3.mode = true → ∀ s ∈ check_df51939f6279_3.items, accounted check_df51939f6279_3 e s = true) :=
  confirmed_iff check_df51939f6279_3 e
set_option maxRecDepth 4096 in
example : tests check_df51939f6279_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十一条（节选）　投标人有下列行为之一的，由有关行政主管部门取消其1年至2年内参加依法必须进行招标的项目的投标资格：（一）以行贿谋取中标；（二）3年内2次以上串通投标；（三）串通投标行为损害招标人、其他投标人或者国家、集体、公民的合法利益，造成直接经济损失30万元以上；（四）其他串通投标情节严重的行为。
连续编号分项核对·择一事由的触发
-/
def check_9f542fa7761f_51 : Rule :=
  ⟨"投标人有下列行为之一的，由有关行政主管部门取消其1年至2年内参加依法必须进行招标的项目的投标资格：", .reason, ["以行贿谋取中标", "3年内2次以上串通投标", "串通投标行为损害招标人、其他投标人或者国家、集体、公民的合法利益，造成直接经济损失30万元以上", "其他串通投标情节严重的行为"]⟩
theorem rule_9f542fa7761f_51 (e : Evidence) :
    confirmed check_9f542fa7761f_51 e = true ↔ e.sameCase = true ∧ e.common check_9f542fa7761f_51.head = .yes ∧
      (∃ s ∈ check_9f542fa7761f_51.items, matched check_9f542fa7761f_51 e s = true) ∧
      (requiresAll check_9f542fa7761f_51.mode = true → ∀ s ∈ check_9f542fa7761f_51.items, accounted check_9f542fa7761f_51 e s = true) :=
  confirmed_iff check_9f542fa7761f_51 e
set_option maxRecDepth 4096 in
example : tests check_9f542fa7761f_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十二条（节选）　投标人有下列行为之一的，由有关行政主管部门取消其1年至3年内参加依法必须进行招标的项目的投标资格：（一）伪造、变造资格、资质证书或者其他许可证件骗取中标；（二）3年内2次以上使用他人名义投标；（三）弄虚作假骗取中标给招标人造成直接经济损失30万元以上；（四）其他弄虚作假骗取中标情节严重的行为。
连续编号分项核对·择一事由的触发
-/
def check_9f542fa7761f_52 : Rule :=
  ⟨"投标人有下列行为之一的，由有关行政主管部门取消其1年至3年内参加依法必须进行招标的项目的投标资格：", .reason, ["伪造、变造资格、资质证书或者其他许可证件骗取中标", "3年内2次以上使用他人名义投标", "弄虚作假骗取中标给招标人造成直接经济损失30万元以上", "其他弄虚作假骗取中标情节严重的行为"]⟩
theorem rule_9f542fa7761f_52 (e : Evidence) :
    confirmed check_9f542fa7761f_52 e = true ↔ e.sameCase = true ∧ e.common check_9f542fa7761f_52.head = .yes ∧
      (∃ s ∈ check_9f542fa7761f_52.items, matched check_9f542fa7761f_52 e s = true) ∧
      (requiresAll check_9f542fa7761f_52.mode = true → ∀ s ∈ check_9f542fa7761f_52.items, accounted check_9f542fa7761f_52 e s = true) :=
  confirmed_iff check_9f542fa7761f_52 e
set_option maxRecDepth 4096 in
example : tests check_9f542fa7761f_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十七条（节选）　在一、二级保护区范围内不得新建、使用对无线电台（站）造成影响的下列设施设备：（一）高压输电线及变电站；（二）工业、科学和医疗等辐射无线电波的非无线电设备；（三）建筑物、金属栅栏、架空金属缆线等设施。
连续编号分项核对·列举禁令的行为命中
-/
def check_7de1530649c5_17 : Rule :=
  ⟨"在一、二级保护区范围内不得新建、使用对无线电台（站）造成影响的下列设施设备：", .prohibited, ["高压输电线及变电站", "工业、科学和医疗等辐射无线电波的非无线电设备", "建筑物、金属栅栏、架空金属缆线等设施"]⟩
theorem rule_7de1530649c5_17 (e : Evidence) :
    confirmed check_7de1530649c5_17 e = true ↔ e.sameCase = true ∧ e.common check_7de1530649c5_17.head = .yes ∧
      (∃ s ∈ check_7de1530649c5_17.items, matched check_7de1530649c5_17 e s = true) ∧
      (requiresAll check_7de1530649c5_17.mode = true → ∀ s ∈ check_7de1530649c5_17.items, accounted check_7de1530649c5_17 e s = true) :=
  confirmed_iff check_7de1530649c5_17 e
set_option maxRecDepth 4096 in
example : tests check_7de1530649c5_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十一条（节选）　省机构编制管理机关对下列事项提出方案，依照国家有关规定报请批准：（一）全省国家机关设置和调整的总体方案；（二）省级国家机关所属部门的设置和调整；（三）各级行政编制总额的确定和调整。
连续编号分项核对·列举事项的分项归属
-/
def check_9e3bf129cc3b_31 : Rule :=
  ⟨"省机构编制管理机关对下列事项提出方案，依照国家有关规定报请批准：", .candidate, ["全省国家机关设置和调整的总体方案", "省级国家机关所属部门的设置和调整", "各级行政编制总额的确定和调整"]⟩
theorem rule_9e3bf129cc3b_31 (e : Evidence) :
    confirmed check_9e3bf129cc3b_31 e = true ↔ e.sameCase = true ∧ e.common check_9e3bf129cc3b_31.head = .yes ∧
      (∃ s ∈ check_9e3bf129cc3b_31.items, matched check_9e3bf129cc3b_31 e s = true) ∧
      (requiresAll check_9e3bf129cc3b_31.mode = true → ∀ s ∈ check_9e3bf129cc3b_31.items, accounted check_9e3bf129cc3b_31 e s = true) :=
  confirmed_iff check_9e3bf129cc3b_31 e
set_option maxRecDepth 4096 in
example : tests check_9e3bf129cc3b_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十二条（节选）　县级以上机构编制管理机关对下列事项进行审核后，依法报有审核、审批权的机关批准：（一）国家机关的机构设置和调整总体方案的实施方案；（二）下级国家机关的机构个别设置和调整的方案；（三）国家机关的机构职能配置、内设机构、人员编制方案；（四）事业单位设置和调整的总体方案。
连续编号分项核对·列举事项的分项归属
-/
def check_9e3bf129cc3b_32 : Rule :=
  ⟨"县级以上机构编制管理机关对下列事项进行审核后，依法报有审核、审批权的机关批准：", .candidate, ["国家机关的机构设置和调整总体方案的实施方案", "下级国家机关的机构个别设置和调整的方案", "国家机关的机构职能配置、内设机构、人员编制方案", "事业单位设置和调整的总体方案"]⟩
theorem rule_9e3bf129cc3b_32 (e : Evidence) :
    confirmed check_9e3bf129cc3b_32 e = true ↔ e.sameCase = true ∧ e.common check_9e3bf129cc3b_32.head = .yes ∧
      (∃ s ∈ check_9e3bf129cc3b_32.items, matched check_9e3bf129cc3b_32 e s = true) ∧
      (requiresAll check_9e3bf129cc3b_32.mode = true → ∀ s ∈ check_9e3bf129cc3b_32.items, accounted check_9e3bf129cc3b_32 e s = true) :=
  confirmed_iff check_9e3bf129cc3b_32 e
set_option maxRecDepth 4096 in
example : tests check_9e3bf129cc3b_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十二条（节选）　县级以上档案主管部门依法对档案馆和机关、团体、企业事业单位以及其他组织的下列档案工作情况进行监督检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位等的档案工作监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_771023c484ae_52 : Rule :=
  ⟨"县级以上档案主管部门依法对档案馆和机关、团体、企业事业单位以及其他组织的下列档案工作情况进行监督检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位等的档案工作监督和指导情况"]⟩
theorem rule_771023c484ae_52 (e : Evidence) :
    confirmed check_771023c484ae_52 e = true ↔ e.sameCase = true ∧ e.common check_771023c484ae_52.head = .yes ∧
      (∃ s ∈ check_771023c484ae_52.items, matched check_771023c484ae_52 e s = true) ∧
      (requiresAll check_771023c484ae_52.mode = true → ∀ s ∈ check_771023c484ae_52.items, accounted check_771023c484ae_52 e s = true) :=
  confirmed_iff check_771023c484ae_52 e
set_option maxRecDepth 4096 in
example : tests check_771023c484ae_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十三条（节选）　对下列森林火灾，应当立即报告省人民政府森林防火指挥机构办公室：（一）国界两侧5公里以内的森林火灾；（二）受害森林面积50公顷以上的森林火灾；（三）造成1人以上死亡或者3人以上重伤的森林火灾；（四）威胁居民区（点）或者重要设施的森林火灾；（五）12小时尚未得到有效控制的森林火灾；（六）自然保护区、风景名胜区、城市面山的森林火灾；（七）省、州（市）交界地区的森林火灾；（八）需要省级支援扑救的森林火灾。
连续编号分项核对·列举事项的分项归属
-/
def check_329dec0875f5_33 : Rule :=
  ⟨"对下列森林火灾，应当立即报告省人民政府森林防火指挥机构办公室：", .candidate, ["国界两侧5公里以内的森林火灾", "受害森林面积50公顷以上的森林火灾", "造成1人以上死亡或者3人以上重伤的森林火灾", "威胁居民区（点）或者重要设施的森林火灾", "12小时尚未得到有效控制的森林火灾", "自然保护区、风景名胜区、城市面山的森林火灾", "省、州（市）交界地区的森林火灾", "需要省级支援扑救的森林火灾"]⟩
theorem rule_329dec0875f5_33 (e : Evidence) :
    confirmed check_329dec0875f5_33 e = true ↔ e.sameCase = true ∧ e.common check_329dec0875f5_33.head = .yes ∧
      (∃ s ∈ check_329dec0875f5_33.items, matched check_329dec0875f5_33 e s = true) ∧
      (requiresAll check_329dec0875f5_33.mode = true → ∀ s ∈ check_329dec0875f5_33.items, accounted check_329dec0875f5_33 e s = true) :=
  confirmed_iff check_329dec0875f5_33 e
set_option maxRecDepth 4096 in
example : tests check_329dec0875f5_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第九条（节选）　水土流失潜在危险较大且集中连片的下列区域，应当划定为水土流失重点预防区：（一）江河两岸一级山脊线以内范围；（二）湖泊和水库径流区；（三）水源涵养区、饮用水水源保护区；（四）草甸、热带雨林和高寒山区等区域。
连续编号分项核对·列举事项的分项归属
-/
def check_abd02babb14d_9 : Rule :=
  ⟨"水土流失潜在危险较大且集中连片的下列区域，应当划定为水土流失重点预防区：", .candidate, ["江河两岸一级山脊线以内范围", "湖泊和水库径流区", "水源涵养区、饮用水水源保护区", "草甸、热带雨林和高寒山区等区域"]⟩
theorem rule_abd02babb14d_9 (e : Evidence) :
    confirmed check_abd02babb14d_9 e = true ↔ e.sameCase = true ∧ e.common check_abd02babb14d_9.head = .yes ∧
      (∃ s ∈ check_abd02babb14d_9.items, matched check_abd02babb14d_9 e s = true) ∧
      (requiresAll check_abd02babb14d_9.mode = true → ∀ s ∈ check_abd02babb14d_9.items, accounted check_abd02babb14d_9 e s = true) :=
  confirmed_iff check_abd02babb14d_9 e
set_option maxRecDepth 4096 in
example : tests check_abd02babb14d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十条（节选）　水土流失严重且集中连片的下列区域，应当划定为水土流失重点治理区：（一）坡耕地和荒山、荒沟、荒丘、荒滩等分布区；（二）石漠化区、干热河谷区；（三）崩塌、滑坡危险区；（四）泥石流易发区；（五）大型尾矿库区、露天开采区、矿山采空区；（六）其他生态环境恶化、水旱灾害严重区。
连续编号分项核对·列举事项的分项归属
-/
def check_abd02babb14d_10 : Rule :=
  ⟨"水土流失严重且集中连片的下列区域，应当划定为水土流失重点治理区：", .candidate, ["坡耕地和荒山、荒沟、荒丘、荒滩等分布区", "石漠化区、干热河谷区", "崩塌、滑坡危险区", "泥石流易发区", "大型尾矿库区、露天开采区、矿山采空区", "其他生态环境恶化、水旱灾害严重区"]⟩
theorem rule_abd02babb14d_10 (e : Evidence) :
    confirmed check_abd02babb14d_10 e = true ↔ e.sameCase = true ∧ e.common check_abd02babb14d_10.head = .yes ∧
      (∃ s ∈ check_abd02babb14d_10.items, matched check_abd02babb14d_10 e s = true) ∧
      (requiresAll check_abd02babb14d_10.mode = true → ∀ s ∈ check_abd02babb14d_10.items, accounted check_abd02babb14d_10 e s = true) :=
  confirmed_iff check_abd02babb14d_10 e
set_option maxRecDepth 4096 in
example : tests check_abd02babb14d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十三条（节选）　下列地区的水土流失，应当分类治理：（一）江河、湖泊和水库周边区域，主要采取营造水土保持林、水源涵养林等措施，建立面山防护林体系；（二）石漠化地区，主要采取修建水平梯田、配置坡面截水沟、蓄水池等措施，控制土壤冲刷，保护耕作土层、改良土壤；（三）崩塌、滑坡危险区和泥石流易发区，主要采取建设谷坊、拦沙坝、排导槽、挡土墙、抗滑桩等水土保持工程措施；（四）生态脆弱地区，主要采取禁牧或者轮牧、禁伐、封禁抚育或者能源替代等措施。
连续编号分项核对·列举事项的分项归属
-/
def check_abd02babb14d_23 : Rule :=
  ⟨"下列地区的水土流失，应当分类治理：", .candidate, ["江河、湖泊和水库周边区域，主要采取营造水土保持林、水源涵养林等措施，建立面山防护林体系", "石漠化地区，主要采取修建水平梯田、配置坡面截水沟、蓄水池等措施，控制土壤冲刷，保护耕作土层、改良土壤", "崩塌、滑坡危险区和泥石流易发区，主要采取建设谷坊、拦沙坝、排导槽、挡土墙、抗滑桩等水土保持工程措施", "生态脆弱地区，主要采取禁牧或者轮牧、禁伐、封禁抚育或者能源替代等措施"]⟩
theorem rule_abd02babb14d_23 (e : Evidence) :
    confirmed check_abd02babb14d_23 e = true ↔ e.sameCase = true ∧ e.common check_abd02babb14d_23.head = .yes ∧
      (∃ s ∈ check_abd02babb14d_23.items, matched check_abd02babb14d_23 e s = true) ∧
      (requiresAll check_abd02babb14d_23.mode = true → ∀ s ∈ check_abd02babb14d_23.items, accounted check_abd02babb14d_23 e s = true) :=
  confirmed_iff check_abd02babb14d_23 e
set_option maxRecDepth 4096 in
example : tests check_abd02babb14d_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十八条（节选）　下列区域应当划定为水文监测环境保护范围：（一）长江、珠江、澜沧江、怒江、红河干流云南段的水文测站基本水尺断面上、下游各1000米，其他河流的水文测站基本水尺断面上、下游各100米至500米，两岸界限为河堤外侧之间的区域，没有河堤的，为两岸高于历史最高洪水位1米以下的区域；（二）降水、蒸发观测场周边以外15米至30米或者按场地周边至障碍物边缘的距离大于障碍物高度的2倍以上；（三）其他水文监测场地的保护范围为监测设施周围2米至10米。
连续编号分项核对·列举事项的分项归属
-/
def check_233b9ca539c8_18 : Rule :=
  ⟨"下列区域应当划定为水文监测环境保护范围：", .candidate, ["长江、珠江、澜沧江、怒江、红河干流云南段的水文测站基本水尺断面上、下游各1000米，其他河流的水文测站基本水尺断面上、下游各100米至500米，两岸界限为河堤外侧之间的区域，没有河堤的，为两岸高于历史最高洪水位1米以下的区域", "降水、蒸发观测场周边以外15米至30米或者按场地周边至障碍物边缘的距离大于障碍物高度的2倍以上", "其他水文监测场地的保护范围为监测设施周围2米至10米"]⟩
theorem rule_233b9ca539c8_18 (e : Evidence) :
    confirmed check_233b9ca539c8_18 e = true ↔ e.sameCase = true ∧ e.common check_233b9ca539c8_18.head = .yes ∧
      (∃ s ∈ check_233b9ca539c8_18.items, matched check_233b9ca539c8_18 e s = true) ∧
      (requiresAll check_233b9ca539c8_18.mode = true → ∀ s ∈ check_233b9ca539c8_18.items, accounted check_233b9ca539c8_18 e s = true) :=
  confirmed_iff check_233b9ca539c8_18 e
set_option maxRecDepth 4096 in
example : tests check_233b9ca539c8_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十三条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）请求因工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故等造成人身损害或者财产损失赔偿；（八）请求环境污染、生态破坏损害赔偿；（九）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_88ed7bdd31cf_13 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬", "请求认定公民无民事行为能力或者限制民事行为能力", "请求因工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故等造成人身损害或者财产损失赔偿", "请求环境污染、生态破坏损害赔偿", "法律、法规、规章规定的其他情形"]⟩
theorem rule_88ed7bdd31cf_13 (e : Evidence) :
    confirmed check_88ed7bdd31cf_13 e = true ↔ e.sameCase = true ∧ e.common check_88ed7bdd31cf_13.head = .yes ∧
      (∃ s ∈ check_88ed7bdd31cf_13.items, matched check_88ed7bdd31cf_13 e s = true) ∧
      (requiresAll check_88ed7bdd31cf_13.mode = true → ∀ s ∈ check_88ed7bdd31cf_13.items, accounted check_88ed7bdd31cf_13 e s = true) :=
  confirmed_iff check_88ed7bdd31cf_13 e
set_option maxRecDepth 4096 in
example : tests check_88ed7bdd31cf_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十二条（节选）　流动人口服务机构受政府有关部门委托，对流动人口提供下列服务：（一）参与房屋租赁管理，采集出租房信息；（二）参与普法宣传和有关法律服务；（三）参与计划生育宣传教育，采集、登记婚育信息，提供计划生育技术服务信息；（四）提供就业、就学、就医、住房信息服务；（五）其他相关服务。
连续编号分项核对·列举事项的分项归属
-/
def check_9b5ad3b45515_22 : Rule :=
  ⟨"流动人口服务机构受政府有关部门委托，对流动人口提供下列服务：", .candidate, ["参与房屋租赁管理，采集出租房信息", "参与普法宣传和有关法律服务", "参与计划生育宣传教育，采集、登记婚育信息，提供计划生育技术服务信息", "提供就业、就学、就医、住房信息服务", "其他相关服务"]⟩
theorem rule_9b5ad3b45515_22 (e : Evidence) :
    confirmed check_9b5ad3b45515_22 e = true ↔ e.sameCase = true ∧ e.common check_9b5ad3b45515_22.head = .yes ∧
      (∃ s ∈ check_9b5ad3b45515_22.items, matched check_9b5ad3b45515_22 e s = true) ∧
      (requiresAll check_9b5ad3b45515_22.mode = true → ∀ s ∈ check_9b5ad3b45515_22.items, accounted check_9b5ad3b45515_22 e s = true) :=
  confirmed_iff check_9b5ad3b45515_22 e
set_option maxRecDepth 4096 in
example : tests check_9b5ad3b45515_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十三条（节选）　流动人口凭《云南省居住证》，按照有关法律、法规和规定，在居住地享有下列公共服务和权益：（一）选举权和被选举权，参与管理有关社会事务；（二）参加社会保险，享受相关待遇；（三）子女接受学前教育、义务教育；（四）申请保障性住房；（五）获得法律援助；（六）免费享受基本公共卫生和计划生育服务；（七）参加职业技能培训和享受公共就业指导服务；（八）参加专业技术职称资格考评、职业（执业）资格考试、职业（执业）资格注册登记；（九）参加驾驶培训并申领机动车驾驶证，办理机动车注册登记手续；（十）办理出入境证件；（十一）换领、补领居民身份证；（十二）国家和我省规定的其他公共服务和权益。
连续编号分项核对·列举事项的分项归属
-/
def check_9b5ad3b45515_23 : Rule :=
  ⟨"流动人口凭《云南省居住证》，按照有关法律、法规和规定，在居住地享有下列公共服务和权益：", .candidate, ["选举权和被选举权，参与管理有关社会事务", "参加社会保险，享受相关待遇", "子女接受学前教育、义务教育", "申请保障性住房", "获得法律援助", "免费享受基本公共卫生和计划生育服务", "参加职业技能培训和享受公共就业指导服务", "参加专业技术职称资格考评、职业（执业）资格考试、职业（执业）资格注册登记", "参加驾驶培训并申领机动车驾驶证，办理机动车注册登记手续", "办理出入境证件", "换领、补领居民身份证", "国家和我省规定的其他公共服务和权益"]⟩
theorem rule_9b5ad3b45515_23 (e : Evidence) :
    confirmed check_9b5ad3b45515_23 e = true ↔ e.sameCase = true ∧ e.common check_9b5ad3b45515_23.head = .yes ∧
      (∃ s ∈ check_9b5ad3b45515_23.items, matched check_9b5ad3b45515_23 e s = true) ∧
      (requiresAll check_9b5ad3b45515_23.mode = true → ∀ s ∈ check_9b5ad3b45515_23.items, accounted check_9b5ad3b45515_23 e s = true) :=
  confirmed_iff check_9b5ad3b45515_23 e
set_option maxRecDepth 4096 in
example : tests check_9b5ad3b45515_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第四十三条（节选）　电力设施突发事件发生后，电力企业应当立即采取下列措施，组织开展救援工作：（一）消除危险源，控制事故扩大；（二）对遭受破坏的电力设施进行抢修，排除障碍；（三）其他应急措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_b5cedd6ce132_43 : Rule :=
  ⟨"电力设施突发事件发生后，电力企业应当立即采取下列措施，组织开展救援工作：", .duty, ["消除危险源，控制事故扩大", "对遭受破坏的电力设施进行抢修，排除障碍", "其他应急措施"]⟩
theorem rule_b5cedd6ce132_43 (e : Evidence) :
    confirmed check_b5cedd6ce132_43 e = true ↔ e.sameCase = true ∧ e.common check_b5cedd6ce132_43.head = .yes ∧
      (∃ s ∈ check_b5cedd6ce132_43.items, matched check_b5cedd6ce132_43 e s = true) ∧
      (requiresAll check_b5cedd6ce132_43.mode = true → ∀ s ∈ check_b5cedd6ce132_43.items, accounted check_b5cedd6ce132_43 e s = true) :=
  confirmed_iff check_b5cedd6ce132_43 e
set_option maxRecDepth 4096 in
example : tests check_b5cedd6ce132_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第八条（节选）　各级社会治安综合治理领导机构的职责：（一）贯彻国家有关社会治安综合治理的法律、法规和方针政策；（二）对本地区一个时期的社会治安综合治理工作作出总体部署，并监督实施；（三）制定本地区社会治安综合治理工作的长远和近期规划，并组织指导各部门、各单位落实社会治安综合治理的各项措施；（四）总结、推广社会治安综合治理工作经验，表彰、奖励社会治安综合治理工作先进单位和个人；（五）对违反本条例的单位或者个人通报批评或者提出处理建议；（六）办理上级社会治安综合治理领导机构和同级人民政府交办的有关事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_7782c8f83ee5_8 : Rule :=
  ⟨"各级社会治安综合治理领导机构的职责：", .role, ["贯彻国家有关社会治安综合治理的法律、法规和方针政策", "对本地区一个时期的社会治安综合治理工作作出总体部署，并监督实施", "制定本地区社会治安综合治理工作的长远和近期规划，并组织指导各部门、各单位落实社会治安综合治理的各项措施", "总结、推广社会治安综合治理工作经验，表彰、奖励社会治安综合治理工作先进单位和个人", "对违反本条例的单位或者个人通报批评或者提出处理建议", "办理上级社会治安综合治理领导机构和同级人民政府交办的有关事项"]⟩
theorem rule_7782c8f83ee5_8 (e : Evidence) :
    confirmed check_7782c8f83ee5_8 e = true ↔ e.sameCase = true ∧ e.common check_7782c8f83ee5_8.head = .yes ∧
      (∃ s ∈ check_7782c8f83ee5_8.items, matched check_7782c8f83ee5_8 e s = true) ∧
      (requiresAll check_7782c8f83ee5_8.mode = true → ∀ s ∈ check_7782c8f83ee5_8.items, accounted check_7782c8f83ee5_8 e s = true) :=
  confirmed_iff check_7782c8f83ee5_8 e
set_option maxRecDepth 4096 in
example : tests check_7782c8f83ee5_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十六条（节选）　符合下列条件之一的单位或者公民，给予表彰、奖励：（一）执行本条例，在社会治安综合治理工作中作出显著成绩的；（二）检举、揭发违法犯罪人员，见义勇为与违法犯罪分子作斗争，对维护社会秩序和公共安全有功的；（三）保护、抢救国家、集体财产有功的；（四）对改造、教育、挽救违法犯罪人员作出突出成绩的；（五）为社会治安综合治理工作提出合理化建议，被采纳后，社会效果显著的；（六）为社会治安综合治理作出其他突出贡献的。
连续编号分项核对·择一事由的触发
-/
def check_7782c8f83ee5_26 : Rule :=
  ⟨"符合下列条件之一的单位或者公民，给予表彰、奖励：", .reason, ["执行本条例，在社会治安综合治理工作中作出显著成绩的", "检举、揭发违法犯罪人员，见义勇为与违法犯罪分子作斗争，对维护社会秩序和公共安全有功的", "保护、抢救国家、集体财产有功的", "对改造、教育、挽救违法犯罪人员作出突出成绩的", "为社会治安综合治理工作提出合理化建议，被采纳后，社会效果显著的", "为社会治安综合治理作出其他突出贡献的"]⟩
theorem rule_7782c8f83ee5_26 (e : Evidence) :
    confirmed check_7782c8f83ee5_26 e = true ↔ e.sameCase = true ∧ e.common check_7782c8f83ee5_26.head = .yes ∧
      (∃ s ∈ check_7782c8f83ee5_26.items, matched check_7782c8f83ee5_26 e s = true) ∧
      (requiresAll check_7782c8f83ee5_26.mode = true → ∀ s ∈ check_7782c8f83ee5_26.items, accounted check_7782c8f83ee5_26 e s = true) :=
  confirmed_iff check_7782c8f83ee5_26 e
set_option maxRecDepth 4096 in
example : tests check_7782c8f83ee5_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第七条（节选）　社会科学普及采取下列形式：（一）利用报刊、广播影视、互联网等媒体进行传播；（二）使用国家通用语言文字或者少数民族语言文字、盲文编写和制作图书、音像制品、电子产品等出版读物；（三）举办文艺演出、知识竞赛、讲坛、论坛、研修班、征文、专家咨询、对外合作与交流等活动；（四）利用开放式场馆、展厅、基地、宣传栏、公益广告牌等场所和设施进行宣传；（五）其他普及形式。
连续编号分项核对·列举事项的分项归属
-/
def check_60ebaf5d7016_7 : Rule :=
  ⟨"社会科学普及采取下列形式：", .candidate, ["利用报刊、广播影视、互联网等媒体进行传播", "使用国家通用语言文字或者少数民族语言文字、盲文编写和制作图书、音像制品、电子产品等出版读物", "举办文艺演出、知识竞赛、讲坛、论坛、研修班、征文、专家咨询、对外合作与交流等活动", "利用开放式场馆、展厅、基地、宣传栏、公益广告牌等场所和设施进行宣传", "其他普及形式"]⟩
theorem rule_60ebaf5d7016_7 (e : Evidence) :
    confirmed check_60ebaf5d7016_7 e = true ↔ e.sameCase = true ∧ e.common check_60ebaf5d7016_7.head = .yes ∧
      (∃ s ∈ check_60ebaf5d7016_7.items, matched check_60ebaf5d7016_7 e s = true) ∧
      (requiresAll check_60ebaf5d7016_7.mode = true → ∀ s ∈ check_60ebaf5d7016_7.items, accounted check_60ebaf5d7016_7 e s = true) :=
  confirmed_iff check_60ebaf5d7016_7 e
set_option maxRecDepth 4096 in
example : tests check_60ebaf5d7016_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十六条（节选）　老年人持居民身份证或者老年优待证等有效证件享受下列优惠或者优待：（一）免费或者优惠进入实行政府定价、政府指导价、市场调节价管理的公园、旅游景区（点）；（二）免费进入公共的图书馆、文化馆、群艺馆、博物馆、美术馆、科技馆、档案馆、纪念馆等设施。
连续编号分项核对·列举事项的分项归属
-/
def check_7f478852bd49_26 : Rule :=
  ⟨"老年人持居民身份证或者老年优待证等有效证件享受下列优惠或者优待：", .candidate, ["免费或者优惠进入实行政府定价、政府指导价、市场调节价管理的公园、旅游景区（点）", "免费进入公共的图书馆、文化馆、群艺馆、博物馆、美术馆、科技馆、档案馆、纪念馆等设施"]⟩
theorem rule_7f478852bd49_26 (e : Evidence) :
    confirmed check_7f478852bd49_26 e = true ↔ e.sameCase = true ∧ e.common check_7f478852bd49_26.head = .yes ∧
      (∃ s ∈ check_7f478852bd49_26.items, matched check_7f478852bd49_26 e s = true) ∧
      (requiresAll check_7f478852bd49_26.mode = true → ∀ s ∈ check_7f478852bd49_26.items, accounted check_7f478852bd49_26 e s = true) :=
  confirmed_iff check_7f478852bd49_26 e
set_option maxRecDepth 4096 in
example : tests check_7f478852bd49_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第九条（节选）　县级以上人民政府行使下列行政执法监督职权：（一）对本级人民政府所属部门和下级人民政府制定和发布的违法或者明显不适当的规范性文件和作出的具体行政行为，责成限期纠正或者依法予以变更、撤销；（二）对不履行法定职责的，督促其依法履行职责；（三）对违法设立的行政执法组织或者不适当的行政委托，予以纠正或者撤销；（四）对制定和发布违法的规范性文件和作出违法或者明显不适当的具体行政行为的责任人，责成其所在单位或者有关机关给予相应的行政处分。
连续编号分项核对·列举事项的分项归属
-/
def check_c082dad216e7_9 : Rule :=
  ⟨"县级以上人民政府行使下列行政执法监督职权：", .candidate, ["对本级人民政府所属部门和下级人民政府制定和发布的违法或者明显不适当的规范性文件和作出的具体行政行为，责成限期纠正或者依法予以变更、撤销", "对不履行法定职责的，督促其依法履行职责", "对违法设立的行政执法组织或者不适当的行政委托，予以纠正或者撤销", "对制定和发布违法的规范性文件和作出违法或者明显不适当的具体行政行为的责任人，责成其所在单位或者有关机关给予相应的行政处分"]⟩
theorem rule_c082dad216e7_9 (e : Evidence) :
    confirmed check_c082dad216e7_9 e = true ↔ e.sameCase = true ∧ e.common check_c082dad216e7_9.head = .yes ∧
      (∃ s ∈ check_c082dad216e7_9.items, matched check_c082dad216e7_9 e s = true) ∧
      (requiresAll check_c082dad216e7_9.mode = true → ∀ s ∈ check_c082dad216e7_9.items, accounted check_c082dad216e7_9 e s = true) :=
  confirmed_iff check_c082dad216e7_9 e
set_option maxRecDepth 4096 in
example : tests check_c082dad216e7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十条（节选）　行政执法监督主要采取以下方式：（一）对制定和发布的规范性文件实行事前审查制度和备案制度；（二）对重大的行政处罚、行政强制措施、行政强制执行行为实行统计和备案制度；（三）对实行行政执法责任制、错案责任追究制、行政赔偿制、评议考核制的情况实行汇报和检查制度；（四）对行政执法活动实行执法检查、调查或者巡查制度；（五）对行政执法证件的使用和管理实行年度审验制度。
连续编号分项核对·列举事项的分项归属
-/
def check_c082dad216e7_10 : Rule :=
  ⟨"行政执法监督主要采取以下方式：", .candidate, ["对制定和发布的规范性文件实行事前审查制度和备案制度", "对重大的行政处罚、行政强制措施、行政强制执行行为实行统计和备案制度", "对实行行政执法责任制、错案责任追究制、行政赔偿制、评议考核制的情况实行汇报和检查制度", "对行政执法活动实行执法检查、调查或者巡查制度", "对行政执法证件的使用和管理实行年度审验制度"]⟩
theorem rule_c082dad216e7_10 (e : Evidence) :
    confirmed check_c082dad216e7_10 e = true ↔ e.sameCase = true ∧ e.common check_c082dad216e7_10.head = .yes ∧
      (∃ s ∈ check_c082dad216e7_10.items, matched check_c082dad216e7_10 e s = true) ∧
      (requiresAll check_c082dad216e7_10.mode = true → ∀ s ∈ check_c082dad216e7_10.items, accounted check_c082dad216e7_10 e s = true) :=
  confirmed_iff check_c082dad216e7_10 e
set_option maxRecDepth 4096 in
example : tests check_c082dad216e7_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十三条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故造成人身伤亡、财产损失超过强制保险责任限额的部分，机动车一方负有交通事故责任的，由其按照下列规定承担赔偿责任：（一）负全部责任的，承担100%；（二）负主要责任的，承担80%；（三）负同等责任的，承担60%；（四）负次要责任的，承担40%。
连续编号分项核对·列举事项的分项归属
-/
def check_3448b42a8954_63 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故造成人身伤亡、财产损失超过强制保险责任限额的部分，机动车一方负有交通事故责任的，由其按照下列规定承担赔偿责任：", .candidate, ["负全部责任的，承担100%", "负主要责任的，承担80%", "负同等责任的，承担60%", "负次要责任的，承担40%"]⟩
theorem rule_3448b42a8954_63 (e : Evidence) :
    confirmed check_3448b42a8954_63 e = true ↔ e.sameCase = true ∧ e.common check_3448b42a8954_63.head = .yes ∧
      (∃ s ∈ check_3448b42a8954_63.items, matched check_3448b42a8954_63 e s = true) ∧
      (requiresAll check_3448b42a8954_63.mode = true → ∀ s ∈ check_3448b42a8954_63.items, accounted check_3448b42a8954_63 e s = true) :=
  confirmed_iff check_3448b42a8954_63 e
set_option maxRecDepth 4096 in
example : tests check_3448b42a8954_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第九条（节选）　依照法律、法规、规章的规定和国务院及其有关部门、省人民政府的决定，向缴款人征收或者收取（以下统称征收）非税收入的下列单位为执收单位：（一）行政机关；（二）其他国家机关；（三）事业单位；（四）代行政府职能的社会团体和其他组织。
连续编号分项核对·列举事项的分项归属
-/
def check_177328e32259_9 : Rule :=
  ⟨"依照法律、法规、规章的规定和国务院及其有关部门、省人民政府的决定，向缴款人征收或者收取（以下统称征收）非税收入的下列单位为执收单位：", .candidate, ["行政机关", "其他国家机关", "事业单位", "代行政府职能的社会团体和其他组织"]⟩
theorem rule_177328e32259_9 (e : Evidence) :
    confirmed check_177328e32259_9 e = true ↔ e.sameCase = true ∧ e.common check_177328e32259_9.head = .yes ∧
      (∃ s ∈ check_177328e32259_9.items, matched check_177328e32259_9 e s = true) ∧
      (requiresAll check_177328e32259_9.mode = true → ∀ s ∈ check_177328e32259_9.items, accounted check_177328e32259_9 e s = true) :=
  confirmed_iff check_177328e32259_9 e
set_option maxRecDepth 4096 in
example : tests check_177328e32259_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十条（节选）　各级人民代表大会对预算草案及其报告、预算执行情况的报告重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合预算法的规定；（三）预算安排是否贯彻国民经济和社会发展的方针政策，是否符合本地经济社会发展的实际，是否与财政政策有效衔接，收支政策是否切实可行；（四）收入来源是否可靠，支出规模与可用财力是否相适应，支出结构是否合理，重点支出和重大投资项目的预算安排是否适当；（五）预算编制是否完整、细化；（六）转移支付制度是否规范，上级政府提前下达的转移支付预计数是否编入本级预算，本级政府是否提前下达下级政府转移支付预计数。
连续编号分项核对·列举事项的分项归属
-/
def check_e7cdf2e70fbc_20 : Rule :=
  ⟨"各级人民代表大会对预算草案及其报告、预算执行情况的报告重点审查下列内容：", .candidate, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合预算法的规定", "预算安排是否贯彻国民经济和社会发展的方针政策，是否符合本地经济社会发展的实际，是否与财政政策有效衔接，收支政策是否切实可行", "收入来源是否可靠，支出规模与可用财力是否相适应，支出结构是否合理，重点支出和重大投资项目的预算安排是否适当", "预算编制是否完整、细化", "转移支付制度是否规范，上级政府提前下达的转移支付预计数是否编入本级预算，本级政府是否提前下达下级政府转移支付预计数"]⟩
theorem rule_e7cdf2e70fbc_20 (e : Evidence) :
    confirmed check_e7cdf2e70fbc_20 e = true ↔ e.sameCase = true ∧ e.common check_e7cdf2e70fbc_20.head = .yes ∧
      (∃ s ∈ check_e7cdf2e70fbc_20.items, matched check_e7cdf2e70fbc_20 e s = true) ∧
      (requiresAll check_e7cdf2e70fbc_20.mode = true → ∀ s ∈ check_e7cdf2e70fbc_20.items, accounted check_e7cdf2e70fbc_20 e s = true) :=
  confirmed_iff check_e7cdf2e70fbc_20 e
set_option maxRecDepth 4096 in
example : tests check_e7cdf2e70fbc_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第六条（节选）　各级人民政府在预防未成年人犯罪工作方面的职责是：（一）制定预防未成年人犯罪工作规划、计划，为预防未成年人犯罪工作提供政策支持和经费保障；（二）协调解决预防未成年人犯罪工作的重大事项，组织公安、教育、民政、文化和旅游、市场监管、网信、卫生健康、新闻出版、广播电视、司法行政等有关部门开展预防未成年人犯罪工作；（三）宣传、贯彻预防未成年人犯罪的法律、法规，督促、检查法律、法规的贯彻实施情况；（四）推动预防未成年人犯罪工作的信息化建设；（五）总结、推广预防未成年人犯罪工作经验，组织开展统计调查、表彰奖励工作；（六）其他预防未成年人犯罪的相关工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_ad2cf94bfbcd_6 : Rule :=
  ⟨"各级人民政府在预防未成年人犯罪工作方面的职责是：", .role, ["制定预防未成年人犯罪工作规划、计划，为预防未成年人犯罪工作提供政策支持和经费保障", "协调解决预防未成年人犯罪工作的重大事项，组织公安、教育、民政、文化和旅游、市场监管、网信、卫生健康、新闻出版、广播电视、司法行政等有关部门开展预防未成年人犯罪工作", "宣传、贯彻预防未成年人犯罪的法律、法规，督促、检查法律、法规的贯彻实施情况", "推动预防未成年人犯罪工作的信息化建设", "总结、推广预防未成年人犯罪工作经验，组织开展统计调查、表彰奖励工作", "其他预防未成年人犯罪的相关工作"]⟩
theorem rule_ad2cf94bfbcd_6 (e : Evidence) :
    confirmed check_ad2cf94bfbcd_6 e = true ↔ e.sameCase = true ∧ e.common check_ad2cf94bfbcd_6.head = .yes ∧
      (∃ s ∈ check_ad2cf94bfbcd_6.items, matched check_ad2cf94bfbcd_6 e s = true) ∧
      (requiresAll check_ad2cf94bfbcd_6.mode = true → ∀ s ∈ check_ad2cf94bfbcd_6.items, accounted check_ad2cf94bfbcd_6 e s = true) :=
  confirmed_iff check_ad2cf94bfbcd_6 e
set_option maxRecDepth 4096 in
example : tests check_ad2cf94bfbcd_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会协助做好下列预防未成年人犯罪工作：（一）开展预防未成年人犯罪宣传教育活动；（二）建立健全本辖区未成年人就学、就业、监护等信息档案，对出现失学、辍学、失业等情况的，及时上报并给予帮助；（三）配合未成年人的父母或者其他监护人对有不良行为、严重不良行为的未成年人进行指导和教育；（四）协助公安机关开展校园周边综合治理；（五）协助司法机关以及有关部门对接受社区矫正或者刑满释放的未成年人做好安置帮教工作。
连续编号分项核对·列举事项的分项归属
-/
def check_ad2cf94bfbcd_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当指导村（居）民委员会协助做好下列预防未成年人犯罪工作：", .candidate, ["开展预防未成年人犯罪宣传教育活动", "建立健全本辖区未成年人就学、就业、监护等信息档案，对出现失学、辍学、失业等情况的，及时上报并给予帮助", "配合未成年人的父母或者其他监护人对有不良行为、严重不良行为的未成年人进行指导和教育", "协助公安机关开展校园周边综合治理", "协助司法机关以及有关部门对接受社区矫正或者刑满释放的未成年人做好安置帮教工作"]⟩
theorem rule_ad2cf94bfbcd_8 (e : Evidence) :
    confirmed check_ad2cf94bfbcd_8 e = true ↔ e.sameCase = true ∧ e.common check_ad2cf94bfbcd_8.head = .yes ∧
      (∃ s ∈ check_ad2cf94bfbcd_8.items, matched check_ad2cf94bfbcd_8 e s = true) ∧
      (requiresAll check_ad2cf94bfbcd_8.mode = true → ∀ s ∈ check_ad2cf94bfbcd_8.items, accounted check_ad2cf94bfbcd_8 e s = true) :=
  confirmed_iff check_ad2cf94bfbcd_8 e
set_option maxRecDepth 4096 in
example : tests check_ad2cf94bfbcd_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第六条（节选）　龙陵县人民政府黄龙玉资源管理机构负责组织协调本行政区域黄龙玉资源的管理工作，履行下列主要职责：（一）开展法制宣传，培养玉雕人才，组织黄龙玉文化研究；（二）负责黄龙玉资源管理的日常巡查，组织协调相关部门查处违法案件、处理纠纷；（三）为政府决策和企业合理开发利用黄龙玉资源提供信息服务。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_abaa2ad4b8a0_6 : Rule :=
  ⟨"龙陵县人民政府黄龙玉资源管理机构负责组织协调本行政区域黄龙玉资源的管理工作，履行下列主要职责：", .role, ["开展法制宣传，培养玉雕人才，组织黄龙玉文化研究", "负责黄龙玉资源管理的日常巡查，组织协调相关部门查处违法案件、处理纠纷", "为政府决策和企业合理开发利用黄龙玉资源提供信息服务"]⟩
theorem rule_abaa2ad4b8a0_6 (e : Evidence) :
    confirmed check_abaa2ad4b8a0_6 e = true ↔ e.sameCase = true ∧ e.common check_abaa2ad4b8a0_6.head = .yes ∧
      (∃ s ∈ check_abaa2ad4b8a0_6.items, matched check_abaa2ad4b8a0_6 e s = true) ∧
      (requiresAll check_abaa2ad4b8a0_6.mode = true → ∀ s ∈ check_abaa2ad4b8a0_6.items, accounted check_abaa2ad4b8a0_6 e s = true) :=
  confirmed_iff check_abaa2ad4b8a0_6 e
set_option maxRecDepth 4096 in
example : tests check_abaa2ad4b8a0_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
