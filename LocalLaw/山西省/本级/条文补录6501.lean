import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第六条（节选）　乡镇人民代表大会每届第一次会议，应当在本届人民代表大会代表选举完成后的两个月内举行，由乡镇的上届最后一次人民代表大会主席团召集。
明示承办与办理环节
-/
def check_adb3eff7335a_6 : Rule :=
  ⟨"乡镇人民代表大会每届第一次会议，应当在本届人民代表大会代表选举完成后的两个月内举行，", false, .presidium, "乡镇的上届最后一次人民代表大会主席团", .operation, "召集"⟩
theorem rule_adb3eff7335a_6 (e : Evidence) :
    review check_adb3eff7335a_6 e = .matched ↔ confirmed check_adb3eff7335a_6 e :=
  matched_iff check_adb3eff7335a_6 e
example : tests check_adb3eff7335a_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十五条（节选）　乡镇人民代表大会每次会议举行预备会议，由乡镇的上次人民代表大会主席团主持。
明示承办与办理环节
-/
def check_adb3eff7335a_15 : Rule :=
  ⟨"乡镇人民代表大会每次会议举行预备会议，", false, .presidium, "乡镇的上次人民代表大会主席团", .operation, "主持"⟩
theorem rule_adb3eff7335a_15 (e : Evidence) :
    review check_adb3eff7335a_15 e = .matched ↔ confirmed check_adb3eff7335a_15 e :=
  matched_iff check_adb3eff7335a_15 e
example : tests check_adb3eff7335a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十六条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_adb3eff7335a_26 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_adb3eff7335a_26 (e : Evidence) :
    review check_adb3eff7335a_26 e = .matched ↔ confirmed check_adb3eff7335a_26 e :=
  matched_iff check_adb3eff7335a_26 e
example : tests check_adb3eff7335a_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十二条（节选）　补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
明示承办与办理环节
-/
def check_adb3eff7335a_42 : Rule :=
  ⟨"补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，", false, .presidium, "主席团", .publication, "公布代表名单"⟩
theorem rule_adb3eff7335a_42 (e : Evidence) :
    review check_adb3eff7335a_42 e = .matched ↔ confirmed check_adb3eff7335a_42 e :=
  matched_iff check_adb3eff7335a_42 e
example : tests check_adb3eff7335a_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第七条（节选）　代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_0e2a86c0d302_7 : Rule :=
  ⟨"代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_0e2a86c0d302_7 (e : Evidence) :
    review check_0e2a86c0d302_7 e = .matched ↔ confirmed check_0e2a86c0d302_7 e :=
  matched_iff check_0e2a86c0d302_7 e
example : tests check_0e2a86c0d302_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十三条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_0e2a86c0d302_13 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_0e2a86c0d302_13 (e : Evidence) :
    review check_0e2a86c0d302_13 e = .matched ↔ confirmed check_0e2a86c0d302_13 e :=
  matched_iff check_0e2a86c0d302_13 e
example : tests check_0e2a86c0d302_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十二条（节选）　如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后进行选举。
明示承办与办理环节
-/
def check_0e2a86c0d302_42 : Rule :=
  ⟨"如果提名的候选人人数符合选举办法规定的差额数，", false, .presidium, "主席团", .submission, "提交代表酝酿、讨论后进行选举"⟩
theorem rule_0e2a86c0d302_42 (e : Evidence) :
    review check_0e2a86c0d302_42 e = .matched ↔ confirmed check_0e2a86c0d302_42 e :=
  matched_iff check_0e2a86c0d302_42 e
example : tests check_0e2a86c0d302_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十七条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_0e2a86c0d302_47 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_0e2a86c0d302_47 (e : Evidence) :
    review check_0e2a86c0d302_47 e = .matched ↔ confirmed check_0e2a86c0d302_47 e :=
  matched_iff check_0e2a86c0d302_47 e
example : tests check_0e2a86c0d302_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十三条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_0e2a86c0d302_63 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_0e2a86c0d302_63 (e : Evidence) :
    review check_0e2a86c0d302_63 e = .matched ↔ confirmed check_0e2a86c0d302_63 e :=
  matched_iff check_0e2a86c0d302_63 e
example : tests check_0e2a86c0d302_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十七条（节选）　企业因职工方协商代表参与工资集体协商，降低其工资及福利待遇的，由县级以上人民政府劳动行政部门责令限期支付，
明示承办与办理环节
-/
def check_fa111cf5f5b2_37 : Rule :=
  ⟨"企业因职工方协商代表参与工资集体协商，降低其工资及福利待遇的，", false, .department, "县级以上人民政府劳动行政部门", .order, "责令限期支付"⟩
theorem rule_fa111cf5f5b2_37 (e : Evidence) :
    review check_fa111cf5f5b2_37 e = .matched ↔ confirmed check_fa111cf5f5b2_37 e :=
  matched_iff check_fa111cf5f5b2_37 e
example : tests check_fa111cf5f5b2_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第十二条（节选）　公共体育设施确需改变性质和用途的，须由当地人民政府征得上一级人民政府体育行政部门同意，
明示承办与办理环节
-/
def check_abbdf6758f1d_12 : Rule :=
  ⟨"公共体育设施确需改变性质和用途的，须", false, .department, "当地人民政府征得上一级人民政府体育行政部门", .approval, "同意"⟩
theorem rule_abbdf6758f1d_12 (e : Evidence) :
    review check_abbdf6758f1d_12 e = .matched ↔ confirmed check_abbdf6758f1d_12 e :=
  matched_iff check_abbdf6758f1d_12 e
example : tests check_abbdf6758f1d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十八条（节选）　违反本条例规定，在实行禁牧、休牧的范围和期限内放牧的，由县级以上人民政府林业和草原部门责令停止放牧，
明示承办与办理环节
-/
def check_a060a236c9e1_38 : Rule :=
  ⟨"违反本条例规定，在实行禁牧、休牧的范围和期限内放牧的，", false, .department, "县级以上人民政府林业和草原部门", .order, "责令停止放牧"⟩
theorem rule_a060a236c9e1_38 (e : Evidence) :
    review check_a060a236c9e1_38 e = .matched ↔ confirmed check_a060a236c9e1_38 e :=
  matched_iff check_a060a236c9e1_38 e
example : tests check_a060a236c9e1_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十一条（节选）　固定资产投资类信息化项目的审批、核准或者备案，按照国家和省有关固定资产投资项目管理规定，由政府投资主管部门办理，
明示承办与办理环节
-/
def check_5116096802ad_11 : Rule :=
  ⟨"固定资产投资类信息化项目的审批、核准或者备案，按照国家和省有关固定资产投资项目管理规定，", false, .department, "政府投资主管部门", .operation, "办理"⟩
theorem rule_5116096802ad_11 (e : Evidence) :
    review check_5116096802ad_11 e = .matched ↔ confirmed check_5116096802ad_11 e :=
  matched_iff check_5116096802ad_11 e
example : tests check_5116096802ad_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十三条（节选）　申报省级历史文化名城、街区，由所在地设区的市人民政府提出申请，
明示承办与办理环节
-/
def check_19d203796cb7_13 : Rule :=
  ⟨"申报省级历史文化名城、街区，", false, .government, "所在地设区的市人民政府", .drafting, "提出申请"⟩
theorem rule_19d203796cb7_13 (e : Evidence) :
    review check_19d203796cb7_13 e = .matched ↔ confirmed check_19d203796cb7_13 e :=
  matched_iff check_19d203796cb7_13 e
example : tests check_19d203796cb7_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十八条（节选）　乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_4d4f4eb0ccae_58 : Rule :=
  ⟨"乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_4d4f4eb0ccae_58 (e : Evidence) :
    review check_4d4f4eb0ccae_58 e = .matched ↔ confirmed check_4d4f4eb0ccae_58 e :=
  matched_iff check_4d4f4eb0ccae_58 e
example : tests check_4d4f4eb0ccae_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十条（节选）　县级以上人民代表大会常务委员会组成人员，县级以上的各级人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告，
明示承办与办理环节
-/
def check_4d4f4eb0ccae_60 : Rule :=
  ⟨"县级以上人民代表大会常务委员会组成人员，县级以上的各级人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_4d4f4eb0ccae_60 (e : Evidence) :
    review check_4d4f4eb0ccae_60 e = .matched ↔ confirmed check_4d4f4eb0ccae_60 e :=
  matched_iff check_4d4f4eb0ccae_60 e
example : tests check_4d4f4eb0ccae_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四十二条（节选）　复核评估费用由原房地产价格评估机构承担；
明示承办与办理环节
-/
def check_26b4a3b2de48_42 : Rule :=
  ⟨"复核评估费用", false, .agency, "原房地产价格评估机构", .operation, "承担"⟩
theorem rule_26b4a3b2de48_42 (e : Evidence) :
    review check_26b4a3b2de48_42 e = .matched ↔ confirmed check_26b4a3b2de48_42 e :=
  matched_iff check_26b4a3b2de48_42 e
example : tests check_26b4a3b2de48_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十条（节选）　使用省耕地开发项目专项资金整治土地形成的新增耕地指标，由省人民政府国土资源主管部门统一管理,在本省行政区域内通过有偿方式流转，
明示承办与办理环节
-/
def check_eda67111f45a_30 : Rule :=
  ⟨"使用省耕地开发项目专项资金整治土地形成的新增耕地指标，", false, .department, "省人民政府国土资源主管部门", .operation, "统一管理,在本省行政区域内通过有偿方式流转"⟩
theorem rule_eda67111f45a_30 (e : Evidence) :
    review check_eda67111f45a_30 e = .matched ↔ confirmed check_eda67111f45a_30 e :=
  matched_iff check_eda67111f45a_30 e
example : tests check_eda67111f45a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十四条（节选）　设区的市的人民代表大会及其常务委员会制定的法规和对法规作出的立法解释，由该市的人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_5801dd930fe3_74 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的法规和对法规作出的立法解释，", false, .standing, "该市的人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_5801dd930fe3_74 (e : Evidence) :
    review check_5801dd930fe3_74 e = .matched ↔ confirmed check_5801dd930fe3_74 e :=
  matched_iff check_5801dd930fe3_74 e
example : tests check_5801dd930fe3_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第五条（节选）　因采矿、工程建设等人为活动引发的地质灾害，由责任单位负责治理，
明示承办与办理环节
-/
def check_97375abc40cf_5 : Rule :=
  ⟨"因采矿、工程建设等人为活动引发的地质灾害，", false, .unit, "责任单位", .operation, "负责治理"⟩
theorem rule_97375abc40cf_5 (e : Evidence) :
    review check_97375abc40cf_5 e = .matched ↔ confirmed check_97375abc40cf_5 e :=
  matched_iff check_97375abc40cf_5 e
example : tests check_97375abc40cf_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第三十二条（节选）　违反本条例规定，采矿企业不支付避让搬迁费用的，由县级人民政府责令其限期支付。
明示承办与办理环节
-/
def check_97375abc40cf_32 : Rule :=
  ⟨"违反本条例规定，采矿企业不支付避让搬迁费用的，", false, .government, "县级人民政府", .order, "责令其限期支付"⟩
theorem rule_97375abc40cf_32 (e : Evidence) :
    review check_97375abc40cf_32 e = .matched ↔ confirmed check_97375abc40cf_32 e :=
  matched_iff check_97375abc40cf_32 e
example : tests check_97375abc40cf_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第四十一条（节选）　本条例具体应用中的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_30a492a1f802_41 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_30a492a1f802_41 (e : Evidence) :
    review check_30a492a1f802_41 e = .matched ↔ confirmed check_30a492a1f802_41 e :=
  matched_iff check_30a492a1f802_41 e
example : tests check_30a492a1f802_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十六条（节选）　违反本条例第十二条第一款规定，转让房地产的，由县级以上人民政府土地行政主管部门责令缴纳土地使用权出让金，
明示承办与办理环节
-/
def check_f9c337ff9d6b_46 : Rule :=
  ⟨"违反本条例第十二条第一款规定，转让房地产的，", false, .department, "县级以上人民政府土地行政主管部门", .order, "责令缴纳土地使用权出让金"⟩
theorem rule_f9c337ff9d6b_46 (e : Evidence) :
    review check_f9c337ff9d6b_46 e = .matched ↔ confirmed check_f9c337ff9d6b_46 e :=
  matched_iff check_f9c337ff9d6b_46 e
example : tests check_f9c337ff9d6b_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第三十一条（节选）　外来投资者采取虚假投资或者其他违法手段骗取外来投资待遇的，由相关主管部门取消其待遇，
明示承办与办理环节
-/
def check_830139da6ce9_31 : Rule :=
  ⟨"外来投资者采取虚假投资或者其他违法手段骗取外来投资待遇的，", false, .department, "相关主管部门", .response, "取消其待遇"⟩
theorem rule_830139da6ce9_31 (e : Evidence) :
    review check_830139da6ce9_31 e = .matched ↔ confirmed check_830139da6ce9_31 e :=
  matched_iff check_830139da6ce9_31 e
example : tests check_830139da6ce9_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十三条（节选）　人民代表大会财政经济委员会或者常务委员会有关工作机构对上一年度决算草案提出审查报告或者研究意见，由主任会议决定提请常务委员会审议，
明示承办与办理环节
-/
def check_3b4db355cb08_13 : Rule :=
  ⟨"人民代表大会财政经济委员会或者常务委员会有关工作机构对上一年度决算草案提出审查报告或者研究意见，", false, .meeting, "主任会议", .decision, "决定提请常务委员会审议"⟩
theorem rule_3b4db355cb08_13 (e : Evidence) :
    review check_3b4db355cb08_13 e = .matched ↔ confirmed check_3b4db355cb08_13 e :=
  matched_iff check_3b4db355cb08_13 e
example : tests check_3b4db355cb08_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十一条（节选）　产业工会和工会联合会专职工作人员的工资、奖励、补贴由其所依托的用人单位统一支付。
明示承办与办理环节
-/
def check_d71271ee31c6_21 : Rule :=
  ⟨"产业工会和工会联合会专职工作人员的工资、奖励、补贴", false, .unit, "其所依托的用人单位", .response, "统一支付"⟩
theorem rule_d71271ee31c6_21 (e : Evidence) :
    review check_d71271ee31c6_21 e = .matched ↔ confirmed check_d71271ee31c6_21 e :=
  matched_iff check_d71271ee31c6_21 e
example : tests check_d71271ee31c6_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第七条（节选）　国家所有林地和林地上的森林、林木的所有权按照国有林管理单位的管理层级，由同级不动产登记机构统一登记，
明示承办与办理环节
-/
def check_06e6f8ea9e51_7 : Rule :=
  ⟨"国家所有林地和林地上的森林、林木的所有权按照国有林管理单位的管理层级，", false, .agency, "同级不动产登记机构", .operation, "统一登记"⟩
theorem rule_06e6f8ea9e51_7 (e : Evidence) :
    review check_06e6f8ea9e51_7 e = .matched ↔ confirmed check_06e6f8ea9e51_7 e :=
  matched_iff check_06e6f8ea9e51_7 e
example : tests check_06e6f8ea9e51_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第三十一条（节选）　违反本条例规定，用人单位未在规定时限内为劳动者办理就业等登记手续的，由县级以上人民政府人力资源和社会保障行政部门责令限期办理。
明示承办与办理环节
-/
def check_6a0607183667_31 : Rule :=
  ⟨"违反本条例规定，用人单位未在规定时限内为劳动者办理就业等登记手续的，", false, .department, "县级以上人民政府人力资源和社会保障行政部门", .order, "责令限期办理"⟩
theorem rule_6a0607183667_31 (e : Evidence) :
    review check_6a0607183667_31 e = .matched ↔ confirmed check_6a0607183667_31 e :=
  matched_iff check_6a0607183667_31 e
example : tests check_6a0607183667_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十四条（节选）　招标代理机构违反本条例第九条、第十条第一款规定的，由有关行政监督部门责令改正，
明示承办与办理环节
-/
def check_18b91f7b3923_34 : Rule :=
  ⟨"招标代理机构违反本条例第九条、第十条第一款规定的，", false, .department, "有关行政监督部门", .order, "责令改正"⟩
theorem rule_18b91f7b3923_34 (e : Evidence) :
    review check_18b91f7b3923_34 e = .matched ↔ confirmed check_18b91f7b3923_34 e :=
  matched_iff check_18b91f7b3923_34 e
example : tests check_18b91f7b3923_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十六条（节选）　违反本条例规定，招标人未按照规定期限确定中标人，或者未按照规定期限退还投标人投标保证金的，由有关行政监督部门责令限期改正，
明示承办与办理环节
-/
def check_18b91f7b3923_36 : Rule :=
  ⟨"违反本条例规定，招标人未按照规定期限确定中标人，或者未按照规定期限退还投标人投标保证金的，", false, .department, "有关行政监督部门", .order, "责令限期改正"⟩
theorem rule_18b91f7b3923_36 (e : Evidence) :
    review check_18b91f7b3923_36 e = .matched ↔ confirmed check_18b91f7b3923_36 e :=
  matched_iff check_18b91f7b3923_36 e
example : tests check_18b91f7b3923_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第三十九条（节选）　建设工程项目未取得土地手续或者规划许可擅自开工建设的，由县级以上人民政府自然资源主管部门负责查处；
明示承办与办理环节
-/
def check_b7b396a2af4b_39 : Rule :=
  ⟨"建设工程项目未取得土地手续或者规划许可擅自开工建设的，", false, .department, "县级以上人民政府自然资源主管部门", .operation, "负责查处"⟩
theorem rule_b7b396a2af4b_39 (e : Evidence) :
    review check_b7b396a2af4b_39 e = .matched ↔ confirmed check_b7b396a2af4b_39 e :=
  matched_iff check_b7b396a2af4b_39 e
example : tests check_b7b396a2af4b_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十九条（节选）　本条例具体应用中的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_b38087747f40_49 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_b38087747f40_49 (e : Evidence) :
    review check_b38087747f40_49 e = .matched ↔ confirmed check_b38087747f40_49 e :=
  matched_iff check_b38087747f40_49 e
example : tests check_b38087747f40_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十一条（节选）　开发区更改名称、变更类型、调整区域、扩大区域或者撤销开发区的，由设区的市人民政府提出申请，
明示承办与办理环节
-/
def check_ce976d69f611_11 : Rule :=
  ⟨"开发区更改名称、变更类型、调整区域、扩大区域或者撤销开发区的，", false, .government, "设区的市人民政府", .drafting, "提出申请"⟩
theorem rule_ce976d69f611_11 (e : Evidence) :
    review check_ce976d69f611_11 e = .matched ↔ confirmed check_ce976d69f611_11 e :=
  matched_iff check_ce976d69f611_11 e
example : tests check_ce976d69f611_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第三十一条（节选）　本条例由山西省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_772230c88c82_31 : Rule :=
  ⟨"本条例", false, .standing, "山西省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_772230c88c82_31 (e : Evidence) :
    review check_772230c88c82_31 e = .matched ↔ confirmed check_772230c88c82_31 e :=
  matched_iff check_772230c88c82_31 e
example : tests check_772230c88c82_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十八条（节选）　本条例具体应用中的问题由省科学技术行政管理部门负责解释。
明示承办与办理环节
-/
def check_6dd7ebcc7278_38 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "省科学技术行政管理部门", .response, "负责解释"⟩
theorem rule_6dd7ebcc7278_38 (e : Evidence) :
    review check_6dd7ebcc7278_38 e = .matched ↔ confirmed check_6dd7ebcc7278_38 e :=
  matched_iff check_6dd7ebcc7278_38 e
example : tests check_6dd7ebcc7278_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十五条（节选）　全国重点文物保护单位和省级文物保护单位自核定公布之日起一年内，由省人民政府划定公布必要的保护范围，
明示承办与办理环节
-/
def check_b8ccdbd0218a_15 : Rule :=
  ⟨"全国重点文物保护单位和省级文物保护单位自核定公布之日起一年内，", false, .government, "省人民政府", .decision, "划定公布必要的保护范围"⟩
theorem rule_b8ccdbd0218a_15 (e : Evidence) :
    review check_b8ccdbd0218a_15 e = .matched ↔ confirmed check_b8ccdbd0218a_15 e :=
  matched_iff check_b8ccdbd0218a_15 e
example : tests check_b8ccdbd0218a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第二十二条（节选）　国有不可移动文物迁移异地保护或者拆除的，由所在地人民政府文物行政部门监督实施，
明示承办与办理环节
-/
def check_b8ccdbd0218a_22 : Rule :=
  ⟨"国有不可移动文物迁移异地保护或者拆除的，", false, .department, "所在地人民政府文物行政部门", .supervision, "监督实施"⟩
theorem rule_b8ccdbd0218a_22 (e : Evidence) :
    review check_b8ccdbd0218a_22 e = .matched ↔ confirmed check_b8ccdbd0218a_22 e :=
  matched_iff check_b8ccdbd0218a_22 e
example : tests check_b8ccdbd0218a_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十二条（节选）　补选由本届村民委员会主持，
明示承办与办理环节
-/
def check_f0dd1ae32a6b_52 : Rule :=
  ⟨"补选", false, .committee, "本届村民委员会", .operation, "主持"⟩
theorem rule_f0dd1ae32a6b_52 (e : Evidence) :
    review check_f0dd1ae32a6b_52 e = .matched ↔ confirmed check_f0dd1ae32a6b_52 e :=
  matched_iff check_f0dd1ae32a6b_52 e
example : tests check_f0dd1ae32a6b_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十六条（节选）　有第五十五条第一项规定行为的，由上一级人民政府责令有关县（市、区）、乡（镇）人民政府限期组织换届选举，
明示承办与办理环节
-/
def check_f0dd1ae32a6b_56 : Rule :=
  ⟨"有第五十五条第一项规定行为的，", false, .government, "上一级人民政府", .order, "责令有关县（市、区）、乡（镇）人民政府限期组织换届选举"⟩
theorem rule_f0dd1ae32a6b_56 (e : Evidence) :
    review check_f0dd1ae32a6b_56 e = .matched ↔ confirmed check_f0dd1ae32a6b_56 e :=
  matched_iff check_f0dd1ae32a6b_56 e
example : tests check_f0dd1ae32a6b_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十二条（节选）　省级审定通过的林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省林木品种审定委员会审核确认后，撤销审定，由省林业和草原主管部门发布公告，
明示承办与办理环节
-/
def check_a376b6d26471_12 : Rule :=
  ⟨"省级审定通过的林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省林木品种审定委员会审核确认后，撤销审定，", false, .department, "省林业和草原主管部门", .publication, "发布公告"⟩
theorem rule_a376b6d26471_12 (e : Evidence) :
    review check_a376b6d26471_12 e = .matched ↔ confirmed check_a376b6d26471_12 e :=
  matched_iff check_a376b6d26471_12 e
example : tests check_a376b6d26471_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第六条（节选）　民用建筑节能资金的使用和管理办法由同级人民政府制定。
明示承办与办理环节
-/
def check_fe8bf1208709_6 : Rule :=
  ⟨"民用建筑节能资金的使用和管理办法", false, .government, "同级人民政府", .drafting, "制定"⟩
theorem rule_fe8bf1208709_6 (e : Evidence) :
    review check_fe8bf1208709_6 e = .matched ↔ confirmed check_fe8bf1208709_6 e :=
  matched_iff check_fe8bf1208709_6 e
example : tests check_fe8bf1208709_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十六条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_01531b6967f5_26 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_01531b6967f5_26 (e : Evidence) :
    review check_01531b6967f5_26 e = .matched ↔ confirmed check_01531b6967f5_26 e :=
  matched_iff check_01531b6967f5_26 e
example : tests check_01531b6967f5_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十二条（节选）　超计划或者超定额取用水量，在原税额基础上依法加倍征收，具体办法由省人民政府确定。
明示承办与办理环节
-/
def check_1afa8a0a96d5_32 : Rule :=
  ⟨"超计划或者超定额取用水量，在原税额基础上依法加倍征收，具体办法", false, .government, "省人民政府", .decision, "确定"⟩
theorem rule_1afa8a0a96d5_32 (e : Evidence) :
    review check_1afa8a0a96d5_32 e = .matched ↔ confirmed check_1afa8a0a96d5_32 e :=
  matched_iff check_1afa8a0a96d5_32 e
example : tests check_1afa8a0a96d5_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十四条（节选）　依法划定的永久性生态公益林，由县级以上人民政府予以公告。
明示承办与办理环节
-/
def check_52ff6c746df4_14 : Rule :=
  ⟨"依法划定的永久性生态公益林，", false, .government, "县级以上人民政府", .publication, "予以公告"⟩
theorem rule_52ff6c746df4_14 (e : Evidence) :
    review check_52ff6c746df4_14 e = .matched ↔ confirmed check_52ff6c746df4_14 e :=
  matched_iff check_52ff6c746df4_14 e
example : tests check_52ff6c746df4_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第三十九条（节选）　违反本条例规定，擅自占用永久性生态公益林地，改变林地用途的，由县级以上人民政府林业主管部门责令限期恢复植被和林业生产条件，
明示承办与办理环节
-/
def check_52ff6c746df4_39 : Rule :=
  ⟨"违反本条例规定，擅自占用永久性生态公益林地，改变林地用途的，", false, .department, "县级以上人民政府林业主管部门", .order, "责令限期恢复植被和林业生产条件"⟩
theorem rule_52ff6c746df4_39 (e : Evidence) :
    review check_52ff6c746df4_39 e = .matched ↔ confirmed check_52ff6c746df4_39 e :=
  matched_iff check_52ff6c746df4_39 e
example : tests check_52ff6c746df4_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十五条（节选）　电力设施的建设应当符合国家行业标准和技术规范，与周围的建筑物、构筑物以及其他设施保持安全距离，需要拆除、迁移或者采取防护措施的，电力设施建设单位应当与建筑物、构筑物以及其他设施所有权人达成协议后方可施工，所需费用由电力设施建设单位承担。
明示承办与办理环节
-/
def check_4992678c1e0e_15 : Rule :=
  ⟨"电力设施的建设应当符合国家行业标准和技术规范，与周围的建筑物、构筑物以及其他设施保持安全距离，需要拆除、迁移或者采取防护措施的，电力设施建设单位应当与建筑物、构筑物以及其他设施所有权人达成协议后方可施工，所需费用", false, .unit, "电力设施建设单位", .operation, "承担"⟩
theorem rule_4992678c1e0e_15 (e : Evidence) :
    review check_4992678c1e0e_15 e = .matched ↔ confirmed check_4992678c1e0e_15 e :=
  matched_iff check_4992678c1e0e_15 e
example : tests check_4992678c1e0e_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十六条（节选）　确实需要对电力设施予以迁移或者采取防护措施的，建设单位应当与电力设施所有权人达成协议后方可施工，所需费用由建设单位承担。
明示承办与办理环节
-/
def check_4992678c1e0e_16 : Rule :=
  ⟨"确实需要对电力设施予以迁移或者采取防护措施的，建设单位应当与电力设施所有权人达成协议后方可施工，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_4992678c1e0e_16 (e : Evidence) :
    review check_4992678c1e0e_16 e = .matched ↔ confirmed check_4992678c1e0e_16 e :=
  matched_iff check_4992678c1e0e_16 e
example : tests check_4992678c1e0e_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第四十一条（节选）　牛、羊、鸡等其他畜禽的，由省人民政府农业农村主管部门统一规定。
明示承办与办理环节
-/
def check_0bf1c96b9d2f_41 : Rule :=
  ⟨"牛、羊、鸡等其他畜禽的，", false, .department, "省人民政府农业农村主管部门", .decision, "统一规定"⟩
theorem rule_0bf1c96b9d2f_41 (e : Evidence) :
    review check_0bf1c96b9d2f_41 e = .matched ↔ confirmed check_0bf1c96b9d2f_41 e :=
  matched_iff check_0bf1c96b9d2f_41 e
example : tests check_0bf1c96b9d2f_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十八条（节选）　违反本条例规定，超越批准的矿区范围开采的，由县级以上地质矿产主管部门责令退回本矿区范围内开采，
明示承办与办理环节
-/
def check_d758c040305c_38 : Rule :=
  ⟨"违反本条例规定，超越批准的矿区范围开采的，", false, .department, "县级以上地质矿产主管部门", .order, "责令退回本矿区范围内开采"⟩
theorem rule_d758c040305c_38 (e : Evidence) :
    review check_d758c040305c_38 e = .matched ↔ confirmed check_d758c040305c_38 e :=
  matched_iff check_d758c040305c_38 e
example : tests check_d758c040305c_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第四十六条（节选）　本条例具体应用中的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_d758c040305c_46 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_d758c040305c_46 (e : Evidence) :
    review check_d758c040305c_46 e = .matched ↔ confirmed check_d758c040305c_46 e :=
  matched_iff check_d758c040305c_46 e
example : tests check_d758c040305c_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第三十二条（节选）　本条例由山西省人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_8ebf19f43179_32 : Rule :=
  ⟨"本条例", false, .standing, "山西省人民代表大会常务委员会", .response, "解释"⟩
theorem rule_8ebf19f43179_32 (e : Evidence) :
    review check_8ebf19f43179_32 e = .matched ↔ confirmed check_8ebf19f43179_32 e :=
  matched_iff check_8ebf19f43179_32 e
example : tests check_8ebf19f43179_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第六条（节选）　省人民代表大会常务委员会任命的省高级人民法院审判委员会委员、庭长、副庭长、审判员，省高级人民法院派出的专门中级法院及其基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，在依照法定程序产生后，由省高级人民法院组织进行宪法宣誓。
明示承办与办理环节
-/
def check_547eb08acc24_6 : Rule :=
  ⟨"省人民代表大会常务委员会任命的省高级人民法院审判委员会委员、庭长、副庭长、审判员，省高级人民法院派出的专门中级法院及其基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，在依照法定程序产生后，", false, .court, "省高级人民法院", .operation, "组织进行宪法宣誓"⟩
theorem rule_547eb08acc24_6 (e : Evidence) :
    review check_547eb08acc24_6 e = .matched ↔ confirmed check_547eb08acc24_6 e :=
  matched_iff check_547eb08acc24_6 e
example : tests check_547eb08acc24_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第七条（节选）　省人民代表大会常务委员会任命的省人民检察院检察委员会委员、检察员，省人民检察院派出的专门检察分院及其基层检察院检察长、副检察长、检察委员会委员、检察员，在依照法定程序产生后，由省人民检察院组织进行宪法宣誓。
明示承办与办理环节
-/
def check_547eb08acc24_7 : Rule :=
  ⟨"省人民代表大会常务委员会任命的省人民检察院检察委员会委员、检察员，省人民检察院派出的专门检察分院及其基层检察院检察长、副检察长、检察委员会委员、检察员，在依照法定程序产生后，", false, .procuratorate, "省人民检察院", .operation, "组织进行宪法宣誓"⟩
theorem rule_547eb08acc24_7 (e : Evidence) :
    review check_547eb08acc24_7 e = .matched ↔ confirmed check_547eb08acc24_7 e :=
  matched_iff check_547eb08acc24_7 e
example : tests check_547eb08acc24_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第三十五条（节选）　本条例具体应用中的问题，由省技术监督行政部门负责解释。
明示承办与办理环节
-/
def check_e2127be64680_35 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省技术监督行政部门", .response, "负责解释"⟩
theorem rule_e2127be64680_35 (e : Evidence) :
    review check_e2127be64680_35 e = .matched ↔ confirmed check_e2127be64680_35 e :=
  matched_iff check_e2127be64680_35 e
example : tests check_e2127be64680_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第六条（节选）　同时设立人民代表大会有关专门委员会和常务委员会有关工作机构的，由常务委员会有关工作机构承担预算审查监督的具体工作。
明示承办与办理环节
-/
def check_b4b156ea0d40_6 : Rule :=
  ⟨"同时设立人民代表大会有关专门委员会和常务委员会有关工作机构的，", false, .agency, "常务委员会有关工作机构", .operation, "承担预算审查监督的具体工作"⟩
theorem rule_b4b156ea0d40_6 (e : Evidence) :
    review check_b4b156ea0d40_6 e = .matched ↔ confirmed check_b4b156ea0d40_6 e :=
  matched_iff check_b4b156ea0d40_6 e
example : tests check_b4b156ea0d40_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十五条（节选）　国家级风景名胜区总体规划和详细规划，由省人民政府建设行政主管部门组织编制。
明示承办与办理环节
-/
def check_3b799e172a21_15 : Rule :=
  ⟨"国家级风景名胜区总体规划和详细规划，", false, .department, "省人民政府建设行政主管部门", .operation, "组织编制"⟩
theorem rule_3b799e172a21_15 (e : Evidence) :
    review check_3b799e172a21_15 e = .matched ↔ confirmed check_3b799e172a21_15 e :=
  matched_iff check_3b799e172a21_15 e
example : tests check_3b799e172a21_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
