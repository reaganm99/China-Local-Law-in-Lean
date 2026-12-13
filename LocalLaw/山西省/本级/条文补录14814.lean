import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十六条（节选）　鼓励和支持慈善组织、社会服务机构、志愿服务组织以及社会工作者、志愿者加强协作，共同开展慈善活动。
两项政策用词核对
-/
def check_62dfd32adbe0_26 : Rule :=
  ⟨"", "慈善组织、社会服务机构、志愿服务组织以及社会工作者、志愿者加强协作，共同开展慈善活动", .encourage, (some .support)⟩
theorem rule_62dfd32adbe0_26 (e : Evidence) (t : Term) :
    review check_62dfd32adbe0_26 e t = .stated ↔
    e.applies check_62dfd32adbe0_26 = .yes ∧ e.matchesTopic check_62dfd32adbe0_26 = .yes ∧
    (t = check_62dfd32adbe0_26.main ∨ check_62dfd32adbe0_26.paired = some t) :=
  stated_iff check_62dfd32adbe0_26 e t
example : tests check_62dfd32adbe0_26 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十八条（节选）　鼓励和支持企业、社会团体以及教育、科研机构等主导或者参与国际标准制定；
两项政策用词核对
-/
def check_53ed42c2849c_18 : Rule :=
  ⟨"", "企业、社会团体以及教育、科研机构等主导或者参与国际标准制定", .encourage, (some .support)⟩
theorem rule_53ed42c2849c_18 (e : Evidence) (t : Term) :
    review check_53ed42c2849c_18 e t = .stated ↔
    e.applies check_53ed42c2849c_18 = .yes ∧ e.matchesTopic check_53ed42c2849c_18 = .yes ∧
    (t = check_53ed42c2849c_18.main ∨ check_53ed42c2849c_18.paired = some t) :=
  stated_iff check_53ed42c2849c_18 e t
example : tests check_53ed42c2849c_18 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三十二条（节选）　鼓励水产养殖尾水生态治理，预防、控制和减少水产养殖造成的水环境污染。
单项政策用词核对
-/
def check_13905b1b4cad_32 : Rule :=
  ⟨"", "水产养殖尾水生态治理，预防、控制和减少水产养殖造成的水环境污染", .encourage, none⟩
theorem rule_13905b1b4cad_32 (e : Evidence) (t : Term) :
    review check_13905b1b4cad_32 e t = .stated ↔
    e.applies check_13905b1b4cad_32 = .yes ∧ e.matchesTopic check_13905b1b4cad_32 = .yes ∧
    (t = check_13905b1b4cad_32.main ∨ check_13905b1b4cad_32.paired = some t) :=
  stated_iff check_13905b1b4cad_32 e t
example : tests check_13905b1b4cad_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
