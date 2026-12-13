import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第九条（节选）　通过招标、拍卖等方式不能确定经营者的，市政府也可以采取招募方式确定经营者。
完整前件与可选分支
-/
def check_0549520b35d8_9 : Rule :=
  ⟨"通过招标、拍卖等方式不能确定经营者的", "市政府也可以采取招募方式确定经营者", .option⟩
theorem rule_0549520b35d8_9 (e : Evidence) :
    applyRule check_0549520b35d8_9 e = result check_0549520b35d8_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0549520b35d8_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0549520b35d8_9.response = .yes :=
  triggered_iff check_0549520b35d8_9 e
example : tests check_0549520b35d8_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十九条（节选）　区人民政府投资建设或者负责管理的公用事业，实行特许经营的，参照本条例执行。
完整前件与适用依据分支
-/
def check_0549520b35d8_59 : Rule :=
  ⟨"区人民政府投资建设或者负责管理的公用事业，实行特许经营的", "参照本条例执行", .referral⟩
theorem rule_0549520b35d8_59 (e : Evidence) :
    applyRule check_0549520b35d8_59 e = result check_0549520b35d8_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0549520b35d8_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0549520b35d8_59.response = .yes :=
  triggered_iff check_0549520b35d8_59 e
example : tests check_0549520b35d8_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十五条（节选）　律师接受法律援助案件不勤勉尽责的，法律援助机构可以建议律师协会予以纪律处分。
完整前件与可选分支
-/
def check_f5ff2b8418a7_55 : Rule :=
  ⟨"律师接受法律援助案件不勤勉尽责的", "法律援助机构可以建议律师协会予以纪律处分", .option⟩
theorem rule_f5ff2b8418a7_55 (e : Evidence) :
    applyRule check_f5ff2b8418a7_55 e = result check_f5ff2b8418a7_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5ff2b8418a7_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5ff2b8418a7_55.response = .yes :=
  triggered_iff check_f5ff2b8418a7_55 e
example : tests check_f5ff2b8418a7_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十七条（节选）　法律、法规对法律援助另有规定的，依照有关法律、法规执行。
完整前件与适用依据分支
-/
def check_f5ff2b8418a7_57 : Rule :=
  ⟨"法律、法规对法律援助另有规定的", "依照有关法律、法规执行", .referral⟩
theorem rule_f5ff2b8418a7_57 (e : Evidence) :
    applyRule check_f5ff2b8418a7_57 e = result check_f5ff2b8418a7_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5ff2b8418a7_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5ff2b8418a7_57.response = .yes :=
  triggered_iff check_f5ff2b8418a7_57 e
example : tests check_f5ff2b8418a7_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十三条（节选）　上级政府批准设立的价格鉴证机构已经作出鉴证结论的，不再受理复核裁定委托。
完整前件与排除分支
-/
def check_ea2de79a9e9e_33 : Rule :=
  ⟨"上级政府批准设立的价格鉴证机构已经作出鉴证结论的", "不再受理复核裁定委托", .exclusion⟩
theorem rule_ea2de79a9e9e_33 (e : Evidence) :
    applyRule check_ea2de79a9e9e_33 e = result check_ea2de79a9e9e_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea2de79a9e9e_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea2de79a9e9e_33.response = .yes :=
  triggered_iff check_ea2de79a9e9e_33 e
example : tests check_ea2de79a9e9e_33 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
