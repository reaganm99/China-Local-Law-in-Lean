import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第五十条（节选）　港澳投资者和港澳投资企业、个体工商户，与企业、其他组织、个体工商户或者个人之间发生与投资相关的争议，当事人可以申请县级以上地方人民政府港澳事务办事机构予以协调或者调解解决，也可以申请其他调解机构调解或者依法申请仲裁、提起诉讼。
两条可选路径核对
-/
def check_9387840c209b_50 : Rule := ⟨"港澳投资者和港澳投资企业、个体工商户，与企业、其他组织、个体工商户或者个人之间发生与投资相关的争议，当事人", "申请县级以上地方人民政府港澳事务办事机构予以协调或者调解解决", "申请其他调解机构调解或者依法申请仲裁、提起诉讼"⟩
theorem rule_9387840c209b_50 (e : Evidence) (choice : Selection) :
    review check_9387840c209b_50 e choice = .available ↔ fitsOption check_9387840c209b_50 e choice :=
  review_iff check_9387840c209b_50 e choice
example : tests check_9387840c209b_50 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十七条（节选）　农村集体经济组织依法自主决定农村集体资产经营方式，可以对农村集体资产直接经营，也可以采取发包、出租、投资入股等方式经营。
两条可选路径核对
-/
def check_59d375b99fa9_27 : Rule := ⟨"农村集体经济组织依法自主决定农村集体资产经营方式，", "对农村集体资产直接经营", "采取发包、出租、投资入股等方式经营"⟩
theorem rule_59d375b99fa9_27 (e : Evidence) (choice : Selection) :
    review check_59d375b99fa9_27 e choice = .available ↔ fitsOption check_59d375b99fa9_27 e choice :=
  review_iff check_59d375b99fa9_27 e choice
example : tests check_59d375b99fa9_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十六条（节选）　任命书可以在人大常委会会议表决通过人事任命事项后当场颁发，也可以举行颁发任命书仪式或者召开颁发任命书大会颁发。
两条可选路径核对
-/
def check_b945cfbd49e3_26 : Rule := ⟨"任命书", "在人大常委会会议表决通过人事任命事项后当场颁发", "举行颁发任命书仪式或者召开颁发任命书大会颁发"⟩
theorem rule_b945cfbd49e3_26 (e : Evidence) (choice : Selection) :
    review check_b945cfbd49e3_26 e choice = .available ↔ fitsOption check_b945cfbd49e3_26 e choice :=
  review_iff check_b945cfbd49e3_26 e choice
example : tests check_b945cfbd49e3_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十二条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_85a0262c198f_22 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_85a0262c198f_22 (e : Evidence) (choice : Selection) :
    review check_85a0262c198f_22 e choice = .available ↔ fitsOption check_85a0262c198f_22 e choice :=
  review_iff check_85a0262c198f_22 e choice
example : tests check_85a0262c198f_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会选举上一级人民代表大会代表，代表候选人可以由各政党、各人民团体联合或者单独推荐，也可以由代表十人以上联名推荐。
两条可选路径核对
-/
def check_85a0262c198f_43 : Rule := ⟨"县级以上的地方各级人民代表大会选举上一级人民代表大会代表，代表候选人", "由各政党、各人民团体联合或者单独推荐", "由代表十人以上联名推荐"⟩
theorem rule_85a0262c198f_43 (e : Evidence) (choice : Selection) :
    review check_85a0262c198f_43 e choice = .available ↔ fitsOption check_85a0262c198f_43 e choice :=
  review_iff check_85a0262c198f_43 e choice
example : tests check_85a0262c198f_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二十四条（节选）　村民选举委员会可以主持召开全体选民参加的选举大会集中投票，也可以采取设立选举中心投票会场和若干投票站的方式进行投票。
两条可选路径核对
-/
def check_64d5cea611c1_24 : Rule := ⟨"村民选举委员会", "主持召开全体选民参加的选举大会集中投票", "采取设立选举中心投票会场和若干投票站的方式进行投票"⟩
theorem rule_64d5cea611c1_24 (e : Evidence) (choice : Selection) :
    review check_64d5cea611c1_24 e choice = .available ↔ fitsOption check_64d5cea611c1_24 e choice :=
  review_iff check_64d5cea611c1_24 e choice
example : tests check_64d5cea611c1_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十五条（节选）　业主大会和业主委员会日常工作经费由全体业主承担，可以从物业共有部分、共用设施设备经营收益中列支，也可以由全体业主分摊。
两条可选路径核对
-/
def check_4ba1afce5484_25 : Rule := ⟨"业主大会和业主委员会日常工作经费由全体业主承担，", "从物业共有部分、共用设施设备经营收益中列支", "由全体业主分摊"⟩
theorem rule_4ba1afce5484_25 (e : Evidence) (choice : Selection) :
    review check_4ba1afce5484_25 e choice = .available ↔ fitsOption check_4ba1afce5484_25 e choice :=
  review_iff check_4ba1afce5484_25 e choice
example : tests check_4ba1afce5484_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十一条（节选）　行政机关可以主动实施行政指导，也可以依当事人申请实施行政指导。
两条可选路径核对
-/
def check_9058c6e11002_111 : Rule := ⟨"行政机关", "主动实施行政指导", "依当事人申请实施行政指导"⟩
theorem rule_9058c6e11002_111 (e : Evidence) (choice : Selection) :
    review check_9058c6e11002_111 e choice = .available ↔ fitsOption check_9058c6e11002_111 e choice :=
  review_iff check_9058c6e11002_111 e choice
example : tests check_9058c6e11002_111 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十三条（节选）　行政机关履行行政协议过程中有违反协议约定的行为，当事人可以要求行政机关予以改正、赔偿损失，也可以依法申请行政复议或者提起行政诉讼。
两条可选路径核对
-/
def check_9058c6e11002_123 : Rule := ⟨"行政机关履行行政协议过程中有违反协议约定的行为，当事人", "要求行政机关予以改正、赔偿损失", "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9058c6e11002_123 (e : Evidence) (choice : Selection) :
    review check_9058c6e11002_123 e choice = .available ↔ fitsOption check_9058c6e11002_123 e choice :=
  review_iff check_9058c6e11002_123 e choice
example : tests check_9058c6e11002_123 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十五条（节选）　行政机关可以根据公民、法人或者其他组织的申请进行行政调解，也可以主动进行行政调解。
两条可选路径核对
-/
def check_9058c6e11002_135 : Rule := ⟨"行政机关", "根据公民、法人或者其他组织的申请进行行政调解", "主动进行行政调解"⟩
theorem rule_9058c6e11002_135 (e : Evidence) (choice : Selection) :
    review check_9058c6e11002_135 e choice = .available ↔ fitsOption check_9058c6e11002_135 e choice :=
  review_iff check_9058c6e11002_135 e choice
example : tests check_9058c6e11002_135 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第三十一条（节选）　集体合同草案可以由一方起草，也可以由双方共同起草。
两条可选路径核对
-/
def check_7456336c1af2_31 : Rule := ⟨"集体合同草案", "由一方起草", "由双方共同起草"⟩
theorem rule_7456336c1af2_31 (e : Evidence) (choice : Selection) :
    review check_7456336c1af2_31 e choice = .available ↔ fitsOption check_7456336c1af2_31 e choice :=
  review_iff check_7456336c1af2_31 e choice
example : tests check_7456336c1af2_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
