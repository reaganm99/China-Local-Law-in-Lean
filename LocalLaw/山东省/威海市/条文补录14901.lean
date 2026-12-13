import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第八条（节选）　市、县级市民政部门以及卫生健康部门应当建立和及时更新以老年人基本信息档案、电子健康档案、电子病历等为主要内容的老年人状况信息库。
明示主体的整句履行义务
-/
def check_f9d788f9021c_8 : Rule :=
  ⟨"市、县级市民政部门以及卫生健康部门", "市、县级市民政部门以及卫生健康部门", "", "建立和及时更新以老年人基本信息档案、电子健康档案、电子病历等为主要内容的老年人状况信息库", .duty⟩
theorem rule_f9d788f9021c_8 (e : Evidence) :
    review check_f9d788f9021c_8 e = outcome check_f9d788f9021c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d788f9021c_8.context = .yes ∧ e.party check_f9d788f9021c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d788f9021c_8.action = .yes ∧ qualification check_f9d788f9021c_8 e = .yes :=
  review_iff check_f9d788f9021c_8 e
example : tests check_f9d788f9021c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五十七条（节选）　各级民政、财政、人力资源社会保障和卫生健康等部门应当建立协调机制，共同研究解决老年人养老保障和公共服务等方面存在的问题。
明示主体的整句履行义务
-/
def check_f9d788f9021c_57 : Rule :=
  ⟨"各级民政、财政、人力资源社会保障和卫生健康等部门", "各级民政、财政、人力资源社会保障和卫生健康等部门", "", "建立协调机制，共同研究解决老年人养老保障和公共服务等方面存在的问题", .duty⟩
theorem rule_f9d788f9021c_57 (e : Evidence) :
    review check_f9d788f9021c_57 e = outcome check_f9d788f9021c_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d788f9021c_57.context = .yes ∧ e.party check_f9d788f9021c_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d788f9021c_57.action = .yes ∧ qualification check_f9d788f9021c_57 e = .yes :=
  review_iff check_f9d788f9021c_57 e
example : tests check_f9d788f9021c_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十一条（节选）　市、区（县级市）人民政府应当合理布局温泉资源产业，统筹推进温泉资源综合开发利用，培育多业态融合的温泉产业体系，支持在康养医疗、文化旅游、现代农业、工业制造以及产品研发成果转化应用等方面综合利用温泉资源。
明示主体的整句履行义务
-/
def check_5aebaae81f5b_21 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "合理布局温泉资源产业，统筹推进温泉资源综合开发利用，培育多业态融合的温泉产业体系，支持在康养医疗、文化旅游、现代农业、工业制造以及产品研发成果转化应用等方面综合利用温泉资源", .duty⟩
theorem rule_5aebaae81f5b_21 (e : Evidence) :
    review check_5aebaae81f5b_21 e = outcome check_5aebaae81f5b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5aebaae81f5b_21.context = .yes ∧ e.party check_5aebaae81f5b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5aebaae81f5b_21.action = .yes ∧ qualification check_5aebaae81f5b_21 e = .yes :=
  review_iff check_5aebaae81f5b_21 e
example : tests check_5aebaae81f5b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十八条（节选）　公安机关交通管理、交通运输和城市建设管理主管部门应当根据道路交通状况，在客运站点、公共交通枢纽、风景旅游区、商业聚集区、大型医疗机构、公共服务机构等人员集中区域划定营运车辆专用候客点，并设置显著标志。
明示主体的整句履行义务
-/
def check_a351da003a05_68 : Rule :=
  ⟨"公安机关交通管理、交通运输和城市建设管理主管部门", "公安机关交通管理、交通运输和城市建设管理主管部门", "", "根据道路交通状况，在客运站点、公共交通枢纽、风景旅游区、商业聚集区、大型医疗机构、公共服务机构等人员集中区域划定营运车辆专用候客点，并设置显著标志", .duty⟩
theorem rule_a351da003a05_68 (e : Evidence) :
    review check_a351da003a05_68 e = outcome check_a351da003a05_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_a351da003a05_68.context = .yes ∧ e.party check_a351da003a05_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a351da003a05_68.action = .yes ∧ qualification check_a351da003a05_68 e = .yes :=
  review_iff check_a351da003a05_68 e
example : tests check_a351da003a05_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十一条（节选）　有关市、区（县级市）人民政府和生态环境、水行政主管部门应当根据情况及时启动应急预案，采取有效措施，保障饮用水安全。
明示主体的整句履行义务
-/
def check_ccbaa8488601_31 : Rule :=
  ⟨"有关市、区（县级市）人民政府和生态环境、水行政主管部门", "有关市、区（县级市）人民政府和生态环境、水行政主管部门", "", "根据情况及时启动应急预案，采取有效措施，保障饮用水安全", .duty⟩
theorem rule_ccbaa8488601_31 (e : Evidence) :
    review check_ccbaa8488601_31 e = outcome check_ccbaa8488601_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccbaa8488601_31.context = .yes ∧ e.party check_ccbaa8488601_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccbaa8488601_31.action = .yes ∧ qualification check_ccbaa8488601_31 e = .yes :=
  review_iff check_ccbaa8488601_31 e
example : tests check_ccbaa8488601_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
