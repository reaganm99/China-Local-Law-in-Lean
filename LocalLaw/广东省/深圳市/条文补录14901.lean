import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十七条（节选）　市公安交管部门应当根据各类停车场需要具备的各类设施条件和运营管理制度制定具体规范。
明示主体的整句履行义务
-/
def check_e77d893e5646_17 : Rule :=
  ⟨"市公安交管部门", "市公安交管部门", "", "根据各类停车场需要具备的各类设施条件和运营管理制度制定具体规范", .duty⟩
theorem rule_e77d893e5646_17 (e : Evidence) :
    review check_e77d893e5646_17 e = outcome check_e77d893e5646_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77d893e5646_17.context = .yes ∧ e.party check_e77d893e5646_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77d893e5646_17.action = .yes ∧ qualification check_e77d893e5646_17 e = .yes :=
  review_iff check_e77d893e5646_17 e
example : tests check_e77d893e5646_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十九条（节选）　市、区安全管理委员会以及有关部门应当对管辖范围内发生各类重大伤亡事故或者产生重大影响的事故单位及其负责人进行警示教育。
明示主体的整句履行义务
-/
def check_622b7411ad0a_19 : Rule :=
  ⟨"市、区安全管理委员会以及有关部门", "市、区安全管理委员会以及有关部门", "", "对管辖范围内发生各类重大伤亡事故或者产生重大影响的事故单位及其负责人进行警示教育", .duty⟩
theorem rule_622b7411ad0a_19 (e : Evidence) :
    review check_622b7411ad0a_19 e = outcome check_622b7411ad0a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_19.context = .yes ∧ e.party check_622b7411ad0a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_19.action = .yes ∧ qualification check_622b7411ad0a_19 e = .yes :=
  review_iff check_622b7411ad0a_19 e
example : tests check_622b7411ad0a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十三条（节选）　市防汛防旱防风指挥机构、水行政主管部门应当加强与东莞市人民政府有关部门对茅洲河流域防洪减灾的应急联动，在制定暴雨洪水灾害应急预案时加强沟通，定期组织应急演练，建立健全泄洪提前通报机制，统筹流域防洪协同调度。
明示主体的整句履行义务
-/
def check_2a2904070819_13 : Rule :=
  ⟨"市防汛防旱防风指挥机构、水行政主管部门", "市防汛防旱防风指挥机构、水行政主管部门", "", "加强与东莞市人民政府有关部门对茅洲河流域防洪减灾的应急联动，在制定暴雨洪水灾害应急预案时加强沟通，定期组织应急演练，建立健全泄洪提前通报机制，统筹流域防洪协同调度", .duty⟩
theorem rule_2a2904070819_13 (e : Evidence) :
    review check_2a2904070819_13 e = outcome check_2a2904070819_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a2904070819_13.context = .yes ∧ e.party check_2a2904070819_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a2904070819_13.action = .yes ∧ qualification check_2a2904070819_13 e = .yes :=
  review_iff check_2a2904070819_13 e
example : tests check_2a2904070819_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
