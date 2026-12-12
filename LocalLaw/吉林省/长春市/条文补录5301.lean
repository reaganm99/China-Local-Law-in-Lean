import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十四条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_ba56b5dabdff_24 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_ba56b5dabdff_24 (e : Evidence) (choice : Selection) :
    review check_ba56b5dabdff_24 e choice = .available ↔ fitsOption check_ba56b5dabdff_24 e choice :=
  review_iff check_ba56b5dabdff_24 e choice
example : tests check_ba56b5dabdff_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依法另行提名、确定候选人。
两条可选路径核对
-/
def check_ba56b5dabdff_51 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依法另行提名、确定候选人"⟩
theorem rule_ba56b5dabdff_51 (e : Evidence) (choice : Selection) :
    review check_ba56b5dabdff_51 e choice = .available ↔ fitsOption check_ba56b5dabdff_51 e choice :=
  review_iff check_ba56b5dabdff_51 e choice
example : tests check_ba56b5dabdff_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十三条（节选）　被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_71d2fef7b361_33 : Rule := ⟨"被征收人对补偿决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_71d2fef7b361_33 (e : Evidence) (choice : Selection) :
    review check_71d2fef7b361_33 e choice = .available ↔ fitsOption check_71d2fef7b361_33 e choice :=
  review_iff check_71d2fef7b361_33 e choice
example : tests check_71d2fef7b361_33 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第二十四条（节选）　巡游出租汽车可以巡游揽客或者在站点候客，也可以通过电召、网络等预约方式为乘客提供服务；
两条可选路径核对
-/
def check_b03e8c085231_24 : Rule := ⟨"巡游出租汽车", "巡游揽客或者在站点候客", "通过电召、网络等预约方式为乘客提供服务"⟩
theorem rule_b03e8c085231_24 (e : Evidence) (choice : Selection) :
    review check_b03e8c085231_24 e choice = .available ↔ fitsOption check_b03e8c085231_24 e choice :=
  review_iff check_b03e8c085231_24 e choice
example : tests check_b03e8c085231_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十五条（节选）　职务科技成果的完成人自行在高新区内创办企业转化该项成果的，本单位可以依法约定在该企业中享有股权或者出资比例，也可以依法以技术转让方式取得技术转让收入。
两条可选路径核对
-/
def check_4604e8b75234_25 : Rule := ⟨"职务科技成果的完成人自行在高新区内创办企业转化该项成果的，本单位", "依法约定在该企业中享有股权或者出资比例", "依法以技术转让方式取得技术转让收入"⟩
theorem rule_4604e8b75234_25 (e : Evidence) (choice : Selection) :
    review check_4604e8b75234_25 e choice = .available ↔ fitsOption check_4604e8b75234_25 e choice :=
  review_iff check_4604e8b75234_25 e choice
example : tests check_4604e8b75234_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
