import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十二条（节选）　芜湖铁画企业和其他企业合理利用芜湖铁画锻制技艺、开展创新与发展活动的，依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇。
完整前件与适用依据分支
-/
def check_6c5f913967a1_32 : Rule :=
  ⟨"芜湖铁画企业和其他企业合理利用芜湖铁画锻制技艺、开展创新与发展活动的", "依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇", .referral⟩
theorem rule_6c5f913967a1_32 (e : Evidence) :
    applyRule check_6c5f913967a1_32 e = result check_6c5f913967a1_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c5f913967a1_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c5f913967a1_32.response = .yes :=
  triggered_iff check_6c5f913967a1_32 e
example : tests check_6c5f913967a1_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十五条（节选）　芜湖铁画锻制技艺代表性传承人以及参与芜湖铁画锻制技艺传承工作的中国工艺美术大师、安徽省工艺美术大师和芜湖铁画大师不履行本条例第十三条第二款规定义务的，由市或者有关县（区）人民政府停发依照本条例给予的补助。
完整前件与指定办理分支
-/
def check_6c5f913967a1_35 : Rule :=
  ⟨"芜湖铁画锻制技艺代表性传承人以及参与芜湖铁画锻制技艺传承工作的中国工艺美术大师、安徽省工艺美术大师和芜湖铁画大师不履行本条例第十三条第二款规定义务的", "由市或者有关县（区）人民政府停发依照本条例给予的补助", .assignment⟩
theorem rule_6c5f913967a1_35 (e : Evidence) :
    applyRule check_6c5f913967a1_35 e = result check_6c5f913967a1_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c5f913967a1_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c5f913967a1_35.response = .yes :=
  triggered_iff check_6c5f913967a1_35 e
example : tests check_6c5f913967a1_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
