import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第二十五条（节选）　未经专利权人许可实施其专利的，专利权人或者利害关系人可以向人民法院提起诉讼，也可以请求县级以上人民政府管理专利工作的部门处理。
两条可选路径核对
-/
def check_f5980266d9bc_25 : Rule := ⟨"未经专利权人许可实施其专利的，专利权人或者利害关系人", "向人民法院提起诉讼", "请求县级以上人民政府管理专利工作的部门处理"⟩
theorem rule_f5980266d9bc_25 (e : Evidence) (choice : Selection) :
    review check_f5980266d9bc_25 e choice = .available ↔ fitsOption check_f5980266d9bc_25 e choice :=
  review_iff check_f5980266d9bc_25 e choice
example : tests check_f5980266d9bc_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十七条（节选）　经人民代表大会决定，不足的名额的另行选举可以在本次人民代表大会会议上进行，也可以在下一次人民代表大会会议上进行。
两条可选路径核对
-/
def check_c2c6ff74b783_27 : Rule := ⟨"经人民代表大会决定，不足的名额的另行选举", "在本次人民代表大会会议上进行", "在下一次人民代表大会会议上进行"⟩
theorem rule_c2c6ff74b783_27 (e : Evidence) (choice : Selection) :
    review check_c2c6ff74b783_27 e choice = .available ↔ fitsOption check_c2c6ff74b783_27 e choice :=
  review_iff check_c2c6ff74b783_27 e choice
example : tests check_c2c6ff74b783_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十条（节选）　乡镇人民代表大会补选主席、副主席，乡长、副乡长，镇长、副镇长时，候选人数可以多于应选人数，也可以同应选人数相等。
两条可选路径核对
-/
def check_c2c6ff74b783_30 : Rule := ⟨"乡镇人民代表大会补选主席、副主席，乡长、副乡长，镇长、副镇长时，候选人数", "多于应选人数", "同应选人数相等"⟩
theorem rule_c2c6ff74b783_30 (e : Evidence) (choice : Selection) :
    review check_c2c6ff74b783_30 e choice = .available ↔ fitsOption check_c2c6ff74b783_30 e choice :=
  review_iff check_c2c6ff74b783_30 e choice
example : tests check_c2c6ff74b783_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十四条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_718df954bca4_24 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_718df954bca4_24 (e : Evidence) (choice : Selection) :
    review check_718df954bca4_24 e choice = .available ↔ fitsOption check_718df954bca4_24 e choice :=
  review_iff check_718df954bca4_24 e choice
example : tests check_718df954bca4_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十七条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名、确定候选人。
两条可选路径核对
-/
def check_718df954bca4_57 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法定程序另行提名、确定候选人"⟩
theorem rule_718df954bca4_57 (e : Evidence) (choice : Selection) :
    review check_718df954bca4_57 e choice = .available ↔ fitsOption check_718df954bca4_57 e choice :=
  review_iff check_718df954bca4_57 e choice
example : tests check_718df954bca4_57 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十四条（节选）　人民调解委员会调解民间纠纷，可以在专门设置的调解场所进行，也可以在方便纠纷当事人的其他场所进行。
两条可选路径核对
-/
def check_d4b4f63cb8ab_24 : Rule := ⟨"人民调解委员会调解民间纠纷，", "在专门设置的调解场所进行", "在方便纠纷当事人的其他场所进行"⟩
theorem rule_d4b4f63cb8ab_24 (e : Evidence) (choice : Selection) :
    review check_d4b4f63cb8ab_24 e choice = .available ↔ fitsOption check_d4b4f63cb8ab_24 e choice :=
  review_iff check_d4b4f63cb8ab_24 e choice
example : tests check_d4b4f63cb8ab_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十条（节选）　台湾同胞投资者可以依法开办合资经营企业、合作经营企业、全部资本由其投资的企业，也可以采用法律、行政法规允许的其他投资形式。
两条可选路径核对
-/
def check_e4eaec802e44_10 : Rule := ⟨"台湾同胞投资者", "依法开办合资经营企业、合作经营企业、全部资本由其投资的企业", "采用法律、行政法规允许的其他投资形式"⟩
theorem rule_e4eaec802e44_10 (e : Evidence) (choice : Selection) :
    review check_e4eaec802e44_10 e choice = .available ↔ fitsOption check_e4eaec802e44_10 e choice :=
  review_iff check_e4eaec802e44_10 e choice
example : tests check_e4eaec802e44_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十八条（节选）　台湾同胞投资者投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，可以依法汇回台湾地区或者汇往境外，也可以依法转让、继承或者再投资。
两条可选路径核对
-/
def check_e4eaec802e44_18 : Rule := ⟨"台湾同胞投资者投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，", "依法汇回台湾地区或者汇往境外", "依法转让、继承或者再投资"⟩
theorem rule_e4eaec802e44_18 (e : Evidence) (choice : Selection) :
    review check_e4eaec802e44_18 e choice = .available ↔ fitsOption check_e4eaec802e44_18 e choice :=
  review_iff check_e4eaec802e44_18 e choice
example : tests check_e4eaec802e44_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第四条（节选）　人大代表建议、批评和意见可以由人大代表一人提出，也可以由人大代表联名提出。
两条可选路径核对
-/
def check_ae8044a84025_4 : Rule := ⟨"人大代表建议、批评和意见", "由人大代表一人提出", "由人大代表联名提出"⟩
theorem rule_ae8044a84025_4 (e : Evidence) (choice : Selection) :
    review check_ae8044a84025_4 e choice = .available ↔ fitsOption check_ae8044a84025_4 e choice :=
  review_iff check_ae8044a84025_4 e choice
example : tests check_ae8044a84025_4 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十二条（节选）　因土地承包经营发生纠纷的，双方当事人可以通过协商解决，也可以请求村民委员会、乡（镇）人民政府或者街道办事处等调解解决。
两条可选路径核对
-/
def check_f13257741bc5_42 : Rule := ⟨"因土地承包经营发生纠纷的，双方当事人", "通过协商解决", "请求村民委员会、乡（镇）人民政府或者街道办事处等调解解决"⟩
theorem rule_f13257741bc5_42 (e : Evidence) (choice : Selection) :
    review check_f13257741bc5_42 e choice = .available ↔ fitsOption check_f13257741bc5_42 e choice :=
  review_iff check_f13257741bc5_42 e choice
example : tests check_f13257741bc5_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十一条（节选）　捐赠人可以通过慈善组织捐赠，也可以直接向受益人捐赠。
两条可选路径核对
-/
def check_60c3ae8f77e9_11 : Rule := ⟨"捐赠人", "通过慈善组织捐赠", "直接向受益人捐赠"⟩
theorem rule_60c3ae8f77e9_11 (e : Evidence) (choice : Selection) :
    review check_60c3ae8f77e9_11 e choice = .available ↔ fitsOption check_60c3ae8f77e9_11 e choice :=
  review_iff check_60c3ae8f77e9_11 e choice
example : tests check_60c3ae8f77e9_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第四十条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解等途径解决，也可以依法申请仲裁或者向人民法院提起诉讼。
两条可选路径核对
-/
def check_66b8747fe55b_40 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解等途径解决", "依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_66b8747fe55b_40 (e : Evidence) (choice : Selection) :
    review check_66b8747fe55b_40 e choice = .available ↔ fitsOption check_66b8747fe55b_40 e choice :=
  review_iff check_66b8747fe55b_40 e choice
example : tests check_66b8747fe55b_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十七条（节选）　教育督导机构可以根据需要联合有关部门实施督导活动，也可以聘请相关专业人员参加督导活动。
两条可选路径核对
-/
def check_96c7bb66ac1e_17 : Rule := ⟨"教育督导机构", "根据需要联合有关部门实施督导活动", "聘请相关专业人员参加督导活动"⟩
theorem rule_96c7bb66ac1e_17 (e : Evidence) (choice : Selection) :
    review check_96c7bb66ac1e_17 e choice = .available ↔ fitsOption check_96c7bb66ac1e_17 e choice :=
  review_iff check_96c7bb66ac1e_17 e choice
example : tests check_96c7bb66ac1e_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第十一条（节选）　首席协商代表可以由工会主要负责人担任，也可以在协商代表中产生。
两条可选路径核对
-/
def check_cd8f31594cfb_11 : Rule := ⟨"首席协商代表", "由工会主要负责人担任", "在协商代表中产生"⟩
theorem rule_cd8f31594cfb_11 (e : Evidence) (choice : Selection) :
    review check_cd8f31594cfb_11 e choice = .available ↔ fitsOption check_cd8f31594cfb_11 e choice :=
  review_iff check_cd8f31594cfb_11 e choice
example : tests check_cd8f31594cfb_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
