import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十六条（节选）　乡镇人民代表大会会议期间，由主席团负责做好下列工作：（一）主持代表大会会议；（二）决定大会会议日程；（三）向大会报告主席团的工作；（四）决定代表提出议案的截止时间；（五）通过议案处理意见的报告；（六）通过乡镇预算、决算审查结果的报告；（七）决定质询案、罢免案的处理；（八）向大会会议提出民生实事项目草案；（九）向大会会议提出各项决议、决定草案；（十）提出大会会议选举办法草案；（十一）依法确定乡镇人民代表大会主席、副主席和乡长、副乡长，镇长、副镇长的正式候选人名单；（十二）组织选举和宪法宣誓；（十三）依法确定代表资格审查委员会组成人员或者需要补充的人员名单草案；（十四）发布公告；（十五）其他应当由主席团处理的事项。
按项核对列明工作
-/
def check_adb3eff7335a_16 : Rule :=
  ⟨"乡镇人民代表大会会议期间，由主席团负责做好下列工作：", .task, ["主持代表大会会议", "决定大会会议日程", "向大会报告主席团的工作", "决定代表提出议案的截止时间", "通过议案处理意见的报告", "通过乡镇预算、决算审查结果的报告", "决定质询案、罢免案的处理", "向大会会议提出民生实事项目草案", "向大会会议提出各项决议、决定草案", "提出大会会议选举办法草案", "依法确定乡镇人民代表大会主席、副主席和乡长、副乡长，镇长、副镇长的正式候选人名单", "组织选举和宪法宣誓", "依法确定代表资格审查委员会组成人员或者需要补充的人员名单草案", "发布公告", "其他应当由主席团处理的事项"]⟩
theorem rule_adb3eff7335a_16 (i : Nat) (e : Evidence) :
    review check_adb3eff7335a_16 i e = positive check_adb3eff7335a_16.mode ↔
    e.scope check_adb3eff7335a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_adb3eff7335a_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_adb3eff7335a_16 i e
example : tests check_adb3eff7335a_16 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十三条（节选）　人事行政部门应当根据经济和社会发展需要以及人才中介服务机构自身的条件，批准其开展下列一项或者多项业务:（一）人才供求信息的收集、整理、储存、发布和咨询服务;（二）人才信息网络服务;（三）人才求职登记、推荐;（四）人才招聘、寻聘、租赁、转让;（五）人才培训;（六）人才测评;（七）人才中介服务许可证载明的其他业务。
按项核对办理要求
-/
def check_e0cc60f4ad96_13 : Rule :=
  ⟨"人事行政部门应当根据经济和社会发展需要以及人才中介服务机构自身的条件，批准其开展下列一项或者多项业务:", .duty, ["人才供求信息的收集、整理、储存、发布和咨询服务", "人才信息网络服务", "人才求职登记、推荐", "人才招聘、寻聘、租赁、转让", "人才培训", "人才测评", "人才中介服务许可证载明的其他业务"]⟩
theorem rule_e0cc60f4ad96_13 (i : Nat) (e : Evidence) :
    review check_e0cc60f4ad96_13 i e = positive check_e0cc60f4ad96_13.mode ↔
    e.scope check_e0cc60f4ad96_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0cc60f4ad96_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0cc60f4ad96_13 i e
example : tests check_e0cc60f4ad96_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第四条（节选）　省人民代表大会讨论、决定下列重大事项：（一）保证宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定执行的重大措施；（二）关系本省民主法治建设的重大问题；（三）国民经济和社会发展的中长期规划；（四）国民经济和社会发展计划、财政预算及其执行中的重大问题；（五）关系本省全局的教育、科学、文化、卫生等事业发展的特别重大的改革措施；（六）关系本省环境和资源保护、民政、民族等方面的重大问题；（七）依法需要由省人民代表大会讨论、决定的其他事项。
按项核对审议与决定事项
-/
def check_d67a9f2765f5_4 : Rule :=
  ⟨"省人民代表大会讨论、决定下列重大事项：", .agenda, ["保证宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定执行的重大措施", "关系本省民主法治建设的重大问题", "国民经济和社会发展的中长期规划", "国民经济和社会发展计划、财政预算及其执行中的重大问题", "关系本省全局的教育、科学、文化、卫生等事业发展的特别重大的改革措施", "关系本省环境和资源保护、民政、民族等方面的重大问题", "依法需要由省人民代表大会讨论、决定的其他事项"]⟩
theorem rule_d67a9f2765f5_4 (i : Nat) (e : Evidence) :
    review check_d67a9f2765f5_4 i e = positive check_d67a9f2765f5_4.mode ↔
    e.scope check_d67a9f2765f5_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d67a9f2765f5_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d67a9f2765f5_4 i e
example : tests check_d67a9f2765f5_4 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第五条（节选）　常务委员会讨论、决定下列重大事项：（一）保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定以及本省地方性法规执行的重大措施以及民主法治建设中的重大问题；（二）国民经济和社会发展中长期规划的调整方案；（三）根据省人民政府的建议，决定本省年度国民经济和社会发展计划、财政预算的部分调整；（四）省本级财政决算；（五）关系本省教育、科学、文化、卫生等事业发展的重大改革措施；（六）贯彻计划生育、保护环境、节约资源等基本国策方面的重大措施；（七）关系本省民政、民族、宗教、侨务等方面的重大问题；（八）关系本省社会保障制度方面的重大问题；（九）授予地方荣誉称号；（十）省人民代表大会交由常务委员会讨论、决定的事项；（十一）依法需要由常务委员会讨论、决定的其他事项。
按项核对审议与决定事项
-/
def check_d67a9f2765f5_5 : Rule :=
  ⟨"常务委员会讨论、决定下列重大事项：", .agenda, ["保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定以及本省地方性法规执行的重大措施以及民主法治建设中的重大问题", "国民经济和社会发展中长期规划的调整方案", "根据省人民政府的建议，决定本省年度国民经济和社会发展计划、财政预算的部分调整", "省本级财政决算", "关系本省教育、科学、文化、卫生等事业发展的重大改革措施", "贯彻计划生育、保护环境、节约资源等基本国策方面的重大措施", "关系本省民政、民族、宗教、侨务等方面的重大问题", "关系本省社会保障制度方面的重大问题", "授予地方荣誉称号", "省人民代表大会交由常务委员会讨论、决定的事项", "依法需要由常务委员会讨论、决定的其他事项"]⟩
theorem rule_d67a9f2765f5_5 (i : Nat) (e : Evidence) :
    review check_d67a9f2765f5_5 i e = positive check_d67a9f2765f5_5.mode ↔
    e.scope check_d67a9f2765f5_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d67a9f2765f5_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d67a9f2765f5_5 i e
example : tests check_d67a9f2765f5_5 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十三条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）关于决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于年度环境状况和环境保护目标完成情况的报告；（四）关于国有资产管理情况的报告；（五）关于地方政府债务管理情况的报告；（六）关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告；（七）关于省人民代表大会代表建议、批评和意见办理情况的报告；（八）关于备案审查工作情况的报告；（九）其他需要定期听取的报告。
按项核对审议与决定事项
-/
def check_b7c33371cae0_33 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "关于决算报告、审计工作报告、审计查出问题整改情况的报告", "关于年度环境状况和环境保护目标完成情况的报告", "关于国有资产管理情况的报告", "关于地方政府债务管理情况的报告", "关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告", "关于省人民代表大会代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他需要定期听取的报告"]⟩
theorem rule_b7c33371cae0_33 (i : Nat) (e : Evidence) :
    review check_b7c33371cae0_33 i e = positive check_b7c33371cae0_33.mode ↔
    e.scope check_b7c33371cae0_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7c33371cae0_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b7c33371cae0_33 i e
example : tests check_b7c33371cae0_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十六条（节选）　主席团第一次会议由常务委员会主任或者本次会议的秘书长召集并主持，推选常务主席若干人，推选若干主席团成员分别担任每次全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）代表提出议案的截止时间；（四）需要由主席团第一次会议决定的其他事项。
按项核对审议与决定事项
-/
def check_0e2a86c0d302_16 : Rule :=
  ⟨"主席团第一次会议由常务委员会主任或者本次会议的秘书长召集并主持，推选常务主席若干人，推选若干主席团成员分别担任每次全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "代表提出议案的截止时间", "需要由主席团第一次会议决定的其他事项"]⟩
theorem rule_0e2a86c0d302_16 (i : Nat) (e : Evidence) :
    review check_0e2a86c0d302_16 i e = positive check_0e2a86c0d302_16.mode ↔
    e.scope check_0e2a86c0d302_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e2a86c0d302_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e2a86c0d302_16 i e
example : tests check_0e2a86c0d302_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十八条（节选）　协商确定工资水平应当参考下列因素：（一）地区、行业、企业的人工成本水平和职工工资水平；（二）企业劳动生产率、经济效益和上年度职工工资总额；（三）省人民政府发布的企业工资指导线和当地人民政府发布的劳动力市场工资指导价位；（四）当地城市居民消费价格指数；（五）当地劳动力市场供求状况；（六）其他与工资集体协商有关的因素。
按项核对办理要求
-/
def check_fa111cf5f5b2_18 : Rule :=
  ⟨"协商确定工资水平应当参考下列因素：", .duty, ["地区、行业、企业的人工成本水平和职工工资水平", "企业劳动生产率、经济效益和上年度职工工资总额", "省人民政府发布的企业工资指导线和当地人民政府发布的劳动力市场工资指导价位", "当地城市居民消费价格指数", "当地劳动力市场供求状况", "其他与工资集体协商有关的因素"]⟩
theorem rule_fa111cf5f5b2_18 (i : Nat) (e : Evidence) :
    review check_fa111cf5f5b2_18 i e = positive check_fa111cf5f5b2_18.mode ↔
    e.scope check_fa111cf5f5b2_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa111cf5f5b2_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa111cf5f5b2_18 i e
example : tests check_fa111cf5f5b2_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十五条（节选）　专门委员会（小组）应当做好下列工作:（一）审议提请职工（代表）大会的有关议案;（二）在职工（代表）大会闭会期间，根据大会的授权，审定属于本委员会（小组）职责范围内需要临时决定的事项，并将审定事项报告下一次职工（代表）大会，由大会予以确认;（三）检查、督促企业有关部门执行职工（代表）大会的决议、决定，处理职工提案，并将有关情况报告下一次职工（代表）大会;（四）办理职工（代表）大会交办的其他事项。
按项核对列明工作
-/
def check_eae9ad3893a9_25 : Rule :=
  ⟨"专门委员会（小组）应当做好下列工作:", .task, ["审议提请职工（代表）大会的有关议案", "在职工（代表）大会闭会期间，根据大会的授权，审定属于本委员会（小组）职责范围内需要临时决定的事项，并将审定事项报告下一次职工（代表）大会，由大会予以确认", "检查、督促企业有关部门执行职工（代表）大会的决议、决定，处理职工提案，并将有关情况报告下一次职工（代表）大会", "办理职工（代表）大会交办的其他事项"]⟩
theorem rule_eae9ad3893a9_25 (i : Nat) (e : Evidence) :
    review check_eae9ad3893a9_25 i e = positive check_eae9ad3893a9_25.mode ↔
    e.scope check_eae9ad3893a9_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eae9ad3893a9_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eae9ad3893a9_25 i e
example : tests check_eae9ad3893a9_25 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十八条（节选）　职工（代表）大会工作机构应当履行下列主要职责:（一）宣传有关企业民主管理的法律、法规和政策，增强职工参与企业民主管理的意识;（二）负责职工（代表）大会的筹备工作，组织选举职工代表，提出职工（代表）大会的议程和日程建议，征集职工提案;（三）提出职工（代表）大会主席团、专门委员会（小组）组成人员的名单草案;（四）在职工（代表）大会闭会期间，检查、监督大会决议、决定的执行情况;（五）提名职工董事、职工监事和职工协商代表候选人;（六）组织专门委员会（小组）和职工代表开展巡视、检查、调查研究、质询等活动;（七）组织开展职工代表的培训、述职和评议工作;（八）受理职工代表的申诉和建议，维护职工代表的合法权益。
按项核对明列职责
-/
def check_eae9ad3893a9_28 : Rule :=
  ⟨"职工（代表）大会工作机构应当履行下列主要职责:", .role, ["宣传有关企业民主管理的法律、法规和政策，增强职工参与企业民主管理的意识", "负责职工（代表）大会的筹备工作，组织选举职工代表，提出职工（代表）大会的议程和日程建议，征集职工提案", "提出职工（代表）大会主席团、专门委员会（小组）组成人员的名单草案", "在职工（代表）大会闭会期间，检查、监督大会决议、决定的执行情况", "提名职工董事、职工监事和职工协商代表候选人", "组织专门委员会（小组）和职工代表开展巡视、检查、调查研究、质询等活动", "组织开展职工代表的培训、述职和评议工作", "受理职工代表的申诉和建议，维护职工代表的合法权益"]⟩
theorem rule_eae9ad3893a9_28 (i : Nat) (e : Evidence) :
    review check_eae9ad3893a9_28 i e = positive check_eae9ad3893a9_28.mode ↔
    e.scope check_eae9ad3893a9_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eae9ad3893a9_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eae9ad3893a9_28 i e
example : tests check_eae9ad3893a9_28 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十条（节选）　国有企业和国有控股企业、集体所有制企业实行企务公开，除公开本条例第七条、第八条规定的内容外，还应当公开下列内容:（一）企业投资和生产经营重大决策方案、业务招待费的使用等事项;（二）企业担保，大额资金使用，工程建设项目的招标和投标，大宗物资采购供应、产品销售和盈亏情况，承包、租赁合同的执行，企业内部经济责任制的落实等生产经营管理事项;（三）劳动法律、法规的执行，职工招聘，职工提薪晋级、专业技术职务的评聘，评选劳动模范和优秀职工的条件、名额和结果，企业公积金、公益金的使用方案，职工培训经费的使用等涉及职工切身利益的事项;（四）企业中层领导人员、重要岗位人员的选聘和任用，企业领导人员出国出境费用的支出、工资（年薪）、奖金、补贴、住房、用车、通讯工具的使用等与企业领导班子建设和廉政建设相关的事项。
按项核对办理要求
-/
def check_eae9ad3893a9_30 : Rule :=
  ⟨"国有企业和国有控股企业、集体所有制企业实行企务公开，除公开本条例第七条、第八条规定的内容外，还应当公开下列内容:", .duty, ["企业投资和生产经营重大决策方案、业务招待费的使用等事项", "企业担保，大额资金使用，工程建设项目的招标和投标，大宗物资采购供应、产品销售和盈亏情况，承包、租赁合同的执行，企业内部经济责任制的落实等生产经营管理事项", "劳动法律、法规的执行，职工招聘，职工提薪晋级、专业技术职务的评聘，评选劳动模范和优秀职工的条件、名额和结果，企业公积金、公益金的使用方案，职工培训经费的使用等涉及职工切身利益的事项", "企业中层领导人员、重要岗位人员的选聘和任用，企业领导人员出国出境费用的支出、工资（年薪）、奖金、补贴、住房、用车、通讯工具的使用等与企业领导班子建设和廉政建设相关的事项"]⟩
theorem rule_eae9ad3893a9_30 (i : Nat) (e : Evidence) :
    review check_eae9ad3893a9_30 i e = positive check_eae9ad3893a9_30.mode ↔
    e.scope check_eae9ad3893a9_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eae9ad3893a9_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eae9ad3893a9_30 i e
example : tests check_eae9ad3893a9_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十六条（节选）　车辆运载不可解体物品，车货总体外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准，确需在公路、公路桥梁、公路隧道行驶的，承运人应当向公路管理机构申请公路超限运输许可，并提供下列材料:（一）超限运输车辆行驶公路申请书;（二）货物名称、重量、外廓尺寸以及必要的总体轮廓图;（三）运输车辆的厂牌型号、自载质量、轴载质量、轴距、轮数、轮胎单位压力、载货时总的外廓尺寸等有关资料;（四）货物运输的起讫点、拟经过的路线和运输时间;（五）车辆行驶证原件及复印件。
按项核对办理要求
-/
def check_42190a381f1e_36 : Rule :=
  ⟨"车辆运载不可解体物品，车货总体外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准，确需在公路、公路桥梁、公路隧道行驶的，承运人应当向公路管理机构申请公路超限运输许可，并提供下列材料:", .duty, ["超限运输车辆行驶公路申请书", "货物名称、重量、外廓尺寸以及必要的总体轮廓图", "运输车辆的厂牌型号、自载质量、轴载质量、轴距、轮数、轮胎单位压力、载货时总的外廓尺寸等有关资料", "货物运输的起讫点、拟经过的路线和运输时间", "车辆行驶证原件及复印件"]⟩
theorem rule_42190a381f1e_36 (i : Nat) (e : Evidence) :
    review check_42190a381f1e_36 i e = positive check_42190a381f1e_36.mode ↔
    e.scope check_42190a381f1e_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_42190a381f1e_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_42190a381f1e_36 i e
example : tests check_42190a381f1e_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十三条（节选）　收费公路经营者应当建立健全公路经营管理制度，并遵守下列规定:（一）按照国家和省规定的标准和方式收取车辆通行费，出具符合规定的票据;（二）设置规范的公示牌;（三）提示路况、通行和预警信息;（四）设置、开通与交通量相适应的收费道口;（五）履行公路的养护义务;（六）接受行业管理，报送相关资料;（七）法律、法规的其他规定。
按项核对办理要求
-/
def check_42190a381f1e_43 : Rule :=
  ⟨"收费公路经营者应当建立健全公路经营管理制度，并遵守下列规定:", .duty, ["按照国家和省规定的标准和方式收取车辆通行费，出具符合规定的票据", "设置规范的公示牌", "提示路况、通行和预警信息", "设置、开通与交通量相适应的收费道口", "履行公路的养护义务", "接受行业管理，报送相关资料", "法律、法规的其他规定"]⟩
theorem rule_42190a381f1e_43 (i : Nat) (e : Evidence) :
    review check_42190a381f1e_43 i e = positive check_42190a381f1e_43.mode ↔
    e.scope check_42190a381f1e_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_42190a381f1e_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_42190a381f1e_43 i e
example : tests check_42190a381f1e_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第九条（节选）　省人民政府农业农村主管部门应当对下列农作物种质资源予以重点保护：（一）列入国家和省重点保护野生植物名录的农作物种质资源；（二）珍稀、濒危和本省特有的农作物天然种质资源；（三）具有特色优势或者特殊价值的农作物种质资源；（四）其他需要保护的农作物种质资源。
按项核对办理要求
-/
def check_9b896986ddf7_9 : Rule :=
  ⟨"省人民政府农业农村主管部门应当对下列农作物种质资源予以重点保护：", .duty, ["列入国家和省重点保护野生植物名录的农作物种质资源", "珍稀、濒危和本省特有的农作物天然种质资源", "具有特色优势或者特殊价值的农作物种质资源", "其他需要保护的农作物种质资源"]⟩
theorem rule_9b896986ddf7_9 (i : Nat) (e : Evidence) :
    review check_9b896986ddf7_9 i e = positive check_9b896986ddf7_9.mode ↔
    e.scope check_9b896986ddf7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b896986ddf7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b896986ddf7_9 i e
example : tests check_9b896986ddf7_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十六条（节选）　县级以上农业农村主管部门，应当为农民专业合作社提供以下指导、扶持和服务:（一）制定指导、扶持农民专业合作社发展的具体政策;（二）提供有关政策咨询和市场、技术等相关信息;（三）指导农民专业合作社制定章程;（四）指导农民专业合作社建立健全财务会计制度;（五）指导农民专业合作社申报有关扶持项目;（六）开展农民专业合作社典型示范和经验交流活动;（七）培训农民专业合作社管理和财务人员;（八）其他指导、扶持和服务的工作。
按项核对办理要求
-/
def check_ea300d78147b_16 : Rule :=
  ⟨"县级以上农业农村主管部门，应当为农民专业合作社提供以下指导、扶持和服务:", .duty, ["制定指导、扶持农民专业合作社发展的具体政策", "提供有关政策咨询和市场、技术等相关信息", "指导农民专业合作社制定章程", "指导农民专业合作社建立健全财务会计制度", "指导农民专业合作社申报有关扶持项目", "开展农民专业合作社典型示范和经验交流活动", "培训农民专业合作社管理和财务人员", "其他指导、扶持和服务的工作"]⟩
theorem rule_ea300d78147b_16 (i : Nat) (e : Evidence) :
    review check_ea300d78147b_16 i e = positive check_ea300d78147b_16.mode ↔
    e.scope check_ea300d78147b_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ea300d78147b_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ea300d78147b_16 i e
example : tests check_ea300d78147b_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第七条（节选）　各级人民代表大会内务司法委员会或者常务委员会有关工作机构可以从下列途径发现的问题中提出监督议题，由常务委员会主任会议研究确定：（一）在监督司法工作中发现的突出问题；（二）人大代表对司法工作提出的建议、批评和意见集中反映的问题；（三）常务委员会组成人员对司法工作提出的比较集中的问题；（四）人民群众来信来访反映的司法工作存在的突出问题；（五）社会普遍关注的司法工作热点、难点问题；（六）其他途径反映的问题。
按项核对可选方式
-/
def check_2645c4bd67ee_7 : Rule :=
  ⟨"各级人民代表大会内务司法委员会或者常务委员会有关工作机构可以从下列途径发现的问题中提出监督议题，由常务委员会主任会议研究确定：", .option, ["在监督司法工作中发现的突出问题", "人大代表对司法工作提出的建议、批评和意见集中反映的问题", "常务委员会组成人员对司法工作提出的比较集中的问题", "人民群众来信来访反映的司法工作存在的突出问题", "社会普遍关注的司法工作热点、难点问题", "其他途径反映的问题"]⟩
theorem rule_2645c4bd67ee_7 (i : Nat) (e : Evidence) :
    review check_2645c4bd67ee_7 i e = positive check_2645c4bd67ee_7.mode ↔
    e.scope check_2645c4bd67ee_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2645c4bd67ee_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2645c4bd67ee_7 i e
example : tests check_2645c4bd67ee_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十五条（节选）　规章可以就下列事项作出规定：（一）为实施法律、行政法规、本级和上级人民代表大会及其常务委员会制定的法规，需要制定规章的事项；（二）属于本行政区域的具体行政管理事项。
按项核对可选方式
-/
def check_5801dd930fe3_15 : Rule :=
  ⟨"规章可以就下列事项作出规定：", .option, ["为实施法律、行政法规、本级和上级人民代表大会及其常务委员会制定的法规，需要制定规章的事项", "属于本行政区域的具体行政管理事项"]⟩
theorem rule_5801dd930fe3_15 (i : Nat) (e : Evidence) :
    review check_5801dd930fe3_15 i e = positive check_5801dd930fe3_15.mode ↔
    e.scope check_5801dd930fe3_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5801dd930fe3_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5801dd930fe3_15 i e
example : tests check_5801dd930fe3_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十条（节选）　代表可以通过下列方式加强同原选举单位或者选民的联系：（一）视察和调研；（二）列席原选举单位的人民代表大会会议；（三）应邀列席原选举单位人民代表大会常务委员会会议；（四）走访原选举单位或者选区，利用代表接待日、代表联络站（点）、基层立法联系点等多种形式和渠道听取、反映人民群众的意见和要求；（五）回答原选举单位或者选民对代表工作的询问。
按项核对可选方式
-/
def check_7c3410b654ad_20 : Rule :=
  ⟨"代表可以通过下列方式加强同原选举单位或者选民的联系：", .option, ["视察和调研", "列席原选举单位的人民代表大会会议", "应邀列席原选举单位人民代表大会常务委员会会议", "走访原选举单位或者选区，利用代表接待日、代表联络站（点）、基层立法联系点等多种形式和渠道听取、反映人民群众的意见和要求", "回答原选举单位或者选民对代表工作的询问"]⟩
theorem rule_7c3410b654ad_20 (i : Nat) (e : Evidence) :
    review check_7c3410b654ad_20 i e = positive check_7c3410b654ad_20.mode ↔
    e.scope check_7c3410b654ad_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c3410b654ad_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c3410b654ad_20 i e
example : tests check_7c3410b654ad_20 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十二条（节选）　常务委员会对决算草案重点审查下列内容:（一）本级人民代表大会批准的上一年度预算决议的执行情况;（二）预算收支平衡情况;（三）预算超收收入的安排和使用情况;（四）部门预算制度建立和执行情况;（五）上级财政补助资金安排使用情况和向下级财政转移支付情况;（六）财政结余资金使用情况;（七）其他重要事项。
按项核对审议与决定事项
-/
def check_3b4db355cb08_12 : Rule :=
  ⟨"常务委员会对决算草案重点审查下列内容:", .agenda, ["本级人民代表大会批准的上一年度预算决议的执行情况", "预算收支平衡情况", "预算超收收入的安排和使用情况", "部门预算制度建立和执行情况", "上级财政补助资金安排使用情况和向下级财政转移支付情况", "财政结余资金使用情况", "其他重要事项"]⟩
theorem rule_3b4db355cb08_12 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_12 i e = positive check_3b4db355cb08_12.mode ↔
    e.scope check_3b4db355cb08_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_12 i e
example : tests check_3b4db355cb08_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十四条（节选）　审计工作报告应当包括下列内容:（一）预算执行和其他财政收支的审计情况;（二）预算执行和其他财政收支的审计评价;（三）预算执行和其他财政收支中存在的问题;（四）预算执行和其他财政收支中的改进意见和建议。
按项核对办理要求
-/
def check_3b4db355cb08_14 : Rule :=
  ⟨"审计工作报告应当包括下列内容:", .duty, ["预算执行和其他财政收支的审计情况", "预算执行和其他财政收支的审计评价", "预算执行和其他财政收支中存在的问题", "预算执行和其他财政收支中的改进意见和建议"]⟩
theorem rule_3b4db355cb08_14 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_14 i e = positive check_3b4db355cb08_14.mode ↔
    e.scope check_3b4db355cb08_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_14 i e
example : tests check_3b4db355cb08_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十七条（节选）　常务委员会对国民经济和社会发展计划执行情况的报告重点审查下列内容:（一）本级人民代表大会批准的计划决议的执行情况;（二）国民经济和社会发展计划主要指标的完成情况;（三）国民经济和社会发展计划执行中的主要措施及落实情况;（四）国民经济和社会发展计划中确定的重大建设项目的进展情况;（五）其他重要事项。
按项核对审议与决定事项
-/
def check_3b4db355cb08_17 : Rule :=
  ⟨"常务委员会对国民经济和社会发展计划执行情况的报告重点审查下列内容:", .agenda, ["本级人民代表大会批准的计划决议的执行情况", "国民经济和社会发展计划主要指标的完成情况", "国民经济和社会发展计划执行中的主要措施及落实情况", "国民经济和社会发展计划中确定的重大建设项目的进展情况", "其他重要事项"]⟩
theorem rule_3b4db355cb08_17 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_17 i e = positive check_3b4db355cb08_17.mode ↔
    e.scope check_3b4db355cb08_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_17 i e
example : tests check_3b4db355cb08_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十八条（节选）　常务委员会对预算执行情况的报告重点审查下列内容:（一）本级人民代表大会批准的预算决议的执行情况;（二）预算收支执行情况;（三）预算执行中的主要措施及落实情况;（四）重点支出资金的到位、使用情况;（五）其他重要事项。
按项核对审议与决定事项
-/
def check_3b4db355cb08_18 : Rule :=
  ⟨"常务委员会对预算执行情况的报告重点审查下列内容:", .agenda, ["本级人民代表大会批准的预算决议的执行情况", "预算收支执行情况", "预算执行中的主要措施及落实情况", "重点支出资金的到位、使用情况", "其他重要事项"]⟩
theorem rule_3b4db355cb08_18 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_18 i e = positive check_3b4db355cb08_18.mode ↔
    e.scope check_3b4db355cb08_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_18 i e
example : tests check_3b4db355cb08_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十一条（节选）　常务委员会审查和批准下列草案或者方案的一个月前，本级人民政府有关部门应当将有关草案或者方案和说明送交人民代表大会财政经济委员会进行初步审查，或者送交常务委员会有关工作机构征求意见:（一）决算草案;（二）预算调整方案;（三）农业、教育、科技、文化、卫生、社会保障等资金调减方案;（四）预算超收收入使用方案;（五）国民经济和社会发展五年规划调整方案;（六）国民经济和社会发展计划调整方案;（七）法律、法规规定的其他草案或者方案。
按项核对办理要求
-/
def check_3b4db355cb08_21 : Rule :=
  ⟨"常务委员会审查和批准下列草案或者方案的一个月前，本级人民政府有关部门应当将有关草案或者方案和说明送交人民代表大会财政经济委员会进行初步审查，或者送交常务委员会有关工作机构征求意见:", .duty, ["决算草案", "预算调整方案", "农业、教育、科技、文化、卫生、社会保障等资金调减方案", "预算超收收入使用方案", "国民经济和社会发展五年规划调整方案", "国民经济和社会发展计划调整方案", "法律、法规规定的其他草案或者方案"]⟩
theorem rule_3b4db355cb08_21 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_21 i e = positive check_3b4db355cb08_21.mode ↔
    e.scope check_3b4db355cb08_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_21 i e
example : tests check_3b4db355cb08_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十九条（节选）　经审查发现规范性文件有下列情形之一的，由承担备案审查职责的机构报经主任会议同意后，向制定机关提出书面审查意见：（一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的;（二）违反法定职权和程序制定规范性文件的;（三）同法律、法规规定相抵触的;（四）同本级或者上级人民代表大会及其常务委员会的决议、决定相抵触的;（五）有其他不适当的情形的。
按项核对择一事由
-/
def check_3b4db355cb08_29 : Rule :=
  ⟨"经审查发现规范性文件有下列情形之一的，由承担备案审查职责的机构报经主任会议同意后，向制定机关提出书面审查意见：", .trigger, ["超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的", "违反法定职权和程序制定规范性文件的", "同法律、法规规定相抵触的", "同本级或者上级人民代表大会及其常务委员会的决议、决定相抵触的", "有其他不适当的情形的"]⟩
theorem rule_3b4db355cb08_29 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_29 i e = positive check_3b4db355cb08_29.mode ↔
    e.scope check_3b4db355cb08_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_29 i e
example : tests check_3b4db355cb08_29 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四十三条（节选）　常务委员会行使监督权的下列事项，应当向本级人民代表大会代表通报并向社会公布:（一）常务委员会监督工作计划;（二）常务委员会听取和审议的专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、审计查出问题的整改报告、执法检查报告;（三）常务委员会会议的审议意见;（四）对常务委员会审议意见研究处理情况的报告;（五）常务委员会作出的决议、决定;（六）对常务委员会决议、决定执行情况的报告;（七）常务委员会对规范性文件的撤销决定;（八）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_3b4db355cb08_43 : Rule :=
  ⟨"常务委员会行使监督权的下列事项，应当向本级人民代表大会代表通报并向社会公布:", .duty, ["常务委员会监督工作计划", "常务委员会听取和审议的专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、审计查出问题的整改报告、执法检查报告", "常务委员会会议的审议意见", "对常务委员会审议意见研究处理情况的报告", "常务委员会作出的决议、决定", "对常务委员会决议、决定执行情况的报告", "常务委员会对规范性文件的撤销决定", "其他应当通报或者公布的事项"]⟩
theorem rule_3b4db355cb08_43 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_43 i e = positive check_3b4db355cb08_43.mode ↔
    e.scope check_3b4db355cb08_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_43 i e
example : tests check_3b4db355cb08_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四十四条（节选）　常务委员会可以通过下列途径在两个月内向社会公布有关行使监督权的情况:（一）常务委员会公报;（二）常务委员会机关的网站;（三）报刊、广播、电视、网站等媒体;（四）召开新闻发布会;（五）其他途径。
按项核对可选方式
-/
def check_3b4db355cb08_44 : Rule :=
  ⟨"常务委员会可以通过下列途径在两个月内向社会公布有关行使监督权的情况:", .option, ["常务委员会公报", "常务委员会机关的网站", "报刊、广播、电视、网站等媒体", "召开新闻发布会", "其他途径"]⟩
theorem rule_3b4db355cb08_44 (i : Nat) (e : Evidence) :
    review check_3b4db355cb08_44 i e = positive check_3b4db355cb08_44.mode ↔
    e.scope check_3b4db355cb08_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b4db355cb08_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b4db355cb08_44 i e
example : tests check_3b4db355cb08_44 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十七条（节选）　村务监督委员会在履行监督职责时享有下列权利：（一）列席村民委员会、村民小组、村民代表等会议；（二）查阅与监督事项有关的资料，对村民反映集中的村务、财务问题请有关方面向村民作出说明；（三）对民主理财和村务公开等制度落实情况进行审核；（四）向村民委员会提出村务管理建议，必要时可以向乡（镇）人民政府提出建议，同时向乡（镇）监察专员提出建议；（五）主持对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员履行职责情况的民主评议。
按项核对权利行使
-/
def check_496b186005d9_27 : Rule :=
  ⟨"村务监督委员会在履行监督职责时享有下列权利：", .right, ["列席村民委员会、村民小组、村民代表等会议", "查阅与监督事项有关的资料，对村民反映集中的村务、财务问题请有关方面向村民作出说明", "对民主理财和村务公开等制度落实情况进行审核", "向村民委员会提出村务管理建议，必要时可以向乡（镇）人民政府提出建议，同时向乡（镇）监察专员提出建议", "主持对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员履行职责情况的民主评议"]⟩
theorem rule_496b186005d9_27 (i : Nat) (e : Evidence) :
    review check_496b186005d9_27 i e = positive check_496b186005d9_27.mode ↔
    e.scope check_496b186005d9_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_496b186005d9_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_496b186005d9_27 i e
example : tests check_496b186005d9_27 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三条（节选）　下列工程建设项目包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，必须进行招标:（一）大型基础设施、公用事业等关系社会公共利益、公众安全的项目;（二）全部或者部分使用国有资金投资或者国家融资的项目;（三）使用国际组织或者外国政府贷款、援助资金的项目。
按项核对办理要求
-/
def check_18b91f7b3923_3 : Rule :=
  ⟨"下列工程建设项目包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，必须进行招标:", .duty, ["大型基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目"]⟩
theorem rule_18b91f7b3923_3 (i : Nat) (e : Evidence) :
    review check_18b91f7b3923_3 i e = positive check_18b91f7b3923_3.mode ↔
    e.scope check_18b91f7b3923_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_18b91f7b3923_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_18b91f7b3923_3 i e
example : tests check_18b91f7b3923_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十四条（节选）　鼓励开展研究和传承下列非物质文化遗产活动：（一）设立主题博物馆、展示馆、传习中心和文化研究培训教育基地；（二）组织传统文化、艺术、武术、民俗表演，举办文化节庆活动；（三）其他有利于保护、传承非物质文化遗产的活动。
按项核对政策支持
-/
def check_5b7b12dccc7e_34 : Rule :=
  ⟨"鼓励开展研究和传承下列非物质文化遗产活动：", .support, ["设立主题博物馆、展示馆、传习中心和文化研究培训教育基地", "组织传统文化、艺术、武术、民俗表演，举办文化节庆活动", "其他有利于保护、传承非物质文化遗产的活动"]⟩
theorem rule_5b7b12dccc7e_34 (i : Nat) (e : Evidence) :
    review check_5b7b12dccc7e_34 i e = positive check_5b7b12dccc7e_34.mode ↔
    e.scope check_5b7b12dccc7e_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b7b12dccc7e_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b7b12dccc7e_34 i e
example : tests check_5b7b12dccc7e_34 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十九条（节选）　换届选举期间，村民代表会议履行下列职责:（一）讨论决定选举工作实施方案、选举细则;（二）村民选举委员会及其成员不履行职责时，组织重新推选或者递补;（三）讨论决定是否在选举大会会场外设立投票站;（四）讨论决定是否使用流动票箱及流动票箱的使用对象;（五）通过监票人、计票人、唱票人、发票人、登记人等选举工作人员名单;（六）讨论决定村民选举委员会提请决定的其他事项。
按项核对明列职责
-/
def check_f0dd1ae32a6b_19 : Rule :=
  ⟨"换届选举期间，村民代表会议履行下列职责:", .role, ["讨论决定选举工作实施方案、选举细则", "村民选举委员会及其成员不履行职责时，组织重新推选或者递补", "讨论决定是否在选举大会会场外设立投票站", "讨论决定是否使用流动票箱及流动票箱的使用对象", "通过监票人、计票人、唱票人、发票人、登记人等选举工作人员名单", "讨论决定村民选举委员会提请决定的其他事项"]⟩
theorem rule_f0dd1ae32a6b_19 (i : Nat) (e : Evidence) :
    review check_f0dd1ae32a6b_19 i e = positive check_f0dd1ae32a6b_19.mode ↔
    e.scope check_f0dd1ae32a6b_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0dd1ae32a6b_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0dd1ae32a6b_19 i e
example : tests check_f0dd1ae32a6b_19 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十三条（节选）　设区的市人民政府水行政主管部门或者集中审批部门收到申请后，应当根据下列不同情况分别作出处理：（一）申请材料齐全、符合法定形式、属于受理范围的，即时予以受理；（二）提交的材料不完备或者不符合法定形式的，应当当场一次通知申请人需要补正的全部内容，不告知的，自收到申请材料之日起即为受理；（三）申请材料存在可以当场更正的错误的，应当允许申请人当场更正；（四）不属于受理范围的，应当即时作出不予受理的决定，并告知申请人向有受理权限的机关提出申请。
按项核对办理要求
-/
def check_24e5e4512db4_13 : Rule :=
  ⟨"设区的市人民政府水行政主管部门或者集中审批部门收到申请后，应当根据下列不同情况分别作出处理：", .duty, ["申请材料齐全、符合法定形式、属于受理范围的，即时予以受理", "提交的材料不完备或者不符合法定形式的，应当当场一次通知申请人需要补正的全部内容，不告知的，自收到申请材料之日起即为受理", "申请材料存在可以当场更正的错误的，应当允许申请人当场更正", "不属于受理范围的，应当即时作出不予受理的决定，并告知申请人向有受理权限的机关提出申请"]⟩
theorem rule_24e5e4512db4_13 (i : Nat) (e : Evidence) :
    review check_24e5e4512db4_13 i e = positive check_24e5e4512db4_13.mode ↔
    e.scope check_24e5e4512db4_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24e5e4512db4_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24e5e4512db4_13 i e
example : tests check_24e5e4512db4_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第三十二条（节选）　下列燃气用户应当安装强排风装置和燃气泄漏安全保护装置，并确保装置正常使用：（一）餐饮用户；（二）在室内公共场所使用燃气的用户；（三）在符合用气条件的地下或者半地下建筑物内使用管道燃气的用户。
按项核对办理要求
-/
def check_4af4c06e380b_32 : Rule :=
  ⟨"下列燃气用户应当安装强排风装置和燃气泄漏安全保护装置，并确保装置正常使用：", .duty, ["餐饮用户", "在室内公共场所使用燃气的用户", "在符合用气条件的地下或者半地下建筑物内使用管道燃气的用户"]⟩
theorem rule_4af4c06e380b_32 (i : Nat) (e : Evidence) :
    review check_4af4c06e380b_32 i e = positive check_4af4c06e380b_32.mode ↔
    e.scope check_4af4c06e380b_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4af4c06e380b_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4af4c06e380b_32 i e
example : tests check_4af4c06e380b_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十条（节选）　本省失信惩戒措施补充清单确定的失信惩戒措施应当限制在下列范围：（一）在行政管理和公共服务工作中，限制享受相关便利；（二）在享受财政性资金项目和政府优惠政策中，作出相应限制；（三）在日常监督管理中，列为重点监管对象，增加监督检查频次；（四）在公共资源交易中，予以信用减分、降低信用等次；（五）在评先评优中，作出相应限制；（六）撤销相关荣誉；（七）法律、法规或者国家有关规定规定的其他失信惩戒措施。
按项核对办理要求
-/
def check_6a9c7b1d79ed_30 : Rule :=
  ⟨"本省失信惩戒措施补充清单确定的失信惩戒措施应当限制在下列范围：", .duty, ["在行政管理和公共服务工作中，限制享受相关便利", "在享受财政性资金项目和政府优惠政策中，作出相应限制", "在日常监督管理中，列为重点监管对象，增加监督检查频次", "在公共资源交易中，予以信用减分、降低信用等次", "在评先评优中，作出相应限制", "撤销相关荣誉", "法律、法规或者国家有关规定规定的其他失信惩戒措施"]⟩
theorem rule_6a9c7b1d79ed_30 (i : Nat) (e : Evidence) :
    review check_6a9c7b1d79ed_30 i e = positive check_6a9c7b1d79ed_30.mode ↔
    e.scope check_6a9c7b1d79ed_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a9c7b1d79ed_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a9c7b1d79ed_30 i e
example : tests check_6a9c7b1d79ed_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十条（节选）　保护责任人按照下列规定确定：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人和使用人为保护责任人；（四）由组织或者个人认养的，认养人为保护责任人；（五）权属不明确的，所在地乡（镇）人民政府、街道办事处为保护责任人。
按项核对办理规定
-/
def check_22c37e5f6dd7_20 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人和使用人为保护责任人", "由组织或者个人认养的，认养人为保护责任人", "权属不明确的，所在地乡（镇）人民政府、街道办事处为保护责任人"]⟩
theorem rule_22c37e5f6dd7_20 (i : Nat) (e : Evidence) :
    review check_22c37e5f6dd7_20 i e = positive check_22c37e5f6dd7_20.mode ↔
    e.scope check_22c37e5f6dd7_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_22c37e5f6dd7_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_22c37e5f6dd7_20 i e
example : tests check_22c37e5f6dd7_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十条（节选）　鼓励新建民用建筑采用下列绿色建筑技术：(一)智能建造、装配式建造技术；(二)建筑信息模型和其他信息化技术；(三)可再生能源和清洁能源应用技术；(四)建筑遮阳、高性能外墙保温和高性能门窗技术；(五)雨水和再生水利用技术；(六)高强钢筋和高性能混凝土、再生骨料混凝土技术；(七)建筑垃圾资源化利用技术；(八)其他绿色建筑技术。
按项核对政策支持
-/
def check_604cbc00275b_20 : Rule :=
  ⟨"鼓励新建民用建筑采用下列绿色建筑技术：", .support, ["智能建造、装配式建造技术", "建筑信息模型和其他信息化技术", "可再生能源和清洁能源应用技术", "建筑遮阳、高性能外墙保温和高性能门窗技术", "雨水和再生水利用技术", "高强钢筋和高性能混凝土、再生骨料混凝土技术", "建筑垃圾资源化利用技术", "其他绿色建筑技术"]⟩
theorem rule_604cbc00275b_20 (i : Nat) (e : Evidence) :
    review check_604cbc00275b_20 i e = positive check_604cbc00275b_20.mode ↔
    e.scope check_604cbc00275b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_604cbc00275b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_604cbc00275b_20 i e
example : tests check_604cbc00275b_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十六条（节选）　禁止销售下列计量器具:（一）无检定合格印、证的;（二）无制造、修理计量器具许可证标志及编号的;（三）国家明令禁止使用的;（四）应当进行售前报检而未报检或报检不合格的;（五）其他以欺骗消费者为目的的。
按项核对明列禁止
-/
def check_e2127be64680_16 : Rule :=
  ⟨"禁止销售下列计量器具:", .ban, ["无检定合格印、证的", "无制造、修理计量器具许可证标志及编号的", "国家明令禁止使用的", "应当进行售前报检而未报检或报检不合格的", "其他以欺骗消费者为目的的"]⟩
theorem rule_e2127be64680_16 (i : Nat) (e : Evidence) :
    review check_e2127be64680_16 i e = positive check_e2127be64680_16.mode ↔
    e.scope check_e2127be64680_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2127be64680_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2127be64680_16 i e
example : tests check_e2127be64680_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第十七条（节选）　对预算草案初步方案及上一年度预算执行情况的初步审查，重点审查下列内容：（一）上一年度预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算编制是否完整，预算安排是否合法、是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行；（三）转移支付与财政事权和支出责任划分是否匹配；（四）重点支出和重大投资项目的预算安排是否适当；（五）预算绩效目标的编制是否科学、合理和细化；（六）实现预算拟采取的措施是否合法、可行、有效；（七）政府债务是否纳入预算管理，预算说明是否全面、详细报告债务情况，是否有偿还计划和稳定的偿还资金来源；（八）预算稳定调节基金的安排是否适当；（九）政府性基金预算收支政策和预算安排的合理性、可行性、可持续性等情况；（十）国有资本足额上缴收益和产权转让等情况；（十一）社会保险基金绩效和运营投资的情况，中长期收支预测及可持续运行等情况；（十二）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算衔接情况；（十三）预算年度开始后，预算草案在本级人民代表大会批准前安排的各项支出是否合法，是否作出必要说明；（十四）收回财政存量资金的分配方案是否符合政策规定；（十五）与预算有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_b4b156ea0d40_17 : Rule :=
  ⟨"对预算草案初步方案及上一年度预算执行情况的初步审查，重点审查下列内容：", .agenda, ["上一年度预算执行情况是否符合本级人民代表大会预算决议的要求", "预算编制是否完整，预算安排是否合法、是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行", "转移支付与财政事权和支出责任划分是否匹配", "重点支出和重大投资项目的预算安排是否适当", "预算绩效目标的编制是否科学、合理和细化", "实现预算拟采取的措施是否合法、可行、有效", "政府债务是否纳入预算管理，预算说明是否全面、详细报告债务情况，是否有偿还计划和稳定的偿还资金来源", "预算稳定调节基金的安排是否适当", "政府性基金预算收支政策和预算安排的合理性、可行性、可持续性等情况", "国有资本足额上缴收益和产权转让等情况", "社会保险基金绩效和运营投资的情况，中长期收支预测及可持续运行等情况", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算衔接情况", "预算年度开始后，预算草案在本级人民代表大会批准前安排的各项支出是否合法，是否作出必要说明", "收回财政存量资金的分配方案是否符合政策规定", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_b4b156ea0d40_17 (i : Nat) (e : Evidence) :
    review check_b4b156ea0d40_17 i e = positive check_b4b156ea0d40_17.mode ↔
    e.scope check_b4b156ea0d40_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4b156ea0d40_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4b156ea0d40_17 i e
example : tests check_b4b156ea0d40_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十二条（节选）　拟设立省级风景名胜区的，省人民政府建设行政主管部门应当会同同级发展和改革、环境保护、林业、文物等有关部门，组织对下列主要内容进行论证:（一）风景名胜资源的状况、特点和价值;（二）核心景区、景区及其外围保护地带的范围;（三）风景名胜区的环境质量;（四）设立风景名胜区的基本条件;（五）风景名胜区的利用条件;（六）风景名胜区的规划纲要;（七）与风景名胜区内土地、森林等自然资源和房屋等财产所有权人、使用权人协商的内容和结果。
按项核对办理要求
-/
def check_3b799e172a21_12 : Rule :=
  ⟨"拟设立省级风景名胜区的，省人民政府建设行政主管部门应当会同同级发展和改革、环境保护、林业、文物等有关部门，组织对下列主要内容进行论证:", .duty, ["风景名胜资源的状况、特点和价值", "核心景区、景区及其外围保护地带的范围", "风景名胜区的环境质量", "设立风景名胜区的基本条件", "风景名胜区的利用条件", "风景名胜区的规划纲要", "与风景名胜区内土地、森林等自然资源和房屋等财产所有权人、使用权人协商的内容和结果"]⟩
theorem rule_3b799e172a21_12 (i : Nat) (e : Evidence) :
    review check_3b799e172a21_12 i e = positive check_3b799e172a21_12.mode ↔
    e.scope check_3b799e172a21_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b799e172a21_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b799e172a21_12 i e
example : tests check_3b799e172a21_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第二十三条（节选）　任何单位和个人不得采用下列方式，故意不交或者少交车辆通行费：（一）冒充享受通行费减免政策车辆；（二）使用伪造、变造通行费优惠证明文件；（三）调换、伪造、变造通行凭证；（四）干扰联网收费系统正常运行或者妨碍计量器具正常计重；（五）冲闯收费站；（六）其他故意不交或者少交通行费的方式。
按项核对明列禁止
-/
def check_bc3d1024eb4a_23 : Rule :=
  ⟨"任何单位和个人不得采用下列方式，故意不交或者少交车辆通行费：", .ban, ["冒充享受通行费减免政策车辆", "使用伪造、变造通行费优惠证明文件", "调换、伪造、变造通行凭证", "干扰联网收费系统正常运行或者妨碍计量器具正常计重", "冲闯收费站", "其他故意不交或者少交通行费的方式"]⟩
theorem rule_bc3d1024eb4a_23 (i : Nat) (e : Evidence) :
    review check_bc3d1024eb4a_23 i e = positive check_bc3d1024eb4a_23.mode ↔
    e.scope check_bc3d1024eb4a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc3d1024eb4a_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc3d1024eb4a_23 i e
example : tests check_bc3d1024eb4a_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
