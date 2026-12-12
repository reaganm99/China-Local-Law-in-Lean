import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十一条（节选）　鼓励农村集体经济组织、农户、具有专业化经营能力的经济组织等，采用自营、租赁、联营、入股等方式，参与民宿建设和经营。
单项政策用词核对
-/
def check_b15aa76890a7_11 : Rule :=
  ⟨"", "农村集体经济组织、农户、具有专业化经营能力的经济组织等，采用自营、租赁、联营、入股等方式，参与民宿建设和经营", .encourage, none⟩
theorem rule_b15aa76890a7_11 (e : Evidence) (t : Term) :
    review check_b15aa76890a7_11 e t = .stated ↔
    e.applies check_b15aa76890a7_11 = .yes ∧ e.matchesTopic check_b15aa76890a7_11 = .yes ∧
    (t = check_b15aa76890a7_11.main ∨ check_b15aa76890a7_11.paired = some t) :=
  stated_iff check_b15aa76890a7_11 e t
example : tests check_b15aa76890a7_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十七条（节选）　支持单位和个人利用庭院空间种植牡丹，引导民众种花、养花、爱花、护花，营造牡丹花都氛围。
单项政策用词核对
-/
def check_7028c42ba2d4_17 : Rule :=
  ⟨"", "单位和个人利用庭院空间种植牡丹，引导民众种花、养花、爱花、护花，营造牡丹花都氛围", .support, none⟩
theorem rule_7028c42ba2d4_17 (e : Evidence) (t : Term) :
    review check_7028c42ba2d4_17 e t = .stated ↔
    e.applies check_7028c42ba2d4_17 = .yes ∧ e.matchesTopic check_7028c42ba2d4_17 = .yes ∧
    (t = check_7028c42ba2d4_17.main ∨ check_7028c42ba2d4_17.paired = some t) :=
  stated_iff check_7028c42ba2d4_17 e t
example : tests check_7028c42ba2d4_17 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
