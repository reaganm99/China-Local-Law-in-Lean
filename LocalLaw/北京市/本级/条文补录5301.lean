import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本条例规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_e99c62bae113_31 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本条例规定的程序另行提名、确定候选人"⟩
theorem rule_e99c62bae113_31 (e : Evidence) (choice : Selection) :
    review check_e99c62bae113_31 e choice = .available ↔ fitsOption check_e99c62bae113_31 e choice :=
  review_iff check_e99c62bae113_31 e choice
example : tests check_e99c62bae113_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第五十二条（节选）　补选出缺的代表，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_e99c62bae113_52 : Rule := ⟨"补选出缺的代表，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_e99c62bae113_52 (e : Evidence) (choice : Selection) :
    review check_e99c62bae113_52 e choice = .available ↔ fitsOption check_e99c62bae113_52 e choice :=
  review_iff check_e99c62bae113_52 e choice
example : tests check_e99c62bae113_52 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十一条（节选）　全国人民代表大会代表的候选人，可以由各政党、各人民团体联合或者单独推荐，也可以由市人民代表大会代表十人以上联名推荐。
两条可选路径核对
-/
def check_0c0e9e376f6f_41 : Rule := ⟨"全国人民代表大会代表的候选人，", "由各政党、各人民团体联合或者单独推荐", "由市人民代表大会代表十人以上联名推荐"⟩
theorem rule_0c0e9e376f6f_41 (e : Evidence) (choice : Selection) :
    review check_0c0e9e376f6f_41 e choice = .available ↔ fitsOption check_0c0e9e376f6f_41 e choice :=
  review_iff check_0c0e9e376f6f_41 e choice
example : tests check_0c0e9e376f6f_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十六条（节选）　违反本办法第二十六条规定，村民会议制定或者修改村民自治章程、村规民约，以及村民会议或者村民代表讨论决定事项违反宪法、法律、法规和国家政策侵害妇女财产权益的，受侵害的妇女可以向乡、镇人民政府申请调解，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_608c67bfe4b5_46 : Rule := ⟨"违反本办法第二十六条规定，村民会议制定或者修改村民自治章程、村规民约，以及村民会议或者村民代表讨论决定事项违反宪法、法律、法规和国家政策侵害妇女财产权益的，受侵害的妇女", "向乡、镇人民政府申请调解", "依法向人民法院提起诉讼"⟩
theorem rule_608c67bfe4b5_46 (e : Evidence) (choice : Selection) :
    review check_608c67bfe4b5_46 e choice = .available ↔ fitsOption check_608c67bfe4b5_46 e choice :=
  review_iff check_608c67bfe4b5_46 e choice
example : tests check_608c67bfe4b5_46 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十一条（节选）　业主可以自行管理物业，也可以委托他人管理；
两条可选路径核对
-/
def check_f6387d871123_61 : Rule := ⟨"业主", "自行管理物业", "委托他人管理"⟩
theorem rule_f6387d871123_61 (e : Evidence) (choice : Selection) :
    review check_f6387d871123_61 e choice = .available ↔ fitsOption check_f6387d871123_61 e choice :=
  review_iff check_f6387d871123_61 e choice
example : tests check_f6387d871123_61 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十二条（节选）　人民法院可以在立案前建议当事人选择调解方式解决纠纷，也可以在立案后经当事人同意委托调解组织或者调解员进行调解；
两条可选路径核对
-/
def check_37cf4ece56e5_52 : Rule := ⟨"人民法院", "在立案前建议当事人选择调解方式解决纠纷", "在立案后经当事人同意委托调解组织或者调解员进行调解"⟩
theorem rule_37cf4ece56e5_52 (e : Evidence) (choice : Selection) :
    review check_37cf4ece56e5_52 e choice = .available ↔ fitsOption check_37cf4ece56e5_52 e choice :=
  review_iff check_37cf4ece56e5_52 e choice
example : tests check_37cf4ece56e5_52 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
