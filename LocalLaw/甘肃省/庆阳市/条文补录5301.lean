import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十六条（节选）　根据城市综合交通体系规划建设的停车场（库），其道路红线外业主或者土地使用权人依法取得土地使用权的停车位和其他区域，业主或者土地使用权人可以作为专用停车场（库）使用，也可以作为公共停车场向社会公众提供停车服务。
两条可选路径核对
-/
def check_75c11ec3df8f_16 : Rule := ⟨"根据城市综合交通体系规划建设的停车场（库），其道路红线外业主或者土地使用权人依法取得土地使用权的停车位和其他区域，业主或者土地使用权人", "作为专用停车场（库）使用", "作为公共停车场向社会公众提供停车服务"⟩
theorem rule_75c11ec3df8f_16 (e : Evidence) (choice : Selection) :
    review check_75c11ec3df8f_16 e choice = .available ↔ fitsOption check_75c11ec3df8f_16 e choice :=
  review_iff check_75c11ec3df8f_16 e choice
example : tests check_75c11ec3df8f_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
