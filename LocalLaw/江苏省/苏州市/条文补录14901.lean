import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十八条（节选）　交通运输、公安、数据、市场监督管理等部门应当采用网上办理、数据互通、联审联办等方式，提高办事效率，为客运出租汽车经营者、驾驶员办理注册、登记、变更等手续提供便利服务。
明示主体的整句履行义务
-/
def check_b777bb285ffe_28 : Rule :=
  ⟨"交通运输、公安、数据、市场监督管理等部门", "交通运输、公安、数据、市场监督管理等部门", "", "采用网上办理、数据互通、联审联办等方式，提高办事效率，为客运出租汽车经营者、驾驶员办理注册、登记、变更等手续提供便利服务", .duty⟩
theorem rule_b777bb285ffe_28 (e : Evidence) :
    review check_b777bb285ffe_28 e = outcome check_b777bb285ffe_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b777bb285ffe_28.context = .yes ∧ e.party check_b777bb285ffe_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b777bb285ffe_28.action = .yes ∧ qualification check_b777bb285ffe_28 e = .yes :=
  review_iff check_b777bb285ffe_28 e
example : tests check_b777bb285ffe_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十八条（节选）　车辆所有人或者经营人应当按照市政设施行政主管部门和公安机关交通管理部门的要求采取相应的保护措施，并承担由此所发生的费用。
明示主体的整句履行义务
-/
def check_8cac99031325_18 : Rule :=
  ⟨"车辆所有人或者经营人", "车辆所有人或者经营人", "", "按照市政设施行政主管部门和公安机关交通管理部门的要求采取相应的保护措施，并承担由此所发生的费用", .duty⟩
theorem rule_8cac99031325_18 (e : Evidence) :
    review check_8cac99031325_18 e = outcome check_8cac99031325_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cac99031325_18.context = .yes ∧ e.party check_8cac99031325_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cac99031325_18.action = .yes ∧ qualification check_8cac99031325_18 e = .yes :=
  review_iff check_8cac99031325_18 e
example : tests check_8cac99031325_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十二条（节选）　公安机关应当依法开展大型群众性活动的安全管理。
明示主体的整句履行义务
-/
def check_9dab65973c46_32 : Rule :=
  ⟨"公安机关", "公安机关", "", "依法开展大型群众性活动的安全管理", .duty⟩
theorem rule_9dab65973c46_32 (e : Evidence) :
    review check_9dab65973c46_32 e = outcome check_9dab65973c46_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_32.context = .yes ∧ e.party check_9dab65973c46_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_32.action = .yes ∧ qualification check_9dab65973c46_32 e = .yes :=
  review_iff check_9dab65973c46_32 e
example : tests check_9dab65973c46_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十三条（节选）　公安、住房和城乡建设、消防等部门和机构应当按照职责分工，做好出租房屋的治安管理、居住登记、租赁管理、消防等工作。
明示主体的整句履行义务
-/
def check_9dab65973c46_33 : Rule :=
  ⟨"公安、住房和城乡建设、消防等部门和机构", "公安、住房和城乡建设、消防等部门和机构", "", "按照职责分工，做好出租房屋的治安管理、居住登记、租赁管理、消防等工作", .duty⟩
theorem rule_9dab65973c46_33 (e : Evidence) :
    review check_9dab65973c46_33 e = outcome check_9dab65973c46_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_33.context = .yes ∧ e.party check_9dab65973c46_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_33.action = .yes ∧ qualification check_9dab65973c46_33 e = .yes :=
  review_iff check_9dab65973c46_33 e
example : tests check_9dab65973c46_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第六条（节选）　规划、国土资源、财政、市容市政（城市管理）、公安、消防、市场监督管理等部门应当按照各自职责，做好房屋使用安全管理相关工作，实施专项监督管理。
明示主体的整句履行义务
-/
def check_5d58f81c4c83_6 : Rule :=
  ⟨"规划、国土资源、财政、市容市政（城市管理）、公安、消防、市场监督管理等部门", "规划、国土资源、财政、市容市政（城市管理）、公安、消防、市场监督管理等部门", "", "按照各自职责，做好房屋使用安全管理相关工作，实施专项监督管理", .duty⟩
theorem rule_5d58f81c4c83_6 (e : Evidence) :
    review check_5d58f81c4c83_6 e = outcome check_5d58f81c4c83_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f81c4c83_6.context = .yes ∧ e.party check_5d58f81c4c83_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f81c4c83_6.action = .yes ∧ qualification check_5d58f81c4c83_6 e = .yes :=
  review_iff check_5d58f81c4c83_6 e
example : tests check_5d58f81c4c83_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十条（节选）　市、县级市（区）人民政府应当完善科技人才发展生态，建立一站式人才服务平台，为科技人才在企业设立、居住落户、社会保障、医疗健康、子女教育等方面提供便利高效服务。
明示主体的整句履行义务
-/
def check_89dce6e46fe9_40 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "完善科技人才发展生态，建立一站式人才服务平台，为科技人才在企业设立、居住落户、社会保障、医疗健康、子女教育等方面提供便利高效服务", .duty⟩
theorem rule_89dce6e46fe9_40 (e : Evidence) :
    review check_89dce6e46fe9_40 e = outcome check_89dce6e46fe9_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_89dce6e46fe9_40.context = .yes ∧ e.party check_89dce6e46fe9_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89dce6e46fe9_40.action = .yes ∧ qualification check_89dce6e46fe9_40 e = .yes :=
  review_iff check_89dce6e46fe9_40 e
example : tests check_89dce6e46fe9_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十六条（节选）　市、县级市（区）人民政府及其有关部门应当将心理援助内容纳入突发事件应急预案，组建突发事件心理危机干预队伍，定期开展培训和演练，发生突发事件后及时组织开展心理援助。
明示主体的整句履行义务
-/
def check_d5bf01dbb330_16 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", "市、县级市（区）人民政府及其有关部门", "", "将心理援助内容纳入突发事件应急预案，组建突发事件心理危机干预队伍，定期开展培训和演练，发生突发事件后及时组织开展心理援助", .duty⟩
theorem rule_d5bf01dbb330_16 (e : Evidence) :
    review check_d5bf01dbb330_16 e = outcome check_d5bf01dbb330_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5bf01dbb330_16.context = .yes ∧ e.party check_d5bf01dbb330_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5bf01dbb330_16.action = .yes ∧ qualification check_d5bf01dbb330_16 e = .yes :=
  review_iff check_d5bf01dbb330_16 e
example : tests check_d5bf01dbb330_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十一条（节选）　公安机关交通管理部门应当按照有关规定及时作出处理。
明示主体的整句履行义务
-/
def check_8c99fac24514_11 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "按照有关规定及时作出处理", .duty⟩
theorem rule_8c99fac24514_11 (e : Evidence) :
    review check_8c99fac24514_11 e = outcome check_8c99fac24514_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c99fac24514_11.context = .yes ∧ e.party check_8c99fac24514_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c99fac24514_11.action = .yes ∧ qualification check_8c99fac24514_11 e = .yes :=
  review_iff check_8c99fac24514_11 e
example : tests check_8c99fac24514_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
