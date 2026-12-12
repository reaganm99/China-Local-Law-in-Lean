import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第八条（节选）　预备会议由上次人民代表大会主席团召集并主持，
明示承办与办理环节
-/
def check_97138df545c7_8 : Rule :=
  ⟨"预备会议", false, .presidium, "上次人民代表大会主席团", .operation, "召集并主持"⟩
theorem rule_97138df545c7_8 (e : Evidence) :
    review check_97138df545c7_8 e = .matched ↔ confirmed check_97138df545c7_8 e :=
  matched_iff check_97138df545c7_8 e
example : tests check_97138df545c7_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第四十一条（节选）　本条例规定的陪产假、育儿假、护理假的具体实施办法，由市人民政府制定。
明示承办与办理环节
-/
def check_a0fc0b3c2f55_41 : Rule :=
  ⟨"本条例规定的陪产假、育儿假、护理假的具体实施办法，", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_a0fc0b3c2f55_41 (e : Evidence) :
    review check_a0fc0b3c2f55_41 e = .matched ↔ confirmed check_a0fc0b3c2f55_41 e :=
  matched_iff check_a0fc0b3c2f55_41 e
example : tests check_a0fc0b3c2f55_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十四条（节选）　大会主席团决定列入本次会议议程的代表议案，由大会主席团提交各代表团和有关专门委员会分别审议。
明示承办与办理环节
-/
def check_8b7fb74b7800_14 : Rule :=
  ⟨"大会主席团决定列入本次会议议程的代表议案，", false, .presidium, "大会主席团", .submission, "提交各代表团和有关专门委员会分别审议"⟩
theorem rule_8b7fb74b7800_14 (e : Evidence) :
    review check_8b7fb74b7800_14 e = .matched ↔ confirmed check_8b7fb74b7800_14 e :=
  matched_iff check_8b7fb74b7800_14 e
example : tests check_8b7fb74b7800_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十三条（节选）　市人民代表大会代表的代表资格终止的，其担任的市人大常委会的职务和市人大专门委员会的职务相应终止，由市人大常委会予以公告。
明示承办与办理环节
-/
def check_989fe93b7488_13 : Rule :=
  ⟨"市人民代表大会代表的代表资格终止的，其担任的市人大常委会的职务和市人大专门委员会的职务相应终止，", false, .standing, "市人大常委会", .publication, "予以公告"⟩
theorem rule_989fe93b7488_13 (e : Evidence) :
    review check_989fe93b7488_13 e = .matched ↔ confirmed check_989fe93b7488_13 e :=
  matched_iff check_989fe93b7488_13 e
example : tests check_989fe93b7488_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_afc2181346ad_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_afc2181346ad_7 (e : Evidence) :
    review check_afc2181346ad_7 e = .matched ↔ confirmed check_afc2181346ad_7 e :=
  matched_iff check_afc2181346ad_7 e
example : tests check_afc2181346ad_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十九条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_afc2181346ad_49 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_afc2181346ad_49 (e : Evidence) :
    review check_afc2181346ad_49 e = .matched ↔ confirmed check_afc2181346ad_49 e :=
  matched_iff check_afc2181346ad_49 e
example : tests check_afc2181346ad_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十七条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_afc2181346ad_57 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_afc2181346ad_57 (e : Evidence) :
    review check_afc2181346ad_57 e = .matched ↔ confirmed check_afc2181346ad_57 e :=
  matched_iff check_afc2181346ad_57 e
example : tests check_afc2181346ad_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十九条（节选）　保修期满后，由供热单位负责接管供热设施。
明示承办与办理环节
-/
def check_0ce0f903c0b2_29 : Rule :=
  ⟨"保修期满后，", false, .unit, "供热单位", .operation, "负责接管供热设施"⟩
theorem rule_0ce0f903c0b2_29 (e : Evidence) :
    review check_0ce0f903c0b2_29 e = .matched ↔ confirmed check_0ce0f903c0b2_29 e :=
  matched_iff check_0ce0f903c0b2_29 e
example : tests check_0ce0f903c0b2_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十六条（节选）　热计量表的安装、维护、管理、更新的具体办法，由市供热行政主管部门制定。
明示承办与办理环节
-/
def check_0ce0f903c0b2_36 : Rule :=
  ⟨"热计量表的安装、维护、管理、更新的具体办法，", false, .department, "市供热行政主管部门", .drafting, "制定"⟩
theorem rule_0ce0f903c0b2_36 (e : Evidence) :
    review check_0ce0f903c0b2_36 e = .matched ↔ confirmed check_0ce0f903c0b2_36 e :=
  matched_iff check_0ce0f903c0b2_36 e
example : tests check_0ce0f903c0b2_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第四十九条（节选）　在江河、湖泊、水库等水域发现的死亡畜禽，由所在区人民政府负责组织收集、处理并溯源。
明示承办与办理环节
-/
def check_1be1187dbca8_49 : Rule :=
  ⟨"在江河、湖泊、水库等水域发现的死亡畜禽，", false, .government, "所在区人民政府", .operation, "负责组织收集、处理并溯源"⟩
theorem rule_1be1187dbca8_49 (e : Evidence) :
    review check_1be1187dbca8_49 e = .matched ↔ confirmed check_1be1187dbca8_49 e :=
  matched_iff check_1be1187dbca8_49 e
example : tests check_1be1187dbca8_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十二条（节选）　农村集体经济组织使用乡镇国土空间规划、村庄规划确定的建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的，应当持有关批准文件，向区规划资源部门提出申请，由区人民政府批准；
明示承办与办理环节
-/
def check_a4b35057b5bb_52 : Rule :=
  ⟨"农村集体经济组织使用乡镇国土空间规划、村庄规划确定的建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的，应当持有关批准文件，向区规划资源部门提出申请，", false, .government, "区人民政府", .approval, "批准"⟩
theorem rule_a4b35057b5bb_52 (e : Evidence) :
    review check_a4b35057b5bb_52 e = .matched ↔ confirmed check_a4b35057b5bb_52 e :=
  matched_iff check_a4b35057b5bb_52 e
example : tests check_a4b35057b5bb_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十三条（节选）　乡镇村公共设施、公益事业建设需要使用土地的，经乡镇人民政府审核，向区规划资源部门提出申请，由区人民政府批准；
明示承办与办理环节
-/
def check_a4b35057b5bb_53 : Rule :=
  ⟨"乡镇村公共设施、公益事业建设需要使用土地的，经乡镇人民政府审核，向区规划资源部门提出申请，", false, .government, "区人民政府", .approval, "批准"⟩
theorem rule_a4b35057b5bb_53 (e : Evidence) :
    review check_a4b35057b5bb_53 e = .matched ↔ confirmed check_a4b35057b5bb_53 e :=
  matched_iff check_a4b35057b5bb_53 e
example : tests check_a4b35057b5bb_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十六条（节选）　建设项目与地下通道、地铁出入口等市政设施结合建设的，由建设项目的建设单位与市政设施建设单位分别申请核发选址意见书和建设用地规划许可证。
明示承办与办理环节
-/
def check_d03b7849f840_16 : Rule :=
  ⟨"建设项目与地下通道、地铁出入口等市政设施结合建设的，", false, .unit, "建设项目的建设单位与市政设施建设单位", .submission, "分别申请核发选址意见书和建设用地规划许可证"⟩
theorem rule_d03b7849f840_16 (e : Evidence) :
    review check_d03b7849f840_16 e = .matched ↔ confirmed check_d03b7849f840_16 e :=
  matched_iff check_d03b7849f840_16 e
example : tests check_d03b7849f840_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十二条（节选）　没有标准地名的一地多名、一名多写或者地名用字形、音、义不准确的，应当由地名主管部门确定标准地名。
明示承办与办理环节
-/
def check_1deeda4d6617_12 : Rule :=
  ⟨"没有标准地名的一地多名、一名多写或者地名用字形、音、义不准确的，应当", false, .department, "地名主管部门", .decision, "确定标准地名"⟩
theorem rule_1deeda4d6617_12 (e : Evidence) :
    review check_1deeda4d6617_12 e = .matched ↔ confirmed check_1deeda4d6617_12 e :=
  matched_iff check_1deeda4d6617_12 e
example : tests check_1deeda4d6617_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十一条（节选）　市人民代表大会通过的地方性法规，由市人民代表大会主席团发布公告，
明示承办与办理环节
-/
def check_2f5eb3d9452c_21 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，", false, .presidium, "市人民代表大会主席团", .publication, "发布公告"⟩
theorem rule_2f5eb3d9452c_21 (e : Evidence) :
    review check_2f5eb3d9452c_21 e = .matched ↔ confirmed check_2f5eb3d9452c_21 e :=
  matched_iff check_2f5eb3d9452c_21 e
example : tests check_2f5eb3d9452c_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十四条（节选）　中心城区的控制性详细规划，由市城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_c2f1437f4504_24 : Rule :=
  ⟨"中心城区的控制性详细规划，", false, .department, "市城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_c2f1437f4504_24 (e : Evidence) :
    review check_c2f1437f4504_24 e = .matched ↔ confirmed check_c2f1437f4504_24 e :=
  matched_iff check_c2f1437f4504_24 e
example : tests check_c2f1437f4504_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十三条（节选）　未按照测绘规范和有关规定进行测绘的，或者为违法建设项目测绘的，由城乡规划主管部门责令停止测绘，
明示承办与办理环节
-/
def check_c2f1437f4504_83 : Rule :=
  ⟨"未按照测绘规范和有关规定进行测绘的，或者为违法建设项目测绘的，", false, .department, "城乡规划主管部门", .order, "责令停止测绘"⟩
theorem rule_c2f1437f4504_83 (e : Evidence) :
    review check_c2f1437f4504_83 e = .matched ↔ confirmed check_c2f1437f4504_83 e :=
  matched_iff check_c2f1437f4504_83 e
example : tests check_c2f1437f4504_83 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十八条（节选）　单位投资建设的专用道路、桥梁设施和单位内部的道路、桥梁设施，由产权单位负责养护维修，
明示承办与办理环节
-/
def check_8bb03f697d33_18 : Rule :=
  ⟨"单位投资建设的专用道路、桥梁设施和单位内部的道路、桥梁设施，", false, .unit, "产权单位", .operation, "负责养护维修"⟩
theorem rule_8bb03f697d33_18 (e : Evidence) :
    review check_8bb03f697d33_18 e = .matched ↔ confirmed check_8bb03f697d33_18 e :=
  matched_iff check_8bb03f697d33_18 e
example : tests check_8bb03f697d33_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十三条（节选）　用人单位无故不缴纳养老保险费的，由劳动保障行政部门责令其限期缴纳。
明示承办与办理环节
-/
def check_8f06f2d45a09_33 : Rule :=
  ⟨"用人单位无故不缴纳养老保险费的，", false, .department, "劳动保障行政部门", .order, "责令其限期缴纳"⟩
theorem rule_8f06f2d45a09_33 (e : Evidence) :
    review check_8f06f2d45a09_33 e = .matched ↔ confirmed check_8f06f2d45a09_33 e :=
  matched_iff check_8f06f2d45a09_33 e
example : tests check_8f06f2d45a09_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十七条（节选）　市生态环境主管部门根据国家核定的重点大气污染物排放总量和本市大气环境质量状况及经济社会发展水平，拟订重点大气污染物排放总量控制计划，报市人民政府批准后，由市生态环境主管部门组织实施。
明示承办与办理环节
-/
def check_9a0d228dba15_27 : Rule :=
  ⟨"市生态环境主管部门根据国家核定的重点大气污染物排放总量和本市大气环境质量状况及经济社会发展水平，拟订重点大气污染物排放总量控制计划，报市人民政府批准后，", false, .department, "市生态环境主管部门", .operation, "组织实施"⟩
theorem rule_9a0d228dba15_27 (e : Evidence) :
    review check_9a0d228dba15_27 e = .matched ↔ confirmed check_9a0d228dba15_27 e :=
  matched_iff check_9a0d228dba15_27 e
example : tests check_9a0d228dba15_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十四条（节选）　学校不履行安全管理职责，对重大安全隐患未及时采取措施的，由有关主管部门责令其限期改正。
明示承办与办理环节
-/
def check_3812ede41d41_44 : Rule :=
  ⟨"学校不履行安全管理职责，对重大安全隐患未及时采取措施的，", false, .department, "有关主管部门", .order, "责令其限期改正"⟩
theorem rule_3812ede41d41_44 (e : Evidence) :
    review check_3812ede41d41_44 e = .matched ↔ confirmed check_3812ede41d41_44 e :=
  matched_iff check_3812ede41d41_44 e
example : tests check_3812ede41d41_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_05ecc0f8c64e_40 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_05ecc0f8c64e_40 (e : Evidence) :
    review check_05ecc0f8c64e_40 e = .matched ↔ confirmed check_05ecc0f8c64e_40 e :=
  matched_iff check_05ecc0f8c64e_40 e
example : tests check_05ecc0f8c64e_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十二条（节选）　在乡镇从事农业技术推广工作连续满二十年或者在市和区从事农业技术推广工作连续满三十年的农业科技人员，由市农业技术推广部门颁发荣誉证书给予表彰。
明示承办与办理环节
-/
def check_dbe5e9489fa4_32 : Rule :=
  ⟨"在乡镇从事农业技术推广工作连续满二十年或者在市和区从事农业技术推广工作连续满三十年的农业科技人员，", false, .department, "市农业技术推广部门", .operation, "颁发荣誉证书给予表彰"⟩
theorem rule_dbe5e9489fa4_32 (e : Evidence) :
    review check_dbe5e9489fa4_32 e = .matched ↔ confirmed check_dbe5e9489fa4_32 e :=
  matched_iff check_dbe5e9489fa4_32 e
example : tests check_dbe5e9489fa4_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十七条（节选）　部门或者单位侵犯居民委员会财产所有权的，由其上级行政主管部门责令改正。
明示承办与办理环节
-/
def check_20c636b1e497_27 : Rule :=
  ⟨"部门或者单位侵犯居民委员会财产所有权的，", false, .department, "其上级行政主管部门", .order, "责令改正"⟩
theorem rule_20c636b1e497_27 (e : Evidence) :
    review check_20c636b1e497_27 e = .matched ↔ confirmed check_20c636b1e497_27 e :=
  matched_iff check_20c636b1e497_27 e
example : tests check_20c636b1e497_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十八条（节选）　用人单位工会委员会的专职工会主席、副主席和工作人员的工资、奖励、补贴、社会保险和福利待遇等，按照国家和本市有关规定执行，由所在单位支付，
明示承办与办理环节
-/
def check_e3ecc4fc9aeb_18 : Rule :=
  ⟨"用人单位工会委员会的专职工会主席、副主席和工作人员的工资、奖励、补贴、社会保险和福利待遇等，按照国家和本市有关规定执行，", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_e3ecc4fc9aeb_18 (e : Evidence) :
    review check_e3ecc4fc9aeb_18 e = .matched ↔ confirmed check_e3ecc4fc9aeb_18 e :=
  matched_iff check_e3ecc4fc9aeb_18 e
example : tests check_e3ecc4fc9aeb_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四十二条（节选）　职工因依法组织工会或者参加工会活动，工会工作人员因依法履行职责，被所在单位单方解除劳动合同或者聘用合同的，由人力资源和社会保障部门责令用人单位恢复其工作，
明示承办与办理环节
-/
def check_e3ecc4fc9aeb_42 : Rule :=
  ⟨"职工因依法组织工会或者参加工会活动，工会工作人员因依法履行职责，被所在单位单方解除劳动合同或者聘用合同的，", false, .department, "人力资源和社会保障部门", .order, "责令用人单位恢复其工作"⟩
theorem rule_e3ecc4fc9aeb_42 (e : Evidence) :
    review check_e3ecc4fc9aeb_42 e = .matched ↔ confirmed check_e3ecc4fc9aeb_42 e :=
  matched_iff check_e3ecc4fc9aeb_42 e
example : tests check_e3ecc4fc9aeb_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十八条（节选）　情节严重的，由卫生计生行政部门取消执业资格。
明示承办与办理环节
-/
def check_2f6c88a4c174_38 : Rule :=
  ⟨"情节严重的，", false, .department, "卫生计生行政部门", .response, "取消执业资格"⟩
theorem rule_2f6c88a4c174_38 (e : Evidence) :
    review check_2f6c88a4c174_38 e = .matched ↔ confirmed check_2f6c88a4c174_38 e :=
  matched_iff check_2f6c88a4c174_38 e
example : tests check_2f6c88a4c174_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十八条（节选）　生产建设项目竣工验收，应当由水行政主管部门组织进行水土保持设施验收；
明示承办与办理环节
-/
def check_7f837aac0764_18 : Rule :=
  ⟨"生产建设项目竣工验收，应当", false, .department, "水行政主管部门", .operation, "组织进行水土保持设施验收"⟩
theorem rule_7f837aac0764_18 (e : Evidence) :
    review check_7f837aac0764_18 e = .matched ↔ confirmed check_7f837aac0764_18 e :=
  matched_iff check_7f837aac0764_18 e
example : tests check_7f837aac0764_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第七十六条（节选）　其他实行城市化管理区域的具体范围由有关区人民政府划定并公布。
明示承办与办理环节
-/
def check_d33e5e249ba3_76 : Rule :=
  ⟨"其他实行城市化管理区域的具体范围", false, .government, "有关区人民政府", .decision, "划定并公布"⟩
theorem rule_d33e5e249ba3_76 (e : Evidence) :
    review check_d33e5e249ba3_76 e = .matched ↔ confirmed check_d33e5e249ba3_76 e :=
  matched_iff check_d33e5e249ba3_76 e
example : tests check_d33e5e249ba3_76 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第五十二条（节选）　建设单位违反本条例规定，不按照建筑节能工程质量标准和供热计量标准组织验收的，由建设行政主管部门责令限期重新组织验收；
明示承办与办理环节
-/
def check_733c1a1fa6bb_52 : Rule :=
  ⟨"建设单位违反本条例规定，不按照建筑节能工程质量标准和供热计量标准组织验收的，", false, .department, "建设行政主管部门", .order, "责令限期重新组织验收"⟩
theorem rule_733c1a1fa6bb_52 (e : Evidence) :
    review check_733c1a1fa6bb_52 e = .matched ↔ confirmed check_733c1a1fa6bb_52 e :=
  matched_iff check_733c1a1fa6bb_52 e
example : tests check_733c1a1fa6bb_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第九条（节选）　对考核不合格的，由本级人民政府取消任命或者由教育督导委员会予以解聘。
明示承办与办理环节
-/
def check_3335d2aa1361_9 : Rule :=
  ⟨"对考核不合格的，", false, .government, "本级人民政府", .response, "取消任命或者由教育督导委员会予以解聘"⟩
theorem rule_3335d2aa1361_9 (e : Evidence) :
    review check_3335d2aa1361_9 e = .matched ↔ confirmed check_3335d2aa1361_9 e :=
  matched_iff check_3335d2aa1361_9 e
example : tests check_3335d2aa1361_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第三十七条（节选）　违反本条例第二十八条第一款规定，拍摄单位擅自拍摄或者更改拍摄计划，由市文物行政管理部门责令改正，
明示承办与办理环节
-/
def check_1168d93fa383_37 : Rule :=
  ⟨"违反本条例第二十八条第一款规定，拍摄单位擅自拍摄或者更改拍摄计划，", false, .department, "市文物行政管理部门", .order, "责令改正"⟩
theorem rule_1168d93fa383_37 (e : Evidence) :
    review check_1168d93fa383_37 e = .matched ↔ confirmed check_1168d93fa383_37 e :=
  matched_iff check_1168d93fa383_37 e
example : tests check_1168d93fa383_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十八条（节选）　国家机关及其工作人员在未成年人保护工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法处理。
明示承办与办理环节
-/
def check_e3984df81cb9_78 : Rule :=
  ⟨"国家机关及其工作人员在未成年人保护工作中玩忽职守、滥用职权、徇私舞弊的，", false, .body, "有权机关", .response, "依法处理"⟩
theorem rule_e3984df81cb9_78 (e : Evidence) :
    review check_e3984df81cb9_78 e = .matched ↔ confirmed check_e3984df81cb9_78 e :=
  matched_iff check_e3984df81cb9_78 e
example : tests check_e3984df81cb9_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四十条（节选）　违反本条例规定，殡葬服务单位不按照与死者家属或者其代理人约定的时间、地点和服务项目提供殡葬服务或者对存放的骨灰保管不尽职尽责，发生损毁和丢失的，由殡葬服务单位依法承担相应责任。
明示承办与办理环节
-/
def check_64835e543afa_40 : Rule :=
  ⟨"违反本条例规定，殡葬服务单位不按照与死者家属或者其代理人约定的时间、地点和服务项目提供殡葬服务或者对存放的骨灰保管不尽职尽责，发生损毁和丢失的，", false, .unit, "殡葬服务单位", .operation, "依法承担相应责任"⟩
theorem rule_64835e543afa_40 (e : Evidence) :
    review check_64835e543afa_40 e = .matched ↔ confirmed check_64835e543afa_40 e :=
  matched_iff check_64835e543afa_40 e
example : tests check_64835e543afa_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第三十七条（节选）　市和区人民政府有关部门、气象主管机构未依法履行气候资源保护和开发利用职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_b1d0296d60e2_37 : Rule :=
  ⟨"市和区人民政府有关部门、气象主管机构未依法履行气候资源保护和开发利用职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_b1d0296d60e2_37 (e : Evidence) :
    review check_b1d0296d60e2_37 e = .matched ↔ confirmed check_b1d0296d60e2_37 e :=
  matched_iff check_b1d0296d60e2_37 e
example : tests check_b1d0296d60e2_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十四条（节选）　市生态环境主管部门根据国家下达的重点水污染物排放总量控制指标和本市水环境质量状况及经济社会发展水平，组织拟定重点水污染物排放总量控制指标分解落实计划，报市人民政府批准后，由市生态环境主管部门组织实施。
明示承办与办理环节
-/
def check_6796228f520e_14 : Rule :=
  ⟨"市生态环境主管部门根据国家下达的重点水污染物排放总量控制指标和本市水环境质量状况及经济社会发展水平，组织拟定重点水污染物排放总量控制指标分解落实计划，报市人民政府批准后，", false, .department, "市生态环境主管部门", .operation, "组织实施"⟩
theorem rule_6796228f520e_14 (e : Evidence) :
    review check_6796228f520e_14 e = .matched ↔ confirmed check_6796228f520e_14 e :=
  matched_iff check_6796228f520e_14 e
example : tests check_6796228f520e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十八条（节选）　本条例所称水功能区，是指根据流域或者区域水资源的自然属性和社会属性，依据其水域具有某种应用功能和作用，由市人民政府批准划定的饮用水源、工业用水、农业用水、景观娱乐用水等水功能区。
明示承办与办理环节
-/
def check_6796228f520e_98 : Rule :=
  ⟨"本条例所称水功能区，是指根据流域或者区域水资源的自然属性和社会属性，依据其水域具有某种应用功能和作用，", false, .government, "市人民政府", .approval, "批准划定的饮用水源、工业用水、农业用水、景观娱乐用水等水功能区"⟩
theorem rule_6796228f520e_98 (e : Evidence) :
    review check_6796228f520e_98 e = .matched ↔ confirmed check_6796228f520e_98 e :=
  matched_iff check_6796228f520e_98 e
example : tests check_6796228f520e_98 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第六条（节选）　河道的确定和分级管理，由市水行政主管部门提出方案，
明示承办与办理环节
-/
def check_f3f9cd133403_6 : Rule :=
  ⟨"河道的确定和分级管理，", false, .department, "市水行政主管部门", .drafting, "提出方案"⟩
theorem rule_f3f9cd133403_6 (e : Evidence) :
    review check_f3f9cd133403_6 e = .matched ↔ confirmed check_f3f9cd133403_6 e :=
  matched_iff check_f3f9cd133403_6 e
example : tests check_f3f9cd133403_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十七条（节选）　护堤护岸林木由河道管理单位组织营造和管理，
明示承办与办理环节
-/
def check_f3f9cd133403_27 : Rule :=
  ⟨"护堤护岸林木", false, .unit, "河道管理单位", .operation, "组织营造和管理"⟩
theorem rule_f3f9cd133403_27 (e : Evidence) :
    review check_f3f9cd133403_27 e = .matched ↔ confirmed check_f3f9cd133403_27 e :=
  matched_iff check_f3f9cd133403_27 e
example : tests check_f3f9cd133403_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十四条（节选）　法治宣传教育主管部门未按照本条例规定履行法治宣传教育工作职责的，由有权机关责令限期改正；
明示承办与办理环节
-/
def check_aac27703cae1_34 : Rule :=
  ⟨"法治宣传教育主管部门未按照本条例规定履行法治宣传教育工作职责的，", false, .body, "有权机关", .order, "责令限期改正"⟩
theorem rule_aac27703cae1_34 (e : Evidence) :
    review check_aac27703cae1_34 e = .matched ↔ confirmed check_aac27703cae1_34 e :=
  matched_iff check_aac27703cae1_34 e
example : tests check_aac27703cae1_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十四条（节选）　制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图，应当由具有相应测绘资质的单位承担。
明示承办与办理环节
-/
def check_fdd73ddfb5d6_34 : Rule :=
  ⟨"制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图，应当", false, .unit, "具有相应测绘资质的单位", .operation, "承担"⟩
theorem rule_fdd73ddfb5d6_34 (e : Evidence) :
    review check_fdd73ddfb5d6_34 e = .matched ↔ confirmed check_fdd73ddfb5d6_34 e :=
  matched_iff check_fdd73ddfb5d6_34 e
example : tests check_fdd73ddfb5d6_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十八条（节选）　违反本条例规定，海域使用权人未按期缴纳海域使用金的，由海域使用金征缴部门依法处理。
明示承办与办理环节
-/
def check_8d1b01266d62_38 : Rule :=
  ⟨"违反本条例规定，海域使用权人未按期缴纳海域使用金的，", false, .department, "海域使用金征缴部门", .response, "依法处理"⟩
theorem rule_8d1b01266d62_38 (e : Evidence) :
    review check_8d1b01266d62_38 e = .matched ↔ confirmed check_8d1b01266d62_38 e :=
  matched_iff check_8d1b01266d62_38 e
example : tests check_8d1b01266d62_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十一条（节选）　从事畜禽和畜禽产品质量安全检测的机构，必须具备相应的检测条件和能力，由市畜牧兽医行政主管部门考核合格。
明示承办与办理环节
-/
def check_51f6bbf57ecc_31 : Rule :=
  ⟨"从事畜禽和畜禽产品质量安全检测的机构，必须具备相应的检测条件和能力，", false, .department, "市畜牧兽医行政主管部门", .supervision, "考核合格"⟩
theorem rule_51f6bbf57ecc_31 (e : Evidence) :
    review check_51f6bbf57ecc_31 e = .matched ↔ confirmed check_51f6bbf57ecc_31 e :=
  matched_iff check_51f6bbf57ecc_31 e
example : tests check_51f6bbf57ecc_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三十九条（节选）　违反本条例第二十三条规定，不缴纳矿业权占用费的，由地质矿产主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_f9fb3963a707_39 : Rule :=
  ⟨"违反本条例第二十三条规定，不缴纳矿业权占用费的，", false, .department, "地质矿产主管部门", .order, "责令限期缴纳"⟩
theorem rule_f9fb3963a707_39 (e : Evidence) :
    review check_f9fb3963a707_39 e = .matched ↔ confirmed check_f9fb3963a707_39 e :=
  matched_iff check_f9fb3963a707_39 e
example : tests check_f9fb3963a707_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三十二条（节选）　不适宜在本市土壤条件下使用的肥料产品，由市农业行政主管部门予以公布。
明示承办与办理环节
-/
def check_f226822ee1b4_32 : Rule :=
  ⟨"不适宜在本市土壤条件下使用的肥料产品，", false, .department, "市农业行政主管部门", .publication, "予以公布"⟩
theorem rule_f226822ee1b4_32 (e : Evidence) :
    review check_f226822ee1b4_32 e = .matched ↔ confirmed check_f226822ee1b4_32 e :=
  matched_iff check_f226822ee1b4_32 e
example : tests check_f226822ee1b4_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第六十条（节选）　使用国家或者本市明令淘汰的用能设备或者生产工艺的，由节能行政主管部门责令停止使用，
明示承办与办理环节
-/
def check_bd5974a5473a_60 : Rule :=
  ⟨"使用国家或者本市明令淘汰的用能设备或者生产工艺的，", false, .department, "节能行政主管部门", .order, "责令停止使用"⟩
theorem rule_bd5974a5473a_60 (e : Evidence) :
    review check_bd5974a5473a_60 e = .matched ↔ confirmed check_bd5974a5473a_60 e :=
  matched_iff check_bd5974a5473a_60 e
example : tests check_bd5974a5473a_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第五十四条（节选）　交通运输主管部门和其他有关部门未依法履行道路运输监督管理职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_b31ded5f9ff3_54 : Rule :=
  ⟨"交通运输主管部门和其他有关部门未依法履行道路运输监督管理职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_b31ded5f9ff3_54 (e : Evidence) :
    review check_b31ded5f9ff3_54 e = .matched ↔ confirmed check_b31ded5f9ff3_54 e :=
  matched_iff check_b31ded5f9ff3_54 e
example : tests check_b31ded5f9ff3_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第七条（节选）　和平区、河东区、河西区、河北区、南开区、红桥区的防洪规划由市水行政主管部门统一编制。
明示承办与办理环节
-/
def check_9a1738c56eb8_7 : Rule :=
  ⟨"和平区、河东区、河西区、河北区、南开区、红桥区的防洪规划", false, .department, "市水行政主管部门", .drafting, "统一编制"⟩
theorem rule_9a1738c56eb8_7 (e : Evidence) :
    review check_9a1738c56eb8_7 e = .matched ↔ confirmed check_9a1738c56eb8_7 e :=
  matched_iff check_9a1738c56eb8_7 e
example : tests check_9a1738c56eb8_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十五条（节选）　有防洪、防潮任务的单位，应当根据洪水调度方案和防洪预案，制定本单位的防洪、防潮措施，征得所在地的区水行政主管部门同意后，由有管辖权的防汛抗旱指挥机构监督实施。
明示承办与办理环节
-/
def check_9a1738c56eb8_25 : Rule :=
  ⟨"有防洪、防潮任务的单位，应当根据洪水调度方案和防洪预案，制定本单位的防洪、防潮措施，征得所在地的区水行政主管部门同意后，", false, .agency, "有管辖权的防汛抗旱指挥机构", .supervision, "监督实施"⟩
theorem rule_9a1738c56eb8_25 (e : Evidence) :
    review check_9a1738c56eb8_25 e = .matched ↔ confirmed check_9a1738c56eb8_25 e :=
  matched_iff check_9a1738c56eb8_25 e
example : tests check_9a1738c56eb8_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十八条（节选）　公民、法人和其他组织在申报非物质文化遗产代表性项目或者代表性传承人的过程中弄虚作假的，由文化主管部门取消其参评资格；
明示承办与办理环节
-/
def check_15cc1f10c5cf_48 : Rule :=
  ⟨"公民、法人和其他组织在申报非物质文化遗产代表性项目或者代表性传承人的过程中弄虚作假的，", false, .department, "文化主管部门", .response, "取消其参评资格"⟩
theorem rule_15cc1f10c5cf_48 (e : Evidence) :
    review check_15cc1f10c5cf_48 e = .matched ↔ confirmed check_15cc1f10c5cf_48 e :=
  matched_iff check_15cc1f10c5cf_48 e
example : tests check_15cc1f10c5cf_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十八条（节选）　市、区人民政府财政部门应当在本级人大常委会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人大财经委员会进行初步审查，由人大财经委员会提出审查结果报告。
明示承办与办理环节
-/
def check_83d7a4b95db2_28 : Rule :=
  ⟨"市、区人民政府财政部门应当在本级人大常委会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人大财经委员会进行初步审查，", false, .committee, "人大财经委员会", .drafting, "提出审查结果报告"⟩
theorem rule_83d7a4b95db2_28 (e : Evidence) :
    review check_83d7a4b95db2_28 e = .matched ↔ confirmed check_83d7a4b95db2_28 e :=
  matched_iff check_83d7a4b95db2_28 e
example : tests check_83d7a4b95db2_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
