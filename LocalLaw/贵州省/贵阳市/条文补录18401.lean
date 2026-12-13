import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第二十条（节选）　大中型公共场所的公共停车场和大型居住区的停车场，应当按照无障碍设施工程建设标准和不少于总停车位2%的比例，
首项明确行为的履行义务
-/
def check_064d3b7bbd89_20 : Rule :=
  ⟨"大中型公共场所的公共停车场和大型居住区的停车场，", "本分句依上下文确定的适用主体", "", "按照无障碍设施工程建设标准和不少于总停车位2%的比例", .duty⟩
theorem rule_064d3b7bbd89_20 (e : Evidence) :
    review check_064d3b7bbd89_20 e = outcome check_064d3b7bbd89_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_064d3b7bbd89_20.context = .yes ∧ e.party check_064d3b7bbd89_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_064d3b7bbd89_20.action = .yes ∧ qualification check_064d3b7bbd89_20 e = .yes :=
  review_iff check_064d3b7bbd89_20 e
example : tests check_064d3b7bbd89_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第十三条（节选）　业主提供建筑物进行承包、租赁或者委托经营、管理的，应当符合消防安全要求，
首项明确行为的履行义务
-/
def check_cf892b4be120_13 : Rule :=
  ⟨"业主提供建筑物进行承包、租赁或者委托经营、管理的，", "本分句依上下文确定的适用主体", "", "符合消防安全要求", .duty⟩
theorem rule_cf892b4be120_13 (e : Evidence) :
    review check_cf892b4be120_13 e = outcome check_cf892b4be120_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf892b4be120_13.context = .yes ∧ e.party check_cf892b4be120_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf892b4be120_13.action = .yes ∧ qualification check_cf892b4be120_13 e = .yes :=
  review_iff check_cf892b4be120_13 e
example : tests check_cf892b4be120_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十四条（节选）　社区戒毒康复人员家属或者其他监护人应当配合社区戒毒康复工作小组的工作，
首项明确行为的履行义务
-/
def check_454554ce01c4_34 : Rule :=
  ⟨"社区戒毒康复人员家属或者其他监护人", "本分句依上下文确定的适用主体", "", "配合社区戒毒康复工作小组的工作", .duty⟩
theorem rule_454554ce01c4_34 (e : Evidence) :
    review check_454554ce01c4_34 e = outcome check_454554ce01c4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_34.context = .yes ∧ e.party check_454554ce01c4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_34.action = .yes ∧ qualification check_454554ce01c4_34 e = .yes :=
  review_iff check_454554ce01c4_34 e
example : tests check_454554ce01c4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第四十九条（节选）　占用广场、公共停车场、住宅小区内的道路停放废弃车辆影响车辆、行人通行的，有关经营管理单位应当通知车辆所有人、管理人或者使用人及时处理，
首项明确行为的履行义务
-/
def check_ff29260a9f8b_49 : Rule :=
  ⟨"占用广场、公共停车场、住宅小区内的道路停放废弃车辆影响车辆、行人通行的", "有关经营管理单位", "", "通知车辆所有人、管理人或者使用人及时处理", .duty⟩
theorem rule_ff29260a9f8b_49 (e : Evidence) :
    review check_ff29260a9f8b_49 e = outcome check_ff29260a9f8b_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_49.context = .yes ∧ e.party check_ff29260a9f8b_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_49.action = .yes ∧ qualification check_ff29260a9f8b_49 e = .yes :=
  review_iff check_ff29260a9f8b_49 e
example : tests check_ff29260a9f8b_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第五十四条（节选）　公安交通主管部门应当建立健全道路交通安全诚信档案，
首项明确行为的履行义务
-/
def check_ff29260a9f8b_54 : Rule :=
  ⟨"本条适用范围与共同条件", "公安交通主管部门", "", "建立健全道路交通安全诚信档案", .duty⟩
theorem rule_ff29260a9f8b_54 (e : Evidence) :
    review check_ff29260a9f8b_54 e = outcome check_ff29260a9f8b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_54.context = .yes ∧ e.party check_ff29260a9f8b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_54.action = .yes ∧ qualification check_ff29260a9f8b_54 e = .yes :=
  review_iff check_ff29260a9f8b_54 e
example : tests check_ff29260a9f8b_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
