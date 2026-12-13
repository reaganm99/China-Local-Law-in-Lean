import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第三十一条（节选）　听证机构举行立法听证会适用简易程序的，陈述人产生的方式、数量等事项由听证机构根据实际需要作出安排。
办理事项与权限核对
-/
def check_a853768c455c_31 : Rule :=
  ⟨"听证机构举行立法听证会适用简易程序的，陈述人产生的方式、数量等事项", "听证机构", none, "根据实际需要作出安排", false⟩
theorem rule_a853768c455c_31 (e : Evidence) :
    review check_a853768c455c_31 e = seen check_a853768c455c_31 ↔
    e.scope check_a853768c455c_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a853768c455c_31.principal = .yes ∧ e.competent check_a853768c455c_31.principal check_a853768c455c_31.act = .yes ∧
    partnerStatus check_a853768c455c_31 e = .yes ∧ e.recorded check_a853768c455c_31.act = .yes :=
  seen_iff check_a853768c455c_31 e
example : tests check_a853768c455c_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十九条（节选）　选举结果由大会执行主席当场宣布。
办理事项与权限核对
-/
def check_54d1c01650ec_49 : Rule :=
  ⟨"选举结果", "大会", none, "执行主席当场宣布", false⟩
theorem rule_54d1c01650ec_49 (e : Evidence) :
    review check_54d1c01650ec_49 e = seen check_54d1c01650ec_49 ↔
    e.scope check_54d1c01650ec_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_54d1c01650ec_49.principal = .yes ∧ e.competent check_54d1c01650ec_49.principal check_54d1c01650ec_49.act = .yes ∧
    partnerStatus check_54d1c01650ec_49 e = .yes ∧ e.recorded check_54d1c01650ec_49.act = .yes :=
  seen_iff check_54d1c01650ec_49 e
example : tests check_54d1c01650ec_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四十六条（节选）　全民健身设施需要修理、更换的，由产品经营者依照法律规定和约定负责。
办理事项与权限核对
-/
def check_e295a5e49ce0_46 : Rule :=
  ⟨"全民健身设施需要修理、更换的，", "产品经营者", none, "依照法律规定和约定负责", false⟩
theorem rule_e295a5e49ce0_46 (e : Evidence) :
    review check_e295a5e49ce0_46 e = seen check_e295a5e49ce0_46 ↔
    e.scope check_e295a5e49ce0_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e295a5e49ce0_46.principal = .yes ∧ e.competent check_e295a5e49ce0_46.principal check_e295a5e49ce0_46.act = .yes ∧
    partnerStatus check_e295a5e49ce0_46 e = .yes ∧ e.recorded check_e295a5e49ce0_46.act = .yes :=
  seen_iff check_e295a5e49ce0_46 e
example : tests check_e295a5e49ce0_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十二条（节选）　南水北调干线工程使用现有河道、水库等工程输水、蓄水的，由有关水行政主管部门和省南水北调工程建设管理机构按照各自管理范围、保护范围和管理权限实施管理和保护。
办理事项与权限核对
-/
def check_fc34e37477a7_12 : Rule :=
  ⟨"南水北调干线工程使用现有河道、水库等工程输水、蓄水的，", "有关水行政主管部门和省南水北调工程建设管理机构", none, "按照各自管理范围、保护范围和管理权限实施管理和保护", false⟩
theorem rule_fc34e37477a7_12 (e : Evidence) :
    review check_fc34e37477a7_12 e = seen check_fc34e37477a7_12 ↔
    e.scope check_fc34e37477a7_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fc34e37477a7_12.principal = .yes ∧ e.competent check_fc34e37477a7_12.principal check_fc34e37477a7_12.act = .yes ∧
    partnerStatus check_fc34e37477a7_12 e = .yes ∧ e.recorded check_fc34e37477a7_12.act = .yes :=
  seen_iff check_fc34e37477a7_12 e
example : tests check_fc34e37477a7_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十二条（节选）　对外开放口岸的关闭由原申请机关报原批准机关审批。
办理事项与权限核对
-/
def check_f9bad2dc8c42_12 : Rule :=
  ⟨"对外开放口岸的关闭", "原申请机关", none, "报原批准机关审批", false⟩
theorem rule_f9bad2dc8c42_12 (e : Evidence) :
    review check_f9bad2dc8c42_12 e = seen check_f9bad2dc8c42_12 ↔
    e.scope check_f9bad2dc8c42_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f9bad2dc8c42_12.principal = .yes ∧ e.competent check_f9bad2dc8c42_12.principal check_f9bad2dc8c42_12.act = .yes ∧
    partnerStatus check_f9bad2dc8c42_12 e = .yes ∧ e.recorded check_f9bad2dc8c42_12.act = .yes :=
  seen_iff check_f9bad2dc8c42_12 e
example : tests check_f9bad2dc8c42_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第七条（节选）　安全控制区域的具体范围由省人民政府划定。
办理事项与权限核对
-/
def check_68e7e3060abe_7 : Rule :=
  ⟨"安全控制区域的具体范围", "省人民政府", none, "划定", false⟩
theorem rule_68e7e3060abe_7 (e : Evidence) :
    review check_68e7e3060abe_7 e = seen check_68e7e3060abe_7 ↔
    e.scope check_68e7e3060abe_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_68e7e3060abe_7.principal = .yes ∧ e.competent check_68e7e3060abe_7.principal check_68e7e3060abe_7.act = .yes ∧
    partnerStatus check_68e7e3060abe_7 e = .yes ∧ e.recorded check_68e7e3060abe_7.act = .yes :=
  seen_iff check_68e7e3060abe_7 e
example : tests check_68e7e3060abe_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十六条（节选）　省人民代表大会及其常务委员会通过的地方性法规和常务委员会批准的地方性法规，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
办理事项与权限核对
-/
def check_0a3ad8d73c99_66 : Rule :=
  ⟨"省人民代表大会及其常务委员会通过的地方性法规和常务委员会批准的地方性法规，", "省人民代表大会常务委员会", none, "报全国人民代表大会常务委员会和国务院备案", false⟩
theorem rule_0a3ad8d73c99_66 (e : Evidence) :
    review check_0a3ad8d73c99_66 e = seen check_0a3ad8d73c99_66 ↔
    e.scope check_0a3ad8d73c99_66.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0a3ad8d73c99_66.principal = .yes ∧ e.competent check_0a3ad8d73c99_66.principal check_0a3ad8d73c99_66.act = .yes ∧
    partnerStatus check_0a3ad8d73c99_66 e = .yes ∧ e.recorded check_0a3ad8d73c99_66.act = .yes :=
  seen_iff check_0a3ad8d73c99_66 e
example : tests check_0a3ad8d73c99_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第十九条（节选）　企业和社会力量所办学校的教师待遇，由主办者予以保障。
办理事项与权限核对
-/
def check_cf515eb8c550_19 : Rule :=
  ⟨"企业和社会力量所办学校的教师待遇，", "主办者", none, "予以保障", false⟩
theorem rule_cf515eb8c550_19 (e : Evidence) :
    review check_cf515eb8c550_19 e = seen check_cf515eb8c550_19 ↔
    e.scope check_cf515eb8c550_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cf515eb8c550_19.principal = .yes ∧ e.competent check_cf515eb8c550_19.principal check_cf515eb8c550_19.act = .yes ∧
    partnerStatus check_cf515eb8c550_19 e = .yes ∧ e.recorded check_cf515eb8c550_19.act = .yes :=
  seen_iff check_cf515eb8c550_19 e
example : tests check_cf515eb8c550_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第五条（节选）　管理权属有争议的，由上级人民政府决定。
办理事项与权限核对
-/
def check_18009cbf8e22_5 : Rule :=
  ⟨"管理权属有争议的，", "上级人民政府", none, "决定", false⟩
theorem rule_18009cbf8e22_5 (e : Evidence) :
    review check_18009cbf8e22_5 e = seen check_18009cbf8e22_5 ↔
    e.scope check_18009cbf8e22_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_18009cbf8e22_5.principal = .yes ∧ e.competent check_18009cbf8e22_5.principal check_18009cbf8e22_5.act = .yes ∧
    partnerStatus check_18009cbf8e22_5 e = .yes ∧ e.recorded check_18009cbf8e22_5.act = .yes :=
  seen_iff check_18009cbf8e22_5 e
example : tests check_18009cbf8e22_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十二条（节选）　已竣工尚未出售或者尚未交付的物业，物业服务费由建设单位承担。
办理事项与权限核对
-/
def check_4a45af942e52_62 : Rule :=
  ⟨"已竣工尚未出售或者尚未交付的物业，物业服务费", "建设单位", none, "承担", false⟩
theorem rule_4a45af942e52_62 (e : Evidence) :
    review check_4a45af942e52_62 e = seen check_4a45af942e52_62 ↔
    e.scope check_4a45af942e52_62.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4a45af942e52_62.principal = .yes ∧ e.competent check_4a45af942e52_62.principal check_4a45af942e52_62.act = .yes ∧
    partnerStatus check_4a45af942e52_62 e = .yes ∧ e.recorded check_4a45af942e52_62.act = .yes :=
  seen_iff check_4a45af942e52_62 e
example : tests check_4a45af942e52_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十二条（节选）　城镇生活垃圾由生活垃圾主管部门、镇人民政府负责组织收集、运输。
办理事项与权限核对
-/
def check_199caf521fb5_22 : Rule :=
  ⟨"城镇生活垃圾", "生活垃圾主管部门、镇人民政府", none, "负责组织收集、运输", false⟩
theorem rule_199caf521fb5_22 (e : Evidence) :
    review check_199caf521fb5_22 e = seen check_199caf521fb5_22 ↔
    e.scope check_199caf521fb5_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_199caf521fb5_22.principal = .yes ∧ e.competent check_199caf521fb5_22.principal check_199caf521fb5_22.act = .yes ∧
    partnerStatus check_199caf521fb5_22 e = .yes ∧ e.recorded check_199caf521fb5_22.act = .yes :=
  seen_iff check_199caf521fb5_22 e
example : tests check_199caf521fb5_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十一条（节选）　名誉会长和名誉副会长由各级红十字会理事会聘请。
办理事项与权限核对
-/
def check_4a2b9f1a077d_11 : Rule :=
  ⟨"名誉会长和名誉副会长", "各级红十字会理事会", none, "聘请", false⟩
theorem rule_4a2b9f1a077d_11 (e : Evidence) :
    review check_4a2b9f1a077d_11 e = seen check_4a2b9f1a077d_11 ↔
    e.scope check_4a2b9f1a077d_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4a2b9f1a077d_11.principal = .yes ∧ e.competent check_4a2b9f1a077d_11.principal check_4a2b9f1a077d_11.act = .yes ∧
    partnerStatus check_4a2b9f1a077d_11 e = .yes ∧ e.recorded check_4a2b9f1a077d_11.act = .yes :=
  seen_iff check_4a2b9f1a077d_11 e
example : tests check_4a2b9f1a077d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第五十七条（节选）　道路货物运单、结算凭证以及道路运输证件、标识由县级以上人民政府交通运输主管部门按照规定印制、发放和管理。
办理事项与权限核对
-/
def check_9086c9792e3b_57 : Rule :=
  ⟨"道路货物运单、结算凭证以及道路运输证件、标识", "县级以上人民政府交通运输主管部门", none, "按照规定印制、发放和管理", false⟩
theorem rule_9086c9792e3b_57 (e : Evidence) :
    review check_9086c9792e3b_57 e = seen check_9086c9792e3b_57 ↔
    e.scope check_9086c9792e3b_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9086c9792e3b_57.principal = .yes ∧ e.competent check_9086c9792e3b_57.principal check_9086c9792e3b_57.act = .yes ∧
    partnerStatus check_9086c9792e3b_57 e = .yes ∧ e.recorded check_9086c9792e3b_57.act = .yes :=
  seen_iff check_9086c9792e3b_57 e
example : tests check_9086c9792e3b_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
