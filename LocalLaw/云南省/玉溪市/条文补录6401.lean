import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十四条（节选）　鼓励各类存量建筑转换为市政基础设施、公共服务设施、公共安全设施。
单项政策用词核对
-/
def check_bf961083adc0_34 : Rule :=
  ⟨"", "各类存量建筑转换为市政基础设施、公共服务设施、公共安全设施", .encourage, none⟩
theorem rule_bf961083adc0_34 (e : Evidence) (t : Term) :
    review check_bf961083adc0_34 e t = .stated ↔
    e.applies check_bf961083adc0_34 = .yes ∧ e.matchesTopic check_bf961083adc0_34 = .yes ∧
    (t = check_bf961083adc0_34.main ∨ check_bf961083adc0_34.paired = some t) :=
  stated_iff check_bf961083adc0_34 e t
example : tests check_bf961083adc0_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第五条（节选）　鼓励村（居）民委员会通过制定村规民约、居民公约等方式，组织和引导村（居）民参与泉域水资源保护。
单项政策用词核对
-/
def check_aa6ea792ce09_5 : Rule :=
  ⟨"", "村（居）民委员会通过制定村规民约、居民公约等方式，组织和引导村（居）民参与泉域水资源保护", .encourage, none⟩
theorem rule_aa6ea792ce09_5 (e : Evidence) (t : Term) :
    review check_aa6ea792ce09_5 e t = .stated ↔
    e.applies check_aa6ea792ce09_5 = .yes ∧ e.matchesTopic check_aa6ea792ce09_5 = .yes ∧
    (t = check_aa6ea792ce09_5.main ∨ check_aa6ea792ce09_5.paired = some t) :=
  stated_iff check_aa6ea792ce09_5 e t
example : tests check_aa6ea792ce09_5 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
