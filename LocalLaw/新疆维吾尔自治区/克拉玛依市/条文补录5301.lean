import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第九条（节选）　人大街道工委举行会议时，根据会议议题和工作需要，可以通知街道办事处和区其他国家机关派驻街道工作机构的负责人列席，也可以邀请本辖区内的人大代表列席。
两条可选路径核对
-/
def check_896356ca6346_9 : Rule := ⟨"人大街道工委举行会议时，根据会议议题和工作需要，", "通知街道办事处和区其他国家机关派驻街道工作机构的负责人列席", "邀请本辖区内的人大代表列席"⟩
theorem rule_896356ca6346_9 (e : Evidence) (choice : Selection) :
    review check_896356ca6346_9 e choice = .available ↔ fitsOption check_896356ca6346_9 e choice :=
  review_iff check_896356ca6346_9 e choice
example : tests check_896356ca6346_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
