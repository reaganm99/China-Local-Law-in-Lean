import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第八条（节选）　鼓励环境卫生、再生资源、酒店、餐饮、物业等相关行业协会制定行业自律规范，开展本行业生活垃圾源头减量和分类投放宣传、培训、技术指导，引导、督促会员单位参与生活垃圾分类工作。
单项政策用词核对
-/
def check_1b2583f55ed4_8 : Rule :=
  ⟨"", "环境卫生、再生资源、酒店、餐饮、物业等相关行业协会制定行业自律规范，开展本行业生活垃圾源头减量和分类投放宣传、培训、技术指导，引导、督促会员单位参与生活垃圾分类工作", .encourage, none⟩
theorem rule_1b2583f55ed4_8 (e : Evidence) (t : Term) :
    review check_1b2583f55ed4_8 e t = .stated ↔
    e.applies check_1b2583f55ed4_8 = .yes ∧ e.matchesTopic check_1b2583f55ed4_8 = .yes ∧
    (t = check_1b2583f55ed4_8.main ∨ check_1b2583f55ed4_8.paired = some t) :=
  stated_iff check_1b2583f55ed4_8 e t
example : tests check_1b2583f55ed4_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第七条（节选）　提倡和鼓励公民、法人和其他组织参与河道垃圾治理，开展志愿服务。
两项政策用词核对
-/
def check_5e7102f40bf4_7 : Rule :=
  ⟨"", "公民、法人和其他组织参与河道垃圾治理，开展志愿服务", .promote, (some .encourage)⟩
theorem rule_5e7102f40bf4_7 (e : Evidence) (t : Term) :
    review check_5e7102f40bf4_7 e t = .stated ↔
    e.applies check_5e7102f40bf4_7 = .yes ∧ e.matchesTopic check_5e7102f40bf4_7 = .yes ∧
    (t = check_5e7102f40bf4_7.main ∨ check_5e7102f40bf4_7.paired = some t) :=
  stated_iff check_5e7102f40bf4_7 e t
example : tests check_5e7102f40bf4_7 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
