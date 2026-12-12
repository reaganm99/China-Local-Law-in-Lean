import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十二条（节选）　提倡道路单侧种植双排以上行道树。
单项政策用词核对
-/
def check_69f5f8104f3f_22 : Rule :=
  ⟨"", "道路单侧种植双排以上行道树", .promote, none⟩
theorem rule_69f5f8104f3f_22 (e : Evidence) (t : Term) :
    review check_69f5f8104f3f_22 e t = .stated ↔
    e.applies check_69f5f8104f3f_22 = .yes ∧ e.matchesTopic check_69f5f8104f3f_22 = .yes ∧
    (t = check_69f5f8104f3f_22.main ∨ check_69f5f8104f3f_22.paired = some t) :=
  stated_iff check_69f5f8104f3f_22 e t
example : tests check_69f5f8104f3f_22 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第九条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容和环境卫生公约，动员居民参加市容和环境卫生治理工作，创建整洁、优美、文明社区。
两项政策用词核对
-/
def check_6c397e3ba8c3_9 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容和环境卫生公约，动员居民参加市容和环境卫生治理工作，创建整洁、优美、文明社区", .promote, (some .encourage)⟩
theorem rule_6c397e3ba8c3_9 (e : Evidence) (t : Term) :
    review check_6c397e3ba8c3_9 e t = .stated ↔
    e.applies check_6c397e3ba8c3_9 = .yes ∧ e.matchesTopic check_6c397e3ba8c3_9 = .yes ∧
    (t = check_6c397e3ba8c3_9.main ∨ check_6c397e3ba8c3_9.paired = some t) :=
  stated_iff check_6c397e3ba8c3_9 e t
example : tests check_6c397e3ba8c3_9 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十一条（节选）　提倡和鼓励单位和个人按照规划营造纪念林，栽种纪念树，修建园林景观。
两项政策用词核对
-/
def check_2e5743afd033_31 : Rule :=
  ⟨"", "单位和个人按照规划营造纪念林，栽种纪念树，修建园林景观", .promote, (some .encourage)⟩
theorem rule_2e5743afd033_31 (e : Evidence) (t : Term) :
    review check_2e5743afd033_31 e t = .stated ↔
    e.applies check_2e5743afd033_31 = .yes ∧ e.matchesTopic check_2e5743afd033_31 = .yes ∧
    (t = check_2e5743afd033_31.main ∨ check_2e5743afd033_31.paired = some t) :=
  stated_iff check_2e5743afd033_31 e t
example : tests check_2e5743afd033_31 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
