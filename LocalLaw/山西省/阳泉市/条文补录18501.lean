import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十二条（节选）　经市人民代表大会全体会议表决未获通过的法规案，如果提案人认为应当制定该法规的，可以依照本条例规定的有关程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_88a1a68cbcbc_32 : Rule :=
  ⟨"经市人民代表大会全体会议表决未获通过的法规案，如果提案人认为应当制定该法规的", "可以依照本条例规定的有关程序重新提出", .option⟩
theorem rule_88a1a68cbcbc_32 (e : Evidence) :
    applyRule check_88a1a68cbcbc_32 e = result check_88a1a68cbcbc_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88a1a68cbcbc_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88a1a68cbcbc_32.response = .yes :=
  triggered_iff check_88a1a68cbcbc_32 e
example : tests check_88a1a68cbcbc_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十二条（节选）　经常务委员会全体会议表决未获通过的法规案，如果提案人认为应当制定该法规的，可以依照本条例规定的有关程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_88a1a68cbcbc_52 : Rule :=
  ⟨"经常务委员会全体会议表决未获通过的法规案，如果提案人认为应当制定该法规的", "可以依照本条例规定的有关程序重新提出", .option⟩
theorem rule_88a1a68cbcbc_52 (e : Evidence) :
    applyRule check_88a1a68cbcbc_52 e = result check_88a1a68cbcbc_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88a1a68cbcbc_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88a1a68cbcbc_52.response = .yes :=
  triggered_iff check_88a1a68cbcbc_52 e
example : tests check_88a1a68cbcbc_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十五条（节选）　叉车、沙滩车、场地竞赛车、电动平衡车、独轮车、非公路用旅游观光车等场(厂)内专用车辆不得上道路行驶，使用场地发生变化需要转移时，应当使用运载车辆进行运输。
按条内指引核对完整前件与应办分支
-/
def check_aaa2613985c0_25 : Rule :=
  ⟨"叉车、沙滩车、场地竞赛车、电动平衡车、独轮车、非公路用旅游观光车等场(厂)内专用车辆不得上道路行驶，使用场地发生变化需要转移时", "应当使用运载车辆进行运输", .duty⟩
theorem rule_aaa2613985c0_25 (e : Evidence) :
    applyRule check_aaa2613985c0_25 e = result check_aaa2613985c0_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aaa2613985c0_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aaa2613985c0_25.response = .yes :=
  triggered_iff check_aaa2613985c0_25 e
example : tests check_aaa2613985c0_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十六条（节选）　确实需要通行的，应当经公安机关交通管理部门批准后，按照规定的时间、路线和要求通行；
按条内指引核对完整前件与适用依据分支
-/
def check_aaa2613985c0_26 : Rule :=
  ⟨"确实需要通行的，应当经公安机关交通管理部门批准后", "按照规定的时间、路线和要求通行", .referral⟩
theorem rule_aaa2613985c0_26 (e : Evidence) :
    applyRule check_aaa2613985c0_26 e = result check_aaa2613985c0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aaa2613985c0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aaa2613985c0_26.response = .yes :=
  triggered_iff check_aaa2613985c0_26 e
example : tests check_aaa2613985c0_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
