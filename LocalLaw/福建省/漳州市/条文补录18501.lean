import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十三条（节选）　市人民政府未按照第六十二条规定的纠正建议予以处理的，常务委员会法制工作委员会应当会同有关专门委员会、常务委员会有关工作机构进行研究，认为市人民政府不予纠正的理由不成立的，应当提出初步审查意见，提请主任会议或者法制委员会进行审查。
按条内指引核对完整前件与应办分支
-/
def check_a97c2fdcdf8b_63 : Rule :=
  ⟨"市人民政府未按照第六十二条规定的纠正建议予以处理的，常务委员会法制工作委员会应当会同有关专门委员会、常务委员会有关工作机构进行研究，认为市人民政府不予纠正的理由不成立的", "应当提出初步审查意见，提请主任会议或者法制委员会进行审查", .duty⟩
theorem rule_a97c2fdcdf8b_63 (e : Evidence) :
    applyRule check_a97c2fdcdf8b_63 e = result check_a97c2fdcdf8b_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a97c2fdcdf8b_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a97c2fdcdf8b_63.response = .yes :=
  triggered_iff check_a97c2fdcdf8b_63 e
example : tests check_a97c2fdcdf8b_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
