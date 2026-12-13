import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第八十二条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b173d151d448_82 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_b173d151d448_82 (e : Evidence) :
    applyRule check_b173d151d448_82 e = result check_b173d151d448_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b173d151d448_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b173d151d448_82.response = .yes :=
  triggered_iff check_b173d151d448_82 e
example : tests check_b173d151d448_82 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十七条（节选）　列入市人民代表大会常务委员会会议审议的法规案，因各方面对立法的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议审议的，由主任会议向市人民代表大会常务委员会报告，对该法规案的审议即行终止。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fd807b6b9127_47 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议审议的法规案，因各方面对立法的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议审议的", "由主任会议向市人民代表大会常务委员会报告，对该法规案的审议即行终止", .assignment⟩
theorem rule_fd807b6b9127_47 (e : Evidence) :
    applyRule check_fd807b6b9127_47 e = result check_fd807b6b9127_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd807b6b9127_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd807b6b9127_47.response = .yes :=
  triggered_iff check_fd807b6b9127_47 e
example : tests check_fd807b6b9127_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
