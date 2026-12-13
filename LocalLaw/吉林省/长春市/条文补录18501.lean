import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第三十三条（节选）　违反本条例第二十三条规定，游客、徒步健身者未凭有效票（证）进入净月潭风景区的，由净月区管委会予以批评教育，责令补票；
按条内指引核对完整前件与指定办理分支
-/
def check_af72032b615f_33 : Rule :=
  ⟨"违反本条例第二十三条规定，游客、徒步健身者未凭有效票（证）进入净月潭风景区的", "由净月区管委会予以批评教育，责令补票", .assignment⟩
theorem rule_af72032b615f_33 (e : Evidence) :
    applyRule check_af72032b615f_33 e = result check_af72032b615f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af72032b615f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af72032b615f_33.response = .yes :=
  triggered_iff check_af72032b615f_33 e
example : tests check_af72032b615f_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四十一条（节选）　违反本条例规定，应当由其他行政管理部门处理的，由市园林绿化主管部门移送有关行政管理部门依法处理。
按条内指引核对完整前件与指定办理分支
-/
def check_5dd8178d2b35_41 : Rule :=
  ⟨"违反本条例规定，应当由其他行政管理部门处理的", "由市园林绿化主管部门移送有关行政管理部门依法处理", .assignment⟩
theorem rule_5dd8178d2b35_41 (e : Evidence) :
    applyRule check_5dd8178d2b35_41 e = result check_5dd8178d2b35_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5dd8178d2b35_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5dd8178d2b35_41.response = .yes :=
  triggered_iff check_5dd8178d2b35_41 e
example : tests check_5dd8178d2b35_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十九条（节选）　对违反本条例规定，涂改、玷污、遮挡地名标志或者擅自在地名标志上悬挂各类物品的，由市、县（市）区民政、城市管理等部门责令限期改正，地名标志损坏的，依照有关规定责令其赔偿；
按条内指引核对完整前件与适用依据分支
-/
def check_9a81fb0719e0_29 : Rule :=
  ⟨"对违反本条例规定，涂改、玷污、遮挡地名标志或者擅自在地名标志上悬挂各类物品的，由市、县（市）区民政、城市管理等部门责令限期改正，地名标志损坏的", "依照有关规定责令其赔偿", .referral⟩
theorem rule_9a81fb0719e0_29 (e : Evidence) :
    applyRule check_9a81fb0719e0_29 e = result check_9a81fb0719e0_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a81fb0719e0_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a81fb0719e0_29.response = .yes :=
  triggered_iff check_9a81fb0719e0_29 e
example : tests check_9a81fb0719e0_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十四条（节选）　以划拨方式取得土地使用权的，转让房地产报批时，有批准权的人民政府按照国务院规定决定可以不办理土地使用权出让手续的，转让方应当按照国务院规定将转让房地产所获收益中的土地收益上缴国家或者作其他处理。
按条内指引核对完整前件与应办分支
-/
def check_264a0976f5e9_24 : Rule :=
  ⟨"以划拨方式取得土地使用权的，转让房地产报批时，有批准权的人民政府按照国务院规定决定可以不办理土地使用权出让手续的", "转让方应当按照国务院规定将转让房地产所获收益中的土地收益上缴国家或者作其他处理", .duty⟩
theorem rule_264a0976f5e9_24 (e : Evidence) :
    applyRule check_264a0976f5e9_24 e = result check_264a0976f5e9_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_264a0976f5e9_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_264a0976f5e9_24.response = .yes :=
  triggered_iff check_264a0976f5e9_24 e
example : tests check_264a0976f5e9_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十五条（节选）　用人单位应当为工会女职工委员会或者女职工委员行使职权提供条件，在决定涉及女职工利益的事项时，应当吸收女职工委员会代表或者女职工委员参加，并听取其意见。
按条内指引核对完整前件与应办分支
-/
def check_9f45e7c83c59_15 : Rule :=
  ⟨"用人单位应当为工会女职工委员会或者女职工委员行使职权提供条件，在决定涉及女职工利益的事项时", "应当吸收女职工委员会代表或者女职工委员参加，并听取其意见", .duty⟩
theorem rule_9f45e7c83c59_15 (e : Evidence) :
    applyRule check_9f45e7c83c59_15 e = result check_9f45e7c83c59_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f45e7c83c59_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f45e7c83c59_15.response = .yes :=
  triggered_iff check_9f45e7c83c59_15 e
example : tests check_9f45e7c83c59_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第五十六条（节选）　违反前款规定的，按照国家有关法律、法规的规定处理。
按条内指引核对完整前件与适用依据分支
-/
def check_19bd959a2791_56 : Rule :=
  ⟨"违反前款规定的", "按照国家有关法律、法规的规定处理", .referral⟩
theorem rule_19bd959a2791_56 (e : Evidence) :
    applyRule check_19bd959a2791_56 e = result check_19bd959a2791_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19bd959a2791_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19bd959a2791_56.response = .yes :=
  triggered_iff check_19bd959a2791_56 e
example : tests check_19bd959a2791_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十一条（节选）　市政设施维护运营单位应当按照先上游、后下游，先支线、后干线的顺序，定期实施城市排水设施的清掏疏浚，城市排水设施损坏的，及时组织修复，清掏出的污物应当及时运出。
按条内指引核对完整前件与应办分支
-/
def check_232aed0c9b24_61 : Rule :=
  ⟨"市政设施维护运营单位应当按照先上游、后下游，先支线、后干线的顺序，定期实施城市排水设施的清掏疏浚，城市排水设施损坏的", "及时组织修复，清掏出的污物应当及时运出", .duty⟩
theorem rule_232aed0c9b24_61 (e : Evidence) :
    applyRule check_232aed0c9b24_61 e = result check_232aed0c9b24_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_232aed0c9b24_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_232aed0c9b24_61.response = .yes :=
  triggered_iff check_232aed0c9b24_61 e
example : tests check_232aed0c9b24_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十七条（节选）　公民应当了解精神卫生知识，参与心理健康促进活动，提高精神障碍预防意识，发现家庭成员可能患有精神障碍的，应当帮助其及时就诊，做好看护管理。
按条内指引核对完整前件与应办分支
-/
def check_8107e6000256_17 : Rule :=
  ⟨"公民应当了解精神卫生知识，参与心理健康促进活动，提高精神障碍预防意识，发现家庭成员可能患有精神障碍的", "应当帮助其及时就诊，做好看护管理", .duty⟩
theorem rule_8107e6000256_17 (e : Evidence) :
    applyRule check_8107e6000256_17 e = result check_8107e6000256_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8107e6000256_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8107e6000256_17.response = .yes :=
  triggered_iff check_8107e6000256_17 e
example : tests check_8107e6000256_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十二条（节选）　养老机构及其工作人员未按照国家有关规定开展服务，或者对老年人实施虐待、遗弃，以及其他侵害老年人权益行为的，由有关主管部门依法给予行政处罚，构成犯罪的依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_9463d9cc8fa7_52 : Rule :=
  ⟨"养老机构及其工作人员未按照国家有关规定开展服务，或者对老年人实施虐待、遗弃，以及其他侵害老年人权益行为的", "由有关主管部门依法给予行政处罚，构成犯罪的依法追究刑事责任", .assignment⟩
theorem rule_9463d9cc8fa7_52 (e : Evidence) :
    applyRule check_9463d9cc8fa7_52 e = result check_9463d9cc8fa7_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9463d9cc8fa7_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9463d9cc8fa7_52.response = .yes :=
  triggered_iff check_9463d9cc8fa7_52 e
example : tests check_9463d9cc8fa7_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
