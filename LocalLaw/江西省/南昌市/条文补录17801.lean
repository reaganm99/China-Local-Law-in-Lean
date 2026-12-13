import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十六条（节选）　零星施工或者因工程抢险等特殊情况需要紧急施工的，不需要办理建筑垃圾处置证，建设单位、施工单位应当在施工作业结束后二十四小时内将建筑垃圾清运完毕，并将建筑垃圾处置有关情况书面告知所在地的区城市管理主管部门。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6e0ab594e11_16 : Rule :=
  ⟨"零星施工或者因工程抢险等特殊情况需要紧急施工的，不需要办理建筑垃圾处置证", "建设单位、施工单位", "", "在施工作业结束后二十四小时内将建筑垃圾清运完毕，并将建筑垃圾处置有关情况书面告知所在地的区城市管理主管部门", .duty⟩
theorem rule_d6e0ab594e11_16 (e : Evidence) :
    review check_d6e0ab594e11_16 e = outcome check_d6e0ab594e11_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e0ab594e11_16.context = .yes ∧ e.party check_d6e0ab594e11_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e0ab594e11_16.action = .yes ∧ qualification check_d6e0ab594e11_16 e = .yes :=
  review_iff check_d6e0ab594e11_16 e
example : tests check_d6e0ab594e11_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十七条（节选）　自然人、法人和其他组织合法处理数据形成的数据产品、服务和相关数据创新活动中取得的合法权益受法律保护，并可以依法交易。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_807617607413_47 : Rule :=
  ⟨"自然人、法人和其他组织合法处理数据形成的数据产品、服务和相关数据创新活动中取得的合法权益受法律保护，并", "本分句依上下文确定的适用主体", "", "依法交易", .choice⟩
theorem rule_807617607413_47 (e : Evidence) :
    review check_807617607413_47 e = outcome check_807617607413_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_807617607413_47.context = .yes ∧ e.party check_807617607413_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_807617607413_47.action = .yes ∧ qualification check_807617607413_47 e = .yes :=
  review_iff check_807617607413_47 e
example : tests check_807617607413_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
