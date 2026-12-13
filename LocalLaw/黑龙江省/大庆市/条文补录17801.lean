import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十八条（节选）　自然人、法人和非法人组织对合法持有的数据，依法或者依约定享有数据经营权益，有权通过有偿或者无偿的方式对外提供数据。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7eb3b047e78_18 : Rule :=
  ⟨"自然人、法人和非法人组织对合法持有的数据，依法或者依约定享有数据经营权益，", "本分句依上下文确定的适用主体", "", "通过有偿或者无偿的方式对外提供数据", .right⟩
theorem rule_b7eb3b047e78_18 (e : Evidence) :
    review check_b7eb3b047e78_18 e = outcome check_b7eb3b047e78_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7eb3b047e78_18.context = .yes ∧ e.party check_b7eb3b047e78_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7eb3b047e78_18.action = .yes ∧ qualification check_b7eb3b047e78_18 e = .yes :=
  review_iff check_b7eb3b047e78_18 e
example : tests check_b7eb3b047e78_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十二条（节选）　7.旅游经营者、旅游从业人员根据法律法规和相关标准要求提供规范化的旅游服务，保护旅游资源和旅游环境，维护正常旅游秩序，引导旅游者安全、健康、文明、环保旅游，不得诱骗、强迫或者变相强迫旅游者购买商品、接受服务；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7db97db6278d_22 : Rule :=
  ⟨"7.旅游经营者、旅游从业人员根据法律法规和相关标准要求提供规范化的旅游服务，保护旅游资源和旅游环境，维护正常旅游秩序，引导旅游者安全、健康、文明、环保旅游，", "本分句依上下文确定的适用主体", "", "诱骗、强迫或者变相强迫旅游者购买商品、接受服务", .ban⟩
theorem rule_7db97db6278d_22 (e : Evidence) :
    review check_7db97db6278d_22 e = outcome check_7db97db6278d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7db97db6278d_22.context = .yes ∧ e.party check_7db97db6278d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7db97db6278d_22.action = .yes ∧ qualification check_7db97db6278d_22 e = .yes :=
  review_iff check_7db97db6278d_22 e
example : tests check_7db97db6278d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十三条（节选）　5.患者及其家属通过合法途径处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7db97db6278d_23 : Rule :=
  ⟨"5.患者及其家属通过合法途径处理医疗纠纷，", "本分句依上下文确定的适用主体", "", "侮辱、谩骂、威胁、殴打、挟持医务人员", .ban⟩
theorem rule_7db97db6278d_23 (e : Evidence) :
    review check_7db97db6278d_23 e = outcome check_7db97db6278d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7db97db6278d_23.context = .yes ∧ e.party check_7db97db6278d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7db97db6278d_23.action = .yes ∧ qualification check_7db97db6278d_23 e = .yes :=
  review_iff check_7db97db6278d_23 e
example : tests check_7db97db6278d_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
