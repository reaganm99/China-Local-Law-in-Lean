import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十二条（节选）　利用水库水域从事水产养殖的，应当符合水功能区划、水库开发利用规划、渔业养殖规划和水质保护目标的要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63b72d68c5c6_22 : Rule :=
  ⟨"利用水库水域从事水产养殖的，", "本分句依上下文确定的适用主体", "", "符合水功能区划、水库开发利用规划、渔业养殖规划和水质保护目标的要求", .duty⟩
theorem rule_63b72d68c5c6_22 (e : Evidence) :
    review check_63b72d68c5c6_22 e = outcome check_63b72d68c5c6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b72d68c5c6_22.context = .yes ∧ e.party check_63b72d68c5c6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b72d68c5c6_22.action = .yes ∧ qualification check_63b72d68c5c6_22 e = .yes :=
  review_iff check_63b72d68c5c6_22 e
example : tests check_63b72d68c5c6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十三条（节选）　安福县人民政府和安福武功山管委会应当保护吉安武功山景区生态系统的完整性和生物的多样性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c5f80e3536d_23 : Rule :=
  ⟨"安福县人民政府和安福武功山管委会", "本分句依上下文确定的适用主体", "", "保护吉安武功山景区生态系统的完整性和生物的多样性", .duty⟩
theorem rule_1c5f80e3536d_23 (e : Evidence) :
    review check_1c5f80e3536d_23 e = outcome check_1c5f80e3536d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c5f80e3536d_23.context = .yes ∧ e.party check_1c5f80e3536d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c5f80e3536d_23.action = .yes ∧ qualification check_1c5f80e3536d_23 e = .yes :=
  review_iff check_1c5f80e3536d_23 e
example : tests check_1c5f80e3536d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十六条（节选）　禁止违反武功山风景名胜区规划,在吉安武功山景区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c5f80e3536d_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反武功山风景名胜区规划,在吉安武功山景区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物", .ban⟩
theorem rule_1c5f80e3536d_26 (e : Evidence) :
    review check_1c5f80e3536d_26 e = outcome check_1c5f80e3536d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c5f80e3536d_26.context = .yes ∧ e.party check_1c5f80e3536d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c5f80e3536d_26.action = .yes ∧ qualification check_1c5f80e3536d_26 e = .yes :=
  review_iff check_1c5f80e3536d_26 e
example : tests check_1c5f80e3536d_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
