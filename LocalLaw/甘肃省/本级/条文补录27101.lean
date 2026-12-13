import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三十一条（节选）　实施中医药教育的高等学校、中等职业学校和其他教育机构应当加强中医药经典理论和中医药临床实践教育，体现中医药学科特色，符合中医药学科发展规律。
整句前提与履行义务
-/
def check_67c369af68a3_31 : Rule :=
  ⟨"实施中医药教育的高等学校、中等职业学校和其他教育机构", "实施中医药教育的高等学校、中等职业学校和其他教育机构", "", "加强中医药经典理论和中医药临床实践教育，体现中医药学科特色，符合中医药学科发展规律", .duty⟩
theorem rule_67c369af68a3_31 (e : Evidence) :
    review check_67c369af68a3_31 e = outcome check_67c369af68a3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_31.context = .yes ∧ e.party check_67c369af68a3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_31.action = .yes ∧ qualification check_67c369af68a3_31 e = .yes :=
  review_iff check_67c369af68a3_31 e
example : tests check_67c369af68a3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十三条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全家庭暴力典型案例的收集、整理和发布制度，开展以案释法工作或者警示教育活动。
整句前提与履行义务
-/
def check_861fa29a8974_13 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门", "人民法院、人民检察院、公安机关、司法行政部门", "", "建立健全家庭暴力典型案例的收集、整理和发布制度，开展以案释法工作或者警示教育活动", .duty⟩
theorem rule_861fa29a8974_13 (e : Evidence) :
    review check_861fa29a8974_13 e = outcome check_861fa29a8974_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_13.context = .yes ∧ e.party check_861fa29a8974_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_13.action = .yes ∧ qualification check_861fa29a8974_13 e = .yes :=
  review_iff check_861fa29a8974_13 e
example : tests check_861fa29a8974_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十一条（节选）　县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门，人民法院、人民检察院以及妇女联合会等单位应当根据各自职能，依法做好反家庭暴力信息数据的采集、统计、分析研判等工作，将家庭纠纷、家庭暴力排查处置等信息及时纳入社会治安综合治理信息系统，实现反家庭暴力信息资源共享。
整句前提与履行义务
-/
def check_861fa29a8974_21 : Rule :=
  ⟨"县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门", "人民法院、人民检察院以及妇女联合会等单位", "", "根据各自职能，依法做好反家庭暴力信息数据的采集、统计、分析研判等工作，将家庭纠纷、家庭暴力排查处置等信息及时纳入社会治安综合治理信息系统，实现反家庭暴力信息资源共享", .duty⟩
theorem rule_861fa29a8974_21 (e : Evidence) :
    review check_861fa29a8974_21 e = outcome check_861fa29a8974_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_21.context = .yes ∧ e.party check_861fa29a8974_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_21.action = .yes ∧ qualification check_861fa29a8974_21 e = .yes :=
  review_iff check_861fa29a8974_21 e
example : tests check_861fa29a8974_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
