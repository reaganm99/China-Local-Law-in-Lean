import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第四十九条（节选）　县开通公共交通的，参照适用本条例。
完整前件与适用依据分支
-/
def check_9eb9a0c108b6_49 : Rule :=
  ⟨"县开通公共交通的", "参照适用本条例", .referral⟩
theorem rule_9eb9a0c108b6_49 (e : Evidence) :
    applyRule check_9eb9a0c108b6_49 e = result check_9eb9a0c108b6_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9eb9a0c108b6_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9eb9a0c108b6_49.response = .yes :=
  triggered_iff check_9eb9a0c108b6_49 e
example : tests check_9eb9a0c108b6_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第七十条（节选）　对大气污染防治，本条例未作规定的，依照《中华人民共和国生态环境法典》等有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_0af3265117b0_70 : Rule :=
  ⟨"对大气污染防治，本条例未作规定的", "依照《中华人民共和国生态环境法典》等有关法律法规的规定执行", .referral⟩
theorem rule_0af3265117b0_70 (e : Evidence) :
    applyRule check_0af3265117b0_70 e = result check_0af3265117b0_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0af3265117b0_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0af3265117b0_70.response = .yes :=
  triggered_iff check_0af3265117b0_70 e
example : tests check_0af3265117b0_70 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护的有关法律法规。
完整前件与适用依据分支
-/
def check_9ccd462ab41d_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护的有关法律法规", .referral⟩
theorem rule_9ccd462ab41d_3 (e : Evidence) :
    applyRule check_9ccd462ab41d_3 e = result check_9ccd462ab41d_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ccd462ab41d_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ccd462ab41d_3.response = .yes :=
  triggered_iff check_9ccd462ab41d_3 e
example : tests check_9ccd462ab41d_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
