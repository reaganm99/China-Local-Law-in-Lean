import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第八条（节选）　鼓励和支持有条件的乡镇（街道）在网格内划分微网格，配置力量、资源，提供精细化服务。
两项政策用词核对
-/
def check_d6dd2227706e_8 : Rule :=
  ⟨"", "有条件的乡镇（街道）在网格内划分微网格，配置力量、资源，提供精细化服务", .encourage, (some .support)⟩
theorem rule_d6dd2227706e_8 (e : Evidence) (t : Term) :
    review check_d6dd2227706e_8 e t = .stated ↔
    e.applies check_d6dd2227706e_8 = .yes ∧ e.matchesTopic check_d6dd2227706e_8 = .yes ∧
    (t = check_d6dd2227706e_8.main ∨ check_d6dd2227706e_8.paired = some t) :=
  stated_iff check_d6dd2227706e_8 e t
example : tests check_d6dd2227706e_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十二条（节选）　鼓励临街的宾馆、饭店、商场等经营场所的厕所在经营时段对外开放。
单项政策用词核对
-/
def check_e4c724de63d9_42 : Rule :=
  ⟨"", "临街的宾馆、饭店、商场等经营场所的厕所在经营时段对外开放", .encourage, none⟩
theorem rule_e4c724de63d9_42 (e : Evidence) (t : Term) :
    review check_e4c724de63d9_42 e t = .stated ↔
    e.applies check_e4c724de63d9_42 = .yes ∧ e.matchesTopic check_e4c724de63d9_42 = .yes ∧
    (t = check_e4c724de63d9_42.main ∨ check_e4c724de63d9_42.paired = some t) :=
  stated_iff check_e4c724de63d9_42 e t
example : tests check_e4c724de63d9_42 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
