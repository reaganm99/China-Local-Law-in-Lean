import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十一条（节选）　重点专项规划和区域规划草案由规划拟订部门会同同级发展改革部门报本级人民政府集体讨论后作出决定。
会同办理事项与权限核对
-/
def check_f20523b276f8_21 : Rule :=
  ⟨"重点专项规划和区域规划草案", "规划拟订部门", some "同级发展改革部门", "报本级人民政府集体讨论后作出决定", false⟩
theorem rule_f20523b276f8_21 (e : Evidence) :
    review check_f20523b276f8_21 e = seen check_f20523b276f8_21 ↔
    e.scope check_f20523b276f8_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f20523b276f8_21.principal = .yes ∧ e.competent check_f20523b276f8_21.principal check_f20523b276f8_21.act = .yes ∧
    partnerStatus check_f20523b276f8_21 e = .yes ∧ e.recorded check_f20523b276f8_21.act = .yes :=
  seen_iff check_f20523b276f8_21 e
example : tests check_f20523b276f8_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十二条（节选）　地名通名命名的具体规范和标准，由市地名主管部门会同有关部门根据国家、省有关规定另行制定，并向社会公布。
会同办理事项与权限核对
-/
def check_38bfce2b8504_12 : Rule :=
  ⟨"地名通名命名的具体规范和标准，", "市地名主管部门", some "有关部门", "根据国家、省有关规定另行制定，并向社会公布", false⟩
theorem rule_38bfce2b8504_12 (e : Evidence) :
    review check_38bfce2b8504_12 e = seen check_38bfce2b8504_12 ↔
    e.scope check_38bfce2b8504_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_38bfce2b8504_12.principal = .yes ∧ e.competent check_38bfce2b8504_12.principal check_38bfce2b8504_12.act = .yes ∧
    partnerStatus check_38bfce2b8504_12 e = .yes ∧ e.recorded check_38bfce2b8504_12.act = .yes :=
  seen_iff check_38bfce2b8504_12 e
example : tests check_38bfce2b8504_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十三条（节选）　地名标志日常维护经费和更换地名标志所需经费，由地名标志设置、管理责任人负责。
办理事项与权限核对
-/
def check_38bfce2b8504_43 : Rule :=
  ⟨"地名标志日常维护经费和更换地名标志所需经费，", "地名标志设置、管理责任人", none, "负责", false⟩
theorem rule_38bfce2b8504_43 (e : Evidence) :
    review check_38bfce2b8504_43 e = seen check_38bfce2b8504_43 ↔
    e.scope check_38bfce2b8504_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_38bfce2b8504_43.principal = .yes ∧ e.competent check_38bfce2b8504_43.principal check_38bfce2b8504_43.act = .yes ∧
    partnerStatus check_38bfce2b8504_43 e = .yes ∧ e.recorded check_38bfce2b8504_43.act = .yes :=
  seen_iff check_38bfce2b8504_43 e
example : tests check_38bfce2b8504_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第二十六条（节选）　《工会劳动法律监督意见书》、《工会劳动法律监督建议书》和《无锡市工会劳动法律监督证》，由无锡市总工会统一印制。
办理事项与权限核对
-/
def check_1537a836cdbf_26 : Rule :=
  ⟨"《工会劳动法律监督意见书》、《工会劳动法律监督建议书》和《无锡市工会劳动法律监督证》，", "无锡市总工会", none, "统一印制", false⟩
theorem rule_1537a836cdbf_26 (e : Evidence) :
    review check_1537a836cdbf_26 e = seen check_1537a836cdbf_26 ↔
    e.scope check_1537a836cdbf_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1537a836cdbf_26.principal = .yes ∧ e.competent check_1537a836cdbf_26.principal check_1537a836cdbf_26.act = .yes ∧
    partnerStatus check_1537a836cdbf_26 e = .yes ∧ e.recorded check_1537a836cdbf_26.act = .yes :=
  seen_iff check_1537a836cdbf_26 e
example : tests check_1537a836cdbf_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十九条（节选）　户籍不在本市或者未参保的，由肇事肇祸发生地县级市、区人民政府予以解决。
办理事项与权限核对
-/
def check_e19c0cc1029a_39 : Rule :=
  ⟨"户籍不在本市或者未参保的，", "肇事肇祸发生地县级市、区人民政府", none, "予以解决", false⟩
theorem rule_e19c0cc1029a_39 (e : Evidence) :
    review check_e19c0cc1029a_39 e = seen check_e19c0cc1029a_39 ↔
    e.scope check_e19c0cc1029a_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e19c0cc1029a_39.principal = .yes ∧ e.competent check_e19c0cc1029a_39.principal check_e19c0cc1029a_39.act = .yes ∧
    partnerStatus check_e19c0cc1029a_39 e = .yes ∧ e.recorded check_e19c0cc1029a_39.act = .yes :=
  seen_iff check_e19c0cc1029a_39 e
example : tests check_e19c0cc1029a_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
