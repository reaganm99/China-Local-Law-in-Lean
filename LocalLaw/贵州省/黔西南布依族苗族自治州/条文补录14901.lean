import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第八条（节选）　万峰湖保护区域县级以上人民代表大会常务委员会、人民政府、司法机关应当与周边地区同级机关协商建立跨行政区域的综合协调、监督检查、协同管理、产业发展、联合执法、应急联动、信息共享等合作机制。
明示主体的整句履行义务
-/
def check_aa39033faa96_8 : Rule :=
  ⟨"万峰湖保护区域县级以上人民代表大会常务委员会、人民政府、司法机关", "万峰湖保护区域县级以上人民代表大会常务委员会、人民政府、司法机关", "", "与周边地区同级机关协商建立跨行政区域的综合协调、监督检查、协同管理、产业发展、联合执法、应急联动、信息共享等合作机制", .duty⟩
theorem rule_aa39033faa96_8 (e : Evidence) :
    review check_aa39033faa96_8 e = outcome check_aa39033faa96_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_8.context = .yes ∧ e.party check_aa39033faa96_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_8.action = .yes ∧ qualification check_aa39033faa96_8 e = .yes :=
  review_iff check_aa39033faa96_8 e
example : tests check_aa39033faa96_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十三条（节选）　县级以上人民政府林业行政主管部门和农业行政主管部门应当按照各自分工有计划地开展古茶树种质资源调查、收集、整理、鉴定、登记、保存、交流和利用工作。
明示主体的整句履行义务
-/
def check_6ef9ae6f3ce0_13 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门和农业行政主管部门", "县级以上人民政府林业行政主管部门和农业行政主管部门", "", "按照各自分工有计划地开展古茶树种质资源调查、收集、整理、鉴定、登记、保存、交流和利用工作", .duty⟩
theorem rule_6ef9ae6f3ce0_13 (e : Evidence) :
    review check_6ef9ae6f3ce0_13 e = outcome check_6ef9ae6f3ce0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ef9ae6f3ce0_13.context = .yes ∧ e.party check_6ef9ae6f3ce0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ef9ae6f3ce0_13.action = .yes ∧ qualification check_6ef9ae6f3ce0_13 e = .yes :=
  review_iff check_6ef9ae6f3ce0_13 e
example : tests check_6ef9ae6f3ce0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
