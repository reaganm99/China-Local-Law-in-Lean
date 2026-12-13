import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十三条（节选）　违反第二项、第四项、第五项、第八项、第九项、第十一项和第九条的，由公安机关责令改正，对其进行教育，并依法予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e38a1a1b5c30_13 : Rule :=
  ⟨"违反第二项、第四项、第五项、第八项、第九项、第十一项和第九条的", "由公安机关责令改正，对其进行教育，并依法予以处罚", .assignment⟩
theorem rule_e38a1a1b5c30_13 (e : Evidence) :
    applyRule check_e38a1a1b5c30_13 e = result check_e38a1a1b5c30_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e38a1a1b5c30_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e38a1a1b5c30_13.response = .yes :=
  triggered_iff check_e38a1a1b5c30_13 e
example : tests check_e38a1a1b5c30_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第三十八条（节选）　驱使犬只伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9526c430861e_38 : Rule :=
  ⟨"驱使犬只伤害他人的", "由公安机关依照《中华人民共和国治安管理处罚法》进行处罚", .assignment⟩
theorem rule_9526c430861e_38 (e : Evidence) :
    applyRule check_9526c430861e_38 e = result check_9526c430861e_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9526c430861e_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9526c430861e_38.response = .yes :=
  triggered_iff check_9526c430861e_38 e
example : tests check_9526c430861e_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十八条（节选）　城市排水设施发生需紧急处理的事故，养护维修单位不履行抢修责任的，由水务行政主管部门指定的单位进行抢修，其费用由养护维修责任单位承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_50a753d7c8bd_28 : Rule :=
  ⟨"城市排水设施发生需紧急处理的事故，养护维修单位不履行抢修责任的", "由水务行政主管部门指定的单位进行抢修，其费用由养护维修责任单位承担", .assignment⟩
theorem rule_50a753d7c8bd_28 (e : Evidence) :
    applyRule check_50a753d7c8bd_28 e = result check_50a753d7c8bd_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50a753d7c8bd_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50a753d7c8bd_28.response = .yes :=
  triggered_iff check_50a753d7c8bd_28 e
example : tests check_50a753d7c8bd_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十二条（节选）　用热户不按合同约定缴纳热费的，供热企业可从逾期之日起，按合同约定收取滞纳金，并依法追究违约责任。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_b5316fb27c78_52 : Rule :=
  ⟨"用热户不按合同约定缴纳热费的，供热企业可从逾期之日起", "按合同约定收取滞纳金，并依法追究违约责任", .referral⟩
theorem rule_b5316fb27c78_52 (e : Evidence) :
    applyRule check_b5316fb27c78_52 e = result check_b5316fb27c78_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5316fb27c78_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5316fb27c78_52.response = .yes :=
  triggered_iff check_b5316fb27c78_52 e
example : tests check_b5316fb27c78_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十一条（节选）　公安机关、国家安全机关在实施司法行为时，适用本章规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_55bb1cc815a9_51 : Rule :=
  ⟨"公安机关、国家安全机关在实施司法行为时", "适用本章规定", .referral⟩
theorem rule_55bb1cc815a9_51 (e : Evidence) :
    applyRule check_55bb1cc815a9_51 e = result check_55bb1cc815a9_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55bb1cc815a9_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55bb1cc815a9_51.response = .yes :=
  triggered_iff check_55bb1cc815a9_51 e
example : tests check_55bb1cc815a9_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
