import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十五条（节选）　捐献执行人可以是其近亲属，也可以是其生前所在单位、居住地的社区居（村）民委员会、养老机构或者其他由捐献人指定的相关单位和个人。
两条可选路径核对
-/
def check_54df3155a453_15 : Rule := ⟨"捐献执行人", "是其近亲属", "是其生前所在单位、居住地的社区居（村）民委员会、养老机构或者其他由捐献人指定的相关单位和个人"⟩
theorem rule_54df3155a453_15 (e : Evidence) (choice : Selection) :
    review check_54df3155a453_15 e choice = .available ↔ fitsOption check_54df3155a453_15 e choice :=
  review_iff check_54df3155a453_15 e choice
example : tests check_54df3155a453_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第八条（节选）　台湾同胞投资者可以在本市公布的外商投资方向目录中选择投资项目，也可以自行提出投资项目。
两条可选路径核对
-/
def check_d2c817345546_8 : Rule := ⟨"台湾同胞投资者", "在本市公布的外商投资方向目录中选择投资项目", "自行提出投资项目"⟩
theorem rule_d2c817345546_8 (e : Evidence) (choice : Selection) :
    review check_d2c817345546_8 e choice = .available ↔ fitsOption check_d2c817345546_8 e choice :=
  review_iff check_d2c817345546_8 e choice
example : tests check_d2c817345546_8 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
