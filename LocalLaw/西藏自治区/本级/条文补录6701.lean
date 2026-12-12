import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第六十五条（节选）　县级以上人民代表大会或者其常务委员会应当听取同级人民政府乡村振兴促进工作情况报告。
同一记录办理事项核对
-/
def check_6de1e1ec983d_65 : Rule :=
  ⟨"县级以上人民代表大会或者其常务委员会应当", false, .actHear, "同级人民政府乡村振兴促进工作情况报告"⟩
theorem rule_6de1e1ec983d_65 (e : Evidence) :
    review check_6de1e1ec983d_65 e = .matched ↔ backed check_6de1e1ec983d_65 e :=
  matched_iff check_6de1e1ec983d_65 e
example : tests check_6de1e1ec983d_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第八条（节选）　自治区人大常委会五分之一以上组成人员书面联名可以提出撤销由自治区人大常委会任命的国家机关工作人员职务的撤职案。
同一记录可选事项核对
-/
def check_6075cdd2f89f_8 : Rule :=
  ⟨"自治区人大常委会五分之一以上组成人员书面联名可以", true, .actPropose, "撤销由自治区人大常委会任命的国家机关工作人员职务的撤职案"⟩
theorem rule_6075cdd2f89f_8 (e : Evidence) :
    review check_6075cdd2f89f_8 e = .matched ↔ backed check_6075cdd2f89f_8 e :=
  matched_iff check_6075cdd2f89f_8 e
example : tests check_6075cdd2f89f_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第二条（节选）　常委会组成人员履行职责、开展工作，应当遵守本守则。
同一记录办理事项核对
-/
def check_ab20a864266f_2 : Rule :=
  ⟨"常委会组成人员履行职责、开展工作，应当", false, .actObserve, "本守则"⟩
theorem rule_ab20a864266f_2 (e : Evidence) :
    review check_ab20a864266f_2 e = .matched ↔ backed check_ab20a864266f_2 e :=
  matched_iff check_ab20a864266f_2 e
example : tests check_ab20a864266f_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四十三条（节选）　人民调解组织调解纠纷，应当记录调解情况，
同一记录办理事项核对
-/
def check_396b79cd5006_43 : Rule :=
  ⟨"人民调解组织调解纠纷，应当", false, .actRecord, "调解情况"⟩
theorem rule_396b79cd5006_43 (e : Evidence) :
    review check_396b79cd5006_43 e = .matched ↔ backed check_396b79cd5006_43 e :=
  matched_iff check_396b79cd5006_43 e
example : tests check_396b79cd5006_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十三条（节选）　公共资源交易平台运行服务机构应当完善公共资源交易平台的交易、服务、监管等功能，
同一记录办理事项核对
-/
def check_dcc6233eef38_23 : Rule :=
  ⟨"公共资源交易平台运行服务机构应当", false, .actImprove, "公共资源交易平台的交易、服务、监管等功能"⟩
theorem rule_dcc6233eef38_23 (e : Evidence) :
    review check_dcc6233eef38_23 e = .matched ↔ backed check_dcc6233eef38_23 e :=
  matched_iff check_dcc6233eef38_23 e
example : tests check_dcc6233eef38_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十九条（节选）　经检测公路桥梁严重损坏影响通行安全的，应当设置禁止通行和绕行标志，
同一记录办理事项核对
-/
def check_e82a8b2dd0b1_39 : Rule :=
  ⟨"经检测公路桥梁严重损坏影响通行安全的，应当", false, .actSetUp, "禁止通行和绕行标志"⟩
theorem rule_e82a8b2dd0b1_39 (e : Evidence) :
    review check_e82a8b2dd0b1_39 e = .matched ↔ backed check_e82a8b2dd0b1_39 e :=
  matched_iff check_e82a8b2dd0b1_39 e
example : tests check_e82a8b2dd0b1_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十三条（节选）　边境县人民政府应当建立外来动物疫病联防联控合作机制。
同一记录办理事项核对
-/
def check_9996afb87eda_13 : Rule :=
  ⟨"边境县人民政府应当", false, .actBuild, "外来动物疫病联防联控合作机制"⟩
theorem rule_9996afb87eda_13 (e : Evidence) :
    review check_9996afb87eda_13 e = .matched ↔ backed check_9996afb87eda_13 e :=
  matched_iff check_9996afb87eda_13 e
example : tests check_9996afb87eda_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十条（节选）　旅游服务行业和旅游者应当履行环境保护义务和生态文明责任。
同一记录办理事项核对
-/
def check_a6481f2fc140_50 : Rule :=
  ⟨"旅游服务行业和旅游者应当", false, .actFulfill, "环境保护义务和生态文明责任"⟩
theorem rule_a6481f2fc140_50 (e : Evidence) :
    review check_a6481f2fc140_50 e = .matched ↔ backed check_a6481f2fc140_50 e :=
  matched_iff check_a6481f2fc140_50 e
example : tests check_a6481f2fc140_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十六条（节选）　自治区人民政府应当完善禁止开发区、限制开发区和重点生态功能区的财政转移支付制度，
同一记录办理事项核对
-/
def check_a6481f2fc140_56 : Rule :=
  ⟨"自治区人民政府应当", false, .actImprove, "禁止开发区、限制开发区和重点生态功能区的财政转移支付制度"⟩
theorem rule_a6481f2fc140_56 (e : Evidence) :
    review check_a6481f2fc140_56 e = .matched ↔ backed check_a6481f2fc140_56 e :=
  matched_iff check_a6481f2fc140_56 e
example : tests check_a6481f2fc140_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十七条（节选）　宗教院校应当开展公共课程和专业课程教育。
同一记录办理事项核对
-/
def check_72b689561d53_17 : Rule :=
  ⟨"宗教院校应当", false, .actCarryOut, "公共课程和专业课程教育"⟩
theorem rule_72b689561d53_17 (e : Evidence) :
    review check_72b689561d53_17 e = .matched ↔ backed check_72b689561d53_17 e :=
  matched_iff check_72b689561d53_17 e
example : tests check_72b689561d53_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十一条（节选）　进入宗教活动场所的人员，应当遵守宗教活动场所的有关规定，
同一记录办理事项核对
-/
def check_72b689561d53_41 : Rule :=
  ⟨"进入宗教活动场所的人员，应当", false, .actObserve, "宗教活动场所的有关规定"⟩
theorem rule_72b689561d53_41 (e : Evidence) :
    review check_72b689561d53_41 e = .matched ↔ backed check_72b689561d53_41 e :=
  matched_iff check_72b689561d53_41 e
example : tests check_72b689561d53_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十八条（节选）　宗教团体、宗教院校、宗教活动场所负责人、主要财务管理人员离任时应当接受登记管理机关组织的财务审计，
同一记录办理事项核对
-/
def check_72b689561d53_58 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所负责人、主要财务管理人员离任时应当", false, .actUndergo, "登记管理机关组织的财务审计"⟩
theorem rule_72b689561d53_58 (e : Evidence) :
    review check_72b689561d53_58 e = .matched ↔ backed check_72b689561d53_58 e :=
  matched_iff check_72b689561d53_58 e
example : tests check_72b689561d53_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十三条（节选）　县级以上的各级人民代表大会代表，可以参加下级人民代表大会的代表小组活动。
同一记录可选事项核对
-/
def check_0dd80e945d31_13 : Rule :=
  ⟨"县级以上的各级人民代表大会代表，可以", true, .actAttend, "下级人民代表大会的代表小组活动"⟩
theorem rule_0dd80e945d31_13 (e : Evidence) :
    review check_0dd80e945d31_13 e = .matched ↔ backed check_0dd80e945d31_13 e :=
  matched_iff check_0dd80e945d31_13 e
example : tests check_0dd80e945d31_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十条（节选）　代表依法执行代表职务，本级人民代表大会常务委员会办事机构、工作机构或者乡、民族乡、镇的人民代表大会主席团应当告知代表所在单位，
同一记录办理事项核对
-/
def check_0dd80e945d31_20 : Rule :=
  ⟨"代表依法执行代表职务，本级人民代表大会常务委员会办事机构、工作机构或者乡、民族乡、镇的人民代表大会主席团应当", false, .actInform, "代表所在单位"⟩
theorem rule_0dd80e945d31_20 (e : Evidence) :
    review check_0dd80e945d31_20 e = .matched ↔ backed check_0dd80e945d31_20 e :=
  matched_iff check_0dd80e945d31_20 e
example : tests check_0dd80e945d31_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十八条（节选）　县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，应当建立健全代表履职档案，
同一记录办理事项核对
-/
def check_0dd80e945d31_28 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，应当", false, .actBuildAndImprove, "代表履职档案"⟩
theorem rule_0dd80e945d31_28 (e : Evidence) :
    review check_0dd80e945d31_28 e = .matched ↔ backed check_0dd80e945d31_28 e :=
  matched_iff check_0dd80e945d31_28 e
example : tests check_0dd80e945d31_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十六条（节选）　广播、电视、电影、报刊、互联网等媒体应当开展国家安全公益宣传。
同一记录办理事项核对
-/
def check_c64de994d8bc_36 : Rule :=
  ⟨"广播、电视、电影、报刊、互联网等媒体应当", false, .actCarryOut, "国家安全公益宣传"⟩
theorem rule_c64de994d8bc_36 (e : Evidence) :
    review check_c64de994d8bc_36 e = .matched ↔ backed check_c64de994d8bc_36 e :=
  matched_iff check_c64de994d8bc_36 e
example : tests check_c64de994d8bc_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第七条（节选）　各类媒体应当开展男女平等、保障妇女权益的公益宣传。
同一记录办理事项核对
-/
def check_c06d4353a3e2_7 : Rule :=
  ⟨"各类媒体应当", false, .actCarryOut, "男女平等、保障妇女权益的公益宣传"⟩
theorem rule_c06d4353a3e2_7 (e : Evidence) :
    review check_c06d4353a3e2_7 e = .matched ↔ backed check_c06d4353a3e2_7 e :=
  matched_iff check_c06d4353a3e2_7 e
example : tests check_c06d4353a3e2_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十一条（节选）　夫妻在办理房屋所有权证、土地使用权证、土地承包经营权证、林权证以及其他共有权属证书时，可以申请联名登记，
同一记录可选事项核对
-/
def check_c06d4353a3e2_31 : Rule :=
  ⟨"夫妻在办理房屋所有权证、土地使用权证、土地承包经营权证、林权证以及其他共有权属证书时，可以", true, .actApplyFor, "联名登记"⟩
theorem rule_c06d4353a3e2_31 (e : Evidence) :
    review check_c06d4353a3e2_31 e = .matched ↔ backed check_c06d4353a3e2_31 e :=
  matched_iff check_c06d4353a3e2_31 e
example : tests check_c06d4353a3e2_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十二条（节选）　用人单位成立一年内应当建立工会组织。
同一记录办理事项核对
-/
def check_6b3e1c481ee2_12 : Rule :=
  ⟨"用人单位成立一年内应当", false, .actBuild, "工会组织"⟩
theorem rule_6b3e1c481ee2_12 (e : Evidence) :
    review check_6b3e1c481ee2_12 e = .matched ↔ backed check_6b3e1c481ee2_12 e :=
  matched_iff check_6b3e1c481ee2_12 e
example : tests check_6b3e1c481ee2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十七条（节选）　工会经费的使用应当接受有关监督部门和审计部门的监督。
同一记录办理事项核对
-/
def check_6b3e1c481ee2_37 : Rule :=
  ⟨"工会经费的使用应当", false, .actUndergo, "有关监督部门和审计部门的监督"⟩
theorem rule_6b3e1c481ee2_37 (e : Evidence) :
    review check_6b3e1c481ee2_37 e = .matched ↔ backed check_6b3e1c481ee2_37 e :=
  matched_iff check_6b3e1c481ee2_37 e
example : tests check_6b3e1c481ee2_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第六条（节选）　人民政府对村民委员会协助其开展工作应当提供必要的条件；
同一记录办理事项核对
-/
def check_d25459ebc595_6 : Rule :=
  ⟨"人民政府对村民委员会协助其开展工作应当", false, .actSupply, "必要的条件"⟩
theorem rule_d25459ebc595_6 (e : Evidence) :
    review check_d25459ebc595_6 e = .matched ↔ backed check_d25459ebc595_6 e :=
  matched_iff check_d25459ebc595_6 e
example : tests check_d25459ebc595_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十二条（节选）　属于集体或者个人所有的档案，档案所有者有权公布，但应当遵守国家有关规定。
同一记录办理事项核对
-/
def check_2baa97a9bbce_42 : Rule :=
  ⟨"属于集体或者个人所有的档案，档案所有者有权公布，但应当", false, .actObserve, "国家有关规定"⟩
theorem rule_2baa97a9bbce_42 (e : Evidence) :
    review check_2baa97a9bbce_42 e = .matched ↔ backed check_2baa97a9bbce_42 e :=
  matched_iff check_2baa97a9bbce_42 e
example : tests check_2baa97a9bbce_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十八条（节选）　各级各类档案馆对有阅读困难或者视听障碍的档案利用者，应当提供必要的帮助。
同一记录办理事项核对
-/
def check_2baa97a9bbce_48 : Rule :=
  ⟨"各级各类档案馆对有阅读困难或者视听障碍的档案利用者，应当", false, .actSupply, "必要的帮助"⟩
theorem rule_2baa97a9bbce_48 (e : Evidence) :
    review check_2baa97a9bbce_48 e = .matched ↔ backed check_2baa97a9bbce_48 e :=
  matched_iff check_2baa97a9bbce_48 e
example : tests check_2baa97a9bbce_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十三条（节选）　残疾人应当遵守宪法、法律、法规，
同一记录办理事项核对
-/
def check_1dfd55235607_13 : Rule :=
  ⟨"残疾人应当", false, .actObserve, "宪法、法律、法规"⟩
theorem rule_1dfd55235607_13 (e : Evidence) :
    review check_1dfd55235607_13 e = .matched ↔ backed check_1dfd55235607_13 e :=
  matched_iff check_1dfd55235607_13 e
example : tests check_1dfd55235607_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十九条（节选）　无法避让的，应当征求同级水行政主管部门的意见，
同一记录办理事项核对
-/
def check_e236ca883642_19 : Rule :=
  ⟨"无法避让的，应当", false, .actSeek, "同级水行政主管部门的意见"⟩
theorem rule_e236ca883642_19 (e : Evidence) :
    review check_e236ca883642_19 e = .matched ↔ backed check_e236ca883642_19 e :=
  matched_iff check_e236ca883642_19 e
example : tests check_e236ca883642_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十三条（节选）　依法应当编制水土保持方案的生产建设项目中的水土保持设施，
同一记录办理事项核对
-/
def check_e236ca883642_23 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目中的水土保持设施"⟩
theorem rule_e236ca883642_23 (e : Evidence) :
    review check_e236ca883642_23 e = .matched ↔ backed check_e236ca883642_23 e :=
  matched_iff check_e236ca883642_23 e
example : tests check_e236ca883642_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十二条（节选）　从事捕捞生产的单位和个人应当缴纳渔业资源增殖保护费，
同一记录办理事项核对
-/
def check_aa2f8c3a4e9c_22 : Rule :=
  ⟨"从事捕捞生产的单位和个人应当", false, .actPay, "渔业资源增殖保护费"⟩
theorem rule_aa2f8c3a4e9c_22 (e : Evidence) :
    review check_aa2f8c3a4e9c_22 e = .matched ↔ backed check_aa2f8c3a4e9c_22 e :=
  matched_iff check_aa2f8c3a4e9c_22 e
example : tests check_aa2f8c3a4e9c_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十五条（节选）　对卤虫卵等高原湖泊特种稀有的渔业资源，自治区人民政府可以采取封湖禁渔等措施。
同一记录可选事项核对
-/
def check_aa2f8c3a4e9c_25 : Rule :=
  ⟨"对卤虫卵等高原湖泊特种稀有的渔业资源，自治区人民政府可以", true, .actTake, "封湖禁渔等措施"⟩
theorem rule_aa2f8c3a4e9c_25 (e : Evidence) :
    review check_aa2f8c3a4e9c_25 e = .matched ↔ backed check_aa2f8c3a4e9c_25 e :=
  matched_iff check_aa2f8c3a4e9c_25 e
example : tests check_aa2f8c3a4e9c_25 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十七条（节选）　被检查者对检验结果有异议的，可以申请复检，
同一记录可选事项核对
-/
def check_ff32757226c4_37 : Rule :=
  ⟨"被检查者对检验结果有异议的，可以", true, .actApplyFor, "复检"⟩
theorem rule_ff32757226c4_37 (e : Evidence) :
    review check_ff32757226c4_37 e = .matched ↔ backed check_ff32757226c4_37 e :=
  matched_iff check_ff32757226c4_37 e
example : tests check_ff32757226c4_37 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十五条（节选）　各级人民政府征收的教育费附加，应当安排适当比例用于发展职业学校教育。
同一记录办理事项核对
-/
def check_35d7427320a8_15 : Rule :=
  ⟨"各级人民政府征收的教育费附加，应当", false, .actArrange, "适当比例用于发展职业学校教育"⟩
theorem rule_35d7427320a8_15 (e : Evidence) :
    review check_35d7427320a8_15 e = .matched ↔ backed check_35d7427320a8_15 e :=
  matched_iff check_35d7427320a8_15 e
example : tests check_35d7427320a8_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十九条（节选）　草原承包经营权依法进行转让的，由转让方和受让方向发包方提出申请，经发包方同意，当事人双方应当签订转让协议。
同一记录办理事项核对
-/
def check_8d22e6f31869_19 : Rule :=
  ⟨"草原承包经营权依法进行转让的，由转让方和受让方向发包方提出申请，经发包方同意，当事人双方应当", false, .actSign, "转让协议"⟩
theorem rule_8d22e6f31869_19 (e : Evidence) :
    review check_8d22e6f31869_19 e = .matched ↔ backed check_8d22e6f31869_19 e :=
  matched_iff check_8d22e6f31869_19 e
example : tests check_8d22e6f31869_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十二条（节选）　县级以上人民政府在制定防洪规划和防御洪水方案时应当划定洪泛区、蓄滞洪区和防洪保护区。
同一记录办理事项核对
-/
def check_ccf0a55f88fc_12 : Rule :=
  ⟨"县级以上人民政府在制定防洪规划和防御洪水方案时应当", false, .actDemarcate, "洪泛区、蓄滞洪区和防洪保护区"⟩
theorem rule_ccf0a55f88fc_12 (e : Evidence) :
    review check_ccf0a55f88fc_12 e = .matched ↔ backed check_ccf0a55f88fc_12 e :=
  matched_iff check_ccf0a55f88fc_12 e
example : tests check_ccf0a55f88fc_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第四条（节选）　公民在行使集会、游行、示威权利时，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_c081b77cdcfa_4 : Rule :=
  ⟨"公民在行使集会、游行、示威权利时，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_c081b77cdcfa_4 (e : Evidence) :
    review check_c081b77cdcfa_4 e = .matched ↔ backed check_c081b77cdcfa_4 e :=
  matched_iff check_c081b77cdcfa_4 e
example : tests check_c081b77cdcfa_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十三条（节选）　自治区人民政府应当组织林业草原等有关部门，
同一记录办理事项核对
-/
def check_ded72bf6e466_13 : Rule :=
  ⟨"自治区人民政府应当", false, .actOrganize, "林业草原等有关部门"⟩
theorem rule_ded72bf6e466_13 (e : Evidence) :
    review check_ded72bf6e466_13 e = .matched ↔ backed check_ded72bf6e466_13 e :=
  matched_iff check_ded72bf6e466_13 e
example : tests check_ded72bf6e466_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十三条（节选）　县级以上人民政府自然资源、生态环境、林业草原、水行政、农业农村等有关部门应当建立生态保护违法行为投诉举报制度，
同一记录办理事项核对
-/
def check_ded72bf6e466_43 : Rule :=
  ⟨"县级以上人民政府自然资源、生态环境、林业草原、水行政、农业农村等有关部门应当", false, .actBuild, "生态保护违法行为投诉举报制度"⟩
theorem rule_ded72bf6e466_43 (e : Evidence) :
    review check_ded72bf6e466_43 e = .matched ↔ backed check_ded72bf6e466_43 e :=
  matched_iff check_ded72bf6e466_43 e
example : tests check_ded72bf6e466_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第八条（节选）　平安建设组织协调机构应当配备专人负责日常工作。
同一记录办理事项核对
-/
def check_80f33d97f99c_8 : Rule :=
  ⟨"平安建设组织协调机构应当", false, .actEquip, "专人负责日常工作"⟩
theorem rule_80f33d97f99c_8 (e : Evidence) :
    review check_80f33d97f99c_8 e = .matched ↔ backed check_80f33d97f99c_8 e :=
  matched_iff check_80f33d97f99c_8 e
example : tests check_80f33d97f99c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十三条（节选）　用工单位或者劳务派遣单位应当建立健全工资支付保障制度，
同一记录办理事项核对
-/
def check_06ac4c5cfcec_23 : Rule :=
  ⟨"用工单位或者劳务派遣单位应当", false, .actBuildAndImprove, "工资支付保障制度"⟩
theorem rule_06ac4c5cfcec_23 (e : Evidence) :
    review check_06ac4c5cfcec_23 e = .matched ↔ backed check_06ac4c5cfcec_23 e :=
  matched_iff check_06ac4c5cfcec_23 e
example : tests check_06ac4c5cfcec_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、无偿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_4981980315b6_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_4981980315b6_4 (e : Evidence) :
    review check_4981980315b6_4 e = .matched ↔ backed check_4981980315b6_4 e :=
  matched_iff check_4981980315b6_4 e
example : tests check_4981980315b6_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十三条（节选）　督学实施教育督导，应当遵守教育督导的有关规定，
同一记录办理事项核对
-/
def check_23ef6a56e9fa_13 : Rule :=
  ⟨"督学实施教育督导，应当", false, .actObserve, "教育督导的有关规定"⟩
theorem rule_23ef6a56e9fa_13 (e : Evidence) :
    review check_23ef6a56e9fa_13 e = .matched ↔ backed check_23ef6a56e9fa_13 e :=
  matched_iff check_23ef6a56e9fa_13 e
example : tests check_23ef6a56e9fa_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十一条（节选）　从事歌舞娱乐场所保安工作的人员应当遵守职业道德。
同一记录办理事项核对
-/
def check_b62d991f8e76_21 : Rule :=
  ⟨"从事歌舞娱乐场所保安工作的人员应当", false, .actObserve, "职业道德"⟩
theorem rule_b62d991f8e76_21 (e : Evidence) :
    review check_b62d991f8e76_21 e = .matched ↔ backed check_b62d991f8e76_21 e :=
  matched_iff check_b62d991f8e76_21 e
example : tests check_b62d991f8e76_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十二条（节选）　对不可移动文物进行修缮、保养、迁移，必须遵守不改变文物原状和最小干预的原则，
同一记录办理事项核对
-/
def check_51bd77633b37_22 : Rule :=
  ⟨"对不可移动文物进行修缮、保养、迁移，必须", false, .actObserve, "不改变文物原状和最小干预的原则"⟩
theorem rule_51bd77633b37_22 (e : Evidence) :
    review check_51bd77633b37_22 e = .matched ↔ backed check_51bd77633b37_22 e :=
  matched_iff check_51bd77633b37_22 e
example : tests check_51bd77633b37_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五十条（节选）　不可移动文物管理机构（管理人）、文物收藏单位和其他收藏文物的单位应当履行消防安全职责，
同一记录办理事项核对
-/
def check_51bd77633b37_50 : Rule :=
  ⟨"不可移动文物管理机构（管理人）、文物收藏单位和其他收藏文物的单位应当", false, .actFulfill, "消防安全职责"⟩
theorem rule_51bd77633b37_50 (e : Evidence) :
    review check_51bd77633b37_50 e = .matched ↔ backed check_51bd77633b37_50 e :=
  matched_iff check_51bd77633b37_50 e
example : tests check_51bd77633b37_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十条（节选）　A级景区(点)应当设立专职讲解人员，
同一记录办理事项核对
-/
def check_88912db05c36_50 : Rule :=
  ⟨"A级景区(点)应当", false, .actCreate, "专职讲解人员"⟩
theorem rule_88912db05c36_50 (e : Evidence) :
    review check_88912db05c36_50 e = .matched ↔ backed check_88912db05c36_50 e :=
  matched_iff check_88912db05c36_50 e
example : tests check_88912db05c36_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第四条（节选）　非气象主管机构所属的气象台站应当接受当地气象主管机构的监督、指导和行业管理。
同一记录办理事项核对
-/
def check_dab0a617fa17_4 : Rule :=
  ⟨"非气象主管机构所属的气象台站应当", false, .actUndergo, "当地气象主管机构的监督、指导和行业管理"⟩
theorem rule_dab0a617fa17_4 (e : Evidence) :
    review check_dab0a617fa17_4 e = .matched ↔ backed check_dab0a617fa17_4 e :=
  matched_iff check_dab0a617fa17_4 e
example : tests check_dab0a617fa17_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第五条（节选）　从事涉案财物价格认定的人员应当接受价格认定专业培训，
同一记录办理事项核对
-/
def check_d7f4c34d8333_5 : Rule :=
  ⟨"从事涉案财物价格认定的人员应当", false, .actUndergo, "价格认定专业培训"⟩
theorem rule_d7f4c34d8333_5 (e : Evidence) :
    review check_d7f4c34d8333_5 e = .matched ↔ backed check_d7f4c34d8333_5 e :=
  matched_iff check_d7f4c34d8333_5 e
example : tests check_d7f4c34d8333_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第十八条（节选）　价格认定人员可以采取多种方式进行市场调查，
同一记录可选事项核对
-/
def check_d7f4c34d8333_18 : Rule :=
  ⟨"价格认定人员可以", true, .actTake, "多种方式进行市场调查"⟩
theorem rule_d7f4c34d8333_18 (e : Evidence) :
    review check_d7f4c34d8333_18 e = .matched ↔ backed check_d7f4c34d8333_18 e :=
  matched_iff check_d7f4c34d8333_18 e
example : tests check_d7f4c34d8333_18 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十八条（节选）　开采矿产资源，应当采取合理的开采顺序、采矿方法和选矿工艺，
同一记录办理事项核对
-/
def check_94352a7cabee_48 : Rule :=
  ⟨"开采矿产资源，应当", false, .actTake, "合理的开采顺序、采矿方法和选矿工艺"⟩
theorem rule_94352a7cabee_48 (e : Evidence) :
    review check_94352a7cabee_48 e = .matched ↔ backed check_94352a7cabee_48 e :=
  matched_iff check_94352a7cabee_48 e
example : tests check_94352a7cabee_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十条（节选）　编制立法规划草案和涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当开展立法协商，
同一记录办理事项核对
-/
def check_53969ad9ee78_70 : Rule :=
  ⟨"编制立法规划草案和涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当", false, .actCarryOut, "立法协商"⟩
theorem rule_53969ad9ee78_70 (e : Evidence) :
    review check_53969ad9ee78_70 e = .matched ↔ backed check_53969ad9ee78_70 e :=
  matched_iff check_53969ad9ee78_70 e
example : tests check_53969ad9ee78_70 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四条（节选）　职工代表大会应当接受企事业单位党组织的政治思想领导,坚持科学发展,依法行使职权。
同一记录办理事项核对
-/
def check_573444d651a1_4 : Rule :=
  ⟨"职工代表大会应当", false, .actUndergo, "企事业单位党组织的政治思想领导,坚持科学发展,依法行使职权"⟩
theorem rule_573444d651a1_4 (e : Evidence) :
    review check_573444d651a1_4 e = .matched ↔ backed check_573444d651a1_4 e :=
  matched_iff check_573444d651a1_4 e
example : tests check_573444d651a1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四条（节选）　行政执法监督应当遵循党委领导、人大监督、政府负责、分级实施，
同一记录办理事项核对
-/
def check_d6e4d08b4c84_4 : Rule :=
  ⟨"行政执法监督应当", false, .actFollow, "党委领导、人大监督、政府负责、分级实施"⟩
theorem rule_d6e4d08b4c84_4 (e : Evidence) :
    review check_d6e4d08b4c84_4 e = .matched ↔ backed check_d6e4d08b4c84_4 e :=
  matched_iff check_d6e4d08b4c84_4 e
example : tests check_d6e4d08b4c84_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十二条（节选）　被监督检查单位应当配合财政部门的监督检查工作，
同一记录办理事项核对
-/
def check_0ca0e597db78_12 : Rule :=
  ⟨"被监督检查单位应当", false, .actAssist, "财政部门的监督检查工作"⟩
theorem rule_0ca0e597db78_12 (e : Evidence) :
    review check_0ca0e597db78_12 e = .matched ↔ backed check_0ca0e597db78_12 e :=
  matched_iff check_0ca0e597db78_12 e
example : tests check_0ca0e597db78_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十一条（节选）　通信设施产权人、管理人应当履行保护通信设施安全的主体责任，
同一记录办理事项核对
-/
def check_6c815ebee569_21 : Rule :=
  ⟨"通信设施产权人、管理人应当", false, .actFulfill, "保护通信设施安全的主体责任"⟩
theorem rule_6c815ebee569_21 (e : Evidence) :
    review check_6c815ebee569_21 e = .matched ↔ backed check_6c815ebee569_21 e :=
  matched_iff check_6c815ebee569_21 e
example : tests check_6c815ebee569_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
