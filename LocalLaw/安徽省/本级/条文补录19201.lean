import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二条（节选）　残疾人在政治、经济、文化、社会和家庭生活等方面享有同其他公民平等的权利。
明文权利的行使记录
-/
def check_37b92f9c4313_2 : Rule :=
  ⟨"残疾人在政治、经济、文化、社会和家庭生活等方面", "本分句依上下文确定的适用主体", "", "同其他公民平等", .right⟩
theorem rule_37b92f9c4313_2 (e : Evidence) :
    review check_37b92f9c4313_2 e = outcome check_37b92f9c4313_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_37b92f9c4313_2.context = .yes ∧ e.party check_37b92f9c4313_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37b92f9c4313_2.action = .yes ∧ qualification check_37b92f9c4313_2 e = .yes :=
  review_iff check_37b92f9c4313_2 e
example : tests check_37b92f9c4313_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十一条（节选）　消费者在购买、使用商品或者接受服务时，享有身份资料、家庭情况、财产状况、通讯信息、健康状况、消费记录等个人信息依法得到保护的权利。
明文权利的行使记录
-/
def check_eb3019d1c5c5_11 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，", "本分句依上下文确定的适用主体", "", "身份资料、家庭情况、财产状况、通讯信息、健康状况、消费记录等个人信息依法得到保护", .right⟩
theorem rule_eb3019d1c5c5_11 (e : Evidence) :
    review check_eb3019d1c5c5_11 e = outcome check_eb3019d1c5c5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb3019d1c5c5_11.context = .yes ∧ e.party check_eb3019d1c5c5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb3019d1c5c5_11.action = .yes ∧ qualification check_eb3019d1c5c5_11 e = .yes :=
  review_iff check_eb3019d1c5c5_11 e
example : tests check_eb3019d1c5c5_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
