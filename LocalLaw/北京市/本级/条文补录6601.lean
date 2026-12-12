import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十九条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_0c0e9e376f6f_49 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_0c0e9e376f6f_49 (e : Evidence) :
    review check_0c0e9e376f6f_49 e = .found ↔ (e check_0c0e9e376f6f_49).applicable = .yes ∧
      (documented check_0c0e9e376f6f_49 e check_0c0e9e376f6f_49.first ∨ documented check_0c0e9e376f6f_49 e check_0c0e9e376f6f_49.second) :=
  found_iff check_0c0e9e376f6f_49 e
example : tests check_0c0e9e376f6f_49 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十一条（节选）　经三次常务委员会会议审议后再交付表决的法规案，常务委员会会议第一次审议，在全体会议上听取提案人的说明，由全体会议或者分组会议进行初步审议。
会议承办候选逐项核对
-/
def check_8d2ac0144783_41 : Rule :=
  ⟨"经三次常务委员会会议审议后再交付表决的法规案，常务委员会会议第一次审议，在全体会议上听取提案人的说明，", "全体会议", "分组会议", "进行初步审议"⟩
theorem rule_8d2ac0144783_41 (e : Evidence) :
    review check_8d2ac0144783_41 e = .found ↔ (e check_8d2ac0144783_41).applicable = .yes ∧
      (documented check_8d2ac0144783_41 e check_8d2ac0144783_41.first ∨ documented check_8d2ac0144783_41 e check_8d2ac0144783_41.second) :=
  found_iff check_8d2ac0144783_41 e
example : tests check_8d2ac0144783_41 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十二条（节选）　常务委员会会议第二次审议法规案，在全体会议上听取有关专门委员会关于法规草案修改情况的报告，由全体会议或者分组会议进行审议。
会议承办候选逐项核对
-/
def check_8d2ac0144783_42 : Rule :=
  ⟨"常务委员会会议第二次审议法规案，在全体会议上听取有关专门委员会关于法规草案修改情况的报告，", "全体会议", "分组会议", "进行审议"⟩
theorem rule_8d2ac0144783_42 (e : Evidence) :
    review check_8d2ac0144783_42 e = .found ↔ (e check_8d2ac0144783_42).applicable = .yes ∧
      (documented check_8d2ac0144783_42 e check_8d2ac0144783_42.first ∨ documented check_8d2ac0144783_42 e check_8d2ac0144783_42.second) :=
  found_iff check_8d2ac0144783_42 e
example : tests check_8d2ac0144783_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十七条（节选）　违反本条例第十九条第三款规定，向使用配套设施的学前教育机构收取国家和本市规定以外费用的，由教育行政部门或者有关主管部门责令退回所收费用，
机关承办候选逐项核对
-/
def check_6d5ae69b36cc_27 : Rule :=
  ⟨"违反本条例第十九条第三款规定，向使用配套设施的学前教育机构收取国家和本市规定以外费用的，", "教育行政部门", "有关主管部门", "责令退回所收费用"⟩
theorem rule_6d5ae69b36cc_27 (e : Evidence) :
    review check_6d5ae69b36cc_27 e = .found ↔ (e check_6d5ae69b36cc_27).applicable = .yes ∧
      (documented check_6d5ae69b36cc_27 e check_6d5ae69b36cc_27.first ∨ documented check_6d5ae69b36cc_27 e check_6d5ae69b36cc_27.second) :=
  found_iff check_6d5ae69b36cc_27 e
example : tests check_6d5ae69b36cc_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十四条（节选）　违反本办法第十五条第一款和第十六条第二款规定，对在录取学生、评审科研项目、派出学习深造、安排继续教育等方面，违反男女平等原则，侵害妇女文化教育权益的，由其所在单位或者上级机关责令改正，
机关承办候选逐项核对
-/
def check_608c67bfe4b5_44 : Rule :=
  ⟨"违反本办法第十五条第一款和第十六条第二款规定，对在录取学生、评审科研项目、派出学习深造、安排继续教育等方面，违反男女平等原则，侵害妇女文化教育权益的，", "其所在单位", "上级机关", "责令改正"⟩
theorem rule_608c67bfe4b5_44 (e : Evidence) :
    review check_608c67bfe4b5_44 e = .found ↔ (e check_608c67bfe4b5_44).applicable = .yes ∧
      (documented check_608c67bfe4b5_44 e check_608c67bfe4b5_44.first ∨ documented check_608c67bfe4b5_44 e check_608c67bfe4b5_44.second) :=
  found_iff check_608c67bfe4b5_44 e
example : tests check_608c67bfe4b5_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第八条（节选）　具体人数由村民会议或者村民代表会议决定。
会议承办候选逐项核对
-/
def check_7a1c3c943ebe_8 : Rule :=
  ⟨"具体人数", "村民会议", "村民代表会议", "决定"⟩
theorem rule_7a1c3c943ebe_8 (e : Evidence) :
    review check_7a1c3c943ebe_8 e = .found ↔ (e check_7a1c3c943ebe_8).applicable = .yes ∧
      (documented check_7a1c3c943ebe_8 e check_7a1c3c943ebe_8.first ∨ documented check_7a1c3c943ebe_8 e check_7a1c3c943ebe_8.second) :=
  found_iff check_7a1c3c943ebe_8 e
example : tests check_7a1c3c943ebe_8 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十六条（节选）　企业违反本办法第九条规定，未对本单位职工和准备录用人员实施职业教育的，由政府主管部门或者行业组织责令改正；
机关承办候选逐项核对
-/
def check_27499f068498_26 : Rule :=
  ⟨"企业违反本办法第九条规定，未对本单位职工和准备录用人员实施职业教育的，", "政府主管部门", "行业组织", "责令改正"⟩
theorem rule_27499f068498_26 (e : Evidence) :
    review check_27499f068498_26 e = .found ↔ (e check_27499f068498_26).applicable = .yes ∧
      (documented check_27499f068498_26 e check_27499f068498_26.first ∨ documented check_27499f068498_26 e check_27499f068498_26.second) :=
  found_iff check_27499f068498_26 e
example : tests check_27499f068498_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十七条（节选）　违反本办法第十条规定，擅自设立职业学校和职业培训机构的，由教育行政部门或者劳动行政部门予以撤销；
机关承办候选逐项核对
-/
def check_27499f068498_27 : Rule :=
  ⟨"违反本办法第十条规定，擅自设立职业学校和职业培训机构的，", "教育行政部门", "劳动行政部门", "予以撤销"⟩
theorem rule_27499f068498_27 (e : Evidence) :
    review check_27499f068498_27 e = .found ↔ (e check_27499f068498_27).applicable = .yes ∧
      (documented check_27499f068498_27 e check_27499f068498_27.first ∨ documented check_27499f068498_27 e check_27499f068498_27.second) :=
  found_iff check_27499f068498_27 e
example : tests check_27499f068498_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第五十二条（节选）　违反本条例第二十七条第二款规定，公交候车亭户外广告设施不符合公交候车亭户外广告设施设置方案的，由街道办事处或者乡镇人民政府责令限期改正；
机关承办候选逐项核对
-/
def check_a7be32fafc73_52 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，公交候车亭户外广告设施不符合公交候车亭户外广告设施设置方案的，", "街道办事处", "乡镇人民政府", "责令限期改正"⟩
theorem rule_a7be32fafc73_52 (e : Evidence) :
    review check_a7be32fafc73_52 e = .found ↔ (e check_a7be32fafc73_52).applicable = .yes ∧
      (documented check_a7be32fafc73_52 e check_a7be32fafc73_52.first ∨ documented check_a7be32fafc73_52 e check_a7be32fafc73_52.second) :=
  found_iff check_a7be32fafc73_52 e
example : tests check_a7be32fafc73_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三十条（节选）　违反本条例第十四条的规定，殡仪服务人员不按规定履行服务职责以及利用工作之便牟取私利、索要或者收受财物，刁难死者家属的，由所在单位或者其上级主管部门责令改正，
机关承办候选逐项核对
-/
def check_fcc798a40ffb_30 : Rule :=
  ⟨"违反本条例第十四条的规定，殡仪服务人员不按规定履行服务职责以及利用工作之便牟取私利、索要或者收受财物，刁难死者家属的，", "所在单位", "其上级主管部门", "责令改正"⟩
theorem rule_fcc798a40ffb_30 (e : Evidence) :
    review check_fcc798a40ffb_30 e = .found ↔ (e check_fcc798a40ffb_30).applicable = .yes ∧
      (documented check_fcc798a40ffb_30 e check_fcc798a40ffb_30.first ∨ documented check_fcc798a40ffb_30 e check_fcc798a40ffb_30.second) :=
  found_iff check_fcc798a40ffb_30 e
example : tests check_fcc798a40ffb_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
