import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d308f6e77b95_40 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者暂不付表决经过两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该法规案终止审议", .assignment⟩
theorem rule_d308f6e77b95_40 (e : Evidence) :
    applyRule check_d308f6e77b95_40 e = result check_d308f6e77b95_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d308f6e77b95_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d308f6e77b95_40.response = .yes :=
  triggered_iff check_d308f6e77b95_40 e
example : tests check_d308f6e77b95_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第三十七条（节选）　违反本条例第十九条第四项、第二十条第一项和第四项规定，未有效制止犬只持续吠叫、追咬、攻击等行为，放任犬吠影响他人正常工作、生活，放任、驱使犬只恐吓、伤害他人的，由公安机关按照《中华人民共和国治安管理处罚法》有关规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3a41ff4b21d5_37 : Rule :=
  ⟨"违反本条例第十九条第四项、第二十条第一项和第四项规定，未有效制止犬只持续吠叫、追咬、攻击等行为，放任犬吠影响他人正常工作、生活，放任、驱使犬只恐吓、伤害他人的", "由公安机关按照《中华人民共和国治安管理处罚法》有关规定予以处罚", .assignment⟩
theorem rule_3a41ff4b21d5_37 (e : Evidence) :
    applyRule check_3a41ff4b21d5_37 e = result check_3a41ff4b21d5_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a41ff4b21d5_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a41ff4b21d5_37.response = .yes :=
  triggered_iff check_3a41ff4b21d5_37 e
example : tests check_3a41ff4b21d5_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
