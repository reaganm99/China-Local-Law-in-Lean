import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第二十三条（节选）　废旧家具等大件垃圾、废弃电器电子产品可以堆放至生活垃圾分类投放管理责任人指定的场所，也可以预约再生资源回收经营者或者环卫作业服务单位上门收集。
两条可选路径核对
-/
def check_9e42d22ba14c_23 : Rule := ⟨"废旧家具等大件垃圾、废弃电器电子产品", "堆放至生活垃圾分类投放管理责任人指定的场所", "预约再生资源回收经营者或者环卫作业服务单位上门收集"⟩
theorem rule_9e42d22ba14c_23 (e : Evidence) (choice : Selection) :
    review check_9e42d22ba14c_23 e choice = .available ↔ fitsOption check_9e42d22ba14c_23 e choice :=
  review_iff check_9e42d22ba14c_23 e choice
example : tests check_9e42d22ba14c_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
