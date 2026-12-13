import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十九条（节选）　当事人对认定意见有异议的，可以依照国家有关规定委托法定机构出具鉴定意见或者报告。
完整前件与可选分支
-/
def check_428e7be28098_29 : Rule :=
  ⟨"当事人对认定意见有异议的", "可以依照国家有关规定委托法定机构出具鉴定意见或者报告", .option⟩
theorem rule_428e7be28098_29 (e : Evidence) :
    applyRule check_428e7be28098_29 e = result check_428e7be28098_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_428e7be28098_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_428e7be28098_29.response = .yes :=
  triggered_iff check_428e7be28098_29 e
example : tests check_428e7be28098_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十七条（节选）　从事木材经营加工的，必须有合法的木材来源，且经营范围符合法律、法规的规定。
完整前件与应办分支
-/
def check_16e65e9f344c_27 : Rule :=
  ⟨"从事木材经营加工的", "必须有合法的木材来源，且经营范围符合法律、法规的规定", .duty⟩
theorem rule_16e65e9f344c_27 (e : Evidence) :
    applyRule check_16e65e9f344c_27 e = result check_16e65e9f344c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_27.response = .yes :=
  triggered_iff check_16e65e9f344c_27 e
example : tests check_16e65e9f344c_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十一条（节选）　村集体经济组织成员承包林地的，应当依法签订承包合同。
完整前件与应办分支
-/
def check_16e65e9f344c_31 : Rule :=
  ⟨"村集体经济组织成员承包林地的", "应当依法签订承包合同", .duty⟩
theorem rule_16e65e9f344c_31 (e : Evidence) :
    applyRule check_16e65e9f344c_31 e = result check_16e65e9f344c_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_31.response = .yes :=
  triggered_iff check_16e65e9f344c_31 e
example : tests check_16e65e9f344c_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十三条（节选）　采伐自留山林木符合条件的，所在地人民政府林业主管部门应当优先发放采伐许可证。
完整前件与应办分支
-/
def check_16e65e9f344c_33 : Rule :=
  ⟨"采伐自留山林木符合条件的", "所在地人民政府林业主管部门应当优先发放采伐许可证", .duty⟩
theorem rule_16e65e9f344c_33 (e : Evidence) :
    applyRule check_16e65e9f344c_33 e = result check_16e65e9f344c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_33.response = .yes :=
  triggered_iff check_16e65e9f344c_33 e
example : tests check_16e65e9f344c_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十四条（节选）　单位和个人租赁集体林地造林的，应当依法签订林地租赁经营合同，并按合同约定支付林地使用费。
完整前件与应办分支
-/
def check_16e65e9f344c_34 : Rule :=
  ⟨"单位和个人租赁集体林地造林的", "应当依法签订林地租赁经营合同，并按合同约定支付林地使用费", .duty⟩
theorem rule_16e65e9f344c_34 (e : Evidence) :
    applyRule check_16e65e9f344c_34 e = result check_16e65e9f344c_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_34.response = .yes :=
  triggered_iff check_16e65e9f344c_34 e
example : tests check_16e65e9f344c_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
