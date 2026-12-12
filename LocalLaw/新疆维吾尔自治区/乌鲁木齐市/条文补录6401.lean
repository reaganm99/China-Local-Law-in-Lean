import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第七条（节选）　鼓励国内外企业、其他组织和个人，在高新区投资兴办高新技术企业，从事高新技术及其产品的研究、开发、生产、经营、咨询等活动。
单项政策用词核对
-/
def check_e0ec2a3c178f_7 : Rule :=
  ⟨"", "国内外企业、其他组织和个人，在高新区投资兴办高新技术企业，从事高新技术及其产品的研究、开发、生产、经营、咨询等活动", .encourage, none⟩
theorem rule_e0ec2a3c178f_7 (e : Evidence) (t : Term) :
    review check_e0ec2a3c178f_7 e t = .stated ↔
    e.applies check_e0ec2a3c178f_7 = .yes ∧ e.matchesTopic check_e0ec2a3c178f_7 = .yes ∧
    (t = check_e0ec2a3c178f_7.main ∨ check_e0ec2a3c178f_7.paired = some t) :=
  stated_iff check_e0ec2a3c178f_7 e t
example : tests check_e0ec2a3c178f_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第三十一条（节选）　鼓励各类科技人员、高级管理人才、留学归国人员到高新区工作，到高新区工作的各类人才享受自治区、本市和高新区的优惠待遇。
单项政策用词核对
-/
def check_e0ec2a3c178f_31 : Rule :=
  ⟨"", "各类科技人员、高级管理人才、留学归国人员到高新区工作，到高新区工作的各类人才享受自治区、本市和高新区的优惠待遇", .encourage, none⟩
theorem rule_e0ec2a3c178f_31 (e : Evidence) (t : Term) :
    review check_e0ec2a3c178f_31 e t = .stated ↔
    e.applies check_e0ec2a3c178f_31 = .yes ∧ e.matchesTopic check_e0ec2a3c178f_31 = .yes ∧
    (t = check_e0ec2a3c178f_31.main ∨ check_e0ec2a3c178f_31.paired = some t) :=
  stated_iff check_e0ec2a3c178f_31 e t
example : tests check_e0ec2a3c178f_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
