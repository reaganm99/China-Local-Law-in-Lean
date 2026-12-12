import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十三条（节选）　提倡同一居住区域的农村村民依据村规民约选择住房和城乡建设主管部门推荐的住宅设计图，在样式、体量、色彩、高度上相对统一。
单项政策用词核对
-/
def check_0116f0dbdeb8_13 : Rule :=
  ⟨"", "同一居住区域的农村村民依据村规民约选择住房和城乡建设主管部门推荐的住宅设计图，在样式、体量、色彩、高度上相对统一", .promote, none⟩
theorem rule_0116f0dbdeb8_13 (e : Evidence) (t : Term) :
    review check_0116f0dbdeb8_13 e t = .stated ↔
    e.applies check_0116f0dbdeb8_13 = .yes ∧ e.matchesTopic check_0116f0dbdeb8_13 = .yes ∧
    (t = check_0116f0dbdeb8_13.main ∨ check_0116f0dbdeb8_13.paired = some t) :=
  stated_iff check_0116f0dbdeb8_13 e t
example : tests check_0116f0dbdeb8_13 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十八条（节选）　倡导敬业奉献。
单项政策用词核对
-/
def check_6ec67b33b8f9_18 : Rule :=
  ⟨"", "敬业奉献", .advocate, none⟩
theorem rule_6ec67b33b8f9_18 (e : Evidence) (t : Term) :
    review check_6ec67b33b8f9_18 e t = .stated ↔
    e.applies check_6ec67b33b8f9_18 = .yes ∧ e.matchesTopic check_6ec67b33b8f9_18 = .yes ∧
    (t = check_6ec67b33b8f9_18.main ∨ check_6ec67b33b8f9_18.paired = some t) :=
  stated_iff check_6ec67b33b8f9_18 e t
example : tests check_6ec67b33b8f9_18 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十九条（节选）　倡导移风易俗。
单项政策用词核对
-/
def check_6ec67b33b8f9_19 : Rule :=
  ⟨"", "移风易俗", .advocate, none⟩
theorem rule_6ec67b33b8f9_19 (e : Evidence) (t : Term) :
    review check_6ec67b33b8f9_19 e t = .stated ↔
    e.applies check_6ec67b33b8f9_19 = .yes ∧ e.matchesTopic check_6ec67b33b8f9_19 = .yes ∧
    (t = check_6ec67b33b8f9_19.main ∨ check_6ec67b33b8f9_19.paired = some t) :=
  stated_iff check_6ec67b33b8f9_19 e t
example : tests check_6ec67b33b8f9_19 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十条（节选）　倡导低碳生活。
单项政策用词核对
-/
def check_6ec67b33b8f9_20 : Rule :=
  ⟨"", "低碳生活", .advocate, none⟩
theorem rule_6ec67b33b8f9_20 (e : Evidence) (t : Term) :
    review check_6ec67b33b8f9_20 e t = .stated ↔
    e.applies check_6ec67b33b8f9_20 = .yes ∧ e.matchesTopic check_6ec67b33b8f9_20 = .yes ∧
    (t = check_6ec67b33b8f9_20.main ∨ check_6ec67b33b8f9_20.paired = some t) :=
  stated_iff check_6ec67b33b8f9_20 e t
example : tests check_6ec67b33b8f9_20 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
