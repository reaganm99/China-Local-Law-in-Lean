import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第七条（节选）　代表建议可以由代表一人提出，也可以由代表联名提出。
两条可选路径核对
-/
def check_03b132b1d4ce_7 : Rule := ⟨"代表建议", "由代表一人提出", "由代表联名提出"⟩
theorem rule_03b132b1d4ce_7 (e : Evidence) (choice : Selection) :
    review check_03b132b1d4ce_7 e choice = .available ↔ fitsOption check_03b132b1d4ce_7 e choice :=
  review_iff check_03b132b1d4ce_7 e choice
example : tests check_03b132b1d4ce_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十六条（节选）　单位和个人投资建设的公共停车场，产权人可以自行经营管理，也可以委托专业停车场管理单位进行经营管理。
两条可选路径核对
-/
def check_3d742c8d7643_16 : Rule := ⟨"单位和个人投资建设的公共停车场，产权人", "自行经营管理", "委托专业停车场管理单位进行经营管理"⟩
theorem rule_3d742c8d7643_16 (e : Evidence) (choice : Selection) :
    review check_3d742c8d7643_16 e choice = .available ↔ fitsOption check_3d742c8d7643_16 e choice :=
  review_iff check_3d742c8d7643_16 e choice
example : tests check_3d742c8d7643_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
