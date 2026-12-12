import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第三十三条（节选）　违反本规定第十二条，流域内市、县、自治县所辖河流水质达不到水质控制目标的，由省人民政府责令限期达标；
明示承办与办理环节
-/
def check_d858a1088755_33 : Rule :=
  ⟨"违反本规定第十二条，流域内市、县、自治县所辖河流水质达不到水质控制目标的，", false, .government, "省人民政府", .order, "责令限期达标"⟩
theorem rule_d858a1088755_33 (e : Evidence) :
    review check_d858a1088755_33 e = .matched ↔ confirmed check_d858a1088755_33 e :=
  matched_iff check_d858a1088755_33 e
example : tests check_d858a1088755_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第三十七条（节选）　情节严重的，由有关机关责令其辞去领导职务或者依法免去其领导职务。
明示承办与办理环节
-/
def check_d858a1088755_37 : Rule :=
  ⟨"情节严重的，", false, .body, "有关机关", .order, "责令其辞去领导职务或者依法免去其领导职务"⟩
theorem rule_d858a1088755_37 (e : Evidence) :
    review check_d858a1088755_37 e = .matched ↔ confirmed check_d858a1088755_37 e :=
  matched_iff check_d858a1088755_37 e
example : tests check_d858a1088755_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十二条（节选）　乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，由上一次乡镇人民代表大会主席团召集。
明示承办与办理环节
-/
def check_3763467d367c_12 : Rule :=
  ⟨"乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，", false, .presidium, "上一次乡镇人民代表大会主席团", .operation, "召集"⟩
theorem rule_3763467d367c_12 (e : Evidence) :
    review check_3763467d367c_12 e = .matched ↔ confirmed check_3763467d367c_12 e :=
  matched_iff check_3763467d367c_12 e
example : tests check_3763467d367c_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十四条（节选）　代表资格审查委员会的组成人员在任期内需要调整的，由主席团提请大会通过。
明示承办与办理环节
-/
def check_3763467d367c_34 : Rule :=
  ⟨"代表资格审查委员会的组成人员在任期内需要调整的，", false, .presidium, "主席团", .submission, "提请大会通过"⟩
theorem rule_3763467d367c_34 (e : Evidence) :
    review check_3763467d367c_34 e = .matched ↔ confirmed check_3763467d367c_34 e :=
  matched_iff check_3763467d367c_34 e
example : tests check_3763467d367c_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第三十二条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_817c99c75cae_32 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_817c99c75cae_32 (e : Evidence) :
    review check_817c99c75cae_32 e = .matched ↔ confirmed check_817c99c75cae_32 e :=
  matched_iff check_817c99c75cae_32 e
example : tests check_817c99c75cae_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第七条（节选）　常委会组成人员每次出席会议情况，由常委会办公厅印发常委会组成人员；
明示承办与办理环节
-/
def check_b046d4df3410_7 : Rule :=
  ⟨"常委会组成人员每次出席会议情况，", false, .office, "常委会办公厅", .publication, "印发常委会组成人员"⟩
theorem rule_b046d4df3410_7 (e : Evidence) :
    review check_b046d4df3410_7 e = .matched ↔ confirmed check_b046d4df3410_7 e :=
  matched_iff check_b046d4df3410_7 e
example : tests check_b046d4df3410_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五条（节选）　省人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_0b5ffb63b6d9_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_0b5ffb63b6d9_5 (e : Evidence) :
    review check_0b5ffb63b6d9_5 e = .matched ↔ confirmed check_0b5ffb63b6d9_5 e :=
  matched_iff check_0b5ffb63b6d9_5 e
example : tests check_0b5ffb63b6d9_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十一条（节选）　省人民代表大会每年举行会议的时候，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，由会议作出相应的决议。
明示承办与办理环节
-/
def check_0b5ffb63b6d9_31 : Rule :=
  ⟨"省人民代表大会每年举行会议的时候，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，", false, .meeting, "会议", .decision, "作出相应的决议"⟩
theorem rule_0b5ffb63b6d9_31 (e : Evidence) :
    review check_0b5ffb63b6d9_31 e = .matched ↔ confirmed check_0b5ffb63b6d9_31 e :=
  matched_iff check_0b5ffb63b6d9_31 e
example : tests check_0b5ffb63b6d9_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十八条（节选）　选举结果由会议主持人当场宣布，
明示承办与办理环节
-/
def check_0b5ffb63b6d9_38 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_0b5ffb63b6d9_38 (e : Evidence) :
    review check_0b5ffb63b6d9_38 e = .matched ↔ confirmed check_0b5ffb63b6d9_38 e :=
  matched_iff check_0b5ffb63b6d9_38 e
example : tests check_0b5ffb63b6d9_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十五条（节选）　常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_0b5ffb63b6d9_45 : Rule :=
  ⟨"常务委员会组成人员、专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_0b5ffb63b6d9_45 (e : Evidence) :
    review check_0b5ffb63b6d9_45 e = .matched ↔ confirmed check_0b5ffb63b6d9_45 e :=
  matched_iff check_0b5ffb63b6d9_45 e
example : tests check_0b5ffb63b6d9_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第六十四条（节选）　本规则在省人民代表大会会议期间，由主席团负责解释；
明示承办与办理环节
-/
def check_0b5ffb63b6d9_64 : Rule :=
  ⟨"本规则在省人民代表大会会议期间，", false, .presidium, "主席团", .response, "负责解释"⟩
theorem rule_0b5ffb63b6d9_64 (e : Evidence) :
    review check_0b5ffb63b6d9_64 e = .matched ↔ confirmed check_0b5ffb63b6d9_64 e :=
  matched_iff check_0b5ffb63b6d9_64 e
example : tests check_0b5ffb63b6d9_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十三条（节选）　政府有关部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，由有关机关依法处理。
明示承办与办理环节
-/
def check_3d9a3046d31d_43 : Rule :=
  ⟨"政府有关部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，", false, .body, "有关机关", .response, "依法处理"⟩
theorem rule_3d9a3046d31d_43 (e : Evidence) :
    review check_3d9a3046d31d_43 e = .matched ↔ confirmed check_3d9a3046d31d_43 e :=
  matched_iff check_3d9a3046d31d_43 e
example : tests check_3d9a3046d31d_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十条（节选）　经批准的公路规划需要修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_d41770e9370c_10 : Rule :=
  ⟨"经批准的公路规划需要修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_d41770e9370c_10 (e : Evidence) :
    review check_d41770e9370c_10 e = .matched ↔ confirmed check_d41770e9370c_10 e :=
  matched_iff check_d41770e9370c_10 e
example : tests check_d41770e9370c_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第五十五条（节选）　本条例具体应用的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_d41770e9370c_55 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_d41770e9370c_55 (e : Evidence) :
    review check_d41770e9370c_55 e = .matched ↔ confirmed check_d41770e9370c_55 e :=
  matched_iff check_d41770e9370c_55 e
example : tests check_d41770e9370c_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四十四条（节选）　本条例的具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_0d894aa28dd8_44 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_0d894aa28dd8_44 (e : Evidence) :
    review check_0d894aa28dd8_44 e = .matched ↔ confirmed check_0d894aa28dd8_44 e :=
  matched_iff check_0d894aa28dd8_44 e
example : tests check_0d894aa28dd8_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二十六条（节选）　职业介绍机构向劳动者收取押金或者在职业中介服务不成功后未向劳动者退还所收取的中介服务费的，由劳动保障行政部门责令限期退还劳动者本人，
明示承办与办理环节
-/
def check_5222498be841_26 : Rule :=
  ⟨"职业介绍机构向劳动者收取押金或者在职业中介服务不成功后未向劳动者退还所收取的中介服务费的，", false, .department, "劳动保障行政部门", .order, "责令限期退还劳动者本人"⟩
theorem rule_5222498be841_26 (e : Evidence) :
    review check_5222498be841_26 e = .matched ↔ confirmed check_5222498be841_26 e :=
  matched_iff check_5222498be841_26 e
example : tests check_5222498be841_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十四条（节选）　强迫华侨捐赠或者向华侨摊派的，由县级以上人民政府有关部门责令退还，
明示承办与办理环节
-/
def check_cd9f468901c0_24 : Rule :=
  ⟨"强迫华侨捐赠或者向华侨摊派的，", false, .department, "县级以上人民政府有关部门", .order, "责令退还"⟩
theorem rule_cd9f468901c0_24 (e : Evidence) :
    review check_cd9f468901c0_24 e = .matched ↔ confirmed check_cd9f468901c0_24 e :=
  matched_iff check_cd9f468901c0_24 e
example : tests check_cd9f468901c0_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十五条（节选）　以捐赠名义从事营利活动的，由县级以上人民政府有关部门责令停止，
明示承办与办理环节
-/
def check_cd9f468901c0_25 : Rule :=
  ⟨"以捐赠名义从事营利活动的，", false, .department, "县级以上人民政府有关部门", .order, "责令停止"⟩
theorem rule_cd9f468901c0_25 (e : Evidence) :
    review check_cd9f468901c0_25 e = .matched ↔ confirmed check_cd9f468901c0_25 e :=
  matched_iff check_cd9f468901c0_25 e
example : tests check_cd9f468901c0_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第二十二条（节选）　本条例具体应用的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_40bead4a1e9c_22 : Rule :=
  ⟨"本条例具体应用的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_40bead4a1e9c_22 (e : Evidence) :
    review check_40bead4a1e9c_22 e = .matched ↔ confirmed check_40bead4a1e9c_22 e :=
  matched_iff check_40bead4a1e9c_22 e
example : tests check_40bead4a1e9c_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三条（节选）　土地所有权和使用权由县级以上人民政府确定，
明示承办与办理环节
-/
def check_21ef2179a007_3 : Rule :=
  ⟨"土地所有权和使用权", false, .government, "县级以上人民政府", .decision, "确定"⟩
theorem rule_21ef2179a007_3 (e : Evidence) :
    review check_21ef2179a007_3 e = .matched ↔ confirmed check_21ef2179a007_3 e :=
  matched_iff check_21ef2179a007_3 e
example : tests check_21ef2179a007_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十四条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_21ef2179a007_54 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_21ef2179a007_54 (e : Evidence) :
    review check_21ef2179a007_54 e = .matched ↔ confirmed check_21ef2179a007_54 e :=
  matched_iff check_21ef2179a007_54 e
example : tests check_21ef2179a007_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十四条（节选）　跨行政区域的，由共同的上一级城乡容貌和环境卫生行政主管部门确定，
明示承办与办理环节
-/
def check_062b51c15ee9_54 : Rule :=
  ⟨"跨行政区域的，", false, .department, "共同的上一级城乡容貌和环境卫生行政主管部门", .decision, "确定"⟩
theorem rule_062b51c15ee9_54 (e : Evidence) :
    review check_062b51c15ee9_54 e = .matched ↔ confirmed check_062b51c15ee9_54 e :=
  matched_iff check_062b51c15ee9_54 e
example : tests check_062b51c15ee9_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第六十一条（节选）　本条例具体应用问题由省人民政府解释。
明示承办与办理环节
-/
def check_062b51c15ee9_61 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_062b51c15ee9_61 (e : Evidence) :
    review check_062b51c15ee9_61 e = .matched ↔ confirmed check_062b51c15ee9_61 e :=
  matched_iff check_062b51c15ee9_61 e
example : tests check_062b51c15ee9_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十二条（节选）　专用道路、小区等地方的照明设施，由产权单位负责养护和管理，
明示承办与办理环节
-/
def check_814bb514de71_42 : Rule :=
  ⟨"专用道路、小区等地方的照明设施，", false, .unit, "产权单位", .operation, "负责养护和管理"⟩
theorem rule_814bb514de71_42 (e : Evidence) :
    review check_814bb514de71_42 e = .matched ↔ confirmed check_814bb514de71_42 e :=
  matched_iff check_814bb514de71_42 e
example : tests check_814bb514de71_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十四条（节选）　任何单位和个人进行可能触及、迁移、拆除城市道路照明设施或者影响其安全运行的地上、地下施工时，应当经市政设施行政主管部门审核同意后，由城市道路照明设施管理机构负责其迁移或拆除工作，
明示承办与办理环节
-/
def check_814bb514de71_44 : Rule :=
  ⟨"任何单位和个人进行可能触及、迁移、拆除城市道路照明设施或者影响其安全运行的地上、地下施工时，应当经市政设施行政主管部门审核同意后，", false, .agency, "城市道路照明设施管理机构", .operation, "负责其迁移或拆除工作"⟩
theorem rule_814bb514de71_44 (e : Evidence) :
    review check_814bb514de71_44 e = .matched ↔ confirmed check_814bb514de71_44 e :=
  matched_iff check_814bb514de71_44 e
example : tests check_814bb514de71_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十四条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_814bb514de71_54 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_814bb514de71_54 (e : Evidence) :
    review check_814bb514de71_54 e = .matched ↔ confirmed check_814bb514de71_54 e :=
  matched_iff check_814bb514de71_54 e
example : tests check_814bb514de71_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十六条（节选）　本条例具体应用的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_42f4603e0bfc_56 : Rule :=
  ⟨"本条例具体应用的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_42f4603e0bfc_56 (e : Evidence) :
    review check_42f4603e0bfc_56 e = .matched ↔ confirmed check_42f4603e0bfc_56 e :=
  matched_iff check_42f4603e0bfc_56 e
example : tests check_42f4603e0bfc_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第三十一条（节选）　本条例具体应用的问题由省人民政府解释。
明示承办与办理环节
-/
def check_5be887f8ce9a_31 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_5be887f8ce9a_31 (e : Evidence) :
    review check_5be887f8ce9a_31 e = .matched ↔ confirmed check_5be887f8ce9a_31 e :=
  matched_iff check_5be887f8ce9a_31 e
example : tests check_5be887f8ce9a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第三十条（节选）　本条例具体应用中的问题，由省人民政府解释。
明示承办与办理环节
-/
def check_fb8c9920aa3f_30 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_fb8c9920aa3f_30 (e : Evidence) :
    review check_fb8c9920aa3f_30 e = .matched ↔ confirmed check_fb8c9920aa3f_30 e :=
  matched_iff check_fb8c9920aa3f_30 e
example : tests check_fb8c9920aa3f_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十九条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_aeadc4615c3a_49 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_aeadc4615c3a_49 (e : Evidence) :
    review check_aeadc4615c3a_49 e = .matched ↔ confirmed check_aeadc4615c3a_49 e :=
  matched_iff check_aeadc4615c3a_49 e
example : tests check_aeadc4615c3a_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十七条（节选）　违反本条例第四十三条第一款规定，向当事人收取费用的，由有关部门责令退还，
明示承办与办理环节
-/
def check_efdd6ec6e3bf_47 : Rule :=
  ⟨"违反本条例第四十三条第一款规定，向当事人收取费用的，", false, .department, "有关部门", .order, "责令退还"⟩
theorem rule_efdd6ec6e3bf_47 (e : Evidence) :
    review check_efdd6ec6e3bf_47 e = .matched ↔ confirmed check_efdd6ec6e3bf_47 e :=
  matched_iff check_efdd6ec6e3bf_47 e
example : tests check_efdd6ec6e3bf_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第三十六条（节选）　本办法具体应用的问题由省人民政府解释。
明示承办与办理环节
-/
def check_a51a2802384c_36 : Rule :=
  ⟨"本办法具体应用的问题", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_a51a2802384c_36 (e : Evidence) :
    review check_a51a2802384c_36 e = .matched ↔ confirmed check_a51a2802384c_36 e :=
  matched_iff check_a51a2802384c_36 e
example : tests check_a51a2802384c_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第七条（节选）　具体办法由省人民政府另行规定。
明示承办与办理环节
-/
def check_12f4262db827_7 : Rule :=
  ⟨"具体办法", false, .government, "省人民政府", .decision, "另行规定"⟩
theorem rule_12f4262db827_7 (e : Evidence) :
    review check_12f4262db827_7 e = .matched ↔ confirmed check_12f4262db827_7 e :=
  matched_iff check_12f4262db827_7 e
example : tests check_12f4262db827_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第四十三条（节选）　本办法具体应用的问题由省人民政府解释。
明示承办与办理环节
-/
def check_12f4262db827_43 : Rule :=
  ⟨"本办法具体应用的问题", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_12f4262db827_43 (e : Evidence) :
    review check_12f4262db827_43 e = .matched ↔ confirmed check_12f4262db827_43 e :=
  matched_iff check_12f4262db827_43 e
example : tests check_12f4262db827_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十四条（节选）　质询案由主任会议决定受质询机关向人大常委会全体会议、主任会议或者有关专门委员会会议作口头答复或者书面答复。
明示承办与办理环节
-/
def check_2bb9efee1002_34 : Rule :=
  ⟨"质询案", false, .meeting, "主任会议", .decision, "决定受质询机关向人大常委会全体会议、主任会议或者有关专门委员会会议作口头答复或者书面答复"⟩
theorem rule_2bb9efee1002_34 (e : Evidence) :
    review check_2bb9efee1002_34 e = .matched ↔ confirmed check_2bb9efee1002_34 e :=
  matched_iff check_2bb9efee1002_34 e
example : tests check_2bb9efee1002_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十七条（节选）　审议意见的研究处理情况报告及有关专门委员会或者人大常委会有关工作机构的审查意见，经主任会议讨论同意后，一并印发人大常委会组成人员，或者经主任会议决定向人大常委会会议报告，由人大常委会会议审议。
明示承办与办理环节
-/
def check_2bb9efee1002_47 : Rule :=
  ⟨"审议意见的研究处理情况报告及有关专门委员会或者人大常委会有关工作机构的审查意见，经主任会议讨论同意后，一并印发人大常委会组成人员，或者经主任会议决定向人大常委会会议报告，", false, .meeting, "人大常委会会议", .approval, "审议"⟩
theorem rule_2bb9efee1002_47 (e : Evidence) :
    review check_2bb9efee1002_47 e = .matched ↔ confirmed check_2bb9efee1002_47 e :=
  matched_iff check_2bb9efee1002_47 e
example : tests check_2bb9efee1002_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十七条（节选）　村务监督委员会成员变动的，由村民委员会公告。
明示承办与办理环节
-/
def check_c0a2890281fb_27 : Rule :=
  ⟨"村务监督委员会成员变动的，", false, .committee, "村民委员会", .publication, "公告"⟩
theorem rule_c0a2890281fb_27 (e : Evidence) :
    review check_c0a2890281fb_27 e = .matched ↔ confirmed check_c0a2890281fb_27 e :=
  matched_iff check_c0a2890281fb_27 e
example : tests check_c0a2890281fb_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十九条（节选）　本办法具体应用的问题由海南省人民政府解释。
明示承办与办理环节
-/
def check_557cbf929148_29 : Rule :=
  ⟨"本办法具体应用的问题", false, .government, "海南省人民政府", .response, "解释"⟩
theorem rule_557cbf929148_29 (e : Evidence) :
    review check_557cbf929148_29 e = .matched ↔ confirmed check_557cbf929148_29 e :=
  matched_iff check_557cbf929148_29 e
example : tests check_557cbf929148_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第八条（节选）　跨行政区划的渔业水域、滩涂的渔业生产，由省人民政府渔业行政主管部门组织有关市、县、自治县人民政府渔业行政主管部门共同监督管理。
明示承办与办理环节
-/
def check_0e1f08581592_8 : Rule :=
  ⟨"跨行政区划的渔业水域、滩涂的渔业生产，", false, .department, "省人民政府渔业行政主管部门", .operation, "组织有关市、县、自治县人民政府渔业行政主管部门共同监督管理"⟩
theorem rule_0e1f08581592_8 (e : Evidence) :
    review check_0e1f08581592_8 e = .matched ↔ confirmed check_0e1f08581592_8 e :=
  matched_iff check_0e1f08581592_8 e
example : tests check_0e1f08581592_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十五条（节选）　本条例具体应用问题由海南省人民政府负责解释。
明示承办与办理环节
-/
def check_c1ad6430e66b_65 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "海南省人民政府", .response, "负责解释"⟩
theorem rule_c1ad6430e66b_65 (e : Evidence) :
    review check_c1ad6430e66b_65 e = .matched ↔ confirmed check_c1ad6430e66b_65 e :=
  matched_iff check_c1ad6430e66b_65 e
example : tests check_c1ad6430e66b_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十五条（节选）　本条例具体应用问题由省人民政府解释。
明示承办与办理环节
-/
def check_a301548b3d4d_35 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "解释"⟩
theorem rule_a301548b3d4d_35 (e : Evidence) :
    review check_a301548b3d4d_35 e = .matched ↔ confirmed check_a301548b3d4d_35 e :=
  matched_iff check_a301548b3d4d_35 e
example : tests check_a301548b3d4d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十一条（节选）　应征公民接到入伍通知书后不报到或者入伍后擅自离开部队被除名的，由当地人民政府取消其家属的军属待遇，
明示承办与办理环节
-/
def check_01ae8465a5f7_41 : Rule :=
  ⟨"应征公民接到入伍通知书后不报到或者入伍后擅自离开部队被除名的，", false, .government, "当地人民政府", .response, "取消其家属的军属待遇"⟩
theorem rule_01ae8465a5f7_41 (e : Evidence) :
    review check_01ae8465a5f7_41 e = .matched ↔ confirmed check_01ae8465a5f7_41 e :=
  matched_iff check_01ae8465a5f7_41 e
example : tests check_01ae8465a5f7_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十六条（节选）　本条例具体应用的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_01ae8465a5f7_46 : Rule :=
  ⟨"本条例具体应用的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_01ae8465a5f7_46 (e : Evidence) :
    review check_01ae8465a5f7_46 e = .matched ↔ confirmed check_01ae8465a5f7_46 e :=
  matched_iff check_01ae8465a5f7_46 e
example : tests check_01ae8465a5f7_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第七条（节选）　可能存在地下文物的区域，由省人民政府文物行政部门及时划定并动态调整。
明示承办与办理环节
-/
def check_de2f62edfbfe_7 : Rule :=
  ⟨"可能存在地下文物的区域，", false, .department, "省人民政府文物行政部门", .decision, "及时划定并动态调整"⟩
theorem rule_de2f62edfbfe_7 (e : Evidence) :
    review check_de2f62edfbfe_7 e = .matched ↔ confirmed check_de2f62edfbfe_7 e :=
  matched_iff check_de2f62edfbfe_7 e
example : tests check_de2f62edfbfe_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十四条（节选）　违反本条例第十七条第一款规定，未按照国家有关规定缴纳无线电频率占用费的，由省人民政府无线电主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_f42452526143_54 : Rule :=
  ⟨"违反本条例第十七条第一款规定，未按照国家有关规定缴纳无线电频率占用费的，", false, .department, "省人民政府无线电主管部门", .order, "责令限期缴纳"⟩
theorem rule_f42452526143_54 (e : Evidence) :
    review check_f42452526143_54 e = .matched ↔ confirmed check_f42452526143_54 e :=
  matched_iff check_f42452526143_54 e
example : tests check_f42452526143_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第六十条（节选）　本条例的具体应用问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_f42452526143_60 : Rule :=
  ⟨"本条例的具体应用问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_f42452526143_60 (e : Evidence) :
    review check_f42452526143_60 e = .matched ↔ confirmed check_f42452526143_60 e :=
  matched_iff check_f42452526143_60 e
example : tests check_f42452526143_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第四十六条（节选）　村民委员会成员职务自行终止、辞职、被罢免或者新补选的，由村民委员会公告。
明示承办与办理环节
-/
def check_95be9d924bec_46 : Rule :=
  ⟨"村民委员会成员职务自行终止、辞职、被罢免或者新补选的，", false, .committee, "村民委员会", .publication, "公告"⟩
theorem rule_95be9d924bec_46 (e : Evidence) :
    review check_95be9d924bec_46 e = .matched ↔ confirmed check_95be9d924bec_46 e :=
  matched_iff check_95be9d924bec_46 e
example : tests check_95be9d924bec_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第八条（节选）　松涛水库管理和保护范围的具体界线，由省人民政府组织国土、水行政等主管部门划定，
明示承办与办理环节
-/
def check_112288aac7f6_8 : Rule :=
  ⟨"松涛水库管理和保护范围的具体界线，", false, .government, "省人民政府", .operation, "组织国土、水行政等主管部门划定"⟩
theorem rule_112288aac7f6_8 (e : Evidence) :
    review check_112288aac7f6_8 e = .matched ↔ confirmed check_112288aac7f6_8 e :=
  matched_iff check_112288aac7f6_8 e
example : tests check_112288aac7f6_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第五十三条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_8dff7c4621df_53 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_8dff7c4621df_53 (e : Evidence) :
    review check_8dff7c4621df_53 e = .matched ↔ confirmed check_8dff7c4621df_53 e :=
  matched_iff check_8dff7c4621df_53 e
example : tests check_8dff7c4621df_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第六十九条（节选）　本条例的具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_92329498e39f_69 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_92329498e39f_69 (e : Evidence) :
    review check_92329498e39f_69 e = .matched ↔ confirmed check_92329498e39f_69 e :=
  matched_iff check_92329498e39f_69 e
example : tests check_92329498e39f_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第五十一条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_6ac0902661c9_51 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_6ac0902661c9_51 (e : Evidence) :
    review check_6ac0902661c9_51 e = .matched ↔ confirmed check_6ac0902661c9_51 e :=
  matched_iff check_6ac0902661c9_51 e
example : tests check_6ac0902661c9_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第二十二条（节选）　国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的，由司法行政部门提出整改意见；
明示承办与办理环节
-/
def check_5f1c1849c1ef_22 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的，", false, .department, "司法行政部门", .drafting, "提出整改意见"⟩
theorem rule_5f1c1849c1ef_22 (e : Evidence) :
    review check_5f1c1849c1ef_22 e = .matched ↔ confirmed check_5f1c1849c1ef_22 e :=
  matched_iff check_5f1c1849c1ef_22 e
example : tests check_5f1c1849c1ef_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十一条（节选）　需商请毗邻国家或者地区搜救部门协助搜救的，由省海上搜救机构报请国家海上搜救机构进行协调。
明示承办与办理环节
-/
def check_40a5c8f5e54a_41 : Rule :=
  ⟨"需商请毗邻国家或者地区搜救部门协助搜救的，", false, .agency, "省海上搜救机构", .submission, "报请国家海上搜救机构进行协调"⟩
theorem rule_40a5c8f5e54a_41 (e : Evidence) :
    review check_40a5c8f5e54a_41 e = .matched ↔ confirmed check_40a5c8f5e54a_41 e :=
  matched_iff check_40a5c8f5e54a_41 e
example : tests check_40a5c8f5e54a_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十九条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_40a5c8f5e54a_49 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_40a5c8f5e54a_49 (e : Evidence) :
    review check_40a5c8f5e54a_49 e = .matched ↔ confirmed check_40a5c8f5e54a_49 e :=
  matched_iff check_40a5c8f5e54a_49 e
example : tests check_40a5c8f5e54a_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三十九条（节选）　本条例具体应用的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_9cae984094d0_39 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_9cae984094d0_39 (e : Evidence) :
    review check_9cae984094d0_39 e = .matched ↔ confirmed check_9cae984094d0_39 e :=
  matched_iff check_9cae984094d0_39 e
example : tests check_9cae984094d0_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十四条（节选）　本条例具体应用的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_06c0be1e6aae_84 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_06c0be1e6aae_84 (e : Evidence) :
    review check_06c0be1e6aae_84 e = .matched ↔ confirmed check_06c0be1e6aae_84 e :=
  matched_iff check_06c0be1e6aae_84 e
example : tests check_06c0be1e6aae_84 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十八条（节选）　本条例具体应用的问题由海南省人民政府解释。
明示承办与办理环节
-/
def check_87004d71769d_48 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "海南省人民政府", .response, "解释"⟩
theorem rule_87004d71769d_48 (e : Evidence) :
    review check_87004d71769d_48 e = .matched ↔ confirmed check_87004d71769d_48 e :=
  matched_iff check_87004d71769d_48 e
example : tests check_87004d71769d_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第二十条（节选）　综合行政执法部门、业务主管部门之间发生职责分工争议的，应当协商解决，协商不成的，由本级综合行政执法工作联席会议协调；
明示承办与办理环节
-/
def check_bd65ed9b2f8e_20 : Rule :=
  ⟨"综合行政执法部门、业务主管部门之间发生职责分工争议的，应当协商解决，协商不成的，", false, .meeting, "本级综合行政执法工作联席会议", .response, "协调"⟩
theorem rule_bd65ed9b2f8e_20 (e : Evidence) :
    review check_bd65ed9b2f8e_20 e = .matched ↔ confirmed check_bd65ed9b2f8e_20 e :=
  matched_iff check_bd65ed9b2f8e_20 e
example : tests check_bd65ed9b2f8e_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十四条（节选）　本条例的具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_91fccf5c65b4_54 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_91fccf5c65b4_54 (e : Evidence) :
    review check_91fccf5c65b4_54 e = .matched ↔ confirmed check_91fccf5c65b4_54 e :=
  matched_iff check_91fccf5c65b4_54 e
example : tests check_91fccf5c65b4_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十九条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_2eb23fab9946_39 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_2eb23fab9946_39 (e : Evidence) :
    review check_2eb23fab9946_39 e = .matched ↔ confirmed check_2eb23fab9946_39 e :=
  matched_iff check_2eb23fab9946_39 e
example : tests check_2eb23fab9946_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四十四条（节选）　本条例具体应用问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_80853f44d315_44 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_80853f44d315_44 (e : Evidence) :
    review check_80853f44d315_44 e = .matched ↔ confirmed check_80853f44d315_44 e :=
  matched_iff check_80853f44d315_44 e
example : tests check_80853f44d315_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第六十四条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_54f7ec134c97_64 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_54f7ec134c97_64 (e : Evidence) :
    review check_54f7ec134c97_64 e = .matched ↔ confirmed check_54f7ec134c97_64 e :=
  matched_iff check_54f7ec134c97_64 e
example : tests check_54f7ec134c97_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十四条（节选）　本条例第四十条第一项、第四十一条第一项至第三项、第四十二条第一项至第三项规定的处罚由农业行政主管部门决定；
明示承办与办理环节
-/
def check_b5843ebd5bd0_44 : Rule :=
  ⟨"本条例第四十条第一项、第四十一条第一项至第三项、第四十二条第一项至第三项规定的处罚", false, .department, "农业行政主管部门", .decision, "决定"⟩
theorem rule_b5843ebd5bd0_44 (e : Evidence) :
    review check_b5843ebd5bd0_44 e = .matched ↔ confirmed check_b5843ebd5bd0_44 e :=
  matched_iff check_b5843ebd5bd0_44 e
example : tests check_b5843ebd5bd0_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十八条（节选）　本条例具体应用的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_b5843ebd5bd0_48 : Rule :=
  ⟨"本条例具体应用的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_b5843ebd5bd0_48 (e : Evidence) :
    review check_b5843ebd5bd0_48 e = .matched ↔ confirmed check_b5843ebd5bd0_48 e :=
  matched_iff check_b5843ebd5bd0_48 e
example : tests check_b5843ebd5bd0_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
