import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十八条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名、确定候选人。
两条可选路径核对
-/
def check_f0f6c9e5c15a_48 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法定程序另行提名、确定候选人"⟩
theorem rule_f0f6c9e5c15a_48 (e : Evidence) (choice : Selection) :
    review check_f0f6c9e5c15a_48 e choice = .available ↔ fitsOption check_f0f6c9e5c15a_48 e choice :=
  review_iff check_f0f6c9e5c15a_48 e choice
example : tests check_f0f6c9e5c15a_48 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
