import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第四条（节选）　市、区人民政府、横琴新区和经济功能区管理委员会应当根据中国妇女发展纲要和本省的妇女发展相关规划，结合实际，制定本辖区的妇女发展规划，并将其纳入国民经济和社会发展计划。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_4 : Rule :=
  ⟨"市、区人民政府、横琴新区和经济功能区管理委员会", "市、区人民政府、横琴新区和经济功能区管理委员会", "", "根据中国妇女发展纲要和本省的妇女发展相关规划，结合实际，制定本辖区的妇女发展规划，并将其纳入国民经济和社会发展计划", .duty⟩
theorem rule_ccfc7a60feb6_4 (e : Evidence) :
    review check_ccfc7a60feb6_4 e = outcome check_ccfc7a60feb6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_4.context = .yes ∧ e.party check_ccfc7a60feb6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_4.action = .yes ∧ qualification check_ccfc7a60feb6_4 e = .yes :=
  review_iff check_ccfc7a60feb6_4 e
example : tests check_ccfc7a60feb6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第七条（节选）　民政、公安、人力资源和社会保障、教育、卫生健康、农业农村、司法行政等有关职能部门应当按各自的职责保障妇女权益。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_7 : Rule :=
  ⟨"民政、公安、人力资源和社会保障、教育、卫生健康、农业农村、司法行政等有关职能部门", "民政、公安、人力资源和社会保障、教育、卫生健康、农业农村、司法行政等有关职能部门", "", "按各自的职责保障妇女权益", .duty⟩
theorem rule_ccfc7a60feb6_7 (e : Evidence) :
    review check_ccfc7a60feb6_7 e = outcome check_ccfc7a60feb6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_7.context = .yes ∧ e.party check_ccfc7a60feb6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_7.action = .yes ∧ qualification check_ccfc7a60feb6_7 e = .yes :=
  review_iff check_ccfc7a60feb6_7 e
example : tests check_ccfc7a60feb6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第九条（节选）　市、区人民政府、横琴新区和经济功能区管理委员会应当建立性别平等和妇女发展综合评价指数，纳入各部门经济社会发展综合评价指标体系。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_9 : Rule :=
  ⟨"市、区人民政府、横琴新区和经济功能区管理委员会", "市、区人民政府、横琴新区和经济功能区管理委员会", "", "建立性别平等和妇女发展综合评价指数，纳入各部门经济社会发展综合评价指标体系", .duty⟩
theorem rule_ccfc7a60feb6_9 (e : Evidence) :
    review check_ccfc7a60feb6_9 e = outcome check_ccfc7a60feb6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_9.context = .yes ∧ e.party check_ccfc7a60feb6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_9.action = .yes ∧ qualification check_ccfc7a60feb6_9 e = .yes :=
  review_iff check_ccfc7a60feb6_9 e
example : tests check_ccfc7a60feb6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十八条（节选）　市卫生健康部门应当加强对提供免费婚前、孕期保健服务的医疗保健机构的监管。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_18 : Rule :=
  ⟨"市卫生健康部门", "市卫生健康部门", "", "加强对提供免费婚前、孕期保健服务的医疗保健机构的监管", .duty⟩
theorem rule_ccfc7a60feb6_18 (e : Evidence) :
    review check_ccfc7a60feb6_18 e = outcome check_ccfc7a60feb6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_18.context = .yes ∧ e.party check_ccfc7a60feb6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_18.action = .yes ∧ qualification check_ccfc7a60feb6_18 e = .yes :=
  review_iff check_ccfc7a60feb6_18 e
example : tests check_ccfc7a60feb6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十条（节选）　市、区卫生健康和民政部门应当通过辖区内居民委员会、村民委员会至少每两年组织当地三十五岁至五十九岁无用人单位的城乡低保户妇女和特殊困难妇女进行一次宫颈癌和乳腺癌检查。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_20 : Rule :=
  ⟨"市、区卫生健康和民政部门", "市、区卫生健康和民政部门", "", "通过辖区内居民委员会、村民委员会至少每两年组织当地三十五岁至五十九岁无用人单位的城乡低保户妇女和特殊困难妇女进行一次宫颈癌和乳腺癌检查", .duty⟩
theorem rule_ccfc7a60feb6_20 (e : Evidence) :
    review check_ccfc7a60feb6_20 e = outcome check_ccfc7a60feb6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_20.context = .yes ∧ e.party check_ccfc7a60feb6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_20.action = .yes ∧ qualification check_ccfc7a60feb6_20 e = .yes :=
  review_iff check_ccfc7a60feb6_20 e
example : tests check_ccfc7a60feb6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十二条（节选）　居民委员会、村民委员会应当宣传贯彻男女平等的国策，引导居民、村民合法合理自治。
明示主体的整句履行义务
-/
def check_ccfc7a60feb6_22 : Rule :=
  ⟨"居民委员会、村民委员会", "居民委员会、村民委员会", "", "宣传贯彻男女平等的国策，引导居民、村民合法合理自治", .duty⟩
theorem rule_ccfc7a60feb6_22 (e : Evidence) :
    review check_ccfc7a60feb6_22 e = outcome check_ccfc7a60feb6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_22.context = .yes ∧ e.party check_ccfc7a60feb6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_22.action = .yes ∧ qualification check_ccfc7a60feb6_22 e = .yes :=
  review_iff check_ccfc7a60feb6_22 e
example : tests check_ccfc7a60feb6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
