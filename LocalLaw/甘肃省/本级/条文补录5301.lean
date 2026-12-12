import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十三条（节选）　询问可以在大会全体会议上进行，也可以在分组会议或者联组会议上进行。
两条可选路径核对
-/
def check_1c91a4cc3275_23 : Rule := ⟨"询问", "在大会全体会议上进行", "在分组会议或者联组会议上进行"⟩
theorem rule_1c91a4cc3275_23 (e : Evidence) (choice : Selection) :
    review check_1c91a4cc3275_23 e choice = .available ↔ fitsOption check_1c91a4cc3275_23 e choice :=
  review_iff check_1c91a4cc3275_23 e choice
example : tests check_1c91a4cc3275_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法律规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_1c91a4cc3275_31 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法律规定的程序另行提名、确定候选人"⟩
theorem rule_1c91a4cc3275_31 (e : Evidence) (choice : Selection) :
    review check_1c91a4cc3275_31 e choice = .available ↔ fitsOption check_1c91a4cc3275_31 e choice :=
  review_iff check_1c91a4cc3275_31 e choice
example : tests check_1c91a4cc3275_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十六条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_98e040e8498d_46 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_98e040e8498d_46 (e : Evidence) (choice : Selection) :
    review check_98e040e8498d_46 e choice = .available ↔ fitsOption check_98e040e8498d_46 e choice :=
  review_iff check_98e040e8498d_46 e choice
example : tests check_98e040e8498d_46 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十九条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_12b985e4e692_59 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_12b985e4e692_59 (e : Evidence) (choice : Selection) :
    review check_12b985e4e692_59 e choice = .available ↔ fitsOption check_12b985e4e692_59 e choice :=
  review_iff check_12b985e4e692_59 e choice
example : tests check_12b985e4e692_59 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十九条（节选）　在监狱关押的选民可以在流动票箱投票，也可以在执行机关驻地单独设立投票站进行投票。
两条可选路径核对
-/
def check_c41837ddbaee_39 : Rule := ⟨"在监狱关押的选民", "在流动票箱投票", "在执行机关驻地单独设立投票站进行投票"⟩
theorem rule_c41837ddbaee_39 (e : Evidence) (choice : Selection) :
    review check_c41837ddbaee_39 e choice = .available ↔ fitsOption check_c41837ddbaee_39 e choice :=
  review_iff check_c41837ddbaee_39 e choice
example : tests check_c41837ddbaee_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，可以向作出处罚决定的上一级机关申请复议，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_921601252106_28 : Rule := ⟨"当事人对行政处罚决定不服的，", "向作出处罚决定的上一级机关申请复议", "直接向人民法院起诉"⟩
theorem rule_921601252106_28 (e : Evidence) (choice : Selection) :
    review check_921601252106_28 e choice = .available ↔ fitsOption check_921601252106_28 e choice :=
  review_iff check_921601252106_28 e choice
example : tests check_921601252106_28 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
