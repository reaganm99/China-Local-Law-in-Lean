import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由常务委员会主任会议向常务委员会报告，该地方性法规案终止审议。
完整前件与指定办理分支
-/
def check_1d643f0b43b8_40 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的", "由常务委员会主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_1d643f0b43b8_40 (e : Evidence) :
    applyRule check_1d643f0b43b8_40 e = result check_1d643f0b43b8_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d643f0b43b8_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d643f0b43b8_40.response = .yes :=
  triggered_iff check_1d643f0b43b8_40 e
example : tests check_1d643f0b43b8_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第三十条（节选）　各级人民政府、有关部门及其工作人员违反本条例规定，在越剧保护传承发展工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的领导人员和直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_da67583dbcee_30 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员违反本条例规定，在越剧保护传承发展工作中玩忽职守、滥用职权、徇私舞弊的", "由有权机关对直接负责的领导人员和直接责任人员依法给予处理", .assignment⟩
theorem rule_da67583dbcee_30 (e : Evidence) :
    applyRule check_da67583dbcee_30 e = result check_da67583dbcee_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da67583dbcee_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da67583dbcee_30.response = .yes :=
  triggered_iff check_da67583dbcee_30 e
example : tests check_da67583dbcee_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
