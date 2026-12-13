import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二十条（节选）　生产优质农产品的企业、农民专业合作经济组织，应当自行或者委托检测机构对农产品质量安全状况进行检测;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc943311556c_20 : Rule :=
  ⟨"生产优质农产品的企业、农民专业合作经济组织，", "本分句依上下文确定的适用主体", "", "自行或者委托检测机构对农产品质量安全状况进行检测", .duty⟩
theorem rule_bc943311556c_20 (e : Evidence) :
    review check_bc943311556c_20 e = outcome check_bc943311556c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc943311556c_20.context = .yes ∧ e.party check_bc943311556c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc943311556c_20.action = .yes ∧ qualification check_bc943311556c_20 e = .yes :=
  review_iff check_bc943311556c_20 e
example : tests check_bc943311556c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第八条（节选）　建（构）筑物的所有权人或者使用权人，应当保持建（构）筑物外立面完好、整洁，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9c2b5acbd204_8 : Rule :=
  ⟨"建（构）筑物的所有权人或者使用权人，", "本分句依上下文确定的适用主体", "", "保持建（构）筑物外立面完好、整洁", .duty⟩
theorem rule_9c2b5acbd204_8 (e : Evidence) :
    review check_9c2b5acbd204_8 e = outcome check_9c2b5acbd204_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_8.context = .yes ∧ e.party check_9c2b5acbd204_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_8.action = .yes ∧ qualification check_9c2b5acbd204_8 e = .yes :=
  review_iff check_9c2b5acbd204_8 e
example : tests check_9c2b5acbd204_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十七条（节选）　不得在乡村规划区内占用公共场所堆放粪便、柴草、垃圾等物品，或者在公共区域搭建厕所、畜禽圈舍、堆放杂物的其他设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9c2b5acbd204_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在乡村规划区内占用公共场所堆放粪便、柴草、垃圾等物品，或者在公共区域搭建厕所、畜禽圈舍、堆放杂物的其他设施", .ban⟩
theorem rule_9c2b5acbd204_27 (e : Evidence) :
    review check_9c2b5acbd204_27 e = outcome check_9c2b5acbd204_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b5acbd204_27.context = .yes ∧ e.party check_9c2b5acbd204_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b5acbd204_27.action = .yes ∧ qualification check_9c2b5acbd204_27 e = .yes :=
  review_iff check_9c2b5acbd204_27 e
example : tests check_9c2b5acbd204_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十四条（节选）　禁牧区由奇台县人民政府划定并公示，由景区管委会负责禁牧区草场管理，禁牧区外应当保持草畜平衡，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aa508585ef3c_14 : Rule :=
  ⟨"禁牧区由奇台县人民政府划定并公示，由景区管委会负责禁牧区草场管理，禁牧区外", "本分句依上下文确定的适用主体", "", "保持草畜平衡", .duty⟩
theorem rule_aa508585ef3c_14 (e : Evidence) :
    review check_aa508585ef3c_14 e = outcome check_aa508585ef3c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa508585ef3c_14.context = .yes ∧ e.party check_aa508585ef3c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa508585ef3c_14.action = .yes ∧ qualification check_aa508585ef3c_14 e = .yes :=
  review_iff check_aa508585ef3c_14 e
example : tests check_aa508585ef3c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
