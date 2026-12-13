import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十九条（节选）　基层人民法院及其派出法庭指导人民调解委员会的业务工作：（一）审理涉及人民调解协议的民事案件，调解协议被人民法院生效判决变更、撤销或者确认无效的，以适当方式告知人民调解委员会，同时书面告知当地司法行政部门；（二）发现人民调解员违反自愿原则，强迫当事人达成调解协议的，及时向人民调解委员会提出纠正建议，同时书面告知当地司法行政部门；（三）定期选派法官培训人民调解员；（四）聘请人民调解员担任人民陪审员，邀请人民调解员旁听依法公开审理的案件，提高人民调解员调解纠纷的能力。
列举事项的分项归属
-/
def check_619a5241e8c3_29 : Rule :=
  ⟨"基层人民法院及其派出法庭指导人民调解委员会的业务工作：", .candidate, ["审理涉及人民调解协议的民事案件，调解协议被人民法院生效判决变更、撤销或者确认无效的，以适当方式告知人民调解委员会，同时书面告知当地司法行政部门", "发现人民调解员违反自愿原则，强迫当事人达成调解协议的，及时向人民调解委员会提出纠正建议，同时书面告知当地司法行政部门", "定期选派法官培训人民调解员", "聘请人民调解员担任人民陪审员，邀请人民调解员旁听依法公开审理的案件，提高人民调解员调解纠纷的能力"]⟩
theorem rule_619a5241e8c3_29 (e : Evidence) :
    confirmed check_619a5241e8c3_29 e = true ↔ e.sameCase = true ∧ e.common check_619a5241e8c3_29.head = .yes ∧
      (∃ s ∈ check_619a5241e8c3_29.items, matched check_619a5241e8c3_29 e s = true) ∧
      (requiresAll check_619a5241e8c3_29.mode = true → ∀ s ∈ check_619a5241e8c3_29.items, accounted check_619a5241e8c3_29 e s = true) :=
  confirmed_iff check_619a5241e8c3_29 e
set_option maxRecDepth 4096 in
example : tests check_619a5241e8c3_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第九条（节选）　劳动保障主管部门对用人单位劳动用工情况实施监察，重点监察下列行为：（一）未依法订立、履行、变更、解除或者终止劳动合同的；（二）以担保或者其他名义向劳动者收取财物、扣押证件等的；（三）未建立职工名册和工资发放清册的；（四）未出具解除或者终止劳动关系的证明，未办理劳动者档案和社会保险关系转移手续的；（五）未依法制定和执行内部劳动保障规章制度的。
列举事项的分项归属
-/
def check_5978dd261ea6_9 : Rule :=
  ⟨"劳动保障主管部门对用人单位劳动用工情况实施监察，重点监察下列行为：", .candidate, ["未依法订立、履行、变更、解除或者终止劳动合同的", "以担保或者其他名义向劳动者收取财物、扣押证件等的", "未建立职工名册和工资发放清册的", "未出具解除或者终止劳动关系的证明，未办理劳动者档案和社会保险关系转移手续的", "未依法制定和执行内部劳动保障规章制度的"]⟩
theorem rule_5978dd261ea6_9 (e : Evidence) :
    confirmed check_5978dd261ea6_9 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_9.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_9.items, matched check_5978dd261ea6_9 e s = true) ∧
      (requiresAll check_5978dd261ea6_9.mode = true → ∀ s ∈ check_5978dd261ea6_9.items, accounted check_5978dd261ea6_9 e s = true) :=
  confirmed_iff check_5978dd261ea6_9 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十条（节选）　劳动保障主管部门对用人单位支付劳动报酬以及经济补偿的情况实施监察，重点监察下列行为：（一）未依法支付劳动者工资、加班工资的；（二）低于最低工资标准支付劳动者工资的；（三）解除或者终止劳动合同后，未依法支付劳动者经济补偿的。
列举事项的分项归属
-/
def check_5978dd261ea6_10 : Rule :=
  ⟨"劳动保障主管部门对用人单位支付劳动报酬以及经济补偿的情况实施监察，重点监察下列行为：", .candidate, ["未依法支付劳动者工资、加班工资的", "低于最低工资标准支付劳动者工资的", "解除或者终止劳动合同后，未依法支付劳动者经济补偿的"]⟩
theorem rule_5978dd261ea6_10 (e : Evidence) :
    confirmed check_5978dd261ea6_10 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_10.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_10.items, matched check_5978dd261ea6_10 e s = true) ∧
      (requiresAll check_5978dd261ea6_10.mode = true → ∀ s ∈ check_5978dd261ea6_10.items, accounted check_5978dd261ea6_10 e s = true) :=
  confirmed_iff check_5978dd261ea6_10 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十一条（节选）　劳动保障主管部门对用人单位办理社会保险事项的情况实施监察，重点监察下列行为：（一）未依法办理社会保险登记的；（二）未依法缴纳社会保险费的。
列举事项的分项归属
-/
def check_5978dd261ea6_11 : Rule :=
  ⟨"劳动保障主管部门对用人单位办理社会保险事项的情况实施监察，重点监察下列行为：", .candidate, ["未依法办理社会保险登记的", "未依法缴纳社会保险费的"]⟩
theorem rule_5978dd261ea6_11 (e : Evidence) :
    confirmed check_5978dd261ea6_11 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_11.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_11.items, matched check_5978dd261ea6_11 e s = true) ∧
      (requiresAll check_5978dd261ea6_11.mode = true → ∀ s ∈ check_5978dd261ea6_11.items, accounted check_5978dd261ea6_11 e s = true) :=
  confirmed_iff check_5978dd261ea6_11 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十二条（节选）　劳动保障主管部门对用人单位遵守工作时间以及劳动保护规定的情况实施监察，重点监察下列行为：（一）未依法执行工作时间规定的；（二）未依法执行休息、休假规定的；（三）未依法执行女职工和未成年工特殊劳动保护规定的；（四）违反禁止使用童工规定的。
列举事项的分项归属
-/
def check_5978dd261ea6_12 : Rule :=
  ⟨"劳动保障主管部门对用人单位遵守工作时间以及劳动保护规定的情况实施监察，重点监察下列行为：", .candidate, ["未依法执行工作时间规定的", "未依法执行休息、休假规定的", "未依法执行女职工和未成年工特殊劳动保护规定的", "违反禁止使用童工规定的"]⟩
theorem rule_5978dd261ea6_12 (e : Evidence) :
    confirmed check_5978dd261ea6_12 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_12.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_12.items, matched check_5978dd261ea6_12 e s = true) ∧
      (requiresAll check_5978dd261ea6_12.mode = true → ∀ s ∈ check_5978dd261ea6_12.items, accounted check_5978dd261ea6_12 e s = true) :=
  confirmed_iff check_5978dd261ea6_12 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十三条（节选）　劳动保障主管部门对职业技能培训、职业技能考核鉴定机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：（一）未经许可或者超出许可范围从事职业技能培训、职业技能考核鉴定活动的；（二）发布虚假招生培训信息的；（三）非法颁发或者伪造培训证书、结业证书、职业资格证书的；（四）伪造、变造、转让许可证的；（五）管理混乱严重影响教育教学，产生恶劣社会影响的。
列举事项的分项归属
-/
def check_5978dd261ea6_13 : Rule :=
  ⟨"劳动保障主管部门对职业技能培训、职业技能考核鉴定机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：", .candidate, ["未经许可或者超出许可范围从事职业技能培训、职业技能考核鉴定活动的", "发布虚假招生培训信息的", "非法颁发或者伪造培训证书、结业证书、职业资格证书的", "伪造、变造、转让许可证的", "管理混乱严重影响教育教学，产生恶劣社会影响的"]⟩
theorem rule_5978dd261ea6_13 (e : Evidence) :
    confirmed check_5978dd261ea6_13 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_13.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_13.items, matched check_5978dd261ea6_13 e s = true) ∧
      (requiresAll check_5978dd261ea6_13.mode = true → ∀ s ∈ check_5978dd261ea6_13.items, accounted check_5978dd261ea6_13 e s = true) :=
  confirmed_iff check_5978dd261ea6_13 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十四条（节选）　劳动保障主管部门对职业中介机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：（一）未经许可从事职业中介活动的；（二）未公示营业执照、许可证、服务项目以及收费标准等的；（三）违法收取职业中介服务费用的；（四）提供虚假就业信息的；（五）收取押金、扣押证件等的；（六）未按照规定参加年审、办理变更手续、设立分支机构的。
列举事项的分项归属
-/
def check_5978dd261ea6_14 : Rule :=
  ⟨"劳动保障主管部门对职业中介机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：", .candidate, ["未经许可从事职业中介活动的", "未公示营业执照、许可证、服务项目以及收费标准等的", "违法收取职业中介服务费用的", "提供虚假就业信息的", "收取押金、扣押证件等的", "未按照规定参加年审、办理变更手续、设立分支机构的"]⟩
theorem rule_5978dd261ea6_14 (e : Evidence) :
    confirmed check_5978dd261ea6_14 e = true ↔ e.sameCase = true ∧ e.common check_5978dd261ea6_14.head = .yes ∧
      (∃ s ∈ check_5978dd261ea6_14.items, matched check_5978dd261ea6_14 e s = true) ∧
      (requiresAll check_5978dd261ea6_14.mode = true → ∀ s ∈ check_5978dd261ea6_14.items, accounted check_5978dd261ea6_14 e s = true) :=
  confirmed_iff check_5978dd261ea6_14 e
set_option maxRecDepth 4096 in
example : tests check_5978dd261ea6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十六条（节选）　修改控制性详细规划，应当具备下列情形之一：（一）因城市、镇总体规划发生变化，对城镇布局和功能产生重大影响的；（二）市政基础设施和公共服务设施不适应城镇发展需要并且不具备更新条件的；（三）因实施国家、省重大项目和重点工程建设需要修改的；（四）规划实施中经组织编制机关论证认为确需修改并且经原审批机关同意的。
择一事由的触发
-/
def check_134f0ac6503e_16 : Rule :=
  ⟨"修改控制性详细规划，应当具备下列情形之一：", .reason, ["因城市、镇总体规划发生变化，对城镇布局和功能产生重大影响的", "市政基础设施和公共服务设施不适应城镇发展需要并且不具备更新条件的", "因实施国家、省重大项目和重点工程建设需要修改的", "规划实施中经组织编制机关论证认为确需修改并且经原审批机关同意的"]⟩
theorem rule_134f0ac6503e_16 (e : Evidence) :
    confirmed check_134f0ac6503e_16 e = true ↔ e.sameCase = true ∧ e.common check_134f0ac6503e_16.head = .yes ∧
      (∃ s ∈ check_134f0ac6503e_16.items, matched check_134f0ac6503e_16 e s = true) ∧
      (requiresAll check_134f0ac6503e_16.mode = true → ∀ s ∈ check_134f0ac6503e_16.items, accounted check_134f0ac6503e_16 e s = true) :=
  confirmed_iff check_134f0ac6503e_16 e
set_option maxRecDepth 4096 in
example : tests check_134f0ac6503e_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二十七条（节选）　下列费用不得从维修资金中列支：（一）依法应当由开发建设单位或者施工单位承担的房屋共用部位、共用设施设备维修、更新和改造费用；（二）依法应当由专业经营单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备维修、养护费用；（三）因人为损坏应当由当事人承担的房屋共用部位、共用设施设备修复费用；（四）按照物业服务合同约定，属于物业服务内容的房屋共用部位、共用设施设备的有关维修、养护费用。
列举禁令的行为命中
-/
def check_cc57744a5e67_27 : Rule :=
  ⟨"下列费用不得从维修资金中列支：", .prohibited, ["依法应当由开发建设单位或者施工单位承担的房屋共用部位、共用设施设备维修、更新和改造费用", "依法应当由专业经营单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备维修、养护费用", "因人为损坏应当由当事人承担的房屋共用部位、共用设施设备修复费用", "按照物业服务合同约定，属于物业服务内容的房屋共用部位、共用设施设备的有关维修、养护费用"]⟩
theorem rule_cc57744a5e67_27 (e : Evidence) :
    confirmed check_cc57744a5e67_27 e = true ↔ e.sameCase = true ∧ e.common check_cc57744a5e67_27.head = .yes ∧
      (∃ s ∈ check_cc57744a5e67_27.items, matched check_cc57744a5e67_27 e s = true) ∧
      (requiresAll check_cc57744a5e67_27.mode = true → ∀ s ∈ check_cc57744a5e67_27.items, accounted check_cc57744a5e67_27 e s = true) :=
  confirmed_iff check_cc57744a5e67_27 e
set_option maxRecDepth 4096 in
example : tests check_cc57744a5e67_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十一条（节选）　下列违法建设行为属于尚可采取改正措施消除对规划实施影响的情形：（一）取得建设工程规划许可证，但未按建设工程规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的；（二）未取得建设工程规划许可证即开工建设，但已取得自然资源和规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的。
列举事项的分项归属
-/
def check_00a22f5ba829_11 : Rule :=
  ⟨"下列违法建设行为属于尚可采取改正措施消除对规划实施影响的情形：", .candidate, ["取得建设工程规划许可证，但未按建设工程规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的", "未取得建设工程规划许可证即开工建设，但已取得自然资源和规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的"]⟩
theorem rule_00a22f5ba829_11 (e : Evidence) :
    confirmed check_00a22f5ba829_11 e = true ↔ e.sameCase = true ∧ e.common check_00a22f5ba829_11.head = .yes ∧
      (∃ s ∈ check_00a22f5ba829_11.items, matched check_00a22f5ba829_11 e s = true) ∧
      (requiresAll check_00a22f5ba829_11.mode = true → ∀ s ∈ check_00a22f5ba829_11.items, accounted check_00a22f5ba829_11 e s = true) :=
  confirmed_iff check_00a22f5ba829_11 e
set_option maxRecDepth 4096 in
example : tests check_00a22f5ba829_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
