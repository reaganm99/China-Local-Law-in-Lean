import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十二条（节选）　自治区国民经济和社会发展计划、自治区本级预算经自治区人民代表大会批准后，在执行过程中必须作部分调整的，自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_f3c0ede61e6b_42 : Rule :=
  ⟨"自治区国民经济和社会发展计划、自治区本级预算经自治区人民代表大会批准后，在执行过程中必须作部分调整的", "自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_f3c0ede61e6b_42 (e : Evidence) :
    applyRule check_f3c0ede61e6b_42 e = result check_f3c0ede61e6b_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3c0ede61e6b_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3c0ede61e6b_42.response = .yes :=
  triggered_iff check_f3c0ede61e6b_42 e
example : tests check_f3c0ede61e6b_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第十二条（节选）　价格监督检查机构的价格行政执法人员不得将依法取得的资料或者了解到的情况用于依法进行价格管理以外的任何其他目的，不得泄露当事人的商业秘密。
按条内指引核对完整前件与禁止分支
-/
def check_b691a735d832_12 : Rule :=
  ⟨"价格监督检查机构的价格行政执法人员不得将依法取得的资料或者了解到的情况用于依法进行价格管理以外的任何其他目的", "不得泄露当事人的商业秘密", .ban⟩
theorem rule_b691a735d832_12 (e : Evidence) :
    applyRule check_b691a735d832_12 e = result check_b691a735d832_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b691a735d832_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b691a735d832_12.response = .yes :=
  triggered_iff check_b691a735d832_12 e
example : tests check_b691a735d832_12 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十七条（节选）　应当审定的农作物品种未审定通过的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_f5708e579131_17 : Rule :=
  ⟨"应当审定的农作物品种未审定通过的", "不得发布广告、推广、销售", .ban⟩
theorem rule_f5708e579131_17 (e : Evidence) :
    applyRule check_f5708e579131_17 e = result check_f5708e579131_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5708e579131_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5708e579131_17.response = .yes :=
  triggered_iff check_f5708e579131_17 e
example : tests check_f5708e579131_17 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十九条（节选）　引种备案的农作物品种，有下列情形之一的，由自治区人民政府农牧主管部门撤销备案，并发布公告，停止推广、销售。
按条内指引核对完整前件与指定办理分支
-/
def check_f5708e579131_19 : Rule :=
  ⟨"引种备案的农作物品种，有下列情形之一的", "由自治区人民政府农牧主管部门撤销备案，并发布公告，停止推广、销售", .assignment⟩
theorem rule_f5708e579131_19 (e : Evidence) :
    applyRule check_f5708e579131_19 e = result check_f5708e579131_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5708e579131_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5708e579131_19.response = .yes :=
  triggered_iff check_f5708e579131_19 e
example : tests check_f5708e579131_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十七条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_7af522fa468a_57 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_7af522fa468a_57 (e : Evidence) :
    applyRule check_7af522fa468a_57 e = result check_7af522fa468a_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7af522fa468a_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7af522fa468a_57.response = .yes :=
  triggered_iff check_7af522fa468a_57 e
example : tests check_7af522fa468a_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十四条（节选）　密切接触女性未成年人的用人单位招聘工作人员时，应当按照法律规定查询应聘者是否具有性侵害等违法犯罪记录，发现其具有前述行为记录的，不得录用。
按条内指引核对完整前件与禁止分支
-/
def check_f4b089e6a679_24 : Rule :=
  ⟨"密切接触女性未成年人的用人单位招聘工作人员时，应当按照法律规定查询应聘者是否具有性侵害等违法犯罪记录，发现其具有前述行为记录的", "不得录用", .ban⟩
theorem rule_f4b089e6a679_24 (e : Evidence) :
    applyRule check_f4b089e6a679_24 e = result check_f4b089e6a679_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4b089e6a679_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4b089e6a679_24.response = .yes :=
  triggered_iff check_f4b089e6a679_24 e
example : tests check_f4b089e6a679_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第四十条（节选）　本条例第三十五条、第三十六条、第三十七条、第三十八条规定的处罚，由旗县级以上人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后，由旗县级以上人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源社会保障等部门按照职责分工具体执行。
按条内指引核对完整前件与指定办理分支
-/
def check_d6f02c8458f9_40 : Rule :=
  ⟨"本条例第三十五条、第三十六条、第三十七条、第三十八条规定的处罚，由旗县级以上人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后", "由旗县级以上人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源社会保障等部门按照职责分工具体执行", .assignment⟩
theorem rule_d6f02c8458f9_40 (e : Evidence) :
    applyRule check_d6f02c8458f9_40 e = result check_d6f02c8458f9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6f02c8458f9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6f02c8458f9_40.response = .yes :=
  triggered_iff check_d6f02c8458f9_40 e
example : tests check_d6f02c8458f9_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十一条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中必须作部分调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_b0bcb7d13d80_31 : Rule :=
  ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中必须作部分调整的", "人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_b0bcb7d13d80_31 (e : Evidence) :
    applyRule check_b0bcb7d13d80_31 e = result check_b0bcb7d13d80_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0bcb7d13d80_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0bcb7d13d80_31.response = .yes :=
  triggered_iff check_b0bcb7d13d80_31 e
example : tests check_b0bcb7d13d80_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
