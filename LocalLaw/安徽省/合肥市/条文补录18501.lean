import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十二条（节选）　用人单位与劳动者解除或者终止劳动合同后，双方在六个月内重新订立劳动合同的，除因劳动者违反《中华人民共和国劳动合同法》第三十九条规定被用人单位解除劳动合同外，劳动者在本单位的工作年限应当连续计算。
按条内指引核对完整前件与应办分支
-/
def check_6b6e6808be09_22 : Rule :=
  ⟨"用人单位与劳动者解除或者终止劳动合同后，双方在六个月内重新订立劳动合同的", "除因劳动者违反《中华人民共和国劳动合同法》第三十九条规定被用人单位解除劳动合同外，劳动者在本单位的工作年限应当连续计算", .duty⟩
theorem rule_6b6e6808be09_22 (e : Evidence) :
    applyRule check_6b6e6808be09_22 e = result check_6b6e6808be09_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b6e6808be09_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b6e6808be09_22.response = .yes :=
  triggered_iff check_6b6e6808be09_22 e
example : tests check_6b6e6808be09_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第二十一条（节选）　有下列情况之一的地区、部门和单位，经各级社会治安综合治理委员会决定给予警告，未能及时整改的，当年不得参加评选综合性荣誉称号，并视情节建议有关部门依照规定对主要负责人和治安责任人予以纪律处分和行政处罚，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_4938627d94e0_21 : Rule :=
  ⟨"有下列情况之一的地区、部门和单位，经各级社会治安综合治理委员会决定给予警告，未能及时整改的，当年不得参加评选综合性荣誉称号，并视情节建议有关部门依照规定对主要负责人和治安责任人予以纪律处分和行政处罚，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_4938627d94e0_21 (e : Evidence) :
    applyRule check_4938627d94e0_21 e = result check_4938627d94e0_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4938627d94e0_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4938627d94e0_21.response = .yes :=
  triggered_iff check_4938627d94e0_21 e
example : tests check_4938627d94e0_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
