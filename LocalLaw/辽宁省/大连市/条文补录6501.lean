import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第十条（节选）　尚未核定公布为文物保护单位的不可移动文物，由所在区（市）县文物主管部门登记并公布。
明示承办与办理环节
-/
def check_6d93b3acc809_10 : Rule :=
  ⟨"尚未核定公布为文物保护单位的不可移动文物，", false, .department, "所在区（市）县文物主管部门", .operation, "登记并公布"⟩
theorem rule_6d93b3acc809_10 (e : Evidence) :
    review check_6d93b3acc809_10 e = .matched ↔ confirmed check_6d93b3acc809_10 e :=
  matched_iff check_6d93b3acc809_10 e
example : tests check_6d93b3acc809_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第九条（节选）　市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提出的有关重大事项的议案或者报告,由市人大常委会主任会议决定提请市人大常委会审议；
明示承办与办理环节
-/
def check_99d4e1d7223e_9 : Rule :=
  ⟨"市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提出的有关重大事项的议案或者报告,", false, .meeting, "市人大常委会主任会议", .decision, "决定提请市人大常委会审议"⟩
theorem rule_99d4e1d7223e_9 (e : Evidence) :
    review check_99d4e1d7223e_9 e = .matched ↔ confirmed check_99d4e1d7223e_9 e :=
  matched_iff check_99d4e1d7223e_9 e
example : tests check_99d4e1d7223e_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_212099df0f53_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_212099df0f53_7 (e : Evidence) :
    review check_212099df0f53_7 e = .matched ↔ confirmed check_212099df0f53_7 e :=
  matched_iff check_212099df0f53_7 e
example : tests check_212099df0f53_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十四条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_212099df0f53_14 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_212099df0f53_14 (e : Evidence) :
    review check_212099df0f53_14 e = .matched ↔ confirmed check_212099df0f53_14 e :=
  matched_iff check_212099df0f53_14 e
example : tests check_212099df0f53_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十三条（节选）　市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的职务相应撤销，由主席团予以公告；
明示承办与办理环节
-/
def check_212099df0f53_53 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_212099df0f53_53 (e : Evidence) :
    review check_212099df0f53_53 e = .matched ↔ confirmed check_212099df0f53_53 e :=
  matched_iff check_212099df0f53_53 e
example : tests check_212099df0f53_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第四十八条（节选）　违反本条例的行为，涉及其他行政主管部门权限的，由有关部门依法处理。
明示承办与办理环节
-/
def check_eebe28fada6e_48 : Rule :=
  ⟨"违反本条例的行为，涉及其他行政主管部门权限的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_eebe28fada6e_48 (e : Evidence) :
    review check_eebe28fada6e_48 e = .matched ↔ confirmed check_eebe28fada6e_48 e :=
  matched_iff check_eebe28fada6e_48 e
example : tests check_eebe28fada6e_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十七条（节选）　违反本条例的行为，涉及其他有关部门管理权限的，由有关部门依法处理。
明示承办与办理环节
-/
def check_374104cb7bb5_37 : Rule :=
  ⟨"违反本条例的行为，涉及其他有关部门管理权限的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_374104cb7bb5_37 (e : Evidence) :
    review check_374104cb7bb5_37 e = .matched ↔ confirmed check_374104cb7bb5_37 e :=
  matched_iff check_374104cb7bb5_37 e
example : tests check_374104cb7bb5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第六条（节选）　名城保护委员会的组织形式和议事制度等由市人民政府另行确定。
明示承办与办理环节
-/
def check_2028b2c6187d_6 : Rule :=
  ⟨"名城保护委员会的组织形式和议事制度等", false, .government, "市人民政府", .decision, "另行确定"⟩
theorem rule_2028b2c6187d_6 (e : Evidence) :
    review check_2028b2c6187d_6 e = .matched ↔ confirmed check_2028b2c6187d_6 e :=
  matched_iff check_2028b2c6187d_6 e
example : tests check_2028b2c6187d_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第七十条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由执法机关责令停止建设；
明示承办与办理环节
-/
def check_a10de80f26eb_70 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，", false, .body, "执法机关", .order, "责令停止建设"⟩
theorem rule_a10de80f26eb_70 (e : Evidence) :
    review check_a10de80f26eb_70 e = .matched ↔ confirmed check_a10de80f26eb_70 e :=
  matched_iff check_a10de80f26eb_70 e
example : tests check_a10de80f26eb_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第七十一条（节选）　违反本条例规定，在村庄规划范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正，
明示承办与办理环节
-/
def check_a10de80f26eb_71 : Rule :=
  ⟨"违反本条例规定，在村庄规划范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_a10de80f26eb_71 (e : Evidence) :
    review check_a10de80f26eb_71 e = .matched ↔ confirmed check_a10de80f26eb_71 e :=
  matched_iff check_a10de80f26eb_71 e
example : tests check_a10de80f26eb_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十二条（节选）　违反本条例涉及其他部门管理权限的，由相关部门依法处理。
明示承办与办理环节
-/
def check_fbce7f0e6a3a_12 : Rule :=
  ⟨"违反本条例涉及其他部门管理权限的，", false, .department, "相关部门", .response, "依法处理"⟩
theorem rule_fbce7f0e6a3a_12 (e : Evidence) :
    review check_fbce7f0e6a3a_12 e = .matched ↔ confirmed check_fbce7f0e6a3a_12 e :=
  matched_iff check_fbce7f0e6a3a_12 e
example : tests check_fbce7f0e6a3a_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十六条（节选）　违反本条例的行为，涉及其他有关行政管理部门管理权限的，由有关行政管理部门依法处理。
明示承办与办理环节
-/
def check_9298c057eda6_46 : Rule :=
  ⟨"违反本条例的行为，涉及其他有关行政管理部门管理权限的，", false, .department, "有关行政管理部门", .response, "依法处理"⟩
theorem rule_9298c057eda6_46 (e : Evidence) :
    review check_9298c057eda6_46 e = .matched ↔ confirmed check_9298c057eda6_46 e :=
  matched_iff check_9298c057eda6_46 e
example : tests check_9298c057eda6_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十六条（节选）　城市生活垃圾的收集、运输，由所在地环境卫生主管部门组织环境卫生作业单位进行；
明示承办与办理环节
-/
def check_48e1b85af5a7_26 : Rule :=
  ⟨"城市生活垃圾的收集、运输，", false, .department, "所在地环境卫生主管部门", .operation, "组织环境卫生作业单位进行"⟩
theorem rule_48e1b85af5a7_26 (e : Evidence) :
    review check_48e1b85af5a7_26 e = .matched ↔ confirmed check_48e1b85af5a7_26 e :=
  matched_iff check_48e1b85af5a7_26 e
example : tests check_48e1b85af5a7_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第五十一条（节选）　违反本条例涉及其他行政管理部门权限的，由有关行政管理部门依法处理。
明示承办与办理环节
-/
def check_48e1b85af5a7_51 : Rule :=
  ⟨"违反本条例涉及其他行政管理部门权限的，", false, .department, "有关行政管理部门", .response, "依法处理"⟩
theorem rule_48e1b85af5a7_51 (e : Evidence) :
    review check_48e1b85af5a7_51 e = .matched ↔ confirmed check_48e1b85af5a7_51 e :=
  matched_iff check_48e1b85af5a7_51 e
example : tests check_48e1b85af5a7_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十六条（节选）　出租汽车计价器的安装、维修，由依法设立的有资质的单位承担。
明示承办与办理环节
-/
def check_968474dd1085_26 : Rule :=
  ⟨"出租汽车计价器的安装、维修，", false, .unit, "依法设立的有资质的单位", .operation, "承担"⟩
theorem rule_968474dd1085_26 (e : Evidence) :
    review check_968474dd1085_26 e = .matched ↔ confirmed check_968474dd1085_26 e :=
  matched_iff check_968474dd1085_26 e
example : tests check_968474dd1085_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第四十五条（节选）　客运出租汽车驾驶员服务记分考核未达到标准的，由市客运出租汽车管理机构责令参加培训，
明示承办与办理环节
-/
def check_968474dd1085_45 : Rule :=
  ⟨"客运出租汽车驾驶员服务记分考核未达到标准的，", false, .agency, "市客运出租汽车管理机构", .order, "责令参加培训"⟩
theorem rule_968474dd1085_45 (e : Evidence) :
    review check_968474dd1085_45 e = .matched ↔ confirmed check_968474dd1085_45 e :=
  matched_iff check_968474dd1085_45 e
example : tests check_968474dd1085_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十三条（节选）　违反本条例情节严重，扰乱技术市场交易秩序的，由市科学技术行政部门取消其从事技术交易服务的资格。
明示承办与办理环节
-/
def check_24e467591258_23 : Rule :=
  ⟨"违反本条例情节严重，扰乱技术市场交易秩序的，", false, .department, "市科学技术行政部门", .response, "取消其从事技术交易服务的资格"⟩
theorem rule_24e467591258_23 (e : Evidence) :
    review check_24e467591258_23 e = .matched ↔ confirmed check_24e467591258_23 e :=
  matched_iff check_24e467591258_23 e
example : tests check_24e467591258_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十六条（节选）　违反本条例规定，涉及其他行政主管部门权限的，由有关部门依法处理。
明示承办与办理环节
-/
def check_0e48293ea89e_36 : Rule :=
  ⟨"违反本条例规定，涉及其他行政主管部门权限的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_0e48293ea89e_36 (e : Evidence) :
    review check_0e48293ea89e_36 e = .matched ↔ confirmed check_0e48293ea89e_36 e :=
  matched_iff check_0e48293ea89e_36 e
example : tests check_0e48293ea89e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第二十五条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由市及区（市）县人民政府组织实施修复。
明示承办与办理环节
-/
def check_417873be954a_25 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "市及区（市）县人民政府", .operation, "组织实施修复"⟩
theorem rule_417873be954a_25 (e : Evidence) :
    review check_417873be954a_25 e = .matched ↔ confirmed check_417873be954a_25 e :=
  matched_iff check_417873be954a_25 e
example : tests check_417873be954a_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十一条（节选）　大连市特种海产品增养殖功能区，依据大连市海域功能区划进行划定，并由市海洋渔业行政主管部门向社会公布。
明示承办与办理环节
-/
def check_dd30426d3c99_11 : Rule :=
  ⟨"大连市特种海产品增养殖功能区，依据大连市海域功能区划进行划定，并", false, .department, "市海洋渔业行政主管部门", .publication, "向社会公布"⟩
theorem rule_dd30426d3c99_11 (e : Evidence) :
    review check_dd30426d3c99_11 e = .matched ↔ confirmed check_dd30426d3c99_11 e :=
  matched_iff check_dd30426d3c99_11 e
example : tests check_dd30426d3c99_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十五条（节选）　因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所的，由市及有关区（市）县人民政府依法组织关闭或者搬迁，
明示承办与办理环节
-/
def check_2ee7efad73e6_15 : Rule :=
  ⟨"因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所的，", false, .government, "市及有关区（市）县人民政府", .operation, "依法组织关闭或者搬迁"⟩
theorem rule_2ee7efad73e6_15 (e : Evidence) :
    review check_2ee7efad73e6_15 e = .matched ↔ confirmed check_2ee7efad73e6_15 e :=
  matched_iff check_2ee7efad73e6_15 e
example : tests check_2ee7efad73e6_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第三十条（节选）　本条例应用中的具体问题由大连市人民政府负责解释。
明示承办与办理环节
-/
def check_11720c215635_30 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "大连市人民政府", .response, "负责解释"⟩
theorem rule_11720c215635_30 (e : Evidence) :
    review check_11720c215635_30 e = .matched ↔ confirmed check_11720c215635_30 e :=
  matched_iff check_11720c215635_30 e
example : tests check_11720c215635_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三十六条（节选）　市、区（市）县人民政府及其有关部门、有关单位及其工作人员违反本条例规定，损害经营主体合法权益的，由有权机关责令改正，
明示承办与办理环节
-/
def check_7ac28435bc4a_36 : Rule :=
  ⟨"市、区（市）县人民政府及其有关部门、有关单位及其工作人员违反本条例规定，损害经营主体合法权益的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_7ac28435bc4a_36 (e : Evidence) :
    review check_7ac28435bc4a_36 e = .matched ↔ confirmed check_7ac28435bc4a_36 e :=
  matched_iff check_7ac28435bc4a_36 e
example : tests check_7ac28435bc4a_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十四条（节选）　轨道交通工程建设项目的勘察、测绘、设计、施工、监理、第三方检测等，应当通过招标由具备相应资质的单位承担。
明示承办与办理环节
-/
def check_146540e08c10_14 : Rule :=
  ⟨"轨道交通工程建设项目的勘察、测绘、设计、施工、监理、第三方检测等，应当通过招标", false, .unit, "具备相应资质的单位", .operation, "承担"⟩
theorem rule_146540e08c10_14 (e : Evidence) :
    review check_146540e08c10_14 e = .matched ↔ confirmed check_146540e08c10_14 e :=
  matched_iff check_146540e08c10_14 e
example : tests check_146540e08c10_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第六十一条（节选）　违反本条例的行为，涉及其他有关行政管理部门管理权限的，由有关行政管理部门依法处理。
明示承办与办理环节
-/
def check_146540e08c10_61 : Rule :=
  ⟨"违反本条例的行为，涉及其他有关行政管理部门管理权限的，", false, .department, "有关行政管理部门", .response, "依法处理"⟩
theorem rule_146540e08c10_61 (e : Evidence) :
    review check_146540e08c10_61 e = .matched ↔ confirmed check_146540e08c10_61 e :=
  matched_iff check_146540e08c10_61 e
example : tests check_146540e08c10_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十五条（节选）　违反本条例涉及其他主管部门权限的，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_073d63c669fb_35 : Rule :=
  ⟨"违反本条例涉及其他主管部门权限的，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_073d63c669fb_35 (e : Evidence) :
    review check_073d63c669fb_35 e = .matched ↔ confirmed check_073d63c669fb_35 e :=
  matched_iff check_073d63c669fb_35 e
example : tests check_073d63c669fb_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
