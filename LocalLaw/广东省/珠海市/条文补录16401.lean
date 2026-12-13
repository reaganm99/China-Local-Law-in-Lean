import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十四条（节选）　夫妻对共同所有的财产有平等的处理权，未经协商一致，任何一方不得擅自将夫妻共同所有的不动产、汽车等需登记的动产登记在自己一方名下，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ccfc7a60feb6_24 : Rule :=
  ⟨"夫妻对共同所有的财产有平等的处理权，未经协商一致，任何一方", "本分句依上下文确定的适用主体", "", "擅自将夫妻共同所有的不动产、汽车等需登记的动产登记在自己一方名下", .ban⟩
theorem rule_ccfc7a60feb6_24 (e : Evidence) :
    review check_ccfc7a60feb6_24 e = outcome check_ccfc7a60feb6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_24.context = .yes ∧ e.party check_ccfc7a60feb6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_24.action = .yes ∧ qualification check_ccfc7a60feb6_24 e = .yes :=
  review_iff check_ccfc7a60feb6_24 e
example : tests check_ccfc7a60feb6_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第八条（节选）　不得在住宅楼设立本条例规定的服务项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6fe909cd165b_8 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在住宅楼设立本条例规定的服务项目", .ban⟩
theorem rule_6fe909cd165b_8 (e : Evidence) :
    review check_6fe909cd165b_8 e = outcome check_6fe909cd165b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fe909cd165b_8.context = .yes ∧ e.party check_6fe909cd165b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fe909cd165b_8.action = .yes ∧ qualification check_6fe909cd165b_8 e = .yes :=
  review_iff check_6fe909cd165b_8 e
example : tests check_6fe909cd165b_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十七条（节选）　不得利用职权，限定他人接受指定的港口经营人提供的服务或者限制其他经营人合法的经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ad8bd349c7e_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用职权，限定他人接受指定的港口经营人提供的服务或者限制其他经营人合法的经营活动", .ban⟩
theorem rule_4ad8bd349c7e_27 (e : Evidence) :
    review check_4ad8bd349c7e_27 e = outcome check_4ad8bd349c7e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ad8bd349c7e_27.context = .yes ∧ e.party check_4ad8bd349c7e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ad8bd349c7e_27.action = .yes ∧ qualification check_4ad8bd349c7e_27 e = .yes :=
  review_iff check_4ad8bd349c7e_27 e
example : tests check_4ad8bd349c7e_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
