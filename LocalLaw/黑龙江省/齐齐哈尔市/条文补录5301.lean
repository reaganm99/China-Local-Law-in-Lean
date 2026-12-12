import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十一条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_1d64eb3027bf_31 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_1d64eb3027bf_31 (e : Evidence) (choice : Selection) :
    review check_1d64eb3027bf_31 e choice = .available ↔ fitsOption check_1d64eb3027bf_31 e choice :=
  review_iff check_1d64eb3027bf_31 e choice
example : tests check_1d64eb3027bf_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十六条（节选）　按照有利于业务指导和有效管理的原则，县（市）区农业技术推广机构可以向乡镇派出农业技术推广机构或者农业技术人员，也可以跨乡镇设置区域站。
两条可选路径核对
-/
def check_d819d76c342a_16 : Rule := ⟨"按照有利于业务指导和有效管理的原则，县（市）区农业技术推广机构", "向乡镇派出农业技术推广机构或者农业技术人员", "跨乡镇设置区域站"⟩
theorem rule_d819d76c342a_16 (e : Evidence) (choice : Selection) :
    review check_d819d76c342a_16 e choice = .available ↔ fitsOption check_d819d76c342a_16 e choice :=
  review_iff check_d819d76c342a_16 e choice
example : tests check_d819d76c342a_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
