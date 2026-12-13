import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十八条（节选）　学校组织文艺、体育、庆典等大型活动，应当申明纪律，采取必要的安全防护措施，明确规定进出活动场所的顺序，并指派专人维持秩序。
同一事项的主体范围与履行义务
-/
def check_7833e3d77cd0_28 : Rule :=
  ⟨"学校组织文艺、体育、庆典等大型活动", "依原条核实的行为主体或事项", "", "申明纪律，采取必要的安全防护措施，明确规定进出活动场所的顺序，并指派专人维持秩序", .duty⟩
theorem rule_7833e3d77cd0_28 (e : Evidence) :
    review check_7833e3d77cd0_28 e = outcome check_7833e3d77cd0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7833e3d77cd0_28.context = .yes ∧ e.party check_7833e3d77cd0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7833e3d77cd0_28.action = .yes ∧ qualification check_7833e3d77cd0_28 e = .yes :=
  review_iff check_7833e3d77cd0_28 e
example : tests check_7833e3d77cd0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第七条（节选）　本市公共汽车、电车、轮渡客运线路（以下简称线路）的开辟和调整，应当根据城市公共客运交通发展规划，由市城市公共客运交通管理机构会同市公安交通管理等部门通过听证、论证等方式确定，并在实施之日的三日前向社会公布。
同一事项的主体范围与履行义务
-/
def check_1af9c50b099a_7 : Rule :=
  ⟨"本市公共汽车、电车、轮渡客运线路（以下简称线路）的开辟和调整", "依原条核实的行为主体或事项", "", "根据城市公共客运交通发展规划，由市城市公共客运交通管理机构会同市公安交通管理等部门通过听证、论证等方式确定，并在实施之日的三日前向社会公布", .duty⟩
theorem rule_1af9c50b099a_7 (e : Evidence) :
    review check_1af9c50b099a_7 e = outcome check_1af9c50b099a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1af9c50b099a_7.context = .yes ∧ e.party check_1af9c50b099a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1af9c50b099a_7.action = .yes ∧ qualification check_1af9c50b099a_7 e = .yes :=
  review_iff check_1af9c50b099a_7 e
example : tests check_1af9c50b099a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
