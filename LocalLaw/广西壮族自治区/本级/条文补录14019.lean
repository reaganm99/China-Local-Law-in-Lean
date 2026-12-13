import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十一条（节选）　上级自然资源行政主管部门发现下级自然资源行政主管部门作出的行政处罚决定或者侵权案件处理决定确有错误的，可以责令下级自然资源行政主管部门重新处理，也可以自己依法处理。
两条可选路径核对
-/
def check_0955e979829f_31 : Rule := ⟨"上级自然资源行政主管部门发现下级自然资源行政主管部门作出的行政处罚决定或者侵权案件处理决定确有错误的，", "责令下级自然资源行政主管部门重新处理", "自己依法处理"⟩
theorem rule_0955e979829f_31 (e : Evidence) (choice : Selection) :
    review check_0955e979829f_31 e choice = .available ↔ fitsOption check_0955e979829f_31 e choice :=
  review_iff check_0955e979829f_31 e choice
example : tests check_0955e979829f_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十二条（节选）　发包方可以将建设工程的勘察、设计、施工、设备采购发包给一个总承包单位，也可以将勘察、设计、施工、设备采购或者群体工程的单位工程分别发包；
两条可选路径核对
-/
def check_6dcfe50c32d3_12 : Rule := ⟨"发包方", "将建设工程的勘察、设计、施工、设备采购发包给一个总承包单位", "将勘察、设计、施工、设备采购或者群体工程的单位工程分别发包"⟩
theorem rule_6dcfe50c32d3_12 (e : Evidence) (choice : Selection) :
    review check_6dcfe50c32d3_12 e choice = .available ↔ fitsOption check_6dcfe50c32d3_12 e choice :=
  review_iff check_6dcfe50c32d3_12 e choice
example : tests check_6dcfe50c32d3_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
