import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由常务委员会主任会议向常务委员会报告，该法规案终止审议。
完整前件与指定办理分支
-/
def check_e2036c93dbaf_41 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的", "由常务委员会主任会议向常务委员会报告，该法规案终止审议", .assignment⟩
theorem rule_e2036c93dbaf_41 (e : Evidence) :
    applyRule check_e2036c93dbaf_41 e = result check_e2036c93dbaf_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2036c93dbaf_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2036c93dbaf_41.response = .yes :=
  triggered_iff check_e2036c93dbaf_41 e
example : tests check_e2036c93dbaf_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第五十二条（节选）　从事市容环境卫生管理工作的公职人员和有关人员在市容环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法处置。
完整前件与指定办理分支
-/
def check_82ed56df4de1_52 : Rule :=
  ⟨"从事市容环境卫生管理工作的公职人员和有关人员在市容环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处置", .assignment⟩
theorem rule_82ed56df4de1_52 (e : Evidence) :
    applyRule check_82ed56df4de1_52 e = result check_82ed56df4de1_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82ed56df4de1_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82ed56df4de1_52.response = .yes :=
  triggered_iff check_82ed56df4de1_52 e
example : tests check_82ed56df4de1_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
