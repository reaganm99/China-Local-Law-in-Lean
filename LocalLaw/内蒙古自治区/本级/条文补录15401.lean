import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十七条（节选）　下列事项应当成立专门的中医药评审、鉴定组织或者由中医药专家参加评审、鉴定：（一）中医药专业技术职务任职资格的评审；（二）中医医疗机构的评审、评估；（三）中医药科研项目立项、成果、奖励的评审、鉴定；（四）中医医疗事故的技术鉴定；（五）其他需要评审、鉴定的项目。
连续编号分项核对·列举事项的分项归属
-/
def check_ee63266b09b3_27 : Rule :=
  ⟨"下列事项应当成立专门的中医药评审、鉴定组织或者由中医药专家参加评审、鉴定：", .candidate, ["中医药专业技术职务任职资格的评审", "中医医疗机构的评审、评估", "中医药科研项目立项、成果、奖励的评审、鉴定", "中医医疗事故的技术鉴定", "其他需要评审、鉴定的项目"]⟩
theorem rule_ee63266b09b3_27 (e : Evidence) :
    confirmed check_ee63266b09b3_27 e = true ↔ e.sameCase = true ∧ e.common check_ee63266b09b3_27.head = .yes ∧
      (∃ s ∈ check_ee63266b09b3_27.items, matched check_ee63266b09b3_27 e s = true) ∧
      (requiresAll check_ee63266b09b3_27.mode = true → ∀ s ∈ check_ee63266b09b3_27.items, accounted check_ee63266b09b3_27 e s = true) :=
  confirmed_iff check_ee63266b09b3_27 e
set_option maxRecDepth 4096 in
example : tests check_ee63266b09b3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十二条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入自治区人民代表大会会议议程的各项议案、报告提出修改意见的；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）内容空泛、脱离实际的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_9fc243516b90_12 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入自治区人民代表大会会议议程的各项议案、报告提出修改意见的", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "内容空泛、脱离实际的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_9fc243516b90_12 (e : Evidence) :
    confirmed check_9fc243516b90_12 e = true ↔ e.sameCase = true ∧ e.common check_9fc243516b90_12.head = .yes ∧
      (∃ s ∈ check_9fc243516b90_12.items, matched check_9fc243516b90_12 e s = true) ∧
      (requiresAll check_9fc243516b90_12.mode = true → ∀ s ∈ check_9fc243516b90_12.items, accounted check_9fc243516b90_12 e s = true) :=
  confirmed_iff check_9fc243516b90_12 e
set_option maxRecDepth 4096 in
example : tests check_9fc243516b90_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第七条（节选）　下列事项不应当作为代表议案提出：（一）中央国家机关职权范围内的事项；（二）行政机关、监察机关、审判机关、检察机关职权范围的事项；（三）设区的市、旗县（市、区）人民代表大会及其常务委员会，苏木乡镇人民代表大会职权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于自治区人民代表大会及其常务委员会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6e1a6b7767d7_7 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["中央国家机关职权范围内的事项", "行政机关、监察机关、审判机关、检察机关职权范围的事项", "设区的市、旗县（市、区）人民代表大会及其常务委员会，苏木乡镇人民代表大会职权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于自治区人民代表大会及其常务委员会职权范围内的事项"]⟩
theorem rule_6e1a6b7767d7_7 (e : Evidence) :
    confirmed check_6e1a6b7767d7_7 e = true ↔ e.sameCase = true ∧ e.common check_6e1a6b7767d7_7.head = .yes ∧
      (∃ s ∈ check_6e1a6b7767d7_7.items, matched check_6e1a6b7767d7_7 e s = true) ∧
      (requiresAll check_6e1a6b7767d7_7.mode = true → ∀ s ∈ check_6e1a6b7767d7_7.items, accounted check_6e1a6b7767d7_7 e s = true) :=
  confirmed_iff check_6e1a6b7767d7_7 e
set_option maxRecDepth 4096 in
example : tests check_6e1a6b7767d7_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十九条（节选）　议案审查委员会根据审查情况，对代表议案分别提出以下处理意见：（一）建议列入本次人民代表大会会议议程；（二）建议交由有关专门委员会在闭会后审议；（三）建议不作为议案处理。
连续编号分项核对·列举事项的分项归属
-/
def check_6e1a6b7767d7_19 : Rule :=
  ⟨"议案审查委员会根据审查情况，对代表议案分别提出以下处理意见：", .candidate, ["建议列入本次人民代表大会会议议程", "建议交由有关专门委员会在闭会后审议", "建议不作为议案处理"]⟩
theorem rule_6e1a6b7767d7_19 (e : Evidence) :
    confirmed check_6e1a6b7767d7_19 e = true ↔ e.sameCase = true ∧ e.common check_6e1a6b7767d7_19.head = .yes ∧
      (∃ s ∈ check_6e1a6b7767d7_19.items, matched check_6e1a6b7767d7_19 e s = true) ∧
      (requiresAll check_6e1a6b7767d7_19.mode = true → ∀ s ∈ check_6e1a6b7767d7_19.items, accounted check_6e1a6b7767d7_19 e s = true) :=
  confirmed_iff check_6e1a6b7767d7_19 e
set_option maxRecDepth 4096 in
example : tests check_6e1a6b7767d7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第五条（节选）　下列重大事项应当提请自治区人民代表大会常务委员会审议，常务委员会可以提出审议意见，必要时可以作出决议或者决定：（一）加强社会主义民主与法治建设的重大措施；（二）自治区国民经济和社会发展计划执行情况；（三）实施自治区国民经济和社会发展五年规划纲要中期评估情况；（四）自治区预算执行情况；（五）自治区预算执行和其他财政收支的审计情况及查出问题的整改情况；（六）自治区国土空间规划的编制、修改和实施情况；（七）自治区城镇建设、重大改革举措、重大民生工程、重大建设项目等；（八）与人民群众利益密切相关的教育、扶贫、救灾等政府性基金的使用和管理情况，养老、失业、医疗等社会保险基金以及住房公积金的收缴、使用和管理情况；（九）国有资产监督管理运营情况，国有企业改革发展情况及自治区政府履行出资人职责情况；（十）环境状况和环境保护目标完成情况以及重大环境事件；（十一）涉及民族团结、宗教事务的重大事项；（十二）自治区人民政府、监察委员会、高级人民法院、人民检察院提请审议的其他重大事项；（十三）法律、法规规定或者自治区人民代表大会及其常务委员会认为需要提请自治区人民代表大会常务委员会审议的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6adf3da2e57b_5 : Rule :=
  ⟨"下列重大事项应当提请自治区人民代表大会常务委员会审议，常务委员会可以提出审议意见，必要时可以作出决议或者决定：", .candidate, ["加强社会主义民主与法治建设的重大措施", "自治区国民经济和社会发展计划执行情况", "实施自治区国民经济和社会发展五年规划纲要中期评估情况", "自治区预算执行情况", "自治区预算执行和其他财政收支的审计情况及查出问题的整改情况", "自治区国土空间规划的编制、修改和实施情况", "自治区城镇建设、重大改革举措、重大民生工程、重大建设项目等", "与人民群众利益密切相关的教育、扶贫、救灾等政府性基金的使用和管理情况，养老、失业、医疗等社会保险基金以及住房公积金的收缴、使用和管理情况", "国有资产监督管理运营情况，国有企业改革发展情况及自治区政府履行出资人职责情况", "环境状况和环境保护目标完成情况以及重大环境事件", "涉及民族团结、宗教事务的重大事项", "自治区人民政府、监察委员会、高级人民法院、人民检察院提请审议的其他重大事项", "法律、法规规定或者自治区人民代表大会及其常务委员会认为需要提请自治区人民代表大会常务委员会审议的其他重大事项"]⟩
theorem rule_6adf3da2e57b_5 (e : Evidence) :
    confirmed check_6adf3da2e57b_5 e = true ↔ e.sameCase = true ∧ e.common check_6adf3da2e57b_5.head = .yes ∧
      (∃ s ∈ check_6adf3da2e57b_5.items, matched check_6adf3da2e57b_5 e s = true) ∧
      (requiresAll check_6adf3da2e57b_5.mode = true → ∀ s ∈ check_6adf3da2e57b_5.items, accounted check_6adf3da2e57b_5 e s = true) :=
  confirmed_iff check_6adf3da2e57b_5 e
set_option maxRecDepth 4096 in
example : tests check_6adf3da2e57b_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第六条（节选）　下列重大事项应当由自治区人民政府向自治区人民代表大会常务委员会报告，或者由自治区人民政府相关组成部门向自治区人民代表大会常务委员会或者人民代表大会专门委员会、常务委员会工作委员会报告，必要时常务委员会或者人民代表大会专门委员会、常务委员会工作委员会可以提出意见、建议：（一）自治区人民政府机构的设置、增减或者合并方案；（二）旗县级以上行政区域的设立、撤销、合并或者变更方案；（三）全区性的苏木乡镇行政区划调整方案；（四）民族乡镇的设立、撤销、合并或者变更方案；（五）自治区人大代表建议、批评和意见的办理情况；（六）自治区人民政府债务管理情况；（七）自治区节能工作情况；（八）自治区文物保护工作情况；（九）出台事关自治区经济社会发展全局、涉及群众切身利益的重大政策情况；（十）与外国地区缔结友好关系；（十一）法律、法规规定或者自治区人民代表大会及其常务委员会认为需要向自治区人民代表大会常务委员会报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6adf3da2e57b_6 : Rule :=
  ⟨"下列重大事项应当由自治区人民政府向自治区人民代表大会常务委员会报告，或者由自治区人民政府相关组成部门向自治区人民代表大会常务委员会或者人民代表大会专门委员会、常务委员会工作委员会报告，必要时常务委员会或者人民代表大会专门委员会、常务委员会工作委员会可以提出意见、建议：", .candidate, ["自治区人民政府机构的设置、增减或者合并方案", "旗县级以上行政区域的设立、撤销、合并或者变更方案", "全区性的苏木乡镇行政区划调整方案", "民族乡镇的设立、撤销、合并或者变更方案", "自治区人大代表建议、批评和意见的办理情况", "自治区人民政府债务管理情况", "自治区节能工作情况", "自治区文物保护工作情况", "出台事关自治区经济社会发展全局、涉及群众切身利益的重大政策情况", "与外国地区缔结友好关系", "法律、法规规定或者自治区人民代表大会及其常务委员会认为需要向自治区人民代表大会常务委员会报告的其他重大事项"]⟩
theorem rule_6adf3da2e57b_6 (e : Evidence) :
    confirmed check_6adf3da2e57b_6 e = true ↔ e.sameCase = true ∧ e.common check_6adf3da2e57b_6.head = .yes ∧
      (∃ s ∈ check_6adf3da2e57b_6.items, matched check_6adf3da2e57b_6 e s = true) ∧
      (requiresAll check_6adf3da2e57b_6.mode = true → ∀ s ∈ check_6adf3da2e57b_6.items, accounted check_6adf3da2e57b_6 e s = true) :=
  confirmed_iff check_6adf3da2e57b_6 e
set_option maxRecDepth 4096 in
example : tests check_6adf3da2e57b_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第二十三条（节选）　协商确定职工年度工资总额及调整幅度应综合参考下列因素：（一）地区、行业、企业的人工成本水平；（二）地区、行业的职工平均工资水平；（三）自治区人民政府人力资源社会保障行政部门发布的工资指导线，盟行政公署、设区的市人民政府人力资源社会保障行政部门发布的人力资源市场工资指导价位；（四）本地区城镇居民消费价格指数；（五）企业经营状况和财务情况；（六）国有资产保值增值；（七）上年度企业职工工资总额和职工平均工资水平；（八）其他有关情况。
连续编号分项核对·列举事项的分项归属
-/
def check_4a1dbb6d9782_23 : Rule :=
  ⟨"协商确定职工年度工资总额及调整幅度应综合参考下列因素：", .candidate, ["地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "自治区人民政府人力资源社会保障行政部门发布的工资指导线，盟行政公署、设区的市人民政府人力资源社会保障行政部门发布的人力资源市场工资指导价位", "本地区城镇居民消费价格指数", "企业经营状况和财务情况", "国有资产保值增值", "上年度企业职工工资总额和职工平均工资水平", "其他有关情况"]⟩
theorem rule_4a1dbb6d9782_23 (e : Evidence) :
    confirmed check_4a1dbb6d9782_23 e = true ↔ e.sameCase = true ∧ e.common check_4a1dbb6d9782_23.head = .yes ∧
      (∃ s ∈ check_4a1dbb6d9782_23.items, matched check_4a1dbb6d9782_23 e s = true) ∧
      (requiresAll check_4a1dbb6d9782_23.mode = true → ∀ s ∈ check_4a1dbb6d9782_23.items, accounted check_4a1dbb6d9782_23 e s = true) :=
  confirmed_iff check_4a1dbb6d9782_23 e
set_option maxRecDepth 4096 in
example : tests check_4a1dbb6d9782_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十六条（节选）　对一般失信信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列惩戒措施：（一）在行政许可、行政确认等行政管理和公共服务过程中，列为重点审查对象，不予适用告知承诺等简化程序；限制享受相关便利化措施，取消已经享受的便利化措施；（二）不予享受财政资金补助或者项目支持以及融资服务、招商引资配套优惠等各类优惠政策；（三）在政府采购、招标投标等公共资源交易活动中，依法给予信用减分、降低信用等次；（四）在日常监督管理中，列为重点监督管理对象，增加检查频次，加强现场检查；（五）不予列入各类免检、免审范围；（六）法律、法规规定的其他惩戒措施。
连续编号分项核对·列举事项的分项归属
-/
def check_d3c87271b1e8_26 : Rule :=
  ⟨"对一般失信信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列惩戒措施：", .candidate, ["在行政许可、行政确认等行政管理和公共服务过程中，列为重点审查对象，不予适用告知承诺等简化程序；限制享受相关便利化措施，取消已经享受的便利化措施", "不予享受财政资金补助或者项目支持以及融资服务、招商引资配套优惠等各类优惠政策", "在政府采购、招标投标等公共资源交易活动中，依法给予信用减分、降低信用等次", "在日常监督管理中，列为重点监督管理对象，增加检查频次，加强现场检查", "不予列入各类免检、免审范围", "法律、法规规定的其他惩戒措施"]⟩
theorem rule_d3c87271b1e8_26 (e : Evidence) :
    confirmed check_d3c87271b1e8_26 e = true ↔ e.sameCase = true ∧ e.common check_d3c87271b1e8_26.head = .yes ∧
      (∃ s ∈ check_d3c87271b1e8_26.items, matched check_d3c87271b1e8_26 e s = true) ∧
      (requiresAll check_d3c87271b1e8_26.mode = true → ∀ s ∈ check_d3c87271b1e8_26.items, accounted check_d3c87271b1e8_26 e s = true) :=
  confirmed_iff check_d3c87271b1e8_26 e
set_option maxRecDepth 4096 in
example : tests check_d3c87271b1e8_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第二十条（节选）　招聘辅警应当按照下列程序进行：（一）发布招聘公告；（二）组织报名与资格审查；（三）进行笔试、体能测试与面试；（四）体检；（五）考察；（六）公示拟聘用人员名单。
连续编号分项核对·分项程序中的适用步骤记录
-/
def check_44d81e1be872_20 : Rule :=
  ⟨"招聘辅警应当按照下列程序进行：", .procedure, ["发布招聘公告", "组织报名与资格审查", "进行笔试、体能测试与面试", "体检", "考察", "公示拟聘用人员名单"]⟩
theorem rule_44d81e1be872_20 (e : Evidence) :
    confirmed check_44d81e1be872_20 e = true ↔ e.sameCase = true ∧ e.common check_44d81e1be872_20.head = .yes ∧
      (∃ s ∈ check_44d81e1be872_20.items, matched check_44d81e1be872_20 e s = true) ∧
      (requiresAll check_44d81e1be872_20.mode = true → ∀ s ∈ check_44d81e1be872_20.items, accounted check_44d81e1be872_20 e s = true) :=
  confirmed_iff check_44d81e1be872_20 e
set_option maxRecDepth 4096 in
example : tests check_44d81e1be872_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第十四条（节选）　根据自然人、法人或者非法人组织的申请，公证机构办理下列公证事项：（一）合同；（二）继承；（三）委托、声明、赠与、遗嘱；（四）财产分割；（五）招标投标、拍卖；（六）婚姻状况、亲属关系、收养关系；（七）出生、生存、死亡、身份、经历、学历、学位、职务、职称、有无违法犯罪记录；（八）公司章程；（九）保全证据；（十）文书上的签名、印鉴、日期，文书的副本、影印本与原本相符；（十一）自然人、法人或者非法人组织自愿申请办理的其他可以办理的公证事项。
连续编号分项核对·列举事项的分项归属
-/
def check_72f411ea4910_14 : Rule :=
  ⟨"根据自然人、法人或者非法人组织的申请，公证机构办理下列公证事项：", .candidate, ["合同", "继承", "委托、声明、赠与、遗嘱", "财产分割", "招标投标、拍卖", "婚姻状况、亲属关系、收养关系", "出生、生存、死亡、身份、经历、学历、学位、职务、职称、有无违法犯罪记录", "公司章程", "保全证据", "文书上的签名、印鉴、日期，文书的副本、影印本与原本相符", "自然人、法人或者非法人组织自愿申请办理的其他可以办理的公证事项"]⟩
theorem rule_72f411ea4910_14 (e : Evidence) :
    confirmed check_72f411ea4910_14 e = true ↔ e.sameCase = true ∧ e.common check_72f411ea4910_14.head = .yes ∧
      (∃ s ∈ check_72f411ea4910_14.items, matched check_72f411ea4910_14 e s = true) ∧
      (requiresAll check_72f411ea4910_14.mode = true → ∀ s ∈ check_72f411ea4910_14.items, accounted check_72f411ea4910_14 e s = true) :=
  confirmed_iff check_72f411ea4910_14 e
set_option maxRecDepth 4096 in
example : tests check_72f411ea4910_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三十四条（节选）　进行下列施工活动涉及村道的，建设单位应当事先征求相关苏木乡镇人民政府和嘎查村民委员会的意见，并经旗县级人民政府交通运输主管部门同意：（一）因修建铁路、机场、供电、水利、燃气、通信等建设工程需要占用、挖掘村道及其用地或者使村道改线；（二）跨越、穿越村道修建桥梁、渡槽或者架设、埋设管道、电缆等设施；（三）在村道用地范围内架设、埋设管道、电缆等设施；（四）利用村道桥梁、隧道、涵洞铺设电缆等设施；（五）利用跨越村道的设施悬挂非公路标志；（六）在村道建筑控制区内埋设管道、电缆等设施；（七）改造平面交叉道口。
连续编号分项核对·列举事项的分项归属
-/
def check_96b796410faf_34 : Rule :=
  ⟨"进行下列施工活动涉及村道的，建设单位应当事先征求相关苏木乡镇人民政府和嘎查村民委员会的意见，并经旗县级人民政府交通运输主管部门同意：", .candidate, ["因修建铁路、机场、供电、水利、燃气、通信等建设工程需要占用、挖掘村道及其用地或者使村道改线", "跨越、穿越村道修建桥梁、渡槽或者架设、埋设管道、电缆等设施", "在村道用地范围内架设、埋设管道、电缆等设施", "利用村道桥梁、隧道、涵洞铺设电缆等设施", "利用跨越村道的设施悬挂非公路标志", "在村道建筑控制区内埋设管道、电缆等设施", "改造平面交叉道口"]⟩
theorem rule_96b796410faf_34 (e : Evidence) :
    confirmed check_96b796410faf_34 e = true ↔ e.sameCase = true ∧ e.common check_96b796410faf_34.head = .yes ∧
      (∃ s ∈ check_96b796410faf_34.items, matched check_96b796410faf_34 e s = true) ∧
      (requiresAll check_96b796410faf_34.mode = true → ∀ s ∈ check_96b796410faf_34.items, accounted check_96b796410faf_34 e s = true) :=
  confirmed_iff check_96b796410faf_34 e
set_option maxRecDepth 4096 in
example : tests check_96b796410faf_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第九条（节选）　劳动保障行政部门对下列事项实施劳动保障监察：(一)用人单位制定直接涉及劳动者切身利益的规章制度及其执行的情况；(二)用人单位与劳动者订立和解除劳动合同的情况；(三)用人单位签订和履行集体合同的情况；(四)用人单位遵守禁止使用童工规定的情况；(五)用人单位遵守女职工和未成年工特殊劳动保护规定的情况；(六)用人单位遵守工作时间和休息休假规定的情况；(七)用人单位支付劳动报酬和执行最低工资标准的情况；(八)用人单位参加各项社会保险和缴纳社会保险费的情况；(九)劳务派遣单位和用工单位遵守劳务派遣有关规定的情况；(十)职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况；(十一)法律、法规规定的其他劳动保障监察事项。
连续编号分项核对·列举事项的分项归属
-/
def check_84d842b52e57_9 : Rule :=
  ⟨"劳动保障行政部门对下列事项实施劳动保障监察：", .candidate, ["用人单位制定直接涉及劳动者切身利益的规章制度及其执行的情况", "用人单位与劳动者订立和解除劳动合同的情况", "用人单位签订和履行集体合同的情况", "用人单位遵守禁止使用童工规定的情况", "用人单位遵守女职工和未成年工特殊劳动保护规定的情况", "用人单位遵守工作时间和休息休假规定的情况", "用人单位支付劳动报酬和执行最低工资标准的情况", "用人单位参加各项社会保险和缴纳社会保险费的情况", "劳务派遣单位和用工单位遵守劳务派遣有关规定的情况", "职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况", "法律、法规规定的其他劳动保障监察事项"]⟩
theorem rule_84d842b52e57_9 (e : Evidence) :
    confirmed check_84d842b52e57_9 e = true ↔ e.sameCase = true ∧ e.common check_84d842b52e57_9.head = .yes ∧
      (∃ s ∈ check_84d842b52e57_9.items, matched check_84d842b52e57_9 e s = true) ∧
      (requiresAll check_84d842b52e57_9.mode = true → ∀ s ∈ check_84d842b52e57_9.items, accounted check_84d842b52e57_9 e s = true) :=
  confirmed_iff check_84d842b52e57_9 e
set_option maxRecDepth 4096 in
example : tests check_84d842b52e57_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第十条（节选）　自治区按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他应当对鉴定机构和鉴定人实行登记管理的鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0db48b5bed72_10 : Rule :=
  ⟨"自治区按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他应当对鉴定机构和鉴定人实行登记管理的鉴定事项"]⟩
theorem rule_0db48b5bed72_10 (e : Evidence) :
    confirmed check_0db48b5bed72_10 e = true ↔ e.sameCase = true ∧ e.common check_0db48b5bed72_10.head = .yes ∧
      (∃ s ∈ check_0db48b5bed72_10.items, matched check_0db48b5bed72_10 e s = true) ∧
      (requiresAll check_0db48b5bed72_10.mode = true → ∀ s ∈ check_0db48b5bed72_10.items, accounted check_0db48b5bed72_10 e s = true) :=
  confirmed_iff check_0db48b5bed72_10 e
set_option maxRecDepth 4096 in
example : tests check_0db48b5bed72_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十七条（节选）　制定机关未按照书面审查意见或者处理计划修改、废止规范性文件的，备案审查工作机构、相关机构依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_db7642a8880c_37 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改、废止规范性文件的，备案审查工作机构、相关机构依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_db7642a8880c_37 (e : Evidence) :
    confirmed check_db7642a8880c_37 e = true ↔ e.sameCase = true ∧ e.common check_db7642a8880c_37.head = .yes ∧
      (∃ s ∈ check_db7642a8880c_37.items, matched check_db7642a8880c_37 e s = true) ∧
      (requiresAll check_db7642a8880c_37.mode = true → ∀ s ∈ check_db7642a8880c_37.items, accounted check_db7642a8880c_37 e s = true) :=
  confirmed_iff check_db7642a8880c_37 e
set_option maxRecDepth 4096 in
example : tests check_db7642a8880c_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第八条（节选）　房屋征收决定应当包括以下内容：(一)项目名称；(二)房屋征收范围；(三)征收补偿方案；(四)启征日期；(五)行政复议、行政诉讼权利等事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_ffa789dfe62e_8 : Rule :=
  ⟨"房屋征收决定应当包括以下内容：", .duty, ["项目名称", "房屋征收范围", "征收补偿方案", "启征日期", "行政复议、行政诉讼权利等事项"]⟩
theorem rule_ffa789dfe62e_8 (e : Evidence) :
    confirmed check_ffa789dfe62e_8 e = true ↔ e.sameCase = true ∧ e.common check_ffa789dfe62e_8.head = .yes ∧
      (∃ s ∈ check_ffa789dfe62e_8.items, matched check_ffa789dfe62e_8 e s = true) ∧
      (requiresAll check_ffa789dfe62e_8.mode = true → ∀ s ∈ check_ffa789dfe62e_8.items, accounted check_ffa789dfe62e_8 e s = true) :=
  confirmed_iff check_ffa789dfe62e_8 e
set_option maxRecDepth 4096 in
example : tests check_ffa789dfe62e_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十二条（节选）　参保人员的权利：（一）按照规定享受城镇基本医疗保险待遇；（二）查询、核对缴费以及享受待遇情况；（三）参与基本医疗保险监督；（四）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_0900a18a86fb_12 : Rule :=
  ⟨"参保人员的权利：", .candidate, ["按照规定享受城镇基本医疗保险待遇", "查询、核对缴费以及享受待遇情况", "参与基本医疗保险监督", "法律、法规规定的其他权利"]⟩
theorem rule_0900a18a86fb_12 (e : Evidence) :
    confirmed check_0900a18a86fb_12 e = true ↔ e.sameCase = true ∧ e.common check_0900a18a86fb_12.head = .yes ∧
      (∃ s ∈ check_0900a18a86fb_12.items, matched check_0900a18a86fb_12 e s = true) ∧
      (requiresAll check_0900a18a86fb_12.mode = true → ∀ s ∈ check_0900a18a86fb_12.items, accounted check_0900a18a86fb_12 e s = true) :=
  confirmed_iff check_0900a18a86fb_12 e
set_option maxRecDepth 4096 in
example : tests check_0900a18a86fb_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十七条（节选）　参保人员在参保统筹地区以外就医，符合下列情形的，由基本医疗保险统筹基金予以支付：（一）异地居住一年以上的退休人员、常驻异地工作的人员在参保地医疗保险经办机构备案后，可以在居住地、工作地定点医疗机构就医；（二）因当地医疗条件所限、符合国家和自治区分级诊疗制度规定确需异地转诊就医的，在参保地医疗保险经办机构备案后，可以在异地定点医疗机构就医；（三）因短期出差、学习培训、休假探亲期间或者学生寒暑假期间等在异地发生疾病需就地紧急诊治的，可以在当地就医。
连续编号分项核对·列举事项的分项归属
-/
def check_0900a18a86fb_37 : Rule :=
  ⟨"参保人员在参保统筹地区以外就医，符合下列情形的，由基本医疗保险统筹基金予以支付：", .candidate, ["异地居住一年以上的退休人员、常驻异地工作的人员在参保地医疗保险经办机构备案后，可以在居住地、工作地定点医疗机构就医", "因当地医疗条件所限、符合国家和自治区分级诊疗制度规定确需异地转诊就医的，在参保地医疗保险经办机构备案后，可以在异地定点医疗机构就医", "因短期出差、学习培训、休假探亲期间或者学生寒暑假期间等在异地发生疾病需就地紧急诊治的，可以在当地就医"]⟩
theorem rule_0900a18a86fb_37 (e : Evidence) :
    confirmed check_0900a18a86fb_37 e = true ↔ e.sameCase = true ∧ e.common check_0900a18a86fb_37.head = .yes ∧
      (∃ s ∈ check_0900a18a86fb_37.items, matched check_0900a18a86fb_37 e s = true) ∧
      (requiresAll check_0900a18a86fb_37.mode = true → ∀ s ∈ check_0900a18a86fb_37.items, accounted check_0900a18a86fb_37 e s = true) :=
  confirmed_iff check_0900a18a86fb_37 e
set_option maxRecDepth 4096 in
example : tests check_0900a18a86fb_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第四十三条（节选）　旗县级以上人民政府负有安全生产监督管理职责的部门，依法履行下列安全生产监督管理职责：（一）建立安全生产监督管理和行政执法责任制度；（二）对生产经营单位执行国家标准、行业标准、地方标准的情况，落实安全生产管理机构以及人员和按照规定提取和使用安全生产费用的情况进行重点检查；（三）依法对涉及安全生产的事项实施审查批准、行政处罚；（四）依法查处本行业、本领域的安全生产违法行为，对监督检查中发现的生产安全事故隐患，责令立即排除；（五）法律、法规和规章规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_fafc701849f9_43 : Rule :=
  ⟨"旗县级以上人民政府负有安全生产监督管理职责的部门，依法履行下列安全生产监督管理职责：", .role, ["建立安全生产监督管理和行政执法责任制度", "对生产经营单位执行国家标准、行业标准、地方标准的情况，落实安全生产管理机构以及人员和按照规定提取和使用安全生产费用的情况进行重点检查", "依法对涉及安全生产的事项实施审查批准、行政处罚", "依法查处本行业、本领域的安全生产违法行为，对监督检查中发现的生产安全事故隐患，责令立即排除", "法律、法规和规章规定的其他职责"]⟩
theorem rule_fafc701849f9_43 (e : Evidence) :
    confirmed check_fafc701849f9_43 e = true ↔ e.sameCase = true ∧ e.common check_fafc701849f9_43.head = .yes ∧
      (∃ s ∈ check_fafc701849f9_43.items, matched check_fafc701849f9_43 e s = true) ∧
      (requiresAll check_fafc701849f9_43.mode = true → ∀ s ∈ check_fafc701849f9_43.items, accounted check_fafc701849f9_43 e s = true) :=
  confirmed_iff check_fafc701849f9_43 e
set_option maxRecDepth 4096 in
example : tests check_fafc701849f9_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第八条（节选）　农村牧区集体经济组织、嘎查村民委员会或者嘎查村民小组按照规定统一组织发包农村牧区土地时，下列人员有权依法以家庭承包方式承包农村牧区土地：（一）本集体经济组织成员及新生子女；（二）因与本集体经济组织成员有合法的婚姻、收养关系，户口迁入本集体经济组织的；（三）户口迁入本集体经济组织并实际居住，在原居住地未取得承包地，经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表同意的；（四）国家法律、法规规定的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_b4e427d19eb2_8 : Rule :=
  ⟨"农村牧区集体经济组织、嘎查村民委员会或者嘎查村民小组按照规定统一组织发包农村牧区土地时，下列人员有权依法以家庭承包方式承包农村牧区土地：", .candidate, ["本集体经济组织成员及新生子女", "因与本集体经济组织成员有合法的婚姻、收养关系，户口迁入本集体经济组织的", "户口迁入本集体经济组织并实际居住，在原居住地未取得承包地，经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表同意的", "国家法律、法规规定的其他人员"]⟩
theorem rule_b4e427d19eb2_8 (e : Evidence) :
    confirmed check_b4e427d19eb2_8 e = true ↔ e.sameCase = true ∧ e.common check_b4e427d19eb2_8.head = .yes ∧
      (∃ s ∈ check_b4e427d19eb2_8.items, matched check_b4e427d19eb2_8 e s = true) ∧
      (requiresAll check_b4e427d19eb2_8.mode = true → ∀ s ∈ check_b4e427d19eb2_8.items, accounted check_b4e427d19eb2_8 e s = true) :=
  confirmed_iff check_b4e427d19eb2_8 e
set_option maxRecDepth 4096 in
example : tests check_b4e427d19eb2_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十九条（节选）　下列人员的普通话水平，应当分别达到国家规定的等级标准：（一）国家机关工作人员应当达到三级甲等以上；（二）教师资格申请人、学校及其他教育机构的教师应当达到二级乙等以上，其中语文教师、国际中文教育教师应当达到二级甲等以上，使用少数民族语言授课的教师应当达到三级甲等以上，并逐步达到二级乙等以上；（三）广播电台、电视台的播音员、节目主持人和影视话剧演员应当达到一级乙等以上，其中自治区级广播电台、电视台的播音员应当达到一级甲等；（四）公共服务行业的广播员、解说员、话务员、导游等特定岗位人员应当达到二级甲等以上；（五）高等学校、中等职业学校毕业生应当达到三级甲等以上。
连续编号分项核对·列举事项的分项归属
-/
def check_8b478eeaee30_19 : Rule :=
  ⟨"下列人员的普通话水平，应当分别达到国家规定的等级标准：", .candidate, ["国家机关工作人员应当达到三级甲等以上", "教师资格申请人、学校及其他教育机构的教师应当达到二级乙等以上，其中语文教师、国际中文教育教师应当达到二级甲等以上，使用少数民族语言授课的教师应当达到三级甲等以上，并逐步达到二级乙等以上", "广播电台、电视台的播音员、节目主持人和影视话剧演员应当达到一级乙等以上，其中自治区级广播电台、电视台的播音员应当达到一级甲等", "公共服务行业的广播员、解说员、话务员、导游等特定岗位人员应当达到二级甲等以上", "高等学校、中等职业学校毕业生应当达到三级甲等以上"]⟩
theorem rule_8b478eeaee30_19 (e : Evidence) :
    confirmed check_8b478eeaee30_19 e = true ↔ e.sameCase = true ∧ e.common check_8b478eeaee30_19.head = .yes ∧
      (∃ s ∈ check_8b478eeaee30_19.items, matched check_8b478eeaee30_19 e s = true) ∧
      (requiresAll check_8b478eeaee30_19.mode = true → ∀ s ∈ check_8b478eeaee30_19.items, accounted check_8b478eeaee30_19 e s = true) :=
  confirmed_iff check_8b478eeaee30_19 e
set_option maxRecDepth 4096 in
example : tests check_8b478eeaee30_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十二条（节选）　自然资源督察机构对下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家、自治区有关土地管理重大决策落实情况；（五）土地管理法律、法规执行情况；（六）其他土地利用和管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_6e04ed47fe64_62 : Rule :=
  ⟨"自然资源督察机构对下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "国家、自治区有关土地管理重大决策落实情况", "土地管理法律、法规执行情况", "其他土地利用和管理情况"]⟩
theorem rule_6e04ed47fe64_62 (e : Evidence) :
    confirmed check_6e04ed47fe64_62 e = true ↔ e.sameCase = true ∧ e.common check_6e04ed47fe64_62.head = .yes ∧
      (∃ s ∈ check_6e04ed47fe64_62.items, matched check_6e04ed47fe64_62 e s = true) ∧
      (requiresAll check_6e04ed47fe64_62.mode = true → ∀ s ∈ check_6e04ed47fe64_62.items, accounted check_6e04ed47fe64_62 e s = true) :=
  confirmed_iff check_6e04ed47fe64_62 e
set_option maxRecDepth 4096 in
example : tests check_6e04ed47fe64_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第三十九条（节选）　各级人民政府和有关部门应当根据残疾人特殊困难和需求，采取下列措施保障残疾人生活：（一）对符合条件的残疾人，除按照医疗保险规定报销医疗费用外，给予医疗救助；（二）对符合条件的残疾儿童进行康复救助；（三）对参加城乡居民养老保险的重度残疾人，由政府按照标准代缴相关费用；（四）将符合条件的农村牧区残疾人家庭及时纳入农村牧区危房改造政策保障范围，对符合当地公共租赁住房保障条件的城镇困难残疾人家庭，优先配租，或者按照有关规定发放租赁补贴；（五）将符合条件的残疾人依法纳入特困供养、最低生活保障等范围，按照有关规定实施救助；（六）对最低生活保障边缘家庭中的一级、二级重度残疾人和三级智力残疾人、三级精神残疾人，经本人申请，参照“单人户”纳入低保范围；（七）对生活无着的流散残疾人，按照有关规定实施救助；（八）对遭遇突发性、紧迫性、灾难性等困难导致基本生活暂时出现严重困难的残疾人家庭或者个人，按照国家和自治区有关规定给予临时救助；（九）困难残疾人生活补贴和重度残疾人护理补贴按照国家和自治区有关规定执行；（十）法律、法规规定的其他保障措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_19b0aed66228_39 : Rule :=
  ⟨"各级人民政府和有关部门应当根据残疾人特殊困难和需求，采取下列措施保障残疾人生活：", .duty, ["对符合条件的残疾人，除按照医疗保险规定报销医疗费用外，给予医疗救助", "对符合条件的残疾儿童进行康复救助", "对参加城乡居民养老保险的重度残疾人，由政府按照标准代缴相关费用", "将符合条件的农村牧区残疾人家庭及时纳入农村牧区危房改造政策保障范围，对符合当地公共租赁住房保障条件的城镇困难残疾人家庭，优先配租，或者按照有关规定发放租赁补贴", "将符合条件的残疾人依法纳入特困供养、最低生活保障等范围，按照有关规定实施救助", "对最低生活保障边缘家庭中的一级、二级重度残疾人和三级智力残疾人、三级精神残疾人，经本人申请，参照“单人户”纳入低保范围", "对生活无着的流散残疾人，按照有关规定实施救助", "对遭遇突发性、紧迫性、灾难性等困难导致基本生活暂时出现严重困难的残疾人家庭或者个人，按照国家和自治区有关规定给予临时救助", "困难残疾人生活补贴和重度残疾人护理补贴按照国家和自治区有关规定执行", "法律、法规规定的其他保障措施"]⟩
theorem rule_19b0aed66228_39 (e : Evidence) :
    confirmed check_19b0aed66228_39 e = true ↔ e.sameCase = true ∧ e.common check_19b0aed66228_39.head = .yes ∧
      (∃ s ∈ check_19b0aed66228_39.items, matched check_19b0aed66228_39 e s = true) ∧
      (requiresAll check_19b0aed66228_39.mode = true → ∀ s ∈ check_19b0aed66228_39.items, accounted check_19b0aed66228_39 e s = true) :=
  confirmed_iff check_19b0aed66228_39 e
set_option maxRecDepth 4096 in
example : tests check_19b0aed66228_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十三条（节选）　残疾人凭《中华人民共和国残疾人证》享受下列优惠：（一）乘坐火车、长途汽车、飞机等优先购票，优先搭乘，免费携带随身必备的辅助器具；（二）按照有关规定免费乘坐市内公共交通工具；（三）盲人读物邮件免费寄递；（四）免费进入实行政府指导价的旅游景区，鼓励非实行政府指导价的旅游景区为残疾人进入减免门票；（五）在医疗机构就医时，优先挂号，优先就诊；（六）按照有关规定免费或者优惠进入公共文化、体育场所，并可以优先入场。
连续编号分项核对·列举事项的分项归属
-/
def check_19b0aed66228_43 : Rule :=
  ⟨"残疾人凭《中华人民共和国残疾人证》享受下列优惠：", .candidate, ["乘坐火车、长途汽车、飞机等优先购票，优先搭乘，免费携带随身必备的辅助器具", "按照有关规定免费乘坐市内公共交通工具", "盲人读物邮件免费寄递", "免费进入实行政府指导价的旅游景区，鼓励非实行政府指导价的旅游景区为残疾人进入减免门票", "在医疗机构就医时，优先挂号，优先就诊", "按照有关规定免费或者优惠进入公共文化、体育场所，并可以优先入场"]⟩
theorem rule_19b0aed66228_43 (e : Evidence) :
    confirmed check_19b0aed66228_43 e = true ↔ e.sameCase = true ∧ e.common check_19b0aed66228_43.head = .yes ∧
      (∃ s ∈ check_19b0aed66228_43.items, matched check_19b0aed66228_43 e s = true) ∧
      (requiresAll check_19b0aed66228_43.mode = true → ∀ s ∈ check_19b0aed66228_43.items, accounted check_19b0aed66228_43 e s = true) :=
  confirmed_iff check_19b0aed66228_43 e
set_option maxRecDepth 4096 in
example : tests check_19b0aed66228_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第六十八条（节选）　货运机动车违反规定载货，按照下列规定处罚：（一）超过核定载质量百分之三十以内的，处200元罚款；（二）超过核定载质量百分之三十以外百分之五十以内的，处1000元罚款；（三）超过核定载质量百分之五十的，处2000元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_01492ff1935c_68 : Rule :=
  ⟨"货运机动车违反规定载货，按照下列规定处罚：", .candidate, ["超过核定载质量百分之三十以内的，处200元罚款", "超过核定载质量百分之三十以外百分之五十以内的，处1000元罚款", "超过核定载质量百分之五十的，处2000元罚款"]⟩
theorem rule_01492ff1935c_68 (e : Evidence) :
    confirmed check_01492ff1935c_68 e = true ↔ e.sameCase = true ∧ e.common check_01492ff1935c_68.head = .yes ∧
      (∃ s ∈ check_01492ff1935c_68.items, matched check_01492ff1935c_68 e s = true) ∧
      (requiresAll check_01492ff1935c_68.mode = true → ∀ s ∈ check_01492ff1935c_68.items, accounted check_01492ff1935c_68 e s = true) :=
  confirmed_iff check_01492ff1935c_68 e
set_option maxRecDepth 4096 in
example : tests check_01492ff1935c_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第十六条（节选）　工会劳动法律监督的内容包括：（一）职工平等权益保护情况；（二）涉及职工切身利益规章制度的制定、修改及执行情况；（三）集体协商制度建立、执行情况及集体合同签订、履行情况；（四）职工大会或者职工代表大会等保障职工权益的民主管理制度建立及执行情况；（五）劳动合同订立、履行、变更、解除和终止情况；（六）劳动报酬、加班工资、最低工资标准、津贴、福利待遇和养老、医疗、工伤、失业、生育等社会保险的落实情况；（七）工作时间、休息和休假制度落实情况；（八）劳动保护、职业危害防护等劳动安全卫生情况；（九）女职工、未成年工和残疾职工特殊权益保护情况；（十）劳务派遣用工情况和劳务派遣人员合法权益保障情况；（十一）农民工工资支付情况和保障农民工权益有关事项；（十二）职工教育培训及其经费提取和使用情况；（十三）法律法规规定的其他劳动法律监督工作。
连续编号分项核对·列举事项的分项归属
-/
def check_2def0354ec73_16 : Rule :=
  ⟨"工会劳动法律监督的内容包括：", .candidate, ["职工平等权益保护情况", "涉及职工切身利益规章制度的制定、修改及执行情况", "集体协商制度建立、执行情况及集体合同签订、履行情况", "职工大会或者职工代表大会等保障职工权益的民主管理制度建立及执行情况", "劳动合同订立、履行、变更、解除和终止情况", "劳动报酬、加班工资、最低工资标准、津贴、福利待遇和养老、医疗、工伤、失业、生育等社会保险的落实情况", "工作时间、休息和休假制度落实情况", "劳动保护、职业危害防护等劳动安全卫生情况", "女职工、未成年工和残疾职工特殊权益保护情况", "劳务派遣用工情况和劳务派遣人员合法权益保障情况", "农民工工资支付情况和保障农民工权益有关事项", "职工教育培训及其经费提取和使用情况", "法律法规规定的其他劳动法律监督工作"]⟩
theorem rule_2def0354ec73_16 (e : Evidence) :
    confirmed check_2def0354ec73_16 e = true ↔ e.sameCase = true ∧ e.common check_2def0354ec73_16.head = .yes ∧
      (∃ s ∈ check_2def0354ec73_16.items, matched check_2def0354ec73_16 e s = true) ∧
      (requiresAll check_2def0354ec73_16.mode = true → ∀ s ∈ check_2def0354ec73_16.items, accounted check_2def0354ec73_16 e s = true) :=
  confirmed_iff check_2def0354ec73_16 e
set_option maxRecDepth 4096 in
example : tests check_2def0354ec73_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十七条（节选）　文明旅游，遵守下列行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）维护沿途生态环境和环境卫生；（三）爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像；（四）不惊吓、伤害或者违规投喂动物；（五）其他文明旅游的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_65c2a0754ffb_17 : Rule :=
  ⟨"文明旅游，遵守下列行为规范：", .candidate, ["尊重当地风俗习惯、文化传统和宗教信仰", "维护沿途生态环境和环境卫生", "爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像", "不惊吓、伤害或者违规投喂动物", "其他文明旅游的行为规范"]⟩
theorem rule_65c2a0754ffb_17 (e : Evidence) :
    confirmed check_65c2a0754ffb_17 e = true ↔ e.sameCase = true ∧ e.common check_65c2a0754ffb_17.head = .yes ∧
      (∃ s ∈ check_65c2a0754ffb_17.items, matched check_65c2a0754ffb_17 e s = true) ∧
      (requiresAll check_65c2a0754ffb_17.mode = true → ∀ s ∈ check_65c2a0754ffb_17.items, accounted check_65c2a0754ffb_17 e s = true) :=
  confirmed_iff check_65c2a0754ffb_17 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十条（节选）　文明经营，遵守下列行为规范：（一）商场、超市、农贸市场等商品经营者保证商品质量，明码实价，不掺杂、掺假、以假充真、以次充好、计量失准、强制交易；（二）餐饮、住宿等服务提供者按照服务质量标准提供服务，并采取合理的方式提示消费者注意免除或者减轻服务提供者责任的条款；（三）城市公共交通经营者及其从业人员按照核准的线路、站点、班次及首末班车发车时间运营，维护车内秩序，保持车内清洁，制止车内吸烟；安全开关车门，不用车门催促、挤夹乘客；不滞站揽客、越站甩客、站外上下客；（四）出租车等营运车辆驾驶员不拒载、甩客、故意绕道行驶以及利用对讲设备谈论与工作无关事宜；搭乘其他人员征得乘客同意；主动出具相应车费票据，不溢价收费；（五）共享自行车、电动车经营企业监督管理承租人规范使用、停放车辆，维护交通出行秩序；（六）快递、外卖配送等服务企业及其从业人员按照服务管理规约为用户提供迅速、准确、安全、方便的收送服务，不收集、泄露、买卖用户信息；（七）旅游经营者不实施虚假宣传、欺诈宰客等行为，引导游客文明旅游，及时劝阻、制止不文明行为；（八）建筑企业等施工单位应当设置防护等设施，防止灰尘、渣土、污水、噪音等影响环境及周边正常生产生活；（九）其他文明经营的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_65c2a0754ffb_20 : Rule :=
  ⟨"文明经营，遵守下列行为规范：", .candidate, ["商场、超市、农贸市场等商品经营者保证商品质量，明码实价，不掺杂、掺假、以假充真、以次充好、计量失准、强制交易", "餐饮、住宿等服务提供者按照服务质量标准提供服务，并采取合理的方式提示消费者注意免除或者减轻服务提供者责任的条款", "城市公共交通经营者及其从业人员按照核准的线路、站点、班次及首末班车发车时间运营，维护车内秩序，保持车内清洁，制止车内吸烟；安全开关车门，不用车门催促、挤夹乘客；不滞站揽客、越站甩客、站外上下客", "出租车等营运车辆驾驶员不拒载、甩客、故意绕道行驶以及利用对讲设备谈论与工作无关事宜；搭乘其他人员征得乘客同意；主动出具相应车费票据，不溢价收费", "共享自行车、电动车经营企业监督管理承租人规范使用、停放车辆，维护交通出行秩序", "快递、外卖配送等服务企业及其从业人员按照服务管理规约为用户提供迅速、准确、安全、方便的收送服务，不收集、泄露、买卖用户信息", "旅游经营者不实施虚假宣传、欺诈宰客等行为，引导游客文明旅游，及时劝阻、制止不文明行为", "建筑企业等施工单位应当设置防护等设施，防止灰尘、渣土、污水、噪音等影响环境及周边正常生产生活", "其他文明经营的行为规范"]⟩
theorem rule_65c2a0754ffb_20 (e : Evidence) :
    confirmed check_65c2a0754ffb_20 e = true ↔ e.sameCase = true ∧ e.common check_65c2a0754ffb_20.head = .yes ∧
      (∃ s ∈ check_65c2a0754ffb_20.items, matched check_65c2a0754ffb_20 e s = true) ∧
      (requiresAll check_65c2a0754ffb_20.mode = true → ∀ s ∈ check_65c2a0754ffb_20.items, accounted check_65c2a0754ffb_20 e s = true) :=
  confirmed_iff check_65c2a0754ffb_20 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十条（节选）　常务委员会决定代理、决定任免、任免以下国家工作人员：（一）在本级人民代表大会闭会期间，常务委员会主任因健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止；（二）在本级人民代表大会闭会期间，根据常务委员会主任会议提名，决定旗长、县长、市长、区长和监察委员会主任、人民法院院长、人民检察院检察长的代理人选；决定代理检察长，须报上一级人民检察院和人民代表大会常务委员会备案；（三）在本级人民代表大会闭会期间，根据旗长、县长、市长、区长的提名，决定副旗长、副县长、副市长、副区长的个别任免；（四）根据旗长、县长、市长、区长的提名，决定本级人民政府局长、主任、科长的任免。
连续编号分项核对·列举事项的分项归属
-/
def check_af4a7468d5b3_20 : Rule :=
  ⟨"常务委员会决定代理、决定任免、任免以下国家工作人员：", .candidate, ["在本级人民代表大会闭会期间，常务委员会主任因健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止", "在本级人民代表大会闭会期间，根据常务委员会主任会议提名，决定旗长、县长、市长、区长和监察委员会主任、人民法院院长、人民检察院检察长的代理人选；决定代理检察长，须报上一级人民检察院和人民代表大会常务委员会备案", "在本级人民代表大会闭会期间，根据旗长、县长、市长、区长的提名，决定副旗长、副县长、副市长、副区长的个别任免", "根据旗长、县长、市长、区长的提名，决定本级人民政府局长、主任、科长的任免"]⟩
theorem rule_af4a7468d5b3_20 (e : Evidence) :
    confirmed check_af4a7468d5b3_20 e = true ↔ e.sameCase = true ∧ e.common check_af4a7468d5b3_20.head = .yes ∧
      (∃ s ∈ check_af4a7468d5b3_20.items, matched check_af4a7468d5b3_20 e s = true) ∧
      (requiresAll check_af4a7468d5b3_20.mode = true → ∀ s ∈ check_af4a7468d5b3_20.items, accounted check_af4a7468d5b3_20 e s = true) :=
  confirmed_iff check_af4a7468d5b3_20 e
set_option maxRecDepth 4096 in
example : tests check_af4a7468d5b3_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十三条（节选）　常务委员会办公室的主要职责：（一）负责本级人民代表大会会议、常务委员会会议、主任会议和常务委员会召开的其他会议的服务工作；（二）负责起草常务委员会的综合性文件，编印常务委员会刊物；（三）负责常务委员会文书处理、档案资料管理和保密工作；（四）承办常务委员会任免国家工作人员的具体工作；（五）承办常务委员会联系代表、组织代表和常务委员会组成人员视察的服务工作；（六）承办有关的人大代表、人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员的申诉、意见的具体工作；承办人大代表、人民群众的来信来访工作；（七）承办同苏木、乡、民族乡、镇人民代表大会主席的联系工作；（八）负责组织有关的调查研究工作；（九）负责常务委员会机关行政事务工作、接待工作和人事保卫工作；（十）承办常务委员会会议、主任会议交办的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_af4a7468d5b3_43 : Rule :=
  ⟨"常务委员会办公室的主要职责：", .role, ["负责本级人民代表大会会议、常务委员会会议、主任会议和常务委员会召开的其他会议的服务工作", "负责起草常务委员会的综合性文件，编印常务委员会刊物", "负责常务委员会文书处理、档案资料管理和保密工作", "承办常务委员会任免国家工作人员的具体工作", "承办常务委员会联系代表、组织代表和常务委员会组成人员视察的服务工作", "承办有关的人大代表、人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员的申诉、意见的具体工作；承办人大代表、人民群众的来信来访工作", "承办同苏木、乡、民族乡、镇人民代表大会主席的联系工作", "负责组织有关的调查研究工作", "负责常务委员会机关行政事务工作、接待工作和人事保卫工作", "承办常务委员会会议、主任会议交办的其他事项"]⟩
theorem rule_af4a7468d5b3_43 (e : Evidence) :
    confirmed check_af4a7468d5b3_43 e = true ↔ e.sameCase = true ∧ e.common check_af4a7468d5b3_43.head = .yes ∧
      (∃ s ∈ check_af4a7468d5b3_43.items, matched check_af4a7468d5b3_43 e s = true) ∧
      (requiresAll check_af4a7468d5b3_43.mode = true → ∀ s ∈ check_af4a7468d5b3_43.items, accounted check_af4a7468d5b3_43 e s = true) :=
  confirmed_iff check_af4a7468d5b3_43 e
set_option maxRecDepth 4096 in
example : tests check_af4a7468d5b3_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第九条（节选）　市场监督管理部门在依法查处生产、销售假冒伪劣商品行为时，可以行使下列职权：（一）询问、调查涉嫌生产、销售假冒伪劣商品的当事人，要求其提供与涉嫌生产、销售假冒伪劣商品行为有关的材料；（二）查阅、复制与涉嫌生产、销售假冒伪劣商品行为有关的合同、发票、账簿、单据、记录、视听资料、电子数据以及其他有关资料；（三）对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品或者有其他严重质量问题的产品，以及直接用于生产、销售该项产品的原辅材料、包装物、生产工具，予以查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_2593753e4812_9 : Rule :=
  ⟨"市场监督管理部门在依法查处生产、销售假冒伪劣商品行为时，可以行使下列职权：", .candidate, ["询问、调查涉嫌生产、销售假冒伪劣商品的当事人，要求其提供与涉嫌生产、销售假冒伪劣商品行为有关的材料", "查阅、复制与涉嫌生产、销售假冒伪劣商品行为有关的合同、发票、账簿、单据、记录、视听资料、电子数据以及其他有关资料", "对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品或者有其他严重质量问题的产品，以及直接用于生产、销售该项产品的原辅材料、包装物、生产工具，予以查封或者扣押"]⟩
theorem rule_2593753e4812_9 (e : Evidence) :
    confirmed check_2593753e4812_9 e = true ↔ e.sameCase = true ∧ e.common check_2593753e4812_9.head = .yes ∧
      (∃ s ∈ check_2593753e4812_9.items, matched check_2593753e4812_9 e s = true) ∧
      (requiresAll check_2593753e4812_9.mode = true → ∀ s ∈ check_2593753e4812_9.items, accounted check_2593753e4812_9 e s = true) :=
  confirmed_iff check_2593753e4812_9 e
set_option maxRecDepth 4096 in
example : tests check_2593753e4812_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十条（节选）　旗县级以上档案主管部门依照法律、行政法规有关档案管理的规定,可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查:（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位等的档案工作监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_83290b3f8b79_50 : Rule :=
  ⟨"旗县级以上档案主管部门依照法律、行政法规有关档案管理的规定,可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查:", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位等的档案工作监督和指导情况"]⟩
theorem rule_83290b3f8b79_50 (e : Evidence) :
    confirmed check_83290b3f8b79_50 e = true ↔ e.sameCase = true ∧ e.common check_83290b3f8b79_50.head = .yes ∧
      (∃ s ∈ check_83290b3f8b79_50.items, matched check_83290b3f8b79_50 e s = true) ∧
      (requiresAll check_83290b3f8b79_50.mode = true → ∀ s ∈ check_83290b3f8b79_50.items, accounted check_83290b3f8b79_50 e s = true) :=
  confirmed_iff check_83290b3f8b79_50 e
set_option maxRecDepth 4096 in
example : tests check_83290b3f8b79_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十一条（节选）　旗县级以上档案主管部门应当对下列档案进行重点监督管理：（一）具有永久保存价值的档案;（二）重要会议、重要工作、重大活动和重大突发事件的档案;（三）发生机构变动或者撤销、合并等情形的机关、人民团体、国有企业事业单位的档案;（四）其他需要重点监督管理的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_83290b3f8b79_51 : Rule :=
  ⟨"旗县级以上档案主管部门应当对下列档案进行重点监督管理：", .candidate, ["具有永久保存价值的档案", "重要会议、重要工作、重大活动和重大突发事件的档案", "发生机构变动或者撤销、合并等情形的机关、人民团体、国有企业事业单位的档案", "其他需要重点监督管理的档案"]⟩
theorem rule_83290b3f8b79_51 (e : Evidence) :
    confirmed check_83290b3f8b79_51 e = true ↔ e.sameCase = true ∧ e.common check_83290b3f8b79_51.head = .yes ∧
      (∃ s ∈ check_83290b3f8b79_51.items, matched check_83290b3f8b79_51 e s = true) ∧
      (requiresAll check_83290b3f8b79_51.mode = true → ∀ s ∈ check_83290b3f8b79_51.items, accounted check_83290b3f8b79_51 e s = true) :=
  confirmed_iff check_83290b3f8b79_51 e
set_option maxRecDepth 4096 in
example : tests check_83290b3f8b79_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十条（节选）　发生下列森林草原火灾，各级人民政府森林草原防火指挥机构应当立即逐级向自治区人民政府森林草原防火指挥机构报告：（一）重大、特别重大森林草原火灾；（二）造成一人以上死亡或者重伤的森林草原火灾；（三）威胁居民区、重要设施、自然保护区、森林公园、旅游区等的森林草原火灾；（四）国界附近发生的森林草原火灾；（五）发生在与自治区交界地区危险性大的森林草原火灾；（六）发生在未开发原始林区的森林火灾；（七）十二小时尚未扑灭明火的森林草原火灾；（八）需要国家和自治区支援扑救的森林草原火灾；（九）其他需要报告的森林草原火灾。
连续编号分项核对·列举事项的分项归属
-/
def check_462d6246078b_40 : Rule :=
  ⟨"发生下列森林草原火灾，各级人民政府森林草原防火指挥机构应当立即逐级向自治区人民政府森林草原防火指挥机构报告：", .candidate, ["重大、特别重大森林草原火灾", "造成一人以上死亡或者重伤的森林草原火灾", "威胁居民区、重要设施、自然保护区、森林公园、旅游区等的森林草原火灾", "国界附近发生的森林草原火灾", "发生在与自治区交界地区危险性大的森林草原火灾", "发生在未开发原始林区的森林火灾", "十二小时尚未扑灭明火的森林草原火灾", "需要国家和自治区支援扑救的森林草原火灾", "其他需要报告的森林草原火灾"]⟩
theorem rule_462d6246078b_40 (e : Evidence) :
    confirmed check_462d6246078b_40 e = true ↔ e.sameCase = true ∧ e.common check_462d6246078b_40.head = .yes ∧
      (∃ s ∈ check_462d6246078b_40.items, matched check_462d6246078b_40 e s = true) ∧
      (requiresAll check_462d6246078b_40.mode = true → ∀ s ∈ check_462d6246078b_40.items, accounted check_462d6246078b_40 e s = true) :=
  confirmed_iff check_462d6246078b_40 e
set_option maxRecDepth 4096 in
example : tests check_462d6246078b_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十条（节选）　旗县级以上人民政府煤炭管理部门、发展改革等有关部门依法开展监督检查工作，监督检查人员进行监督检查，可以采取以下措施：（一）进入被检查单位的生产经营场所以及其他有关场所进行检查，调阅、收集有关资料；（二）向有关单位或者人员调查了解相关情况；（三）对可能被转移、隐匿或者损毁的文件、资料、账簿、电子设备等予以扣押或者封存；（四）对检查中发现的违法行为，当场予以纠正或者要求限期改正；对依法应当给予行政处罚的行为，依法作出行政处罚决定。
连续编号分项核对·列举事项的分项归属
-/
def check_907ec407a9dd_40 : Rule :=
  ⟨"旗县级以上人民政府煤炭管理部门、发展改革等有关部门依法开展监督检查工作，监督检查人员进行监督检查，可以采取以下措施：", .candidate, ["进入被检查单位的生产经营场所以及其他有关场所进行检查，调阅、收集有关资料", "向有关单位或者人员调查了解相关情况", "对可能被转移、隐匿或者损毁的文件、资料、账簿、电子设备等予以扣押或者封存", "对检查中发现的违法行为，当场予以纠正或者要求限期改正；对依法应当给予行政处罚的行为，依法作出行政处罚决定"]⟩
theorem rule_907ec407a9dd_40 (e : Evidence) :
    confirmed check_907ec407a9dd_40 e = true ↔ e.sameCase = true ∧ e.common check_907ec407a9dd_40.head = .yes ∧
      (∃ s ∈ check_907ec407a9dd_40.items, matched check_907ec407a9dd_40 e s = true) ∧
      (requiresAll check_907ec407a9dd_40.mode = true → ∀ s ∈ check_907ec407a9dd_40.items, accounted check_907ec407a9dd_40 e s = true) :=
  confirmed_iff check_907ec407a9dd_40 e
set_option maxRecDepth 4096 in
example : tests check_907ec407a9dd_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十三条（节选）　依照国家和自治区有关规定，对下列从事科普方面的经营及其他活动实行优惠：（一）科普图书、刊物、影视作品、音像制品、电子出版物的制作、出版、发行；（二）科普设备的生产、制造、销售、进口；（三）科普场所、科普组织开展不以营利为目的的有偿服务所得及门票收入；（四）在公共场所开展科普活动。
连续编号分项核对·列举事项的分项归属
-/
def check_f6e0eb5eba3b_23 : Rule :=
  ⟨"依照国家和自治区有关规定，对下列从事科普方面的经营及其他活动实行优惠：", .candidate, ["科普图书、刊物、影视作品、音像制品、电子出版物的制作、出版、发行", "科普设备的生产、制造、销售、进口", "科普场所、科普组织开展不以营利为目的的有偿服务所得及门票收入", "在公共场所开展科普活动"]⟩
theorem rule_f6e0eb5eba3b_23 (e : Evidence) :
    confirmed check_f6e0eb5eba3b_23 e = true ↔ e.sameCase = true ∧ e.common check_f6e0eb5eba3b_23.head = .yes ∧
      (∃ s ∈ check_f6e0eb5eba3b_23.items, matched check_f6e0eb5eba3b_23 e s = true) ∧
      (requiresAll check_f6e0eb5eba3b_23.mode = true → ∀ s ∈ check_f6e0eb5eba3b_23.items, accounted check_f6e0eb5eba3b_23 e s = true) :=
  confirmed_iff check_f6e0eb5eba3b_23 e
set_option maxRecDepth 4096 in
example : tests check_f6e0eb5eba3b_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十六条（节选）　各级人民政府统计机构，各主管部门，对在统计工作中有下列表现之一的单位或者个人，给予表彰或者奖励：（一）通过统计工作，为各级领导和社会各界提供优质服务成绩突出的；（二）在完成规定的统计调查任务中，能够保证统计资料的准确性、及时性和全面性，并在推广运用现代信息技术方面做出显著成绩的；（三）在宣传、贯彻统计法律、法规及改革管理体制、完善制度方面成绩突出的；（四）依法维护国家和人民的利益，同违反统计法律、法规作斗争表现突出的；（五）统计检查机构和统计检查人员在统计检查工作上成绩显著的。
连续编号分项核对·择一事由的触发
-/
def check_1ff5b670963e_26 : Rule :=
  ⟨"各级人民政府统计机构，各主管部门，对在统计工作中有下列表现之一的单位或者个人，给予表彰或者奖励：", .reason, ["通过统计工作，为各级领导和社会各界提供优质服务成绩突出的", "在完成规定的统计调查任务中，能够保证统计资料的准确性、及时性和全面性，并在推广运用现代信息技术方面做出显著成绩的", "在宣传、贯彻统计法律、法规及改革管理体制、完善制度方面成绩突出的", "依法维护国家和人民的利益，同违反统计法律、法规作斗争表现突出的", "统计检查机构和统计检查人员在统计检查工作上成绩显著的"]⟩
theorem rule_1ff5b670963e_26 (e : Evidence) :
    confirmed check_1ff5b670963e_26 e = true ↔ e.sameCase = true ∧ e.common check_1ff5b670963e_26.head = .yes ∧
      (∃ s ∈ check_1ff5b670963e_26.items, matched check_1ff5b670963e_26 e s = true) ∧
      (requiresAll check_1ff5b670963e_26.mode = true → ∀ s ∈ check_1ff5b670963e_26.items, accounted check_1ff5b670963e_26 e s = true) :=
  confirmed_iff check_1ff5b670963e_26 e
set_option maxRecDepth 4096 in
example : tests check_1ff5b670963e_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第二十四条（节选）　老年人享受下列优惠待遇：（一）免费乘坐城区公共交通工具或者领取交通补贴；（二）免费进入文化馆、博物馆、科技馆、纪念馆、美术馆、图书馆、体育场馆等公共文体场所；（三）免费进入依托公共资源建设、实施政府定价或者政府指导价管理的景区、景点，其他旅游景区、景点应当对老年人实行优惠票价；（四）65周岁以上的老年人每年免费体检一次；（五）在医疗机构优先挂号、就诊、住院等；（六）优先办理金融、供电、供水、供气、供热、邮政、电信、有线电视等业务；（七）其他优惠待遇事项。
连续编号分项核对·列举事项的分项归属
-/
def check_bbafc62abd6b_24 : Rule :=
  ⟨"老年人享受下列优惠待遇：", .candidate, ["免费乘坐城区公共交通工具或者领取交通补贴", "免费进入文化馆、博物馆、科技馆、纪念馆、美术馆、图书馆、体育场馆等公共文体场所", "免费进入依托公共资源建设、实施政府定价或者政府指导价管理的景区、景点，其他旅游景区、景点应当对老年人实行优惠票价", "65周岁以上的老年人每年免费体检一次", "在医疗机构优先挂号、就诊、住院等", "优先办理金融、供电、供水、供气、供热、邮政、电信、有线电视等业务", "其他优惠待遇事项"]⟩
theorem rule_bbafc62abd6b_24 (e : Evidence) :
    confirmed check_bbafc62abd6b_24 e = true ↔ e.sameCase = true ∧ e.common check_bbafc62abd6b_24.head = .yes ∧
      (∃ s ∈ check_bbafc62abd6b_24.items, matched check_bbafc62abd6b_24 e s = true) ∧
      (requiresAll check_bbafc62abd6b_24.mode = true → ∀ s ∈ check_bbafc62abd6b_24.items, accounted check_bbafc62abd6b_24 e s = true) :=
  confirmed_iff check_bbafc62abd6b_24 e
set_option maxRecDepth 4096 in
example : tests check_bbafc62abd6b_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第三十九条（节选）　本条例所称行政执法，是指自治区各级人民政府及其工作部门实施法律、法规、规章而作出的下列行政行为：（一）制定本行政区域内规范性文件的抽象行政行为；（二）作出行政许可、行政处罚、行政强制、行政给付、行政征收、行政确认等影响公民、法人和其他组织权利和义务的具体行政行为。
连续编号分项核对·列举事项的分项归属
-/
def check_b978bc9677f3_39 : Rule :=
  ⟨"本条例所称行政执法，是指自治区各级人民政府及其工作部门实施法律、法规、规章而作出的下列行政行为：", .candidate, ["制定本行政区域内规范性文件的抽象行政行为", "作出行政许可、行政处罚、行政强制、行政给付、行政征收、行政确认等影响公民、法人和其他组织权利和义务的具体行政行为"]⟩
theorem rule_b978bc9677f3_39 (e : Evidence) :
    confirmed check_b978bc9677f3_39 e = true ↔ e.sameCase = true ∧ e.common check_b978bc9677f3_39.head = .yes ∧
      (∃ s ∈ check_b978bc9677f3_39.items, matched check_b978bc9677f3_39 e s = true) ∧
      (requiresAll check_b978bc9677f3_39.mode = true → ∀ s ∈ check_b978bc9677f3_39.items, accounted check_b978bc9677f3_39 e s = true) :=
  confirmed_iff check_b978bc9677f3_39 e
set_option maxRecDepth 4096 in
example : tests check_b978bc9677f3_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十五条（节选）　见义勇为人员的医疗费、丧葬费和应当支付的其他费用按照以下顺序解决：（一）由加害行为人承担；（二）由受益单位、个人支付；（三）由见义勇为人员所在单位支付或者暂付；（四）由行为发生地的见义勇为基金组织从见义勇为基金中支付。
连续编号分项核对·列举事项的分项归属
-/
def check_3e34661575be_15 : Rule :=
  ⟨"见义勇为人员的医疗费、丧葬费和应当支付的其他费用按照以下顺序解决：", .candidate, ["由加害行为人承担", "由受益单位、个人支付", "由见义勇为人员所在单位支付或者暂付", "由行为发生地的见义勇为基金组织从见义勇为基金中支付"]⟩
theorem rule_3e34661575be_15 (e : Evidence) :
    confirmed check_3e34661575be_15 e = true ↔ e.sameCase = true ∧ e.common check_3e34661575be_15.head = .yes ∧
      (∃ s ∈ check_3e34661575be_15.items, matched check_3e34661575be_15 e s = true) ∧
      (requiresAll check_3e34661575be_15.mode = true → ∀ s ∈ check_3e34661575be_15.items, accounted check_3e34661575be_15 e s = true) :=
  confirmed_iff check_3e34661575be_15 e
set_option maxRecDepth 4096 in
example : tests check_3e34661575be_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第六条（节选）　凡从事下列活动必须使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编制播放广播、电视节目；（三）发表报告、学术论文；（四）制作、发布广告；（五）出版发行图书、报刊及音像制品；（六）印制票据、票证、账册；（七）制定标准、检定规程、技术规范、产品使用说明书；（八）出具检测、检验数据；（九）生产、销售商品，标注商品标识；（十）国家规定必须使用计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_67c8054eef66_6 : Rule :=
  ⟨"凡从事下列活动必须使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编制播放广播、电视节目", "发表报告、学术论文", "制作、发布广告", "出版发行图书、报刊及音像制品", "印制票据、票证、账册", "制定标准、检定规程、技术规范、产品使用说明书", "出具检测、检验数据", "生产、销售商品，标注商品标识", "国家规定必须使用计量单位的其他活动"]⟩
theorem rule_67c8054eef66_6 (e : Evidence) :
    confirmed check_67c8054eef66_6 e = true ↔ e.sameCase = true ∧ e.common check_67c8054eef66_6.head = .yes ∧
      (∃ s ∈ check_67c8054eef66_6.items, matched check_67c8054eef66_6 e s = true) ∧
      (requiresAll check_67c8054eef66_6.mode = true → ∀ s ∈ check_67c8054eef66_6.items, accounted check_67c8054eef66_6 e s = true) :=
  confirmed_iff check_67c8054eef66_6 e
set_option maxRecDepth 4096 in
example : tests check_67c8054eef66_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四十四条（节选）　各级人民政府及有关部门违反本条例规定，有下列行为之一的，由旗县级以上人民代表大会常务委员会、苏木乡级人民代表大会主席团责令限期改正：（一）未按照规定编制和提交预算草案、预算执行报告、预算调整方案、决算草案及部门预算、决算草案和有关材料的；（二）未按照规定将预算执行中制定出台的新的支出政策提前向本级人民代表大会常务委员会征求意见的；（三）未按照要求研究处理对预算草案、预算调整方案、决算草案的初步审查或者研究意见，或者未按照要求及时反馈研究处理情况的；（四）未按照规定将重要绩效目标、绩效评价结果与预算决算草案同步报送本级人民代表大会或者常务委员会审查的；（五）未按照规定报告政府债务管理情况的；（六）未按照规定将债券资金或者采取政府与社会资本合作方式安排的重大投资项目提请本级人民代表大会常务委员会审查批准的；（七）未按照要求研究处理对预算执行情况报告、审计工作报告、审计查出问题整改情况的报告的审议意见，或者未按照要求及时报告研究处理情况的；（八）其他违反预算审查监督规定的行为。
连续编号分项核对·择一事由的触发
-/
def check_2d1d29bf5950_44 : Rule :=
  ⟨"各级人民政府及有关部门违反本条例规定，有下列行为之一的，由旗县级以上人民代表大会常务委员会、苏木乡级人民代表大会主席团责令限期改正：", .reason, ["未按照规定编制和提交预算草案、预算执行报告、预算调整方案、决算草案及部门预算、决算草案和有关材料的", "未按照规定将预算执行中制定出台的新的支出政策提前向本级人民代表大会常务委员会征求意见的", "未按照要求研究处理对预算草案、预算调整方案、决算草案的初步审查或者研究意见，或者未按照要求及时反馈研究处理情况的", "未按照规定将重要绩效目标、绩效评价结果与预算决算草案同步报送本级人民代表大会或者常务委员会审查的", "未按照规定报告政府债务管理情况的", "未按照规定将债券资金或者采取政府与社会资本合作方式安排的重大投资项目提请本级人民代表大会常务委员会审查批准的", "未按照要求研究处理对预算执行情况报告、审计工作报告、审计查出问题整改情况的报告的审议意见，或者未按照要求及时报告研究处理情况的", "其他违反预算审查监督规定的行为"]⟩
theorem rule_2d1d29bf5950_44 (e : Evidence) :
    confirmed check_2d1d29bf5950_44 e = true ↔ e.sameCase = true ∧ e.common check_2d1d29bf5950_44.head = .yes ∧
      (∃ s ∈ check_2d1d29bf5950_44.items, matched check_2d1d29bf5950_44 e s = true) ∧
      (requiresAll check_2d1d29bf5950_44.mode = true → ∀ s ∈ check_2d1d29bf5950_44.items, accounted check_2d1d29bf5950_44 e s = true) :=
  confirmed_iff check_2d1d29bf5950_44 e
set_option maxRecDepth 4096 in
example : tests check_2d1d29bf5950_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二条（节选）　本条例所称窃电行为是指下列以非法占用电能为目的，不计或者少计电量的用电行为：(一)在供电企业的供电设施或者其他电力用户的用电设施上擅自接线的；(二)绕越法定的用电计量装置的；(三)伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印的；(四)故意损坏法定的用电计量装置的；(五)故意使法定的用电计量装置计量不准或者失效的；(六)安装窃电装置的；(七)采用其他方法窃用电能的。
连续编号分项核对·列举事项的分项归属
-/
def check_e2c2f9f0e4c1_2 : Rule :=
  ⟨"本条例所称窃电行为是指下列以非法占用电能为目的，不计或者少计电量的用电行为：", .candidate, ["在供电企业的供电设施或者其他电力用户的用电设施上擅自接线的", "绕越法定的用电计量装置的", "伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印的", "故意损坏法定的用电计量装置的", "故意使法定的用电计量装置计量不准或者失效的", "安装窃电装置的", "采用其他方法窃用电能的"]⟩
theorem rule_e2c2f9f0e4c1_2 (e : Evidence) :
    confirmed check_e2c2f9f0e4c1_2 e = true ↔ e.sameCase = true ∧ e.common check_e2c2f9f0e4c1_2.head = .yes ∧
      (∃ s ∈ check_e2c2f9f0e4c1_2.items, matched check_e2c2f9f0e4c1_2 e s = true) ∧
      (requiresAll check_e2c2f9f0e4c1_2.mode = true → ∀ s ∈ check_e2c2f9f0e4c1_2.items, accounted check_e2c2f9f0e4c1_2 e s = true) :=
  confirmed_iff check_e2c2f9f0e4c1_2 e
set_option maxRecDepth 4096 in
example : tests check_e2c2f9f0e4c1_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
