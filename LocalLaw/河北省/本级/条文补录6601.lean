import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第五十条（节选）　代表资格终止的，由本级人民代表大会常务委员会或者乡镇的人民代表大会予以公告。
机关承办候选逐项核对
-/
def check_ba99343dfed8_50 : Rule :=
  ⟨"代表资格终止的，", "本级人民代表大会常务委员会", "乡镇的人民代表大会", "予以公告"⟩
theorem rule_ba99343dfed8_50 (e : Evidence) :
    review check_ba99343dfed8_50 e = .found ↔ (e check_ba99343dfed8_50).applicable = .yes ∧
      (documented check_ba99343dfed8_50 e check_ba99343dfed8_50.first ∨ documented check_ba99343dfed8_50 e check_ba99343dfed8_50.second) :=
  found_iff check_ba99343dfed8_50 e
example : tests check_ba99343dfed8_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十四条（节选）　常务委员会年度执法检查计划的制定，由人民代表大会各专门委员会或者常务委员会工作机构提出建议，
机关承办候选逐项核对
-/
def check_8d5e0ad5b425_34 : Rule :=
  ⟨"常务委员会年度执法检查计划的制定，", "人民代表大会各专门委员会", "常务委员会工作机构", "提出建议"⟩
theorem rule_8d5e0ad5b425_34 (e : Evidence) :
    review check_8d5e0ad5b425_34 e = .found ↔ (e check_8d5e0ad5b425_34).applicable = .yes ∧
      (documented check_8d5e0ad5b425_34 e check_8d5e0ad5b425_34.first ∨ documented check_8d5e0ad5b425_34 e check_8d5e0ad5b425_34.second) :=
  found_iff check_8d5e0ad5b425_34 e
example : tests check_8d5e0ad5b425_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十四条（节选）　违反本办法第十一条规定的，由语言文字工作主管部门或者有关行政管理部门责令限期改正；
机关承办候选逐项核对
-/
def check_e8c2bda906c2_24 : Rule :=
  ⟨"违反本办法第十一条规定的，", "语言文字工作主管部门", "有关行政管理部门", "责令限期改正"⟩
theorem rule_e8c2bda906c2_24 (e : Evidence) :
    review check_e8c2bda906c2_24 e = .found ↔ (e check_e8c2bda906c2_24).applicable = .yes ∧
      (documented check_e8c2bda906c2_24 e check_e8c2bda906c2_24.first ∨ documented check_e8c2bda906c2_24 e check_e8c2bda906c2_24.second) :=
  found_iff check_e8c2bda906c2_24 e
example : tests check_e8c2bda906c2_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十二条（节选）　违反本条例第四十七条规定，由其上级建设行政主管部门或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_71241f330ea1_62 : Rule :=
  ⟨"违反本条例第四十七条规定，", "其上级建设行政主管部门", "监察机关", "责令改正"⟩
theorem rule_71241f330ea1_62 (e : Evidence) :
    review check_71241f330ea1_62 e = .found ↔ (e check_71241f330ea1_62).applicable = .yes ∧
      (documented check_71241f330ea1_62 e check_71241f330ea1_62.first ∨ documented check_71241f330ea1_62 e check_71241f330ea1_62.second) :=
  found_iff check_71241f330ea1_62 e
example : tests check_71241f330ea1_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十四条（节选）　违反本条例第十一条第二款和第三款、第十二条、第十五条规定的，由县级以上新闻出版行政管理部门或者广播电视行政管理部门责令改正，
机关承办候选逐项核对
-/
def check_8a75f6250797_34 : Rule :=
  ⟨"违反本条例第十一条第二款和第三款、第十二条、第十五条规定的，", "县级以上新闻出版行政管理部门", "广播电视行政管理部门", "责令改正"⟩
theorem rule_8a75f6250797_34 (e : Evidence) :
    review check_8a75f6250797_34 e = .found ↔ (e check_8a75f6250797_34).applicable = .yes ∧
      (documented check_8a75f6250797_34 e check_8a75f6250797_34.first ∨ documented check_8a75f6250797_34 e check_8a75f6250797_34.second) :=
  found_iff check_8a75f6250797_34 e
example : tests check_8a75f6250797_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二条（节选）　具体人数由村民会议或者村民代表会议提出意见，
会议承办候选逐项核对
-/
def check_861609c9625e_2 : Rule :=
  ⟨"具体人数", "村民会议", "村民代表会议", "提出意见"⟩
theorem rule_861609c9625e_2 (e : Evidence) :
    review check_861609c9625e_2 e = .found ↔ (e check_861609c9625e_2).applicable = .yes ∧
      (documented check_861609c9625e_2 e check_861609c9625e_2.first ∨ documented check_861609c9625e_2 e check_861609c9625e_2.second) :=
  found_iff check_861609c9625e_2 e
example : tests check_861609c9625e_2 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十三条（节选）　违反本办法，指定、委派或者撤换村民委员会成员的，由行为人的所在单位或者上级机关予以纠正，
机关承办候选逐项核对
-/
def check_861609c9625e_43 : Rule :=
  ⟨"违反本办法，指定、委派或者撤换村民委员会成员的，", "行为人的所在单位", "上级机关", "予以纠正"⟩
theorem rule_861609c9625e_43 (e : Evidence) :
    review check_861609c9625e_43 e = .found ↔ (e check_861609c9625e_43).applicable = .yes ∧
      (documented check_861609c9625e_43 e check_861609c9625e_43.first ∨ documented check_861609c9625e_43 e check_861609c9625e_43.second) :=
  found_iff check_861609c9625e_43 e
example : tests check_861609c9625e_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十五条（节选）　违反本条例第三十六条第一款规定的，由乡级人民政府或者村民委员会责令纠正。
机关承办候选逐项核对
-/
def check_b963c3a0416f_45 : Rule :=
  ⟨"违反本条例第三十六条第一款规定的，", "乡级人民政府", "村民委员会", "责令纠正"⟩
theorem rule_b963c3a0416f_45 (e : Evidence) :
    review check_b963c3a0416f_45 e = .found ↔ (e check_b963c3a0416f_45).applicable = .yes ∧
      (documented check_b963c3a0416f_45 e check_b963c3a0416f_45.first ∨ documented check_b963c3a0416f_45 e check_b963c3a0416f_45.second) :=
  found_iff check_b963c3a0416f_45 e
example : tests check_b963c3a0416f_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十条（节选）　对无法收回的欠款，由村集体经济组织或者村民委员会提出处理意见，
机关承办候选逐项核对
-/
def check_59bcded3f42a_20 : Rule :=
  ⟨"对无法收回的欠款，", "村集体经济组织", "村民委员会", "提出处理意见"⟩
theorem rule_59bcded3f42a_20 (e : Evidence) :
    review check_59bcded3f42a_20 e = .found ↔ (e check_59bcded3f42a_20).applicable = .yes ∧
      (documented check_59bcded3f42a_20 e check_59bcded3f42a_20.first ∨ documented check_59bcded3f42a_20 e check_59bcded3f42a_20.second) :=
  found_iff check_59bcded3f42a_20 e
example : tests check_59bcded3f42a_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第七条（节选）　在工程管理、节约用水、开发利用水资源、保护工程设施和人民生命财产安全等方面做出显著成绩的单位和个人，由县级以上人民政府或者水行政主管部门给予表彰和奖励。
机关承办候选逐项核对
-/
def check_7c2b09fcee1e_7 : Rule :=
  ⟨"在工程管理、节约用水、开发利用水资源、保护工程设施和人民生命财产安全等方面做出显著成绩的单位和个人，", "县级以上人民政府", "水行政主管部门", "给予表彰和奖励"⟩
theorem rule_7c2b09fcee1e_7 (e : Evidence) :
    review check_7c2b09fcee1e_7 e = .found ↔ (e check_7c2b09fcee1e_7).applicable = .yes ∧
      (documented check_7c2b09fcee1e_7 e check_7c2b09fcee1e_7.first ∨ documented check_7c2b09fcee1e_7 e check_7c2b09fcee1e_7.second) :=
  found_iff check_7c2b09fcee1e_7 e
example : tests check_7c2b09fcee1e_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第三十一条（节选）　财政部门向行政机关返还或者变相返还实施行政许可收取的费用的，由其上级行政机关或者行政监察机关责令改正，
机关承办候选逐项核对
-/
def check_2575c7f92102_31 : Rule :=
  ⟨"财政部门向行政机关返还或者变相返还实施行政许可收取的费用的，", "其上级行政机关", "行政监察机关", "责令改正"⟩
theorem rule_2575c7f92102_31 (e : Evidence) :
    review check_2575c7f92102_31 e = .found ↔ (e check_2575c7f92102_31).applicable = .yes ∧
      (documented check_2575c7f92102_31 e check_2575c7f92102_31.first ∨ documented check_2575c7f92102_31 e check_2575c7f92102_31.second) :=
  found_iff check_2575c7f92102_31 e
example : tests check_2575c7f92102_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第三十二条（节选）　县级以上人民政府负责行政许可监督的机关，不依法履行监督职责或者监督不力，造成严重后果的，由其上级行政机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_2575c7f92102_32 : Rule :=
  ⟨"县级以上人民政府负责行政许可监督的机关，不依法履行监督职责或者监督不力，造成严重后果的，", "其上级行政机关", "监察机关", "责令改正"⟩
theorem rule_2575c7f92102_32 (e : Evidence) :
    review check_2575c7f92102_32 e = .found ↔ (e check_2575c7f92102_32).applicable = .yes ∧
      (documented check_2575c7f92102_32 e check_2575c7f92102_32.first ∨ documented check_2575c7f92102_32 e check_2575c7f92102_32.second) :=
  found_iff check_2575c7f92102_32 e
example : tests check_2575c7f92102_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
