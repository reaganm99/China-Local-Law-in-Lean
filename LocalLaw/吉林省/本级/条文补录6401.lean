import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第七条（节选）　鼓励技术开发型科研机构和有条件的企业向科技企业发展。
单项政策用词核对
-/
def check_8abb7fa66e9d_7 : Rule :=
  ⟨"", "技术开发型科研机构和有条件的企业向科技企业发展", .encourage, none⟩
theorem rule_8abb7fa66e9d_7 (e : Evidence) (t : Term) :
    review check_8abb7fa66e9d_7 e t = .stated ↔
    e.applies check_8abb7fa66e9d_7 = .yes ∧ e.matchesTopic check_8abb7fa66e9d_7 = .yes ∧
    (t = check_8abb7fa66e9d_7.main ∨ check_8abb7fa66e9d_7.paired = some t) :=
  stated_iff check_8abb7fa66e9d_7 e t
example : tests check_8abb7fa66e9d_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第八条（节选）　鼓励各类组织和个人利用专利、专有技术等科技成果领办、创办科技企业，享受国家和省有关的扶持政策。
单项政策用词核对
-/
def check_8abb7fa66e9d_8 : Rule :=
  ⟨"", "各类组织和个人利用专利、专有技术等科技成果领办、创办科技企业，享受国家和省有关的扶持政策", .encourage, none⟩
theorem rule_8abb7fa66e9d_8 (e : Evidence) (t : Term) :
    review check_8abb7fa66e9d_8 e t = .stated ↔
    e.applies check_8abb7fa66e9d_8 = .yes ∧ e.matchesTopic check_8abb7fa66e9d_8 = .yes ∧
    (t = check_8abb7fa66e9d_8.main ∨ check_8abb7fa66e9d_8.paired = some t) :=
  stated_iff check_8abb7fa66e9d_8 e t
example : tests check_8abb7fa66e9d_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十九条（节选）　鼓励社会公众参加建设工程方案设计竞选，参加者不受行业资质、资格等条件限制。
单项政策用词核对
-/
def check_35b941641280_19 : Rule :=
  ⟨"", "社会公众参加建设工程方案设计竞选，参加者不受行业资质、资格等条件限制", .encourage, none⟩
theorem rule_35b941641280_19 (e : Evidence) (t : Term) :
    review check_35b941641280_19 e t = .stated ↔
    e.applies check_35b941641280_19 = .yes ∧ e.matchesTopic check_35b941641280_19 = .yes ∧
    (t = check_35b941641280_19.main ∨ check_35b941641280_19.paired = some t) :=
  stated_iff check_35b941641280_19 e t
example : tests check_35b941641280_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十四条（节选）　提倡有关单位在招聘时，在同等条件下优先录用有良好志愿服务记录的人员。
单项政策用词核对
-/
def check_00447b73b3b8_34 : Rule :=
  ⟨"", "有关单位在招聘时，在同等条件下优先录用有良好志愿服务记录的人员", .promote, none⟩
theorem rule_00447b73b3b8_34 (e : Evidence) (t : Term) :
    review check_00447b73b3b8_34 e t = .stated ↔
    e.applies check_00447b73b3b8_34 = .yes ∧ e.matchesTopic check_00447b73b3b8_34 = .yes ∧
    (t = check_00447b73b3b8_34.main ∨ check_00447b73b3b8_34.paired = some t) :=
  stated_iff check_00447b73b3b8_34 e t
example : tests check_00447b73b3b8_34 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第四十六条（节选）　支持民族地区专业技术人才和高技能人才的培养，推动民族地区之间、民族地区与其他地区之间的干部和人才交流，引导干部和人才向民族地区基层流动。
单项政策用词核对
-/
def check_a981f432ac65_46 : Rule :=
  ⟨"", "民族地区专业技术人才和高技能人才的培养，推动民族地区之间、民族地区与其他地区之间的干部和人才交流，引导干部和人才向民族地区基层流动", .support, none⟩
theorem rule_a981f432ac65_46 (e : Evidence) (t : Term) :
    review check_a981f432ac65_46 e t = .stated ↔
    e.applies check_a981f432ac65_46 = .yes ∧ e.matchesTopic check_a981f432ac65_46 = .yes ∧
    (t = check_a981f432ac65_46.main ∨ check_a981f432ac65_46.paired = some t) :=
  stated_iff check_a981f432ac65_46 e t
example : tests check_a981f432ac65_46 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
