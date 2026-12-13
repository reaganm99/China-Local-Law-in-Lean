import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十一条（节选）　市、县（市、区）精神文明建设工作机构应当建立由公安、教育、民政、交通运输、城市管理、生态环境、卫生健康、农业农村、应急管理、市场监督管理、文化旅游、自然资源和规划、住房和城乡建设、互联网信息管理等部门参加的文明行为促进工作联动机制，开展联合检查、联合执法、集中治理等工作。
明示主体的整句履行义务
-/
def check_5c08062ae83b_21 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", "市、县（市、区）精神文明建设工作机构", "", "建立由公安、教育、民政、交通运输、城市管理、生态环境、卫生健康、农业农村、应急管理、市场监督管理、文化旅游、自然资源和规划、住房和城乡建设、互联网信息管理等部门参加的文明行为促进工作联动机制，开展联合检查、联合执法、集中治理等工作", .duty⟩
theorem rule_5c08062ae83b_21 (e : Evidence) :
    review check_5c08062ae83b_21 e = outcome check_5c08062ae83b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c08062ae83b_21.context = .yes ∧ e.party check_5c08062ae83b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c08062ae83b_21.action = .yes ∧ qualification check_5c08062ae83b_21 e = .yes :=
  review_iff check_5c08062ae83b_21 e
example : tests check_5c08062ae83b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十条（节选）　市、县（市）、南岳区人民政府城市管理主管部门应当在公共停车设施专项规划的基础上，会同发展和改革、自然资源、住房和城乡建设、公安机关交通管理等部门，组织编制本行政区域公共停车设施年度建设计划，并报本级人民政府批准后实施。
明示主体的整句履行义务
-/
def check_6354d1eb0403_10 : Rule :=
  ⟨"市、县（市）、南岳区人民政府城市管理主管部门", "市、县（市）、南岳区人民政府城市管理主管部门", "", "在公共停车设施专项规划的基础上，会同发展和改革、自然资源、住房和城乡建设、公安机关交通管理等部门，组织编制本行政区域公共停车设施年度建设计划，并报本级人民政府批准后实施", .duty⟩
theorem rule_6354d1eb0403_10 (e : Evidence) :
    review check_6354d1eb0403_10 e = outcome check_6354d1eb0403_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6354d1eb0403_10.context = .yes ∧ e.party check_6354d1eb0403_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6354d1eb0403_10.action = .yes ∧ qualification check_6354d1eb0403_10 e = .yes :=
  review_iff check_6354d1eb0403_10 e
example : tests check_6354d1eb0403_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十二条（节选）　市人民政府城市管理主管部门应当会同公安机关交通管理部门建立全市统一的停车综合管理服务系统，及时采集、整理和更新公共停车设施、向社会提供服务的专用停车设施、道路临时停车泊位的信息，向社会公众提供车位查询、车位预约、停车引导、泊位共享、收费标准、电子支付等服务，实现资源共享和供需快速匹配，促进动静态交通和谐运转。
明示主体的整句履行义务
-/
def check_6354d1eb0403_22 : Rule :=
  ⟨"市人民政府城市管理主管部门", "市人民政府城市管理主管部门", "", "会同公安机关交通管理部门建立全市统一的停车综合管理服务系统，及时采集、整理和更新公共停车设施、向社会提供服务的专用停车设施、道路临时停车泊位的信息，向社会公众提供车位查询、车位预约、停车引导、泊位共享、收费标准、电子支付等服务，实现资源共享和供需快速匹配，促进动静态交通和谐运转", .duty⟩
theorem rule_6354d1eb0403_22 (e : Evidence) :
    review check_6354d1eb0403_22 e = outcome check_6354d1eb0403_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6354d1eb0403_22.context = .yes ∧ e.party check_6354d1eb0403_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6354d1eb0403_22.action = .yes ∧ qualification check_6354d1eb0403_22 e = .yes :=
  review_iff check_6354d1eb0403_22 e
example : tests check_6354d1eb0403_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第三十三条（节选）　市、县（市、区）人民政府公安机关交通管理、城市管理、市场监督管理、自然资源等部门及消防救援机构应当在停车管理联动指导协调机构的指导下，建立依法委托、协助取证、信息共享、案情通报、案件移送的联合执法机制，提升管理水平，加强综合治理。
明示主体的整句履行义务
-/
def check_6354d1eb0403_33 : Rule :=
  ⟨"市、县（市、区）人民政府公安机关交通管理、城市管理、市场监督管理、自然资源等部门及消防救援机构", "市、县（市、区）人民政府公安机关交通管理、城市管理、市场监督管理、自然资源等部门及消防救援机构", "", "在停车管理联动指导协调机构的指导下，建立依法委托、协助取证、信息共享、案情通报、案件移送的联合执法机制，提升管理水平，加强综合治理", .duty⟩
theorem rule_6354d1eb0403_33 (e : Evidence) :
    review check_6354d1eb0403_33 e = outcome check_6354d1eb0403_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6354d1eb0403_33.context = .yes ∧ e.party check_6354d1eb0403_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6354d1eb0403_33.action = .yes ∧ qualification check_6354d1eb0403_33 e = .yes :=
  review_iff check_6354d1eb0403_33 e
example : tests check_6354d1eb0403_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
