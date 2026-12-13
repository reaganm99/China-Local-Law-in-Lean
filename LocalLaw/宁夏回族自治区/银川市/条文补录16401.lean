import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十一条（节选）　未经验收或者验收不合格的市政设施，不得移交市政设施主管部门，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bf4c1a855f11_11 : Rule :=
  ⟨"未经验收或者验收不合格的市政设施，", "本分句依上下文确定的适用主体", "", "移交市政设施主管部门", .ban⟩
theorem rule_bf4c1a855f11_11 (e : Evidence) :
    review check_bf4c1a855f11_11 e = outcome check_bf4c1a855f11_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf4c1a855f11_11.context = .yes ∧ e.party check_bf4c1a855f11_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf4c1a855f11_11.action = .yes ∧ qualification check_bf4c1a855f11_11 e = .yes :=
  review_iff check_bf4c1a855f11_11 e
example : tests check_bf4c1a855f11_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第三十条（节选）　建筑物所有权人或者使用权人应当保证建筑用能系统的正常运行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7a9044e63150_30 : Rule :=
  ⟨"本条适用范围与共同条件", "建筑物所有权人或者使用权人", "", "保证建筑用能系统的正常运行", .duty⟩
theorem rule_7a9044e63150_30 (e : Evidence) :
    review check_7a9044e63150_30 e = outcome check_7a9044e63150_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9044e63150_30.context = .yes ∧ e.party check_7a9044e63150_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9044e63150_30.action = .yes ∧ qualification check_7a9044e63150_30 e = .yes :=
  review_iff check_7a9044e63150_30 e
example : tests check_7a9044e63150_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十条（节选）　禁止畜禽养殖场利用未经无害化处理的餐厨垃圾饲喂畜禽。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ae426393193_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "畜禽养殖场利用未经无害化处理的餐厨垃圾饲喂畜禽", .ban⟩
theorem rule_9ae426393193_20 (e : Evidence) :
    review check_9ae426393193_20 e = outcome check_9ae426393193_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ae426393193_20.context = .yes ∧ e.party check_9ae426393193_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ae426393193_20.action = .yes ∧ qualification check_9ae426393193_20 e = .yes :=
  review_iff check_9ae426393193_20 e
example : tests check_9ae426393193_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
