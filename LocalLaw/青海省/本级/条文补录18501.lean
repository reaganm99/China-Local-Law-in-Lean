import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第五十一条（节选）　违反本条例规定，县级以上人民政府中医药主管部门和其他有关部门及其工作人员有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_2856aecad94c_51 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府中医药主管部门和其他有关部门及其工作人员有下列情形之一的", "由本级人民政府或者上级人民政府有关部门责令改正", .assignment⟩
theorem rule_2856aecad94c_51 (e : Evidence) :
    applyRule check_2856aecad94c_51 e = result check_2856aecad94c_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2856aecad94c_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2856aecad94c_51.response = .yes :=
  triggered_iff check_2856aecad94c_51 e
example : tests check_2856aecad94c_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十七条（节选）　国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_b84ce2eb02a2_37 : Rule :=
  ⟨"国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_b84ce2eb02a2_37 (e : Evidence) :
    applyRule check_b84ce2eb02a2_37 e = result check_b84ce2eb02a2_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b84ce2eb02a2_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b84ce2eb02a2_37.response = .yes :=
  triggered_iff check_b84ce2eb02a2_37 e
example : tests check_b84ce2eb02a2_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十三条（节选）　有下列行为之一，尚未构成犯罪的，依照治安管理相关法律规定处理；
按条内指引核对完整前件与适用依据分支
-/
def check_15f3f914075c_43 : Rule :=
  ⟨"有下列行为之一，尚未构成犯罪的", "依照治安管理相关法律规定处理", .referral⟩
theorem rule_15f3f914075c_43 (e : Evidence) :
    applyRule check_15f3f914075c_43 e = result check_15f3f914075c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_15f3f914075c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_15f3f914075c_43.response = .yes :=
  triggered_iff check_15f3f914075c_43 e
example : tests check_15f3f914075c_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第十一条（节选）　经批准的可可西里自然遗产地规划不得擅自变更或者调整，确需变更或者调整的，应当报经原审批机关批准。
按条内指引核对完整前件与应办分支
-/
def check_a5cdea476cfb_11 : Rule :=
  ⟨"经批准的可可西里自然遗产地规划不得擅自变更或者调整，确需变更或者调整的", "应当报经原审批机关批准", .duty⟩
theorem rule_a5cdea476cfb_11 (e : Evidence) :
    applyRule check_a5cdea476cfb_11 e = result check_a5cdea476cfb_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5cdea476cfb_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5cdea476cfb_11.response = .yes :=
  triggered_iff check_a5cdea476cfb_11 e
example : tests check_a5cdea476cfb_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十六条（节选）　学校有下列情形之一的，由县级以上人民政府教育行政部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_824ff4829c3a_56 : Rule :=
  ⟨"学校有下列情形之一的", "由县级以上人民政府教育行政部门责令限期改正", .assignment⟩
theorem rule_824ff4829c3a_56 (e : Evidence) :
    applyRule check_824ff4829c3a_56 e = result check_824ff4829c3a_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_824ff4829c3a_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_824ff4829c3a_56.response = .yes :=
  triggered_iff check_824ff4829c3a_56 e
example : tests check_824ff4829c3a_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十六条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_3f133be2ef77_66 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_3f133be2ef77_66 (e : Evidence) :
    applyRule check_3f133be2ef77_66 e = result check_3f133be2ef77_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f133be2ef77_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f133be2ef77_66.response = .yes :=
  triggered_iff check_3f133be2ef77_66 e
example : tests check_3f133be2ef77_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十五条（节选）　离婚、丧偶妇女有权处分自己的财产，携带自己的财产再婚时，任何人不得干涉。
按条内指引核对完整前件与禁止分支
-/
def check_dfad5a081c20_25 : Rule :=
  ⟨"离婚、丧偶妇女有权处分自己的财产，携带自己的财产再婚时", "任何人不得干涉", .ban⟩
theorem rule_dfad5a081c20_25 (e : Evidence) :
    applyRule check_dfad5a081c20_25 e = result check_dfad5a081c20_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfad5a081c20_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfad5a081c20_25.response = .yes :=
  triggered_iff check_dfad5a081c20_25 e
example : tests check_dfad5a081c20_25 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十四条（节选）　经婚前医学检查，有下列情形之一的，医师应当提出医学意见；
按条内指引核对完整前件与应办分支
-/
def check_6fb228e6e27c_14 : Rule :=
  ⟨"经婚前医学检查，有下列情形之一的", "医师应当提出医学意见", .duty⟩
theorem rule_6fb228e6e27c_14 (e : Evidence) :
    applyRule check_6fb228e6e27c_14 e = result check_6fb228e6e27c_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6fb228e6e27c_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6fb228e6e27c_14.response = .yes :=
  triggered_iff check_6fb228e6e27c_14 e
example : tests check_6fb228e6e27c_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十三条（节选）　注册登记的非机动车所有权发生转移的，当事人应当携带本人身份证明和车辆、号牌、行驶证，到登记该非机动车的公安机关交通管理部门及时办理转移登记。
按条内指引核对完整前件与应办分支
-/
def check_066e86fbdc3a_23 : Rule :=
  ⟨"注册登记的非机动车所有权发生转移的", "当事人应当携带本人身份证明和车辆、号牌、行驶证，到登记该非机动车的公安机关交通管理部门及时办理转移登记", .duty⟩
theorem rule_066e86fbdc3a_23 (e : Evidence) :
    applyRule check_066e86fbdc3a_23 e = result check_066e86fbdc3a_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_066e86fbdc3a_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_066e86fbdc3a_23.response = .yes :=
  triggered_iff check_066e86fbdc3a_23 e
example : tests check_066e86fbdc3a_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四十二条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府林业草原行政主管部门责令限期完成造林任务；
按条内指引核对完整前件与指定办理分支
-/
def check_485e4db4bdc5_42 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由县级以上人民政府林业草原行政主管部门责令限期完成造林任务", .assignment⟩
theorem rule_485e4db4bdc5_42 (e : Evidence) :
    applyRule check_485e4db4bdc5_42 e = result check_485e4db4bdc5_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_485e4db4bdc5_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_485e4db4bdc5_42.response = .yes :=
  triggered_iff check_485e4db4bdc5_42 e
example : tests check_485e4db4bdc5_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四十四条（节选）　国家行政机关工作人员有下列行为之一的，由其所在行政主管部门或者监察机关给予处分；
按条内指引核对完整前件与指定办理分支
-/
def check_485e4db4bdc5_44 : Rule :=
  ⟨"国家行政机关工作人员有下列行为之一的", "由其所在行政主管部门或者监察机关给予处分", .assignment⟩
theorem rule_485e4db4bdc5_44 (e : Evidence) :
    applyRule check_485e4db4bdc5_44 e = result check_485e4db4bdc5_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_485e4db4bdc5_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_485e4db4bdc5_44.response = .yes :=
  triggered_iff check_485e4db4bdc5_44 e
example : tests check_485e4db4bdc5_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第三条（节选）　执法机关在执行罚款、没收财物（以下简称罚没处罚）时，应当以事实为根据，以法律为准绳，坚持教育与处罚相结合的原则。
按条内指引核对完整前件与应办分支
-/
def check_0ae117306670_3 : Rule :=
  ⟨"执法机关在执行罚款、没收财物（以下简称罚没处罚）时", "应当以事实为根据，以法律为准绳，坚持教育与处罚相结合的原则", .duty⟩
theorem rule_0ae117306670_3 (e : Evidence) :
    applyRule check_0ae117306670_3 e = result check_0ae117306670_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ae117306670_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ae117306670_3.response = .yes :=
  triggered_iff check_0ae117306670_3 e
example : tests check_0ae117306670_3 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十六条（节选）　权利人不明确的，可以依法公告，公告期满后仍没有权利人同意或者申请的，可以依法先行处置。
按条内指引核对完整前件与可选分支
-/
def check_0ae117306670_16 : Rule :=
  ⟨"权利人不明确的，可以依法公告，公告期满后仍没有权利人同意或者申请的", "可以依法先行处置", .option⟩
theorem rule_0ae117306670_16 (e : Evidence) :
    applyRule check_0ae117306670_16 e = result check_0ae117306670_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ae117306670_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ae117306670_16.response = .yes :=
  triggered_iff check_0ae117306670_16 e
example : tests check_0ae117306670_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十四条（节选）　违反本条例规定有下列行为之一的，由运管机构责令改正，处五百元以上一千元以下的罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_2b44766a6920_64 : Rule :=
  ⟨"违反本条例规定有下列行为之一的", "由运管机构责令改正，处五百元以上一千元以下的罚款", .assignment⟩
theorem rule_2b44766a6920_64 (e : Evidence) :
    applyRule check_2b44766a6920_64 e = result check_2b44766a6920_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b44766a6920_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b44766a6920_64.response = .yes :=
  triggered_iff check_2b44766a6920_64 e
example : tests check_2b44766a6920_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十五条（节选）　违反本条例规定有下列行为之一的，由运管机构责令改正，处二千元以上五千元以下的罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_2b44766a6920_65 : Rule :=
  ⟨"违反本条例规定有下列行为之一的", "由运管机构责令改正，处二千元以上五千元以下的罚款", .assignment⟩
theorem rule_2b44766a6920_65 (e : Evidence) :
    applyRule check_2b44766a6920_65 e = result check_2b44766a6920_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b44766a6920_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b44766a6920_65.response = .yes :=
  triggered_iff check_2b44766a6920_65 e
example : tests check_2b44766a6920_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第四十四条（节选）　违反本条例规定，食品小作坊不按要求履行许可证变更手续的，或者不按要求在生产经营场所醒目位置悬挂营业执照等应当明示的内容的，由食品安全监管部门给予警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_356f829d330f_44 : Rule :=
  ⟨"违反本条例规定，食品小作坊不按要求履行许可证变更手续的，或者不按要求在生产经营场所醒目位置悬挂营业执照等应当明示的内容的", "由食品安全监管部门给予警告，责令限期改正", .assignment⟩
theorem rule_356f829d330f_44 (e : Evidence) :
    applyRule check_356f829d330f_44 e = result check_356f829d330f_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_356f829d330f_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_356f829d330f_44.response = .yes :=
  triggered_iff check_356f829d330f_44 e
example : tests check_356f829d330f_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第四十九条（节选）　违反本条例规定，食品摊贩登记卡有效期届满后未按要求重新办理登记继续经营的，或者未按要求悬挂、摆放食品摊贩登记卡、健康证明的，由食品安全监管部门给予警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_356f829d330f_49 : Rule :=
  ⟨"违反本条例规定，食品摊贩登记卡有效期届满后未按要求重新办理登记继续经营的，或者未按要求悬挂、摆放食品摊贩登记卡、健康证明的", "由食品安全监管部门给予警告，责令限期改正", .assignment⟩
theorem rule_356f829d330f_49 (e : Evidence) :
    applyRule check_356f829d330f_49 e = result check_356f829d330f_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_356f829d330f_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_356f829d330f_49.response = .yes :=
  triggered_iff check_356f829d330f_49 e
example : tests check_356f829d330f_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十六条（节选）　已经投入运营的高速公路不具备前款规定设施条件的，由高速公路经营者负责建设完善。
按条内指引核对完整前件与指定办理分支
-/
def check_32250ed8d37c_16 : Rule :=
  ⟨"已经投入运营的高速公路不具备前款规定设施条件的", "由高速公路经营者负责建设完善", .assignment⟩
theorem rule_32250ed8d37c_16 (e : Evidence) :
    applyRule check_32250ed8d37c_16 e = result check_32250ed8d37c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32250ed8d37c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32250ed8d37c_16.response = .yes :=
  triggered_iff check_32250ed8d37c_16 e
example : tests check_32250ed8d37c_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
