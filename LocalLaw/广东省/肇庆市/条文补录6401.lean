import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第六条（节选）　鼓励支持居（村）民委员会将孝老敬老纳入社区居民公约、村规民约，调解居家养老纠纷，引导居（村）民依法履行赡养、扶养义务。
两项政策用词核对
-/
def check_f491f052fffd_6 : Rule :=
  ⟨"", "居（村）民委员会将孝老敬老纳入社区居民公约、村规民约，调解居家养老纠纷，引导居（村）民依法履行赡养、扶养义务", .encourage, (some .support)⟩
theorem rule_f491f052fffd_6 (e : Evidence) (t : Term) :
    review check_f491f052fffd_6 e t = .stated ↔
    e.applies check_f491f052fffd_6 = .yes ∧ e.matchesTopic check_f491f052fffd_6 = .yes ∧
    (t = check_f491f052fffd_6.main ∨ check_f491f052fffd_6.paired = some t) :=
  stated_iff check_f491f052fffd_6 e t
example : tests check_f491f052fffd_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十二条（节选）　鼓励保险机构提供天气指数保险、巨灾保险等多种政策性保险、商业保险产品和服务，引导单位和个人积极参加暴雨灾害保险。
单项政策用词核对
-/
def check_05738ec084b0_22 : Rule :=
  ⟨"", "保险机构提供天气指数保险、巨灾保险等多种政策性保险、商业保险产品和服务，引导单位和个人积极参加暴雨灾害保险", .encourage, none⟩
theorem rule_05738ec084b0_22 (e : Evidence) (t : Term) :
    review check_05738ec084b0_22 e t = .stated ↔
    e.applies check_05738ec084b0_22 = .yes ∧ e.matchesTopic check_05738ec084b0_22 = .yes ∧
    (t = check_05738ec084b0_22.main ∨ check_05738ec084b0_22.paired = some t) :=
  stated_iff check_05738ec084b0_22 e t
example : tests check_05738ec084b0_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
