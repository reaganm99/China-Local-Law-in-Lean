import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十七条（节选）　违反本条例第十三条规定的，管理单位应当及时制止；
条件或办理时点对应的完整前件与应办分支
-/
def check_30e8f663053d_27 : Rule :=
  ⟨"违反本条例第十三条规定的", "管理单位应当及时制止", .duty⟩
theorem rule_30e8f663053d_27 (e : Evidence) :
    applyRule check_30e8f663053d_27 e = result check_30e8f663053d_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30e8f663053d_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30e8f663053d_27.response = .yes :=
  triggered_iff check_30e8f663053d_27 e
example : tests check_30e8f663053d_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十四条（节选）　租赁协议另有约定的，按照其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_054605e2efb7_34 : Rule :=
  ⟨"租赁协议另有约定的", "按照其约定", .referral⟩
theorem rule_054605e2efb7_34 (e : Evidence) :
    applyRule check_054605e2efb7_34 e = result check_054605e2efb7_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_054605e2efb7_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_054605e2efb7_34.response = .yes :=
  triggered_iff check_054605e2efb7_34 e
example : tests check_054605e2efb7_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第五十四条（节选）　学前教育机构不按照规定用途使用专项资金的，由教育行政部门按照规定责令退还已拨付专项资金，并在退还之日起两年内不予拨付同类专项资金。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6414920be96c_54 : Rule :=
  ⟨"学前教育机构不按照规定用途使用专项资金的", "由教育行政部门按照规定责令退还已拨付专项资金，并在退还之日起两年内不予拨付同类专项资金", .assignment⟩
theorem rule_6414920be96c_54 (e : Evidence) :
    applyRule check_6414920be96c_54 e = result check_6414920be96c_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6414920be96c_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6414920be96c_54.response = .yes :=
  triggered_iff check_6414920be96c_54 e
example : tests check_6414920be96c_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第五十三条（节选）　有关法律、法规对行政处罚的实施机关另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_818fff0eb814_53 : Rule :=
  ⟨"有关法律、法规对行政处罚的实施机关另有规定的", "从其规定", .referral⟩
theorem rule_818fff0eb814_53 (e : Evidence) :
    applyRule check_818fff0eb814_53 e = result check_818fff0eb814_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_818fff0eb814_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_818fff0eb814_53.response = .yes :=
  triggered_iff check_818fff0eb814_53 e
example : tests check_818fff0eb814_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十四条（节选）　阻挠采取应急处置措施，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f55caa1537d5_34 : Rule :=
  ⟨"阻挠采取应急处置措施，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理", .assignment⟩
theorem rule_f55caa1537d5_34 (e : Evidence) :
    applyRule check_f55caa1537d5_34 e = result check_f55caa1537d5_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f55caa1537d5_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f55caa1537d5_34.response = .yes :=
  triggered_iff check_f55caa1537d5_34 e
example : tests check_f55caa1537d5_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
