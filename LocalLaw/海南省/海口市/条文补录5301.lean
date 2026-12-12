import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第七条（节选）　代表建议、批评和意见，可以由代表一人提出，也可以由代表联名提出；
两条可选路径核对
-/
def check_d452c2f4128a_7 : Rule := ⟨"代表建议、批评和意见，", "由代表一人提出", "由代表联名提出"⟩
theorem rule_d452c2f4128a_7 (e : Evidence) (choice : Selection) :
    review check_d452c2f4128a_7 e choice = .available ↔ fitsOption check_d452c2f4128a_7 e choice :=
  review_iff check_d452c2f4128a_7 e choice
example : tests check_d452c2f4128a_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_7088bbed4a44_60 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_7088bbed4a44_60 (e : Evidence) (choice : Selection) :
    review check_7088bbed4a44_60 e choice = .available ↔ fitsOption check_7088bbed4a44_60 e choice :=
  review_iff check_7088bbed4a44_60 e choice
example : tests check_7088bbed4a44_60 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十九条（节选）　志愿者、志愿服务活动的组织者、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等方式解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_fd2b0c6a2d57_39 : Rule := ⟨"志愿者、志愿服务活动的组织者、志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解、仲裁等方式解决", "依法向人民法院提起诉讼"⟩
theorem rule_fd2b0c6a2d57_39 (e : Evidence) (choice : Selection) :
    review check_fd2b0c6a2d57_39 e choice = .available ↔ fitsOption check_fd2b0c6a2d57_39 e choice :=
  review_iff check_fd2b0c6a2d57_39 e choice
example : tests check_fd2b0c6a2d57_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
