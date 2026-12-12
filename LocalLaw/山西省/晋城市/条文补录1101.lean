import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第八条（节选）　市、县（市、区）人民政府应当整合宣传资源，加强与旅游网站、自媒体等各类新媒体的合作，开展全方位、多平台的旅游宣传营销。
并列三项任务
-/
def check_97b272618250_8 : Rule := ⟨"市、县（市、区）人民政府", "整合宣传资源", "加强与旅游网站、自媒体等各类新媒体的合作", ["开展全方位、多平台的旅游宣传营销"]⟩
theorem rule_97b272618250_8 (x : Record) :
    review check_97b272618250_8 x = .missing ↔ gap check_97b272618250_8 x :=
  missing_iff check_97b272618250_8 x
example : tests check_97b272618250_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强对冶铸、采掘等工业遗产资源的普查、认定、保护，鼓励和支持利用工业遗产发展工业旅游。
并列两项任务
-/
def check_97b272618250_22 : Rule := ⟨"市、县（市、区）人民政府", "加强对冶铸、采掘等工业遗产资源的普查、认定、保护", "鼓励和支持利用工业遗产发展工业旅游", []⟩
theorem rule_97b272618250_22 (x : Record) :
    review check_97b272618250_22 x = .missing ↔ gap check_97b272618250_22 x :=
  missing_iff check_97b272618250_22 x
example : tests check_97b272618250_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当鼓励和支持开发旅游商品和文创产品，培育具有地方特色的旅游商品品牌。
并列两项任务
-/
def check_97b272618250_26 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持开发旅游商品和文创产品", "培育具有地方特色的旅游商品品牌", []⟩
theorem rule_97b272618250_26 (x : Record) :
    review check_97b272618250_26 x = .missing ↔ gap check_97b272618250_26 x :=
  missing_iff check_97b272618250_26 x
example : tests check_97b272618250_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当鼓励和支持挖掘传统餐饮文化，传承和弘扬餐饮老字号，创新开发特色美食。
并列三项任务
-/
def check_97b272618250_27 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持挖掘传统餐饮文化", "传承和弘扬餐饮老字号", ["创新开发特色美食"]⟩
theorem rule_97b272618250_27 (x : Record) :
    review check_97b272618250_27 x = .missing ↔ gap check_97b272618250_27 x :=
  missing_iff check_97b272618250_27 x
example : tests check_97b272618250_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当加快旅游交通设施建设，加强交通干线与主要旅游景区衔接，完善公路、铁路沿线服务区和交通枢纽等旅游服务设施功能。
并列三项任务
-/
def check_97b272618250_33 : Rule := ⟨"市、县（市、区）人民政府", "加快旅游交通设施建设", "加强交通干线与主要旅游景区衔接", ["完善公路、铁路沿线服务区和交通枢纽等旅游服务设施功能"]⟩
theorem rule_97b272618250_33 (x : Record) :
    review check_97b272618250_33 x = .missing ↔ gap check_97b272618250_33 x :=
  missing_iff check_97b272618250_33 x
example : tests check_97b272618250_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推进智慧旅游平台建设，提高全域旅游的公共服务、系统营销、监管监测的信息化、智慧化水平。
并列两项任务
-/
def check_97b272618250_36 : Rule := ⟨"市、县（市、区）人民政府", "推进智慧旅游平台建设", "提高全域旅游的公共服务、系统营销、监管监测的信息化、智慧化水平", []⟩
theorem rule_97b272618250_36 (x : Record) :
    review check_97b272618250_36 x = .missing ↔ gap check_97b272618250_36 x :=
  missing_iff check_97b272618250_36 x
example : tests check_97b272618250_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当发展文旅康养职业教育，开展旅游从业人员职业培训，引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才。
并列三项任务
-/
def check_97b272618250_37 : Rule := ⟨"市、县（市、区）人民政府", "发展文旅康养职业教育", "开展旅游从业人员职业培训", ["引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才"]⟩
theorem rule_97b272618250_37 (x : Record) :
    review check_97b272618250_37 x = .missing ↔ gap check_97b272618250_37 x :=
  missing_iff check_97b272618250_37 x
example : tests check_97b272618250_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第二十条（节选）　市、县（市、区）人民政府应当推进信息技术在公共交通运营管理、服务监管等方面的应用，建设公共交通线路运行显示系统、多媒体综合查询系统、乘客服务信息系统、车辆运营调度管理系统、安全监控系统、智能支付系统和应急处置系统，促进智慧公共交通发展。
并列三项任务
-/
def check_efc1c5e5ae5d_20 : Rule := ⟨"市、县（市、区）人民政府", "推进信息技术在公共交通运营管理、服务监管等方面的应用", "建设公共交通线路运行显示系统、多媒体综合查询系统、乘客服务信息系统、车辆运营调度管理系统、安全监控系统、智能支付系统和应急处置系统", ["促进智慧公共交通发展"]⟩
theorem rule_efc1c5e5ae5d_20 (x : Record) :
    review check_efc1c5e5ae5d_20 x = .missing ↔ gap check_efc1c5e5ae5d_20 x :=
  missing_iff check_efc1c5e5ae5d_20 x
example : tests check_efc1c5e5ae5d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十八条（节选）　交通运输主管部门应当制定相关制度，加强对公共交通运营活动的监督检查，及时制止和查处违法行为。
并列三项任务
-/
def check_efc1c5e5ae5d_38 : Rule := ⟨"交通运输主管部门", "制定相关制度", "加强对公共交通运营活动的监督检查", ["及时制止和查处违法行为"]⟩
theorem rule_efc1c5e5ae5d_38 (x : Record) :
    review check_efc1c5e5ae5d_38 x = .missing ↔ gap check_efc1c5e5ae5d_38 x :=
  missing_iff check_efc1c5e5ae5d_38 x
example : tests check_efc1c5e5ae5d_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立分管领导牵头的养老服务联席会议制度，协调解决养老服务工作中的重要事项和重大问题。
并列两项任务
-/
def check_63739f6a5d7f_4 : Rule := ⟨"市、县（市、区）人民政府", "建立分管领导牵头的养老服务联席会议制度", "协调解决养老服务工作中的重要事项和重大问题", []⟩
theorem rule_63739f6a5d7f_4 (x : Record) :
    review check_63739f6a5d7f_4 x = .missing ↔ gap check_63739f6a5d7f_4 x :=
  missing_iff check_63739f6a5d7f_4 x
example : tests check_63739f6a5d7f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十七条（节选）　市、县（市、区）人民政府应当完善居家和社区养老服务政策和基本公共服务，支持社会力量依托社区为老年人提供居家和社区养老服务。
并列两项任务
-/
def check_63739f6a5d7f_17 : Rule := ⟨"市、县（市、区）人民政府", "完善居家和社区养老服务政策和基本公共服务", "支持社会力量依托社区为老年人提供居家和社区养老服务", []⟩
theorem rule_63739f6a5d7f_17 (x : Record) :
    review check_63739f6a5d7f_17 x = .missing ↔ gap check_63739f6a5d7f_17 x :=
  missing_iff check_63739f6a5d7f_17 x
example : tests check_63739f6a5d7f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第二十二条（节选）　县（市、区）人民政府民政部门应当建立健全特殊老年人巡访制度，组织基层组织、社会组织等定期对独居、空巢、留守和计划生育特殊家庭老年人进行巡访，开展生活照料、精神慰藉、安全防护、权益维护等关爱服务。
并列三项任务
-/
def check_63739f6a5d7f_22 : Rule := ⟨"县（市、区）人民政府民政部门", "建立健全特殊老年人巡访制度", "组织基层组织、社会组织等定期对独居、空巢、留守和计划生育特殊家庭老年人进行巡访", ["开展生活照料、精神慰藉、安全防护、权益维护等关爱服务"]⟩
theorem rule_63739f6a5d7f_22 (x : Record) :
    review check_63739f6a5d7f_22 x = .missing ↔ gap check_63739f6a5d7f_22 x :=
  missing_iff check_63739f6a5d7f_22 x
example : tests check_63739f6a5d7f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十一条（节选）　市、县（市、区）人民政府民政部门应当培育和扶持各类为老年人服务的志愿服务组织，建立健全服务时间记录、储蓄、回馈等激励机制。
并列两项任务
-/
def check_63739f6a5d7f_51 : Rule := ⟨"市、县（市、区）人民政府民政部门", "培育和扶持各类为老年人服务的志愿服务组织", "建立健全服务时间记录、储蓄、回馈等激励机制", []⟩
theorem rule_63739f6a5d7f_51 (x : Record) :
    review check_63739f6a5d7f_51 x = .missing ↔ gap check_63739f6a5d7f_51 x :=
  missing_iff check_63739f6a5d7f_51 x
example : tests check_63739f6a5d7f_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当完善养老服务综合监管制度，建立健全多部门协同监管机制。
并列两项任务
-/
def check_63739f6a5d7f_53 : Rule := ⟨"市、县（市、区）人民政府", "完善养老服务综合监管制度", "建立健全多部门协同监管机制", []⟩
theorem rule_63739f6a5d7f_53 (x : Record) :
    review check_63739f6a5d7f_53 x = .missing ↔ gap check_63739f6a5d7f_53 x :=
  missing_iff check_63739f6a5d7f_53 x
example : tests check_63739f6a5d7f_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十条（节选）　市、县（市、区）人民政府应当落实免费培养支持政策，采取订单定向方式培养农村卫生人才，并加强签约人员履约管理。
并列三项任务
-/
def check_e566fd6e885a_10 : Rule := ⟨"市、县（市、区）人民政府", "落实免费培养支持政策", "采取订单定向方式培养农村卫生人才", ["并加强签约人员履约管理"]⟩
theorem rule_e566fd6e885a_10 (x : Record) :
    review check_e566fd6e885a_10 x = .missing ↔ gap check_e566fd6e885a_10 x :=
  missing_iff check_e566fd6e885a_10 x
example : tests check_e566fd6e885a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十九条（节选）　基层医疗卫生机构应当落实首诊科室、首诊医师负责制，做好患者全程诊疗管理、诊疗活动记录以及转诊工作。
并列两项任务
-/
def check_e566fd6e885a_19 : Rule := ⟨"基层医疗卫生机构", "落实首诊科室、首诊医师负责制", "做好患者全程诊疗管理、诊疗活动记录以及转诊工作", []⟩
theorem rule_e566fd6e885a_19 (x : Record) :
    review check_e566fd6e885a_19 x = .missing ↔ gap check_e566fd6e885a_19 x :=
  missing_iff check_e566fd6e885a_19 x
example : tests check_e566fd6e885a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强社区卫生服务站、村卫生室能力建设，鼓励具备条件的社区卫生服务站、村卫生室按照规定提供静脉给药服务。
并列两项任务
-/
def check_e566fd6e885a_24 : Rule := ⟨"市、县（市、区）人民政府", "加强社区卫生服务站、村卫生室能力建设", "鼓励具备条件的社区卫生服务站、村卫生室按照规定提供静脉给药服务", []⟩
theorem rule_e566fd6e885a_24 (x : Record) :
    review check_e566fd6e885a_24 x = .missing ↔ gap check_e566fd6e885a_24 x :=
  missing_iff check_e566fd6e885a_24 x
example : tests check_e566fd6e885a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当推进县、乡、村医疗卫生服务一体化管理，促进优质资源和技术向基层下沉，提高基层医疗卫生服务水平。
并列三项任务
-/
def check_e566fd6e885a_35 : Rule := ⟨"市、县（市、区）人民政府", "推进县、乡、村医疗卫生服务一体化管理", "促进优质资源和技术向基层下沉", ["提高基层医疗卫生服务水平"]⟩
theorem rule_e566fd6e885a_35 (x : Record) :
    review check_e566fd6e885a_35 x = .missing ↔ gap check_e566fd6e885a_35 x :=
  missing_iff check_e566fd6e885a_35 x
example : tests check_e566fd6e885a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第三十七条（节选）　市、县（市、区）人民政府相关部门应当建立基层医疗卫生机构与二级以上医院不同档次的基本医疗保险报销比例和服务收费价格差别制度，引导一般常见病、多发病、慢性病的患者首选基层医疗卫生机构进行日常治疗。
并列两项任务
-/
def check_e566fd6e885a_37 : Rule := ⟨"市、县（市、区）人民政府相关部门", "建立基层医疗卫生机构与二级以上医院不同档次的基本医疗保险报销比例和服务收费价格差别制度", "引导一般常见病、多发病、慢性病的患者首选基层医疗卫生机构进行日常治疗", []⟩
theorem rule_e566fd6e885a_37 (x : Record) :
    review check_e566fd6e885a_37 x = .missing ↔ gap check_e566fd6e885a_37 x :=
  missing_iff check_e566fd6e885a_37 x
example : tests check_e566fd6e885a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第四十条（节选）　市、县（市、区）人民政府卫生健康主管部门应当建立基层医疗卫生机构绩效评估制度，组织对基层医疗卫生机构的服务质量、医疗技术、药品和医用设备使用等情况进行评估。
并列两项任务
-/
def check_e566fd6e885a_40 : Rule := ⟨"市、县（市、区）人民政府卫生健康主管部门", "建立基层医疗卫生机构绩效评估制度", "组织对基层医疗卫生机构的服务质量、医疗技术、药品和医用设备使用等情况进行评估", []⟩
theorem rule_e566fd6e885a_40 (x : Record) :
    review check_e566fd6e885a_40 x = .missing ↔ gap check_e566fd6e885a_40 x :=
  missing_iff check_e566fd6e885a_40 x
example : tests check_e566fd6e885a_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第三十条（节选）　市、县（市、区）人民政府应当制定优惠政策，引导做好秸秆综合利用工作。
并列两项任务
-/
def check_4a6dbf91c731_30 : Rule := ⟨"市、县（市、区）人民政府", "制定优惠政策", "引导做好秸秆综合利用工作", []⟩
theorem rule_4a6dbf91c731_30 (x : Record) :
    review check_4a6dbf91c731_30 x = .missing ↔ gap check_4a6dbf91c731_30 x :=
  missing_iff check_4a6dbf91c731_30 x
example : tests check_4a6dbf91c731_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十一条（节选）　市、县（市、区）人民政府应当完善古堡的公共基础设施和公共服务体系，鼓励具有开放条件的古堡依法对外开放。
并列两项任务
-/
def check_ac4325271650_11 : Rule := ⟨"市、县（市、区）人民政府", "完善古堡的公共基础设施和公共服务体系", "鼓励具有开放条件的古堡依法对外开放", []⟩
theorem rule_ac4325271650_11 (x : Record) :
    review check_ac4325271650_11 x = .missing ↔ gap check_ac4325271650_11 x :=
  missing_iff check_ac4325271650_11 x
example : tests check_ac4325271650_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第六条（节选）　市、县（市、区）人民政府应当充分发挥公共财政资金的导向作用，采取奖励、补助、引入社会资本等措施，支持村庄基础设施、公共服务设施的建设、运营和维护，促进产业发展。
并列四项任务
-/
def check_f1fafba5e8d3_6 : Rule := ⟨"市、县（市、区）人民政府", "充分发挥公共财政资金的导向作用", "采取奖励、补助、引入社会资本等措施", ["支持村庄基础设施、公共服务设施的建设、运营和维护", "促进产业发展"]⟩
theorem rule_f1fafba5e8d3_6 (x : Record) :
    review check_f1fafba5e8d3_6 x = .missing ↔ gap check_f1fafba5e8d3_6 x :=
  missing_iff check_f1fafba5e8d3_6 x
example : tests check_f1fafba5e8d3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十条（节选）　市、县（市、区）人民政府应当制定奖励扶持办法，支持引导各类人才返乡参与村庄建设和产业发展。
并列两项任务
-/
def check_f1fafba5e8d3_30 : Rule := ⟨"市、县（市、区）人民政府", "制定奖励扶持办法", "支持引导各类人才返乡参与村庄建设和产业发展", []⟩
theorem rule_f1fafba5e8d3_30 (x : Record) :
    review check_f1fafba5e8d3_30 x = .missing ↔ gap check_f1fafba5e8d3_30 x :=
  missing_iff check_f1fafba5e8d3_30 x
example : tests check_f1fafba5e8d3_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十四条（节选）　县（市、区）人民政府应当建立大数据平台，加快数字农业农村体系建设，发展数字田园、智慧养殖、智能农机等现代农业，构建农业农村物联网。
并列四项任务
-/
def check_f1fafba5e8d3_34 : Rule := ⟨"县（市、区）人民政府", "建立大数据平台", "加快数字农业农村体系建设", ["发展数字田园、智慧养殖、智能农机等现代农业", "构建农业农村物联网"]⟩
theorem rule_f1fafba5e8d3_34 (x : Record) :
    review check_f1fafba5e8d3_34 x = .missing ↔ gap check_f1fafba5e8d3_34 x :=
  missing_iff check_f1fafba5e8d3_34 x
example : tests check_f1fafba5e8d3_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对民宿促进与管理工作的领导，建立民宿发展统筹协调工作机制，制定民宿发展相关政策，研究解决民宿发展中的重大问题。
并列四项任务
-/
def check_2f93ba61a67d_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对民宿促进与管理工作的领导", "建立民宿发展统筹协调工作机制", ["制定民宿发展相关政策", "研究解决民宿发展中的重大问题"]⟩
theorem rule_2f93ba61a67d_5 (x : Record) :
    review check_2f93ba61a67d_5 x = .missing ↔ gap check_2f93ba61a67d_5 x :=
  missing_iff check_2f93ba61a67d_5 x
example : tests check_2f93ba61a67d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十条（节选）　市、县（市、区）人民政府应当统筹安排年度土地利用计划，加强民宿项目建设用地保障。
并列两项任务
-/
def check_2f93ba61a67d_10 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排年度土地利用计划", "加强民宿项目建设用地保障", []⟩
theorem rule_2f93ba61a67d_10 (x : Record) :
    review check_2f93ba61a67d_10 x = .missing ↔ gap check_2f93ba61a67d_10 x :=
  missing_iff check_2f93ba61a67d_10 x
example : tests check_2f93ba61a67d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定民宿专业人才引进和培养政策，加强对民宿从业人员的业务培训，提升民宿从业人员服务水平。
并列三项任务
-/
def check_2f93ba61a67d_15 : Rule := ⟨"市、县（市、区）人民政府", "制定民宿专业人才引进和培养政策", "加强对民宿从业人员的业务培训", ["提升民宿从业人员服务水平"]⟩
theorem rule_2f93ba61a67d_15 (x : Record) :
    review check_2f93ba61a67d_15 x = .missing ↔ gap check_2f93ba61a67d_15 x :=
  missing_iff check_2f93ba61a67d_15 x
example : tests check_2f93ba61a67d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立流域生态保护与修复多元化投融资机制，引导社会资本参与流域生态保护与修复工作。
并列两项任务
-/
def check_597826c4111f_8 : Rule := ⟨"市、县（市、区）人民政府", "建立流域生态保护与修复多元化投融资机制", "引导社会资本参与流域生态保护与修复工作", []⟩
theorem rule_597826c4111f_8 (x : Record) :
    review check_597826c4111f_8 x = .missing ↔ gap check_597826c4111f_8 x :=
  missing_iff check_597826c4111f_8 x
example : tests check_597826c4111f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织生态环境、自然资源、水行政等有关部门加强地下水水质监测，开展地下水污染治理工作。
并列两项任务
-/
def check_597826c4111f_35 : Rule := ⟨"市、县（市、区）人民政府", "组织生态环境、自然资源、水行政等有关部门加强地下水水质监测", "开展地下水污染治理工作", []⟩
theorem rule_597826c4111f_35 (x : Record) :
    review check_597826c4111f_35 x = .missing ↔ gap check_597826c4111f_35 x :=
  missing_iff check_597826c4111f_35 x
example : tests check_597826c4111f_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当完善流域生态环境监测体系，健全流域生态环境调查和资源环境承载能力预警机制，实行流域生态环境保护数据信息共享。
并列三项任务
-/
def check_597826c4111f_47 : Rule := ⟨"市、县（市、区）人民政府", "完善流域生态环境监测体系", "健全流域生态环境调查和资源环境承载能力预警机制", ["实行流域生态环境保护数据信息共享"]⟩
theorem rule_597826c4111f_47 (x : Record) :
    review check_597826c4111f_47 x = .missing ↔ gap check_597826c4111f_47 x :=
  missing_iff check_597826c4111f_47 x
example : tests check_597826c4111f_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市建设宣传，推广海绵城市建设创新举措和先进经验。
并列两项任务
-/
def check_018d9e7c0ba6_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市建设宣传", "推广海绵城市建设创新举措和先进经验", []⟩
theorem rule_018d9e7c0ba6_8 (x : Record) :
    review check_018d9e7c0ba6_8 x = .missing ↔ gap check_018d9e7c0ba6_8 x :=
  missing_iff check_018d9e7c0ba6_8 x
example : tests check_018d9e7c0ba6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强湿地公园周边地区生产废水、生活污水排放管理，完善排水管网和污水处理设施，加强湿地水体水质监测，保障湿地公园水体水质达到水环境功能标准要求。
并列四项任务
-/
def check_2b42f313ba9f_12 : Rule := ⟨"市、县（市、区）人民政府", "加强湿地公园周边地区生产废水、生活污水排放管理", "完善排水管网和污水处理设施", ["加强湿地水体水质监测", "保障湿地公园水体水质达到水环境功能标准要求"]⟩
theorem rule_2b42f313ba9f_12 (x : Record) :
    review check_2b42f313ba9f_12 x = .missing ↔ gap check_2b42f313ba9f_12 x :=
  missing_iff check_2b42f313ba9f_12 x
example : tests check_2b42f313ba9f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立物业管理综合协调和目标责任机制，统筹推进物业管理各项工作，协调解决本行政区域内物业管理重大问题。
并列三项任务
-/
def check_c1de956f4ed7_4 : Rule := ⟨"市、县（市、区）人民政府", "建立物业管理综合协调和目标责任机制", "统筹推进物业管理各项工作", ["协调解决本行政区域内物业管理重大问题"]⟩
theorem rule_c1de956f4ed7_4 (x : Record) :
    review check_c1de956f4ed7_4 x = .missing ↔ gap check_c1de956f4ed7_4 x :=
  missing_iff check_c1de956f4ed7_4 x
example : tests check_c1de956f4ed7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第九条（节选）　市、县（市、区）人民政府及其相关部门应当采取有效措施，加强生活垃圾分类管理和源头减量的宣传教育，普及生活垃圾分类知识，提高生活垃圾分类意识，推动形成全社会共同参与的良好氛围。
并列五项任务
-/
def check_f9da8cd4ec11_9 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "采取有效措施", "加强生活垃圾分类管理和源头减量的宣传教育", ["普及生活垃圾分类知识", "提高生活垃圾分类意识", "推动形成全社会共同参与的良好氛围"]⟩
theorem rule_f9da8cd4ec11_9 (x : Record) :
    review check_f9da8cd4ec11_9 x = .missing ↔ gap check_f9da8cd4ec11_9 x :=
  missing_iff check_f9da8cd4ec11_9 x
example : tests check_f9da8cd4ec11_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十一条（节选）　市、县（市、区）人民政府应当制定相应政策，支持与生活垃圾分类相关的科技创新，推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用。
并列三项任务
-/
def check_f9da8cd4ec11_11 : Rule := ⟨"市、县（市、区）人民政府", "制定相应政策", "支持与生活垃圾分类相关的科技创新", ["推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用"]⟩
theorem rule_f9da8cd4ec11_11 (x : Record) :
    review check_f9da8cd4ec11_11 x = .missing ↔ gap check_f9da8cd4ec11_11 x :=
  missing_iff check_f9da8cd4ec11_11 x
example : tests check_f9da8cd4ec11_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加大扶持力度，采取措施加强对农副产品产地、集贸市场和超市等场所管理，组织净菜上市、洁净农副产品进城。
并列三项任务
-/
def check_f9da8cd4ec11_26 : Rule := ⟨"市、县（市、区）人民政府", "加大扶持力度", "采取措施加强对农副产品产地、集贸市场和超市等场所管理", ["组织净菜上市、洁净农副产品进城"]⟩
theorem rule_f9da8cd4ec11_26 (x : Record) :
    review check_f9da8cd4ec11_26 x = .missing ↔ gap check_f9da8cd4ec11_26 x :=
  missing_iff check_f9da8cd4ec11_26 x
example : tests check_f9da8cd4ec11_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十一条（节选）　市、县（市、区）人民政府能源主管部门应当推动构建公用充电基础设施服务质量评价体系，建立合理有序退出机制，加强优质充电基础设施服务供给。
并列三项任务
-/
def check_9fda3f706ca9_21 : Rule := ⟨"市、县（市、区）人民政府能源主管部门", "推动构建公用充电基础设施服务质量评价体系", "建立合理有序退出机制", ["加强优质充电基础设施服务供给"]⟩
theorem rule_9fda3f706ca9_21 (x : Record) :
    review check_9fda3f706ca9_21 x = .missing ↔ gap check_9fda3f706ca9_21 x :=
  missing_iff check_9fda3f706ca9_21 x
example : tests check_9fda3f706ca9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
