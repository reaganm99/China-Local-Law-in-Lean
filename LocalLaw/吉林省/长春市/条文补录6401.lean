import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第四十三条（节选）　提倡使用可降解塑料制品和可循环利用的生活用品。
单项政策用词核对
-/
def check_19bd959a2791_43 : Rule :=
  ⟨"", "使用可降解塑料制品和可循环利用的生活用品", .promote, none⟩
theorem rule_19bd959a2791_43 (e : Evidence) (t : Term) :
    review check_19bd959a2791_43 e t = .stated ↔
    e.applies check_19bd959a2791_43 = .yes ∧ e.matchesTopic check_19bd959a2791_43 = .yes ∧
    (t = check_19bd959a2791_43.main ∨ check_19bd959a2791_43.paired = some t) :=
  stated_iff check_19bd959a2791_43 e t
example : tests check_19bd959a2791_43 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十五条（节选）　鼓励企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_4604e8b75234_35 : Rule :=
  ⟨"", "企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_4604e8b75234_35 (e : Evidence) (t : Term) :
    review check_4604e8b75234_35 e t = .stated ↔
    e.applies check_4604e8b75234_35 = .yes ∧ e.matchesTopic check_4604e8b75234_35 = .yes ∧
    (t = check_4604e8b75234_35.main ∨ check_4604e8b75234_35.paired = some t) :=
  stated_iff check_4604e8b75234_35 e t
example : tests check_4604e8b75234_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
