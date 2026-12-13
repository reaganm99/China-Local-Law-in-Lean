import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十六条（节选）　城市供水单位应当按照技术标准和规范，对其管理的供水设施进行检查维修，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1245f874bc44_16 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供水单位", "", "按照技术标准和规范，对其管理的供水设施进行检查维修", .duty⟩
theorem rule_1245f874bc44_16 (e : Evidence) :
    review check_1245f874bc44_16 e = outcome check_1245f874bc44_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1245f874bc44_16.context = .yes ∧ e.party check_1245f874bc44_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1245f874bc44_16.action = .yes ∧ qualification check_1245f874bc44_16 e = .yes :=
  review_iff check_1245f874bc44_16 e
example : tests check_1245f874bc44_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十五条（节选）　养殖、销售、屠宰和临时存养犬类，必须在指定场所进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4db21f02bdcc_15 : Rule :=
  ⟨"养殖、销售、屠宰和临时存养犬类，", "本分句依上下文确定的适用主体", "", "在指定场所进行", .duty⟩
theorem rule_4db21f02bdcc_15 (e : Evidence) :
    review check_4db21f02bdcc_15 e = outcome check_4db21f02bdcc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4db21f02bdcc_15.context = .yes ∧ e.party check_4db21f02bdcc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4db21f02bdcc_15.action = .yes ∧ qualification check_4db21f02bdcc_15 e = .yes :=
  review_iff check_4db21f02bdcc_15 e
example : tests check_4db21f02bdcc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
