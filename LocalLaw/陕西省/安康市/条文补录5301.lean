import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第三十一条（节选）　业主大会会议可以采用现场讨论或者书面征求意见的方式，也可以通过业主决策网络信息系统等互联网方式进行。
两条可选路径核对
-/
def check_653562bb8a03_31 : Rule := ⟨"业主大会会议", "采用现场讨论或者书面征求意见的方式", "通过业主决策网络信息系统等互联网方式进行"⟩
theorem rule_653562bb8a03_31 (e : Evidence) (choice : Selection) :
    review check_653562bb8a03_31 e choice = .available ↔ fitsOption check_653562bb8a03_31 e choice :=
  review_iff check_653562bb8a03_31 e choice
example : tests check_653562bb8a03_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十条（节选）　业主可以自行管理物业，也可以委托物业服务人实施物业服务。
两条可选路径核对
-/
def check_653562bb8a03_50 : Rule := ⟨"业主", "自行管理物业", "委托物业服务人实施物业服务"⟩
theorem rule_653562bb8a03_50 (e : Evidence) (choice : Selection) :
    review check_653562bb8a03_50 e choice = .available ↔ fitsOption check_653562bb8a03_50 e choice :=
  review_iff check_653562bb8a03_50 e choice
example : tests check_653562bb8a03_50 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
