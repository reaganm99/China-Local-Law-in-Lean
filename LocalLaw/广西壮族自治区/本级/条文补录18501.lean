import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十六条（节选）　对不符合本条例第二十二条第一款规定条件的，不予核发，并书面说明理由。
按条内指引核对完整前件与排除分支
-/
def check_0506156c8070_26 : Rule :=
  ⟨"对不符合本条例第二十二条第一款规定条件的", "不予核发，并书面说明理由", .exclusion⟩
theorem rule_0506156c8070_26 (e : Evidence) :
    applyRule check_0506156c8070_26 e = result check_0506156c8070_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0506156c8070_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0506156c8070_26.response = .yes :=
  triggered_iff check_0506156c8070_26 e
example : tests check_0506156c8070_26 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十八条（节选）　在本自治区引种备案的主要农作物品种，有本条例第十七条第一款所列情形之一的，或者被原品种审定机构撤销审定的，由自治区人民政府农业农村主管部门撤销引种备案，并发布公告。
按条内指引核对完整前件与指定办理分支
-/
def check_d4664004c6ae_18 : Rule :=
  ⟨"在本自治区引种备案的主要农作物品种，有本条例第十七条第一款所列情形之一的，或者被原品种审定机构撤销审定的", "由自治区人民政府农业农村主管部门撤销引种备案，并发布公告", .assignment⟩
theorem rule_d4664004c6ae_18 (e : Evidence) :
    applyRule check_d4664004c6ae_18 e = result check_d4664004c6ae_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4664004c6ae_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4664004c6ae_18.response = .yes :=
  triggered_iff check_d4664004c6ae_18 e
example : tests check_d4664004c6ae_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第六条（节选）　在本年度内因特殊情况，临时要求向常委会报告专项工作的，由常委会主任会议（以下简称主任会议）决定是否列入常委会会议议程。
按条内指引核对完整前件与指定办理分支
-/
def check_4bcaa70420bf_6 : Rule :=
  ⟨"在本年度内因特殊情况，临时要求向常委会报告专项工作的", "由常委会主任会议（以下简称主任会议）决定是否列入常委会会议议程", .assignment⟩
theorem rule_4bcaa70420bf_6 (e : Evidence) :
    applyRule check_4bcaa70420bf_6 e = result check_4bcaa70420bf_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bcaa70420bf_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bcaa70420bf_6.response = .yes :=
  triggered_iff check_4bcaa70420bf_6 e
example : tests check_4bcaa70420bf_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十五条（节选）　国家工作人员有前款所列行为的，还应当依法给予行政处分。
按条内指引核对完整前件与应办分支
-/
def check_d618a471594d_55 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当依法给予行政处分", .duty⟩
theorem rule_d618a471594d_55 (e : Evidence) :
    applyRule check_d618a471594d_55 e = result check_d618a471594d_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_55.response = .yes :=
  triggered_iff check_d618a471594d_55 e
example : tests check_d618a471594d_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十二条（节选）　罚款必须在规定的期限内缴纳，到期不缴纳的，每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出罚款的数额。
按条内指引核对完整前件与禁止分支
-/
def check_0955e979829f_32 : Rule :=
  ⟨"罚款必须在规定的期限内缴纳，到期不缴纳的", "每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出罚款的数额", .ban⟩
theorem rule_0955e979829f_32 (e : Evidence) :
    applyRule check_0955e979829f_32 e = result check_0955e979829f_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0955e979829f_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0955e979829f_32.response = .yes :=
  triggered_iff check_0955e979829f_32 e
example : tests check_0955e979829f_32 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十六条（节选）　公民、法人或者其他组织妨害公务，有下列行为之一的，公安机关应当及时制止；
按条内指引核对完整前件与应办分支
-/
def check_168518b7c9d2_46 : Rule :=
  ⟨"公民、法人或者其他组织妨害公务，有下列行为之一的", "公安机关应当及时制止", .duty⟩
theorem rule_168518b7c9d2_46 (e : Evidence) :
    applyRule check_168518b7c9d2_46 e = result check_168518b7c9d2_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_168518b7c9d2_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_168518b7c9d2_46.response = .yes :=
  triggered_iff check_168518b7c9d2_46 e
example : tests check_168518b7c9d2_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十六条（节选）　应当审定的林木品种未经审定通过的，不得作为良种发布广告、推广、销售，但生产确需使用的，应当经国家或者自治区林木品种审定委员会认定并公布，按规定的期限和适宜的生态区域使用。
按条内指引核对完整前件与应办分支
-/
def check_a1748d8fa2ae_16 : Rule :=
  ⟨"应当审定的林木品种未经审定通过的，不得作为良种发布广告、推广、销售，但生产确需使用的", "应当经国家或者自治区林木品种审定委员会认定并公布，按规定的期限和适宜的生态区域使用", .duty⟩
theorem rule_a1748d8fa2ae_16 (e : Evidence) :
    applyRule check_a1748d8fa2ae_16 e = result check_a1748d8fa2ae_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1748d8fa2ae_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1748d8fa2ae_16.response = .yes :=
  triggered_iff check_a1748d8fa2ae_16 e
example : tests check_a1748d8fa2ae_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十五条（节选）　应当给予治安管理处罚的，由公安机关依法处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_2a70b631d5a6_35 : Rule :=
  ⟨"应当给予治安管理处罚的", "由公安机关依法处罚", .assignment⟩
theorem rule_2a70b631d5a6_35 (e : Evidence) :
    applyRule check_2a70b631d5a6_35 e = result check_2a70b631d5a6_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a70b631d5a6_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a70b631d5a6_35.response = .yes :=
  triggered_iff check_2a70b631d5a6_35 e
example : tests check_2a70b631d5a6_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十一条（节选）　经营者有下列情形之一，法律、法规对处罚机关和处罚方式有规定的，从其规定；
按条内指引核对完整前件与适用依据分支
-/
def check_806d2f66e240_61 : Rule :=
  ⟨"经营者有下列情形之一，法律、法规对处罚机关和处罚方式有规定的", "从其规定", .referral⟩
theorem rule_806d2f66e240_61 (e : Evidence) :
    applyRule check_806d2f66e240_61 e = result check_806d2f66e240_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_61.response = .yes :=
  triggered_iff check_806d2f66e240_61 e
example : tests check_806d2f66e240_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第六十条（节选）　违反本条例第四十九条、第五十条规定，有下列情形之一的，由卫生健康、市场监督管理或者有关主管部门依照职责责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_ffdad61ffdf1_60 : Rule :=
  ⟨"违反本条例第四十九条、第五十条规定，有下列情形之一的", "由卫生健康、市场监督管理或者有关主管部门依照职责责令限期改正", .assignment⟩
theorem rule_ffdad61ffdf1_60 (e : Evidence) :
    applyRule check_ffdad61ffdf1_60 e = result check_ffdad61ffdf1_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffdad61ffdf1_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffdad61ffdf1_60.response = .yes :=
  triggered_iff check_ffdad61ffdf1_60 e
example : tests check_ffdad61ffdf1_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十八条（节选）　违反本条例第二十六条第一款规定，未对畜禽粪便、尸体和污水等废弃物进行科学处置造成污染的，由所在地人民政府生态环境主管部门责令限期改正，逾期不改正，对规模化养殖的，依照国家有关法律、行政法规处罚；
按条内指引核对完整前件与适用依据分支
-/
def check_bb557d6e4999_58 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，未对畜禽粪便、尸体和污水等废弃物进行科学处置造成污染的，由所在地人民政府生态环境主管部门责令限期改正，逾期不改正，对规模化养殖的", "依照国家有关法律、行政法规处罚", .referral⟩
theorem rule_bb557d6e4999_58 (e : Evidence) :
    applyRule check_bb557d6e4999_58 e = result check_bb557d6e4999_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb557d6e4999_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb557d6e4999_58.response = .yes :=
  triggered_iff check_bb557d6e4999_58 e
example : tests check_bb557d6e4999_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十一条（节选）　违反本条例第十二条第一款，第十三条规定，有下列情形之一的，由特种设备安全监督管理部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_aa9480b84d91_41 : Rule :=
  ⟨"违反本条例第十二条第一款，第十三条规定，有下列情形之一的", "由特种设备安全监督管理部门责令限期改正", .assignment⟩
theorem rule_aa9480b84d91_41 (e : Evidence) :
    applyRule check_aa9480b84d91_41 e = result check_aa9480b84d91_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa9480b84d91_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa9480b84d91_41.response = .yes :=
  triggered_iff check_aa9480b84d91_41 e
example : tests check_aa9480b84d91_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十二条（节选）　被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的，县级以上人民政府公安机关可以责令其接受社区戒毒。
按条内指引核对完整前件与可选分支
-/
def check_fc4f32a08667_52 : Rule :=
  ⟨"被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的", "县级以上人民政府公安机关可以责令其接受社区戒毒", .option⟩
theorem rule_fc4f32a08667_52 (e : Evidence) :
    applyRule check_fc4f32a08667_52 e = result check_fc4f32a08667_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_52.response = .yes :=
  triggered_iff check_fc4f32a08667_52 e
example : tests check_fc4f32a08667_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十六条（节选）　对控告、检举，人民政府统计机构应当受理，控告人、检举人要求保密的，应当为其保守秘密。
按条内指引核对完整前件与应办分支
-/
def check_a95482820f0a_16 : Rule :=
  ⟨"对控告、检举，人民政府统计机构应当受理，控告人、检举人要求保密的", "应当为其保守秘密", .duty⟩
theorem rule_a95482820f0a_16 (e : Evidence) :
    applyRule check_a95482820f0a_16 e = result check_a95482820f0a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a95482820f0a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a95482820f0a_16.response = .yes :=
  triggered_iff check_a95482820f0a_16 e
example : tests check_a95482820f0a_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十三条（节选）　任何单位和个人应当爱护界标、界线标志物，发现界标、界线标志物和边界通视道情况异常的，应当及时报告当地人民政府或者移民管理、公安、外事等有关部门。
按条内指引核对完整前件与应办分支
-/
def check_a3235f4120e7_13 : Rule :=
  ⟨"任何单位和个人应当爱护界标、界线标志物，发现界标、界线标志物和边界通视道情况异常的", "应当及时报告当地人民政府或者移民管理、公安、外事等有关部门", .duty⟩
theorem rule_a3235f4120e7_13 (e : Evidence) :
    applyRule check_a3235f4120e7_13 e = result check_a3235f4120e7_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3235f4120e7_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3235f4120e7_13.response = .yes :=
  triggered_iff check_a3235f4120e7_13 e
example : tests check_a3235f4120e7_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
