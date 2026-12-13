import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第七条（节选）　警务辅助人员在工作中做出显著成绩或者有突出贡献的，按照有关规定给予表彰、奖励。
分句明示条件·完整前件与适用依据分支
-/
def check_0ee12b4ac75d_7 : Rule :=
  ⟨"警务辅助人员在工作中做出显著成绩或者有突出贡献的", "按照有关规定给予表彰、奖励", .referral⟩
theorem rule_0ee12b4ac75d_7 (e : Evidence) :
    applyRule check_0ee12b4ac75d_7 e = result check_0ee12b4ac75d_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ee12b4ac75d_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ee12b4ac75d_7.response = .yes :=
  triggered_iff check_0ee12b4ac75d_7 e
example : tests check_0ee12b4ac75d_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十六条（节选）　在肥料中添加农药的，依照国家有关规定，按假农药处理。
分句明示条件·完整前件与适用依据分支
-/
def check_f1aa2e44d4e4_26 : Rule :=
  ⟨"在肥料中添加农药的", "依照国家有关规定，按假农药处理", .referral⟩
theorem rule_f1aa2e44d4e4_26 (e : Evidence) :
    applyRule check_f1aa2e44d4e4_26 e = result check_f1aa2e44d4e4_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1aa2e44d4e4_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1aa2e44d4e4_26.response = .yes :=
  triggered_iff check_f1aa2e44d4e4_26 e
example : tests check_f1aa2e44d4e4_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十二条（节选）　成员资格终止的，农民专业合作社应当在本财务年度终了时，将该成员所享有的由国家财政直接补助形成的财产份额，平均量化登记到本社现有成员的账户。
分句明示条件·完整前件与应办分支
-/
def check_902dd3cdc014_22 : Rule :=
  ⟨"成员资格终止的", "农民专业合作社应当在本财务年度终了时，将该成员所享有的由国家财政直接补助形成的财产份额，平均量化登记到本社现有成员的账户", .duty⟩
theorem rule_902dd3cdc014_22 (e : Evidence) :
    applyRule check_902dd3cdc014_22 e = result check_902dd3cdc014_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_902dd3cdc014_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_902dd3cdc014_22.response = .yes :=
  triggered_iff check_902dd3cdc014_22 e
example : tests check_902dd3cdc014_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第十八条（节选）　单位有第十六条、第十七条所列行为之一的，依照第十六条、第十七条的规定处罚，并对其直接负责的主管人员和其他直接责任人员处以罚款。
分句明示条件·完整前件与适用依据分支
-/
def check_7effc0f8ff6e_18 : Rule :=
  ⟨"单位有第十六条、第十七条所列行为之一的", "依照第十六条、第十七条的规定处罚，并对其直接负责的主管人员和其他直接责任人员处以罚款", .referral⟩
theorem rule_7effc0f8ff6e_18 (e : Evidence) :
    applyRule check_7effc0f8ff6e_18 e = result check_7effc0f8ff6e_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7effc0f8ff6e_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7effc0f8ff6e_18.response = .yes :=
  triggered_iff check_7effc0f8ff6e_18 e
example : tests check_7effc0f8ff6e_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四条（节选）　双方当事人不愿协商、协商不成或者达成和解协议后不履行的，可以向调解组织申请调解；
分句明示条件·完整前件与可选分支
-/
def check_ad20becafe1b_4 : Rule :=
  ⟨"双方当事人不愿协商、协商不成或者达成和解协议后不履行的", "可以向调解组织申请调解", .option⟩
theorem rule_ad20becafe1b_4 (e : Evidence) :
    applyRule check_ad20becafe1b_4 e = result check_ad20becafe1b_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad20becafe1b_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad20becafe1b_4.response = .yes :=
  triggered_iff check_ad20becafe1b_4 e
example : tests check_ad20becafe1b_4 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十七条（节选）　劳动合同期满，用人单位未与劳动者续订劳动合同，但是劳动者在用人单位安排下继续提供劳动的，用人单位应当自劳动合同期满之日起一个月内与劳动者续订劳动合同；
分句明示条件·完整前件与应办分支
-/
def check_7912c8cb29ce_17 : Rule :=
  ⟨"劳动合同期满，用人单位未与劳动者续订劳动合同，但是劳动者在用人单位安排下继续提供劳动的", "用人单位应当自劳动合同期满之日起一个月内与劳动者续订劳动合同", .duty⟩
theorem rule_7912c8cb29ce_17 (e : Evidence) :
    applyRule check_7912c8cb29ce_17 e = result check_7912c8cb29ce_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7912c8cb29ce_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7912c8cb29ce_17.response = .yes :=
  triggered_iff check_7912c8cb29ce_17 e
example : tests check_7912c8cb29ce_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第六十条（节选）　事业单位与实行聘用制的工作人员订立、履行、变更、解除或者终止劳动合同，法律、行政法规或者国务院另有规定的，依照其规定；
分句明示条件·完整前件与适用依据分支
-/
def check_7912c8cb29ce_60 : Rule :=
  ⟨"事业单位与实行聘用制的工作人员订立、履行、变更、解除或者终止劳动合同，法律、行政法规或者国务院另有规定的", "依照其规定", .referral⟩
theorem rule_7912c8cb29ce_60 (e : Evidence) :
    applyRule check_7912c8cb29ce_60 e = result check_7912c8cb29ce_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7912c8cb29ce_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7912c8cb29ce_60.response = .yes :=
  triggered_iff check_7912c8cb29ce_60 e
example : tests check_7912c8cb29ce_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十六条（节选）　本条例另有规定的，依照本条例规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_fc34e37477a7_36 : Rule :=
  ⟨"本条例另有规定的", "依照本条例规定执行", .referral⟩
theorem rule_fc34e37477a7_36 (e : Evidence) :
    applyRule check_fc34e37477a7_36 e = result check_fc34e37477a7_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc34e37477a7_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc34e37477a7_36.response = .yes :=
  triggered_iff check_fc34e37477a7_36 e
example : tests check_fc34e37477a7_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十八条（节选）　拒不执行口岸综合管理机构的处理决定，影响口岸正常运转，造成恶劣影响或者经济损失的，口岸综合管理机构可以视情节轻重，对直接责任人员或者主要负责人予以通报批评，并建议其所在单位或者上级主管机关给予行政处分。
分句明示条件·完整前件与可选分支
-/
def check_f9bad2dc8c42_28 : Rule :=
  ⟨"拒不执行口岸综合管理机构的处理决定，影响口岸正常运转，造成恶劣影响或者经济损失的", "口岸综合管理机构可以视情节轻重，对直接责任人员或者主要负责人予以通报批评，并建议其所在单位或者上级主管机关给予行政处分", .option⟩
theorem rule_f9bad2dc8c42_28 (e : Evidence) :
    applyRule check_f9bad2dc8c42_28 e = result check_f9bad2dc8c42_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9bad2dc8c42_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9bad2dc8c42_28.response = .yes :=
  triggered_iff check_f9bad2dc8c42_28 e
example : tests check_f9bad2dc8c42_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三十条（节选）　依照本条例实施罚款处罚的，应当使用省财政部门统一制发的罚款收据，罚款缴同级财政。
分句明示条件·完整前件与应办分支
-/
def check_f9bad2dc8c42_30 : Rule :=
  ⟨"依照本条例实施罚款处罚的", "应当使用省财政部门统一制发的罚款收据，罚款缴同级财政", .duty⟩
theorem rule_f9bad2dc8c42_30 (e : Evidence) :
    applyRule check_f9bad2dc8c42_30 e = result check_f9bad2dc8c42_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9bad2dc8c42_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9bad2dc8c42_30.response = .yes :=
  triggered_iff check_f9bad2dc8c42_30 e
example : tests check_f9bad2dc8c42_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第二十三条（节选）　违反本条例，拒绝或者没有能力对不符合国家安全要求的电子通信工具、器材等设备、设施进行技术处理的，由国家安全机关依法予以查封、扣押。
分句明示条件·完整前件与指定办理分支
-/
def check_68e7e3060abe_23 : Rule :=
  ⟨"违反本条例，拒绝或者没有能力对不符合国家安全要求的电子通信工具、器材等设备、设施进行技术处理的", "由国家安全机关依法予以查封、扣押", .assignment⟩
theorem rule_68e7e3060abe_23 (e : Evidence) :
    applyRule check_68e7e3060abe_23 e = result check_68e7e3060abe_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68e7e3060abe_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68e7e3060abe_23.response = .yes :=
  triggered_iff check_68e7e3060abe_23 e
example : tests check_68e7e3060abe_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第七十一条（节选）　发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的，不予追究相关责任。
分句明示条件·完整前件与排除分支
-/
def check_f2944509df6c_71 : Rule :=
  ⟨"发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的", "不予追究相关责任", .exclusion⟩
theorem rule_f2944509df6c_71 (e : Evidence) :
    applyRule check_f2944509df6c_71 e = result check_f2944509df6c_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2944509df6c_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2944509df6c_71.response = .yes :=
  triggered_iff check_f2944509df6c_71 e
example : tests check_f2944509df6c_71 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第七十九条（节选）　本条例规定的行政处罚，未明确实施机关的，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责实施。
分句明示条件·完整前件与指定办理分支
-/
def check_f2944509df6c_79 : Rule :=
  ⟨"本条例规定的行政处罚，未明确实施机关的", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责实施", .assignment⟩
theorem rule_f2944509df6c_79 (e : Evidence) :
    applyRule check_f2944509df6c_79 e = result check_f2944509df6c_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2944509df6c_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2944509df6c_79.response = .yes :=
  triggered_iff check_f2944509df6c_79 e
example : tests check_f2944509df6c_79 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十五条（节选）　村民委员会任期届满后不按照规定进行换届选举或者经批准延期后仍不能按时完成换届选举的，由乡镇人民政府、街道办事处召集村民会议、村民代表会议或者各村民小组会议，推选产生村民选举委员会，依法举行换届选举。
分句明示条件·完整前件与指定办理分支
-/
def check_6b19ac689f38_25 : Rule :=
  ⟨"村民委员会任期届满后不按照规定进行换届选举或者经批准延期后仍不能按时完成换届选举的", "由乡镇人民政府、街道办事处召集村民会议、村民代表会议或者各村民小组会议，推选产生村民选举委员会，依法举行换届选举", .assignment⟩
theorem rule_6b19ac689f38_25 (e : Evidence) :
    applyRule check_6b19ac689f38_25 e = result check_6b19ac689f38_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b19ac689f38_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b19ac689f38_25.response = .yes :=
  triggered_iff check_6b19ac689f38_25 e
example : tests check_6b19ac689f38_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十五条（节选）　撤销村民委员会设立居民委员会，但是村集体经济改制未完成的，应当执行本办法。
分句明示条件·完整前件与应办分支
-/
def check_6b19ac689f38_55 : Rule :=
  ⟨"撤销村民委员会设立居民委员会，但是村集体经济改制未完成的", "应当执行本办法", .duty⟩
theorem rule_6b19ac689f38_55 (e : Evidence) :
    applyRule check_6b19ac689f38_55 e = result check_6b19ac689f38_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b19ac689f38_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b19ac689f38_55.response = .yes :=
  triggered_iff check_6b19ac689f38_55 e
example : tests check_6b19ac689f38_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十八条（节选）　公安机关交通管理部门发现机动车在禁止停车的道路或者其他妨碍交通的地点停车的，应当先实施语音告知提醒，劝其在规定时限内驶离；
分句明示条件·完整前件与应办分支
-/
def check_f8d99323e4e3_48 : Rule :=
  ⟨"公安机关交通管理部门发现机动车在禁止停车的道路或者其他妨碍交通的地点停车的", "应当先实施语音告知提醒，劝其在规定时限内驶离", .duty⟩
theorem rule_f8d99323e4e3_48 (e : Evidence) :
    applyRule check_f8d99323e4e3_48 e = result check_f8d99323e4e3_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8d99323e4e3_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8d99323e4e3_48.response = .yes :=
  triggered_iff check_f8d99323e4e3_48 e
example : tests check_f8d99323e4e3_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十条（节选）　违反本实施办法第十五条规定的，人民警察应当予以制止；
分句明示条件·完整前件与应办分支
-/
def check_97c81e100efc_20 : Rule :=
  ⟨"违反本实施办法第十五条规定的", "人民警察应当予以制止", .duty⟩
theorem rule_97c81e100efc_20 (e : Evidence) :
    applyRule check_97c81e100efc_20 e = result check_97c81e100efc_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97c81e100efc_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97c81e100efc_20.response = .yes :=
  triggered_iff check_97c81e100efc_20 e
example : tests check_97c81e100efc_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十八条（节选）　华侨在本省就业的，用人单位应当在订立书面劳动合同后，及时向当地人力资源社会保障部门申请办理合法就业手续，并持华侨本人的有效护照、劳动合同等材料，按照国家和省有关规定到当地社会保险经办机构办理社会保险登记。
分句明示条件·完整前件与应办分支
-/
def check_91da483a32ec_28 : Rule :=
  ⟨"华侨在本省就业的", "用人单位应当在订立书面劳动合同后，及时向当地人力资源社会保障部门申请办理合法就业手续，并持华侨本人的有效护照、劳动合同等材料，按照国家和省有关规定到当地社会保险经办机构办理社会保险登记", .duty⟩
theorem rule_91da483a32ec_28 (e : Evidence) :
    applyRule check_91da483a32ec_28 e = result check_91da483a32ec_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91da483a32ec_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91da483a32ec_28.response = .yes :=
  triggered_iff check_91da483a32ec_28 e
example : tests check_91da483a32ec_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十七条（节选）　单位不如实申报适龄公民数量，不如实反映适龄公民政治表现，阻碍公民参加兵役登记和征集的，由兵役机关提请同级政府责成其主管部门对单位负责人或者法定代表人给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_75da99fbd1ba_17 : Rule :=
  ⟨"单位不如实申报适龄公民数量，不如实反映适龄公民政治表现，阻碍公民参加兵役登记和征集的", "由兵役机关提请同级政府责成其主管部门对单位负责人或者法定代表人给予行政处分", .assignment⟩
theorem rule_75da99fbd1ba_17 (e : Evidence) :
    applyRule check_75da99fbd1ba_17 e = result check_75da99fbd1ba_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75da99fbd1ba_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75da99fbd1ba_17.response = .yes :=
  triggered_iff check_75da99fbd1ba_17 e
example : tests check_75da99fbd1ba_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十八条（节选）　兵役、公安、劳动、人事、教育和工商等部门，对没有进行兵役登记，拒绝、逃避兵役登记、体检、征集或者在体检中弄虚作假的行为未按第十二条、第十三条规定处理的，由同级人民政府责令其作出处理。
分句明示条件·完整前件与指定办理分支
-/
def check_75da99fbd1ba_18 : Rule :=
  ⟨"兵役、公安、劳动、人事、教育和工商等部门，对没有进行兵役登记，拒绝、逃避兵役登记、体检、征集或者在体检中弄虚作假的行为未按第十二条、第十三条规定处理的", "由同级人民政府责令其作出处理", .assignment⟩
theorem rule_75da99fbd1ba_18 (e : Evidence) :
    applyRule check_75da99fbd1ba_18 e = result check_75da99fbd1ba_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75da99fbd1ba_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75da99fbd1ba_18.response = .yes :=
  triggered_iff check_75da99fbd1ba_18 e
example : tests check_75da99fbd1ba_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十二条（节选）　违反本条例规定，以志愿服务名义从事与志愿服务无关活动的，由县级以上人民政府民政、市场监督管理和公安等部门,依据各自职责依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_bc1e5508ad48_42 : Rule :=
  ⟨"违反本条例规定，以志愿服务名义从事与志愿服务无关活动的", "由县级以上人民政府民政、市场监督管理和公安等部门,依据各自职责依法查处", .assignment⟩
theorem rule_bc1e5508ad48_42 (e : Evidence) :
    applyRule check_bc1e5508ad48_42 e = result check_bc1e5508ad48_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc1e5508ad48_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc1e5508ad48_42.response = .yes :=
  triggered_iff check_bc1e5508ad48_42 e
example : tests check_bc1e5508ad48_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第七十条（节选）　违反本条例规定，个人虚构求助信息骗取财产的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_5f75e283cdf8_70 : Rule :=
  ⟨"违反本条例规定，个人虚构求助信息骗取财产的", "由公安机关依法查处", .assignment⟩
theorem rule_5f75e283cdf8_70 (e : Evidence) :
    applyRule check_5f75e283cdf8_70 e = result check_5f75e283cdf8_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f75e283cdf8_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f75e283cdf8_70.response = .yes :=
  triggered_iff check_5f75e283cdf8_70 e
example : tests check_5f75e283cdf8_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十一条（节选）　生产、进口或者销售微功率短距离无线电发射设备的，不适用本章关于无线电发射设备型号核准的相关规定。
分句明示条件·完整前件与排除分支
-/
def check_64bbfdf49564_31 : Rule :=
  ⟨"生产、进口或者销售微功率短距离无线电发射设备的", "不适用本章关于无线电发射设备型号核准的相关规定", .exclusion⟩
theorem rule_64bbfdf49564_31 (e : Evidence) :
    applyRule check_64bbfdf49564_31 e = result check_64bbfdf49564_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64bbfdf49564_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64bbfdf49564_31.response = .yes :=
  triggered_iff check_64bbfdf49564_31 e
example : tests check_64bbfdf49564_31 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十七条（节选）　违反本条例规定，企业提供的产品、服务不符合其公开标准的技术要求，造成虚假宣传或者引人误解宣传的，依照有关法律、法规的规定查处，并记入信用档案，向社会公布。
分句明示条件·完整前件与适用依据分支
-/
def check_9a2c971c9263_37 : Rule :=
  ⟨"违反本条例规定，企业提供的产品、服务不符合其公开标准的技术要求，造成虚假宣传或者引人误解宣传的", "依照有关法律、法规的规定查处，并记入信用档案，向社会公布", .referral⟩
theorem rule_9a2c971c9263_37 (e : Evidence) :
    applyRule check_9a2c971c9263_37 e = result check_9a2c971c9263_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a2c971c9263_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a2c971c9263_37.response = .yes :=
  triggered_iff check_9a2c971c9263_37 e
example : tests check_9a2c971c9263_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第四十二条（节选）　违反本条例规定，擅自变更公民民族成份的，由公安机关会同民族事务部门依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_a9a5c0a9a0a5_42 : Rule :=
  ⟨"违反本条例规定，擅自变更公民民族成份的", "由公安机关会同民族事务部门依法予以处理", .assignment⟩
theorem rule_a9a5c0a9a0a5_42 (e : Evidence) :
    applyRule check_a9a5c0a9a0a5_42 e = result check_a9a5c0a9a0a5_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9a5c0a9a0a5_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9a5c0a9a0a5_42.response = .yes :=
  triggered_iff check_a9a5c0a9a0a5_42 e
example : tests check_a9a5c0a9a0a5_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十四条（节选）　未经设计审核或者设计审核不合格的，不得施工；
分句明示条件·完整前件与禁止分支
-/
def check_be091daf549b_24 : Rule :=
  ⟨"未经设计审核或者设计审核不合格的", "不得施工", .ban⟩
theorem rule_be091daf549b_24 (e : Evidence) :
    applyRule check_be091daf549b_24 e = result check_be091daf549b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be091daf549b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be091daf549b_24.response = .yes :=
  triggered_iff check_be091daf549b_24 e
example : tests check_be091daf549b_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第二十七条（节选）　违反本条例，盗采海砂或者非法打捞海底文物、沉船沉物的，由公安边防机关收缴盗采、打捞设施设备和非法获取的财物；
分句明示条件·完整前件与指定办理分支
-/
def check_a3551adf0959_27 : Rule :=
  ⟨"违反本条例，盗采海砂或者非法打捞海底文物、沉船沉物的", "由公安边防机关收缴盗采、打捞设施设备和非法获取的财物", .assignment⟩
theorem rule_a3551adf0959_27 (e : Evidence) :
    applyRule check_a3551adf0959_27 e = result check_a3551adf0959_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3551adf0959_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3551adf0959_27.response = .yes :=
  triggered_iff check_a3551adf0959_27 e
example : tests check_a3551adf0959_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十条（节选）　适龄特殊需要儿童、青少年能够适应学校学习生活、接受普通教育的，依照《中华人民共和国义务教育法》的规定就近到普通学校接受义务教育。
分句明示条件·完整前件与适用依据分支
-/
def check_8055cd1bac91_20 : Rule :=
  ⟨"适龄特殊需要儿童、青少年能够适应学校学习生活、接受普通教育的", "依照《中华人民共和国义务教育法》的规定就近到普通学校接受义务教育", .referral⟩
theorem rule_8055cd1bac91_20 (e : Evidence) :
    applyRule check_8055cd1bac91_20 e = result check_8055cd1bac91_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8055cd1bac91_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8055cd1bac91_20.response = .yes :=
  triggered_iff check_8055cd1bac91_20 e
example : tests check_8055cd1bac91_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十七条（节选）　省人大常委会对有本条例第三十六条所列行为之一的，可以责令其依法予以纠正；
分句明示条件·完整前件与可选分支
-/
def check_effea198ecce_37 : Rule :=
  ⟨"省人大常委会对有本条例第三十六条所列行为之一的", "可以责令其依法予以纠正", .option⟩
theorem rule_effea198ecce_37 (e : Evidence) :
    applyRule check_effea198ecce_37 e = result check_effea198ecce_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_effea198ecce_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_effea198ecce_37.response = .yes :=
  triggered_iff check_effea198ecce_37 e
example : tests check_effea198ecce_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第九十二条（节选）　违反本条例规定，单位或者个人不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的，由公安机关依法给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_b3e14f148fa0_92 : Rule :=
  ⟨"违反本条例规定，单位或者个人不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_b3e14f148fa0_92 (e : Evidence) :
    applyRule check_b3e14f148fa0_92 e = result check_b3e14f148fa0_92.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3e14f148fa0_92.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3e14f148fa0_92.response = .yes :=
  triggered_iff check_b3e14f148fa0_92 e
example : tests check_b3e14f148fa0_92 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十六条（节选）　精神卫生医疗机构评估精神障碍患者不需要继续住院治疗的，应当立即通知患者及其监护人办理出院手续，并转介患者至其现居住地社区开展随访管理或者康复服务；
分句明示条件·完整前件与应办分支
-/
def check_2ea357cf28ea_26 : Rule :=
  ⟨"精神卫生医疗机构评估精神障碍患者不需要继续住院治疗的", "应当立即通知患者及其监护人办理出院手续，并转介患者至其现居住地社区开展随访管理或者康复服务", .duty⟩
theorem rule_2ea357cf28ea_26 (e : Evidence) :
    applyRule check_2ea357cf28ea_26 e = result check_2ea357cf28ea_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ea357cf28ea_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ea357cf28ea_26.response = .yes :=
  triggered_iff check_2ea357cf28ea_26 e
example : tests check_2ea357cf28ea_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十三条（节选）　初创小微企业吸纳退役军人就业并与其签订一年以上期限劳动合同、依法缴纳社会保险满一年的，按照省有关规定给予一次性奖励。
分句明示条件·完整前件与适用依据分支
-/
def check_264d51e8f2ad_33 : Rule :=
  ⟨"初创小微企业吸纳退役军人就业并与其签订一年以上期限劳动合同、依法缴纳社会保险满一年的", "按照省有关规定给予一次性奖励", .referral⟩
theorem rule_264d51e8f2ad_33 (e : Evidence) :
    applyRule check_264d51e8f2ad_33 e = result check_264d51e8f2ad_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_264d51e8f2ad_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_264d51e8f2ad_33.response = .yes :=
  triggered_iff check_264d51e8f2ad_33 e
example : tests check_264d51e8f2ad_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十八条（节选）　违反本条例，在高新技术企业认定工作中，科学技术行政部门和高新区管理机构及其工作人员不严格按照规定办理，或者未在规定时限内作出决定，或者不予认定又拒不说明理由的，由本级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_320154dd1bad_48 : Rule :=
  ⟨"违反本条例，在高新技术企业认定工作中，科学技术行政部门和高新区管理机构及其工作人员不严格按照规定办理，或者未在规定时限内作出决定，或者不予认定又拒不说明理由的", "由本级人民政府责令限期改正", .assignment⟩
theorem rule_320154dd1bad_48 (e : Evidence) :
    applyRule check_320154dd1bad_48 e = result check_320154dd1bad_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_320154dd1bad_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_320154dd1bad_48.response = .yes :=
  triggered_iff check_320154dd1bad_48 e
example : tests check_320154dd1bad_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十一条（节选）　在齐长城建设控制地带或者齐长城保护规划未禁止工程建设的保护范围内进行工程建设的，应当依照《中华人民共和国文物保护法》有关规定报请审批。
分句明示条件·完整前件与应办分支
-/
def check_9b110b0239be_21 : Rule :=
  ⟨"在齐长城建设控制地带或者齐长城保护规划未禁止工程建设的保护范围内进行工程建设的", "应当依照《中华人民共和国文物保护法》有关规定报请审批", .duty⟩
theorem rule_9b110b0239be_21 (e : Evidence) :
    applyRule check_9b110b0239be_21 e = result check_9b110b0239be_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b110b0239be_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b110b0239be_21.response = .yes :=
  triggered_iff check_9b110b0239be_21 e
example : tests check_9b110b0239be_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十六条（节选）　齐长城突发严重危险但是暂时不能进行彻底修缮的，齐长城所在地的县级以上人民政府及其文物主管部门应当组织对齐长城采取具有可逆性的临时抢险加固措施，避免险情扩大，并及时补办审批手续。
分句明示条件·完整前件与应办分支
-/
def check_9b110b0239be_26 : Rule :=
  ⟨"齐长城突发严重危险但是暂时不能进行彻底修缮的", "齐长城所在地的县级以上人民政府及其文物主管部门应当组织对齐长城采取具有可逆性的临时抢险加固措施，避免险情扩大，并及时补办审批手续", .duty⟩
theorem rule_9b110b0239be_26 (e : Evidence) :
    applyRule check_9b110b0239be_26 e = result check_9b110b0239be_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b110b0239be_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b110b0239be_26.response = .yes :=
  triggered_iff check_9b110b0239be_26 e
example : tests check_9b110b0239be_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
