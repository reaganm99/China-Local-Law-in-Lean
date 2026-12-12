import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第十二条（节选）　业主因故不能参加业主大会会议的，可以依法书面授权代理人参加，也可以通过信件、传真、微信、QQ、电子邮件等由业主大会同意的多种方式参加讨论和表决。
两条可选路径核对
-/
def check_1688784fbd3c_12 : Rule := ⟨"业主因故不能参加业主大会会议的，", "依法书面授权代理人参加", "通过信件、传真、微信、QQ、电子邮件等由业主大会同意的多种方式参加讨论和表决"⟩
theorem rule_1688784fbd3c_12 (e : Evidence) (choice : Selection) :
    review check_1688784fbd3c_12 e choice = .available ↔ fitsOption check_1688784fbd3c_12 e choice :=
  review_iff check_1688784fbd3c_12 e choice
example : tests check_1688784fbd3c_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
