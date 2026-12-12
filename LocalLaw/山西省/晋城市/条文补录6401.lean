import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十一条（节选）　鼓励社会资本投资建设公共停车场；
单项政策用词核对
-/
def check_75f9b2eea2da_11 : Rule :=
  ⟨"", "社会资本投资建设公共停车场", .encourage, none⟩
theorem rule_75f9b2eea2da_11 (e : Evidence) (t : Term) :
    review check_75f9b2eea2da_11 e t = .stated ↔
    e.applies check_75f9b2eea2da_11 = .yes ∧ e.matchesTopic check_75f9b2eea2da_11 = .yes ∧
    (t = check_75f9b2eea2da_11.main ∨ check_75f9b2eea2da_11.paired = some t) :=
  stated_iff check_75f9b2eea2da_11 e t
example : tests check_75f9b2eea2da_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十四条（节选）　鼓励将具备条件的居民住宅区充电基础设施委托给专业充电基础设施运营企业进行统一规划、统一建设、统一运维，提高居民住宅区充电基础设施安全管理水平。
单项政策用词核对
-/
def check_9fda3f706ca9_24 : Rule :=
  ⟨"", "将具备条件的居民住宅区充电基础设施委托给专业充电基础设施运营企业进行统一规划、统一建设、统一运维，提高居民住宅区充电基础设施安全管理水平", .encourage, none⟩
theorem rule_9fda3f706ca9_24 (e : Evidence) (t : Term) :
    review check_9fda3f706ca9_24 e t = .stated ↔
    e.applies check_9fda3f706ca9_24 = .yes ∧ e.matchesTopic check_9fda3f706ca9_24 = .yes ∧
    (t = check_9fda3f706ca9_24.main ∨ check_9fda3f706ca9_24.paired = some t) :=
  stated_iff check_9fda3f706ca9_24 e t
example : tests check_9fda3f706ca9_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
