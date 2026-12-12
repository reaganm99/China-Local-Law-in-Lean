import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第八条（节选）　市、县（市、区）人民政府应当设立人才工作专项资金，优化人才落户、住房、子女入学、配偶就业、医疗等服务保障措施，建立以岗位经历、年薪待遇、实际贡献为主要标准的非公有制经济组织人才评价机制，引进和培育不同领域多层次人才。
并列四项任务
-/
def check_9fe79acee7f5_8 : Rule := ⟨"市、县（市、区）人民政府", "设立人才工作专项资金", "优化人才落户、住房、子女入学、配偶就业、医疗等服务保障措施", ["建立以岗位经历、年薪待遇、实际贡献为主要标准的非公有制经济组织人才评价机制", "引进和培育不同领域多层次人才"]⟩
theorem rule_9fe79acee7f5_8 (x : Record) :
    review check_9fe79acee7f5_8 x = .missing ↔ gap check_9fe79acee7f5_8 x :=
  missing_iff check_9fe79acee7f5_8 x
example : tests check_9fe79acee7f5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第九条（节选）　市、县（市、区）人民政府应当加快构建现代职业教育体系，创新职业教育办学模式，推进中高职一体化发展，深化产教融合、校企合作。
并列四项任务
-/
def check_9fe79acee7f5_9 : Rule := ⟨"市、县（市、区）人民政府", "加快构建现代职业教育体系", "创新职业教育办学模式", ["推进中高职一体化发展", "深化产教融合、校企合作"]⟩
theorem rule_9fe79acee7f5_9 (x : Record) :
    review check_9fe79acee7f5_9 x = .missing ↔ gap check_9fe79acee7f5_9 x :=
  missing_iff check_9fe79acee7f5_9 x
example : tests check_9fe79acee7f5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十三条（节选）　市、县（市、区）人民政府应当完善有利于创业创新的扶持政策和激励措施，提升产业链供应链现代化水平，推动产业转型升级。
并列三项任务
-/
def check_9fe79acee7f5_13 : Rule := ⟨"市、县（市、区）人民政府", "完善有利于创业创新的扶持政策和激励措施", "提升产业链供应链现代化水平", ["推动产业转型升级"]⟩
theorem rule_9fe79acee7f5_13 (x : Record) :
    review check_9fe79acee7f5_13 x = .missing ↔ gap check_9fe79acee7f5_13 x :=
  missing_iff check_9fe79acee7f5_13 x
example : tests check_9fe79acee7f5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当推进经济社会发展绿色低碳转型，加快推动能源结构调整，加快形成节约资源和保护环境的产业结构，构建绿色低碳技术创新体系。
并列四项任务
-/
def check_9fe79acee7f5_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推进经济社会发展绿色低碳转型", "加快推动能源结构调整", ["加快形成节约资源和保护环境的产业结构", "构建绿色低碳技术创新体系"]⟩
theorem rule_9fe79acee7f5_17 (x : Record) :
    review check_9fe79acee7f5_17 x = .missing ↔ gap check_9fe79acee7f5_17 x :=
  missing_iff check_9fe79acee7f5_17 x
example : tests check_9fe79acee7f5_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当推进非公有制经济组织梯次培育，扶持个体工商户发展，推动中小微型非公有制经济组织专精特新发展，支持规模以上企业、限额以上企业和上市企业有序发展。
并列四项任务
-/
def check_9fe79acee7f5_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推进非公有制经济组织梯次培育", "扶持个体工商户发展", ["推动中小微型非公有制经济组织专精特新发展", "支持规模以上企业、限额以上企业和上市企业有序发展"]⟩
theorem rule_9fe79acee7f5_18 (x : Record) :
    review check_9fe79acee7f5_18 x = .missing ↔ gap check_9fe79acee7f5_18 x :=
  missing_iff check_9fe79acee7f5_18 x
example : tests check_9fe79acee7f5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十九条（节选）　市、县（市、区）人民政府及有关部门应当加强政务诚信建设，依法履行在招商引资等活动中与非公有制经济组织订立的各类合同和作出的政策承诺。
并列两项任务
-/
def check_9fe79acee7f5_29 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强政务诚信建设", "依法履行在招商引资等活动中与非公有制经济组织订立的各类合同和作出的政策承诺", []⟩
theorem rule_9fe79acee7f5_29 (x : Record) :
    review check_9fe79acee7f5_29 x = .missing ↔ gap check_9fe79acee7f5_29 x :=
  missing_iff check_9fe79acee7f5_29 x
example : tests check_9fe79acee7f5_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第九条（节选）　市场监督管理部门、公安机关、人民检察院、人民法院等负有企业商业秘密保护工作职责的单位应当建立信息互通、资源共享、情况会商、案件移送、证据调用、执法联动的企业商业秘密快速协同保护机制，加强跨部门、跨层级、跨区域的行政执法协作以及行政保护与司法保护的有效衔接。
并列两项任务
-/
def check_6d815f93018e_9 : Rule := ⟨"市场监督管理部门、公安机关、人民检察院、人民法院等负有企业商业秘密保护工作职责的单位", "建立信息互通、资源共享、情况会商、案件移送、证据调用、执法联动的企业商业秘密快速协同保护机制", "加强跨部门、跨层级、跨区域的行政执法协作以及行政保护与司法保护的有效衔接", []⟩
theorem rule_6d815f93018e_9 (x : Record) :
    review check_6d815f93018e_9 x = .missing ↔ gap check_6d815f93018e_9 x :=
  missing_iff check_6d815f93018e_9 x
example : tests check_6d815f93018e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当完善婴幼儿托育服务资源布局，鼓励和支持幼儿园提供托育服务、社会力量依法举办托育机构、用人单位为职工提供福利性托育服务，构建普惠多元的托育公共服务体系。
并列三项任务
-/
def check_004aaa24975e_12 : Rule := ⟨"市、县（市、区）人民政府", "完善婴幼儿托育服务资源布局", "鼓励和支持幼儿园提供托育服务、社会力量依法举办托育机构、用人单位为职工提供福利性托育服务", ["构建普惠多元的托育公共服务体系"]⟩
theorem rule_004aaa24975e_12 (x : Record) :
    review check_004aaa24975e_12 x = .missing ↔ gap check_004aaa24975e_12 x :=
  missing_iff check_004aaa24975e_12 x
example : tests check_004aaa24975e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十三条（节选）　市、县（市、区）人民政府及其教育主管部门应当推动构建幼有优育、学有优教的高质量教育体系，保障学前教育优质普惠、义务教育优质均衡，推动普通高级中学内涵建设和中等职业学校提质培优，促进区域、城乡、校际以及各类教育均衡发展、扩优提质。
并列四项任务
-/
def check_004aaa24975e_13 : Rule := ⟨"市、县（市、区）人民政府及其教育主管部门", "推动构建幼有优育、学有优教的高质量教育体系", "保障学前教育优质普惠、义务教育优质均衡", ["推动普通高级中学内涵建设和中等职业学校提质培优", "促进区域、城乡、校际以及各类教育均衡发展、扩优提质"]⟩
theorem rule_004aaa24975e_13 (x : Record) :
    review check_004aaa24975e_13 x = .missing ↔ gap check_004aaa24975e_13 x :=
  missing_iff check_004aaa24975e_13 x
example : tests check_004aaa24975e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十五条（节选）　市、县（市、区）卫生健康主管部门应当推动建立健全以儿童医院、综合医院儿科、中医医院儿科、妇幼保健机构为主体的儿童医疗服务网络，优化儿童医疗服务流程和技术，提高面向儿童的医疗服务可及性和舒适化水平。
并列三项任务
-/
def check_004aaa24975e_15 : Rule := ⟨"市、县（市、区）卫生健康主管部门", "推动建立健全以儿童医院、综合医院儿科、中医医院儿科、妇幼保健机构为主体的儿童医疗服务网络", "优化儿童医疗服务流程和技术", ["提高面向儿童的医疗服务可及性和舒适化水平"]⟩
theorem rule_004aaa24975e_15 (x : Record) :
    review check_004aaa24975e_15 x = .missing ↔ gap check_004aaa24975e_15 x :=
  missing_iff check_004aaa24975e_15 x
example : tests check_004aaa24975e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推动流动儿童在居住地享有公平、便利、优质的教育、卫生医疗、基本生活等基本公共服务，促进流动儿童融入当地生活。
并列两项任务
-/
def check_004aaa24975e_17 : Rule := ⟨"市、县（市、区）人民政府", "推动流动儿童在居住地享有公平、便利、优质的教育、卫生医疗、基本生活等基本公共服务", "促进流动儿童融入当地生活", []⟩
theorem rule_004aaa24975e_17 (x : Record) :
    review check_004aaa24975e_17 x = .missing ↔ gap check_004aaa24975e_17 x :=
  missing_iff check_004aaa24975e_17 x
example : tests check_004aaa24975e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十九条（节选）　市、县（市、区）人民政府及其自然资源和规划、住房城乡建设、城市管理等部门应当统筹城市建设需要和儿童成长需求，完善城市功能布局，优化公共空间设计，推进城市、乡镇（街道）、村居（社区）多层级儿童友好空间、设施规划建设以及适儿化改造。
并列四项任务
-/
def check_004aaa24975e_19 : Rule := ⟨"市、县（市、区）人民政府及其自然资源和规划、住房城乡建设、城市管理等部门", "统筹城市建设需要和儿童成长需求", "完善城市功能布局", ["优化公共空间设计", "推进城市、乡镇（街道）、村居（社区）多层级儿童友好空间、设施规划建设以及适儿化改造"]⟩
theorem rule_004aaa24975e_19 (x : Record) :
    review check_004aaa24975e_19 x = .missing ↔ gap check_004aaa24975e_19 x :=
  missing_iff check_004aaa24975e_19 x
example : tests check_004aaa24975e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当推进儿童友好理念与本地产业深度融合，构建覆盖儿童时尚、文娱、健康等领域的儿童产业体系，完善企业分类梯度培育，促进传统儿童产业转型升级，培育和引进儿童相关新产业、新业态、新模式。
并列五项任务
-/
def check_004aaa24975e_26 : Rule := ⟨"市、县（市、区）人民政府", "推进儿童友好理念与本地产业深度融合", "构建覆盖儿童时尚、文娱、健康等领域的儿童产业体系", ["完善企业分类梯度培育", "促进传统儿童产业转型升级", "培育和引进儿童相关新产业、新业态、新模式"]⟩
theorem rule_004aaa24975e_26 (x : Record) :
    review check_004aaa24975e_26 x = .missing ↔ gap check_004aaa24975e_26 x :=
  missing_iff check_004aaa24975e_26 x
example : tests check_004aaa24975e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第十条（节选）　村（居）民委员会、物业管理服务单位应当协助相关部门做好养犬管理工作，调解养犬纠纷。
并列两项任务
-/
def check_997e8192ec38_10 : Rule := ⟨"村（居）民委员会、物业管理服务单位", "协助相关部门做好养犬管理工作", "调解养犬纠纷", []⟩
theorem rule_997e8192ec38_10 (x : Record) :
    review check_997e8192ec38_10 x = .missing ↔ gap check_997e8192ec38_10 x :=
  missing_iff check_997e8192ec38_10 x
example : tests check_997e8192ec38_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第九条（节选）　养老服务行业组织应当建立行业自律机制，推动居家养老服务业健康发展。
并列两项任务
-/
def check_bbae76bc49ab_9 : Rule := ⟨"养老服务行业组织", "建立行业自律机制", "推动居家养老服务业健康发展", []⟩
theorem rule_bbae76bc49ab_9 (x : Record) :
    review check_bbae76bc49ab_9 x = .missing ↔ gap check_bbae76bc49ab_9 x :=
  missing_iff check_bbae76bc49ab_9 x
example : tests check_bbae76bc49ab_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹推进医疗卫生服务和居家养老服务融合发展，建立健全医养康养结合机制。
并列两项任务
-/
def check_bbae76bc49ab_21 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进医疗卫生服务和居家养老服务融合发展", "建立健全医养康养结合机制", []⟩
theorem rule_bbae76bc49ab_21 (x : Record) :
    review check_bbae76bc49ab_21 x = .missing ↔ gap check_bbae76bc49ab_21 x :=
  missing_iff check_bbae76bc49ab_21 x
example : tests check_bbae76bc49ab_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十六条（节选）　城市管理部门应当制定本行政区域内市政设施突发事件应急预案，定期组织演练，提升台风、暴雨、寒潮、城镇内涝、城镇道路塌陷、城镇桥梁垮塌等突发事件的应急处置和保障能力。
并列三项任务
-/
def check_dc034aa30139_16 : Rule := ⟨"城市管理部门", "制定本行政区域内市政设施突发事件应急预案", "定期组织演练", ["提升台风、暴雨、寒潮、城镇内涝、城镇道路塌陷、城镇桥梁垮塌等突发事件的应急处置和保障能力"]⟩
theorem rule_dc034aa30139_16 (x : Record) :
    review check_dc034aa30139_16 x = .missing ↔ gap check_dc034aa30139_16 x :=
  missing_iff check_dc034aa30139_16 x
example : tests check_dc034aa30139_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第二十三条（节选）　县（市、区）教育主管部门应当加强流动人口随迁子女学位需求分析研判，建立流动人口随迁子女入学调查制度，开展流动人口随迁子女入学、转学等政策宣传。
并列三项任务
-/
def check_3a601538e98a_23 : Rule := ⟨"县（市、区）教育主管部门", "加强流动人口随迁子女学位需求分析研判", "建立流动人口随迁子女入学调查制度", ["开展流动人口随迁子女入学、转学等政策宣传"]⟩
theorem rule_3a601538e98a_23 (x : Record) :
    review check_3a601538e98a_23 x = .missing ↔ gap check_3a601538e98a_23 x :=
  missing_iff check_3a601538e98a_23 x
example : tests check_3a601538e98a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对民营企业科技创新促进工作的组织和管理，建立健全促进工作协调机制，统筹本地区重大科技发展布局、资源配置和政策制定，督促检查政策落实，研究、协调促进工作中的重大问题，优化民营企业科技创新环境。
并列六项任务
-/
def check_d245458ab8c0_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对民营企业科技创新促进工作的组织和管理", "建立健全促进工作协调机制", ["统筹本地区重大科技发展布局、资源配置和政策制定", "督促检查政策落实", "研究、协调促进工作中的重大问题", "优化民营企业科技创新环境"]⟩
theorem rule_d245458ab8c0_4 (x : Record) :
    review check_d245458ab8c0_4 x = .missing ↔ gap check_d245458ab8c0_4 x :=
  missing_iff check_d245458ab8c0_4 x
example : tests check_d245458ab8c0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第七条（节选）　市、县（市、区）人民政府应当推动环大罗山科创走廊科技、产业、城市、人才、生态深度融合发展，发挥创新引领、辐射带动和开放合作的作用。
并列两项任务
-/
def check_d245458ab8c0_7 : Rule := ⟨"市、县（市、区）人民政府", "推动环大罗山科创走廊科技、产业、城市、人才、生态深度融合发展", "发挥创新引领、辐射带动和开放合作的作用", []⟩
theorem rule_d245458ab8c0_7 (x : Record) :
    review check_d245458ab8c0_7 x = .missing ↔ gap check_d245458ab8c0_7 x :=
  missing_iff check_d245458ab8c0_7 x
example : tests check_d245458ab8c0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十九条（节选）　市、县（市、区）人民政府应当创新财政支持模式，优化财政科技经费支出结构，加大科技产业政策对民营企业科技创新优惠扶持力度，完善科技惠企政策直达快享机制，提高财政支持民营企业科技创新经费使用绩效。
并列五项任务
-/
def check_d245458ab8c0_19 : Rule := ⟨"市、县（市、区）人民政府", "创新财政支持模式", "优化财政科技经费支出结构", ["加大科技产业政策对民营企业科技创新优惠扶持力度", "完善科技惠企政策直达快享机制", "提高财政支持民营企业科技创新经费使用绩效"]⟩
theorem rule_d245458ab8c0_19 (x : Record) :
    review check_d245458ab8c0_19 x = .missing ↔ gap check_d245458ab8c0_19 x :=
  missing_iff check_d245458ab8c0_19 x
example : tests check_d245458ab8c0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十条（节选）　科学技术、财政、国有资产监督管理等部门应当完善政府产业基金内部治理结构，建立市场化运作、风险管理控制和容错机制，保障出资人合法权益。
并列三项任务
-/
def check_d245458ab8c0_20 : Rule := ⟨"科学技术、财政、国有资产监督管理等部门", "完善政府产业基金内部治理结构", "建立市场化运作、风险管理控制和容错机制", ["保障出资人合法权益"]⟩
theorem rule_d245458ab8c0_20 (x : Record) :
    review check_d245458ab8c0_20 x = .missing ↔ gap check_d245458ab8c0_20 x :=
  missing_iff check_d245458ab8c0_20 x
example : tests check_d245458ab8c0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十一条（节选）　科学技术主管部门应当完善民营企业科技创新评价机制与融资对接机制，推动银行业金融机构和地方金融组织运用评价结果优化授信评价，提供信贷产品和服务。
并列三项任务
-/
def check_d245458ab8c0_21 : Rule := ⟨"科学技术主管部门", "完善民营企业科技创新评价机制与融资对接机制", "推动银行业金融机构和地方金融组织运用评价结果优化授信评价", ["提供信贷产品和服务"]⟩
theorem rule_d245458ab8c0_21 (x : Record) :
    review check_d245458ab8c0_21 x = .missing ↔ gap check_d245458ab8c0_21 x :=
  missing_iff check_d245458ab8c0_21 x
example : tests check_d245458ab8c0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当采取服务指导、政策优惠等有效措施，支持民营企业设立企业研究院、企业技术中心、工程研究中心等企业内部研究开发机构，推动设立内部研究开发机构的民营企业占比稳步提高。
并列三项任务
-/
def check_d245458ab8c0_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取服务指导、政策优惠等有效措施", "支持民营企业设立企业研究院、企业技术中心、工程研究中心等企业内部研究开发机构", ["推动设立内部研究开发机构的民营企业占比稳步提高"]⟩
theorem rule_d245458ab8c0_24 (x : Record) :
    review check_d245458ab8c0_24 x = .missing ↔ gap check_d245458ab8c0_24 x :=
  missing_iff check_d245458ab8c0_24 x
example : tests check_d245458ab8c0_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十八条（节选）　市、县（市、区）人民政府以及有关单位应当完善知识产权纠纷多元化解机制，加强知识产权行政执法与司法保护有机衔接，开展海外知识产权维权援助服务，保障民营企业科技创新合法权益。
并列四项任务
-/
def check_d245458ab8c0_28 : Rule := ⟨"市、县（市、区）人民政府以及有关单位", "完善知识产权纠纷多元化解机制", "加强知识产权行政执法与司法保护有机衔接", ["开展海外知识产权维权援助服务", "保障民营企业科技创新合法权益"]⟩
theorem rule_d245458ab8c0_28 (x : Record) :
    review check_d245458ab8c0_28 x = .missing ↔ gap check_d245458ab8c0_28 x :=
  missing_iff check_d245458ab8c0_28 x
example : tests check_d245458ab8c0_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第六条（节选）　市、县（市、区）人民政府以及气象主管机构应当发挥国家气候标志评价作用，推动当地气候资源保护和气候资源优势利用。
并列两项任务
-/
def check_a4f1dc7cdb2e_6 : Rule := ⟨"市、县（市、区）人民政府以及气象主管机构", "发挥国家气候标志评价作用", "推动当地气候资源保护和气候资源优势利用", []⟩
theorem rule_a4f1dc7cdb2e_6 (x : Record) :
    review check_a4f1dc7cdb2e_6 x = .missing ↔ gap check_a4f1dc7cdb2e_6 x :=
  missing_iff check_a4f1dc7cdb2e_6 x
example : tests check_a4f1dc7cdb2e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强太阳辐射、风、热量、云水、负氧离子、温室气体等气象探测基础设施的统筹规划、合理布局和科学建设，提高气候资源及其变化的监测能力。
并列两项任务
-/
def check_a4f1dc7cdb2e_9 : Rule := ⟨"市、县（市、区）人民政府", "加强太阳辐射、风、热量、云水、负氧离子、温室气体等气象探测基础设施的统筹规划、合理布局和科学建设", "提高气候资源及其变化的监测能力", []⟩
theorem rule_a4f1dc7cdb2e_9 (x : Record) :
    review check_a4f1dc7cdb2e_9 x = .missing ↔ gap check_a4f1dc7cdb2e_9 x :=
  missing_iff check_a4f1dc7cdb2e_9 x
example : tests check_a4f1dc7cdb2e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第二十二条（节选）　市、县（市、区）气象主管机构应当加强台风等对本市影响严重的气象灾害的气候特征分析和气候预测研究，发布台风、雨涝、干旱、高温、低温冰冻等气候指数，开展气候风险区划。
并列三项任务
-/
def check_a4f1dc7cdb2e_22 : Rule := ⟨"市、县（市、区）气象主管机构", "加强台风等对本市影响严重的气象灾害的气候特征分析和气候预测研究", "发布台风、雨涝、干旱、高温、低温冰冻等气候指数", ["开展气候风险区划"]⟩
theorem rule_a4f1dc7cdb2e_22 (x : Record) :
    review check_a4f1dc7cdb2e_22 x = .missing ↔ gap check_a4f1dc7cdb2e_22 x :=
  missing_iff check_a4f1dc7cdb2e_22 x
example : tests check_a4f1dc7cdb2e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第九条（节选）　市、县（市、区）文化主管部门应当组织开展对永嘉昆曲传统剧目、曲牌、折子戏等挖掘整理，支持定期复排演出。
并列两项任务
-/
def check_322ca1b35b72_9 : Rule := ⟨"市、县（市、区）文化主管部门", "组织开展对永嘉昆曲传统剧目、曲牌、折子戏等挖掘整理", "支持定期复排演出", []⟩
theorem rule_322ca1b35b72_9 (x : Record) :
    review check_322ca1b35b72_9 x = .missing ↔ gap check_322ca1b35b72_9 x :=
  missing_iff check_322ca1b35b72_9 x
example : tests check_322ca1b35b72_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第十五条（节选）　市、县（市、区）农业农村主管部门应当加强瓯柑品种登记的指导服务与监督管理，鼓励和支持开展瓯柑品种登记。
并列两项任务
-/
def check_0c1985eb45d7_15 : Rule := ⟨"市、县（市、区）农业农村主管部门", "加强瓯柑品种登记的指导服务与监督管理", "鼓励和支持开展瓯柑品种登记", []⟩
theorem rule_0c1985eb45d7_15 (x : Record) :
    review check_0c1985eb45d7_15 x = .missing ↔ gap check_0c1985eb45d7_15 x :=
  missing_iff check_0c1985eb45d7_15 x
example : tests check_0c1985eb45d7_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第十九条（节选）　市、相关县（市、区）农业农村主管部门应当推动优质瓯柑生产基地建设，促进瓯柑生产标准化、规模化。
并列两项任务
-/
def check_0c1985eb45d7_19 : Rule := ⟨"市、相关县（市、区）农业农村主管部门", "推动优质瓯柑生产基地建设", "促进瓯柑生产标准化、规模化", []⟩
theorem rule_0c1985eb45d7_19 (x : Record) :
    review check_0c1985eb45d7_19 x = .missing ↔ gap check_0c1985eb45d7_19 x :=
  missing_iff check_0c1985eb45d7_19 x
example : tests check_0c1985eb45d7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其农业农村、科技主管部门应当加大瓯柑产业基础研究投入，支持种质资源保护与新品种选育、科研平台共建、关键技术攻关以及成果转化应用。
并列两项任务
-/
def check_0c1985eb45d7_23 : Rule := ⟨"市、县（市、区）人民政府及其农业农村、科技主管部门", "加大瓯柑产业基础研究投入", "支持种质资源保护与新品种选育、科研平台共建、关键技术攻关以及成果转化应用", []⟩
theorem rule_0c1985eb45d7_23 (x : Record) :
    review check_0c1985eb45d7_23 x = .missing ↔ gap check_0c1985eb45d7_23 x :=
  missing_iff check_0c1985eb45d7_23 x
example : tests check_0c1985eb45d7_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十八条（节选）　市、相关县（市、区）人民政府应当扶持核心保护区、重点保护区建设，加强保护区瓯柑种质资源保护、新品种选育、品牌建设、经营主体培育、设施建设等，提升瓯柑生产能力和瓯柑品质。
并列三项任务
-/
def check_0c1985eb45d7_28 : Rule := ⟨"市、相关县（市、区）人民政府", "扶持核心保护区、重点保护区建设", "加强保护区瓯柑种质资源保护、新品种选育、品牌建设、经营主体培育、设施建设等", ["提升瓯柑生产能力和瓯柑品质"]⟩
theorem rule_0c1985eb45d7_28 (x : Record) :
    review check_0c1985eb45d7_28 x = .missing ↔ gap check_0c1985eb45d7_28 x :=
  missing_iff check_0c1985eb45d7_28 x
example : tests check_0c1985eb45d7_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全工作的领导，建立健全电梯安全协调机制，督促各有关部门依法履行职责，保障电梯安全监督管理必需的工作经费。
并列四项任务
-/
def check_66a98cf0ce13_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内电梯安全工作的领导", "建立健全电梯安全协调机制", ["督促各有关部门依法履行职责", "保障电梯安全监督管理必需的工作经费"]⟩
theorem rule_66a98cf0ce13_3 (x : Record) :
    review check_66a98cf0ce13_3 x = .missing ↔ gap check_66a98cf0ce13_3 x :=
  missing_iff check_66a98cf0ce13_3 x
example : tests check_66a98cf0ce13_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第六条（节选）　市人民政府应当建立轨道交通发展资金筹集机制，保障轨道交通发展经费。
并列两项任务
-/
def check_c206b574bfef_6 : Rule := ⟨"市人民政府", "建立轨道交通发展资金筹集机制", "保障轨道交通发展经费", []⟩
theorem rule_c206b574bfef_6 (x : Record) :
    review check_c206b574bfef_6 x = .missing ↔ gap check_c206b574bfef_6 x :=
  missing_iff check_c206b574bfef_6 x
example : tests check_c206b574bfef_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强促进青年发展的宣传工作，普及关心青年就是关心未来的理念。
并列两项任务
-/
def check_6ea74613f973_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强促进青年发展的宣传工作", "普及关心青年就是关心未来的理念", []⟩
theorem rule_6ea74613f973_7 (x : Record) :
    review check_6ea74613f973_7 x = .missing ↔ gap check_6ea74613f973_7 x :=
  missing_iff check_6ea74613f973_7 x
example : tests check_6ea74613f973_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十六条（节选）　发展改革、人力资源社会保障、交通运输、应急管理、市场监督管理、工会等部门和单位应当加大对新就业形态青年的支持力度，强化新就业形态青年服务工作协同，清理取消对新就业形态的不合理限制。
并列三项任务
-/
def check_6ea74613f973_16 : Rule := ⟨"发展改革、人力资源社会保障、交通运输、应急管理、市场监督管理、工会等部门和单位", "加大对新就业形态青年的支持力度", "强化新就业形态青年服务工作协同", ["清理取消对新就业形态的不合理限制"]⟩
theorem rule_6ea74613f973_16 (x : Record) :
    review check_6ea74613f973_16 x = .missing ↔ gap check_6ea74613f973_16 x :=
  missing_iff check_6ea74613f973_16 x
example : tests check_6ea74613f973_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当健全完善青年创业服务体系，建立创业信息发布、政策咨询、流程办理、孵化服务等全过程服务机制。
并列两项任务
-/
def check_6ea74613f973_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "健全完善青年创业服务体系", "建立创业信息发布、政策咨询、流程办理、孵化服务等全过程服务机制", []⟩
theorem rule_6ea74613f973_17 (x : Record) :
    review check_6ea74613f973_17 x = .missing ↔ gap check_6ea74613f973_17 x :=
  missing_iff check_6ea74613f973_17 x
example : tests check_6ea74613f973_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当拓宽青年引才渠道，建立健全返乡入乡青年、归侨青年、海归青年等青年群体的吸引集聚和联系服务机制；
并列两项任务
-/
def check_6ea74613f973_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "拓宽青年引才渠道", "建立健全返乡入乡青年、归侨青年、海归青年等青年群体的吸引集聚和联系服务机制", []⟩
theorem rule_6ea74613f973_19 (x : Record) :
    review check_6ea74613f973_19 x = .missing ↔ gap check_6ea74613f973_19 x :=
  missing_iff check_6ea74613f973_19 x
example : tests check_6ea74613f973_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其教育主管部门应当建立健全优质均衡的基本公共教育服务体系，保障非户籍常住青年随迁子女享受公平、便利、优质的教育服务。
并列两项任务
-/
def check_6ea74613f973_23 : Rule := ⟨"市、县（市、区）人民政府及其教育主管部门", "建立健全优质均衡的基本公共教育服务体系", "保障非户籍常住青年随迁子女享受公平、便利、优质的教育服务", []⟩
theorem rule_6ea74613f973_23 (x : Record) :
    review check_6ea74613f973_23 x = .missing ↔ gap check_6ea74613f973_23 x :=
  missing_iff check_6ea74613f973_23 x
example : tests check_6ea74613f973_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十四条（节选）　文化广电旅游、教育以及共产主义青年团委员会等部门和单位应当支持青年文化建设，鼓励创作生产激励青年奋发向上、崇德向善、体现温州地域特色和人文精神、深受青年喜爱的文化精品；
并列两项任务
-/
def check_6ea74613f973_24 : Rule := ⟨"文化广电旅游、教育以及共产主义青年团委员会等部门和单位", "支持青年文化建设", "鼓励创作生产激励青年奋发向上、崇德向善、体现温州地域特色和人文精神、深受青年喜爱的文化精品", []⟩
theorem rule_6ea74613f973_24 (x : Record) :
    review check_6ea74613f973_24 x = .missing ↔ gap check_6ea74613f973_24 x :=
  missing_iff check_6ea74613f973_24 x
example : tests check_6ea74613f973_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
