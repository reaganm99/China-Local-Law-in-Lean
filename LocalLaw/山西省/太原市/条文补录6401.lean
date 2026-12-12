import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十四条（节选）　鼓励支持社会组织和个人通过慈善捐赠、设立社区基金会等方式，引导社会资金投向城乡社区治理领域。
两项政策用词核对
-/
def check_d8e921adfebe_44 : Rule :=
  ⟨"", "社会组织和个人通过慈善捐赠、设立社区基金会等方式，引导社会资金投向城乡社区治理领域", .encourage, (some .support)⟩
theorem rule_d8e921adfebe_44 (e : Evidence) (t : Term) :
    review check_d8e921adfebe_44 e t = .stated ↔
    e.applies check_d8e921adfebe_44 = .yes ∧ e.matchesTopic check_d8e921adfebe_44 = .yes ∧
    (t = check_d8e921adfebe_44.main ∨ check_d8e921adfebe_44.paired = some t) :=
  stated_iff check_d8e921adfebe_44 e t
example : tests check_d8e921adfebe_44 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第十八条（节选）　提倡和鼓励非国有文物的所有人捐献文物给国家。
两项政策用词核对
-/
def check_b305528cc6c1_18 : Rule :=
  ⟨"", "非国有文物的所有人捐献文物给国家", .promote, (some .encourage)⟩
theorem rule_b305528cc6c1_18 (e : Evidence) (t : Term) :
    review check_b305528cc6c1_18 e t = .stated ↔
    e.applies check_b305528cc6c1_18 = .yes ∧ e.matchesTopic check_b305528cc6c1_18 = .yes ∧
    (t = check_b305528cc6c1_18.main ∨ check_b305528cc6c1_18.paired = some t) :=
  stated_iff check_b305528cc6c1_18 e t
example : tests check_b305528cc6c1_18 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
