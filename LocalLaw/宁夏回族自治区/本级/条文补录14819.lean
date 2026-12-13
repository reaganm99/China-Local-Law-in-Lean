import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十四条（节选）　当事人认为行政执法部门的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_1b117e7da3da_44 : Rule :=
  ⟨"当事人认为行政执法部门的具体行政行为侵犯其合法权益的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_1b117e7da3da_44 (e : Evidence) :
    applyRule check_1b117e7da3da_44 e = result check_1b117e7da3da_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b117e7da3da_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b117e7da3da_44.response = .yes :=
  triggered_iff check_1b117e7da3da_44 e
example : tests check_1b117e7da3da_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十三条（节选）　由常务委员会任命的国家机关工作人员，因工作调动或需办理退休手续的，应当提请常务委员会免职。
完整前件与应办分支
-/
def check_68a99bfa92ab_13 : Rule :=
  ⟨"由常务委员会任命的国家机关工作人员，因工作调动或需办理退休手续的", "应当提请常务委员会免职", .duty⟩
theorem rule_68a99bfa92ab_13 (e : Evidence) :
    applyRule check_68a99bfa92ab_13 e = result check_68a99bfa92ab_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68a99bfa92ab_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68a99bfa92ab_13.response = .yes :=
  triggered_iff check_68a99bfa92ab_13 e
example : tests check_68a99bfa92ab_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十七条（节选）　村道因养护作业需要中断交通的，由乡（镇）人民政府告知沿线单位和村民。
完整前件与指定办理分支
-/
def check_3fc55f51e8dd_17 : Rule :=
  ⟨"村道因养护作业需要中断交通的", "由乡（镇）人民政府告知沿线单位和村民", .assignment⟩
theorem rule_3fc55f51e8dd_17 (e : Evidence) :
    applyRule check_3fc55f51e8dd_17 e = result check_3fc55f51e8dd_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fc55f51e8dd_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fc55f51e8dd_17.response = .yes :=
  triggered_iff check_3fc55f51e8dd_17 e
example : tests check_3fc55f51e8dd_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十六条（节选）　劳动合同期满续签劳动合同的，不得再约定试用期。
完整前件与禁止分支
-/
def check_99e644f36e45_16 : Rule :=
  ⟨"劳动合同期满续签劳动合同的", "不得再约定试用期", .ban⟩
theorem rule_99e644f36e45_16 (e : Evidence) :
    applyRule check_99e644f36e45_16 e = result check_99e644f36e45_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_16.response = .yes :=
  triggered_iff check_99e644f36e45_16 e
example : tests check_99e644f36e45_16 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十一条（节选）　用人单位变更名称的，应当变更劳动合同的用人单位名称。
完整前件与应办分支
-/
def check_99e644f36e45_21 : Rule :=
  ⟨"用人单位变更名称的", "应当变更劳动合同的用人单位名称", .duty⟩
theorem rule_99e644f36e45_21 (e : Evidence) :
    applyRule check_99e644f36e45_21 e = result check_99e644f36e45_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_21.response = .yes :=
  triggered_iff check_99e644f36e45_21 e
example : tests check_99e644f36e45_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十六条（节选）　劳动合同订立后所依据的法律、法规和规章或者用人单位经营等客观情况发生重大变化，致使劳动合同无法履行的，劳动合同当事人应当依法变更劳动合同。
完整前件与应办分支
-/
def check_99e644f36e45_26 : Rule :=
  ⟨"劳动合同订立后所依据的法律、法规和规章或者用人单位经营等客观情况发生重大变化，致使劳动合同无法履行的", "劳动合同当事人应当依法变更劳动合同", .duty⟩
theorem rule_99e644f36e45_26 (e : Evidence) :
    applyRule check_99e644f36e45_26 e = result check_99e644f36e45_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_26.response = .yes :=
  triggered_iff check_99e644f36e45_26 e
example : tests check_99e644f36e45_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十七条（节选）　劳动者与用人单位在履行劳动合同过程中发生争议的，可以协商解决。
完整前件与可选分支
-/
def check_99e644f36e45_27 : Rule :=
  ⟨"劳动者与用人单位在履行劳动合同过程中发生争议的", "可以协商解决", .option⟩
theorem rule_99e644f36e45_27 (e : Evidence) :
    applyRule check_99e644f36e45_27 e = result check_99e644f36e45_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_27.response = .yes :=
  triggered_iff check_99e644f36e45_27 e
example : tests check_99e644f36e45_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十九条（节选）　劳动者要求解除劳动合同的，应当提前三十日以书面形式通知用人单位。
完整前件与应办分支
-/
def check_99e644f36e45_29 : Rule :=
  ⟨"劳动者要求解除劳动合同的", "应当提前三十日以书面形式通知用人单位", .duty⟩
theorem rule_99e644f36e45_29 (e : Evidence) :
    applyRule check_99e644f36e45_29 e = result check_99e644f36e45_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_29.response = .yes :=
  triggered_iff check_99e644f36e45_29 e
example : tests check_99e644f36e45_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十三条（节选）　用人单位因生产经营发生严重困难或者资不抵债，确需裁减人员的，应当提前三十日向工会或者全体劳动者说明情况，听取意见。
完整前件与应办分支
-/
def check_99e644f36e45_33 : Rule :=
  ⟨"用人单位因生产经营发生严重困难或者资不抵债，确需裁减人员的", "应当提前三十日向工会或者全体劳动者说明情况，听取意见", .duty⟩
theorem rule_99e644f36e45_33 (e : Evidence) :
    applyRule check_99e644f36e45_33 e = result check_99e644f36e45_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_33.response = .yes :=
  triggered_iff check_99e644f36e45_33 e
example : tests check_99e644f36e45_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十五条（节选）　已建立工会的用人单位解除劳动合同的，应当将解除劳动合同的理由事先通知本单位工会。
完整前件与应办分支
-/
def check_99e644f36e45_35 : Rule :=
  ⟨"已建立工会的用人单位解除劳动合同的", "应当将解除劳动合同的理由事先通知本单位工会", .duty⟩
theorem rule_99e644f36e45_35 (e : Evidence) :
    applyRule check_99e644f36e45_35 e = result check_99e644f36e45_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_35.response = .yes :=
  triggered_iff check_99e644f36e45_35 e
example : tests check_99e644f36e45_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十六条（节选）　劳动合同当事人对劳动保障行政部门作出的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_99e644f36e45_56 : Rule :=
  ⟨"劳动合同当事人对劳动保障行政部门作出的具体行政行为不服的", "可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_99e644f36e45_56 (e : Evidence) :
    applyRule check_99e644f36e45_56 e = result check_99e644f36e45_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_56.response = .yes :=
  triggered_iff check_99e644f36e45_56 e
example : tests check_99e644f36e45_56 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四条（节选）　法律、行政法规规定由其他部门监督检查的，从其规定。
完整前件与适用依据分支
-/
def check_3d6bc906a97c_4 : Rule :=
  ⟨"法律、行政法规规定由其他部门监督检查的", "从其规定", .referral⟩
theorem rule_3d6bc906a97c_4 (e : Evidence) :
    applyRule check_3d6bc906a97c_4 e = result check_3d6bc906a97c_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d6bc906a97c_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d6bc906a97c_4.response = .yes :=
  triggered_iff check_3d6bc906a97c_4 e
example : tests check_3d6bc906a97c_4 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十一条（节选）　经国务院批准占用基本农田的，市、县（区）人民政府应当按照批准文件修改土地利用总体规划，并补充划入数量和质量相当的基本农田。
完整前件与应办分支
-/
def check_8cc958491582_21 : Rule :=
  ⟨"经国务院批准占用基本农田的", "市、县（区）人民政府应当按照批准文件修改土地利用总体规划，并补充划入数量和质量相当的基本农田", .duty⟩
theorem rule_8cc958491582_21 (e : Evidence) :
    applyRule check_8cc958491582_21 e = result check_8cc958491582_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cc958491582_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cc958491582_21.response = .yes :=
  triggered_iff check_8cc958491582_21 e
example : tests check_8cc958491582_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十九条（节选）　作出批准决定的，应当在批准之日起五日内向自治区人民政府宗教事务部门备案。
完整前件与应办分支
-/
def check_cb084507879e_39 : Rule :=
  ⟨"作出批准决定的", "应当在批准之日起五日内向自治区人民政府宗教事务部门备案", .duty⟩
theorem rule_cb084507879e_39 (e : Evidence) :
    applyRule check_cb084507879e_39 e = result check_cb084507879e_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb084507879e_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb084507879e_39.response = .yes :=
  triggered_iff check_cb084507879e_39 e
example : tests check_cb084507879e_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十八条（节选）　出国定居或者留学改定居的华人、华侨在本自治区的父母，是国家机关、社会团体和企业事业单位在职职工的，可以每四年给予四十天探亲假一次，探亲假期包括公休日和法定节假日。
完整前件与可选分支
-/
def check_a65552261a7d_18 : Rule :=
  ⟨"出国定居或者留学改定居的华人、华侨在本自治区的父母，是国家机关、社会团体和企业事业单位在职职工的", "可以每四年给予四十天探亲假一次，探亲假期包括公休日和法定节假日", .option⟩
theorem rule_a65552261a7d_18 (e : Evidence) :
    applyRule check_a65552261a7d_18 e = result check_a65552261a7d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a65552261a7d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a65552261a7d_18.response = .yes :=
  triggered_iff check_a65552261a7d_18 e
example : tests check_a65552261a7d_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十一条（节选）　归侨、侨眷申请自费出境的，其所在单位、学校和有关部门应当及时办理有关手续。
完整前件与应办分支
-/
def check_a65552261a7d_21 : Rule :=
  ⟨"归侨、侨眷申请自费出境的", "其所在单位、学校和有关部门应当及时办理有关手续", .duty⟩
theorem rule_a65552261a7d_21 (e : Evidence) :
    applyRule check_a65552261a7d_21 e = result check_a65552261a7d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a65552261a7d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a65552261a7d_21.response = .yes :=
  triggered_iff check_a65552261a7d_21 e
example : tests check_a65552261a7d_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十三条（节选）　文物保护单位保护范围内的非文物建筑物和构筑物，危害文物保护单位安全、破坏文物保护单位历史风貌的，应当拆除或者改造。
完整前件与应办分支
-/
def check_c16c85cf3155_13 : Rule :=
  ⟨"文物保护单位保护范围内的非文物建筑物和构筑物，危害文物保护单位安全、破坏文物保护单位历史风貌的", "应当拆除或者改造", .duty⟩
theorem rule_c16c85cf3155_13 (e : Evidence) :
    applyRule check_c16c85cf3155_13 e = result check_c16c85cf3155_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_13.response = .yes :=
  triggered_iff check_c16c85cf3155_13 e
example : tests check_c16c85cf3155_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十九条（节选）　在被确认有埋藏文物的地方进行工程建设的，自治区文物行政主管部门应当在开工前与建设单位签订文物保护责任书，确定文物保护责任人。
完整前件与应办分支
-/
def check_c16c85cf3155_19 : Rule :=
  ⟨"在被确认有埋藏文物的地方进行工程建设的", "自治区文物行政主管部门应当在开工前与建设单位签订文物保护责任书，确定文物保护责任人", .duty⟩
theorem rule_c16c85cf3155_19 (e : Evidence) :
    applyRule check_c16c85cf3155_19 e = result check_c16c85cf3155_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_19.response = .yes :=
  triggered_iff check_c16c85cf3155_19 e
example : tests check_c16c85cf3155_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十条（节选）　在日常生产生活中发现文物或者工程建设单位、工程施工人员在施工过程中发现文物的，应当立即报告文物行政主管部门。
完整前件与应办分支
-/
def check_c16c85cf3155_20 : Rule :=
  ⟨"在日常生产生活中发现文物或者工程建设单位、工程施工人员在施工过程中发现文物的", "应当立即报告文物行政主管部门", .duty⟩
theorem rule_c16c85cf3155_20 (e : Evidence) :
    applyRule check_c16c85cf3155_20 e = result check_c16c85cf3155_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_20.response = .yes :=
  triggered_iff check_c16c85cf3155_20 e
example : tests check_c16c85cf3155_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十一条（节选）　非国有文物收藏单位收藏、保管、利用文物的，应当遵守文物法律、法规的有关规定，并接受文物行政主管部门的监督检查。
完整前件与应办分支
-/
def check_c16c85cf3155_31 : Rule :=
  ⟨"非国有文物收藏单位收藏、保管、利用文物的", "应当遵守文物法律、法规的有关规定，并接受文物行政主管部门的监督检查", .duty⟩
theorem rule_c16c85cf3155_31 (e : Evidence) :
    applyRule check_c16c85cf3155_31 e = result check_c16c85cf3155_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_31.response = .yes :=
  triggered_iff check_c16c85cf3155_31 e
example : tests check_c16c85cf3155_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十六条（节选）　企业生产产品，执行国家标准、行业标准、地方标准或企业标准的，应当在产品标签或其说明书、包装物上注明所执行的产品标准代号、编号、名称。
完整前件与应办分支
-/
def check_f50ca03f939c_16 : Rule :=
  ⟨"企业生产产品，执行国家标准、行业标准、地方标准或企业标准的", "应当在产品标签或其说明书、包装物上注明所执行的产品标准代号、编号、名称", .duty⟩
theorem rule_f50ca03f939c_16 (e : Evidence) :
    applyRule check_f50ca03f939c_16 e = result check_f50ca03f939c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50ca03f939c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50ca03f939c_16.response = .yes :=
  triggered_iff check_f50ca03f939c_16 e
example : tests check_f50ca03f939c_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十七条（节选）　出口产品在国内销售时，其技术指标属于强制性标准管理范围的，必须符合我国法律、法规规定的强制性标准的要求。
完整前件与应办分支
-/
def check_f50ca03f939c_17 : Rule :=
  ⟨"出口产品在国内销售时，其技术指标属于强制性标准管理范围的", "必须符合我国法律、法规规定的强制性标准的要求", .duty⟩
theorem rule_f50ca03f939c_17 (e : Evidence) :
    applyRule check_f50ca03f939c_17 e = result check_f50ca03f939c_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50ca03f939c_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50ca03f939c_17.response = .yes :=
  triggered_iff check_f50ca03f939c_17 e
example : tests check_f50ca03f939c_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十一条（节选）　建设单位未提交建设项目水资源论证报告书的，水行政主管部门不得批准其取水许可申请。
完整前件与禁止分支
-/
def check_0422c44dafe8_41 : Rule :=
  ⟨"建设单位未提交建设项目水资源论证报告书的", "水行政主管部门不得批准其取水许可申请", .ban⟩
theorem rule_0422c44dafe8_41 (e : Evidence) :
    applyRule check_0422c44dafe8_41 e = result check_0422c44dafe8_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0422c44dafe8_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0422c44dafe8_41.response = .yes :=
  triggered_iff check_0422c44dafe8_41 e
example : tests check_0422c44dafe8_41 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十五条（节选）　岩画位于自然保护区的，自然保护区管理机构应当协助文物主管部门作好岩画保护工作。
完整前件与应办分支
-/
def check_67b64eb1b442_25 : Rule :=
  ⟨"岩画位于自然保护区的", "自然保护区管理机构应当协助文物主管部门作好岩画保护工作", .duty⟩
theorem rule_67b64eb1b442_25 (e : Evidence) :
    applyRule check_67b64eb1b442_25 e = result check_67b64eb1b442_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67b64eb1b442_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67b64eb1b442_25.response = .yes :=
  triggered_iff check_67b64eb1b442_25 e
example : tests check_67b64eb1b442_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二条（节选）　在自治区行政区域内从事收费公路的建设、经营、使用和管理等活动的，适用本条例。
完整前件与适用依据分支
-/
def check_7c328f5835db_2 : Rule :=
  ⟨"在自治区行政区域内从事收费公路的建设、经营、使用和管理等活动的", "适用本条例", .referral⟩
theorem rule_7c328f5835db_2 (e : Evidence) :
    applyRule check_7c328f5835db_2 e = result check_7c328f5835db_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c328f5835db_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c328f5835db_2.response = .yes :=
  triggered_iff check_7c328f5835db_2 e
example : tests check_7c328f5835db_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十四条（节选）　国家和自治区投资兴建的大中型水工程管理权发生变更的，应当报自治区人民政府批准。
完整前件与应办分支
-/
def check_1c7120a31bcb_14 : Rule :=
  ⟨"国家和自治区投资兴建的大中型水工程管理权发生变更的", "应当报自治区人民政府批准", .duty⟩
theorem rule_1c7120a31bcb_14 (e : Evidence) :
    applyRule check_1c7120a31bcb_14 e = result check_1c7120a31bcb_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c7120a31bcb_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c7120a31bcb_14.response = .yes :=
  triggered_iff check_1c7120a31bcb_14 e
example : tests check_1c7120a31bcb_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十条（节选）　测绘单位的主要技术力量、仪器设备发生重大变化，需要变更测绘资质等级或者业务范围的，应当向自治区人民政府自然资源主管部门申报，重新办理测绘资质审查手续。
完整前件与应办分支
-/
def check_2ddb56b6a1aa_10 : Rule :=
  ⟨"测绘单位的主要技术力量、仪器设备发生重大变化，需要变更测绘资质等级或者业务范围的", "应当向自治区人民政府自然资源主管部门申报，重新办理测绘资质审查手续", .duty⟩
theorem rule_2ddb56b6a1aa_10 (e : Evidence) :
    applyRule check_2ddb56b6a1aa_10 e = result check_2ddb56b6a1aa_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddb56b6a1aa_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddb56b6a1aa_10.response = .yes :=
  triggered_iff check_2ddb56b6a1aa_10 e
example : tests check_2ddb56b6a1aa_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第四十条（节选）　当事人对自然资源主管部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_2ddb56b6a1aa_40 : Rule :=
  ⟨"当事人对自然资源主管部门的具体行政行为不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_2ddb56b6a1aa_40 (e : Evidence) :
    applyRule check_2ddb56b6a1aa_40 e = result check_2ddb56b6a1aa_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddb56b6a1aa_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddb56b6a1aa_40.response = .yes :=
  triggered_iff check_2ddb56b6a1aa_40 e
example : tests check_2ddb56b6a1aa_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十九条（节选）　对拒不执行支付令的，由人民法院强制划拨并按欠交金额加收每日千分之五的滞纳金。
完整前件与指定办理分支
-/
def check_7c3127bc424e_19 : Rule :=
  ⟨"对拒不执行支付令的", "由人民法院强制划拨并按欠交金额加收每日千分之五的滞纳金", .assignment⟩
theorem rule_7c3127bc424e_19 (e : Evidence) :
    applyRule check_7c3127bc424e_19 e = result check_7c3127bc424e_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c3127bc424e_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c3127bc424e_19.response = .yes :=
  triggered_iff check_7c3127bc424e_19 e
example : tests check_7c3127bc424e_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十六条（节选）　用工单位雇用流动人员的，应当查验流动人员的结核病预防性体检证明。
完整前件与应办分支
-/
def check_2e395d601de4_26 : Rule :=
  ⟨"用工单位雇用流动人员的", "应当查验流动人员的结核病预防性体检证明", .duty⟩
theorem rule_2e395d601de4_26 (e : Evidence) :
    applyRule check_2e395d601de4_26 e = result check_2e395d601de4_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e395d601de4_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e395d601de4_26.response = .yes :=
  triggered_iff check_2e395d601de4_26 e
example : tests check_2e395d601de4_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十八条（节选）　行政执法主体或者行政执法人员对监督机关或者监督机构作出的监督决定不服的，可以自收到监督决定书之日起六十日内，向上一级监督机关或者监督机构申请复核。
完整前件与可选分支
-/
def check_59a581020a34_28 : Rule :=
  ⟨"行政执法主体或者行政执法人员对监督机关或者监督机构作出的监督决定不服的", "可以自收到监督决定书之日起六十日内，向上一级监督机关或者监督机构申请复核", .option⟩
theorem rule_59a581020a34_28 (e : Evidence) :
    applyRule check_59a581020a34_28 e = result check_59a581020a34_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59a581020a34_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59a581020a34_28.response = .yes :=
  triggered_iff check_59a581020a34_28 e
example : tests check_59a581020a34_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十三条（节选）　对不予确认为见义勇为人员的，见义勇为工作机构应当书面告知申请人、推荐人，并说明理由。
完整前件与应办分支
-/
def check_d13b2347e786_13 : Rule :=
  ⟨"对不予确认为见义勇为人员的", "见义勇为工作机构应当书面告知申请人、推荐人，并说明理由", .duty⟩
theorem rule_d13b2347e786_13 (e : Evidence) :
    applyRule check_d13b2347e786_13 e = result check_d13b2347e786_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d13b2347e786_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d13b2347e786_13.response = .yes :=
  triggered_iff check_d13b2347e786_13 e
example : tests check_d13b2347e786_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十八条（节选）　宾馆服务业经营者接纳不满十六周岁的未成年人住宿的，应当及时与其父母、其他监护人、近亲属或者所在的学校联系。
完整前件与应办分支
-/
def check_73080d1649fa_28 : Rule :=
  ⟨"宾馆服务业经营者接纳不满十六周岁的未成年人住宿的", "应当及时与其父母、其他监护人、近亲属或者所在的学校联系", .duty⟩
theorem rule_73080d1649fa_28 (e : Evidence) :
    applyRule check_73080d1649fa_28 e = result check_73080d1649fa_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73080d1649fa_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73080d1649fa_28.response = .yes :=
  triggered_iff check_73080d1649fa_28 e
example : tests check_73080d1649fa_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十三条（节选）　刑满释放的未成年人无家可归，或者无法查明其父母或者其他监护人的，原执行机关应当及时与未成年人住所地的民政、司法行政、劳动就业部门或者居民委员会、村民委员会取得联系，做好衔接管控、安置帮教工作。
完整前件与应办分支
-/
def check_73080d1649fa_33 : Rule :=
  ⟨"刑满释放的未成年人无家可归，或者无法查明其父母或者其他监护人的", "原执行机关应当及时与未成年人住所地的民政、司法行政、劳动就业部门或者居民委员会、村民委员会取得联系，做好衔接管控、安置帮教工作", .duty⟩
theorem rule_73080d1649fa_33 (e : Evidence) :
    applyRule check_73080d1649fa_33 e = result check_73080d1649fa_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73080d1649fa_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73080d1649fa_33.response = .yes :=
  triggered_iff check_73080d1649fa_33 e
example : tests check_73080d1649fa_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
