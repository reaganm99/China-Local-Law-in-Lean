import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第十四条（节选）　公安、民政、劳动和社会保障等行政管理部门应当对暂住人口、失业人员和再就业培训人员进行法制宣传教育。
明示主体的整句履行义务
-/
def check_f7b7ac4345d5_14 : Rule :=
  ⟨"公安、民政、劳动和社会保障等行政管理部门", "公安、民政、劳动和社会保障等行政管理部门", "", "对暂住人口、失业人员和再就业培训人员进行法制宣传教育", .duty⟩
theorem rule_f7b7ac4345d5_14 (e : Evidence) :
    review check_f7b7ac4345d5_14 e = outcome check_f7b7ac4345d5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7b7ac4345d5_14.context = .yes ∧ e.party check_f7b7ac4345d5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7b7ac4345d5_14.action = .yes ∧ qualification check_f7b7ac4345d5_14 e = .yes :=
  review_iff check_f7b7ac4345d5_14 e
example : tests check_f7b7ac4345d5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门应当做好消防宣传教育工作，因地制宜建立消防科普教育站点，为公众提供消防知识宣传、应急技能体验、火灾案例警示等消防安全教育服务，提升全民消防安全意识与自防自救能力。
明示主体的整句履行义务
-/
def check_1fe73089caaf_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "做好消防宣传教育工作，因地制宜建立消防科普教育站点，为公众提供消防知识宣传、应急技能体验、火灾案例警示等消防安全教育服务，提升全民消防安全意识与自防自救能力", .duty⟩
theorem rule_1fe73089caaf_32 (e : Evidence) :
    review check_1fe73089caaf_32 e = outcome check_1fe73089caaf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe73089caaf_32.context = .yes ∧ e.party check_1fe73089caaf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe73089caaf_32.action = .yes ∧ qualification check_1fe73089caaf_32 e = .yes :=
  review_iff check_1fe73089caaf_32 e
example : tests check_1fe73089caaf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四十一条（节选）　燃气管理部门和安监、公安、质监、交通、建设、商务、城管等部门应当依法按照职责开展燃气安全管理工作。
明示主体的整句履行义务
-/
def check_4188d2d5268c_41 : Rule :=
  ⟨"燃气管理部门和安监、公安、质监、交通、建设、商务、城管等部门", "燃气管理部门和安监、公安、质监、交通、建设、商务、城管等部门", "", "依法按照职责开展燃气安全管理工作", .duty⟩
theorem rule_4188d2d5268c_41 (e : Evidence) :
    review check_4188d2d5268c_41 e = outcome check_4188d2d5268c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4188d2d5268c_41.context = .yes ∧ e.party check_4188d2d5268c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4188d2d5268c_41.action = .yes ∧ qualification check_4188d2d5268c_41 e = .yes :=
  review_iff check_4188d2d5268c_41 e
example : tests check_4188d2d5268c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第四十五条（节选）　物业管理委员会可以持镇人民政府、街道办事处出具的成立证明，向公安机关申请刻制物业管理委员会专用印章，并开设基本存款账户。
明示主体的整句选择办理
-/
def check_82d30cd49249_45 : Rule :=
  ⟨"物业管理委员会", "物业管理委员会", "", "持镇人民政府、街道办事处出具的成立证明，向公安机关申请刻制物业管理委员会专用印章，并开设基本存款账户", .choice⟩
theorem rule_82d30cd49249_45 (e : Evidence) :
    review check_82d30cd49249_45 e = outcome check_82d30cd49249_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_82d30cd49249_45.context = .yes ∧ e.party check_82d30cd49249_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82d30cd49249_45.action = .yes ∧ qualification check_82d30cd49249_45 e = .yes :=
  review_iff check_82d30cd49249_45 e
example : tests check_82d30cd49249_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十条（节选）　人民警察、消防队员、保安、导游、体育教师、校医以及公共交通工具驾驶员、乘务员等人员所在单位应当会同社会急救医疗指挥机构、红十字会等，定期组织开展医疗急救培训。
明示主体的整句履行义务
-/
def check_584a32c36a02_30 : Rule :=
  ⟨"人民警察、消防队员、保安、导游、体育教师、校医以及公共交通工具驾驶员、乘务员等人员所在单位", "人民警察、消防队员、保安、导游、体育教师、校医以及公共交通工具驾驶员、乘务员等人员所在单位", "", "会同社会急救医疗指挥机构、红十字会等，定期组织开展医疗急救培训", .duty⟩
theorem rule_584a32c36a02_30 (e : Evidence) :
    review check_584a32c36a02_30 e = outcome check_584a32c36a02_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_584a32c36a02_30.context = .yes ∧ e.party check_584a32c36a02_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584a32c36a02_30.action = .yes ∧ qualification check_584a32c36a02_30 e = .yes :=
  review_iff check_584a32c36a02_30 e
example : tests check_584a32c36a02_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
