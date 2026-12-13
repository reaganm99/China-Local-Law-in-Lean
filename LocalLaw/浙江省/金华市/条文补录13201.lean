import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
完整前件与指定办理分支
-/
def check_9b09218cc756_44 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_9b09218cc756_44 (e : Evidence) :
    applyRule check_9b09218cc756_44 e = result check_9b09218cc756_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b09218cc756_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b09218cc756_44.response = .yes :=
  triggered_iff check_9b09218cc756_44 e
example : tests check_9b09218cc756_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第四十条（节选）　城市绿化行政主管部门、综合行政执法部门和其他有关单位及其工作人员，有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_76c62f684cd1_40 : Rule :=
  ⟨"城市绿化行政主管部门、综合行政执法部门和其他有关单位及其工作人员，有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关依法给予处理", .assignment⟩
theorem rule_76c62f684cd1_40 (e : Evidence) :
    applyRule check_76c62f684cd1_40 e = result check_76c62f684cd1_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76c62f684cd1_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76c62f684cd1_40.response = .yes :=
  triggered_iff check_76c62f684cd1_40 e
example : tests check_76c62f684cd1_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第三十一条（节选）　各级人民政府、有关部门及其工作人员违反本条例规定，在婺剧保护传承发展工作中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_cf9ac6fcf076_31 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员违反本条例规定，在婺剧保护传承发展工作中有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理", .assignment⟩
theorem rule_cf9ac6fcf076_31 (e : Evidence) :
    applyRule check_cf9ac6fcf076_31 e = result check_cf9ac6fcf076_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf9ac6fcf076_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf9ac6fcf076_31.response = .yes :=
  triggered_iff check_cf9ac6fcf076_31 e
example : tests check_cf9ac6fcf076_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
