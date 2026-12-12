import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十七条（节选）　在市容和环境卫生责任区内，责任人可以自己履行市容和环境卫生维护义务，也可以委托他人代为履行。
两条可选路径核对
-/
def check_20990d653258_17 : Rule := ⟨"在市容和环境卫生责任区内，责任人", "自己履行市容和环境卫生维护义务", "委托他人代为履行"⟩
theorem rule_20990d653258_17 (e : Evidence) (choice : Selection) :
    review check_20990d653258_17 e choice = .available ↔ fitsOption check_20990d653258_17 e choice :=
  review_iff check_20990d653258_17 e choice
example : tests check_20990d653258_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
