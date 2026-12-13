import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十二条（节选）　国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当及时将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_f58f26040028_42 : Rule :=
  ⟨"国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当及时将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_f58f26040028_42 (e : Evidence) :
    applyRule check_f58f26040028_42 e = result check_f58f26040028_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f58f26040028_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f58f26040028_42.response = .yes :=
  triggered_iff check_f58f26040028_42 e
example : tests check_f58f26040028_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十九条（节选）　对扰乱地方铁路车站、列车秩序或侵害旅客合法权益和危害铁路行车安全的行为，铁路工作人员有权制止，制止不听或情节严重的，可以扭送公安机关处理。
按条内指引核对完整前件与可选分支
-/
def check_0a94fb1f6351_29 : Rule :=
  ⟨"对扰乱地方铁路车站、列车秩序或侵害旅客合法权益和危害铁路行车安全的行为，铁路工作人员有权制止，制止不听或情节严重的", "可以扭送公安机关处理", .option⟩
theorem rule_0a94fb1f6351_29 (e : Evidence) :
    applyRule check_0a94fb1f6351_29 e = result check_0a94fb1f6351_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a94fb1f6351_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a94fb1f6351_29.response = .yes :=
  triggered_iff check_0a94fb1f6351_29 e
example : tests check_0a94fb1f6351_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十一条（节选）　未经登记以宗教团体名义进行宗教活动的，由人民政府民政部门依法处理，宗教事务部门配合，其中被取缔后仍进行活动的，由公安部门依法处理。
按条内指引核对完整前件与指定办理分支
-/
def check_8ac7202f8442_61 : Rule :=
  ⟨"未经登记以宗教团体名义进行宗教活动的，由人民政府民政部门依法处理，宗教事务部门配合，其中被取缔后仍进行活动的", "由公安部门依法处理", .assignment⟩
theorem rule_8ac7202f8442_61 (e : Evidence) :
    applyRule check_8ac7202f8442_61 e = result check_8ac7202f8442_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ac7202f8442_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ac7202f8442_61.response = .yes :=
  triggered_iff check_8ac7202f8442_61 e
example : tests check_8ac7202f8442_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十八条（节选）　乡镇企业违反土地管理、自然资源开发、环境保护、产品质量、劳动安全、税收及其他法律、法规的，除按照有关法律、法规处理外，在其改正之前，乡镇企业行政管理部门应当根据情节轻重停止其享受《中华人民共和国乡镇企业法》和本办法规定的部分或者全部优惠。
按条内指引核对完整前件与应办分支
-/
def check_40d2b33f9872_38 : Rule :=
  ⟨"乡镇企业违反土地管理、自然资源开发、环境保护、产品质量、劳动安全、税收及其他法律、法规的，除按照有关法律、法规处理外，在其改正之前", "乡镇企业行政管理部门应当根据情节轻重停止其享受《中华人民共和国乡镇企业法》和本办法规定的部分或者全部优惠", .duty⟩
theorem rule_40d2b33f9872_38 (e : Evidence) :
    applyRule check_40d2b33f9872_38 e = result check_40d2b33f9872_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40d2b33f9872_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40d2b33f9872_38.response = .yes :=
  triggered_iff check_40d2b33f9872_38 e
example : tests check_40d2b33f9872_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十一条（节选）　另行选举时，根据在第一次投票时得票多少的顺序，按照《选举法》第三十一条规定的差额比例，确定候选人名单。
按条内指引核对完整前件与适用依据分支
-/
def check_e172c3ca7463_51 : Rule :=
  ⟨"另行选举时", "根据在第一次投票时得票多少的顺序，按照《选举法》第三十一条规定的差额比例，确定候选人名单", .referral⟩
theorem rule_e172c3ca7463_51 (e : Evidence) :
    applyRule check_e172c3ca7463_51 e = result check_e172c3ca7463_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e172c3ca7463_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e172c3ca7463_51.response = .yes :=
  triggered_iff check_e172c3ca7463_51 e
example : tests check_e172c3ca7463_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十六条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_e172c3ca7463_56 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_e172c3ca7463_56 (e : Evidence) :
    applyRule check_e172c3ca7463_56 e = result check_e172c3ca7463_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e172c3ca7463_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e172c3ca7463_56.response = .yes :=
  triggered_iff check_e172c3ca7463_56 e
example : tests check_e172c3ca7463_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十三条（节选）　依法应当编制水土保持方案而未编制的，或者水土保持方案未经有审批权的水行政主管部门批准的，生产建设项目不得开工建设。
按条内指引核对完整前件与禁止分支
-/
def check_2b68b592b27e_23 : Rule :=
  ⟨"依法应当编制水土保持方案而未编制的，或者水土保持方案未经有审批权的水行政主管部门批准的", "生产建设项目不得开工建设", .ban⟩
theorem rule_2b68b592b27e_23 (e : Evidence) :
    applyRule check_2b68b592b27e_23 e = result check_2b68b592b27e_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b68b592b27e_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b68b592b27e_23.response = .yes :=
  triggered_iff check_2b68b592b27e_23 e
example : tests check_2b68b592b27e_23 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十六条（节选）　被督导单位及其工作人员有下列情形之一的，由教育督导机构通报批评并责令其改正；
按条内指引核对完整前件与指定办理分支
-/
def check_7fe741706a5f_36 : Rule :=
  ⟨"被督导单位及其工作人员有下列情形之一的", "由教育督导机构通报批评并责令其改正", .assignment⟩
theorem rule_7fe741706a5f_36 (e : Evidence) :
    applyRule check_7fe741706a5f_36 e = result check_7fe741706a5f_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fe741706a5f_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fe741706a5f_36.response = .yes :=
  triggered_iff check_7fe741706a5f_36 e
example : tests check_7fe741706a5f_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第三十三条（节选）　违反本条例有下列行为之一的，由气象主管机构责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_62eec632d8a4_33 : Rule :=
  ⟨"违反本条例有下列行为之一的", "由气象主管机构责令限期改正", .assignment⟩
theorem rule_62eec632d8a4_33 (e : Evidence) :
    applyRule check_62eec632d8a4_33 e = result check_62eec632d8a4_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62eec632d8a4_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62eec632d8a4_33.response = .yes :=
  triggered_iff check_62eec632d8a4_33 e
example : tests check_62eec632d8a4_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十一条（节选）　前款所列场所应当建立巡查制度，发现场所内有涉毒行为的，应当立即向公安机关报告。
按条内指引核对完整前件与应办分支
-/
def check_cfdbd5f9f651_21 : Rule :=
  ⟨"前款所列场所应当建立巡查制度，发现场所内有涉毒行为的", "应当立即向公安机关报告", .duty⟩
theorem rule_cfdbd5f9f651_21 (e : Evidence) :
    applyRule check_cfdbd5f9f651_21 e = result check_cfdbd5f9f651_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cfdbd5f9f651_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cfdbd5f9f651_21.response = .yes :=
  triggered_iff check_cfdbd5f9f651_21 e
example : tests check_cfdbd5f9f651_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十四条（节选）　任何组织或者个人有下列行为之一的，由其所在单位或者有管理权限的部门依法对责任人员给予处分；
按条内指引核对完整前件与指定办理分支
-/
def check_4fce27b38f0f_34 : Rule :=
  ⟨"任何组织或者个人有下列行为之一的", "由其所在单位或者有管理权限的部门依法对责任人员给予处分", .assignment⟩
theorem rule_4fce27b38f0f_34 (e : Evidence) :
    applyRule check_4fce27b38f0f_34 e = result check_4fce27b38f0f_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fce27b38f0f_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fce27b38f0f_34.response = .yes :=
  triggered_iff check_4fce27b38f0f_34 e
example : tests check_4fce27b38f0f_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十三条（节选）　安装、出租的计量器具，依法应当实行强制检定的，未按照规定申请检定或者检定不合格的，不得使用、出租。
按条内指引核对完整前件与禁止分支
-/
def check_12406aee531a_13 : Rule :=
  ⟨"安装、出租的计量器具，依法应当实行强制检定的，未按照规定申请检定或者检定不合格的", "不得使用、出租", .ban⟩
theorem rule_12406aee531a_13 (e : Evidence) :
    applyRule check_12406aee531a_13 e = result check_12406aee531a_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12406aee531a_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12406aee531a_13.response = .yes :=
  triggered_iff check_12406aee531a_13 e
example : tests check_12406aee531a_13 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十五条（节选）　用人单位有下列行为之一的，由公安机关对责任人员依法给予行政处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_22cf6d0080c0_45 : Rule :=
  ⟨"用人单位有下列行为之一的", "由公安机关对责任人员依法给予行政处罚", .assignment⟩
theorem rule_22cf6d0080c0_45 (e : Evidence) :
    applyRule check_22cf6d0080c0_45 e = result check_22cf6d0080c0_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22cf6d0080c0_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22cf6d0080c0_45.response = .yes :=
  triggered_iff check_22cf6d0080c0_45 e
example : tests check_22cf6d0080c0_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
