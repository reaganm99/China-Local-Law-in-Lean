import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十一条（节选）　根据代表要求，经市、县（区）人民代表大会常务委员会联系安排，代表可以以代表小组进行视察，也可以持代表证单独或自愿结合就地进行视察。
两条可选路径核对
-/
def check_fc288d91b5cd_21 : Rule := ⟨"根据代表要求，经市、县（区）人民代表大会常务委员会联系安排，代表", "以代表小组进行视察", "持代表证单独或自愿结合就地进行视察"⟩
theorem rule_fc288d91b5cd_21 (e : Evidence) (choice : Selection) :
    review check_fc288d91b5cd_21 e choice = .available ↔ fitsOption check_fc288d91b5cd_21 e choice :=
  review_iff check_fc288d91b5cd_21 e choice
example : tests check_fc288d91b5cd_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十六条（节选）　代表建议、批评和意见可以在市人民代表大会会议期间提出，也可以在市人民代表大会闭会期间提出；
两条可选路径核对
-/
def check_fc288d91b5cd_36 : Rule := ⟨"代表建议、批评和意见", "在市人民代表大会会议期间提出", "在市人民代表大会闭会期间提出"⟩
theorem rule_fc288d91b5cd_36 (e : Evidence) (choice : Selection) :
    review check_fc288d91b5cd_36 e choice = .available ↔ fitsOption check_fc288d91b5cd_36 e choice :=
  review_iff check_fc288d91b5cd_36 e choice
example : tests check_fc288d91b5cd_36 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十二条（节选）　常务委员会会议表决议案，可以采用无记名投票方式，也可以采用举手方式或其他方式。
两条可选路径核对
-/
def check_53f650789672_42 : Rule := ⟨"常务委员会会议表决议案，", "采用无记名投票方式", "采用举手方式或其他方式"⟩
theorem rule_53f650789672_42 (e : Evidence) (choice : Selection) :
    review check_53f650789672_42 e choice = .available ↔ fitsOption check_53f650789672_42 e choice :=
  review_iff check_53f650789672_42 e choice
example : tests check_53f650789672_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十五条（节选）　违反本条例第十九条、第二十条、第二十一条、第二十五条规定，造成国家、集体、个人经济损失的，受害方可以申请水行政主管部门调查处理，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_f6f1d07f3e52_35 : Rule := ⟨"违反本条例第十九条、第二十条、第二十一条、第二十五条规定，造成国家、集体、个人经济损失的，受害方", "申请水行政主管部门调查处理", "直接向人民法院起诉"⟩
theorem rule_f6f1d07f3e52_35 (e : Evidence) (choice : Selection) :
    review check_f6f1d07f3e52_35 e choice = .available ↔ fitsOption check_f6f1d07f3e52_35 e choice :=
  review_iff check_f6f1d07f3e52_35 e choice
example : tests check_f6f1d07f3e52_35 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
