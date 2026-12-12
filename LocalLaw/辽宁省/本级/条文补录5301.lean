import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十二条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_fce6857bffaa_42 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_fce6857bffaa_42 (e : Evidence) (choice : Selection) :
    review check_fce6857bffaa_42 e choice = .available ↔ fitsOption check_fce6857bffaa_42 e choice :=
  review_iff check_fce6857bffaa_42 e choice
example : tests check_fce6857bffaa_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第二十五条（节选）　种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实遭受损失的，可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_84f422e01734_25 : Rule := ⟨"种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实遭受损失的，", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_84f422e01734_25 (e : Evidence) (choice : Selection) :
    review check_84f422e01734_25 e choice = .available ↔ fitsOption check_84f422e01734_25 e choice :=
  review_iff check_84f422e01734_25 e choice
example : tests check_84f422e01734_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十二条（节选）　（二）在代表大会闭会期间，可以由各政党、各人民团体联合或者单独提名，也可以由省、设区的市人民代表大会常务委员会组成人员五人以上联名；
两条可选路径核对
-/
def check_9fd599223f74_12 : Rule := ⟨"（二）在代表大会闭会期间，", "由各政党、各人民团体联合或者单独提名", "由省、设区的市人民代表大会常务委员会组成人员五人以上联名"⟩
theorem rule_9fd599223f74_12 (e : Evidence) (choice : Selection) :
    review check_9fd599223f74_12 e choice = .available ↔ fitsOption check_9fd599223f74_12 e choice :=
  review_iff check_9fd599223f74_12 e choice
example : tests check_9fd599223f74_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十四条（节选）　补选出缺的代表，代表候选人名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_9fd599223f74_14 : Rule := ⟨"补选出缺的代表，代表候选人名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_9fd599223f74_14 (e : Evidence) (choice : Selection) :
    review check_9fd599223f74_14 e choice = .available ↔ fitsOption check_9fd599223f74_14 e choice :=
  review_iff check_9fd599223f74_14 e choice
example : tests check_9fd599223f74_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第三十条（节选）　发生计量纠纷，当事人可以通过协商解决，也可以向计量行政部门申请调解；
两条可选路径核对
-/
def check_f7b27afeea21_30 : Rule := ⟨"发生计量纠纷，当事人", "通过协商解决", "向计量行政部门申请调解"⟩
theorem rule_f7b27afeea21_30 (e : Evidence) (choice : Selection) :
    review check_f7b27afeea21_30 e choice = .available ↔ fitsOption check_f7b27afeea21_30 e choice :=
  review_iff check_f7b27afeea21_30 e choice
example : tests check_f7b27afeea21_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
