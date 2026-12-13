import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第九条（节选）　代表联组的主要任务：（一）召集联组全体代表会议，传达有关文件和会议精神；（二）召集各代表小组组长、副组长会议，听取代表小组开展活动情况的汇报，研究、部署代表小组工作；（三）组织代表进行视察和调研；（四）组织有关代表评议市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院对代表议案、建议、批评和意见的办理情况；（五）向市人民代表大会常务委员会反映联组活动情况。
职责清单中适用项目的记录
-/
def check_271db2382d6f_9 : Rule :=
  ⟨"代表联组的主要任务：", .role, ["召集联组全体代表会议，传达有关文件和会议精神", "召集各代表小组组长、副组长会议，听取代表小组开展活动情况的汇报，研究、部署代表小组工作", "组织代表进行视察和调研", "组织有关代表评议市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院对代表议案、建议、批评和意见的办理情况", "向市人民代表大会常务委员会反映联组活动情况"]⟩
theorem rule_271db2382d6f_9 (e : Evidence) :
    confirmed check_271db2382d6f_9 e = true ↔ e.sameCase = true ∧ e.common check_271db2382d6f_9.head = .yes ∧
      (∃ s ∈ check_271db2382d6f_9.items, matched check_271db2382d6f_9 e s = true) ∧
      (requiresAll check_271db2382d6f_9.mode = true → ∀ s ∈ check_271db2382d6f_9.items, accounted check_271db2382d6f_9 e s = true) :=
  confirmed_iff check_271db2382d6f_9 e
set_option maxRecDepth 4096 in
example : tests check_271db2382d6f_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十条（节选）　代表小组的主要任务：（一）组织代表学习、宣传宪法、法律、法规和政策；（二）传达学习市人民代表大会及其常务委员会的决议、决定；（三）了解各项法律、法规的贯彻实施情况和本级或者下级国家机关及其所属部门的工作情况，提出意见；（四）按照代表联组工作安排或者根据人民群众普遍关心的问题，组织代表开展视察、调查研究；（五）采取多种形式联系原选举单位和人民群众，听取和反映人民群众的意见和要求；（六）交流履行代表职务的经验；（七）办理市人民代表大会常务委员会和代表联组交办的其他事项。
职责清单中适用项目的记录
-/
def check_271db2382d6f_10 : Rule :=
  ⟨"代表小组的主要任务：", .role, ["组织代表学习、宣传宪法、法律、法规和政策", "传达学习市人民代表大会及其常务委员会的决议、决定", "了解各项法律、法规的贯彻实施情况和本级或者下级国家机关及其所属部门的工作情况，提出意见", "按照代表联组工作安排或者根据人民群众普遍关心的问题，组织代表开展视察、调查研究", "采取多种形式联系原选举单位和人民群众，听取和反映人民群众的意见和要求", "交流履行代表职务的经验", "办理市人民代表大会常务委员会和代表联组交办的其他事项"]⟩
theorem rule_271db2382d6f_10 (e : Evidence) :
    confirmed check_271db2382d6f_10 e = true ↔ e.sameCase = true ∧ e.common check_271db2382d6f_10.head = .yes ∧
      (∃ s ∈ check_271db2382d6f_10.items, matched check_271db2382d6f_10 e s = true) ∧
      (requiresAll check_271db2382d6f_10.mode = true → ∀ s ∈ check_271db2382d6f_10.items, accounted check_271db2382d6f_10 e s = true) :=
  confirmed_iff check_271db2382d6f_10 e
set_option maxRecDepth 4096 in
example : tests check_271db2382d6f_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十一条（节选）　代表之家（站）主要开展以下活动：（一）组织开展学习交流、调查研究，人大业务知识培训；（二）组织代表接待选民和群众；（三）征求民生实事建议项目；（四）听取和收集人民群众的意见建议并及时向有关部门反映；（五）组织代表参与诉前调解、信访代办等活动；（六）代表其他履职活动。
列举事项的分项归属
-/
def check_271db2382d6f_21 : Rule :=
  ⟨"代表之家（站）主要开展以下活动：", .candidate, ["组织开展学习交流、调查研究，人大业务知识培训", "组织代表接待选民和群众", "征求民生实事建议项目", "听取和收集人民群众的意见建议并及时向有关部门反映", "组织代表参与诉前调解、信访代办等活动", "代表其他履职活动"]⟩
theorem rule_271db2382d6f_21 (e : Evidence) :
    confirmed check_271db2382d6f_21 e = true ↔ e.sameCase = true ∧ e.common check_271db2382d6f_21.head = .yes ∧
      (∃ s ∈ check_271db2382d6f_21.items, matched check_271db2382d6f_21 e s = true) ∧
      (requiresAll check_271db2382d6f_21.mode = true → ∀ s ∈ check_271db2382d6f_21.items, accounted check_271db2382d6f_21 e s = true) :=
  confirmed_iff check_271db2382d6f_21 e
set_option maxRecDepth 4096 in
example : tests check_271db2382d6f_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十二条（节选）　常务委员会行使下列职权：（一）监督市人民政府、市监察委员会、市中级人民法院和市人民检察院的工作，听取和审议有关专项工作报告，组织执法检查，开展专题询问等；联系市人民代表大会代表，受理人民群众对上述机关和国家工作人员的申诉和意见；（二）根据市人民政府的建议，审查和批准本行政区域内的国民经济和社会发展规划纲要、计划和本级预算的调整方案、决算草案；（三）监督本行政区域内的国民经济和社会发展规划纲要、计划和预算的执行，监督审计查出问题整改情况，审查监督政府债务；（四）监督市人民政府对国有资产的管理，听取和审议市人民政府关于国有资产管理情况的报告；（五）听取和审议市人民政府关于年度环境状况和环境保护目标完成情况的报告；（六）听取和审议备案审查工作情况报告；（七）常务委员会应当监督的其他工作。
列举事项的分项归属
-/
def check_1e6d29cf4ee6_12 : Rule :=
  ⟨"常务委员会行使下列职权：", .candidate, ["监督市人民政府、市监察委员会、市中级人民法院和市人民检察院的工作，听取和审议有关专项工作报告，组织执法检查，开展专题询问等；联系市人民代表大会代表，受理人民群众对上述机关和国家工作人员的申诉和意见", "根据市人民政府的建议，审查和批准本行政区域内的国民经济和社会发展规划纲要、计划和本级预算的调整方案、决算草案", "监督本行政区域内的国民经济和社会发展规划纲要、计划和预算的执行，监督审计查出问题整改情况，审查监督政府债务", "监督市人民政府对国有资产的管理，听取和审议市人民政府关于国有资产管理情况的报告", "听取和审议市人民政府关于年度环境状况和环境保护目标完成情况的报告", "听取和审议备案审查工作情况报告", "常务委员会应当监督的其他工作"]⟩
theorem rule_1e6d29cf4ee6_12 (e : Evidence) :
    confirmed check_1e6d29cf4ee6_12 e = true ↔ e.sameCase = true ∧ e.common check_1e6d29cf4ee6_12.head = .yes ∧
      (∃ s ∈ check_1e6d29cf4ee6_12.items, matched check_1e6d29cf4ee6_12 e s = true) ∧
      (requiresAll check_1e6d29cf4ee6_12.mode = true → ∀ s ∈ check_1e6d29cf4ee6_12.items, accounted check_1e6d29cf4ee6_12 e s = true) :=
  confirmed_iff check_1e6d29cf4ee6_12 e
set_option maxRecDepth 4096 in
example : tests check_1e6d29cf4ee6_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十八条（节选）　主任会议的职责：（一）决定常务委员会每次会议的会期，拟定会议议程草案，必要时提出调整会议议程的建议；（二）向常务委员会提出议案；决定是否将议案和决定草案、决议草案提请常务委员会全体会议表决，对暂不交付表决的，提出下一步处理意见；（三）对向常务委员会提出的议案和质询案，决定提请常务委员会全体会议审议，或者交由有关专门委员会审议；（四）对提出的质询案，决定交受质询机关答复；（五）决定组织视察或者特定问题调查；（六）听取市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的专题工作汇报；（七）听取议案和建议、批评、意见办理情况的汇报；（八）向常务委员会提名各专门委员会个别副主任委员、部分委员，常务委员会副秘书长，办公室主任、副主任，各工作委员会主任、副主任人选；（九）通过常务委员会年度工作计划等；（十）指导和协调各专门委员会、各工作委员会、常务委员会办公室之间的日常工作；（十一）处理其他重要日常工作。
职责清单中适用项目的记录
-/
def check_1e6d29cf4ee6_38 : Rule :=
  ⟨"主任会议的职责：", .role, ["决定常务委员会每次会议的会期，拟定会议议程草案，必要时提出调整会议议程的建议", "向常务委员会提出议案；决定是否将议案和决定草案、决议草案提请常务委员会全体会议表决，对暂不交付表决的，提出下一步处理意见", "对向常务委员会提出的议案和质询案，决定提请常务委员会全体会议审议，或者交由有关专门委员会审议", "对提出的质询案，决定交受质询机关答复", "决定组织视察或者特定问题调查", "听取市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的专题工作汇报", "听取议案和建议、批评、意见办理情况的汇报", "向常务委员会提名各专门委员会个别副主任委员、部分委员，常务委员会副秘书长，办公室主任、副主任，各工作委员会主任、副主任人选", "通过常务委员会年度工作计划等", "指导和协调各专门委员会、各工作委员会、常务委员会办公室之间的日常工作", "处理其他重要日常工作"]⟩
theorem rule_1e6d29cf4ee6_38 (e : Evidence) :
    confirmed check_1e6d29cf4ee6_38 e = true ↔ e.sameCase = true ∧ e.common check_1e6d29cf4ee6_38.head = .yes ∧
      (∃ s ∈ check_1e6d29cf4ee6_38.items, matched check_1e6d29cf4ee6_38 e s = true) ∧
      (requiresAll check_1e6d29cf4ee6_38.mode = true → ∀ s ∈ check_1e6d29cf4ee6_38.items, accounted check_1e6d29cf4ee6_38 e s = true) :=
  confirmed_iff check_1e6d29cf4ee6_38 e
set_option maxRecDepth 4096 in
example : tests check_1e6d29cf4ee6_38 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
