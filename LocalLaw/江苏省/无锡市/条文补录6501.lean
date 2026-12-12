import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第九条（节选）　行业协会有法律、法规规定应当撤销登记情形的，由登记机关依法撤销登记。
明示承办与办理环节
-/
def check_67a330f6da48_9 : Rule :=
  ⟨"行业协会有法律、法规规定应当撤销登记情形的，", false, .body, "登记机关", .response, "依法撤销登记"⟩
theorem rule_67a330f6da48_9 (e : Evidence) :
    review check_67a330f6da48_9 e = .matched ↔ confirmed check_67a330f6da48_9 e :=
  matched_iff check_67a330f6da48_9 e
example : tests check_67a330f6da48_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十五条（节选）　乘客、用户投诉出租汽车驾驶员多收费经查证属实的，由运输管理机构责令出租汽车驾驶员向乘客、用户退回多收款额。
明示承办与办理环节
-/
def check_75b813b18933_35 : Rule :=
  ⟨"乘客、用户投诉出租汽车驾驶员多收费经查证属实的，", false, .agency, "运输管理机构", .order, "责令出租汽车驾驶员向乘客、用户退回多收款额"⟩
theorem rule_75b813b18933_35 (e : Evidence) :
    review check_75b813b18933_35 e = .matched ↔ confirmed check_75b813b18933_35 e :=
  matched_iff check_75b813b18933_35 e
example : tests check_75b813b18933_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十一条（节选）　一般专项规划的评估报告由规划编制部门报送同级发展改革部门。
明示承办与办理环节
-/
def check_f20523b276f8_31 : Rule :=
  ⟨"一般专项规划的评估报告", false, .department, "规划编制部门", .submission, "报送同级发展改革部门"⟩
theorem rule_f20523b276f8_31 (e : Evidence) :
    review check_f20523b276f8_31 e = .matched ↔ confirmed check_f20523b276f8_31 e :=
  matched_iff check_f20523b276f8_31 e
example : tests check_f20523b276f8_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十三条（节选）　发展规划调整修订方案由人民政府提请本级人民代表大会常务委员会审查批准，
明示承办与办理环节
-/
def check_f20523b276f8_33 : Rule :=
  ⟨"发展规划调整修订方案", false, .government, "人民政府", .submission, "提请本级人民代表大会常务委员会审查批准"⟩
theorem rule_f20523b276f8_33 (e : Evidence) :
    review check_f20523b276f8_33 e = .matched ↔ confirmed check_f20523b276f8_33 e :=
  matched_iff check_f20523b276f8_33 e
example : tests check_f20523b276f8_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十七条（节选）　具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名、更名，应当根据情况征求所在地相关县级以上人民政府的意见，由有关主管部门批准。
明示承办与办理环节
-/
def check_38bfce2b8504_17 : Rule :=
  ⟨"具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名、更名，应当根据情况征求所在地相关县级以上人民政府的意见，", false, .department, "有关主管部门", .approval, "批准"⟩
theorem rule_38bfce2b8504_17 (e : Evidence) :
    review check_38bfce2b8504_17 e = .matched ↔ confirmed check_38bfce2b8504_17 e :=
  matched_iff check_38bfce2b8504_17 e
example : tests check_38bfce2b8504_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十条（节选）　市政设施名称，由建设单位提出申请，
明示承办与办理环节
-/
def check_38bfce2b8504_20 : Rule :=
  ⟨"市政设施名称，", false, .unit, "建设单位", .drafting, "提出申请"⟩
theorem rule_38bfce2b8504_20 (e : Evidence) :
    review check_38bfce2b8504_20 e = .matched ↔ confirmed check_38bfce2b8504_20 e :=
  matched_iff check_38bfce2b8504_20 e
example : tests check_38bfce2b8504_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十八条（节选）　举办全市性的重大活动以及应对严重自然灾害、处置重大突发事件等成立临时工作机构的，由档案行政管理部门负责其全过程的建档、归档工作。
明示承办与办理环节
-/
def check_494774c1e335_18 : Rule :=
  ⟨"举办全市性的重大活动以及应对严重自然灾害、处置重大突发事件等成立临时工作机构的，", false, .department, "档案行政管理部门", .operation, "负责其全过程的建档、归档工作"⟩
theorem rule_494774c1e335_18 (e : Evidence) :
    review check_494774c1e335_18 e = .matched ↔ confirmed check_494774c1e335_18 e :=
  matched_iff check_494774c1e335_18 e
example : tests check_494774c1e335_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第六十条（节选）　违反本条例规定，用人单位未针对作业场所和工作岗位存在的安全风险履行告知义务，或者未按照规定采取防护措施、提供防护设施和防护用品的，由行业主管部门责令改正，
明示承办与办理环节
-/
def check_cd04728146cd_60 : Rule :=
  ⟨"违反本条例规定，用人单位未针对作业场所和工作岗位存在的安全风险履行告知义务，或者未按照规定采取防护措施、提供防护设施和防护用品的，", false, .department, "行业主管部门", .order, "责令改正"⟩
theorem rule_cd04728146cd_60 (e : Evidence) :
    review check_cd04728146cd_60 e = .matched ↔ confirmed check_cd04728146cd_60 e :=
  matched_iff check_cd04728146cd_60 e
example : tests check_cd04728146cd_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第二条（节选）　蠡湖景区的范围按照国务院批准的太湖风景名胜区总体规划确定的以蠡湖水域为主体的蠡湖景区界线划定，由市人民政府予以公布。
明示承办与办理环节
-/
def check_1c39d13e45bf_2 : Rule :=
  ⟨"蠡湖景区的范围按照国务院批准的太湖风景名胜区总体规划确定的以蠡湖水域为主体的蠡湖景区界线划定，", false, .government, "市人民政府", .publication, "予以公布"⟩
theorem rule_1c39d13e45bf_2 (e : Evidence) :
    review check_1c39d13e45bf_2 e = .matched ↔ confirmed check_1c39d13e45bf_2 e :=
  matched_iff check_1c39d13e45bf_2 e
example : tests check_1c39d13e45bf_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十六条（节选）　违反本条例规定，不履行预防职务犯罪职责的，由有关主管部门责令整改或者通报批评；
明示承办与办理环节
-/
def check_5aa3f0165e47_26 : Rule :=
  ⟨"违反本条例规定，不履行预防职务犯罪职责的，", false, .department, "有关主管部门", .order, "责令整改或者通报批评"⟩
theorem rule_5aa3f0165e47_26 (e : Evidence) :
    review check_5aa3f0165e47_26 e = .matched ↔ confirmed check_5aa3f0165e47_26 e :=
  matched_iff check_5aa3f0165e47_26 e
example : tests check_5aa3f0165e47_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
