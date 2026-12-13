import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第八条（节选）　公民有保护农业资源的义务，
明文义务的履行记录
-/
def check_fab2807a45f4_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "保护农业资源", .duty⟩
theorem rule_fab2807a45f4_8 (e : Evidence) :
    review check_fab2807a45f4_8 e = outcome check_fab2807a45f4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fab2807a45f4_8.context = .yes ∧ e.party check_fab2807a45f4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fab2807a45f4_8.action = .yes ∧ qualification check_fab2807a45f4_8 e = .yes :=
  review_iff check_fab2807a45f4_8 e
example : tests check_fab2807a45f4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十三条（节选）　集体资产经营者享有合同约定的经营权和收益权，有管理、保护集体资产和按照合同约定的用途合理利用集体资产的权利和义务。
明文权利的行使记录
-/
def check_5695f3c00412_13 : Rule :=
  ⟨"集体资产经营者享有合同约定的经营权和收益权，", "本分句依上下文确定的适用主体", "", "管理、保护集体资产和按照合同约定的用途合理利用集体资产", .right⟩
theorem rule_5695f3c00412_13 (e : Evidence) :
    review check_5695f3c00412_13 e = outcome check_5695f3c00412_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5695f3c00412_13.context = .yes ∧ e.party check_5695f3c00412_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5695f3c00412_13.action = .yes ∧ qualification check_5695f3c00412_13 e = .yes :=
  review_iff check_5695f3c00412_13 e
example : tests check_5695f3c00412_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十四条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_02b3454c6206_14 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_02b3454c6206_14 (e : Evidence) :
    review check_02b3454c6206_14 e = outcome check_02b3454c6206_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_02b3454c6206_14.context = .yes ∧ e.party check_02b3454c6206_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02b3454c6206_14.action = .yes ∧ qualification check_02b3454c6206_14 e = .yes :=
  review_iff check_02b3454c6206_14 e
example : tests check_02b3454c6206_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三条（节选）　职工依法享有平等就业和选择职业、取得劳动报酬、休息休假、获得劳动安全卫生保护、接受职业技能培训、享受社会保险和福利的权利；
明文权利的行使记录
-/
def check_8c9a21e0286c_3 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "平等就业和选择职业、取得劳动报酬、休息休假、获得劳动安全卫生保护、接受职业技能培训、享受社会保险和福利", .right⟩
theorem rule_8c9a21e0286c_3 (e : Evidence) :
    review check_8c9a21e0286c_3 e = outcome check_8c9a21e0286c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9a21e0286c_3.context = .yes ∧ e.party check_8c9a21e0286c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9a21e0286c_3.action = .yes ∧ qualification check_8c9a21e0286c_3 e = .yes :=
  review_iff check_8c9a21e0286c_3 e
example : tests check_8c9a21e0286c_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
