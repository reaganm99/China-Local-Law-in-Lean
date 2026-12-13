import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十五条（节选）　同一建筑物由两个以上单位管理或者使用的，不得设置影响疏散的分隔设施。
完整前件与禁止分支
-/
def check_c603a37ff111_15 : Rule :=
  ⟨"同一建筑物由两个以上单位管理或者使用的", "不得设置影响疏散的分隔设施", .ban⟩
theorem rule_c603a37ff111_15 (e : Evidence) :
    applyRule check_c603a37ff111_15 e = result check_c603a37ff111_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c603a37ff111_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c603a37ff111_15.response = .yes :=
  triggered_iff check_c603a37ff111_15 e
example : tests check_c603a37ff111_15 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第四十条（节选）　当事人对行政机关所作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_c603a37ff111_40 : Rule :=
  ⟨"当事人对行政机关所作出的具体行政行为不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c603a37ff111_40 (e : Evidence) :
    applyRule check_c603a37ff111_40 e = result check_c603a37ff111_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c603a37ff111_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c603a37ff111_40.response = .yes :=
  triggered_iff check_c603a37ff111_40 e
example : tests check_c603a37ff111_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十五条（节选）　在自治区内举办外商投资企业和开展对外补偿贸易活动时，外商投资者直接或者委托国内企业从境外购置设备、物资作为外商投资的，应当持购货合同、单据等资料向宁夏商检机构申请对购置的设备、物资进行价值鉴定。
完整前件与应办分支
-/
def check_f48e19602511_25 : Rule :=
  ⟨"在自治区内举办外商投资企业和开展对外补偿贸易活动时，外商投资者直接或者委托国内企业从境外购置设备、物资作为外商投资的", "应当持购货合同、单据等资料向宁夏商检机构申请对购置的设备、物资进行价值鉴定", .duty⟩
theorem rule_f48e19602511_25 (e : Evidence) :
    applyRule check_f48e19602511_25 e = result check_f48e19602511_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_25.response = .yes :=
  triggered_iff check_f48e19602511_25 e
example : tests check_f48e19602511_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
