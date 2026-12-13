import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三十三条（节选）　饲养犬只，干扰他人正常生活，放任犬只恐吓他人，或者驱使犬只伤害他人的，由公安机关依据《中华人民共和国治安管理处罚法》的有关规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bac08cd5f46c_33 : Rule :=
  ⟨"饲养犬只，干扰他人正常生活，放任犬只恐吓他人，或者驱使犬只伤害他人的", "由公安机关依据《中华人民共和国治安管理处罚法》的有关规定予以处罚", .assignment⟩
theorem rule_bac08cd5f46c_33 (e : Evidence) :
    applyRule check_bac08cd5f46c_33 e = result check_bac08cd5f46c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bac08cd5f46c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bac08cd5f46c_33.response = .yes :=
  triggered_iff check_bac08cd5f46c_33 e
example : tests check_bac08cd5f46c_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
