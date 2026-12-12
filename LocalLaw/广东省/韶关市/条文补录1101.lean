import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十二条（节选）　县（市、区）人民政府应当组织对传统村落中留存的传统技艺、特色节庆、民间艺术、族谱家训、乡风民俗等文化遗产进行搜集、整理、研究，促进优秀传统文化传承与创新，推动传统村落文化遗产活态传承、保护和合理开发利用。
并列三项任务
-/
def check_da5f5b2408cd_22 : Rule := ⟨"县（市、区）人民政府", "组织对传统村落中留存的传统技艺、特色节庆、民间艺术、族谱家训、乡风民俗等文化遗产进行搜集、整理、研究", "促进优秀传统文化传承与创新", ["推动传统村落文化遗产活态传承、保护和合理开发利用"]⟩
theorem rule_da5f5b2408cd_22 (x : Record) :
    review check_da5f5b2408cd_22 x = .missing ↔ gap check_da5f5b2408cd_22 x :=
  missing_iff check_da5f5b2408cd_22 x
example : tests check_da5f5b2408cd_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十三条（节选）　县（市、区）人民政府应当运用互联网、物联网、人工智能等现代信息技术开展传统村落数字化建设，促进传统村落历史文化资源的共享、展示和传播。
并列两项任务
-/
def check_da5f5b2408cd_23 : Rule := ⟨"县（市、区）人民政府", "运用互联网、物联网、人工智能等现代信息技术开展传统村落数字化建设", "促进传统村落历史文化资源的共享、展示和传播", []⟩
theorem rule_da5f5b2408cd_23 (x : Record) :
    review check_da5f5b2408cd_23 x = .missing ↔ gap check_da5f5b2408cd_23 x :=
  missing_iff check_da5f5b2408cd_23 x
example : tests check_da5f5b2408cd_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十条（节选）　镇、民族乡人民政府应当设立宅基地和农村住房建设管理集中审批窗口，实行一站式限时办结。
并列两项任务
-/
def check_3b9c2e28eaf3_20 : Rule := ⟨"镇、民族乡人民政府", "设立宅基地和农村住房建设管理集中审批窗口", "实行一站式限时办结", []⟩
theorem rule_3b9c2e28eaf3_20 (x : Record) :
    review check_3b9c2e28eaf3_20 x = .missing ↔ gap check_3b9c2e28eaf3_20 x :=
  missing_iff check_3b9c2e28eaf3_20 x
example : tests check_3b9c2e28eaf3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十四条（节选）　县（市、区）人民政府应当加强农村电网建设，提升电气安全水平。
并列两项任务
-/
def check_61f57272cf02_14 : Rule := ⟨"县（市、区）人民政府", "加强农村电网建设", "提升电气安全水平", []⟩
theorem rule_61f57272cf02_14 (x : Record) :
    review check_61f57272cf02_14 x = .missing ↔ gap check_61f57272cf02_14 x :=
  missing_iff check_61f57272cf02_14 x
example : tests check_61f57272cf02_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十九条（节选）　市、县（市）人民政府环境卫生主管部门应当建立建筑垃圾处理企业信用评价制度，鼓励优先选择评价良好的企业处理建筑垃圾。
并列两项任务
-/
def check_48c968b262ab_29 : Rule := ⟨"市、县（市）人民政府环境卫生主管部门", "建立建筑垃圾处理企业信用评价制度", "鼓励优先选择评价良好的企业处理建筑垃圾", []⟩
theorem rule_48c968b262ab_29 (x : Record) :
    review check_48c968b262ab_29 x = .missing ↔ gap check_48c968b262ab_29 x :=
  missing_iff check_48c968b262ab_29 x
example : tests check_48c968b262ab_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第七条（节选）　市、县（市、区）人民政府有关部门应当采取多种形式普及燃气管理法律法规和安全知识，提高社会公众安全使用燃气意识。
并列两项任务
-/
def check_696130ab9e2d_7 : Rule := ⟨"市、县（市、区）人民政府有关部门", "采取多种形式普及燃气管理法律法规和安全知识", "提高社会公众安全使用燃气意识", []⟩
theorem rule_696130ab9e2d_7 (x : Record) :
    review check_696130ab9e2d_7 x = .missing ↔ gap check_696130ab9e2d_7 x :=
  missing_iff check_696130ab9e2d_7 x
example : tests check_696130ab9e2d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十四条（节选）　市、县（市、区）旅游行政主管部门应当制定与旅游发展规划相衔接的红色资源规划，指导和支持旅游企业开发红色旅游产品，推广红色旅游线路和服务。
并列三项任务
-/
def check_6ed8869a1378_34 : Rule := ⟨"市、县（市、区）旅游行政主管部门", "制定与旅游发展规划相衔接的红色资源规划", "指导和支持旅游企业开发红色旅游产品", ["推广红色旅游线路和服务"]⟩
theorem rule_6ed8869a1378_34 (x : Record) :
    review check_6ed8869a1378_34 x = .missing ↔ gap check_6ed8869a1378_34 x :=
  missing_iff check_6ed8869a1378_34 x
example : tests check_6ed8869a1378_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
