import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十条（节选）　医院、幼儿园、学校等单位应当协助公安机关交通管理部门维护周边道路交通秩序。
明示主体的整句履行义务
-/
def check_709e18a77cb9_30 : Rule :=
  ⟨"医院、幼儿园、学校等单位", "医院、幼儿园、学校等单位", "", "协助公安机关交通管理部门维护周边道路交通秩序", .duty⟩
theorem rule_709e18a77cb9_30 (e : Evidence) :
    review check_709e18a77cb9_30 e = outcome check_709e18a77cb9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_30.context = .yes ∧ e.party check_709e18a77cb9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_30.action = .yes ∧ qualification check_709e18a77cb9_30 e = .yes :=
  review_iff check_709e18a77cb9_30 e
example : tests check_709e18a77cb9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十七条（节选）　发展改革部门应当会同公安、住房城乡建设、卫生健康等部门，建立停车服务收费管理的协调联动机制，定期组织对实行政府定价、政府指导价管理的停车服务收费标准进行评估，根据城市综合交通发展状况、区域停车泊位供需状况以及交通承载能力等因素，动态调整停车服务收费标准，报本级人民政府批准后向社会公布。
明示主体的整句履行义务
-/
def check_709e18a77cb9_37 : Rule :=
  ⟨"发展改革部门", "发展改革部门", "", "会同公安、住房城乡建设、卫生健康等部门，建立停车服务收费管理的协调联动机制，定期组织对实行政府定价、政府指导价管理的停车服务收费标准进行评估，根据城市综合交通发展状况、区域停车泊位供需状况以及交通承载能力等因素，动态调整停车服务收费标准，报本级人民政府批准后向社会公布", .duty⟩
theorem rule_709e18a77cb9_37 (e : Evidence) :
    review check_709e18a77cb9_37 e = outcome check_709e18a77cb9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_37.context = .yes ∧ e.party check_709e18a77cb9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_37.action = .yes ∧ qualification check_709e18a77cb9_37 e = .yes :=
  review_iff check_709e18a77cb9_37 e
example : tests check_709e18a77cb9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十六条（节选）　市、区（市）人民政府以及有关部门应当根据气象主管机构提供的灾害性天气发生、发展趋势信息和灾情发展情况，按照有关规定适时调整气象灾害响应级别或者作出解除气象灾害应急措施的决定，并向社会公布。
明示主体的整句履行义务
-/
def check_b8060134f688_36 : Rule :=
  ⟨"市、区（市）人民政府以及有关部门", "市、区（市）人民政府以及有关部门", "", "根据气象主管机构提供的灾害性天气发生、发展趋势信息和灾情发展情况，按照有关规定适时调整气象灾害响应级别或者作出解除气象灾害应急措施的决定，并向社会公布", .duty⟩
theorem rule_b8060134f688_36 (e : Evidence) :
    review check_b8060134f688_36 e = outcome check_b8060134f688_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8060134f688_36.context = .yes ∧ e.party check_b8060134f688_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8060134f688_36.action = .yes ∧ qualification check_b8060134f688_36 e = .yes :=
  review_iff check_b8060134f688_36 e
example : tests check_b8060134f688_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十五条（节选）　市、区(市)人民政府及其有关部门应当依托应急平台建立突发事件应对信息系统，及时收集、更新本区域、本行业的风险隐患数据、应急资源数据、动态监测数据等有关信息。
明示主体的整句履行义务
-/
def check_4cd48f082797_25 : Rule :=
  ⟨"市、区(市)人民政府及其有关部门", "市、区(市)人民政府及其有关部门", "", "依托应急平台建立突发事件应对信息系统，及时收集、更新本区域、本行业的风险隐患数据、应急资源数据、动态监测数据等有关信息", .duty⟩
theorem rule_4cd48f082797_25 (e : Evidence) :
    review check_4cd48f082797_25 e = outcome check_4cd48f082797_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_25.context = .yes ∧ e.party check_4cd48f082797_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_25.action = .yes ∧ qualification check_4cd48f082797_25 e = .yes :=
  review_iff check_4cd48f082797_25 e
example : tests check_4cd48f082797_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十六条（节选）　市人民政府及其相关部门、突发事件所在地人民政府以及供电、通信等单位应当立即启动相应级别的应急预案，及时组织指挥处置，尽快恢复轨道交通建设、运营。
明示主体的整句履行义务
-/
def check_b80a31a8a63a_46 : Rule :=
  ⟨"市人民政府及其相关部门、突发事件所在地人民政府以及供电、通信等单位", "市人民政府及其相关部门、突发事件所在地人民政府以及供电、通信等单位", "", "立即启动相应级别的应急预案，及时组织指挥处置，尽快恢复轨道交通建设、运营", .duty⟩
theorem rule_b80a31a8a63a_46 (e : Evidence) :
    review check_b80a31a8a63a_46 e = outcome check_b80a31a8a63a_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b80a31a8a63a_46.context = .yes ∧ e.party check_b80a31a8a63a_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b80a31a8a63a_46.action = .yes ∧ qualification check_b80a31a8a63a_46 e = .yes :=
  review_iff check_b80a31a8a63a_46 e
example : tests check_b80a31a8a63a_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十七条（节选）　工商、税务、公安、质量监督、环境保护、劳动保障、安全生产等行政管理部门和司法机关应当与有关国家金融管理部门建立信用信息共享机制，依法提供相关信用信息查询服务。
明示主体的整句履行义务
-/
def check_c7aa265ed432_27 : Rule :=
  ⟨"工商、税务、公安、质量监督、环境保护、劳动保障、安全生产等行政管理部门和司法机关", "工商、税务、公安、质量监督、环境保护、劳动保障、安全生产等行政管理部门和司法机关", "", "与有关国家金融管理部门建立信用信息共享机制，依法提供相关信用信息查询服务", .duty⟩
theorem rule_c7aa265ed432_27 (e : Evidence) :
    review check_c7aa265ed432_27 e = outcome check_c7aa265ed432_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7aa265ed432_27.context = .yes ∧ e.party check_c7aa265ed432_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7aa265ed432_27.action = .yes ∧ qualification check_c7aa265ed432_27 e = .yes :=
  review_iff check_c7aa265ed432_27 e
example : tests check_c7aa265ed432_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
