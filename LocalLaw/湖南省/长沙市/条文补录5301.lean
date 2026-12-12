import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十四条（节选）　旁听人员可以就听证问题向听证机构提交书面意见，也可以征得听证主持人许可后在规定的时间内发表意见。
两条可选路径核对
-/
def check_159bd244cdb1_24 : Rule := ⟨"旁听人员", "就听证问题向听证机构提交书面意见", "征得听证主持人许可后在规定的时间内发表意见"⟩
theorem rule_159bd244cdb1_24 (e : Evidence) (choice : Selection) :
    review check_159bd244cdb1_24 e choice = .available ↔ fitsOption check_159bd244cdb1_24 e choice :=
  review_iff check_159bd244cdb1_24 e choice
example : tests check_159bd244cdb1_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
