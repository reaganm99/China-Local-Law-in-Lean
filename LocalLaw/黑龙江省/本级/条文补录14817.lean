import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十二条（节选）　将市中心区域内的公共体育场所迁建到市中心区域外的，应当严格控制。
完整前件与应办分支
-/
def check_c19d20ccd193_12 : Rule :=
  ⟨"将市中心区域内的公共体育场所迁建到市中心区域外的", "应当严格控制", .duty⟩
theorem rule_c19d20ccd193_12 (e : Evidence) :
    applyRule check_c19d20ccd193_12 e = result check_c19d20ccd193_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c19d20ccd193_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c19d20ccd193_12.response = .yes :=
  triggered_iff check_c19d20ccd193_12 e
example : tests check_c19d20ccd193_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十七条（节选）　对公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。
完整前件与可选分支
-/
def check_187968d4aeae_37 : Rule :=
  ⟨"对公布的选民名单有不同意见的", "可以在选民名单公布之日起五日内向选举委员会提出申诉", .option⟩
theorem rule_187968d4aeae_37 (e : Evidence) :
    applyRule check_187968d4aeae_37 e = result check_187968d4aeae_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_187968d4aeae_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_187968d4aeae_37.response = .yes :=
  triggered_iff check_187968d4aeae_37 e
example : tests check_187968d4aeae_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十四条（节选）　在保护范围内的建筑物、构筑物，危害文物安全、破坏渤海上京遗址历史风貌的，应当限期拆除或者按照渤海上京遗址保护规划改造。
完整前件与应办分支
-/
def check_65200513a5f1_24 : Rule :=
  ⟨"在保护范围内的建筑物、构筑物，危害文物安全、破坏渤海上京遗址历史风貌的", "应当限期拆除或者按照渤海上京遗址保护规划改造", .duty⟩
theorem rule_65200513a5f1_24 (e : Evidence) :
    applyRule check_65200513a5f1_24 e = result check_65200513a5f1_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65200513a5f1_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65200513a5f1_24.response = .yes :=
  triggered_iff check_65200513a5f1_24 e
example : tests check_65200513a5f1_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十一条（节选）　单位的失业保险登记事项发生变更或者单位依法终止的，应当自变更或者终止之日起30日内，到社会保险经办机构办理变更或者注销失业保险登记手续。
完整前件与应办分支
-/
def check_fe251720b6fc_11 : Rule :=
  ⟨"单位的失业保险登记事项发生变更或者单位依法终止的", "应当自变更或者终止之日起30日内，到社会保险经办机构办理变更或者注销失业保险登记手续", .duty⟩
theorem rule_fe251720b6fc_11 (e : Evidence) :
    applyRule check_fe251720b6fc_11 e = result check_fe251720b6fc_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe251720b6fc_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe251720b6fc_11.response = .yes :=
  triggered_iff check_fe251720b6fc_11 e
example : tests check_fe251720b6fc_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十三条（节选）　女职工合法权益受侵害的，有关部门应当受理女职工投诉、举报、申诉。
完整前件与应办分支
-/
def check_5fdd8cd342ff_23 : Rule :=
  ⟨"女职工合法权益受侵害的", "有关部门应当受理女职工投诉、举报、申诉", .duty⟩
theorem rule_5fdd8cd342ff_23 (e : Evidence) :
    applyRule check_5fdd8cd342ff_23 e = result check_5fdd8cd342ff_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fdd8cd342ff_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fdd8cd342ff_23.response = .yes :=
  triggered_iff check_5fdd8cd342ff_23 e
example : tests check_5fdd8cd342ff_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第六条（节选）　在捐赠成立后不符合质量和有效期规定的，由受赠人报政府有关部门进行处理。
完整前件与指定办理分支
-/
def check_7cfc5bd2fa3b_6 : Rule :=
  ⟨"在捐赠成立后不符合质量和有效期规定的", "由受赠人报政府有关部门进行处理", .assignment⟩
theorem rule_7cfc5bd2fa3b_6 (e : Evidence) :
    applyRule check_7cfc5bd2fa3b_6 e = result check_7cfc5bd2fa3b_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfc5bd2fa3b_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfc5bd2fa3b_6.response = .yes :=
  triggered_iff check_7cfc5bd2fa3b_6 e
example : tests check_7cfc5bd2fa3b_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第九条（节选）　捐赠人要求为其捐建的工程项目留名、命名或塑像纪念的，应当报经县级以上人民政府批准。
完整前件与应办分支
-/
def check_7cfc5bd2fa3b_9 : Rule :=
  ⟨"捐赠人要求为其捐建的工程项目留名、命名或塑像纪念的", "应当报经县级以上人民政府批准", .duty⟩
theorem rule_7cfc5bd2fa3b_9 (e : Evidence) :
    applyRule check_7cfc5bd2fa3b_9 e = result check_7cfc5bd2fa3b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfc5bd2fa3b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfc5bd2fa3b_9.response = .yes :=
  triggered_iff check_7cfc5bd2fa3b_9 e
example : tests check_7cfc5bd2fa3b_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十七条（节选）　违反本办法第三十四条规定，干涉中老年妇女再婚的，由干涉者所在单位或者其居住的社区居民委员会、村民委员会对其进行批评教育。
完整前件与指定办理分支
-/
def check_2e9ac0e0265f_47 : Rule :=
  ⟨"违反本办法第三十四条规定，干涉中老年妇女再婚的", "由干涉者所在单位或者其居住的社区居民委员会、村民委员会对其进行批评教育", .assignment⟩
theorem rule_2e9ac0e0265f_47 (e : Evidence) :
    applyRule check_2e9ac0e0265f_47 e = result check_2e9ac0e0265f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e9ac0e0265f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e9ac0e0265f_47.response = .yes :=
  triggered_iff check_2e9ac0e0265f_47 e
example : tests check_2e9ac0e0265f_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十三条（节选）　审计机关作出的审计决定需要有关主管部门协助执行的，应当制发协助执行审计决定通知书。
完整前件与应办分支
-/
def check_b8b5bce993c6_43 : Rule :=
  ⟨"审计机关作出的审计决定需要有关主管部门协助执行的", "应当制发协助执行审计决定通知书", .duty⟩
theorem rule_b8b5bce993c6_43 (e : Evidence) :
    applyRule check_b8b5bce993c6_43 e = result check_b8b5bce993c6_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8b5bce993c6_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8b5bce993c6_43.response = .yes :=
  triggered_iff check_b8b5bce993c6_43 e
example : tests check_b8b5bce993c6_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十九条（节选）　审计机关发现被审计单位转移、隐匿违法取得的资产的，审计机关、人民政府或者有关主管部门在法定的职权范围内有权予以制止，或者依法申请人民法院采取财产保全措施。
完整前件与行权分支
-/
def check_b8b5bce993c6_49 : Rule :=
  ⟨"审计机关发现被审计单位转移、隐匿违法取得的资产的", "审计机关、人民政府或者有关主管部门在法定的职权范围内有权予以制止，或者依法申请人民法院采取财产保全措施", .right⟩
theorem rule_b8b5bce993c6_49 (e : Evidence) :
    applyRule check_b8b5bce993c6_49 e = result check_b8b5bce993c6_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8b5bce993c6_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8b5bce993c6_49.response = .yes :=
  triggered_iff check_b8b5bce993c6_49 e
example : tests check_b8b5bce993c6_49 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十七条（节选）　文明单位变更隶属关系，改变名称，合并、分立以及终止的，应当及时报命名机关同级精神文明建设指导委员会办公室备案。
完整前件与应办分支
-/
def check_199f3cada03f_27 : Rule :=
  ⟨"文明单位变更隶属关系，改变名称，合并、分立以及终止的", "应当及时报命名机关同级精神文明建设指导委员会办公室备案", .duty⟩
theorem rule_199f3cada03f_27 (e : Evidence) :
    applyRule check_199f3cada03f_27 e = result check_199f3cada03f_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_199f3cada03f_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_199f3cada03f_27.response = .yes :=
  triggered_iff check_199f3cada03f_27 e
example : tests check_199f3cada03f_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十条（节选）　外省籍船舶、浮动设施、民用航空器及其人员在本省水域发生险情的，水上搜救指挥中心在开展搜寻救助的同时应当根据需要通报其所属地水上搜寻救助机构或者人民政府。
完整前件与应办分支
-/
def check_918676760e8d_10 : Rule :=
  ⟨"外省籍船舶、浮动设施、民用航空器及其人员在本省水域发生险情的", "水上搜救指挥中心在开展搜寻救助的同时应当根据需要通报其所属地水上搜寻救助机构或者人民政府", .duty⟩
theorem rule_918676760e8d_10 (e : Evidence) :
    applyRule check_918676760e8d_10 e = result check_918676760e8d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_918676760e8d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_918676760e8d_10.response = .yes :=
  triggered_iff check_918676760e8d_10 e
example : tests check_918676760e8d_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十八条（节选）　利用堤顶或者戗台兼做公路的，应当经充分论证后，报有审批权的县级以上人民政府水行政主管部门批准。
完整前件与应办分支
-/
def check_e30c4a30459d_28 : Rule :=
  ⟨"利用堤顶或者戗台兼做公路的", "应当经充分论证后，报有审批权的县级以上人民政府水行政主管部门批准", .duty⟩
theorem rule_e30c4a30459d_28 (e : Evidence) :
    applyRule check_e30c4a30459d_28 e = result check_e30c4a30459d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e30c4a30459d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e30c4a30459d_28.response = .yes :=
  triggered_iff check_e30c4a30459d_28 e
example : tests check_e30c4a30459d_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十五条（节选）　经营者违反本条例规定的，有关行政部门应当将违法经营者的信息记入信用档案。
完整前件与应办分支
-/
def check_5f56872ff003_45 : Rule :=
  ⟨"经营者违反本条例规定的", "有关行政部门应当将违法经营者的信息记入信用档案", .duty⟩
theorem rule_5f56872ff003_45 (e : Evidence) :
    applyRule check_5f56872ff003_45 e = result check_5f56872ff003_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f56872ff003_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f56872ff003_45.response = .yes :=
  triggered_iff check_5f56872ff003_45 e
example : tests check_5f56872ff003_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第六条（节选）　司法机关、行政执法（执纪）机关或者仲裁机构（以下统称办案机构）办理案件时，涉案物需要进行价格鉴证的，应当委托价格鉴证机构鉴证。
完整前件与应办分支
-/
def check_70c73e77f330_6 : Rule :=
  ⟨"司法机关、行政执法（执纪）机关或者仲裁机构（以下统称办案机构）办理案件时，涉案物需要进行价格鉴证的", "应当委托价格鉴证机构鉴证", .duty⟩
theorem rule_70c73e77f330_6 (e : Evidence) :
    applyRule check_70c73e77f330_6 e = result check_70c73e77f330_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c73e77f330_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c73e77f330_6.response = .yes :=
  triggered_iff check_70c73e77f330_6 e
example : tests check_70c73e77f330_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十五条（节选）　价格鉴证机构一般不留存鉴证物品，如确需留存的，应当征得办案机构同意并办理留存手续。
完整前件与应办分支
-/
def check_70c73e77f330_15 : Rule :=
  ⟨"价格鉴证机构一般不留存鉴证物品，如确需留存的", "应当征得办案机构同意并办理留存手续", .duty⟩
theorem rule_70c73e77f330_15 (e : Evidence) :
    applyRule check_70c73e77f330_15 e = result check_70c73e77f330_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c73e77f330_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c73e77f330_15.response = .yes :=
  triggered_iff check_70c73e77f330_15 e
example : tests check_70c73e77f330_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十三条（节选）　办案机构对同一案件有新的涉案物或者材料需要价格鉴证的，应当委托原价格鉴证机构进行补充鉴证。
完整前件与应办分支
-/
def check_70c73e77f330_23 : Rule :=
  ⟨"办案机构对同一案件有新的涉案物或者材料需要价格鉴证的", "应当委托原价格鉴证机构进行补充鉴证", .duty⟩
theorem rule_70c73e77f330_23 (e : Evidence) :
    applyRule check_70c73e77f330_23 e = result check_70c73e77f330_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c73e77f330_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c73e77f330_23.response = .yes :=
  triggered_iff check_70c73e77f330_23 e
example : tests check_70c73e77f330_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十一条（节选）　边远的垦区、林区职工献血，当天不能返回的，应当视其交通、食宿情况由有关部门给予适当补贴。
完整前件与应办分支
-/
def check_0bad8bc0616e_21 : Rule :=
  ⟨"边远的垦区、林区职工献血，当天不能返回的", "应当视其交通、食宿情况由有关部门给予适当补贴", .duty⟩
theorem rule_0bad8bc0616e_21 (e : Evidence) :
    applyRule check_0bad8bc0616e_21 e = result check_0bad8bc0616e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0bad8bc0616e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0bad8bc0616e_21.response = .yes :=
  triggered_iff check_0bad8bc0616e_21 e
example : tests check_0bad8bc0616e_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十四条（节选）　依法需要办理审批手续的，还应当在二十四小时内提出补办审批手续申请。
完整前件与应办分支
-/
def check_dd381af9db56_34 : Rule :=
  ⟨"依法需要办理审批手续的", "还应当在二十四小时内提出补办审批手续申请", .duty⟩
theorem rule_dd381af9db56_34 (e : Evidence) :
    applyRule check_dd381af9db56_34 e = result check_dd381af9db56_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd381af9db56_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd381af9db56_34.response = .yes :=
  triggered_iff check_dd381af9db56_34 e
example : tests check_dd381af9db56_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十四条（节选）　违反本条例规定，企业、事业单位、社会团体等组织机构录（聘）用未经职业学校教育或者职业培训，未取得职业资格证书职工的，应当限期改正，并依法处理。
完整前件与应办分支
-/
def check_98b9df1fa250_44 : Rule :=
  ⟨"违反本条例规定，企业、事业单位、社会团体等组织机构录（聘）用未经职业学校教育或者职业培训，未取得职业资格证书职工的", "应当限期改正，并依法处理", .duty⟩
theorem rule_98b9df1fa250_44 (e : Evidence) :
    applyRule check_98b9df1fa250_44 e = result check_98b9df1fa250_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98b9df1fa250_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98b9df1fa250_44.response = .yes :=
  triggered_iff check_98b9df1fa250_44 e
example : tests check_98b9df1fa250_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
