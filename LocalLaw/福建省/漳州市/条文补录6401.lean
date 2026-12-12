import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十三条（节选）　鼓励新闻媒体对损害市容和环境卫生的行为进行曝光。
单项政策用词核对
-/
def check_9f76b7a09ac8_13 : Rule :=
  ⟨"", "新闻媒体对损害市容和环境卫生的行为进行曝光", .encourage, none⟩
theorem rule_9f76b7a09ac8_13 (e : Evidence) (t : Term) :
    review check_9f76b7a09ac8_13 e t = .stated ↔
    e.applies check_9f76b7a09ac8_13 = .yes ∧ e.matchesTopic check_9f76b7a09ac8_13 = .yes ∧
    (t = check_9f76b7a09ac8_13.main ∨ check_9f76b7a09ac8_13.paired = some t) :=
  stated_iff check_9f76b7a09ac8_13 e t
example : tests check_9f76b7a09ac8_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第七条（节选）　倡导全社会践行低碳绿色生活方式，减少生活垃圾产生。
单项政策用词核对
-/
def check_cbaa54626751_7 : Rule :=
  ⟨"", "全社会践行低碳绿色生活方式，减少生活垃圾产生", .advocate, none⟩
theorem rule_cbaa54626751_7 (e : Evidence) (t : Term) :
    review check_cbaa54626751_7 e t = .stated ↔
    e.applies check_cbaa54626751_7 = .yes ∧ e.matchesTopic check_cbaa54626751_7 = .yes ∧
    (t = check_cbaa54626751_7.main ∨ check_cbaa54626751_7.paired = some t) :=
  stated_iff check_cbaa54626751_7 e t
example : tests check_cbaa54626751_7 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
