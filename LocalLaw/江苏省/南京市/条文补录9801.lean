import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十三条（节选）　免费开放孙中山先生陵寝，具体开放时间和方式经市人民政府批准后，由风景区管理机构向社会公告。
办理事项与权限核对
-/
def check_df2e58e35d50_13 : Rule :=
  ⟨"免费开放孙中山先生陵寝，具体开放时间和方式经市人民政府批准后，", "风景区管理机构", none, "向社会公告", false⟩
theorem rule_df2e58e35d50_13 (e : Evidence) :
    review check_df2e58e35d50_13 e = seen check_df2e58e35d50_13 ↔
    e.scope check_df2e58e35d50_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_df2e58e35d50_13.principal = .yes ∧ e.competent check_df2e58e35d50_13.principal check_df2e58e35d50_13.act = .yes ∧
    partnerStatus check_df2e58e35d50_13 e = .yes ∧ e.recorded check_df2e58e35d50_13.act = .yes :=
  seen_iff check_df2e58e35d50_13 e
example : tests check_df2e58e35d50_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十七条（节选）　主席团第一次会议推选主席团常务主席后，由主席团常务主席主持。
办理事项与权限核对
-/
def check_7790d977aa8b_17 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席后，", "主席团常务主席", none, "主持", false⟩
theorem rule_7790d977aa8b_17 (e : Evidence) :
    review check_7790d977aa8b_17 e = seen check_7790d977aa8b_17 ↔
    e.scope check_7790d977aa8b_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7790d977aa8b_17.principal = .yes ∧ e.competent check_7790d977aa8b_17.principal check_7790d977aa8b_17.act = .yes ∧
    partnerStatus check_7790d977aa8b_17 e = .yes ∧ e.recorded check_7790d977aa8b_17.act = .yes :=
  seen_iff check_7790d977aa8b_17 e
example : tests check_7790d977aa8b_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十四条（节选）　具体范围由市、区人民政府划定并公布。
办理事项与权限核对
-/
def check_b818cb4a569f_14 : Rule :=
  ⟨"具体范围", "市、区人民政府", none, "划定并公布", false⟩
theorem rule_b818cb4a569f_14 (e : Evidence) :
    review check_b818cb4a569f_14 e = seen check_b818cb4a569f_14 ↔
    e.scope check_b818cb4a569f_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b818cb4a569f_14.principal = .yes ∧ e.competent check_b818cb4a569f_14.principal check_b818cb4a569f_14.act = .yes ∧
    partnerStatus check_b818cb4a569f_14 e = .yes ∧ e.recorded check_b818cb4a569f_14.act = .yes :=
  seen_iff check_b818cb4a569f_14 e
example : tests check_b818cb4a569f_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第五条（节选）　符合授予荣誉市民称号条件的，由本市有关国家机关、企业事业单位、社会团体以及其他有关组织推荐为荣誉市民人选。
办理事项与权限核对
-/
def check_09e123a1c40b_5 : Rule :=
  ⟨"符合授予荣誉市民称号条件的，", "本市有关国家机关、企业事业单位、社会团体以及其他有关组织", none, "推荐为荣誉市民人选", false⟩
theorem rule_09e123a1c40b_5 (e : Evidence) :
    review check_09e123a1c40b_5 e = seen check_09e123a1c40b_5 ↔
    e.scope check_09e123a1c40b_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_09e123a1c40b_5.principal = .yes ∧ e.competent check_09e123a1c40b_5.principal check_09e123a1c40b_5.act = .yes ∧
    partnerStatus check_09e123a1c40b_5 e = .yes ∧ e.recorded check_09e123a1c40b_5.act = .yes :=
  seen_iff check_09e123a1c40b_5 e
example : tests check_09e123a1c40b_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十五条（节选）　允许采用架空线的区域范围，由规划行政主管部门另行确定并公布。
办理事项与权限核对
-/
def check_6713cf1183f8_15 : Rule :=
  ⟨"允许采用架空线的区域范围，", "规划行政主管部门", none, "另行确定并公布", false⟩
theorem rule_6713cf1183f8_15 (e : Evidence) :
    review check_6713cf1183f8_15 e = seen check_6713cf1183f8_15 ↔
    e.scope check_6713cf1183f8_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6713cf1183f8_15.principal = .yes ∧ e.competent check_6713cf1183f8_15.principal check_6713cf1183f8_15.act = .yes ∧
    partnerStatus check_6713cf1183f8_15 e = .yes ∧ e.recorded check_6713cf1183f8_15.act = .yes :=
  seen_iff check_6713cf1183f8_15 e
example : tests check_6713cf1183f8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
