import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第九条（节选）　人大街道工委举行会议时，根据会议议题和工作需要，可以通知街道办事处和区（市）国家机关派驻街道的工作机构负责人列席，也可以邀请本辖区的各级人大代表列席。
两条可选路径核对
-/
def check_40cac6144dfc_9 : Rule := ⟨"人大街道工委举行会议时，根据会议议题和工作需要，", "通知街道办事处和区（市）国家机关派驻街道的工作机构负责人列席", "邀请本辖区的各级人大代表列席"⟩
theorem rule_40cac6144dfc_9 (e : Evidence) (choice : Selection) :
    review check_40cac6144dfc_9 e choice = .available ↔ fitsOption check_40cac6144dfc_9 e choice :=
  review_iff check_40cac6144dfc_9 e choice
example : tests check_40cac6144dfc_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十五条（节选）　业主可以自行管理物业，也可以委托他人管理；
两条可选路径核对
-/
def check_d9b6de488bcc_35 : Rule := ⟨"业主", "自行管理物业", "委托他人管理"⟩
theorem rule_d9b6de488bcc_35 (e : Evidence) (choice : Selection) :
    review check_d9b6de488bcc_35 e choice = .available ↔ fitsOption check_d9b6de488bcc_35 e choice :=
  review_iff check_d9b6de488bcc_35 e choice
example : tests check_d9b6de488bcc_35 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
