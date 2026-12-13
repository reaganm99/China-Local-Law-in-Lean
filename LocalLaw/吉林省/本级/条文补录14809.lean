import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第四十条（节选）　省监察委员会主任提请任命的副主任、委员，省高级人民法院院长提请任命的审判人员、省人民检察院检察长提请任命的检察人员，在省人民代表大会换届后，其职务无变动的，不再重新任命。
完整前件与排除分支
-/
def check_9dd387639822_40 : Rule :=
  ⟨"省监察委员会主任提请任命的副主任、委员，省高级人民法院院长提请任命的审判人员、省人民检察院检察长提请任命的检察人员，在省人民代表大会换届后，其职务无变动的", "不再重新任命", .exclusion⟩
theorem rule_9dd387639822_40 (e : Evidence) :
    applyRule check_9dd387639822_40 e = result check_9dd387639822_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd387639822_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd387639822_40.response = .yes :=
  triggered_iff check_9dd387639822_40 e
example : tests check_9dd387639822_40 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第五条（节选）　无明确责任人的，由所在地县级以上人民政府承担。
完整前件与指定办理分支
-/
def check_d09ea93f6dae_5 : Rule :=
  ⟨"无明确责任人的", "由所在地县级以上人民政府承担", .assignment⟩
theorem rule_d09ea93f6dae_5 (e : Evidence) :
    applyRule check_d09ea93f6dae_5 e = result check_d09ea93f6dae_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d09ea93f6dae_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d09ea93f6dae_5.response = .yes :=
  triggered_iff check_d09ea93f6dae_5 e
example : tests check_d09ea93f6dae_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十条（节选）　归侨、侨眷确因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的，应当根据申请人提供的有效证明，优先办理手续。
完整前件与应办分支
-/
def check_76896c41a232_20 : Rule :=
  ⟨"归侨、侨眷确因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的", "应当根据申请人提供的有效证明，优先办理手续", .duty⟩
theorem rule_76896c41a232_20 (e : Evidence) :
    applyRule check_76896c41a232_20 e = result check_76896c41a232_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76896c41a232_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76896c41a232_20.response = .yes :=
  triggered_iff check_76896c41a232_20 e
example : tests check_76896c41a232_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第六条（节选）　以信件、电报、电话或者其他方式提出申请的，主管机关不予受理。
完整前件与排除分支
-/
def check_2a25dc7ad2b1_6 : Rule :=
  ⟨"以信件、电报、电话或者其他方式提出申请的", "主管机关不予受理", .exclusion⟩
theorem rule_2a25dc7ad2b1_6 (e : Evidence) :
    applyRule check_2a25dc7ad2b1_6 e = result check_2a25dc7ad2b1_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a25dc7ad2b1_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a25dc7ad2b1_6.response = .yes :=
  triggered_iff check_2a25dc7ad2b1_6 e
example : tests check_2a25dc7ad2b1_6 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
