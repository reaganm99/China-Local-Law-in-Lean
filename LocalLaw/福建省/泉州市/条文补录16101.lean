import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十六条（节选）　市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为规章存在第五十五条所列情形之一的，可以向常务委员会书面提出进行审查的要求，常务委员会法制工作委员会接收、登记后，分送有关的专门委员会、常务委员会有关工作机构进行审查、提出意见。
分句明示条件·完整前件与可选分支
-/
def check_b81f696610d8_56 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为规章存在第五十五条所列情形之一的", "可以向常务委员会书面提出进行审查的要求，常务委员会法制工作委员会接收、登记后，分送有关的专门委员会、常务委员会有关工作机构进行审查、提出意见", .option⟩
theorem rule_b81f696610d8_56 (e : Evidence) :
    applyRule check_b81f696610d8_56 e = result check_b81f696610d8_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b81f696610d8_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b81f696610d8_56.response = .yes :=
  triggered_iff check_b81f696610d8_56 e
example : tests check_b81f696610d8_56 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四十四条（节选）　违反本条例第三十三条第一款规定的，由停车场经营者（管理者）予以劝阻；
分句明示条件·完整前件与指定办理分支
-/
def check_e27151783690_44 : Rule :=
  ⟨"违反本条例第三十三条第一款规定的", "由停车场经营者（管理者）予以劝阻", .assignment⟩
theorem rule_e27151783690_44 (e : Evidence) :
    applyRule check_e27151783690_44 e = result check_e27151783690_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e27151783690_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e27151783690_44.response = .yes :=
  triggered_iff check_e27151783690_44 e
example : tests check_e27151783690_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
