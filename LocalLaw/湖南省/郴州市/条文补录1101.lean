import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第十三条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当组织编制能满足多数村民住房建设需求、体现地域特色的建设图集，免费提供给村民选择使用。
并列两项任务
-/
def check_52d8074c8eb8_13 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设主管部门", "组织编制能满足多数村民住房建设需求、体现地域特色的建设图集", "免费提供给村民选择使用", []⟩
theorem rule_52d8074c8eb8_13 (x : Record) :
    review check_52d8074c8eb8_13 x = .missing ↔ gap check_52d8074c8eb8_13 x :=
  missing_iff check_52d8074c8eb8_13 x
example : tests check_52d8074c8eb8_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第十一条（节选）　县（市、区）人民政府应当组织开展历史文化遗产的普查和历史文化价值论证工作，确定本行政区域内具备申报历史文化名城、名镇、名村条件的城市、镇、村。
并列两项任务
-/
def check_4b5aa0d8d87f_11 : Rule := ⟨"县（市、区）人民政府", "组织开展历史文化遗产的普查和历史文化价值论证工作", "确定本行政区域内具备申报历史文化名城、名镇、名村条件的城市、镇、村", []⟩
theorem rule_4b5aa0d8d87f_11 (x : Record) :
    review check_4b5aa0d8d87f_11 x = .missing ↔ gap check_4b5aa0d8d87f_11 x :=
  missing_iff check_4b5aa0d8d87f_11 x
example : tests check_4b5aa0d8d87f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，保障工作经费，建立健全工作协调机制，协调解决有关重大问题，督促有关部门依法履行职责。
并列五项任务
-/
def check_72061826798d_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对养犬管理工作的领导", "保障工作经费", ["建立健全工作协调机制", "协调解决有关重大问题", "督促有关部门依法履行职责"]⟩
theorem rule_72061826798d_4 (x : Record) :
    review check_72061826798d_4 x = .missing ↔ gap check_72061826798d_4 x :=
  missing_iff check_72061826798d_4 x
example : tests check_72061826798d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第七条（节选）　公安机关、农业农村、城市管理和综合执法等部门应当公布举报电话，及时处理投诉和举报，并告知处理结果。
并列三项任务
-/
def check_72061826798d_7 : Rule := ⟨"公安机关、农业农村、城市管理和综合执法等部门", "公布举报电话", "及时处理投诉和举报", ["并告知处理结果"]⟩
theorem rule_72061826798d_7 (x : Record) :
    review check_72061826798d_7 x = .missing ↔ gap check_72061826798d_7 x :=
  missing_iff check_72061826798d_7 x
example : tests check_72061826798d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定政策措施，鼓励公民、法人和其他组织以及外商投资者以多种形式投资建设农贸市场。
并列两项任务
-/
def check_c4557adc36ee_10 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "鼓励公民、法人和其他组织以及外商投资者以多种形式投资建设农贸市场", []⟩
theorem rule_c4557adc36ee_10 (x : Record) :
    review check_c4557adc36ee_10 x = .missing ↔ gap check_c4557adc36ee_10 x :=
  missing_iff check_c4557adc36ee_10 x
example : tests check_c4557adc36ee_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十七条（节选）　市、县（市、区）人民政府城市管理、公安机关交通管理等部门应当做好农贸市场以及周边环境卫生、交通秩序等监督管理工作，依法查处不履行环境卫生责任、侵占城市道路经营、违法停放车辆、乱搭乱建等行为。
并列两项任务
-/
def check_c4557adc36ee_27 : Rule := ⟨"市、县（市、区）人民政府城市管理、公安机关交通管理等部门", "做好农贸市场以及周边环境卫生、交通秩序等监督管理工作", "依法查处不履行环境卫生责任、侵占城市道路经营、违法停放车辆、乱搭乱建等行为", []⟩
theorem rule_c4557adc36ee_27 (x : Record) :
    review check_c4557adc36ee_27 x = .missing ↔ gap check_c4557adc36ee_27 x :=
  missing_iff check_c4557adc36ee_27 x
example : tests check_c4557adc36ee_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立居家养老服务综合监管制度，制定并公布居家养老服务监管责任清单，督促落实居家养老服务政策和措施。
并列三项任务
-/
def check_422c45febc0c_24 : Rule := ⟨"市、县（市、区）人民政府", "建立居家养老服务综合监管制度", "制定并公布居家养老服务监管责任清单", ["督促落实居家养老服务政策和措施"]⟩
theorem rule_422c45febc0c_24 (x : Record) :
    review check_422c45febc0c_24 x = .missing ↔ gap check_422c45febc0c_24 x :=
  missing_iff check_422c45febc0c_24 x
example : tests check_422c45febc0c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当编制房屋安全事故应急预案，定期组织应急处置培训和应急演练。
并列两项任务
-/
def check_f75dcba1fc6f_34 : Rule := ⟨"市、县（市、区）人民政府", "编制房屋安全事故应急预案", "定期组织应急处置培训和应急演练", []⟩
theorem rule_f75dcba1fc6f_34 (x : Record) :
    review check_f75dcba1fc6f_34 x = .missing ↔ gap check_f75dcba1fc6f_34 x :=
  missing_iff check_f75dcba1fc6f_34 x
example : tests check_f75dcba1fc6f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
