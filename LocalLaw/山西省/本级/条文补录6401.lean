import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十六条（节选）　鼓励具备条件的学校、科研机构、企业等的图书馆（室）和其他新型阅读空间加入总分馆服务体系。
单项政策用词核对
-/
def check_64d1420e8d2b_16 : Rule :=
  ⟨"", "具备条件的学校、科研机构、企业等的图书馆（室）和其他新型阅读空间加入总分馆服务体系", .encourage, none⟩
theorem rule_64d1420e8d2b_16 (e : Evidence) (t : Term) :
    review check_64d1420e8d2b_16 e t = .stated ↔
    e.applies check_64d1420e8d2b_16 = .yes ∧ e.matchesTopic check_64d1420e8d2b_16 = .yes ∧
    (t = check_64d1420e8d2b_16.main ∨ check_64d1420e8d2b_16.paired = some t) :=
  stated_iff check_64d1420e8d2b_16 e t
example : tests check_64d1420e8d2b_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十八条（节选）　鼓励保险机构开发动物疫病保险产品。
单项政策用词核对
-/
def check_3a8f10ad27ae_28 : Rule :=
  ⟨"", "保险机构开发动物疫病保险产品", .encourage, none⟩
theorem rule_3a8f10ad27ae_28 (e : Evidence) (t : Term) :
    review check_3a8f10ad27ae_28 e t = .stated ↔
    e.applies check_3a8f10ad27ae_28 = .yes ∧ e.matchesTopic check_3a8f10ad27ae_28 = .yes ∧
    (t = check_3a8f10ad27ae_28.main ∨ check_3a8f10ad27ae_28.paired = some t) :=
  stated_iff check_3a8f10ad27ae_28 e t
example : tests check_3a8f10ad27ae_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十三条（节选）　鼓励当地居民在历史文化名镇、名村生活，以房屋、资金入股等多种形式参与保护利用和开发建设，享受合理收益。
单项政策用词核对
-/
def check_19d203796cb7_43 : Rule :=
  ⟨"", "当地居民在历史文化名镇、名村生活，以房屋、资金入股等多种形式参与保护利用和开发建设，享受合理收益", .encourage, none⟩
theorem rule_19d203796cb7_43 (e : Evidence) (t : Term) :
    review check_19d203796cb7_43 e t = .stated ↔
    e.applies check_19d203796cb7_43 = .yes ∧ e.matchesTopic check_19d203796cb7_43 = .yes ∧
    (t = check_19d203796cb7_43.main ∨ check_19d203796cb7_43.paired = some t) :=
  stated_iff check_19d203796cb7_43 e t
example : tests check_19d203796cb7_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十五条（节选）　鼓励支持发展森林旅游业。
两项政策用词核对
-/
def check_06e6f8ea9e51_15 : Rule :=
  ⟨"", "发展森林旅游业", .encourage, (some .support)⟩
theorem rule_06e6f8ea9e51_15 (e : Evidence) (t : Term) :
    review check_06e6f8ea9e51_15 e t = .stated ↔
    e.applies check_06e6f8ea9e51_15 = .yes ∧ e.matchesTopic check_06e6f8ea9e51_15 = .yes ∧
    (t = check_06e6f8ea9e51_15.main ∨ check_06e6f8ea9e51_15.paired = some t) :=
  stated_iff check_06e6f8ea9e51_15 e t
example : tests check_06e6f8ea9e51_15 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十五条（节选）　鼓励慈善组织以外的其他组织、个人通过捐赠财产、提供服务、设立慈善信托等方式开展慈善活动。
单项政策用词核对
-/
def check_62dfd32adbe0_25 : Rule :=
  ⟨"", "慈善组织以外的其他组织、个人通过捐赠财产、提供服务、设立慈善信托等方式开展慈善活动", .encourage, none⟩
theorem rule_62dfd32adbe0_25 (e : Evidence) (t : Term) :
    review check_62dfd32adbe0_25 e t = .stated ↔
    e.applies check_62dfd32adbe0_25 = .yes ∧ e.matchesTopic check_62dfd32adbe0_25 = .yes ∧
    (t = check_62dfd32adbe0_25.main ∨ check_62dfd32adbe0_25.paired = some t) :=
  stated_iff check_62dfd32adbe0_25 e t
example : tests check_62dfd32adbe0_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十一条（节选）　鼓励房地产开发企业对居住建筑的建筑能效进行测评和标识。
单项政策用词核对
-/
def check_fe8bf1208709_21 : Rule :=
  ⟨"", "房地产开发企业对居住建筑的建筑能效进行测评和标识", .encourage, none⟩
theorem rule_fe8bf1208709_21 (e : Evidence) (t : Term) :
    review check_fe8bf1208709_21 e t = .stated ↔
    e.applies check_fe8bf1208709_21 = .yes ∧ e.matchesTopic check_fe8bf1208709_21 = .yes ∧
    (t = check_fe8bf1208709_21.main ∨ check_fe8bf1208709_21.paired = some t) :=
  stated_iff check_fe8bf1208709_21 e t
example : tests check_fe8bf1208709_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十二条（节选）　鼓励其他绿色建筑项目在设计、施工、运行管理中应用建筑信息模型技术。
单项政策用词核对
-/
def check_604cbc00275b_22 : Rule :=
  ⟨"", "其他绿色建筑项目在设计、施工、运行管理中应用建筑信息模型技术", .encourage, none⟩
theorem rule_604cbc00275b_22 (e : Evidence) (t : Term) :
    review check_604cbc00275b_22 e t = .stated ↔
    e.applies check_604cbc00275b_22 = .yes ∧ e.matchesTopic check_604cbc00275b_22 = .yes ∧
    (t = check_604cbc00275b_22.main ∨ check_604cbc00275b_22.paired = some t) :=
  stated_iff check_604cbc00275b_22 e t
example : tests check_604cbc00275b_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
