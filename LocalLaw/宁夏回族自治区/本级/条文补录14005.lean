import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十一条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当定期对执法人员开展安全生产法律法规和相关技术知识的培训考核，
履行时间限定核对
-/
def check_8f7023be3ad0_41 : Rule :=
  ⟨"县级以上人民政府负有安全生产监督管理职责的部门应当", "对执法人员开展安全生产法律法规和相关技术知识的培训考核", .periodic, none⟩
theorem rule_8f7023be3ad0_41 (e : Evidence) :
    review check_8f7023be3ad0_41 e = .met ↔ fulfilled check_8f7023be3ad0_41 e :=
  met_iff check_8f7023be3ad0_41 e
example : tests check_8f7023be3ad0_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十四条（节选）　建设行政主管部门应当定期对建设工程造价咨询企业执业情况进行监督检查，
履行时间限定核对
-/
def check_dc8ed44634e3_34 : Rule :=
  ⟨"建设行政主管部门应当", "对建设工程造价咨询企业执业情况进行监督检查", .periodic, none⟩
theorem rule_dc8ed44634e3_34 (e : Evidence) :
    review check_dc8ed44634e3_34 e = .met ↔ fulfilled check_dc8ed44634e3_34 e :=
  met_iff check_dc8ed44634e3_34 e
example : tests check_dc8ed44634e3_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十一条（节选）　接到投诉、举报的部门应当及时受理，
履行时间限定核对
-/
def check_d54ad78be947_11 : Rule :=
  ⟨"接到投诉、举报的部门应当", "受理", .timely, none⟩
theorem rule_d54ad78be947_11 (e : Evidence) :
    review check_d54ad78be947_11 e = .met ↔ fulfilled check_d54ad78be947_11 e :=
  met_iff check_d54ad78be947_11 e
example : tests check_d54ad78be947_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十七条（节选）　燃气经营企业应当定期对本单位的燃气设施进行安全评估，
履行时间限定核对
-/
def check_31dd8a21a374_37 : Rule :=
  ⟨"燃气经营企业应当", "对本单位的燃气设施进行安全评估", .periodic, none⟩
theorem rule_31dd8a21a374_37 (e : Evidence) :
    review check_31dd8a21a374_37 e = .met ↔ fulfilled check_31dd8a21a374_37 e :=
  met_iff check_31dd8a21a374_37 e
example : tests check_31dd8a21a374_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十三条（节选）　在发生或者可能发生突发生态环境事件时，企业事业单位和其他生产经营者应当立即采取措施处理，
履行时间限定核对
-/
def check_9caedf8acae3_43 : Rule :=
  ⟨"在发生或者可能发生突发生态环境事件时，企业事业单位和其他生产经营者应当", "采取措施处理", .immediate, none⟩
theorem rule_9caedf8acae3_43 (e : Evidence) :
    review check_9caedf8acae3_43 e = .met ↔ fulfilled check_9caedf8acae3_43 e :=
  met_iff check_9caedf8acae3_43 e
example : tests check_9caedf8acae3_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十六条（节选）　电力企业应当定期巡视、维护、检修电力设施，
履行时间限定核对
-/
def check_cde6c0e0527e_36 : Rule :=
  ⟨"电力企业应当", "巡视、维护、检修电力设施", .periodic, none⟩
theorem rule_cde6c0e0527e_36 (e : Evidence) :
    review check_cde6c0e0527e_36 e = .met ↔ fulfilled check_cde6c0e0527e_36 e :=
  met_iff check_cde6c0e0527e_36 e
example : tests check_cde6c0e0527e_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十二条（节选）　自治区地震工作主管部门应当及时向自治区人民政府及其抗震救灾指挥机构报告震情和灾情初判意见，
履行时间限定核对
-/
def check_32d46db29ecb_32 : Rule :=
  ⟨"自治区地震工作主管部门应当", "向自治区人民政府及其抗震救灾指挥机构报告震情和灾情初判意见", .timely, none⟩
theorem rule_32d46db29ecb_32 (e : Evidence) :
    review check_32d46db29ecb_32 e = .met ↔ fulfilled check_32d46db29ecb_32 e :=
  met_iff check_32d46db29ecb_32 e
example : tests check_32d46db29ecb_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
