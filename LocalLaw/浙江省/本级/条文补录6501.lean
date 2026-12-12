import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第十五条（节选）　乡镇人民代表大会会议由主席团主持。
明示承办与办理环节
-/
def check_9b4fa6d2f573_15 : Rule :=
  ⟨"乡镇人民代表大会会议", false, .presidium, "主席团", .operation, "主持"⟩
theorem rule_9b4fa6d2f573_15 (e : Evidence) :
    review check_9b4fa6d2f573_15 e = .matched ↔ confirmed check_9b4fa6d2f573_15 e :=
  matched_iff check_9b4fa6d2f573_15 e
example : tests check_9b4fa6d2f573_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十五条（节选）　有关单位不履行本条例规定做好本单位人口与计划生育工作的，由卫生健康主管部门责令其改正。
明示承办与办理环节
-/
def check_d62b7261030a_35 : Rule :=
  ⟨"有关单位不履行本条例规定做好本单位人口与计划生育工作的，", false, .department, "卫生健康主管部门", .order, "责令其改正"⟩
theorem rule_d62b7261030a_35 (e : Evidence) :
    review check_d62b7261030a_35 e = .matched ↔ confirmed check_d62b7261030a_35 e :=
  matched_iff check_d62b7261030a_35 e
example : tests check_d62b7261030a_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_c378060d1ceb_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_c378060d1ceb_5 (e : Evidence) :
    review check_c378060d1ceb_5 e = .matched ↔ confirmed check_c378060d1ceb_5 e :=
  matched_iff check_c378060d1ceb_5 e
example : tests check_c378060d1ceb_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十三条（节选）　秘书处起草关于各项工作报告的决议草案，经各代表团全体会议讨论后，提请主席团会议审议，由主席团决定提请省人民代表大会全体会议表决。
明示承办与办理环节
-/
def check_c378060d1ceb_33 : Rule :=
  ⟨"秘书处起草关于各项工作报告的决议草案，经各代表团全体会议讨论后，提请主席团会议审议，", false, .presidium, "主席团", .decision, "决定提请省人民代表大会全体会议表决"⟩
theorem rule_c378060d1ceb_33 (e : Evidence) :
    review check_c378060d1ceb_33 e = .matched ↔ confirmed check_c378060d1ceb_33 e :=
  matched_iff check_c378060d1ceb_33 e
example : tests check_c378060d1ceb_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十八条（节选）　或者由主席团提出建议，
明示承办与办理环节
-/
def check_c378060d1ceb_48 : Rule :=
  ⟨"或者", false, .presidium, "主席团", .drafting, "提出建议"⟩
theorem rule_c378060d1ceb_48 (e : Evidence) :
    review check_c378060d1ceb_48 e = .matched ↔ confirmed check_c378060d1ceb_48 e :=
  matched_iff check_c378060d1ceb_48 e
example : tests check_c378060d1ceb_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十九条（节选）　罢免案提交省人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者省人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_c378060d1ceb_49 : Rule :=
  ⟨"罢免案提交省人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者省人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_c378060d1ceb_49 (e : Evidence) :
    review check_c378060d1ceb_49 e = .matched ↔ confirmed check_c378060d1ceb_49 e :=
  matched_iff check_c378060d1ceb_49 e
example : tests check_c378060d1ceb_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表职务，被原选举单位罢免的，其省人民代表大会常务委员会组成人员和专门委员会成员的职务相应撤销，由主席团予以公告；
明示承办与办理环节
-/
def check_c378060d1ceb_50 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表职务，被原选举单位罢免的，其省人民代表大会常务委员会组成人员和专门委员会成员的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_c378060d1ceb_50 (e : Evidence) :
    review check_c378060d1ceb_50 e = .matched ↔ confirmed check_c378060d1ceb_50 e :=
  matched_iff check_c378060d1ceb_50 e
example : tests check_c378060d1ceb_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十六条（节选）　违反本条例第三十七条、第四十条规定，政府设立的研究开发机构、高等院校未按照规定对有关人员给予奖励的，由其主管部门责令限期改正；
明示承办与办理环节
-/
def check_5ba7229fe39b_46 : Rule :=
  ⟨"违反本条例第三十七条、第四十条规定，政府设立的研究开发机构、高等院校未按照规定对有关人员给予奖励的，", false, .department, "其主管部门", .order, "责令限期改正"⟩
theorem rule_5ba7229fe39b_46 (e : Evidence) :
    review check_5ba7229fe39b_46 e = .matched ↔ confirmed check_5ba7229fe39b_46 e :=
  matched_iff check_5ba7229fe39b_46 e
example : tests check_5ba7229fe39b_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第十七条（节选）　被征收房屋的价值，由具有相应资质的房地产价格评估机构评估确定。
明示承办与办理环节
-/
def check_384a6841e707_17 : Rule :=
  ⟨"被征收房屋的价值，", false, .agency, "具有相应资质的房地产价格评估机构", .supervision, "评估确定"⟩
theorem rule_384a6841e707_17 (e : Evidence) :
    review check_384a6841e707_17 e = .matched ↔ confirmed check_384a6841e707_17 e :=
  matched_iff check_384a6841e707_17 e
example : tests check_384a6841e707_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十条（节选）　鉴定撤销原估价结果的，鉴定费用由原房地产价格评估机构承担。
明示承办与办理环节
-/
def check_384a6841e707_20 : Rule :=
  ⟨"鉴定撤销原估价结果的，鉴定费用", false, .agency, "原房地产价格评估机构", .operation, "承担"⟩
theorem rule_384a6841e707_20 (e : Evidence) :
    review check_384a6841e707_20 e = .matched ↔ confirmed check_384a6841e707_20 e :=
  matched_iff check_384a6841e707_20 e
example : tests check_384a6841e707_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十八条（节选）　其中，施工单位由项目组织实施单位确定，
明示承办与办理环节
-/
def check_0c33a0f57465_18 : Rule :=
  ⟨"其中，施工单位", false, .organization, "项目组织", .operation, "实施单位确定"⟩
theorem rule_0c33a0f57465_18 (e : Evidence) :
    review check_0c33a0f57465_18 e = .matched ↔ confirmed check_0c33a0f57465_18 e :=
  matched_iff check_0c33a0f57465_18 e
example : tests check_0c33a0f57465_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十一条（节选）　开展土地监察和办案所需的经费，由土地管理部门报请同级财政部门核拨。
明示承办与办理环节
-/
def check_148161758c79_31 : Rule :=
  ⟨"开展土地监察和办案所需的经费，", false, .department, "土地管理部门", .submission, "报请同级财政部门核拨"⟩
theorem rule_148161758c79_31 (e : Evidence) :
    review check_148161758c79_31 e = .matched ↔ confirmed check_148161758c79_31 e :=
  matched_iff check_148161758c79_31 e
example : tests check_148161758c79_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十三条（节选）　未按批准文件规定的出让条件出让国有土地使用权，出让行为无效，对有关责任人员按管理权限给予行政处分，占用的土地由土地管理部门依法处理。
明示承办与办理环节
-/
def check_148161758c79_33 : Rule :=
  ⟨"未按批准文件规定的出让条件出让国有土地使用权，出让行为无效，对有关责任人员按管理权限给予行政处分，占用的土地", false, .department, "土地管理部门", .response, "依法处理"⟩
theorem rule_148161758c79_33 (e : Evidence) :
    review check_148161758c79_33 e = .matched ↔ confirmed check_148161758c79_33 e :=
  matched_iff check_148161758c79_33 e
example : tests check_148161758c79_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十四条（节选）　未依法办理使用土地审批手续或未缴清土地使用权出让金而核发土地使用权证书的，土地使用权证书无效，并予以注销，对有关责任人员按管理权限给予行政处分，占用的土地由土地管理部门依法处理。
明示承办与办理环节
-/
def check_148161758c79_34 : Rule :=
  ⟨"未依法办理使用土地审批手续或未缴清土地使用权出让金而核发土地使用权证书的，土地使用权证书无效，并予以注销，对有关责任人员按管理权限给予行政处分，占用的土地", false, .department, "土地管理部门", .response, "依法处理"⟩
theorem rule_148161758c79_34 (e : Evidence) :
    review check_148161758c79_34 e = .matched ↔ confirmed check_148161758c79_34 e :=
  matched_iff check_148161758c79_34 e
example : tests check_148161758c79_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十条（节选）　省国土空间总体规划由省人民政府组织编制，
明示承办与办理环节
-/
def check_e17812b3f9ad_10 : Rule :=
  ⟨"省国土空间总体规划", false, .government, "省人民政府", .operation, "组织编制"⟩
theorem rule_e17812b3f9ad_10 (e : Evidence) :
    review check_e17812b3f9ad_10 e = .matched ↔ confirmed check_e17812b3f9ad_10 e :=
  matched_iff check_e17812b3f9ad_10 e
example : tests check_e17812b3f9ad_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十七条（节选）　省人民代表大会通过的地方性法规由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_c36d7bfedabb_27 : Rule :=
  ⟨"省人民代表大会通过的地方性法规", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_c36d7bfedabb_27 (e : Evidence) :
    review check_c36d7bfedabb_27 e = .matched ↔ confirmed check_c36d7bfedabb_27 e :=
  matched_iff check_c36d7bfedabb_27 e
example : tests check_c36d7bfedabb_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十七条（节选）　省人民代表大会及其常务委员会制定的地方性法规的规定，需要进一步明确具体含义，或者地方性法规制定后出现新的情况，需要明确适用地方性法规依据的，由省人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_c36d7bfedabb_87 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规的规定，需要进一步明确具体含义，或者地方性法规制定后出现新的情况，需要明确适用地方性法规依据的，", false, .standing, "省人民代表大会常务委员会", .response, "解释"⟩
theorem rule_c36d7bfedabb_87 (e : Evidence) :
    review check_c36d7bfedabb_87 e = .matched ↔ confirmed check_c36d7bfedabb_87 e :=
  matched_iff check_c36d7bfedabb_87 e
example : tests check_c36d7bfedabb_87 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第四条（节选）　基本农田保护工作实行政府领导任期目标责任制，并由上一级人民政府监督实施。
明示承办与办理环节
-/
def check_f3076c6bc4a3_4 : Rule :=
  ⟨"基本农田保护工作实行政府领导任期目标责任制，并", false, .government, "上一级人民政府", .supervision, "监督实施"⟩
theorem rule_f3076c6bc4a3_4 (e : Evidence) :
    review check_f3076c6bc4a3_4 e = .matched ↔ confirmed check_f3076c6bc4a3_4 e :=
  matched_iff check_f3076c6bc4a3_4 e
example : tests check_f3076c6bc4a3_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十五条（节选）　工会专职工作人员的工资、奖励、补贴，由所在单位支付，
明示承办与办理环节
-/
def check_685ed0246023_35 : Rule :=
  ⟨"工会专职工作人员的工资、奖励、补贴，", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_685ed0246023_35 (e : Evidence) :
    review check_685ed0246023_35 e = .matched ↔ confirmed check_685ed0246023_35 e :=
  matched_iff check_685ed0246023_35 e
example : tests check_685ed0246023_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十四条（节选）　逾期仍不具备安全生产条件的，由安全生产监督管理部门提请县级以上人民政府决定责令停产整顿或者由地质矿产主管部门吊销其采矿许可证，
明示承办与办理环节
-/
def check_faaa796157c7_44 : Rule :=
  ⟨"逾期仍不具备安全生产条件的，", false, .department, "安全生产监督管理部门", .submission, "提请县级以上人民政府决定责令停产整顿或者由地质矿产主管部门吊销其采矿许可证"⟩
theorem rule_faaa796157c7_44 (e : Evidence) :
    review check_faaa796157c7_44 e = .matched ↔ confirmed check_faaa796157c7_44 e :=
  matched_iff check_faaa796157c7_44 e
example : tests check_faaa796157c7_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第四十一条（节选）　违反本条例第十三条规定的，由有关部门责令其改正，
明示承办与办理环节
-/
def check_adda88e9c657_41 : Rule :=
  ⟨"违反本条例第十三条规定的，", false, .department, "有关部门", .order, "责令其改正"⟩
theorem rule_adda88e9c657_41 (e : Evidence) :
    review check_adda88e9c657_41 e = .matched ↔ confirmed check_adda88e9c657_41 e :=
  matched_iff check_adda88e9c657_41 e
example : tests check_adda88e9c657_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十八条（节选）　违反本条例第十九条规定的，由县级以上人民政府广播电视主管部门责令其限期整顿，
明示承办与办理环节
-/
def check_572cf33c114c_38 : Rule :=
  ⟨"违反本条例第十九条规定的，", false, .department, "县级以上人民政府广播电视主管部门", .order, "责令其限期整顿"⟩
theorem rule_572cf33c114c_38 (e : Evidence) :
    review check_572cf33c114c_38 e = .matched ↔ confirmed check_572cf33c114c_38 e :=
  matched_iff check_572cf33c114c_38 e
example : tests check_572cf33c114c_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第三十八条（节选）　工程勘察设计单位申报资质等级弄虚作假的，由县级以上建设行政主管部门取消其申报资格，
明示承办与办理环节
-/
def check_9a4dde59e5ff_38 : Rule :=
  ⟨"工程勘察设计单位申报资质等级弄虚作假的，", false, .department, "县级以上建设行政主管部门", .response, "取消其申报资格"⟩
theorem rule_9a4dde59e5ff_38 (e : Evidence) :
    review check_9a4dde59e5ff_38 e = .matched ↔ confirmed check_9a4dde59e5ff_38 e :=
  matched_iff check_9a4dde59e5ff_38 e
example : tests check_9a4dde59e5ff_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十四条（节选）　违反本条例第十七条规定，县级以上人民政府有关主管部门擅自发布地方标准的，由省标准化主管部门责令其及时撤回、消除影响。
明示承办与办理环节
-/
def check_93dc882ded32_54 : Rule :=
  ⟨"违反本条例第十七条规定，县级以上人民政府有关主管部门擅自发布地方标准的，", false, .department, "省标准化主管部门", .order, "责令其及时撤回、消除影响"⟩
theorem rule_93dc882ded32_54 (e : Evidence) :
    review check_93dc882ded32_54 e = .matched ↔ confirmed check_93dc882ded32_54 e :=
  matched_iff check_93dc882ded32_54 e
example : tests check_93dc882ded32_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第五十三条（节选）　本条例规定的吊销计量认证合格证书、监督检验确认证书的行政处理，由核发证书的行政机关作出决定。
明示承办与办理环节
-/
def check_07db8d648960_53 : Rule :=
  ⟨"本条例规定的吊销计量认证合格证书、监督检验确认证书的行政处理，", false, .body, "核发证书的行政机关", .decision, "作出决定"⟩
theorem rule_07db8d648960_53 (e : Evidence) :
    review check_07db8d648960_53 e = .matched ↔ confirmed check_07db8d648960_53 e :=
  matched_iff check_07db8d648960_53 e
example : tests check_07db8d648960_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十五条（节选）　违反本条例规定，将应当火化的遗体土葬的，由死者生前居住地的民政部门责令自行改正；
明示承办与办理环节
-/
def check_a5d48e7916ba_35 : Rule :=
  ⟨"违反本条例规定，将应当火化的遗体土葬的，", false, .department, "死者生前居住地的民政部门", .order, "责令自行改正"⟩
theorem rule_a5d48e7916ba_35 (e : Evidence) :
    review check_a5d48e7916ba_35 e = .matched ↔ confirmed check_a5d48e7916ba_35 e :=
  matched_iff check_a5d48e7916ba_35 e
example : tests check_a5d48e7916ba_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十六条（节选）　违反本条例规定，将骨灰装棺土葬或者建造宗族墓地、家族墓地，在公墓、乡村骨灰存放处、乡村公益性墓地以外的地方建造坟墓的，由民政部门责令当事人限期改正，
明示承办与办理环节
-/
def check_a5d48e7916ba_36 : Rule :=
  ⟨"违反本条例规定，将骨灰装棺土葬或者建造宗族墓地、家族墓地，在公墓、乡村骨灰存放处、乡村公益性墓地以外的地方建造坟墓的，", false, .department, "民政部门", .order, "责令当事人限期改正"⟩
theorem rule_a5d48e7916ba_36 (e : Evidence) :
    review check_a5d48e7916ba_36 e = .matched ↔ confirmed check_a5d48e7916ba_36 e :=
  matched_iff check_a5d48e7916ba_36 e
example : tests check_a5d48e7916ba_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十九条（节选）　在殡葬活动中违反土地管理、规划、林业等法律、法规的，分别由有关部门依法处理。
明示承办与办理环节
-/
def check_a5d48e7916ba_49 : Rule :=
  ⟨"在殡葬活动中违反土地管理、规划、林业等法律、法规的，分别", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_a5d48e7916ba_49 (e : Evidence) :
    review check_a5d48e7916ba_49 e = .matched ↔ confirmed check_a5d48e7916ba_49 e :=
  matched_iff check_a5d48e7916ba_49 e
example : tests check_a5d48e7916ba_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十六条（节选）　民生实事候选项目由大会主席团提请大会全体会议差额票决。
明示承办与办理环节
-/
def check_c7aa86c76a68_16 : Rule :=
  ⟨"民生实事候选项目", false, .presidium, "大会主席团", .submission, "提请大会全体会议差额票决"⟩
theorem rule_c7aa86c76a68_16 (e : Evidence) :
    review check_c7aa86c76a68_16 e = .matched ↔ confirmed check_c7aa86c76a68_16 e :=
  matched_iff check_c7aa86c76a68_16 e
example : tests check_c7aa86c76a68_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十八条（节选）　大会全体会议票决确定的民生实事项目，由大会主席团予以公告。
明示承办与办理环节
-/
def check_c7aa86c76a68_18 : Rule :=
  ⟨"大会全体会议票决确定的民生实事项目，", false, .presidium, "大会主席团", .publication, "予以公告"⟩
theorem rule_c7aa86c76a68_18 (e : Evidence) :
    review check_c7aa86c76a68_18 e = .matched ↔ confirmed check_c7aa86c76a68_18 e :=
  matched_iff check_c7aa86c76a68_18 e
example : tests check_c7aa86c76a68_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十八条（节选）　省级河道入海河段的河海分界线，由省人民政府划定并公布；
明示承办与办理环节
-/
def check_0f4c5c2f849f_18 : Rule :=
  ⟨"省级河道入海河段的河海分界线，", false, .government, "省人民政府", .decision, "划定并公布"⟩
theorem rule_0f4c5c2f849f_18 (e : Evidence) :
    review check_0f4c5c2f849f_18 e = .matched ↔ confirmed check_0f4c5c2f849f_18 e :=
  matched_iff check_0f4c5c2f849f_18 e
example : tests check_0f4c5c2f849f_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十条（节选）　海域使用权依法转让、抵押、继承的，由原登记机关办理变更、抵押登记手续。
明示承办与办理环节
-/
def check_9f30a973ea2c_30 : Rule :=
  ⟨"海域使用权依法转让、抵押、继承的，", false, .body, "原登记机关", .operation, "办理变更、抵押登记手续"⟩
theorem rule_9f30a973ea2c_30 (e : Evidence) :
    review check_9f30a973ea2c_30 e = .matched ↔ confirmed check_9f30a973ea2c_30 e :=
  matched_iff check_9f30a973ea2c_30 e
example : tests check_9f30a973ea2c_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十六条（节选）　本条例施行前已经取得海域使用权的填海项目，海域使用权证书换发国有土地使用权证书的具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_9f30a973ea2c_36 : Rule :=
  ⟨"本条例施行前已经取得海域使用权的填海项目，海域使用权证书换发国有土地使用权证书的具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_9f30a973ea2c_36 (e : Evidence) :
    review check_9f30a973ea2c_36 e = .matched ↔ confirmed check_9f30a973ea2c_36 e :=
  matched_iff check_9f30a973ea2c_36 e
example : tests check_9f30a973ea2c_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十八条（节选）　设区的市、县（市）国土资源主管部门对申请人按照本条例第三十六条规定提出的换发材料进行审查后，应当报同级人民政府，由同级人民政府登记，
明示承办与办理环节
-/
def check_9f30a973ea2c_38 : Rule :=
  ⟨"设区的市、县（市）国土资源主管部门对申请人按照本条例第三十六条规定提出的换发材料进行审查后，应当报同级人民政府，", false, .government, "同级人民政府", .operation, "登记"⟩
theorem rule_9f30a973ea2c_38 (e : Evidence) :
    review check_9f30a973ea2c_38 e = .matched ↔ confirmed check_9f30a973ea2c_38 e :=
  matched_iff check_9f30a973ea2c_38 e
example : tests check_9f30a973ea2c_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十三条（节选）　造成国家渔业资源损失的，由县级以上人民政府渔业行政主管部门责令赔偿。
明示承办与办理环节
-/
def check_1ff1733f35b3_63 : Rule :=
  ⟨"造成国家渔业资源损失的，", false, .department, "县级以上人民政府渔业行政主管部门", .order, "责令赔偿"⟩
theorem rule_1ff1733f35b3_63 (e : Evidence) :
    review check_1ff1733f35b3_63 e = .matched ↔ confirmed check_1ff1733f35b3_63 e :=
  matched_iff check_1ff1733f35b3_63 e
example : tests check_1ff1733f35b3_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第四十五条（节选）　雇用不符合从业条件的非职务船员上船作业的，由渔政渔港监督管理机构责令船舶经营者限期清退，
明示承办与办理环节
-/
def check_2b02537c1054_45 : Rule :=
  ⟨"雇用不符合从业条件的非职务船员上船作业的，", false, .agency, "渔政渔港监督管理机构", .order, "责令船舶经营者限期清退"⟩
theorem rule_2b02537c1054_45 (e : Evidence) :
    review check_2b02537c1054_45 e = .matched ↔ confirmed check_2b02537c1054_45 e :=
  matched_iff check_2b02537c1054_45 e
example : tests check_2b02537c1054_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十七条（节选）　电力线路保护区与铁路线路安全保护区、公路建筑控制区、河道管理范围、水利工程管理和保护范围、航道保护范围或者石油天然气管道等重要设施保护范围重叠的，由县级以上人民政府组织相关部门依照法律、法规的规定协商划定相应保护区、控制区、管理和保护范围并公告。
明示承办与办理环节
-/
def check_db3c70e51283_67 : Rule :=
  ⟨"电力线路保护区与铁路线路安全保护区、公路建筑控制区、河道管理范围、水利工程管理和保护范围、航道保护范围或者石油天然气管道等重要设施保护范围重叠的，", false, .government, "县级以上人民政府", .operation, "组织相关部门依照法律、法规的规定协商划定相应保护区、控制区、管理和保护范围并公告"⟩
theorem rule_db3c70e51283_67 (e : Evidence) :
    review check_db3c70e51283_67 e = .matched ↔ confirmed check_db3c70e51283_67 e :=
  matched_iff check_db3c70e51283_67 e
example : tests check_db3c70e51283_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四十四条（节选）　违反本条例第三十三条、第三十七条第一款、第三十八条的规定，未按规定采取清除、修复、更换、重置等措施的，由航道主管部门责令限期履行；
明示承办与办理环节
-/
def check_ca370df2a79b_44 : Rule :=
  ⟨"违反本条例第三十三条、第三十七条第一款、第三十八条的规定，未按规定采取清除、修复、更换、重置等措施的，", false, .department, "航道主管部门", .order, "责令限期履行"⟩
theorem rule_ca370df2a79b_44 (e : Evidence) :
    review check_ca370df2a79b_44 e = .matched ↔ confirmed check_ca370df2a79b_44 e :=
  matched_iff check_ca370df2a79b_44 e
example : tests check_ca370df2a79b_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第五十二条（节选）　风景名胜区因自然灾害、人为破坏等原因导致达不到设立标准且无法恢复的，国家级风景名胜区可以由省人民政府提请国务院撤销，
可选承办与办理环节
-/
def check_5e3d94522811_52 : Rule :=
  ⟨"风景名胜区因自然灾害、人为破坏等原因导致达不到设立标准且无法恢复的，国家级风景名胜区可以", true, .government, "省人民政府", .submission, "提请国务院撤销"⟩
theorem rule_5e3d94522811_52 (e : Evidence) :
    review check_5e3d94522811_52 e = .matched ↔ confirmed check_5e3d94522811_52 e :=
  matched_iff check_5e3d94522811_52 e
example : tests check_5e3d94522811_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
