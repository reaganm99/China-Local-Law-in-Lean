import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第三十条（节选）　新颁布的法律、行政法规或者广东省地方性法规对本市适用特区法规、设区的市法规有重大影响的，实施部门、机构应当自法律、法规颁布之日起三个月内向市人大常委会提出报告，说明适用法律、法规变化情况以及完善本市相关立法的建议。
完整前件与应办分支
-/
def check_8fc50242d53c_30 : Rule :=
  ⟨"新颁布的法律、行政法规或者广东省地方性法规对本市适用特区法规、设区的市法规有重大影响的", "实施部门、机构应当自法律、法规颁布之日起三个月内向市人大常委会提出报告，说明适用法律、法规变化情况以及完善本市相关立法的建议", .duty⟩
theorem rule_8fc50242d53c_30 (e : Evidence) :
    applyRule check_8fc50242d53c_30 e = result check_8fc50242d53c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fc50242d53c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fc50242d53c_30.response = .yes :=
  triggered_iff check_8fc50242d53c_30 e
example : tests check_8fc50242d53c_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十四条（节选）　价格鉴证机构发现其出具的价格鉴证结论或者复核裁定有错误的，应当予以撤销或者改正，并书面通知委托机关。
完整前件与应办分支
-/
def check_ea2de79a9e9e_34 : Rule :=
  ⟨"价格鉴证机构发现其出具的价格鉴证结论或者复核裁定有错误的", "应当予以撤销或者改正，并书面通知委托机关", .duty⟩
theorem rule_ea2de79a9e9e_34 (e : Evidence) :
    applyRule check_ea2de79a9e9e_34 e = result check_ea2de79a9e9e_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea2de79a9e9e_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea2de79a9e9e_34.response = .yes :=
  triggered_iff check_ea2de79a9e9e_34 e
example : tests check_ea2de79a9e9e_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
