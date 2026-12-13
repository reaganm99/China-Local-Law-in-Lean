import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第五十三条（节选）　本条例中下列用语的含义：（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、船舶加注站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等；（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民用户和非居民用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。
连续编号分项核对·列举事项的分项归属
-/
def check_bffdb70d1a41_53 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、船舶加注站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民用户和非居民用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具"]⟩
theorem rule_bffdb70d1a41_53 (e : Evidence) :
    confirmed check_bffdb70d1a41_53 e = true ↔ e.sameCase = true ∧ e.common check_bffdb70d1a41_53.head = .yes ∧
      (∃ s ∈ check_bffdb70d1a41_53.items, matched check_bffdb70d1a41_53 e s = true) ∧
      (requiresAll check_bffdb70d1a41_53.mode = true → ∀ s ∈ check_bffdb70d1a41_53.items, accounted check_bffdb70d1a41_53 e s = true) :=
  confirmed_iff check_bffdb70d1a41_53 e
set_option maxRecDepth 4096 in
example : tests check_bffdb70d1a41_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十一条（节选）　端砚石限制开采区内实施以下保护措施：（一）对端砚石资源实行计划开采、绿色开采、安全开采、有序开采，按照采矿许可证载明的生产规模进行开采；（二）采取科学合理的开采顺序、开采方法和选矿工艺，开采回采率、采矿贫化率和选矿回收率应当达到设计要求；（三）采矿权人应当建立管理台账，配合政府有关部门监管。
连续编号分项核对·列举事项的分项归属
-/
def check_a743344a668c_11 : Rule :=
  ⟨"端砚石限制开采区内实施以下保护措施：", .candidate, ["对端砚石资源实行计划开采、绿色开采、安全开采、有序开采，按照采矿许可证载明的生产规模进行开采", "采取科学合理的开采顺序、开采方法和选矿工艺，开采回采率、采矿贫化率和选矿回收率应当达到设计要求", "采矿权人应当建立管理台账，配合政府有关部门监管"]⟩
theorem rule_a743344a668c_11 (e : Evidence) :
    confirmed check_a743344a668c_11 e = true ↔ e.sameCase = true ∧ e.common check_a743344a668c_11.head = .yes ∧
      (∃ s ∈ check_a743344a668c_11.items, matched check_a743344a668c_11 e s = true) ∧
      (requiresAll check_a743344a668c_11.mode = true → ∀ s ∈ check_a743344a668c_11.items, accounted check_a743344a668c_11 e s = true) :=
  confirmed_iff check_a743344a668c_11 e
set_option maxRecDepth 4096 in
example : tests check_a743344a668c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十二条（节选）　端砚石限制勘查区实施以下保护措施：（一）使用科学合理的方法、技术开展勘查；（二）在勘查许可证规定的期限内完成勘查或者依法办理延续登记手续；（三）勘查完成后，及时汇交端砚石资源勘查成果档案资料。
连续编号分项核对·列举事项的分项归属
-/
def check_a743344a668c_12 : Rule :=
  ⟨"端砚石限制勘查区实施以下保护措施：", .candidate, ["使用科学合理的方法、技术开展勘查", "在勘查许可证规定的期限内完成勘查或者依法办理延续登记手续", "勘查完成后，及时汇交端砚石资源勘查成果档案资料"]⟩
theorem rule_a743344a668c_12 (e : Evidence) :
    confirmed check_a743344a668c_12 e = true ↔ e.sameCase = true ∧ e.common check_a743344a668c_12.head = .yes ∧
      (∃ s ∈ check_a743344a668c_12.items, matched check_a743344a668c_12 e s = true) ∧
      (requiresAll check_a743344a668c_12.mode = true → ∀ s ∈ check_a743344a668c_12.items, accounted check_a743344a668c_12 e s = true) :=
  confirmed_iff check_a743344a668c_12 e
set_option maxRecDepth 4096 in
example : tests check_a743344a668c_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
