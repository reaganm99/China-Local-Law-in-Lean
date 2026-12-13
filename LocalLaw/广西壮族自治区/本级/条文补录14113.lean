import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十九条（节选）　支持农业、工业、服务业等产业升级，培育数字经济新技术、新产业、新业态、新模式。
单项政策用词核对
-/
def check_78b8edc354ce_59 : Rule :=
  ⟨"", "农业、工业、服务业等产业升级，培育数字经济新技术、新产业、新业态、新模式", .support, none⟩
theorem rule_78b8edc354ce_59 (e : Evidence) (t : Term) :
    review check_78b8edc354ce_59 e t = .stated ↔
    e.applies check_78b8edc354ce_59 = .yes ∧ e.matchesTopic check_78b8edc354ce_59 = .yes ∧
    (t = check_78b8edc354ce_59.main ∨ check_78b8edc354ce_59.paired = some t) :=
  stated_iff check_78b8edc354ce_59 e t
example : tests check_78b8edc354ce_59 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十三条（节选）　支持有关部门、行业组织、企业、教育和科研机构、有关专业机构等在数据安全风险评估、防范、处置等方面开展协作。
单项政策用词核对
-/
def check_78b8edc354ce_73 : Rule :=
  ⟨"", "有关部门、行业组织、企业、教育和科研机构、有关专业机构等在数据安全风险评估、防范、处置等方面开展协作", .support, none⟩
theorem rule_78b8edc354ce_73 (e : Evidence) (t : Term) :
    review check_78b8edc354ce_73 e t = .stated ↔
    e.applies check_78b8edc354ce_73 = .yes ∧ e.matchesTopic check_78b8edc354ce_73 = .yes ∧
    (t = check_78b8edc354ce_73.main ∨ check_78b8edc354ce_73.paired = some t) :=
  stated_iff check_78b8edc354ce_73 e t
example : tests check_78b8edc354ce_73 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十三条（节选）　鼓励和支持新闻媒体通过多种形式开展知识产权公益宣传和舆论监督。
两项政策用词核对
-/
def check_ce6ed26cd901_43 : Rule :=
  ⟨"", "新闻媒体通过多种形式开展知识产权公益宣传和舆论监督", .encourage, (some .support)⟩
theorem rule_ce6ed26cd901_43 (e : Evidence) (t : Term) :
    review check_ce6ed26cd901_43 e t = .stated ↔
    e.applies check_ce6ed26cd901_43 = .yes ∧ e.matchesTopic check_ce6ed26cd901_43 = .yes ∧
    (t = check_ce6ed26cd901_43.main ∨ check_ce6ed26cd901_43.paired = some t) :=
  stated_iff check_ce6ed26cd901_43 e t
example : tests check_ce6ed26cd901_43 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十六条（节选）　鼓励支持宣传、教育、文化和旅游等部门和文艺团体加强自治区内外合作协作，共同创作红色文化艺术精品。
两项政策用词核对
-/
def check_0e52eec342f2_46 : Rule :=
  ⟨"", "宣传、教育、文化和旅游等部门和文艺团体加强自治区内外合作协作，共同创作红色文化艺术精品", .encourage, (some .support)⟩
theorem rule_0e52eec342f2_46 (e : Evidence) (t : Term) :
    review check_0e52eec342f2_46 e t = .stated ↔
    e.applies check_0e52eec342f2_46 = .yes ∧ e.matchesTopic check_0e52eec342f2_46 = .yes ∧
    (t = check_0e52eec342f2_46.main ∨ check_0e52eec342f2_46.paired = some t) :=
  stated_iff check_0e52eec342f2_46 e t
example : tests check_0e52eec342f2_46 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十六条（节选）　鼓励高等院校、科研院所的科技人员在完成本职工作的前提下，到高新区兼职创办科技企业或者从事高新技术成果的转化工作。
单项政策用词核对
-/
def check_11b5f0992d8d_26 : Rule :=
  ⟨"", "高等院校、科研院所的科技人员在完成本职工作的前提下，到高新区兼职创办科技企业或者从事高新技术成果的转化工作", .encourage, none⟩
theorem rule_11b5f0992d8d_26 (e : Evidence) (t : Term) :
    review check_11b5f0992d8d_26 e t = .stated ↔
    e.applies check_11b5f0992d8d_26 = .yes ∧ e.matchesTopic check_11b5f0992d8d_26 = .yes ∧
    (t = check_11b5f0992d8d_26.main ∨ check_11b5f0992d8d_26.paired = some t) :=
  stated_iff check_11b5f0992d8d_26 e t
example : tests check_11b5f0992d8d_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
