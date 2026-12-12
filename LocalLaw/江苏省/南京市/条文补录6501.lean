import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十六条（节选）　公办中小学、幼儿园擅自将以行政划拨方式取得的教育用地改变用途的，由教育行政主管部门责令限期改正，
明示承办与办理环节
-/
def check_2b08650ee011_26 : Rule :=
  ⟨"公办中小学、幼儿园擅自将以行政划拨方式取得的教育用地改变用途的，", false, .department, "教育行政主管部门", .order, "责令限期改正"⟩
theorem rule_2b08650ee011_26 (e : Evidence) :
    review check_2b08650ee011_26 e = .matched ↔ confirmed check_2b08650ee011_26 e :=
  matched_iff check_2b08650ee011_26 e
example : tests check_2b08650ee011_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十七条（节选）　擅自变更中小学、幼儿园用地控制专项规划的，由市人民政府责令限期改正，
明示承办与办理环节
-/
def check_2b08650ee011_27 : Rule :=
  ⟨"擅自变更中小学、幼儿园用地控制专项规划的，", false, .government, "市人民政府", .order, "责令限期改正"⟩
theorem rule_2b08650ee011_27 (e : Evidence) :
    review check_2b08650ee011_27 e = .matched ↔ confirmed check_2b08650ee011_27 e :=
  matched_iff check_2b08650ee011_27 e
example : tests check_2b08650ee011_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_7790d977aa8b_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_7790d977aa8b_6 (e : Evidence) :
    review check_7790d977aa8b_6 e = .matched ↔ confirmed check_7790d977aa8b_6 e :=
  matched_iff check_7790d977aa8b_6 e
example : tests check_7790d977aa8b_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十八条（节选）　秘书处根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_7790d977aa8b_38 : Rule :=
  ⟨"秘书处根据各代表团的审议意见进行修改，提出表决稿，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_7790d977aa8b_38 (e : Evidence) :
    review check_7790d977aa8b_38 e = .matched ↔ confirmed check_7790d977aa8b_38 e :=
  matched_iff check_7790d977aa8b_38 e
example : tests check_7790d977aa8b_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十六条（节选）　各专门委员会成员名单草案经代表酝酿后，由大会全体会议表决。
明示承办与办理环节
-/
def check_7790d977aa8b_46 : Rule :=
  ⟨"各专门委员会成员名单草案经代表酝酿后，", false, .meeting, "大会全体会议", .approval, "表决"⟩
theorem rule_7790d977aa8b_46 (e : Evidence) :
    review check_7790d977aa8b_46 e = .matched ↔ confirmed check_7790d977aa8b_46 e :=
  matched_iff check_7790d977aa8b_46 e
example : tests check_7790d977aa8b_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十二条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_7790d977aa8b_52 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_7790d977aa8b_52 (e : Evidence) :
    review check_7790d977aa8b_52 e = .matched ↔ confirmed check_7790d977aa8b_52 e :=
  matched_iff check_7790d977aa8b_52 e
example : tests check_7790d977aa8b_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十一条（节选）　政府应当安排小型农田水利工程运行和管护的补助资金，具体补助办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_48671c1c494c_11 : Rule :=
  ⟨"政府应当安排小型农田水利工程运行和管护的补助资金，具体补助办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_48671c1c494c_11 (e : Evidence) :
    review check_48671c1c494c_11 e = .matched ↔ confirmed check_48671c1c494c_11 e :=
  matched_iff check_48671c1c494c_11 e
example : tests check_48671c1c494c_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规的规定需要进一步明确具体含义，或者地方性法规制定后出现新的情况，需要明确适用地方性法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_6e31a4b6b7a9_62 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规的规定需要进一步明确具体含义，或者地方性法规制定后出现新的情况，需要明确适用地方性法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_6e31a4b6b7a9_62 (e : Evidence) :
    review check_6e31a4b6b7a9_62 e = .matched ↔ confirmed check_6e31a4b6b7a9_62 e :=
  matched_iff check_6e31a4b6b7a9_62 e
example : tests check_6e31a4b6b7a9_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十条（节选）　违反本条例第二十一条规定，在国家公祭场所管理区实施禁止性行为的，由国家公祭场所管理区综合管理机构责令改正，
明示承办与办理环节
-/
def check_b818cb4a569f_40 : Rule :=
  ⟨"违反本条例第二十一条规定，在国家公祭场所管理区实施禁止性行为的，", false, .agency, "国家公祭场所管理区综合管理机构", .order, "责令改正"⟩
theorem rule_b818cb4a569f_40 (e : Evidence) :
    review check_b818cb4a569f_40 e = .matched ↔ confirmed check_b818cb4a569f_40 e :=
  matched_iff check_b818cb4a569f_40 e
example : tests check_b818cb4a569f_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第四十一条（节选）　未按规定使用标准地名的，由地名主管部门责令停止使用、限期改正。
明示承办与办理环节
-/
def check_607306b04582_41 : Rule :=
  ⟨"未按规定使用标准地名的，", false, .department, "地名主管部门", .order, "责令停止使用、限期改正"⟩
theorem rule_607306b04582_41 (e : Evidence) :
    review check_607306b04582_41 e = .matched ↔ confirmed check_607306b04582_41 e :=
  matched_iff check_607306b04582_41 e
example : tests check_607306b04582_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第四十四条（节选）　地名标志设置单位未按规定设置、维修、更新地名标志的，由地名主管部门责令限期改正。
明示承办与办理环节
-/
def check_607306b04582_44 : Rule :=
  ⟨"地名标志设置单位未按规定设置、维修、更新地名标志的，", false, .department, "地名主管部门", .order, "责令限期改正"⟩
theorem rule_607306b04582_44 (e : Evidence) :
    review check_607306b04582_44 e = .matched ↔ confirmed check_607306b04582_44 e :=
  matched_iff check_607306b04582_44 e
example : tests check_607306b04582_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十五条（节选）　管辖权发生争议的，由市城市管理相关部门指定管辖。
明示承办与办理环节
-/
def check_d8a6dd6de064_65 : Rule :=
  ⟨"管辖权发生争议的，", false, .department, "市城市管理相关部门", .decision, "指定管辖"⟩
theorem rule_d8a6dd6de064_65 (e : Evidence) :
    review check_d8a6dd6de064_65 e = .matched ↔ confirmed check_d8a6dd6de064_65 e :=
  matched_iff check_d8a6dd6de064_65 e
example : tests check_d8a6dd6de064_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三十六条（节选）　本条例由南京市人民政府负责应用解释。
明示承办与办理环节
-/
def check_bb4c8abab332_36 : Rule :=
  ⟨"本条例", false, .government, "南京市人民政府", .operation, "负责应用解释"⟩
theorem rule_bb4c8abab332_36 (e : Evidence) :
    review check_bb4c8abab332_36 e = .matched ↔ confirmed check_bb4c8abab332_36 e :=
  matched_iff check_bb4c8abab332_36 e
example : tests check_bb4c8abab332_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第六十一条（节选）　违反本条例第四十九条规定，风景名胜区内的建（构）筑物及其附属设施所有权人、管理人或者使用人未按照风景名胜区容貌标准清洗、粉刷、修复临街建（构）筑物及其附属设施，影响风景名胜区景观的，由风景名胜区管理机构责令限期改正。
明示承办与办理环节
-/
def check_76c6519fcf02_61 : Rule :=
  ⟨"违反本条例第四十九条规定，风景名胜区内的建（构）筑物及其附属设施所有权人、管理人或者使用人未按照风景名胜区容貌标准清洗、粉刷、修复临街建（构）筑物及其附属设施，影响风景名胜区景观的，", false, .agency, "风景名胜区管理机构", .order, "责令限期改正"⟩
theorem rule_76c6519fcf02_61 (e : Evidence) :
    review check_76c6519fcf02_61 e = .matched ↔ confirmed check_76c6519fcf02_61 e :=
  matched_iff check_76c6519fcf02_61 e
example : tests check_76c6519fcf02_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第五十八条（节选）　旅游经营者违反本条例第二十五条规定，不诚信经营的，依法给予处理，并纳入旅游行业信用档案，由旅游行政主管部门依法向社会公布。
明示承办与办理环节
-/
def check_f4392cc579cb_58 : Rule :=
  ⟨"旅游经营者违反本条例第二十五条规定，不诚信经营的，依法给予处理，并纳入旅游行业信用档案，", false, .department, "旅游行政主管部门", .publication, "依法向社会公布"⟩
theorem rule_f4392cc579cb_58 (e : Evidence) :
    review check_f4392cc579cb_58 e = .matched ↔ confirmed check_f4392cc579cb_58 e :=
  matched_iff check_f4392cc579cb_58 e
example : tests check_f4392cc579cb_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十二条（节选）　对进入救助保护机构庇护的未成年人，由该机构承担临时监护责任，
明示承办与办理环节
-/
def check_5e2eff7eb2ce_12 : Rule :=
  ⟨"对进入救助保护机构庇护的未成年人，", false, .agency, "该机构", .operation, "承担临时监护责任"⟩
theorem rule_5e2eff7eb2ce_12 (e : Evidence) :
    review check_5e2eff7eb2ce_12 e = .matched ↔ confirmed check_5e2eff7eb2ce_12 e :=
  matched_iff check_5e2eff7eb2ce_12 e
example : tests check_5e2eff7eb2ce_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十九条（节选）　本条例第十一条、第十二条、第三十条规定事项，由市人民政府组织制定实施方案或者实施细则，
明示承办与办理环节
-/
def check_64ce80d6b047_39 : Rule :=
  ⟨"本条例第十一条、第十二条、第三十条规定事项，", false, .government, "市人民政府", .operation, "组织制定实施方案或者实施细则"⟩
theorem rule_64ce80d6b047_39 (e : Evidence) :
    review check_64ce80d6b047_39 e = .matched ↔ confirmed check_64ce80d6b047_39 e :=
  matched_iff check_64ce80d6b047_39 e
example : tests check_64ce80d6b047_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第五十一条（节选）　提供虚假知识产权材料骗取政府投资和资助项目资金的，由立项审批部门收回投资和资助资金。
明示承办与办理环节
-/
def check_719bc0378481_51 : Rule :=
  ⟨"提供虚假知识产权材料骗取政府投资和资助项目资金的，", false, .department, "立项审批部门", .response, "收回投资和资助资金"⟩
theorem rule_719bc0378481_51 (e : Evidence) :
    review check_719bc0378481_51 e = .matched ↔ confirmed check_719bc0378481_51 e :=
  matched_iff check_719bc0378481_51 e
example : tests check_719bc0378481_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十九条（节选）　将城市规划确定的科普设施用地擅自改作他用，或者将政府投资建设的科普场馆擅自改作他用的，由有关行政主管部门责令限期改正；
明示承办与办理环节
-/
def check_f49981c16bb1_39 : Rule :=
  ⟨"将城市规划确定的科普设施用地擅自改作他用，或者将政府投资建设的科普场馆擅自改作他用的，", false, .department, "有关行政主管部门", .order, "责令限期改正"⟩
theorem rule_f49981c16bb1_39 (e : Evidence) :
    review check_f49981c16bb1_39 e = .matched ↔ confirmed check_f49981c16bb1_39 e :=
  matched_iff check_f49981c16bb1_39 e
example : tests check_f49981c16bb1_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
