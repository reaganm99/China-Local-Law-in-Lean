import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八十二条（节选）　违反本条例规定，建设单位或者个人在建设工程竣工规划核实前不按建设工程规划许可证或者乡村建设规划许可证的规定拆除原有建（构）筑物、临时设施等设施并清理现场的，城乡规划主管部门应当做出限期拆除和清理现场的决定。
完整前件与应办分支
-/
def check_bfbbf9ab7d58_82 : Rule :=
  ⟨"违反本条例规定，建设单位或者个人在建设工程竣工规划核实前不按建设工程规划许可证或者乡村建设规划许可证的规定拆除原有建（构）筑物、临时设施等设施并清理现场的", "城乡规划主管部门应当做出限期拆除和清理现场的决定", .duty⟩
theorem rule_bfbbf9ab7d58_82 (e : Evidence) :
    applyRule check_bfbbf9ab7d58_82 e = result check_bfbbf9ab7d58_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bfbbf9ab7d58_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bfbbf9ab7d58_82.response = .yes :=
  triggered_iff check_bfbbf9ab7d58_82 e
example : tests check_bfbbf9ab7d58_82 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第十二条（节选）　两个以上区综合执法部门都有管辖权的，由最先立案的区综合执法部门管辖。
完整前件与指定办理分支
-/
def check_d98fb19957b8_12 : Rule :=
  ⟨"两个以上区综合执法部门都有管辖权的", "由最先立案的区综合执法部门管辖", .assignment⟩
theorem rule_d98fb19957b8_12 (e : Evidence) :
    applyRule check_d98fb19957b8_12 e = result check_d98fb19957b8_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d98fb19957b8_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d98fb19957b8_12.response = .yes :=
  triggered_iff check_d98fb19957b8_12 e
example : tests check_d98fb19957b8_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第五十八条（节选）　违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_49e1a0e23cd7_58 : Rule :=
  ⟨"违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_49e1a0e23cd7_58 (e : Evidence) :
    applyRule check_49e1a0e23cd7_58 e = result check_49e1a0e23cd7_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49e1a0e23cd7_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49e1a0e23cd7_58.response = .yes :=
  triggered_iff check_49e1a0e23cd7_58 e
example : tests check_49e1a0e23cd7_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第二十八条（节选）　对湿地保护，本规定未作规定的，依照《中华人民共和国环境保护法》《海南省湿地保护条例》和其他法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_0ce9a4b9a5e4_28 : Rule :=
  ⟨"对湿地保护，本规定未作规定的", "依照《中华人民共和国环境保护法》《海南省湿地保护条例》和其他法律、法规的规定执行", .referral⟩
theorem rule_0ce9a4b9a5e4_28 (e : Evidence) :
    applyRule check_0ce9a4b9a5e4_28 e = result check_0ce9a4b9a5e4_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ce9a4b9a5e4_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ce9a4b9a5e4_28.response = .yes :=
  triggered_iff check_0ce9a4b9a5e4_28 e
example : tests check_0ce9a4b9a5e4_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二条（节选）　非物质文化遗产组成部分的实物和场所属于文物的，适用文物保护有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_52658ddc8f99_2 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所属于文物的", "适用文物保护有关法律、法规的规定", .referral⟩
theorem rule_52658ddc8f99_2 (e : Evidence) :
    applyRule check_52658ddc8f99_2 e = result check_52658ddc8f99_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52658ddc8f99_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52658ddc8f99_2.response = .yes :=
  triggered_iff check_52658ddc8f99_2 e
example : tests check_52658ddc8f99_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十五条（节选）　对龙塘饮用水水源保护，本规定未作规定的，依照《中华人民共和国水污染防治法》《海南省饮用水水源保护条例》和其他法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_c3860c10e9f3_25 : Rule :=
  ⟨"对龙塘饮用水水源保护，本规定未作规定的", "依照《中华人民共和国水污染防治法》《海南省饮用水水源保护条例》和其他法律、法规的规定执行", .referral⟩
theorem rule_c3860c10e9f3_25 (e : Evidence) :
    applyRule check_c3860c10e9f3_25 e = result check_c3860c10e9f3_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c3860c10e9f3_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c3860c10e9f3_25.response = .yes :=
  triggered_iff check_c3860c10e9f3_25 e
example : tests check_c3860c10e9f3_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
