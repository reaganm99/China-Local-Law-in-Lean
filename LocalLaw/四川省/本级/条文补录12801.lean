import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十四条（节选）　常务委员会会议重点审查国民经济和社会发展计划执行情况报告的下列内容：（一）主要指标的完成情况；（二）主要措施的落实情况；（三）城乡居民收入和社会保障情况；（四）有重大影响的事项和重点建设项目的执行情况；（五）生态建设和环境保护主要指标的完成情况；（六）资源开发利用和节能降耗情况；（七）其他需要重点审查的内容。
列举事项的分项归属
-/
def check_c8f68368cb0a_34 : Rule :=
  ⟨"常务委员会会议重点审查国民经济和社会发展计划执行情况报告的下列内容：", .candidate, ["主要指标的完成情况", "主要措施的落实情况", "城乡居民收入和社会保障情况", "有重大影响的事项和重点建设项目的执行情况", "生态建设和环境保护主要指标的完成情况", "资源开发利用和节能降耗情况", "其他需要重点审查的内容"]⟩
theorem rule_c8f68368cb0a_34 (e : Evidence) :
    confirmed check_c8f68368cb0a_34 e = true ↔ e.sameCase = true ∧ e.common check_c8f68368cb0a_34.head = .yes ∧
      (∃ s ∈ check_c8f68368cb0a_34.items, matched check_c8f68368cb0a_34 e s = true) ∧
      (requiresAll check_c8f68368cb0a_34.mode = true → ∀ s ∈ check_c8f68368cb0a_34.items, accounted check_c8f68368cb0a_34 e s = true) :=
  confirmed_iff check_c8f68368cb0a_34 e
set_option maxRecDepth 4096 in
example : tests check_c8f68368cb0a_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第十三条（节选）　村民会议的职责：（一）制定和修改村民自治章程、村规民约；（二）决定本村经济、社会发展规划和年度计划；（三）审议村民委员会年度工作报告和财务收支情况报告；（四）撤销或者变更村民委员会或者村民代表会议不适当的决定；（五）评议村民委员会成员的工作；（六）决定是否设立村民代表会议以及向其授权的事项、范围和期限；（七）其他应当由村民会议决定的事项。
职责清单中适用项目的记录
-/
def check_e485c6895669_13 : Rule :=
  ⟨"村民会议的职责：", .role, ["制定和修改村民自治章程、村规民约", "决定本村经济、社会发展规划和年度计划", "审议村民委员会年度工作报告和财务收支情况报告", "撤销或者变更村民委员会或者村民代表会议不适当的决定", "评议村民委员会成员的工作", "决定是否设立村民代表会议以及向其授权的事项、范围和期限", "其他应当由村民会议决定的事项"]⟩
theorem rule_e485c6895669_13 (e : Evidence) :
    confirmed check_e485c6895669_13 e = true ↔ e.sameCase = true ∧ e.common check_e485c6895669_13.head = .yes ∧
      (∃ s ∈ check_e485c6895669_13.items, matched check_e485c6895669_13 e s = true) ∧
      (requiresAll check_e485c6895669_13.mode = true → ∀ s ∈ check_e485c6895669_13.items, accounted check_e485c6895669_13 e s = true) :=
  confirmed_iff check_e485c6895669_13 e
set_option maxRecDepth 4096 in
example : tests check_e485c6895669_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第四条（节选）　继续教育的主要任务是：（一）对专业技术人员进行经常性的知识更新、补充、拓展，提高专业技能、管理水平，增强创新能力；（二）对在岗未达到岗位专业技能要求或者需要转换岗位的专业技术人员进行相应的专业知识和技能培训。
职责清单中适用项目的记录
-/
def check_0330694142d5_4 : Rule :=
  ⟨"继续教育的主要任务是：", .role, ["对专业技术人员进行经常性的知识更新、补充、拓展，提高专业技能、管理水平，增强创新能力", "对在岗未达到岗位专业技能要求或者需要转换岗位的专业技术人员进行相应的专业知识和技能培训"]⟩
theorem rule_0330694142d5_4 (e : Evidence) :
    confirmed check_0330694142d5_4 e = true ↔ e.sameCase = true ∧ e.common check_0330694142d5_4.head = .yes ∧
      (∃ s ∈ check_0330694142d5_4.items, matched check_0330694142d5_4 e s = true) ∧
      (requiresAll check_0330694142d5_4.mode = true → ∀ s ∈ check_0330694142d5_4.items, accounted check_0330694142d5_4 e s = true) :=
  confirmed_iff check_0330694142d5_4 e
set_option maxRecDepth 4096 in
example : tests check_0330694142d5_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第四条（节选）　四川省行政区域内的下列事项，可以作为重大事项提请省人民代表大会常务委员会讨论、决定：（一）省国民经济和社会发展计划、预算的执行情况；（二）省国民经济和社会发展规划实施的中期评估情况；（三）行政监察和审计的重大措施；（四）社会保障制度实施的重大措施；（五）环境状况和环境保护目标完成情况，重大环境事件发生及处理情况；（六）代表议案和建议、批评、意见办理的措施；（七）法律法规规定的其他重大事项。
列举事项的分项归属
-/
def check_efa39aeb7dc5_4 : Rule :=
  ⟨"四川省行政区域内的下列事项，可以作为重大事项提请省人民代表大会常务委员会讨论、决定：", .candidate, ["省国民经济和社会发展计划、预算的执行情况", "省国民经济和社会发展规划实施的中期评估情况", "行政监察和审计的重大措施", "社会保障制度实施的重大措施", "环境状况和环境保护目标完成情况，重大环境事件发生及处理情况", "代表议案和建议、批评、意见办理的措施", "法律法规规定的其他重大事项"]⟩
theorem rule_efa39aeb7dc5_4 (e : Evidence) :
    confirmed check_efa39aeb7dc5_4 e = true ↔ e.sameCase = true ∧ e.common check_efa39aeb7dc5_4.head = .yes ∧
      (∃ s ∈ check_efa39aeb7dc5_4.items, matched check_efa39aeb7dc5_4 e s = true) ∧
      (requiresAll check_efa39aeb7dc5_4.mode = true → ∀ s ∈ check_efa39aeb7dc5_4.items, accounted check_efa39aeb7dc5_4 e s = true) :=
  confirmed_iff check_efa39aeb7dc5_4 e
set_option maxRecDepth 4096 in
example : tests check_efa39aeb7dc5_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六条（节选）　按照成渝地区双城经济圈建设国家战略，与重庆市协同推进以下优化营商环境工作：（一）加强毗邻地区合作，支持共建区域发展功能平台，探索经济区与行政区适度分离，促进要素自由流动，提高资源配置效率；（二）推进政务服务标准统一、跨省通办、监管联合、数据共享、证照互认；（三）加强公共法律服务、多元化纠纷解决机制协作；（四）完善执法联动响应和协作机制，实现违法线索互联、处理结果互认；（五）完善司法协作机制，推进高水平司法服务和保障；（六）其他协商确定的合作事项。
列举事项的分项归属
-/
def check_09cb5b8524e2_6 : Rule :=
  ⟨"按照成渝地区双城经济圈建设国家战略，与重庆市协同推进以下优化营商环境工作：", .candidate, ["加强毗邻地区合作，支持共建区域发展功能平台，探索经济区与行政区适度分离，促进要素自由流动，提高资源配置效率", "推进政务服务标准统一、跨省通办、监管联合、数据共享、证照互认", "加强公共法律服务、多元化纠纷解决机制协作", "完善执法联动响应和协作机制，实现违法线索互联、处理结果互认", "完善司法协作机制，推进高水平司法服务和保障", "其他协商确定的合作事项"]⟩
theorem rule_09cb5b8524e2_6 (e : Evidence) :
    confirmed check_09cb5b8524e2_6 e = true ↔ e.sameCase = true ∧ e.common check_09cb5b8524e2_6.head = .yes ∧
      (∃ s ∈ check_09cb5b8524e2_6.items, matched check_09cb5b8524e2_6 e s = true) ∧
      (requiresAll check_09cb5b8524e2_6.mode = true → ∀ s ∈ check_09cb5b8524e2_6.items, accounted check_09cb5b8524e2_6 e s = true) :=
  confirmed_iff check_09cb5b8524e2_6 e
set_option maxRecDepth 4096 in
example : tests check_09cb5b8524e2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第四条（节选）　省人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由省人民代表大会会议主席团组织：（一）省人民代表大会常务委员会主任、副主任、秘书长、委员；（二）省人民政府省长、副省长；（三）省监察委员会主任；（四）省高级人民法院院长；（五）省人民代表大会专门委员会主任委员、副主任委员、委员。
列举事项的分项归属
-/
def check_26a56d2cdbd4_4 : Rule :=
  ⟨"省人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由省人民代表大会会议主席团组织：", .candidate, ["省人民代表大会常务委员会主任、副主任、秘书长、委员", "省人民政府省长、副省长", "省监察委员会主任", "省高级人民法院院长", "省人民代表大会专门委员会主任委员、副主任委员、委员"]⟩
theorem rule_26a56d2cdbd4_4 (e : Evidence) :
    confirmed check_26a56d2cdbd4_4 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_4.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_4.items, matched check_26a56d2cdbd4_4 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_4.mode = true → ∀ s ∈ check_26a56d2cdbd4_4.items, accounted check_26a56d2cdbd4_4 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_4 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第五条（节选）　省人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由省人民代表大会常务委员会主任会议组织：（一）省人民政府副省长；（二）省人民代表大会专门委员会副主任委员、委员；（三）省人民代表大会常务委员会副秘书长和办事工作机构主任、副主任；（四）省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员；（五）省人民政府秘书长和省人民政府组成部门的厅长、主任；（六）省监察委员会副主任、委员；（七）省高级人民法院副院长；（八）省人民检察院副检察长。
列举事项的分项归属
-/
def check_26a56d2cdbd4_5 : Rule :=
  ⟨"省人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由省人民代表大会常务委员会主任会议组织：", .candidate, ["省人民政府副省长", "省人民代表大会专门委员会副主任委员、委员", "省人民代表大会常务委员会副秘书长和办事工作机构主任、副主任", "省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员", "省人民政府秘书长和省人民政府组成部门的厅长、主任", "省监察委员会副主任、委员", "省高级人民法院副院长", "省人民检察院副检察长"]⟩
theorem rule_26a56d2cdbd4_5 (e : Evidence) :
    confirmed check_26a56d2cdbd4_5 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_5.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_5.items, matched check_26a56d2cdbd4_5 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_5.mode = true → ∀ s ∈ check_26a56d2cdbd4_5.items, accounted check_26a56d2cdbd4_5 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_5 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第六条（节选）　省人民代表大会常务委员会任命的下列审判人员的宪法宣誓仪式，由省高级人民法院组织：（一）省高级人民法院审判委员会委员、庭长、副庭长、审判员；（二）成都铁路运输中级法院和铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
列举事项的分项归属
-/
def check_26a56d2cdbd4_6 : Rule :=
  ⟨"省人民代表大会常务委员会任命的下列审判人员的宪法宣誓仪式，由省高级人民法院组织：", .candidate, ["省高级人民法院审判委员会委员、庭长、副庭长、审判员", "成都铁路运输中级法院和铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员"]⟩
theorem rule_26a56d2cdbd4_6 (e : Evidence) :
    confirmed check_26a56d2cdbd4_6 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_6.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_6.items, matched check_26a56d2cdbd4_6 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_6.mode = true → ∀ s ∈ check_26a56d2cdbd4_6.items, accounted check_26a56d2cdbd4_6 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_6 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第七条（节选）　省人民代表大会常务委员会任命的下列检察人员的宪法宣誓仪式，由省人民检察院组织：（一）省人民检察院检察委员会委员、检察员；（二）省人民检察院成都铁路运输分院和铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员。
列举事项的分项归属
-/
def check_26a56d2cdbd4_7 : Rule :=
  ⟨"省人民代表大会常务委员会任命的下列检察人员的宪法宣誓仪式，由省人民检察院组织：", .candidate, ["省人民检察院检察委员会委员、检察员", "省人民检察院成都铁路运输分院和铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员"]⟩
theorem rule_26a56d2cdbd4_7 (e : Evidence) :
    confirmed check_26a56d2cdbd4_7 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_7.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_7.items, matched check_26a56d2cdbd4_7 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_7.mode = true → ∀ s ∈ check_26a56d2cdbd4_7.items, accounted check_26a56d2cdbd4_7 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_7 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第八条（节选）　自治州、设区的市人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会会议主席团组织：（一）市、州人民代表大会常务委员会主任、副主任、秘书长、委员；（二）市长、州长，副市长、副州长；（三）市、州监察委员会主任；（四）市、州中级人民法院院长；（五）市、州人民代表大会专门委员会主任委员、副主任委员、委员。
列举事项的分项归属
-/
def check_26a56d2cdbd4_8 : Rule :=
  ⟨"自治州、设区的市人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会会议主席团组织：", .candidate, ["市、州人民代表大会常务委员会主任、副主任、秘书长、委员", "市长、州长，副市长、副州长", "市、州监察委员会主任", "市、州中级人民法院院长", "市、州人民代表大会专门委员会主任委员、副主任委员、委员"]⟩
theorem rule_26a56d2cdbd4_8 (e : Evidence) :
    confirmed check_26a56d2cdbd4_8 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_8.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_8.items, matched check_26a56d2cdbd4_8 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_8.mode = true → ∀ s ∈ check_26a56d2cdbd4_8.items, accounted check_26a56d2cdbd4_8 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_8 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第九条（节选）　自治州、设区的市人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会常务委员会主任会议组织：（一）副市长、副州长；（二）市、州人民代表大会专门委员会副主任委员、委员；（三）市、州人民代表大会常务委员会副秘书长和办事工作机构主任、副主任；（四）市、州人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员；（五）市、州人民政府秘书长和政府组成部门的局长、主任；（六）市、州监察委员会副主任、委员；（七）市、州中级人民法院副院长；（八）市、州人民检察院副检察长。
列举事项的分项归属
-/
def check_26a56d2cdbd4_9 : Rule :=
  ⟨"自治州、设区的市人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会常务委员会主任会议组织：", .candidate, ["副市长、副州长", "市、州人民代表大会专门委员会副主任委员、委员", "市、州人民代表大会常务委员会副秘书长和办事工作机构主任、副主任", "市、州人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员", "市、州人民政府秘书长和政府组成部门的局长、主任", "市、州监察委员会副主任、委员", "市、州中级人民法院副院长", "市、州人民检察院副检察长"]⟩
theorem rule_26a56d2cdbd4_9 (e : Evidence) :
    confirmed check_26a56d2cdbd4_9 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_9.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_9.items, matched check_26a56d2cdbd4_9 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_9.mode = true → ∀ s ∈ check_26a56d2cdbd4_9.items, accounted check_26a56d2cdbd4_9 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_9 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十条（节选）　县、自治县、不设区的市、市辖区人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会会议主席团组织：（一）县（市、区）人民代表大会常务委员会主任、副主任、委员；（二）县长、市长、区长，副县长、副市长、副区长；（三）县（市、区）监察委员会主任；（四）县（市、区）人民法院院长；（五）县（市、区）人民代表大会专门委员会主任委员、副主任委员、委员。
列举事项的分项归属
-/
def check_26a56d2cdbd4_10 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区人民代表大会选举或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会会议主席团组织：", .candidate, ["县（市、区）人民代表大会常务委员会主任、副主任、委员", "县长、市长、区长，副县长、副市长、副区长", "县（市、区）监察委员会主任", "县（市、区）人民法院院长", "县（市、区）人民代表大会专门委员会主任委员、副主任委员、委员"]⟩
theorem rule_26a56d2cdbd4_10 (e : Evidence) :
    confirmed check_26a56d2cdbd4_10 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_10.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_10.items, matched check_26a56d2cdbd4_10 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_10.mode = true → ∀ s ∈ check_26a56d2cdbd4_10.items, accounted check_26a56d2cdbd4_10 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_10 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十一条（节选）　县、自治县、不设区的市、市辖区人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会常务委员会主任会议组织：（一）副县长、副市长、副区长；（二）县（市、区）人民代表大会专门委员会副主任委员、委员；（三）县（市、区）人民代表大会常务委员会办事工作机构主任、副主任；（四）县（市、区）人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员；（五）县（市、区）人民政府组成部门的局长、主任；（六）县（市、区）监察委员会副主任、委员；（七）县（市、区）人民法院副院长；（八）县（市、区）人民检察院副检察长。
列举事项的分项归属
-/
def check_26a56d2cdbd4_11 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区人民代表大会常务委员会任命、决定任命或者表决通过的下列国家工作人员的宪法宣誓仪式，由本级人民代表大会常务委员会主任会议组织：", .candidate, ["副县长、副市长、副区长", "县（市、区）人民代表大会专门委员会副主任委员、委员", "县（市、区）人民代表大会常务委员会办事工作机构主任、副主任", "县（市、区）人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员", "县（市、区）人民政府组成部门的局长、主任", "县（市、区）监察委员会副主任、委员", "县（市、区）人民法院副院长", "县（市、区）人民检察院副检察长"]⟩
theorem rule_26a56d2cdbd4_11 (e : Evidence) :
    confirmed check_26a56d2cdbd4_11 e = true ↔ e.sameCase = true ∧ e.common check_26a56d2cdbd4_11.head = .yes ∧
      (∃ s ∈ check_26a56d2cdbd4_11.items, matched check_26a56d2cdbd4_11 e s = true) ∧
      (requiresAll check_26a56d2cdbd4_11.mode = true → ∀ s ∈ check_26a56d2cdbd4_11.items, accounted check_26a56d2cdbd4_11 e s = true) :=
  confirmed_iff check_26a56d2cdbd4_11 e
set_option maxRecDepth 4096 in
example : tests check_26a56d2cdbd4_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十七条（节选）　劳动能力鉴定机构履行下列鉴定和确认职责：（一）劳动功能障碍程度等级鉴定；（二）生活自理障碍程度等级鉴定；（三）供养亲属丧失劳动能力程度鉴定；（四）辅助器具配置确认；（五）旧伤复发确认；（六）工伤康复必要性及期限确认；（七）停工留薪期延长确认；（八）法律法规规章规定的其他鉴定或者确认事项。
职责清单中适用项目的记录
-/
def check_0b3ea3538ae3_27 : Rule :=
  ⟨"劳动能力鉴定机构履行下列鉴定和确认职责：", .role, ["劳动功能障碍程度等级鉴定", "生活自理障碍程度等级鉴定", "供养亲属丧失劳动能力程度鉴定", "辅助器具配置确认", "旧伤复发确认", "工伤康复必要性及期限确认", "停工留薪期延长确认", "法律法规规章规定的其他鉴定或者确认事项"]⟩
theorem rule_0b3ea3538ae3_27 (e : Evidence) :
    confirmed check_0b3ea3538ae3_27 e = true ↔ e.sameCase = true ∧ e.common check_0b3ea3538ae3_27.head = .yes ∧
      (∃ s ∈ check_0b3ea3538ae3_27.items, matched check_0b3ea3538ae3_27 e s = true) ∧
      (requiresAll check_0b3ea3538ae3_27.mode = true → ∀ s ∈ check_0b3ea3538ae3_27.items, accounted check_0b3ea3538ae3_27 e s = true) :=
  confirmed_iff check_0b3ea3538ae3_27 e
set_option maxRecDepth 4096 in
example : tests check_0b3ea3538ae3_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第十一条（节选）　审计机关对政府投资建设项目重点审计下列事项：（一）履行基本建设程序情况；（二）建设管理制度制定和执行情况；（三）概（预）算编制、审批、执行和调整变动情况；（四）土地利用和征地拆迁情况；（五）招标投标程序和执行情况；（六）合同签订、履行及变更情况；（七）财务管理和会计核算情况；（八）投资控制、投资完成和工程造价情况；（九）工程质量管理和验收情况；（十）建设项目绩效情况；（十一）法律、法规规定或者县级以上地方人民政府确定的其他事项。
列举事项的分项归属
-/
def check_cf9894ad5548_11 : Rule :=
  ⟨"审计机关对政府投资建设项目重点审计下列事项：", .candidate, ["履行基本建设程序情况", "建设管理制度制定和执行情况", "概（预）算编制、审批、执行和调整变动情况", "土地利用和征地拆迁情况", "招标投标程序和执行情况", "合同签订、履行及变更情况", "财务管理和会计核算情况", "投资控制、投资完成和工程造价情况", "工程质量管理和验收情况", "建设项目绩效情况", "法律、法规规定或者县级以上地方人民政府确定的其他事项"]⟩
theorem rule_cf9894ad5548_11 (e : Evidence) :
    confirmed check_cf9894ad5548_11 e = true ↔ e.sameCase = true ∧ e.common check_cf9894ad5548_11.head = .yes ∧
      (∃ s ∈ check_cf9894ad5548_11.items, matched check_cf9894ad5548_11 e s = true) ∧
      (requiresAll check_cf9894ad5548_11.mode = true → ∀ s ∈ check_cf9894ad5548_11.items, accounted check_cf9894ad5548_11 e s = true) :=
  confirmed_iff check_cf9894ad5548_11 e
set_option maxRecDepth 4096 in
example : tests check_cf9894ad5548_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十条（节选）　职工代表的权利：（一）参加职工代表大会并行使提案、审议、表决、评议和质询等与职工代表大会有关的权利；（二）选举公司董事会和监事会中的职工代表；（三）职工代表因履行代表职责占用工作时间的，其工资福利及其他待遇不受影响。
列举事项的分项归属
-/
def check_74559b725473_10 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["参加职工代表大会并行使提案、审议、表决、评议和质询等与职工代表大会有关的权利", "选举公司董事会和监事会中的职工代表", "职工代表因履行代表职责占用工作时间的，其工资福利及其他待遇不受影响"]⟩
theorem rule_74559b725473_10 (e : Evidence) :
    confirmed check_74559b725473_10 e = true ↔ e.sameCase = true ∧ e.common check_74559b725473_10.head = .yes ∧
      (∃ s ∈ check_74559b725473_10.items, matched check_74559b725473_10 e s = true) ∧
      (requiresAll check_74559b725473_10.mode = true → ∀ s ∈ check_74559b725473_10.items, accounted check_74559b725473_10 e s = true) :=
  confirmed_iff check_74559b725473_10 e
set_option maxRecDepth 4096 in
example : tests check_74559b725473_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十二条（节选）　国有及国有控股企业职工代表大会行使下列职权：（一）听取和审议企业工作报告、经营方针、发展规划和年度计划及执行情况；听取和审议企业改制、改组及破产方案，重大技术改造方案、厂务公开、履行集体合同、工资集体协议等情况的报告；听取和审议财务报告、依法缴纳社会保险费等情况的报告，提出意见和建议；（二）审议通过厂务公开实施细则、企业经济责任制考核方案和职工收入分配方案、裁员、分流和安置方案、集体合同草案和工资集体协议草案，以及劳动安全卫生保护措施、职工奖惩办法等涉及职工切身利益的重要规章制度；（三）审议决定有关职工生活福利的重大事项；（四）评议企业中层以上领导人员，提出奖惩和任免建议；（五）选举、罢免公司董事会、监事会中的职工代表；（六）依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权。
列举事项的分项归属
-/
def check_74559b725473_12 : Rule :=
  ⟨"国有及国有控股企业职工代表大会行使下列职权：", .candidate, ["听取和审议企业工作报告、经营方针、发展规划和年度计划及执行情况；听取和审议企业改制、改组及破产方案，重大技术改造方案、厂务公开、履行集体合同、工资集体协议等情况的报告；听取和审议财务报告、依法缴纳社会保险费等情况的报告，提出意见和建议", "审议通过厂务公开实施细则、企业经济责任制考核方案和职工收入分配方案、裁员、分流和安置方案、集体合同草案和工资集体协议草案，以及劳动安全卫生保护措施、职工奖惩办法等涉及职工切身利益的重要规章制度", "审议决定有关职工生活福利的重大事项", "评议企业中层以上领导人员，提出奖惩和任免建议", "选举、罢免公司董事会、监事会中的职工代表", "依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权"]⟩
theorem rule_74559b725473_12 (e : Evidence) :
    confirmed check_74559b725473_12 e = true ↔ e.sameCase = true ∧ e.common check_74559b725473_12.head = .yes ∧
      (∃ s ∈ check_74559b725473_12.items, matched check_74559b725473_12 e s = true) ∧
      (requiresAll check_74559b725473_12.mode = true → ∀ s ∈ check_74559b725473_12.items, accounted check_74559b725473_12 e s = true) :=
  confirmed_iff check_74559b725473_12 e
set_option maxRecDepth 4096 in
example : tests check_74559b725473_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
