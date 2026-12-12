import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十五条（节选）　鼓励公益性岗位人员、网格员协助日常管护责任人开展水体保洁、日常巡查、信息报送等具体工作。
单项政策用词核对
-/
def check_29418b13b1a1_15 : Rule :=
  ⟨"", "公益性岗位人员、网格员协助日常管护责任人开展水体保洁、日常巡查、信息报送等具体工作", .encourage, none⟩
theorem rule_29418b13b1a1_15 (e : Evidence) (t : Term) :
    review check_29418b13b1a1_15 e t = .stated ↔
    e.applies check_29418b13b1a1_15 = .yes ∧ e.matchesTopic check_29418b13b1a1_15 = .yes ∧
    (t = check_29418b13b1a1_15.main ∨ check_29418b13b1a1_15.paired = some t) :=
  stated_iff check_29418b13b1a1_15 e t
example : tests check_29418b13b1a1_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第六条（节选）　鼓励和支持扬尘污染防治的新技术、新材料研发应用，推广先进适用的扬尘污染防治技术和装备。
两项政策用词核对
-/
def check_b1c05b6a9296_6 : Rule :=
  ⟨"", "扬尘污染防治的新技术、新材料研发应用，推广先进适用的扬尘污染防治技术和装备", .encourage, (some .support)⟩
theorem rule_b1c05b6a9296_6 (e : Evidence) (t : Term) :
    review check_b1c05b6a9296_6 e t = .stated ↔
    e.applies check_b1c05b6a9296_6 = .yes ∧ e.matchesTopic check_b1c05b6a9296_6 = .yes ∧
    (t = check_b1c05b6a9296_6.main ∨ check_b1c05b6a9296_6.paired = some t) :=
  stated_iff check_b1c05b6a9296_6 e t
example : tests check_b1c05b6a9296_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十七条（节选）　鼓励其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品。
单项政策用词核对
-/
def check_3d363891cc18_17 : Rule :=
  ⟨"", "其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品", .encourage, none⟩
theorem rule_3d363891cc18_17 (e : Evidence) (t : Term) :
    review check_3d363891cc18_17 e t = .stated ↔
    e.applies check_3d363891cc18_17 = .yes ∧ e.matchesTopic check_3d363891cc18_17 = .yes ∧
    (t = check_3d363891cc18_17.main ∨ check_3d363891cc18_17.paired = some t) :=
  stated_iff check_3d363891cc18_17 e t
example : tests check_3d363891cc18_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
