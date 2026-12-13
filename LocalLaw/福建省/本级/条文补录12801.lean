import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十八条（节选）　改变或者撤销地方性法规、政府规章的权限是：（一）省人民代表大会有权改变或者撤销它的常务委员会制定和批准的不适当的地方性法规；（二）省人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章；（三）省人民政府有权改变或者撤销下一级人民政府制定的不适当的规章；（四）设区的市的人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章。
列举事项的分项归属
-/
def check_a8dc95d80edd_48 : Rule :=
  ⟨"改变或者撤销地方性法规、政府规章的权限是：", .candidate, ["省人民代表大会有权改变或者撤销它的常务委员会制定和批准的不适当的地方性法规", "省人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章", "省人民政府有权改变或者撤销下一级人民政府制定的不适当的规章", "设区的市的人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章"]⟩
theorem rule_a8dc95d80edd_48 (e : Evidence) :
    confirmed check_a8dc95d80edd_48 e = true ↔ e.sameCase = true ∧ e.common check_a8dc95d80edd_48.head = .yes ∧
      (∃ s ∈ check_a8dc95d80edd_48.items, matched check_a8dc95d80edd_48 e s = true) ∧
      (requiresAll check_a8dc95d80edd_48.mode = true → ∀ s ∈ check_a8dc95d80edd_48.items, accounted check_a8dc95d80edd_48 e s = true) :=
  confirmed_iff check_a8dc95d80edd_48 e
set_option maxRecDepth 4096 in
example : tests check_a8dc95d80edd_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第七条（节选）　主任会议处理常务委员会的重要日常工作：（一）决定常务委员会会议的会期，提出会议的议程草案；（二）对省人民代表大会主席团交付常务委员会审议的议案以及代表建议、批评和意见的办理情况，决定提交常务委员会会议审议；（三）向常务委员会提出属于常务委员会职权范围内的议案；（四）对省人民政府向常务委员会提出的议案，福州市人民代表大会常务委员会报请批准的地方性法规，决定提请常务委员会会议审议；（五）对常务委员会组成人员五人以上联名向常务委员会提出的议案，决定是否提请常务委员会会议审议；（六）对常务委员会组成人员五人以上联名提出的质询案，决定交由受质询机关答复；（七）向常务委员会提议组织关于特定问题的调查委员会及其组成人员名单；（八）拟定召开省人民代表大会日期、建议议程，草拟常务委员会向省人民代表大会所做的工作报告（稿）；（九）提出常务委员会代表资格审查委员会人选；（十）讨论省人民政府、省高级人民法院、省人民检察院提请常务委员会任免的事项，提出常务委员会办事机构、工作机构负责人任免的事项；（十一）听取省人民政府及其有关部门、省高级人民法院、省人民检察院专题汇报；（十二）讨论决定由常务委员会组织的执法检查、代表视察、评议工作等重要事项；（十三）检查督促对常务委员会会议审议意见和常务委员会执法检查、视察、评议意见的办理工作；（十四）讨论省人民代表大会代表在闭会期间提出的重要的建议、批评和意见；（十五）讨论人民群众来信来访反映的有关重大问题；（十六）讨论提出对行政、审判、检察工作中的重大违法案件的监督意见；（十七）讨论提出常务委员会年度工作要点和年度立法计划；（十八）听取常务委员会办事机构、工作机构关于立法、监督、代表工作等重要工作情况的汇报，讨论决定有关重要事项；（十九）处理常务委员会其他重要日常工作。
列举事项的分项归属
-/
def check_08620a7be872_7 : Rule :=
  ⟨"主任会议处理常务委员会的重要日常工作：", .candidate, ["决定常务委员会会议的会期，提出会议的议程草案", "对省人民代表大会主席团交付常务委员会审议的议案以及代表建议、批评和意见的办理情况，决定提交常务委员会会议审议", "向常务委员会提出属于常务委员会职权范围内的议案", "对省人民政府向常务委员会提出的议案，福州市人民代表大会常务委员会报请批准的地方性法规，决定提请常务委员会会议审议", "对常务委员会组成人员五人以上联名向常务委员会提出的议案，决定是否提请常务委员会会议审议", "对常务委员会组成人员五人以上联名提出的质询案，决定交由受质询机关答复", "向常务委员会提议组织关于特定问题的调查委员会及其组成人员名单", "拟定召开省人民代表大会日期、建议议程，草拟常务委员会向省人民代表大会所做的工作报告（稿）", "提出常务委员会代表资格审查委员会人选", "讨论省人民政府、省高级人民法院、省人民检察院提请常务委员会任免的事项，提出常务委员会办事机构、工作机构负责人任免的事项", "听取省人民政府及其有关部门、省高级人民法院、省人民检察院专题汇报", "讨论决定由常务委员会组织的执法检查、代表视察、评议工作等重要事项", "检查督促对常务委员会会议审议意见和常务委员会执法检查、视察、评议意见的办理工作", "讨论省人民代表大会代表在闭会期间提出的重要的建议、批评和意见", "讨论人民群众来信来访反映的有关重大问题", "讨论提出对行政、审判、检察工作中的重大违法案件的监督意见", "讨论提出常务委员会年度工作要点和年度立法计划", "听取常务委员会办事机构、工作机构关于立法、监督、代表工作等重要工作情况的汇报，讨论决定有关重要事项", "处理常务委员会其他重要日常工作"]⟩
theorem rule_08620a7be872_7 (e : Evidence) :
    confirmed check_08620a7be872_7 e = true ↔ e.sameCase = true ∧ e.common check_08620a7be872_7.head = .yes ∧
      (∃ s ∈ check_08620a7be872_7.items, matched check_08620a7be872_7 e s = true) ∧
      (requiresAll check_08620a7be872_7.mode = true → ∀ s ∈ check_08620a7be872_7.items, accounted check_08620a7be872_7 e s = true) :=
  confirmed_iff check_08620a7be872_7 e
set_option maxRecDepth 4096 in
example : tests check_08620a7be872_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五条（节选）　省人民代表大会会议举行前，常务委员会负责准备下列事项：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员方案；（四）在省人民代表大会换届时，根据需要，提出下一届省人民代表大会第一次会议计划和预算审查委员会成员名单草案；（五）听取和审议常务委员会代表资格审查委员会关于省人民代表大会代表资格的审查报告；（六）听取和审议会议安排意见的报告；（七）审议常务委员会工作报告稿；（八）审议上一次代表大会主席团交付常务委员会或者专门委员会审议的代表提出的议案审议结果的报告；（九）审议上一次代表大会代表建议、批评和意见办理情况的报告；（十）其他事项。
列举事项的分项归属
-/
def check_5c39907991c8_5 : Rule :=
  ⟨"省人民代表大会会议举行前，常务委员会负责准备下列事项：", .candidate, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员方案", "在省人民代表大会换届时，根据需要，提出下一届省人民代表大会第一次会议计划和预算审查委员会成员名单草案", "听取和审议常务委员会代表资格审查委员会关于省人民代表大会代表资格的审查报告", "听取和审议会议安排意见的报告", "审议常务委员会工作报告稿", "审议上一次代表大会主席团交付常务委员会或者专门委员会审议的代表提出的议案审议结果的报告", "审议上一次代表大会代表建议、批评和意见办理情况的报告", "其他事项"]⟩
theorem rule_5c39907991c8_5 (e : Evidence) :
    confirmed check_5c39907991c8_5 e = true ↔ e.sameCase = true ∧ e.common check_5c39907991c8_5.head = .yes ∧
      (∃ s ∈ check_5c39907991c8_5.items, matched check_5c39907991c8_5 e s = true) ∧
      (requiresAll check_5c39907991c8_5.mode = true → ∀ s ∈ check_5c39907991c8_5.items, accounted check_5c39907991c8_5 e s = true) :=
  confirmed_iff check_5c39907991c8_5 e
set_option maxRecDepth 4096 in
example : tests check_5c39907991c8_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十条（节选）　协商代表的职责：（一）参加集体协商会议；（二）收集和提供集体协商有关的情况和资料；（三）收集本方人员意见，接受质询，公布协商情况；（四）代表本方参加有关集体合同争议等的处理；（五）监督集体合同各项约定的履行；（六）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_4f4d54f4ee91_10 : Rule :=
  ⟨"协商代表的职责：", .role, ["参加集体协商会议", "收集和提供集体协商有关的情况和资料", "收集本方人员意见，接受质询，公布协商情况", "代表本方参加有关集体合同争议等的处理", "监督集体合同各项约定的履行", "法律、法规规定的其他职责"]⟩
theorem rule_4f4d54f4ee91_10 (e : Evidence) :
    confirmed check_4f4d54f4ee91_10 e = true ↔ e.sameCase = true ∧ e.common check_4f4d54f4ee91_10.head = .yes ∧
      (∃ s ∈ check_4f4d54f4ee91_10.items, matched check_4f4d54f4ee91_10 e s = true) ∧
      (requiresAll check_4f4d54f4ee91_10.mode = true → ∀ s ∈ check_4f4d54f4ee91_10.items, accounted check_4f4d54f4ee91_10 e s = true) :=
  confirmed_iff check_4f4d54f4ee91_10 e
set_option maxRecDepth 4096 in
example : tests check_4f4d54f4ee91_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第二条（节选）　本条例适用于本省行政区域内的下列以体育运动项目为内容的营利性经营活动：（一）体育健身、娱乐；（二）体育竞赛、表演；（三）体育技术培训；（四）体育中介服务；（五）其他体育活动。
列举事项的分项归属
-/
def check_a3a2749317dd_2 : Rule :=
  ⟨"本条例适用于本省行政区域内的下列以体育运动项目为内容的营利性经营活动：", .candidate, ["体育健身、娱乐", "体育竞赛、表演", "体育技术培训", "体育中介服务", "其他体育活动"]⟩
theorem rule_a3a2749317dd_2 (e : Evidence) :
    confirmed check_a3a2749317dd_2 e = true ↔ e.sameCase = true ∧ e.common check_a3a2749317dd_2.head = .yes ∧
      (∃ s ∈ check_a3a2749317dd_2.items, matched check_a3a2749317dd_2 e s = true) ∧
      (requiresAll check_a3a2749317dd_2.mode = true → ∀ s ∈ check_a3a2749317dd_2.items, accounted check_a3a2749317dd_2 e s = true) :=
  confirmed_iff check_a3a2749317dd_2 e
set_option maxRecDepth 4096 in
example : tests check_a3a2749317dd_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十条（节选）　国家和本省支持发展农业和农村经济的下列建设项目可以委托和安排有条件的农民专业合作社实施：(一)农业生产、农业基础设施建设、农业装备保障能力建设；(二)农村社会事业发展；(三)其他建设项目。
列举事项的分项归属
-/
def check_a8884e08eb54_20 : Rule :=
  ⟨"国家和本省支持发展农业和农村经济的下列建设项目可以委托和安排有条件的农民专业合作社实施：", .candidate, ["农业生产、农业基础设施建设、农业装备保障能力建设", "农村社会事业发展", "其他建设项目"]⟩
theorem rule_a8884e08eb54_20 (e : Evidence) :
    confirmed check_a8884e08eb54_20 e = true ↔ e.sameCase = true ∧ e.common check_a8884e08eb54_20.head = .yes ∧
      (∃ s ∈ check_a8884e08eb54_20.items, matched check_a8884e08eb54_20 e s = true) ∧
      (requiresAll check_a8884e08eb54_20.mode = true → ∀ s ∈ check_a8884e08eb54_20.items, accounted check_a8884e08eb54_20 e s = true) :=
  confirmed_iff check_a8884e08eb54_20 e
set_option maxRecDepth 4096 in
example : tests check_a8884e08eb54_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第四条（节选）　农民负担监督管理部门的主要职责有：（一）宣传、贯彻农民负担的法律、法规、规章和政策；（二）参与起草、制定、审核涉及农民负担的规范性文件；（三）监督检查有关农民负担的法律、法规、规章和政策的执行情况；（四）对村提留、乡统筹费和义务工、劳动积累工的提取和使用情况进行内部审计监督；（五）参与处理有关农民负担的纠纷；（六）协助有关机关查处涉及农民负担的案件。
职责清单中适用项目的记录
-/
def check_0e82387f850e_4 : Rule :=
  ⟨"农民负担监督管理部门的主要职责有：", .role, ["宣传、贯彻农民负担的法律、法规、规章和政策", "参与起草、制定、审核涉及农民负担的规范性文件", "监督检查有关农民负担的法律、法规、规章和政策的执行情况", "对村提留、乡统筹费和义务工、劳动积累工的提取和使用情况进行内部审计监督", "参与处理有关农民负担的纠纷", "协助有关机关查处涉及农民负担的案件"]⟩
theorem rule_0e82387f850e_4 (e : Evidence) :
    confirmed check_0e82387f850e_4 e = true ↔ e.sameCase = true ∧ e.common check_0e82387f850e_4.head = .yes ∧
      (∃ s ∈ check_0e82387f850e_4.items, matched check_0e82387f850e_4 e s = true) ∧
      (requiresAll check_0e82387f850e_4.mode = true → ∀ s ∈ check_0e82387f850e_4.items, accounted check_0e82387f850e_4 e s = true) :=
  confirmed_iff check_0e82387f850e_4 e
set_option maxRecDepth 4096 in
example : tests check_0e82387f850e_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十八条（节选）　投票选举的准备工作：（一）公布投票选举的时间、地点，准备好票箱和选票，布置好投票站或者选举大会会场，设置秘密写票处；（二）核实参加选举的人数，落实外出选民的委托投票人；（三）训练好工作人员。
列举事项的分项归属
-/
def check_27c48bbf3fdd_38 : Rule :=
  ⟨"投票选举的准备工作：", .candidate, ["公布投票选举的时间、地点，准备好票箱和选票，布置好投票站或者选举大会会场，设置秘密写票处", "核实参加选举的人数，落实外出选民的委托投票人", "训练好工作人员"]⟩
theorem rule_27c48bbf3fdd_38 (e : Evidence) :
    confirmed check_27c48bbf3fdd_38 e = true ↔ e.sameCase = true ∧ e.common check_27c48bbf3fdd_38.head = .yes ∧
      (∃ s ∈ check_27c48bbf3fdd_38.items, matched check_27c48bbf3fdd_38 e s = true) ∧
      (requiresAll check_27c48bbf3fdd_38.mode = true → ∀ s ∈ check_27c48bbf3fdd_38.items, accounted check_27c48bbf3fdd_38 e s = true) :=
  confirmed_iff check_27c48bbf3fdd_38 e
set_option maxRecDepth 4096 in
example : tests check_27c48bbf3fdd_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第十九条（节选）　任何单位和个人不得为无合法来源证明进口货物、物品经营行为提供下列便利：（一）资金账号、发票、证明；（二）商品标识、包装、说明书、合格证；（三）装卸、运输、仓储、保管、邮寄服务；（四）码头靠泊服务；（五）其他提供便利的情形。
列举禁令的行为命中
-/
def check_3f50f37c1f6e_19 : Rule :=
  ⟨"任何单位和个人不得为无合法来源证明进口货物、物品经营行为提供下列便利：", .prohibited, ["资金账号、发票、证明", "商品标识、包装、说明书、合格证", "装卸、运输、仓储、保管、邮寄服务", "码头靠泊服务", "其他提供便利的情形"]⟩
theorem rule_3f50f37c1f6e_19 (e : Evidence) :
    confirmed check_3f50f37c1f6e_19 e = true ↔ e.sameCase = true ∧ e.common check_3f50f37c1f6e_19.head = .yes ∧
      (∃ s ∈ check_3f50f37c1f6e_19.items, matched check_3f50f37c1f6e_19 e s = true) ∧
      (requiresAll check_3f50f37c1f6e_19.mode = true → ∀ s ∈ check_3f50f37c1f6e_19.items, accounted check_3f50f37c1f6e_19 e s = true) :=
  confirmed_iff check_3f50f37c1f6e_19 e
set_option maxRecDepth 4096 in
example : tests check_3f50f37c1f6e_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第五条（节选）　省人民代表大会常务委员会任命、决定任命和表决通过的下列国家工作人员，由省人民代表大会常务委员会主任会议组织进行宪法宣誓：（一）省人民政府副省长；（二）省人民代表大会专门委员会副主任委员和委员；（三）省人民代表大会常务委员会副秘书长和工作机构及派出机构的主任、副主任；（四）省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员；（五）省人民政府秘书长和省人民政府组成部门的厅长、主任；（六）省监察委员会副主任、委员；（七）省高级人民法院副院长；（八）省人民检察院副检察长。
列举事项的分项归属
-/
def check_9dceb38df6b9_5 : Rule :=
  ⟨"省人民代表大会常务委员会任命、决定任命和表决通过的下列国家工作人员，由省人民代表大会常务委员会主任会议组织进行宪法宣誓：", .candidate, ["省人民政府副省长", "省人民代表大会专门委员会副主任委员和委员", "省人民代表大会常务委员会副秘书长和工作机构及派出机构的主任、副主任", "省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员", "省人民政府秘书长和省人民政府组成部门的厅长、主任", "省监察委员会副主任、委员", "省高级人民法院副院长", "省人民检察院副检察长"]⟩
theorem rule_9dceb38df6b9_5 (e : Evidence) :
    confirmed check_9dceb38df6b9_5 e = true ↔ e.sameCase = true ∧ e.common check_9dceb38df6b9_5.head = .yes ∧
      (∃ s ∈ check_9dceb38df6b9_5.items, matched check_9dceb38df6b9_5 e s = true) ∧
      (requiresAll check_9dceb38df6b9_5.mode = true → ∀ s ∈ check_9dceb38df6b9_5.items, accounted check_9dceb38df6b9_5 e s = true) :=
  confirmed_iff check_9dceb38df6b9_5 e
set_option maxRecDepth 4096 in
example : tests check_9dceb38df6b9_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第六条（节选）　省人民代表大会常务委员会任命的下列审判人员，由省高级人民法院组织进行宪法宣誓：（一）省高级人民法院审判委员会委员、庭长、副庭长、审判员；（二）福州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
列举事项的分项归属
-/
def check_9dceb38df6b9_6 : Rule :=
  ⟨"省人民代表大会常务委员会任命的下列审判人员，由省高级人民法院组织进行宪法宣誓：", .candidate, ["省高级人民法院审判委员会委员、庭长、副庭长、审判员", "福州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员"]⟩
theorem rule_9dceb38df6b9_6 (e : Evidence) :
    confirmed check_9dceb38df6b9_6 e = true ↔ e.sameCase = true ∧ e.common check_9dceb38df6b9_6.head = .yes ∧
      (∃ s ∈ check_9dceb38df6b9_6.items, matched check_9dceb38df6b9_6 e s = true) ∧
      (requiresAll check_9dceb38df6b9_6.mode = true → ∀ s ∈ check_9dceb38df6b9_6.items, accounted check_9dceb38df6b9_6 e s = true) :=
  confirmed_iff check_9dceb38df6b9_6 e
set_option maxRecDepth 4096 in
example : tests check_9dceb38df6b9_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第七条（节选）　省人民代表大会常务委员会任命的下列检察人员，由省人民检察院组织进行宪法宣誓：（一）省人民检察院检察委员会委员、检察员；（二）福州铁路运输检察院检察长、副检察长、检察委员会委员、检察员。
列举事项的分项归属
-/
def check_9dceb38df6b9_7 : Rule :=
  ⟨"省人民代表大会常务委员会任命的下列检察人员，由省人民检察院组织进行宪法宣誓：", .candidate, ["省人民检察院检察委员会委员、检察员", "福州铁路运输检察院检察长、副检察长、检察委员会委员、检察员"]⟩
theorem rule_9dceb38df6b9_7 (e : Evidence) :
    confirmed check_9dceb38df6b9_7 e = true ↔ e.sameCase = true ∧ e.common check_9dceb38df6b9_7.head = .yes ∧
      (∃ s ∈ check_9dceb38df6b9_7.items, matched check_9dceb38df6b9_7 e s = true) ∧
      (requiresAll check_9dceb38df6b9_7.mode = true → ∀ s ∈ check_9dceb38df6b9_7.items, accounted check_9dceb38df6b9_7 e s = true) :=
  confirmed_iff check_9dceb38df6b9_7 e
set_option maxRecDepth 4096 in
example : tests check_9dceb38df6b9_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十二条（节选）　工会的基本职责：（一）依法维护职工的劳动权益、民主权利和经济利益；（二）教育职工树立爱国主义思想，培养良好的职业道德，增强改革开放意识，遵守国家法律、法规和企业规章制度，履行劳动合同，尊重投资者的合法权益；（三）协调职工与投资经营者的关系，支持企业搞好生产、经营和管理，促进企业发展；（四）协助企业组织职工学习科学文化知识和进行业务技术培训，提高职工队伍素质；（五）开展有益于职工身心健康的文娱、体育活动，丰富企业的文化生活。
职责清单中适用项目的记录
-/
def check_397580c0f0a6_12 : Rule :=
  ⟨"工会的基本职责：", .role, ["依法维护职工的劳动权益、民主权利和经济利益", "教育职工树立爱国主义思想，培养良好的职业道德，增强改革开放意识，遵守国家法律、法规和企业规章制度，履行劳动合同，尊重投资者的合法权益", "协调职工与投资经营者的关系，支持企业搞好生产、经营和管理，促进企业发展", "协助企业组织职工学习科学文化知识和进行业务技术培训，提高职工队伍素质", "开展有益于职工身心健康的文娱、体育活动，丰富企业的文化生活"]⟩
theorem rule_397580c0f0a6_12 (e : Evidence) :
    confirmed check_397580c0f0a6_12 e = true ↔ e.sameCase = true ∧ e.common check_397580c0f0a6_12.head = .yes ∧
      (∃ s ∈ check_397580c0f0a6_12.items, matched check_397580c0f0a6_12 e s = true) ∧
      (requiresAll check_397580c0f0a6_12.mode = true → ∀ s ∈ check_397580c0f0a6_12.items, accounted check_397580c0f0a6_12 e s = true) :=
  confirmed_iff check_397580c0f0a6_12 e
set_option maxRecDepth 4096 in
example : tests check_397580c0f0a6_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第八条（节选）　向农业劳动者推广的农业技术，必须经过当地试验示范证明具有先进性、适用性和经济合理性，并具备下列条件之一：（一）经省动植物品种审定委员会审定通过的动植物优良品种；（二）经市（地）级以上科学技术行政部门鉴定或审定公布的农业科技成果；（三）经县级以上农业技术推广行政部门鉴定通过的实用农业技术；（四）按国家规定及经省农业技术推广部门核准登记的农业物化技术。
择一事由的触发
-/
def check_80597f834cfb_8 : Rule :=
  ⟨"向农业劳动者推广的农业技术，必须经过当地试验示范证明具有先进性、适用性和经济合理性，并具备下列条件之一：", .reason, ["经省动植物品种审定委员会审定通过的动植物优良品种", "经市（地）级以上科学技术行政部门鉴定或审定公布的农业科技成果", "经县级以上农业技术推广行政部门鉴定通过的实用农业技术", "按国家规定及经省农业技术推广部门核准登记的农业物化技术"]⟩
theorem rule_80597f834cfb_8 (e : Evidence) :
    confirmed check_80597f834cfb_8 e = true ↔ e.sameCase = true ∧ e.common check_80597f834cfb_8.head = .yes ∧
      (∃ s ∈ check_80597f834cfb_8.items, matched check_80597f834cfb_8 e s = true) ∧
      (requiresAll check_80597f834cfb_8.mode = true → ∀ s ∈ check_80597f834cfb_8.items, accounted check_80597f834cfb_8 e s = true) :=
  confirmed_iff check_80597f834cfb_8 e
set_option maxRecDepth 4096 in
example : tests check_80597f834cfb_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十九条（节选）　常务委员会依法对下列财政经济工作事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_0b08bedcdc43_19 : Rule :=
  ⟨"常务委员会依法对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_0b08bedcdc43_19 (e : Evidence) :
    confirmed check_0b08bedcdc43_19 e = true ↔ e.sameCase = true ∧ e.common check_0b08bedcdc43_19.head = .yes ∧
      (∃ s ∈ check_0b08bedcdc43_19.items, matched check_0b08bedcdc43_19 e s = true) ∧
      (requiresAll check_0b08bedcdc43_19.mode = true → ∀ s ∈ check_0b08bedcdc43_19.items, accounted check_0b08bedcdc43_19 e s = true) :=
  confirmed_iff check_0b08bedcdc43_19 e
set_option maxRecDepth 4096 in
example : tests check_0b08bedcdc43_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十一条（节选）　投票选举的准备工作：（一）培训工作人员；（二）核实参选人数；（三）公布投票选举的时间、地点、方式，准备票箱和选票，布置选举大会会场和投票站等；（四）其他与选举有关的准备事项。
列举事项的分项归属
-/
def check_0e1c11fbaba7_21 : Rule :=
  ⟨"投票选举的准备工作：", .candidate, ["培训工作人员", "核实参选人数", "公布投票选举的时间、地点、方式，准备票箱和选票，布置选举大会会场和投票站等", "其他与选举有关的准备事项"]⟩
theorem rule_0e1c11fbaba7_21 (e : Evidence) :
    confirmed check_0e1c11fbaba7_21 e = true ↔ e.sameCase = true ∧ e.common check_0e1c11fbaba7_21.head = .yes ∧
      (∃ s ∈ check_0e1c11fbaba7_21.items, matched check_0e1c11fbaba7_21 e s = true) ∧
      (requiresAll check_0e1c11fbaba7_21.mode = true → ∀ s ∈ check_0e1c11fbaba7_21.items, accounted check_0e1c11fbaba7_21 e s = true) :=
  confirmed_iff check_0e1c11fbaba7_21 e
set_option maxRecDepth 4096 in
example : tests check_0e1c11fbaba7_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十四条（节选）　招标人不得以下列要求作为发出中标通知书或者签订合同的条件：（一）垫付中标项目建设资金；（二）将中标项目分包给其他关系人；（三）提高履约保证金；（四）变更报价、增加工作量、缩短工期等背离招标和投标文件内容的要求。
列举禁令的行为命中
-/
def check_e6718b0a6d5c_54 : Rule :=
  ⟨"招标人不得以下列要求作为发出中标通知书或者签订合同的条件：", .prohibited, ["垫付中标项目建设资金", "将中标项目分包给其他关系人", "提高履约保证金", "变更报价、增加工作量、缩短工期等背离招标和投标文件内容的要求"]⟩
theorem rule_e6718b0a6d5c_54 (e : Evidence) :
    confirmed check_e6718b0a6d5c_54 e = true ↔ e.sameCase = true ∧ e.common check_e6718b0a6d5c_54.head = .yes ∧
      (∃ s ∈ check_e6718b0a6d5c_54.items, matched check_e6718b0a6d5c_54 e s = true) ∧
      (requiresAll check_e6718b0a6d5c_54.mode = true → ∀ s ∈ check_e6718b0a6d5c_54.items, accounted check_e6718b0a6d5c_54 e s = true) :=
  confirmed_iff check_e6718b0a6d5c_54 e
set_option maxRecDepth 4096 in
example : tests check_e6718b0a6d5c_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十条（节选）　投票选举的准备工作：（一）培训工作人员；（二）核实参选人数；（三）公布投票选举的时间、地点，准备票箱和选票，布置选举大会会场和投票站。
列举事项的分项归属
-/
def check_ef70b5ebcc81_20 : Rule :=
  ⟨"投票选举的准备工作：", .candidate, ["培训工作人员", "核实参选人数", "公布投票选举的时间、地点，准备票箱和选票，布置选举大会会场和投票站"]⟩
theorem rule_ef70b5ebcc81_20 (e : Evidence) :
    confirmed check_ef70b5ebcc81_20 e = true ↔ e.sameCase = true ∧ e.common check_ef70b5ebcc81_20.head = .yes ∧
      (∃ s ∈ check_ef70b5ebcc81_20.items, matched check_ef70b5ebcc81_20 e s = true) ∧
      (requiresAll check_ef70b5ebcc81_20.mode = true → ∀ s ∈ check_ef70b5ebcc81_20.items, accounted check_ef70b5ebcc81_20 e s = true) :=
  confirmed_iff check_ef70b5ebcc81_20 e
set_option maxRecDepth 4096 in
example : tests check_ef70b5ebcc81_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十五条（节选）　保护区管理机构的职责：（一）宣传、实施有关保护区管理的法律、法规；（二）调查、保护、管理自然环境和自然资源；（三）依法查处违反规定的行为及其责任人；（四）定期组织自然资源调查，建立自然资源档案制度；（五）负责保护区行政管理，制定管理规则和岗位责任制度；（六）法律、法规、规章规定的其它职责。
职责清单中适用项目的记录
-/
def check_8c2a5e439b99_15 : Rule :=
  ⟨"保护区管理机构的职责：", .role, ["宣传、实施有关保护区管理的法律、法规", "调查、保护、管理自然环境和自然资源", "依法查处违反规定的行为及其责任人", "定期组织自然资源调查，建立自然资源档案制度", "负责保护区行政管理，制定管理规则和岗位责任制度", "法律、法规、规章规定的其它职责"]⟩
theorem rule_8c2a5e439b99_15 (e : Evidence) :
    confirmed check_8c2a5e439b99_15 e = true ↔ e.sameCase = true ∧ e.common check_8c2a5e439b99_15.head = .yes ∧
      (∃ s ∈ check_8c2a5e439b99_15.items, matched check_8c2a5e439b99_15 e s = true) ∧
      (requiresAll check_8c2a5e439b99_15.mode = true → ∀ s ∈ check_8c2a5e439b99_15.items, accounted check_8c2a5e439b99_15 e s = true) :=
  confirmed_iff check_8c2a5e439b99_15 e
set_option maxRecDepth 4096 in
example : tests check_8c2a5e439b99_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
