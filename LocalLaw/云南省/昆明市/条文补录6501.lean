import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十条（节选）　列入大会议程的代表议案，在审议中遇到有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_d6e0292b4402_10 : Rule :=
  ⟨"列入大会议程的代表议案，在审议中遇到有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_d6e0292b4402_10 (e : Evidence) :
    review check_d6e0292b4402_10 e = .matched ↔ confirmed check_d6e0292b4402_10 e :=
  matched_iff check_d6e0292b4402_10 e
example : tests check_d6e0292b4402_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十六条（节选）　地方性法规的规定需要进一步明确具体含义的，或者地方性法规制定后出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_ad2f08168a05_56 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义的，或者地方性法规制定后出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_ad2f08168a05_56 (e : Evidence) :
    review check_ad2f08168a05_56 e = .matched ↔ confirmed check_ad2f08168a05_56 e :=
  matched_iff check_ad2f08168a05_56 e
example : tests check_ad2f08168a05_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_2a43a59234a9_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_2a43a59234a9_7 (e : Evidence) :
    review check_2a43a59234a9_7 e = .matched ↔ confirmed check_2a43a59234a9_7 e :=
  matched_iff check_2a43a59234a9_7 e
example : tests check_2a43a59234a9_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十四条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_2a43a59234a9_14 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_2a43a59234a9_14 (e : Evidence) :
    review check_2a43a59234a9_14 e = .matched ↔ confirmed check_2a43a59234a9_14 e :=
  matched_iff check_2a43a59234a9_14 e
example : tests check_2a43a59234a9_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十二条（节选）　市人民代表大会主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府向市人民代表大会提出的议案，由主席团决定列入会议议程。
明示承办与办理环节
-/
def check_2a43a59234a9_32 : Rule :=
  ⟨"市人民代表大会主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府向市人民代表大会提出的议案，", false, .presidium, "主席团", .decision, "决定列入会议议程"⟩
theorem rule_2a43a59234a9_32 (e : Evidence) :
    review check_2a43a59234a9_32 e = .matched ↔ confirmed check_2a43a59234a9_32 e :=
  matched_iff check_2a43a59234a9_32 e
example : tests check_2a43a59234a9_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十三条（节选）　市人民代表大会选举和通过的国家工作人员的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_2a43a59234a9_53 : Rule :=
  ⟨"市人民代表大会选举和通过的国家工作人员的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_2a43a59234a9_53 (e : Evidence) :
    review check_2a43a59234a9_53 e = .matched ↔ confirmed check_2a43a59234a9_53 e :=
  matched_iff check_2a43a59234a9_53 e
example : tests check_2a43a59234a9_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十六条（节选）　选举或者表决结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_2a43a59234a9_56 : Rule :=
  ⟨"选举或者表决结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_2a43a59234a9_56 (e : Evidence) :
    review check_2a43a59234a9_56 e = .matched ↔ confirmed check_2a43a59234a9_56 e :=
  matched_iff check_2a43a59234a9_56 e
example : tests check_2a43a59234a9_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十三条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员辞去代表职务的请求被原选举单位接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_2a43a59234a9_63 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员辞去代表职务的请求被原选举单位接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_2a43a59234a9_63 (e : Evidence) :
    review check_2a43a59234a9_63 e = .matched ↔ confirmed check_2a43a59234a9_63 e :=
  matched_iff check_2a43a59234a9_63 e
example : tests check_2a43a59234a9_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十条（节选）　区域发展规划，经发展规划编制责任单位报市发展和改革部门审核后，由市人民政府批准。
明示承办与办理环节
-/
def check_849a9b82c6da_20 : Rule :=
  ⟨"区域发展规划，经发展规划编制责任单位报市发展和改革部门审核后，", false, .government, "市人民政府", .approval, "批准"⟩
theorem rule_849a9b82c6da_20 (e : Evidence) :
    review check_849a9b82c6da_20 e = .matched ↔ confirmed check_849a9b82c6da_20 e :=
  matched_iff check_849a9b82c6da_20 e
example : tests check_849a9b82c6da_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十条（节选）　昆明城市总体规划由市人民政府组织编制，
明示承办与办理环节
-/
def check_56aa018d56cd_10 : Rule :=
  ⟨"昆明城市总体规划", false, .government, "市人民政府", .operation, "组织编制"⟩
theorem rule_56aa018d56cd_10 (e : Evidence) :
    review check_56aa018d56cd_10 e = .matched ↔ confirmed check_56aa018d56cd_10 e :=
  matched_iff check_56aa018d56cd_10 e
example : tests check_56aa018d56cd_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五十八条（节选）　未取得建设工程规划许可证或者未按照规划许可规定进行违法建设的，由城管综合执法部门责令停止违法建设，
明示承办与办理环节
-/
def check_56aa018d56cd_58 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照规划许可规定进行违法建设的，", false, .department, "城管综合执法部门", .order, "责令停止违法建设"⟩
theorem rule_56aa018d56cd_58 (e : Evidence) :
    review check_56aa018d56cd_58 e = .matched ↔ confirmed check_56aa018d56cd_58 e :=
  matched_iff check_56aa018d56cd_58 e
example : tests check_56aa018d56cd_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第六十条（节选）　本条例第五十九条规定的情形之外的违法建设工程，无法采取改正措施消除对规划实施影响的，由城管综合执法部门责令限期拆除，
明示承办与办理环节
-/
def check_56aa018d56cd_60 : Rule :=
  ⟨"本条例第五十九条规定的情形之外的违法建设工程，无法采取改正措施消除对规划实施影响的，", false, .department, "城管综合执法部门", .order, "责令限期拆除"⟩
theorem rule_56aa018d56cd_60 (e : Evidence) :
    review check_56aa018d56cd_60 e = .matched ↔ confirmed check_56aa018d56cd_60 e :=
  matched_iff check_56aa018d56cd_60 e
example : tests check_56aa018d56cd_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第二十七条（节选）　本市实行城市生活垃圾分类管理，城市生活垃圾应当分类投放、分类收集、分类运输和分类处置，具体办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_b2c1eed80d09_27 : Rule :=
  ⟨"本市实行城市生活垃圾分类管理，城市生活垃圾应当分类投放、分类收集、分类运输和分类处置，具体办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_b2c1eed80d09_27 (e : Evidence) :
    review check_b2c1eed80d09_27 e = .matched ↔ confirmed check_b2c1eed80d09_27 e :=
  matched_iff check_b2c1eed80d09_27 e
example : tests check_b2c1eed80d09_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十三条（节选）　县（市、区）和开发（度假）区城市管理综合行政执法部门对执法管辖权有争议的，由市城市管理综合行政执法部门指定管辖。
明示承办与办理环节
-/
def check_e0b7f11ad147_13 : Rule :=
  ⟨"县（市、区）和开发（度假）区城市管理综合行政执法部门对执法管辖权有争议的，", false, .department, "市城市管理综合行政执法部门", .decision, "指定管辖"⟩
theorem rule_e0b7f11ad147_13 (e : Evidence) :
    review check_e0b7f11ad147_13 e = .matched ↔ confirmed check_e0b7f11ad147_13 e :=
  matched_iff check_e0b7f11ad147_13 e
example : tests check_e0b7f11ad147_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十三条（节选）　城市管理综合行政执法部门不履行或者不当履行法定职责的，有关行政管理部门对城市管理综合行政执法工作不配合的，由同级人民政府予以纠正。
明示承办与办理环节
-/
def check_e0b7f11ad147_33 : Rule :=
  ⟨"城市管理综合行政执法部门不履行或者不当履行法定职责的，有关行政管理部门对城市管理综合行政执法工作不配合的，", false, .government, "同级人民政府", .response, "予以纠正"⟩
theorem rule_e0b7f11ad147_33 (e : Evidence) :
    review check_e0b7f11ad147_33 e = .matched ↔ confirmed check_e0b7f11ad147_33 e :=
  matched_iff check_e0b7f11ad147_33 e
example : tests check_e0b7f11ad147_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第四十条（节选）　乘客对计价器准确度有异议的投诉，由质量技术监督管理部门调查处理，
明示承办与办理环节
-/
def check_b8e5cba23f30_40 : Rule :=
  ⟨"乘客对计价器准确度有异议的投诉，", false, .department, "质量技术监督管理部门", .supervision, "调查处理"⟩
theorem rule_b8e5cba23f30_40 (e : Evidence) :
    review check_b8e5cba23f30_40 e = .matched ↔ confirmed check_b8e5cba23f30_40 e :=
  matched_iff check_b8e5cba23f30_40 e
example : tests check_b8e5cba23f30_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十三条（节选）　工会劳动法律监督员不履行职责或者违反本条例规定的，经上一级劳动法律监督委员会调查核实后，由所在单位责令改正；
明示承办与办理环节
-/
def check_34dc228e38ec_23 : Rule :=
  ⟨"工会劳动法律监督员不履行职责或者违反本条例规定的，经上一级劳动法律监督委员会调查核实后，", false, .unit, "所在单位", .order, "责令改正"⟩
theorem rule_34dc228e38ec_23 (e : Evidence) :
    review check_34dc228e38ec_23 e = .matched ↔ confirmed check_34dc228e38ec_23 e :=
  matched_iff check_34dc228e38ec_23 e
example : tests check_34dc228e38ec_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十四条（节选）　违反本条例规定，利用或者变相利用志愿者组织、志愿者，或者以志愿者组织、志愿者、志愿服务活动的名义进行非法活动或者从事营利性活动的，由相关部门依法处理。
明示承办与办理环节
-/
def check_1c29325dfb70_34 : Rule :=
  ⟨"违反本条例规定，利用或者变相利用志愿者组织、志愿者，或者以志愿者组织、志愿者、志愿服务活动的名义进行非法活动或者从事营利性活动的，", false, .department, "相关部门", .response, "依法处理"⟩
theorem rule_1c29325dfb70_34 (e : Evidence) :
    review check_1c29325dfb70_34 e = .matched ↔ confirmed check_1c29325dfb70_34 e :=
  matched_iff check_1c29325dfb70_34 e
example : tests check_1c29325dfb70_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十四条（节选）　文物保护单位因特殊情况更名、合并的，应当由当地文物行政主管部门提出申请，
明示承办与办理环节
-/
def check_1205c19a06f3_14 : Rule :=
  ⟨"文物保护单位因特殊情况更名、合并的，应当", false, .department, "当地文物行政主管部门", .drafting, "提出申请"⟩
theorem rule_1205c19a06f3_14 (e : Evidence) :
    review check_1205c19a06f3_14 e = .matched ↔ confirmed check_1205c19a06f3_14 e :=
  matched_iff check_1205c19a06f3_14 e
example : tests check_1205c19a06f3_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十条（节选）　列入市、县（市、区）的重大建设项目、重大科技专项以及有关普查项目，应当在项目验收前，由同级档案行政主管部门组织相关部门对档案资料进行验收。
明示承办与办理环节
-/
def check_89fe06818301_20 : Rule :=
  ⟨"列入市、县（市、区）的重大建设项目、重大科技专项以及有关普查项目，应当在项目验收前，", false, .department, "同级档案行政主管部门", .operation, "组织相关部门对档案资料进行验收"⟩
theorem rule_89fe06818301_20 (e : Evidence) :
    review check_89fe06818301_20 e = .matched ↔ confirmed check_89fe06818301_20 e :=
  matched_iff check_89fe06818301_20 e
example : tests check_89fe06818301_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四条（节选）　市、县（市、区）人民政府应急管理部门对本行政区域内的消防工作进行监督管理，并由本级人民政府消防救援机构负责实施。
明示承办与办理环节
-/
def check_30b2145e9465_4 : Rule :=
  ⟨"市、县（市、区）人民政府应急管理部门对本行政区域内的消防工作进行监督管理，并", false, .agency, "本级人民政府消防救援机构", .operation, "负责实施"⟩
theorem rule_30b2145e9465_4 (e : Evidence) :
    review check_30b2145e9465_4 e = .matched ↔ confirmed check_30b2145e9465_4 e :=
  matched_iff check_30b2145e9465_4 e
example : tests check_30b2145e9465_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第四十条（节选）　违反本条例规定，在各类展会活动中，参展方侵犯他人知识产权的，由知识产权行政管理部门责令其撤展，
明示承办与办理环节
-/
def check_6932ab7639aa_40 : Rule :=
  ⟨"违反本条例规定，在各类展会活动中，参展方侵犯他人知识产权的，", false, .department, "知识产权行政管理部门", .order, "责令其撤展"⟩
theorem rule_6932ab7639aa_40 (e : Evidence) :
    review check_6932ab7639aa_40 e = .matched ↔ confirmed check_6932ab7639aa_40 e :=
  matched_iff check_6932ab7639aa_40 e
example : tests check_6932ab7639aa_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十九条（节选）　本条例对老年人优待的具体实施办法，由市人民政府制定。
明示承办与办理环节
-/
def check_5e3c948f57b0_59 : Rule :=
  ⟨"本条例对老年人优待的具体实施办法，", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_5e3c948f57b0_59 (e : Evidence) :
    review check_5e3c948f57b0_59 e = .matched ↔ confirmed check_5e3c948f57b0_59 e :=
  matched_iff check_5e3c948f57b0_59 e
example : tests check_5e3c948f57b0_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十七条（节选）　违反本条例第十四条第一款规定，用能单位超过国家单位产品能耗限额标准用能的，由节能行政主管部门提出整改意见，
明示承办与办理环节
-/
def check_961704906fb9_37 : Rule :=
  ⟨"违反本条例第十四条第一款规定，用能单位超过国家单位产品能耗限额标准用能的，", false, .department, "节能行政主管部门", .drafting, "提出整改意见"⟩
theorem rule_961704906fb9_37 (e : Evidence) :
    review check_961704906fb9_37 e = .matched ↔ confirmed check_961704906fb9_37 e :=
  matched_iff check_961704906fb9_37 e
example : tests check_961704906fb9_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
