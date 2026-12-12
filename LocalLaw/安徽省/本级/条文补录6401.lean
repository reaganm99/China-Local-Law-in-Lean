import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十四条（节选）　支持政府投资基金投向区内种子期、初创期科技企业，建立政府出资让利和退出机制。
单项政策用词核对
-/
def check_9698b9dfea35_44 : Rule :=
  ⟨"", "政府投资基金投向区内种子期、初创期科技企业，建立政府出资让利和退出机制", .support, none⟩
theorem rule_9698b9dfea35_44 (e : Evidence) (t : Term) :
    review check_9698b9dfea35_44 e t = .stated ↔
    e.applies check_9698b9dfea35_44 = .yes ∧ e.matchesTopic check_9698b9dfea35_44 = .yes ∧
    (t = check_9698b9dfea35_44.main ∨ check_9698b9dfea35_44.paired = some t) :=
  stated_iff check_9698b9dfea35_44 e t
example : tests check_9698b9dfea35_44 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第二条（节选）　提倡公民署名举报。
单项政策用词核对
-/
def check_16e73e429b23_2 : Rule :=
  ⟨"", "公民署名举报", .promote, none⟩
theorem rule_16e73e429b23_2 (e : Evidence) (t : Term) :
    review check_16e73e429b23_2 e t = .stated ↔
    e.applies check_16e73e429b23_2 = .yes ∧ e.matchesTopic check_16e73e429b23_2 = .yes ∧
    (t = check_16e73e429b23_2.main ∨ check_16e73e429b23_2.paired = some t) :=
  stated_iff check_16e73e429b23_2 e t
example : tests check_16e73e429b23_2 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第九条（节选）　提倡公共服务行业以普通话为服务用语。
单项政策用词核对
-/
def check_b5b9dd7015e2_9 : Rule :=
  ⟨"", "公共服务行业以普通话为服务用语", .promote, none⟩
theorem rule_b5b9dd7015e2_9 (e : Evidence) (t : Term) :
    review check_b5b9dd7015e2_9 e t = .stated ↔
    e.applies check_b5b9dd7015e2_9 = .yes ∧ e.matchesTopic check_b5b9dd7015e2_9 = .yes ∧
    (t = check_b5b9dd7015e2_9.main ∨ check_b5b9dd7015e2_9.paired = some t) :=
  stated_iff check_b5b9dd7015e2_9 e t
example : tests check_b5b9dd7015e2_9 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第三十三条（节选）　鼓励社会团体、企业事业组织制定满足市场和创新需要的国际先进标准，在新兴产业、未来产业领域牵头或者参与国际标准的研究制定。
单项政策用词核对
-/
def check_bf4738d333a2_33 : Rule :=
  ⟨"", "社会团体、企业事业组织制定满足市场和创新需要的国际先进标准，在新兴产业、未来产业领域牵头或者参与国际标准的研究制定", .encourage, none⟩
theorem rule_bf4738d333a2_33 (e : Evidence) (t : Term) :
    review check_bf4738d333a2_33 e t = .stated ↔
    e.applies check_bf4738d333a2_33 = .yes ∧ e.matchesTopic check_bf4738d333a2_33 = .yes ∧
    (t = check_bf4738d333a2_33.main ∨ check_bf4738d333a2_33.paired = some t) :=
  stated_iff check_bf4738d333a2_33 e t
example : tests check_bf4738d333a2_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十二条（节选）　鼓励和支持社会工作机构、志愿服务组织依法开展家庭教育指导服务活动。
两项政策用词核对
-/
def check_129b2d25c469_42 : Rule :=
  ⟨"", "社会工作机构、志愿服务组织依法开展家庭教育指导服务活动", .encourage, (some .support)⟩
theorem rule_129b2d25c469_42 (e : Evidence) (t : Term) :
    review check_129b2d25c469_42 e t = .stated ↔
    e.applies check_129b2d25c469_42 = .yes ∧ e.matchesTopic check_129b2d25c469_42 = .yes ∧
    (t = check_129b2d25c469_42.main ∨ check_129b2d25c469_42.paired = some t) :=
  stated_iff check_129b2d25c469_42 e t
example : tests check_129b2d25c469_42 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十八条（节选）　鼓励利用信息技术加强志愿服务供需对接，引导志愿服务组织公开本组织志愿者技能、特长和提供服务时间等信息，与志愿服务需求有机结合。
单项政策用词核对
-/
def check_66b8747fe55b_38 : Rule :=
  ⟨"", "利用信息技术加强志愿服务供需对接，引导志愿服务组织公开本组织志愿者技能、特长和提供服务时间等信息，与志愿服务需求有机结合", .encourage, none⟩
theorem rule_66b8747fe55b_38 (e : Evidence) (t : Term) :
    review check_66b8747fe55b_38 e t = .stated ↔
    e.applies check_66b8747fe55b_38 = .yes ∧ e.matchesTopic check_66b8747fe55b_38 = .yes ∧
    (t = check_66b8747fe55b_38.main ∨ check_66b8747fe55b_38.paired = some t) :=
  stated_iff check_66b8747fe55b_38 e t
example : tests check_66b8747fe55b_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第二十三条（节选）　支持新能源汽车企业和动力电池供应商设计协同，优化整车与动力电池的安全性匹配以及热管理策略，提高动力电池安全防护能力。
单项政策用词核对
-/
def check_935fed87757d_23 : Rule :=
  ⟨"", "新能源汽车企业和动力电池供应商设计协同，优化整车与动力电池的安全性匹配以及热管理策略，提高动力电池安全防护能力", .support, none⟩
theorem rule_935fed87757d_23 (e : Evidence) (t : Term) :
    review check_935fed87757d_23 e t = .stated ↔
    e.applies check_935fed87757d_23 = .yes ∧ e.matchesTopic check_935fed87757d_23 = .yes ∧
    (t = check_935fed87757d_23.main ∨ check_935fed87757d_23.paired = some t) :=
  stated_iff check_935fed87757d_23 e t
example : tests check_935fed87757d_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十条（节选）　鼓励单位和个人举办适合残疾人特点和需要的文化、体育、娱乐活动场所，为残疾人服务。
单项政策用词核对
-/
def check_37b92f9c4313_30 : Rule :=
  ⟨"", "单位和个人举办适合残疾人特点和需要的文化、体育、娱乐活动场所，为残疾人服务", .encourage, none⟩
theorem rule_37b92f9c4313_30 (e : Evidence) (t : Term) :
    review check_37b92f9c4313_30 e t = .stated ↔
    e.applies check_37b92f9c4313_30 = .yes ∧ e.matchesTopic check_37b92f9c4313_30 = .yes ∧
    (t = check_37b92f9c4313_30.main ∨ check_37b92f9c4313_30.paired = some t) :=
  stated_iff check_37b92f9c4313_30 e t
example : tests check_37b92f9c4313_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第八条（节选）　鼓励自然人、法人和非法人组织通过捐赠、志愿服务等方式，参与自然保护区的保护。
单项政策用词核对
-/
def check_49216ee8e179_8 : Rule :=
  ⟨"", "自然人、法人和非法人组织通过捐赠、志愿服务等方式，参与自然保护区的保护", .encourage, none⟩
theorem rule_49216ee8e179_8 (e : Evidence) (t : Term) :
    review check_49216ee8e179_8 e t = .stated ↔
    e.applies check_49216ee8e179_8 = .yes ∧ e.matchesTopic check_49216ee8e179_8 = .yes ∧
    (t = check_49216ee8e179_8.main ∨ check_49216ee8e179_8.paired = some t) :=
  stated_iff check_49216ee8e179_8 e t
example : tests check_49216ee8e179_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第八条（节选）　鼓励依法设立见义勇为基金会。
单项政策用词核对
-/
def check_24a5bc6495e9_8 : Rule :=
  ⟨"", "依法设立见义勇为基金会", .encourage, none⟩
theorem rule_24a5bc6495e9_8 (e : Evidence) (t : Term) :
    review check_24a5bc6495e9_8 e t = .stated ↔
    e.applies check_24a5bc6495e9_8 = .yes ∧ e.matchesTopic check_24a5bc6495e9_8 = .yes ∧
    (t = check_24a5bc6495e9_8.main ∨ check_24a5bc6495e9_8.paired = some t) :=
  stated_iff check_24a5bc6495e9_8 e t
example : tests check_24a5bc6495e9_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
