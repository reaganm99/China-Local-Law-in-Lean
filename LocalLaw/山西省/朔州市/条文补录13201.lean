import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十五条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议。
完整前件与指定办理分支
-/
def check_c616770fb9e7_55 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该法规案终止审议", .assignment⟩
theorem rule_c616770fb9e7_55 (e : Evidence) :
    applyRule check_c616770fb9e7_55 e = result check_c616770fb9e7_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c616770fb9e7_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c616770fb9e7_55.response = .yes :=
  triggered_iff check_c616770fb9e7_55 e
example : tests check_c616770fb9e7_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第四十条（节选）　违反本条例规定，在本市销售不符合国家安全技术标准的电动自行车或者不依法按照消费者的要求退货、换货的，依照《中华人民共和国消费者权益保障法》等有关法律法规规定处理。
完整前件与适用依据分支
-/
def check_1ccf96265737_40 : Rule :=
  ⟨"违反本条例规定，在本市销售不符合国家安全技术标准的电动自行车或者不依法按照消费者的要求退货、换货的", "依照《中华人民共和国消费者权益保障法》等有关法律法规规定处理", .referral⟩
theorem rule_1ccf96265737_40 (e : Evidence) :
    applyRule check_1ccf96265737_40 e = result check_1ccf96265737_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ccf96265737_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ccf96265737_40.response = .yes :=
  triggered_iff check_1ccf96265737_40 e
example : tests check_1ccf96265737_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
