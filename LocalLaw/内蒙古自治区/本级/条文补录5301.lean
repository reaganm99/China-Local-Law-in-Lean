import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十四条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_f3c0ede61e6b_24 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_f3c0ede61e6b_24 (e : Evidence) (choice : Selection) :
    review check_f3c0ede61e6b_24 e choice = .available ↔ fitsOption check_f3c0ede61e6b_24 e choice :=
  review_iff check_f3c0ede61e6b_24 e choice
example : tests check_f3c0ede61e6b_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十二条（节选）　种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_f5708e579131_32 : Rule := ⟨"种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的，种子使用者", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_f5708e579131_32 (e : Evidence) (choice : Selection) :
    review check_f5708e579131_32 e choice = .available ↔ fitsOption check_f5708e579131_32 e choice :=
  review_iff check_f5708e579131_32 e choice
example : tests check_f5708e579131_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第六条（节选）　执法检查可以就一项或者多项法律、法规实施情况进行检查，也可以针对一项法律、法规中的具体规定或者执法工作中存在的突出问题进行检查。
两条可选路径核对
-/
def check_1c0ce60d7837_6 : Rule := ⟨"执法检查", "就一项或者多项法律、法规实施情况进行检查", "针对一项法律、法规中的具体规定或者执法工作中存在的突出问题进行检查"⟩
theorem rule_1c0ce60d7837_6 (e : Evidence) (choice : Selection) :
    review check_1c0ce60d7837_6 e choice = .available ↔ fitsOption check_1c0ce60d7837_6 e choice :=
  review_iff check_1c0ce60d7837_6 e choice
example : tests check_1c0ce60d7837_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十一条（节选）　选区的划分本着便于选民参加选举活动和选举组织工作的原则，选区可以按居住区域划分，也可以按生产单位、企事业单位、工作单位划分。
两条可选路径核对
-/
def check_7af522fa468a_21 : Rule := ⟨"选区的划分本着便于选民参加选举活动和选举组织工作的原则，选区", "按居住区域划分", "按生产单位、企事业单位、工作单位划分"⟩
theorem rule_7af522fa468a_21 (e : Evidence) (choice : Selection) :
    review check_7af522fa468a_21 e choice = .available ↔ fitsOption check_7af522fa468a_21 e choice :=
  review_iff check_7af522fa468a_21 e choice
example : tests check_7af522fa468a_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十六条（节选）　（二）补选代表候选人的名额可以多于应选代表名额，也可以同应选代表名额相等。
两条可选路径核对
-/
def check_7af522fa468a_56 : Rule := ⟨"（二）补选代表候选人的名额", "多于应选代表名额", "同应选代表名额相等"⟩
theorem rule_7af522fa468a_56 (e : Evidence) (choice : Selection) :
    review check_7af522fa468a_56 e choice = .available ↔ fitsOption check_7af522fa468a_56 e choice :=
  review_iff check_7af522fa468a_56 e choice
example : tests check_7af522fa468a_56 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十六条（节选）　承包农牧户进城落户后，可以按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方，也可以依法流转土地经营权。
两条可选路径核对
-/
def check_b4e427d19eb2_16 : Rule := ⟨"承包农牧户进城落户后，", "按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方", "依法流转土地经营权"⟩
theorem rule_b4e427d19eb2_16 (e : Evidence) (choice : Selection) :
    review check_b4e427d19eb2_16 e choice = .available ↔ fitsOption check_b4e427d19eb2_16 e choice :=
  review_iff check_b4e427d19eb2_16 e choice
example : tests check_b4e427d19eb2_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十五条（节选）　职工不足二百人的企业、事业单位、社会组织的工会，根据工作需要，可以设专职或者兼职工会主席或者副主席，也可以配备专职或者兼职工会工作人员。
两条可选路径核对
-/
def check_f543a1a9dfc6_15 : Rule := ⟨"职工不足二百人的企业、事业单位、社会组织的工会，根据工作需要，", "设专职或者兼职工会主席或者副主席", "配备专职或者兼职工会工作人员"⟩
theorem rule_f543a1a9dfc6_15 (e : Evidence) (choice : Selection) :
    review check_f543a1a9dfc6_15 e choice = .available ↔ fitsOption check_f543a1a9dfc6_15 e choice :=
  review_iff check_f543a1a9dfc6_15 e choice
example : tests check_f543a1a9dfc6_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十三条（节选）　有共同被申请人的行政复议案件，可以由共同被申请人协商确定的行政机关负责人参加听证，也可以由行政复议机构确定。
两条可选路径核对
-/
def check_87f5d04844de_23 : Rule := ⟨"有共同被申请人的行政复议案件，", "由共同被申请人协商确定的行政机关负责人参加听证", "由行政复议机构确定"⟩
theorem rule_87f5d04844de_23 (e : Evidence) (choice : Selection) :
    review check_87f5d04844de_23 e choice = .available ↔ fitsOption check_87f5d04844de_23 e choice :=
  review_iff check_87f5d04844de_23 e choice
example : tests check_87f5d04844de_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十八条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解等途径解决，也可以依法申请仲裁或者向人民法院提起诉讼。
两条可选路径核对
-/
def check_14c79919037a_38 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解等途径解决", "依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_14c79919037a_38 (e : Evidence) (choice : Selection) :
    review check_14c79919037a_38 e choice = .available ↔ fitsOption check_14c79919037a_38 e choice :=
  review_iff check_14c79919037a_38 e choice
example : tests check_14c79919037a_38 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十八条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照选举办法规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_b0bcb7d13d80_38 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照选举办法规定的程序另行提名、确定候选人"⟩
theorem rule_b0bcb7d13d80_38 (e : Evidence) (choice : Selection) :
    review check_b0bcb7d13d80_38 e choice = .available ↔ fitsOption check_b0bcb7d13d80_38 e choice :=
  review_iff check_b0bcb7d13d80_38 e choice
example : tests check_b0bcb7d13d80_38 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
