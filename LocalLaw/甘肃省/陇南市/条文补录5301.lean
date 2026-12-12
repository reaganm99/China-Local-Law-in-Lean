import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十一条（节选）　对涉及利益关系重大调整或者社会广泛关注、存在较大分歧意见的，可以对法规草案进行隔次审议，也可以增加常务委员会会议审议的次数。
两条可选路径核对
-/
def check_344d81a25f43_31 : Rule := ⟨"对涉及利益关系重大调整或者社会广泛关注、存在较大分歧意见的，", "对法规草案进行隔次审议", "增加常务委员会会议审议的次数"⟩
theorem rule_344d81a25f43_31 (e : Evidence) (choice : Selection) :
    review check_344d81a25f43_31 e choice = .available ↔ fitsOption check_344d81a25f43_31 e choice :=
  review_iff check_344d81a25f43_31 e choice
example : tests check_344d81a25f43_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十七条（节选）　严格管理区内，任何单位或者个人发现无主犬只或者犬只尸体，可以自行送交收容留检场所，也可以告知城市管理部门或者收容留检场所进行处置。
两条可选路径核对
-/
def check_e400bf82e349_37 : Rule := ⟨"严格管理区内，任何单位或者个人发现无主犬只或者犬只尸体，", "自行送交收容留检场所", "告知城市管理部门或者收容留检场所进行处置"⟩
theorem rule_e400bf82e349_37 (e : Evidence) (choice : Selection) :
    review check_e400bf82e349_37 e choice = .available ↔ fitsOption check_e400bf82e349_37 e choice :=
  review_iff check_e400bf82e349_37 e choice
example : tests check_e400bf82e349_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
