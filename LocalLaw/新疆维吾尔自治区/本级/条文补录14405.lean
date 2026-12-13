import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十三条（节选）　卡山自然保护区所在地县级以上人民政府（行政公署）及其相关部门制定国土空间规划、林地保护利用规划等涉及卡山自然保护区的，应当书面征求卡山自然保护区管理机构的意见。
完整前件与应办分支
-/
def check_0741402ce39f_13 : Rule :=
  ⟨"卡山自然保护区所在地县级以上人民政府（行政公署）及其相关部门制定国土空间规划、林地保护利用规划等涉及卡山自然保护区的", "应当书面征求卡山自然保护区管理机构的意见", .duty⟩
theorem rule_0741402ce39f_13 (e : Evidence) :
    applyRule check_0741402ce39f_13 e = result check_0741402ce39f_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0741402ce39f_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0741402ce39f_13.response = .yes :=
  triggered_iff check_0741402ce39f_13 e
example : tests check_0741402ce39f_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十条（节选）　申请人对驳回申请不服或者被申请人对人身安全保护令不服的，可以自裁定生效之日起五日内向作出裁定的人民法院申请复议一次。
完整前件与可选分支
-/
def check_52977c5b15ff_30 : Rule :=
  ⟨"申请人对驳回申请不服或者被申请人对人身安全保护令不服的", "可以自裁定生效之日起五日内向作出裁定的人民法院申请复议一次", .option⟩
theorem rule_52977c5b15ff_30 (e : Evidence) :
    applyRule check_52977c5b15ff_30 e = result check_52977c5b15ff_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52977c5b15ff_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52977c5b15ff_30.response = .yes :=
  triggered_iff check_52977c5b15ff_30 e
example : tests check_52977c5b15ff_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十七条（节选）　违反本办法规定，法律、行政法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_52977c5b15ff_37 : Rule :=
  ⟨"违反本办法规定，法律、行政法规已有规定的", "从其规定", .referral⟩
theorem rule_52977c5b15ff_37 (e : Evidence) :
    applyRule check_52977c5b15ff_37 e = result check_52977c5b15ff_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52977c5b15ff_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52977c5b15ff_37.response = .yes :=
  triggered_iff check_52977c5b15ff_37 e
example : tests check_52977c5b15ff_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
