import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十五条（节选）　综保区建立健全容错机制，对在综保区内进行改革创新出现失误或者未能实现预期目标，但是符合国家和自治区确定的改革方向，决策程序符合法律、法规规定，没有失职渎职，未牟取不正当利益，或者未损害国家利益、公共安全和社会公共利益的，对有关单位和个人可以予以免责或者减轻责任。
分句明示条件·完整前件与可选分支
-/
def check_f42c88df1007_25 : Rule :=
  ⟨"综保区建立健全容错机制，对在综保区内进行改革创新出现失误或者未能实现预期目标，但是符合国家和自治区确定的改革方向，决策程序符合法律、法规规定，没有失职渎职，未牟取不正当利益，或者未损害国家利益、公共安全和社会公共利益的", "对有关单位和个人可以予以免责或者减轻责任", .option⟩
theorem rule_f42c88df1007_25 (e : Evidence) :
    applyRule check_f42c88df1007_25 e = result check_f42c88df1007_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f42c88df1007_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f42c88df1007_25.response = .yes :=
  triggered_iff check_f42c88df1007_25 e
example : tests check_f42c88df1007_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
