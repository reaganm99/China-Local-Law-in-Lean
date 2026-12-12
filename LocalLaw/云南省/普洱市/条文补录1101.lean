import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四条（节选）　市、县（区）人民政府应当统筹本行政区域内的养老服务工作，配备专职人员，发挥资源统筹、服务主体孵化、人员培训等功能作用。
并列三项任务
-/
def check_0e62bd00764a_4 : Rule := ⟨"市、县（区）人民政府", "统筹本行政区域内的养老服务工作", "配备专职人员", ["发挥资源统筹、服务主体孵化、人员培训等功能作用"]⟩
theorem rule_0e62bd00764a_4 (x : Record) :
    review check_0e62bd00764a_4 x = .missing ↔ gap check_0e62bd00764a_4 x :=
  missing_iff check_0e62bd00764a_4 x
example : tests check_0e62bd00764a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十一条（节选）　市、县（区）人民政府应当完善农村养老服务事业发展优惠扶持措施，鼓励和支持集体经济组织、村民委员会利用闲置、低效的村集体土地，建设农村养老服务设施，发展符合农村特点的养老服务。
并列四项任务
-/
def check_0e62bd00764a_11 : Rule := ⟨"市、县（区）人民政府", "完善农村养老服务事业发展优惠扶持措施", "鼓励和支持集体经济组织、村民委员会利用闲置、低效的村集体土地", ["建设农村养老服务设施", "发展符合农村特点的养老服务"]⟩
theorem rule_0e62bd00764a_11 (x : Record) :
    review check_0e62bd00764a_11 x = .missing ↔ gap check_0e62bd00764a_11 x :=
  missing_iff check_0e62bd00764a_11 x
example : tests check_0e62bd00764a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十二条（节选）　市、县（区）人民政府应当支持发展养老服务志愿组织，建立志愿服务激励机制。
并列两项任务
-/
def check_0e62bd00764a_32 : Rule := ⟨"市、县（区）人民政府", "支持发展养老服务志愿组织", "建立志愿服务激励机制", []⟩
theorem rule_0e62bd00764a_32 (x : Record) :
    review check_0e62bd00764a_32 x = .missing ↔ gap check_0e62bd00764a_32 x :=
  missing_iff check_0e62bd00764a_32 x
example : tests check_0e62bd00764a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十七条（节选）　市、县（区）民政、自然资源和规划、住房城乡建设、卫生健康、市场监管、发展改革、商务、应急、医保等部门应当依法履行监督管理职责，加强信息共享和执法协作。
并列两项任务
-/
def check_0e62bd00764a_37 : Rule := ⟨"市、县（区）民政、自然资源和规划、住房城乡建设、卫生健康、市场监管、发展改革、商务、应急、医保等部门", "依法履行监督管理职责", "加强信息共享和执法协作", []⟩
theorem rule_0e62bd00764a_37 (x : Record) :
    review check_0e62bd00764a_37 x = .missing ↔ gap check_0e62bd00764a_37 x :=
  missing_iff check_0e62bd00764a_37 x
example : tests check_0e62bd00764a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第六条（节选）　市、区人民政府及其有关部门应当加强思茅城区河道管理和保护的宣传教育，普及河道管理和保护的相关知识，引导公众自觉遵守河道管理和保护的法律、法规。
并列三项任务
-/
def check_c0f3b68a7826_6 : Rule := ⟨"市、区人民政府及其有关部门", "加强思茅城区河道管理和保护的宣传教育", "普及河道管理和保护的相关知识", ["引导公众自觉遵守河道管理和保护的法律、法规"]⟩
theorem rule_c0f3b68a7826_6 (x : Record) :
    review check_c0f3b68a7826_6 x = .missing ↔ gap check_c0f3b68a7826_6 x :=
  missing_iff check_c0f3b68a7826_6 x
example : tests check_c0f3b68a7826_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第二十三条（节选）　市人民政府、澜沧县人民政府应当加强文化景观保护区教育、医疗、道路等基础设施的建设，提升教育、医疗等社会公共服务质量，改善当地村民生产、生活条件，促进文化景观保护。
并列四项任务
-/
def check_a29d372d04ca_23 : Rule := ⟨"市人民政府、澜沧县人民政府", "加强文化景观保护区教育、医疗、道路等基础设施的建设", "提升教育、医疗等社会公共服务质量", ["改善当地村民生产、生活条件", "促进文化景观保护"]⟩
theorem rule_a29d372d04ca_23 (x : Record) :
    review check_a29d372d04ca_23 x = .missing ↔ gap check_a29d372d04ca_23 x :=
  missing_iff check_a29d372d04ca_23 x
example : tests check_a29d372d04ca_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第七条（节选）　市、县（区）人民政府及其文化和旅游行政部门应当组织开展茶马古道文化遗产资源调查，建立调查档案和数据库。
并列两项任务
-/
def check_a6f9c0e63912_7 : Rule := ⟨"市、县（区）人民政府及其文化和旅游行政部门", "组织开展茶马古道文化遗产资源调查", "建立调查档案和数据库", []⟩
theorem rule_a6f9c0e63912_7 (x : Record) :
    review check_a6f9c0e63912_7 x = .missing ↔ gap check_a6f9c0e63912_7 x :=
  missing_iff check_a6f9c0e63912_7 x
example : tests check_a6f9c0e63912_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
