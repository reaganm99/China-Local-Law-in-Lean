import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十四条（节选）　鼓励博物馆、纪念馆、美术馆、图书馆或者其他单位和个人将所有或者管理的红色资源向社会公众开放。
单项政策用词核对
-/
def check_c4f8dae6f95c_24 : Rule :=
  ⟨"", "博物馆、纪念馆、美术馆、图书馆或者其他单位和个人将所有或者管理的红色资源向社会公众开放", .encourage, none⟩
theorem rule_c4f8dae6f95c_24 (e : Evidence) (t : Term) :
    review check_c4f8dae6f95c_24 e t = .stated ↔
    e.applies check_c4f8dae6f95c_24 = .yes ∧ e.matchesTopic check_c4f8dae6f95c_24 = .yes ∧
    (t = check_c4f8dae6f95c_24.main ∨ check_c4f8dae6f95c_24.paired = some t) :=
  stated_iff check_c4f8dae6f95c_24 e t
example : tests check_c4f8dae6f95c_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第十八条（节选）　支持建立专业的草莓种苗质量检测机构，加强对草莓种苗质量的监督管理。
单项政策用词核对
-/
def check_b7136f5f1f43_18 : Rule :=
  ⟨"", "建立专业的草莓种苗质量检测机构，加强对草莓种苗质量的监督管理", .support, none⟩
theorem rule_b7136f5f1f43_18 (e : Evidence) (t : Term) :
    review check_b7136f5f1f43_18 e t = .stated ↔
    e.applies check_b7136f5f1f43_18 = .yes ∧ e.matchesTopic check_b7136f5f1f43_18 = .yes ∧
    (t = check_b7136f5f1f43_18.main ∨ check_b7136f5f1f43_18.paired = some t) :=
  stated_iff check_b7136f5f1f43_18 e t
example : tests check_b7136f5f1f43_18 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
