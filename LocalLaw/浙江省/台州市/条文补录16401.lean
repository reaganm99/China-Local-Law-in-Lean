import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第三十二条（节选）　禁止在商住综合楼、居民住宅小区和写字楼内设立犬只经营性养殖、销售、寄养场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de02767fde9a_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在商住综合楼、居民住宅小区和写字楼内设立犬只经营性养殖、销售、寄养场所", .ban⟩
theorem rule_de02767fde9a_32 (e : Evidence) :
    review check_de02767fde9a_32 e = outcome check_de02767fde9a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_32.context = .yes ∧ e.party check_de02767fde9a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_32.action = .yes ∧ qualification check_de02767fde9a_32 e = .yes :=
  review_iff check_de02767fde9a_32 e
example : tests check_de02767fde9a_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第九条（节选）　自然人、法人和非法人组织应当爱护城市轨道交通设施设备，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b709531ec42e_9 : Rule :=
  ⟨"本条适用范围与共同条件", "自然人、法人和非法人组织", "", "爱护城市轨道交通设施设备", .duty⟩
theorem rule_b709531ec42e_9 (e : Evidence) :
    review check_b709531ec42e_9 e = outcome check_b709531ec42e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b709531ec42e_9.context = .yes ∧ e.party check_b709531ec42e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b709531ec42e_9.action = .yes ∧ qualification check_b709531ec42e_9 e = .yes :=
  review_iff check_b709531ec42e_9 e
example : tests check_b709531ec42e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十四条（节选）　老年人比较集中的社区应当适当提高配置标准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_173307afd12c_14 : Rule :=
  ⟨"老年人比较集中的社区", "本分句依上下文确定的适用主体", "", "适当提高配置标准", .duty⟩
theorem rule_173307afd12c_14 (e : Evidence) :
    review check_173307afd12c_14 e = outcome check_173307afd12c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_173307afd12c_14.context = .yes ∧ e.party check_173307afd12c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_173307afd12c_14.action = .yes ∧ qualification check_173307afd12c_14 e = .yes :=
  review_iff check_173307afd12c_14 e
example : tests check_173307afd12c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
