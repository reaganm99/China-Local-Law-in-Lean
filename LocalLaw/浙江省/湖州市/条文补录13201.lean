import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
完整前件与指定办理分支
-/
def check_1a654801c6bd_41 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_1a654801c6bd_41 (e : Evidence) :
    applyRule check_1a654801c6bd_41 e = result check_1a654801c6bd_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a654801c6bd_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a654801c6bd_41.response = .yes :=
  triggered_iff check_1a654801c6bd_41 e
example : tests check_1a654801c6bd_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第十七条（节选）　客运出租汽车驾驶员不再符合本条例第十六条第三项条件的，由交通运输主管部门注销其从业资格证。
完整前件与指定办理分支
-/
def check_7a0e1e066337_17 : Rule :=
  ⟨"客运出租汽车驾驶员不再符合本条例第十六条第三项条件的", "由交通运输主管部门注销其从业资格证", .assignment⟩
theorem rule_7a0e1e066337_17 (e : Evidence) :
    applyRule check_7a0e1e066337_17 e = result check_7a0e1e066337_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a0e1e066337_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a0e1e066337_17.response = .yes :=
  triggered_iff check_7a0e1e066337_17 e
example : tests check_7a0e1e066337_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第二条（节选）　文物保护、非物质文化遗产保护、土地管理、湿地保护等有关法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_84f01610e703_2 : Rule :=
  ⟨"文物保护、非物质文化遗产保护、土地管理、湿地保护等有关法律法规另有规定的", "从其规定", .referral⟩
theorem rule_84f01610e703_2 (e : Evidence) :
    applyRule check_84f01610e703_2 e = result check_84f01610e703_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84f01610e703_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84f01610e703_2.response = .yes :=
  triggered_iff check_84f01610e703_2 e
example : tests check_84f01610e703_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
