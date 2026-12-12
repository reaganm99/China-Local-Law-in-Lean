import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十二条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_eeb93629a5ec_42 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_eeb93629a5ec_42 (e : Evidence) (choice : Selection) :
    review check_eeb93629a5ec_42 e choice = .available ↔ fitsOption check_eeb93629a5ec_42 e choice :=
  review_iff check_eeb93629a5ec_42 e choice
example : tests check_eeb93629a5ec_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十七条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_f58f26040028_27 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_f58f26040028_27 (e : Evidence) (choice : Selection) :
    review check_f58f26040028_27 e choice = .available ↔ fitsOption check_f58f26040028_27 e choice :=
  review_iff check_f58f26040028_27 e choice
example : tests check_f58f26040028_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十四条（节选）　科技成果完成人自行创办企业实施该项成果转化的，单位可以依法约定在该企业中享有股权或出资比例，也可以依法以技术转让的方式取得技术转让收入。
两条可选路径核对
-/
def check_5e5278600723_14 : Rule := ⟨"科技成果完成人自行创办企业实施该项成果转化的，单位", "依法约定在该企业中享有股权或出资比例", "依法以技术转让的方式取得技术转让收入"⟩
theorem rule_5e5278600723_14 (e : Evidence) (choice : Selection) :
    review check_5e5278600723_14 e choice = .available ↔ fitsOption check_5e5278600723_14 e choice :=
  review_iff check_5e5278600723_14 e choice
example : tests check_5e5278600723_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第四十条（节选）　当事人对交通运输主管部门作出的具体行政行为不服的，可以依照《中华人民共和国行政复议法》的规定申请复议，也可以依照《中华人民共和国行政诉讼法》的规定向人民法院提起行政诉讼。
两条可选路径核对
-/
def check_23b4da955db5_40 : Rule := ⟨"当事人对交通运输主管部门作出的具体行政行为不服的，", "依照《中华人民共和国行政复议法》的规定申请复议", "依照《中华人民共和国行政诉讼法》的规定向人民法院提起行政诉讼"⟩
theorem rule_23b4da955db5_40 (e : Evidence) (choice : Selection) :
    review check_23b4da955db5_40 e choice = .available ↔ fitsOption check_23b4da955db5_40 e choice :=
  review_iff check_23b4da955db5_40 e choice
example : tests check_23b4da955db5_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十八条（节选）　代表持证视察结束后，可以将视察情况直接报告所在地的人民代表大会常务委员会或乡（镇）人民代表大会主席团，也可以报告本级人民代表大会常务委员会。
两条可选路径核对
-/
def check_79487aff9e8d_18 : Rule := ⟨"代表持证视察结束后，", "将视察情况直接报告所在地的人民代表大会常务委员会或乡（镇）人民代表大会主席团", "报告本级人民代表大会常务委员会"⟩
theorem rule_79487aff9e8d_18 (e : Evidence) (choice : Selection) :
    review check_79487aff9e8d_18 e choice = .available ↔ fitsOption check_79487aff9e8d_18 e choice :=
  review_iff check_79487aff9e8d_18 e choice
example : tests check_79487aff9e8d_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十六条（节选）　上级土地管理部门可以查处下级土地管理部门管辖的土地违法案件，也可以将其立案的案件交由下级土地管理部门查处。
两条可选路径核对
-/
def check_da4667a964d0_16 : Rule := ⟨"上级土地管理部门", "查处下级土地管理部门管辖的土地违法案件", "将其立案的案件交由下级土地管理部门查处"⟩
theorem rule_da4667a964d0_16 (e : Evidence) (choice : Selection) :
    review check_da4667a964d0_16 e choice = .available ↔ fitsOption check_da4667a964d0_16 e choice :=
  review_iff check_da4667a964d0_16 e choice
example : tests check_da4667a964d0_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十二条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_e172c3ca7463_22 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_e172c3ca7463_22 (e : Evidence) (choice : Selection) :
    review check_e172c3ca7463_22 e choice = .available ↔ fitsOption check_e172c3ca7463_22 e choice :=
  review_iff check_e172c3ca7463_22 e choice
example : tests check_e172c3ca7463_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十三条（节选）　台湾同胞投资者经省贸促会批准可以在本省举办台湾产品展览、展销活动，也可以在本省举办的产品展览中设立台湾产品展位。
两条可选路径核对
-/
def check_2ff30bc3e53e_13 : Rule := ⟨"台湾同胞投资者经省贸促会批准", "在本省举办台湾产品展览、展销活动", "在本省举办的产品展览中设立台湾产品展位"⟩
theorem rule_2ff30bc3e53e_13 (e : Evidence) (choice : Selection) :
    review check_2ff30bc3e53e_13 e choice = .available ↔ fitsOption check_2ff30bc3e53e_13 e choice :=
  review_iff check_2ff30bc3e53e_13 e choice
example : tests check_2ff30bc3e53e_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十四条（节选）　用材林、经济林、薪炭林以及国务院规定允许转让的其他森林、林木的所有权或者经营权，可以依法转让，也可以作价入股或者作为合资、合作经营林木的出资、合作条件。
两条可选路径核对
-/
def check_e22dfacb51db_14 : Rule := ⟨"用材林、经济林、薪炭林以及国务院规定允许转让的其他森林、林木的所有权或者经营权，", "依法转让", "作价入股或者作为合资、合作经营林木的出资、合作条件"⟩
theorem rule_e22dfacb51db_14 (e : Evidence) (choice : Selection) :
    review check_e22dfacb51db_14 e choice = .available ↔ fitsOption check_e22dfacb51db_14 e choice :=
  review_iff check_e22dfacb51db_14 e choice
example : tests check_e22dfacb51db_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第六十条（节选）　当事人对行政处罚决定不服的，可以依法申请复议，也可以依法直接向人民法院起诉。
两条可选路径核对
-/
def check_82a48a07c49f_60 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请复议", "依法直接向人民法院起诉"⟩
theorem rule_82a48a07c49f_60 (e : Evidence) (choice : Selection) :
    review check_82a48a07c49f_60 e choice = .available ↔ fitsOption check_82a48a07c49f_60 e choice :=
  review_iff check_82a48a07c49f_60 e choice
example : tests check_82a48a07c49f_60 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第四十三条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等途径解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_e57ef731a3a7_43 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解、仲裁等途径解决", "依法向人民法院提起诉讼"⟩
theorem rule_e57ef731a3a7_43 (e : Evidence) (choice : Selection) :
    review check_e57ef731a3a7_43 e choice = .available ↔ fitsOption check_e57ef731a3a7_43 e choice :=
  review_iff check_e57ef731a3a7_43 e choice
example : tests check_e57ef731a3a7_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十三条（节选）　县级以上人民政府教育督导机构根据教育发展需要或者本级人民政府的要求，可以就本条例第十九条、第二十条规定的一项或者几项事项对被督导单位实施专项督导，也可以就本条例第十九条、第二十条规定的所有事项对被督导单位实施综合督导。
两条可选路径核对
-/
def check_7fe741706a5f_23 : Rule := ⟨"县级以上人民政府教育督导机构根据教育发展需要或者本级人民政府的要求，", "就本条例第十九条、第二十条规定的一项或者几项事项对被督导单位实施专项督导", "就本条例第十九条、第二十条规定的所有事项对被督导单位实施综合督导"⟩
theorem rule_7fe741706a5f_23 (e : Evidence) (choice : Selection) :
    review check_7fe741706a5f_23 e choice = .available ↔ fitsOption check_7fe741706a5f_23 e choice :=
  review_iff check_7fe741706a5f_23 e choice
example : tests check_7fe741706a5f_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第三十一条（节选）　流动性较大的务工人员可以参照务工就业所在地灵活就业人员参保的有关规定参加城镇职工基本养老保险，也可以自愿参加城乡居民基本养老保险。
两条可选路径核对
-/
def check_22cf6d0080c0_31 : Rule := ⟨"流动性较大的务工人员", "参照务工就业所在地灵活就业人员参保的有关规定参加城镇职工基本养老保险", "自愿参加城乡居民基本养老保险"⟩
theorem rule_22cf6d0080c0_31 (e : Evidence) (choice : Selection) :
    review check_22cf6d0080c0_31 e choice = .available ↔ fitsOption check_22cf6d0080c0_31 e choice :=
  review_iff check_22cf6d0080c0_31 e choice
example : tests check_22cf6d0080c0_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文节选
第六条（节选）　用餐人员等社会公众发现餐饮服务从业人员未按照规定佩戴口罩的，可以要求其改正，也可以向县级人民政府市场监管部门举报。
两条可选路径核对
-/
def check_ff0cf9089b30_6 : Rule := ⟨"用餐人员等社会公众发现餐饮服务从业人员未按照规定佩戴口罩的，", "要求其改正", "向县级人民政府市场监管部门举报"⟩
theorem rule_ff0cf9089b30_6 (e : Evidence) (choice : Selection) :
    review check_ff0cf9089b30_6 e choice = .available ↔ fitsOption check_ff0cf9089b30_6 e choice :=
  review_iff check_ff0cf9089b30_6 e choice
example : tests check_ff0cf9089b30_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
