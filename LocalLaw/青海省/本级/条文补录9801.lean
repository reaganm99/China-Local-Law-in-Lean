import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十三条（节选）　省人民代表大会及其常务委员会通过的地方性法规和常务委员会批准的地方性法规、自治条例、单行条例，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
办理事项与权限核对
-/
def check_e847b4816944_63 : Rule :=
  ⟨"省人民代表大会及其常务委员会通过的地方性法规和常务委员会批准的地方性法规、自治条例、单行条例，", "省人民代表大会常务委员会", none, "报全国人民代表大会常务委员会和国务院备案", false⟩
theorem rule_e847b4816944_63 (e : Evidence) :
    review check_e847b4816944_63 e = seen check_e847b4816944_63 ↔
    e.scope check_e847b4816944_63.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e847b4816944_63.principal = .yes ∧ e.competent check_e847b4816944_63.principal check_e847b4816944_63.act = .yes ∧
    partnerStatus check_e847b4816944_63 e = .yes ∧ e.recorded check_e847b4816944_63.act = .yes :=
  seen_iff check_e847b4816944_63 e
example : tests check_e847b4816944_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第十七条（节选）　常委会组成人员出席会议、发言、提出建议批评意见的情况由常委会办公厅会同人事代表选举工作委员会负责统计。
会同办理事项与权限核对
-/
def check_9617f1cc44be_17 : Rule :=
  ⟨"常委会组成人员出席会议、发言、提出建议批评意见的情况", "常委会办公厅", some "人事代表", "选举工作委员会负责统计", false⟩
theorem rule_9617f1cc44be_17 (e : Evidence) :
    review check_9617f1cc44be_17 e = seen check_9617f1cc44be_17 ↔
    e.scope check_9617f1cc44be_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9617f1cc44be_17.principal = .yes ∧ e.competent check_9617f1cc44be_17.principal check_9617f1cc44be_17.act = .yes ∧
    partnerStatus check_9617f1cc44be_17 e = .yes ∧ e.recorded check_9617f1cc44be_17.act = .yes :=
  seen_iff check_9617f1cc44be_17 e
example : tests check_9617f1cc44be_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十九条（节选）　省人民代表大会常务委员会的组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人，由主席团提名或者代表三十人以上书面联名提出。
办理事项与权限核对
-/
def check_b84ce2eb02a2_39 : Rule :=
  ⟨"省人民代表大会常务委员会的组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人，", "主席团", none, "提名或者代表三十人以上书面联名提出", false⟩
theorem rule_b84ce2eb02a2_39 (e : Evidence) :
    review check_b84ce2eb02a2_39 e = seen check_b84ce2eb02a2_39 ↔
    e.scope check_b84ce2eb02a2_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b84ce2eb02a2_39.principal = .yes ∧ e.competent check_b84ce2eb02a2_39.principal check_b84ce2eb02a2_39.act = .yes ∧
    partnerStatus check_b84ce2eb02a2_39 e = .yes ∧ e.recorded check_b84ce2eb02a2_39.act = .yes :=
  seen_iff check_b84ce2eb02a2_39 e
example : tests check_b84ce2eb02a2_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十八条（节选）　联席会议由企业工会召集。
办理事项与权限核对
-/
def check_33061315807e_18 : Rule :=
  ⟨"联席会议", "企业工会", none, "召集", false⟩
theorem rule_33061315807e_18 (e : Evidence) :
    review check_33061315807e_18 e = seen check_33061315807e_18 ↔
    e.scope check_33061315807e_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_33061315807e_18.principal = .yes ∧ e.competent check_33061315807e_18.principal check_33061315807e_18.act = .yes ∧
    partnerStatus check_33061315807e_18 e = .yes ∧ e.recorded check_33061315807e_18.act = .yes :=
  seen_iff check_33061315807e_18 e
example : tests check_33061315807e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第五条（节选）　翻译有困难的，由大会秘书处负责翻译。
办理事项与权限核对
-/
def check_19b73bc83fbb_5 : Rule :=
  ⟨"翻译有困难的，", "大会秘书处", none, "负责翻译", false⟩
theorem rule_19b73bc83fbb_5 (e : Evidence) :
    review check_19b73bc83fbb_5 e = seen check_19b73bc83fbb_5 ↔
    e.scope check_19b73bc83fbb_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_19b73bc83fbb_5.principal = .yes ∧ e.competent check_19b73bc83fbb_5.principal check_19b73bc83fbb_5.act = .yes ∧
    partnerStatus check_19b73bc83fbb_5 e = .yes ∧ e.recorded check_19b73bc83fbb_5.act = .yes :=
  seen_iff check_19b73bc83fbb_5 e
example : tests check_19b73bc83fbb_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十八条（节选）　在会议期间办理有困难的，大会闭会后，由常务委员会办事机构按照其内容分别交本级人民政府、人民法院、人民检察院及其他有关机关或者组织研究办理。
办理事项与权限核对
-/
def check_19b73bc83fbb_18 : Rule :=
  ⟨"在会议期间办理有困难的，大会闭会后，", "常务委员会办事机构", none, "按照其内容分别交本级人民政府、人民法院、人民检察院及其他有关机关或者组织研究办理", false⟩
theorem rule_19b73bc83fbb_18 (e : Evidence) :
    review check_19b73bc83fbb_18 e = seen check_19b73bc83fbb_18 ↔
    e.scope check_19b73bc83fbb_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_19b73bc83fbb_18.principal = .yes ∧ e.competent check_19b73bc83fbb_18.principal check_19b73bc83fbb_18.act = .yes ∧
    partnerStatus check_19b73bc83fbb_18 e = .yes ∧ e.recorded check_19b73bc83fbb_18.act = .yes :=
  seen_iff check_19b73bc83fbb_18 e
example : tests check_19b73bc83fbb_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三条（节选）　本省出席全国人民代表大会的代表，由省人民代表大会选举。
办理事项与权限核对
-/
def check_3f133be2ef77_3 : Rule :=
  ⟨"本省出席全国人民代表大会的代表，", "省人民代表大会", none, "选举", false⟩
theorem rule_3f133be2ef77_3 (e : Evidence) :
    review check_3f133be2ef77_3 e = seen check_3f133be2ef77_3 ↔
    e.scope check_3f133be2ef77_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3f133be2ef77_3.principal = .yes ∧ e.competent check_3f133be2ef77_3.principal check_3f133be2ef77_3.act = .yes ∧
    partnerStatus check_3f133be2ef77_3 e = .yes ∧ e.recorded check_3f133be2ef77_3.act = .yes :=
  seen_iff check_3f133be2ef77_3 e
example : tests check_3f133be2ef77_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十九条（节选）　罢免村民委员会主任的村民会议，由村民委员会副主任主持。
办理事项与权限核对
-/
def check_a93a589f7836_39 : Rule :=
  ⟨"罢免村民委员会主任的村民会议，", "村民委员会副主任", none, "主持", false⟩
theorem rule_a93a589f7836_39 (e : Evidence) :
    review check_a93a589f7836_39 e = seen check_a93a589f7836_39 ↔
    e.scope check_a93a589f7836_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a93a589f7836_39.principal = .yes ∧ e.competent check_a93a589f7836_39.principal check_a93a589f7836_39.act = .yes ∧
    partnerStatus check_a93a589f7836_39 e = .yes ∧ e.recorded check_a93a589f7836_39.act = .yes :=
  seen_iff check_a93a589f7836_39 e
example : tests check_a93a589f7836_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四十一条（节选）　业主大会、业主委员会工作经费以及业主委员会委员的工作补贴由全体业主承担。
办理事项与权限核对
-/
def check_e5747f0801cf_41 : Rule :=
  ⟨"业主大会、业主委员会工作经费以及业主委员会委员的工作补贴", "全体业主", none, "承担", false⟩
theorem rule_e5747f0801cf_41 (e : Evidence) :
    review check_e5747f0801cf_41 e = seen check_e5747f0801cf_41 ↔
    e.scope check_e5747f0801cf_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e5747f0801cf_41.principal = .yes ∧ e.competent check_e5747f0801cf_41.principal check_e5747f0801cf_41.act = .yes ∧
    partnerStatus check_e5747f0801cf_41 e = .yes ∧ e.recorded check_e5747f0801cf_41.act = .yes :=
  seen_iff check_e5747f0801cf_41 e
example : tests check_e5747f0801cf_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十条（节选）　提供邮政普遍服务的邮政营业场所、邮件处理场所等邮政设施建设用地，符合国家划拨用地目录的，由县级以上人民政府依法划拨。
办理事项与权限核对
-/
def check_66dc5d6ff3a0_10 : Rule :=
  ⟨"提供邮政普遍服务的邮政营业场所、邮件处理场所等邮政设施建设用地，符合国家划拨用地目录的，", "县级以上人民政府", none, "依法划拨", false⟩
theorem rule_66dc5d6ff3a0_10 (e : Evidence) :
    review check_66dc5d6ff3a0_10 e = seen check_66dc5d6ff3a0_10 ↔
    e.scope check_66dc5d6ff3a0_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_66dc5d6ff3a0_10.principal = .yes ∧ e.competent check_66dc5d6ff3a0_10.principal check_66dc5d6ff3a0_10.act = .yes ∧
    partnerStatus check_66dc5d6ff3a0_10 e = .yes ∧ e.recorded check_66dc5d6ff3a0_10.act = .yes :=
  seen_iff check_66dc5d6ff3a0_10 e
example : tests check_66dc5d6ff3a0_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
