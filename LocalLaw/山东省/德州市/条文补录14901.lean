import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十七条（节选）　教育、人力资源社会保障部门应当将养老服务专业人才培养纳入教育培训规划，鼓励支持高等院校、职业学校、技工学校和培训机构开设老年医学、健康养老、康复、护理等养老服务相关专业或者培训项目，在养老服务组织、医疗卫生机构建立教学实习基地，培养养老服务专业人才。
明示主体的整句履行义务
-/
def check_ea2533851d58_47 : Rule :=
  ⟨"教育、人力资源社会保障部门", "教育、人力资源社会保障部门", "", "将养老服务专业人才培养纳入教育培训规划，鼓励支持高等院校、职业学校、技工学校和培训机构开设老年医学、健康养老、康复、护理等养老服务相关专业或者培训项目，在养老服务组织、医疗卫生机构建立教学实习基地，培养养老服务专业人才", .duty⟩
theorem rule_ea2533851d58_47 (e : Evidence) :
    review check_ea2533851d58_47 e = outcome check_ea2533851d58_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2533851d58_47.context = .yes ∧ e.party check_ea2533851d58_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2533851d58_47.action = .yes ∧ qualification check_ea2533851d58_47 e = .yes :=
  review_iff check_ea2533851d58_47 e
example : tests check_ea2533851d58_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十八条（节选）　人力资源社会保障、卫生健康、民政等部门应当依托社会培训机构、职业院校等对养老服务人员实施职业技能培训，按照规定落实培训费补贴政策。
明示主体的整句履行义务
-/
def check_ea2533851d58_48 : Rule :=
  ⟨"人力资源社会保障、卫生健康、民政等部门", "人力资源社会保障、卫生健康、民政等部门", "", "依托社会培训机构、职业院校等对养老服务人员实施职业技能培训，按照规定落实培训费补贴政策", .duty⟩
theorem rule_ea2533851d58_48 (e : Evidence) :
    review check_ea2533851d58_48 e = outcome check_ea2533851d58_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2533851d58_48.context = .yes ∧ e.party check_ea2533851d58_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2533851d58_48.action = .yes ∧ qualification check_ea2533851d58_48 e = .yes :=
  review_iff check_ea2533851d58_48 e
example : tests check_ea2533851d58_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立健全综合整治工作机制和协调联动机制，开展联合执法、重点监管等工作，及时制止、处理相关不文明行为。
明示主体的整句履行义务
-/
def check_ca88c5c4a100_33 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立健全综合整治工作机制和协调联动机制，开展联合执法、重点监管等工作，及时制止、处理相关不文明行为", .duty⟩
theorem rule_ca88c5c4a100_33 (e : Evidence) :
    review check_ca88c5c4a100_33 e = outcome check_ca88c5c4a100_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca88c5c4a100_33.context = .yes ∧ e.party check_ca88c5c4a100_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca88c5c4a100_33.action = .yes ∧ qualification check_ca88c5c4a100_33 e = .yes :=
  review_iff check_ca88c5c4a100_33 e
example : tests check_ca88c5c4a100_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
