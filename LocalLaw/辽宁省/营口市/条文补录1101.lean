import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十六条（节选）　市、县（市）区人民政府应当鼓励、支持高等学校、科研机构以及其他企业事业单位和社会组织建设科研、科技创新平台，促进科技人才培养；
并列两项任务
-/
def check_cb17a89e187d_16 : Rule := ⟨"市、县（市）区人民政府", "鼓励、支持高等学校、科研机构以及其他企业事业单位和社会组织建设科研、科技创新平台", "促进科技人才培养", []⟩
theorem rule_cb17a89e187d_16 (x : Record) :
    review check_cb17a89e187d_16 x = .missing ↔ gap check_cb17a89e187d_16 x :=
  missing_iff check_cb17a89e187d_16 x
example : tests check_cb17a89e187d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十八条（节选）　市、县（市）区人民政府应当统筹推进人才引进工作，组织用人单位开展校园招聘、行业专场招聘、网络招聘等多样化引才活动，吸引外地高校毕业生来营和本市高校毕业生留营就业创业；
并列三项任务
-/
def check_cb17a89e187d_18 : Rule := ⟨"市、县（市）区人民政府", "统筹推进人才引进工作", "组织用人单位开展校园招聘、行业专场招聘、网络招聘等多样化引才活动", ["吸引外地高校毕业生来营和本市高校毕业生留营就业创业"]⟩
theorem rule_cb17a89e187d_18 (x : Record) :
    review check_cb17a89e187d_18 x = .missing ↔ gap check_cb17a89e187d_18 x :=
  missing_iff check_cb17a89e187d_18 x
example : tests check_cb17a89e187d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十九条（节选）　市、县（市）区人民政府应当统筹各类资源，构建完善全链条覆盖的人才服务保障体系，建立健全人才服务实事落实机制。
并列三项任务
-/
def check_cb17a89e187d_29 : Rule := ⟨"市、县（市）区人民政府", "统筹各类资源", "构建完善全链条覆盖的人才服务保障体系", ["建立健全人才服务实事落实机制"]⟩
theorem rule_cb17a89e187d_29 (x : Record) :
    review check_cb17a89e187d_29 x = .missing ↔ gap check_cb17a89e187d_29 x :=
  missing_iff check_cb17a89e187d_29 x
example : tests check_cb17a89e187d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十六条（节选）　市、县（市）区人民政府应当鼓励支持金融机构创新金融产品，加强对人才创新创业的信贷支持、企业上市支持和保险保障服务等。
并列两项任务
-/
def check_cb17a89e187d_36 : Rule := ⟨"市、县（市）区人民政府", "鼓励支持金融机构创新金融产品", "加强对人才创新创业的信贷支持、企业上市支持和保险保障服务等", []⟩
theorem rule_cb17a89e187d_36 (x : Record) :
    review check_cb17a89e187d_36 x = .missing ↔ gap check_cb17a89e187d_36 x :=
  missing_iff check_cb17a89e187d_36 x
example : tests check_cb17a89e187d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十一条（节选）　市、县（市）人民政府应当建立支持创新创业容错免责机制，鼓励创新、宽容失败。
并列两项任务
-/
def check_cb17a89e187d_41 : Rule := ⟨"市、县（市）人民政府", "建立支持创新创业容错免责机制", "鼓励创新、宽容失败", []⟩
theorem rule_cb17a89e187d_41 (x : Record) :
    review check_cb17a89e187d_41 x = .missing ↔ gap check_cb17a89e187d_41 x :=
  missing_iff check_cb17a89e187d_41 x
example : tests check_cb17a89e187d_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第七条（节选）　市、县（市）区人民政府应当支持行业协会、商会发展壮大，加强对行业协会、商会的管理和服务，鼓励行业协会、商会参与相关政策、规划、标准的制定，引导其依法履行职责、积极发挥作用。
并列四项任务
-/
def check_f29c50d73e8b_7 : Rule := ⟨"市、县（市）区人民政府", "支持行业协会、商会发展壮大", "加强对行业协会、商会的管理和服务", ["鼓励行业协会、商会参与相关政策、规划、标准的制定", "引导其依法履行职责、积极发挥作用"]⟩
theorem rule_f29c50d73e8b_7 (x : Record) :
    review check_f29c50d73e8b_7 x = .missing ↔ gap check_f29c50d73e8b_7 x :=
  missing_iff check_f29c50d73e8b_7 x
example : tests check_f29c50d73e8b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十条（节选）　市、县（市）区人民政府应当完善促进民营经济发展人才培养、引进、评价、激励、服务等方面的政策，优化人才发展环境。
并列两项任务
-/
def check_f29c50d73e8b_20 : Rule := ⟨"市、县（市）区人民政府", "完善促进民营经济发展人才培养、引进、评价、激励、服务等方面的政策", "优化人才发展环境", []⟩
theorem rule_f29c50d73e8b_20 (x : Record) :
    review check_f29c50d73e8b_20 x = .missing ↔ gap check_f29c50d73e8b_20 x :=
  missing_iff check_f29c50d73e8b_20 x
example : tests check_f29c50d73e8b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十七条（节选）　市、县（市）区人民政府及其有关部门应当健全公平竞争审查机制，保障民营经济组织依法平等使用生产要素、公平参与市场竞争、同等受到法律保护。
并列两项任务
-/
def check_f29c50d73e8b_27 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "健全公平竞争审查机制", "保障民营经济组织依法平等使用生产要素、公平参与市场竞争、同等受到法律保护", []⟩
theorem rule_f29c50d73e8b_27 (x : Record) :
    review check_f29c50d73e8b_27 x = .missing ↔ gap check_f29c50d73e8b_27 x :=
  missing_iff check_f29c50d73e8b_27 x
example : tests check_f29c50d73e8b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十八条（节选）　市、县（市）区人民政府应当支持发展老年友好型社区，推动道路、公共建筑、公共交通、住宅区等适老化无障碍设施的建设和改造。
并列两项任务
-/
def check_55da72512b7b_18 : Rule := ⟨"市、县（市）区人民政府", "支持发展老年友好型社区", "推动道路、公共建筑、公共交通、住宅区等适老化无障碍设施的建设和改造", []⟩
theorem rule_55da72512b7b_18 (x : Record) :
    review check_55da72512b7b_18 x = .missing ↔ gap check_55da72512b7b_18 x :=
  missing_iff check_55da72512b7b_18 x
example : tests check_55da72512b7b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十九条（节选）　市、县（市）区人民政府应当支持利用农民房屋、农村集体房屋和农民集体所有的土地等资源，发展符合农村特点的养老服务。
并列两项任务
-/
def check_55da72512b7b_19 : Rule := ⟨"市、县（市）区人民政府", "支持利用农民房屋、农村集体房屋和农民集体所有的土地等资源", "发展符合农村特点的养老服务", []⟩
theorem rule_55da72512b7b_19 (x : Record) :
    review check_55da72512b7b_19 x = .missing ↔ gap check_55da72512b7b_19 x :=
  missing_iff check_55da72512b7b_19 x
example : tests check_55da72512b7b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三十六条（节选）　市、县（市）区人民政府及其有关部门应当完善医养康养结合政策，促进医疗卫生资源与养老服务资源的有效融合，建立健全医养康养结合服务体系。
并列三项任务
-/
def check_55da72512b7b_36 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "完善医养康养结合政策", "促进医疗卫生资源与养老服务资源的有效融合", ["建立健全医养康养结合服务体系"]⟩
theorem rule_55da72512b7b_36 (x : Record) :
    review check_55da72512b7b_36 x = .missing ↔ gap check_55da72512b7b_36 x :=
  missing_iff check_55da72512b7b_36 x
example : tests check_55da72512b7b_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十一条（节选）　市、县（市）区人民政府及其有关部门应当推进老年人认知障碍的早期预防和干预工作，明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求。
并列两项任务
-/
def check_55da72512b7b_41 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推进老年人认知障碍的早期预防和干预工作", "明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求", []⟩
theorem rule_55da72512b7b_41 (x : Record) :
    review check_55da72512b7b_41 x = .missing ↔ gap check_55da72512b7b_41 x :=
  missing_iff check_55da72512b7b_41 x
example : tests check_55da72512b7b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十三条（节选）　市、县（市）区人民政府应当推动养老普惠金融发展，支持金融机构开发涉老金融产品，提供养老财务规划、资金管理等服务。
并列三项任务
-/
def check_55da72512b7b_53 : Rule := ⟨"市、县（市）区人民政府", "推动养老普惠金融发展", "支持金融机构开发涉老金融产品", ["提供养老财务规划、资金管理等服务"]⟩
theorem rule_55da72512b7b_53 (x : Record) :
    review check_55da72512b7b_53 x = .missing ↔ gap check_55da72512b7b_53 x :=
  missing_iff check_55da72512b7b_53 x
example : tests check_55da72512b7b_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十七条（节选）　市、县（市）区人民政府及其相关部门应当健全完善养老服务补贴制度，明确补贴对象、范围及标准。
并列两项任务
-/
def check_55da72512b7b_57 : Rule := ⟨"市、县（市）区人民政府及其相关部门", "健全完善养老服务补贴制度", "明确补贴对象、范围及标准", []⟩
theorem rule_55da72512b7b_57 (x : Record) :
    review check_55da72512b7b_57 x = .missing ↔ gap check_55da72512b7b_57 x :=
  missing_iff check_55da72512b7b_57 x
example : tests check_55da72512b7b_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十九条（节选）　市、县（市）区人民政府应当统筹推进智慧养老体系建设，推动人工智能、大数据、物联网等信息技术在养老服务领域深度应用。
并列两项任务
-/
def check_55da72512b7b_59 : Rule := ⟨"市、县（市）区人民政府", "统筹推进智慧养老体系建设", "推动人工智能、大数据、物联网等信息技术在养老服务领域深度应用", []⟩
theorem rule_55da72512b7b_59 (x : Record) :
    review check_55da72512b7b_59 x = .missing ↔ gap check_55da72512b7b_59 x :=
  missing_iff check_55da72512b7b_59 x
example : tests check_55da72512b7b_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第六条（节选）　市、县（市）区人民政府应当建立和完善水行政执法监察机构，保障执法经费。
并列两项任务
-/
def check_0b88e91d8f22_6 : Rule := ⟨"市、县（市）区人民政府", "建立和完善水行政执法监察机构", "保障执法经费", []⟩
theorem rule_0b88e91d8f22_6 (x : Record) :
    review check_0b88e91d8f22_6 x = .missing ↔ gap check_0b88e91d8f22_6 x :=
  missing_iff check_0b88e91d8f22_6 x
example : tests check_0b88e91d8f22_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第二十八条（节选）　发展改革、生态环境、工业和信息化主管部门应当采取措施，推广清洁能源的使用，提高钢铁、水泥、石化、化工、有色金属冶炼等重点行业企业的清洁生产水平。
并列三项任务
-/
def check_326ad5b7b7fa_28 : Rule := ⟨"发展改革、生态环境、工业和信息化主管部门", "采取措施", "推广清洁能源的使用", ["提高钢铁、水泥、石化、化工、有色金属冶炼等重点行业企业的清洁生产水平"]⟩
theorem rule_326ad5b7b7fa_28 (x : Record) :
    review check_326ad5b7b7fa_28 x = .missing ↔ gap check_326ad5b7b7fa_28 x :=
  missing_iff check_326ad5b7b7fa_28 x
example : tests check_326ad5b7b7fa_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十四条（节选）　市场监督管理、旅游等主管部门应当加强协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
并列四项任务
-/
def check_1af973c245bb_34 : Rule := ⟨"市场监督管理、旅游等主管部门", "加强协调配合", "及时处理投诉、举报", ["制止不文明经营行为", "依法查处欺诈消费者等违法经营行为"]⟩
theorem rule_1af973c245bb_34 (x : Record) :
    review check_1af973c245bb_34 x = .missing ↔ gap check_1af973c245bb_34 x :=
  missing_iff check_1af973c245bb_34 x
example : tests check_1af973c245bb_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第五条（节选）　市、县（市）区人民政府及其有关部门应当采取多种形式宣传气象灾害防御法律、法规和科学知识，开展各行业气象灾害防御技能培训，加强营口百年气象陈列馆等气象科普场馆和设施建设，提高社会公众的气象灾害防御意识和应对能力。
并列四项任务
-/
def check_ecbdbed0905e_5 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "采取多种形式宣传气象灾害防御法律、法规和科学知识", "开展各行业气象灾害防御技能培训", ["加强营口百年气象陈列馆等气象科普场馆和设施建设", "提高社会公众的气象灾害防御意识和应对能力"]⟩
theorem rule_ecbdbed0905e_5 (x : Record) :
    review check_ecbdbed0905e_5 x = .missing ↔ gap check_ecbdbed0905e_5 x :=
  missing_iff check_ecbdbed0905e_5 x
example : tests check_ecbdbed0905e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十一条（节选）　市、县（市）区人民政府应当加强人工影响天气工作的领导，建立健全人工影响天气作业体系和机制，加强作业能力建设，配备必要的作业设备设施。
并列四项任务
-/
def check_ecbdbed0905e_11 : Rule := ⟨"市、县（市）区人民政府", "加强人工影响天气工作的领导", "建立健全人工影响天气作业体系和机制", ["加强作业能力建设", "配备必要的作业设备设施"]⟩
theorem rule_ecbdbed0905e_11 (x : Record) :
    review check_ecbdbed0905e_11 x = .missing ↔ gap check_ecbdbed0905e_11 x :=
  missing_iff check_ecbdbed0905e_11 x
example : tests check_ecbdbed0905e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十四条（节选）　市、县（市）区人民政府应当支持气象主管机构开展气象灾害防御科学研究和技术创新，加强气象现代化建设，推动人工智能、大数据等新技术与气象灾害防御的融合应用，提高气象监测、预报、预警的准确率和时效性。
并列四项任务
-/
def check_ecbdbed0905e_14 : Rule := ⟨"市、县（市）区人民政府", "支持气象主管机构开展气象灾害防御科学研究和技术创新", "加强气象现代化建设", ["推动人工智能、大数据等新技术与气象灾害防御的融合应用", "提高气象监测、预报、预警的准确率和时效性"]⟩
theorem rule_ecbdbed0905e_14 (x : Record) :
    review check_ecbdbed0905e_14 x = .missing ↔ gap check_ecbdbed0905e_14 x :=
  missing_iff check_ecbdbed0905e_14 x
example : tests check_ecbdbed0905e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十七条（节选）　市、县（市）区人民政府应当建立健全气象灾害预报预警信息传播机制，加强农村气象灾害预警信息传播设施的建设和运行保障。
并列两项任务
-/
def check_ecbdbed0905e_17 : Rule := ⟨"市、县（市）区人民政府", "建立健全气象灾害预报预警信息传播机制", "加强农村气象灾害预警信息传播设施的建设和运行保障", []⟩
theorem rule_ecbdbed0905e_17 (x : Record) :
    review check_ecbdbed0905e_17 x = .missing ↔ gap check_ecbdbed0905e_17 x :=
  missing_iff check_ecbdbed0905e_17 x
example : tests check_ecbdbed0905e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十七条（节选）　市、县（市）区物业行政管理部门应当协调相关部门，落实老旧住宅区改造后管理工作，加强老旧住宅区物业服务活动的监督管理。
并列三项任务
-/
def check_c3e7ee6c0924_47 : Rule := ⟨"市、县（市）区物业行政管理部门", "协调相关部门", "落实老旧住宅区改造后管理工作", ["加强老旧住宅区物业服务活动的监督管理"]⟩
theorem rule_c3e7ee6c0924_47 (x : Record) :
    review check_c3e7ee6c0924_47 x = .missing ↔ gap check_c3e7ee6c0924_47 x :=
  missing_iff check_c3e7ee6c0924_47 x
example : tests check_c3e7ee6c0924_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第七条（节选）　市、县（市）区、乡（镇）人民政府应当组织开展保护饮用水水源的宣传教育，鼓励清洁生产，提高水资源循环利用率。
并列三项任务
-/
def check_eb769f1df913_7 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", "组织开展保护饮用水水源的宣传教育", "鼓励清洁生产", ["提高水资源循环利用率"]⟩
theorem rule_eb769f1df913_7 (x : Record) :
    review check_eb769f1df913_7 x = .missing ↔ gap check_eb769f1df913_7 x :=
  missing_iff check_eb769f1df913_7 x
example : tests check_eb769f1df913_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
