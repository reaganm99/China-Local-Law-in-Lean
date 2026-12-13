import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第二十一条（节选）　街道办事处履行片区组团发展相关职责的，适用本规定关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_09e0775738ae_21 : Rule :=
  ⟨"街道办事处履行片区组团发展相关职责的", "适用本规定关于乡镇人民政府的规定", .referral⟩
theorem rule_09e0775738ae_21 (e : Evidence) :
    applyRule check_09e0775738ae_21 e = result check_09e0775738ae_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09e0775738ae_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09e0775738ae_21.response = .yes :=
  triggered_iff check_09e0775738ae_21 e
example : tests check_09e0775738ae_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由常务委员会主任会议向常务委员会报告，该地方性法规案终止审议。
完整前件与指定办理分支
-/
def check_53d701852949_41 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的", "由常务委员会主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_53d701852949_41 (e : Evidence) :
    applyRule check_53d701852949_41 e = result check_53d701852949_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53d701852949_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53d701852949_41.response = .yes :=
  triggered_iff check_53d701852949_41 e
example : tests check_53d701852949_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
