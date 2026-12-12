import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十二条（节选）　列入年度立法计划的立法项目，未按时提请审议的，应当报请主任会议，由主任会议决定项目的调整。
明示承办与办理环节
-/
def check_9a18f0e06cd7_12 : Rule :=
  ⟨"列入年度立法计划的立法项目，未按时提请审议的，应当报请主任会议，", false, .meeting, "主任会议", .decision, "决定项目的调整"⟩
theorem rule_9a18f0e06cd7_12 (e : Evidence) :
    review check_9a18f0e06cd7_12 e = .matched ↔ confirmed check_9a18f0e06cd7_12 e :=
  matched_iff check_9a18f0e06cd7_12 e
example : tests check_9a18f0e06cd7_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第二十一条（节选）　遇有特殊情况的，由常委会主任会议决定听证会延期举行或者终止。
明示承办与办理环节
-/
def check_71a1000ee845_21 : Rule :=
  ⟨"遇有特殊情况的，", false, .meeting, "常委会主任会议", .decision, "决定听证会延期举行或者终止"⟩
theorem rule_71a1000ee845_21 (e : Evidence) :
    review check_71a1000ee845_21 e = .matched ↔ confirmed check_71a1000ee845_21 e :=
  matched_iff check_71a1000ee845_21 e
example : tests check_71a1000ee845_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四条（节选）　市人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_89354d4785b3_4 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_89354d4785b3_4 (e : Evidence) :
    review check_89354d4785b3_4 e = .matched ↔ confirmed check_89354d4785b3_4 e :=
  matched_iff check_89354d4785b3_4 e
example : tests check_89354d4785b3_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第十一条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_89354d4785b3_11 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_89354d4785b3_11 (e : Evidence) :
    review check_89354d4785b3_11 e = .matched ↔ confirmed check_89354d4785b3_11 e :=
  matched_iff check_89354d4785b3_11 e
example : tests check_89354d4785b3_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十五条（节选）　市人民代表大会会议选举和表决人选的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_89354d4785b3_45 : Rule :=
  ⟨"市人民代表大会会议选举和表决人选的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_89354d4785b3_45 (e : Evidence) :
    review check_89354d4785b3_45 e = .matched ↔ confirmed check_89354d4785b3_45 e :=
  matched_iff check_89354d4785b3_45 e
example : tests check_89354d4785b3_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十六条（节选）　市人民代表大会选举的市人民检察院检察长，按程序报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会主任会议组织进行宪法宣誓。
明示承办与办理环节
-/
def check_89354d4785b3_46 : Rule :=
  ⟨"市人民代表大会选举的市人民检察院检察长，按程序报经省人民代表大会常务委员会批准后，", false, .meeting, "市人民代表大会常务委员会主任会议", .operation, "组织进行宪法宣誓"⟩
theorem rule_89354d4785b3_46 (e : Evidence) :
    review check_89354d4785b3_46 e = .matched ↔ confirmed check_89354d4785b3_46 e :=
  matched_iff check_89354d4785b3_46 e
example : tests check_89354d4785b3_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十八条（节选）　罢免案提请大会全体会议表决前，被提出罢免的人员有权在主席团会议上和大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_89354d4785b3_48 : Rule :=
  ⟨"罢免案提请大会全体会议表决前，被提出罢免的人员有权在主席团会议上和大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_89354d4785b3_48 (e : Evidence) :
    review check_89354d4785b3_48 e = .matched ↔ confirmed check_89354d4785b3_48 e :=
  matched_iff check_89354d4785b3_48 e
example : tests check_89354d4785b3_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十二条（节选）　常务委员会组成人员、专门委员会成员辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_89354d4785b3_52 : Rule :=
  ⟨"常务委员会组成人员、专门委员会成员辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_89354d4785b3_52 (e : Evidence) :
    review check_89354d4785b3_52 e = .matched ↔ confirmed check_89354d4785b3_52 e :=
  matched_iff check_89354d4785b3_52 e
example : tests check_89354d4785b3_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十六条（节选）　本规则在市人民代表大会会议期间，由主席团负责解释；
明示承办与办理环节
-/
def check_89354d4785b3_66 : Rule :=
  ⟨"本规则在市人民代表大会会议期间，", false, .presidium, "主席团", .response, "负责解释"⟩
theorem rule_89354d4785b3_66 (e : Evidence) :
    review check_89354d4785b3_66 e = .matched ↔ confirmed check_89354d4785b3_66 e :=
  matched_iff check_89354d4785b3_66 e
example : tests check_89354d4785b3_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十二条（节选）　(二)全日制普通高级中学、职业中专学校、职业高级中学、完全中学或者普通中学、小学、幼儿园等多种办学层次并存的学校以及具有特色专业的学校，由市教育行政部门审批。
明示承办与办理环节
-/
def check_03b79c1e8901_12 : Rule :=
  ⟨"(二)全日制普通高级中学、职业中专学校、职业高级中学、完全中学或者普通中学、小学、幼儿园等多种办学层次并存的学校以及具有特色专业的学校，", false, .department, "市教育行政部门", .approval, "审批"⟩
theorem rule_03b79c1e8901_12 (e : Evidence) :
    review check_03b79c1e8901_12 e = .matched ↔ confirmed check_03b79c1e8901_12 e :=
  matched_iff check_03b79c1e8901_12 e
example : tests check_03b79c1e8901_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第三十条（节选）　本办法由福州市人民政府解释。
明示承办与办理环节
-/
def check_dd06532b5e90_30 : Rule :=
  ⟨"本办法", false, .government, "福州市人民政府", .response, "解释"⟩
theorem rule_dd06532b5e90_30 (e : Evidence) :
    review check_dd06532b5e90_30 e = .matched ↔ confirmed check_dd06532b5e90_30 e :=
  matched_iff check_dd06532b5e90_30 e
example : tests check_dd06532b5e90_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十八条（节选）　市、县（市）人民政府所在地的中心街区、广场、风景名胜区、历史文化街区以及滨海滨江的重要景观地带等可以由城乡规划主管部门组织编制城市设计，
可选承办与办理环节
-/
def check_563a7d952d40_18 : Rule :=
  ⟨"市、县（市）人民政府所在地的中心街区、广场、风景名胜区、历史文化街区以及滨海滨江的重要景观地带等可以", true, .department, "城乡规划主管部门", .operation, "组织编制城市设计"⟩
theorem rule_563a7d952d40_18 (e : Evidence) :
    review check_563a7d952d40_18 e = .matched ↔ confirmed check_563a7d952d40_18 e :=
  matched_iff check_563a7d952d40_18 e
example : tests check_563a7d952d40_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十八条（节选）　建筑物外立面修缮、加装电梯等简易工程项目，由城乡规划主管部门出具建设工程简易项目审批意见。
明示承办与办理环节
-/
def check_563a7d952d40_38 : Rule :=
  ⟨"建筑物外立面修缮、加装电梯等简易工程项目，", false, .department, "城乡规划主管部门", .operation, "出具建设工程简易项目审批意见"⟩
theorem rule_563a7d952d40_38 (e : Evidence) :
    review check_563a7d952d40_38 e = .matched ↔ confirmed check_563a7d952d40_38 e :=
  matched_iff check_563a7d952d40_38 e
example : tests check_563a7d952d40_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十五条（节选）　违反本规定，公民、法人和其他组织在参与寿山石雕刻技艺示范工作室评审中弄虚作假的，由市工业和信息化行政主管部门取消其参评资格；
明示承办与办理环节
-/
def check_23bec4089733_25 : Rule :=
  ⟨"违反本规定，公民、法人和其他组织在参与寿山石雕刻技艺示范工作室评审中弄虚作假的，", false, .department, "市工业和信息化行政主管部门", .response, "取消其参评资格"⟩
theorem rule_23bec4089733_25 (e : Evidence) :
    review check_23bec4089733_25 e = .matched ↔ confirmed check_23bec4089733_25 e :=
  matched_iff check_23bec4089733_25 e
example : tests check_23bec4089733_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第九条（节选）　拆建费用由建设单位承担。
明示承办与办理环节
-/
def check_30e244866e2f_9 : Rule :=
  ⟨"拆建费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_30e244866e2f_9 (e : Evidence) :
    review check_30e244866e2f_9 e = .matched ↔ confirmed check_30e244866e2f_9 e :=
  matched_iff check_30e244866e2f_9 e
example : tests check_30e244866e2f_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十三条（节选）　违反本规定，建筑垃圾运输车辆离开施工场地未冲洗干净的，由城市管理执法部门责令施工企业改正，
明示承办与办理环节
-/
def check_f4ed72f05a64_23 : Rule :=
  ⟨"违反本规定，建筑垃圾运输车辆离开施工场地未冲洗干净的，", false, .department, "城市管理执法部门", .order, "责令施工企业改正"⟩
theorem rule_f4ed72f05a64_23 (e : Evidence) :
    review check_f4ed72f05a64_23 e = .matched ↔ confirmed check_f4ed72f05a64_23 e :=
  matched_iff check_f4ed72f05a64_23 e
example : tests check_f4ed72f05a64_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十五条（节选）　违反本规定，擅自设立消纳场消纳建筑垃圾，由城市管理执法部门责令其限期清理，
明示承办与办理环节
-/
def check_f4ed72f05a64_25 : Rule :=
  ⟨"违反本规定，擅自设立消纳场消纳建筑垃圾，", false, .department, "城市管理执法部门", .order, "责令其限期清理"⟩
theorem rule_f4ed72f05a64_25 (e : Evidence) :
    review check_f4ed72f05a64_25 e = .matched ↔ confirmed check_f4ed72f05a64_25 e :=
  matched_iff check_f4ed72f05a64_25 e
example : tests check_f4ed72f05a64_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第八条（节选）　新建、扩建和改建水工程，其勘测、设计、施工、监理、检测应当由具有相应资质的单位承担，
明示承办与办理环节
-/
def check_2a1923a44b40_8 : Rule :=
  ⟨"新建、扩建和改建水工程，其勘测、设计、施工、监理、检测应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_2a1923a44b40_8 (e : Evidence) :
    review check_2a1923a44b40_8 e = .matched ↔ confirmed check_2a1923a44b40_8 e :=
  matched_iff check_2a1923a44b40_8 e
example : tests check_2a1923a44b40_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十七条（节选）　违反第十三条第七项规定的，由林业行政主管部门责令限期恢复原状；
明示承办与办理环节
-/
def check_f7de1b83eb1d_17 : Rule :=
  ⟨"违反第十三条第七项规定的，", false, .department, "林业行政主管部门", .order, "责令限期恢复原状"⟩
theorem rule_f7de1b83eb1d_17 (e : Evidence) :
    review check_f7de1b83eb1d_17 e = .matched ↔ confirmed check_f7de1b83eb1d_17 e :=
  matched_iff check_f7de1b83eb1d_17 e
example : tests check_f7de1b83eb1d_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第二十三条（节选）　违反本规定，公民、法人和其他组织在参与漆艺大师示范工作室、市级工艺美术名艺人、脱胎漆器传统工艺传承名匠评审中弄虚作假的，由市工业和信息化行政主管部门取消其参评资格；
明示承办与办理环节
-/
def check_2ad1c08051fc_23 : Rule :=
  ⟨"违反本规定，公民、法人和其他组织在参与漆艺大师示范工作室、市级工艺美术名艺人、脱胎漆器传统工艺传承名匠评审中弄虚作假的，", false, .department, "市工业和信息化行政主管部门", .response, "取消其参评资格"⟩
theorem rule_2ad1c08051fc_23 (e : Evidence) :
    review check_2ad1c08051fc_23 e = .matched ↔ confirmed check_2ad1c08051fc_23 e :=
  matched_iff check_2ad1c08051fc_23 e
example : tests check_2ad1c08051fc_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十七条（节选）　违反本条例第二十一条规定，给蔬菜基地造成污染的，由环境保护行政主管部门依法处理；
明示承办与办理环节
-/
def check_32a5609c54be_27 : Rule :=
  ⟨"违反本条例第二十一条规定，给蔬菜基地造成污染的，", false, .department, "环境保护行政主管部门", .response, "依法处理"⟩
theorem rule_32a5609c54be_27 (e : Evidence) :
    review check_32a5609c54be_27 e = .matched ↔ confirmed check_32a5609c54be_27 e :=
  matched_iff check_32a5609c54be_27 e
example : tests check_32a5609c54be_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第三十二条（节选）　本条例由市人民政府负责应用解释。
明示承办与办理环节
-/
def check_32a5609c54be_32 : Rule :=
  ⟨"本条例", false, .government, "市人民政府", .operation, "负责应用解释"⟩
theorem rule_32a5609c54be_32 (e : Evidence) :
    review check_32a5609c54be_32 e = .matched ↔ confirmed check_32a5609c54be_32 e :=
  matched_iff check_32a5609c54be_32 e
example : tests check_32a5609c54be_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第二十二条（节选）　违反本规定，公民、法人和其他组织在参与软木画技艺保护示范工作室、市级工艺美术名艺人评审中弄虚作假的，由市工业和信息化行政主管部门取消其参评资格；
明示承办与办理环节
-/
def check_458bcebead27_22 : Rule :=
  ⟨"违反本规定，公民、法人和其他组织在参与软木画技艺保护示范工作室、市级工艺美术名艺人评审中弄虚作假的，", false, .department, "市工业和信息化行政主管部门", .response, "取消其参评资格"⟩
theorem rule_458bcebead27_22 (e : Evidence) :
    review check_458bcebead27_22 e = .matched ↔ confirmed check_458bcebead27_22 e :=
  matched_iff check_458bcebead27_22 e
example : tests check_458bcebead27_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十五条（节选）　从事其他行业生产经营的，由爱国卫生主管部门责令限期改正，
明示承办与办理环节
-/
def check_d4bce5fd1a53_25 : Rule :=
  ⟨"从事其他行业生产经营的，", false, .department, "爱国卫生主管部门", .order, "责令限期改正"⟩
theorem rule_d4bce5fd1a53_25 (e : Evidence) :
    review check_d4bce5fd1a53_25 e = .matched ↔ confirmed check_d4bce5fd1a53_25 e :=
  matched_iff check_d4bce5fd1a53_25 e
example : tests check_d4bce5fd1a53_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第五条（节选）　风景名胜区按其景观的观赏、文化、科学价值和环境质量、规模大小及游览条件等因素，由风景名胜区主管部门负责申报国家重点风景名胜区、省级风景名胜区、市县级风景名胜区的具体工作。
明示承办与办理环节
-/
def check_f0449ff03fe0_5 : Rule :=
  ⟨"风景名胜区按其景观的观赏、文化、科学价值和环境质量、规模大小及游览条件等因素，", false, .department, "风景名胜区主管部门", .operation, "负责申报国家重点风景名胜区、省级风景名胜区、市县级风景名胜区的具体工作"⟩
theorem rule_f0449ff03fe0_5 (e : Evidence) :
    review check_f0449ff03fe0_5 e = .matched ↔ confirmed check_f0449ff03fe0_5 e :=
  matched_iff check_f0449ff03fe0_5 e
example : tests check_f0449ff03fe0_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第九条（节选）　风景名胜区总体规划在所属的市、县（市）人民政府领导下，由风景名胜区主管部门组织编制，
明示承办与办理环节
-/
def check_f0449ff03fe0_9 : Rule :=
  ⟨"风景名胜区总体规划在所属的市、县（市）人民政府领导下，", false, .department, "风景名胜区主管部门", .operation, "组织编制"⟩
theorem rule_f0449ff03fe0_9 (e : Evidence) :
    review check_f0449ff03fe0_9 e = .matched ↔ confirmed check_f0449ff03fe0_9 e :=
  matched_iff check_f0449ff03fe0_9 e
example : tests check_f0449ff03fe0_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十六条（节选）　具体实施办法由市人民政府制定。
明示承办与办理环节
-/
def check_f6bc89bb9f93_16 : Rule :=
  ⟨"具体实施办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_f6bc89bb9f93_16 (e : Evidence) :
    review check_f6bc89bb9f93_16 e = .matched ↔ confirmed check_f6bc89bb9f93_16 e :=
  matched_iff check_f6bc89bb9f93_16 e
example : tests check_f6bc89bb9f93_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十四条（节选）　违反本条例第八条规定，由福州市环境保护行政主管部门依法处理。
明示承办与办理环节
-/
def check_e74110da441e_24 : Rule :=
  ⟨"违反本条例第八条规定，", false, .department, "福州市环境保护行政主管部门", .response, "依法处理"⟩
theorem rule_e74110da441e_24 (e : Evidence) :
    review check_e74110da441e_24 e = .matched ↔ confirmed check_e74110da441e_24 e :=
  matched_iff check_e74110da441e_24 e
example : tests check_e74110da441e_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十八条（节选）　违反本条例第十五条规定，由长乐市环境保护行政主管部门依法处理。
明示承办与办理环节
-/
def check_e74110da441e_28 : Rule :=
  ⟨"违反本条例第十五条规定，", false, .department, "长乐市环境保护行政主管部门", .response, "依法处理"⟩
theorem rule_e74110da441e_28 (e : Evidence) :
    review check_e74110da441e_28 e = .matched ↔ confirmed check_e74110da441e_28 e :=
  matched_iff check_e74110da441e_28 e
example : tests check_e74110da441e_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十条（节选）　违反本条例第二十条规定，由无线电管理机构依法处理。
明示承办与办理环节
-/
def check_e74110da441e_30 : Rule :=
  ⟨"违反本条例第二十条规定，", false, .agency, "无线电管理机构", .response, "依法处理"⟩
theorem rule_e74110da441e_30 (e : Evidence) :
    review check_e74110da441e_30 e = .matched ↔ confirmed check_e74110da441e_30 e :=
  matched_iff check_e74110da441e_30 e
example : tests check_e74110da441e_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十一条（节选）　违反本条例第二十一条规定的，由当地城乡规划行政主管部门责令自行拆除，
明示承办与办理环节
-/
def check_e74110da441e_31 : Rule :=
  ⟨"违反本条例第二十一条规定的，", false, .department, "当地城乡规划行政主管部门", .order, "责令自行拆除"⟩
theorem rule_e74110da441e_31 (e : Evidence) :
    review check_e74110da441e_31 e = .matched ↔ confirmed check_e74110da441e_31 e :=
  matched_iff check_e74110da441e_31 e
example : tests check_e74110da441e_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十九条（节选）　本条例由福州市人民政府负责解释。
明示承办与办理环节
-/
def check_30687452a989_39 : Rule :=
  ⟨"本条例", false, .government, "福州市人民政府", .response, "负责解释"⟩
theorem rule_30687452a989_39 (e : Evidence) :
    review check_30687452a989_39 e = .matched ↔ confirmed check_30687452a989_39 e :=
  matched_iff check_30687452a989_39 e
example : tests check_30687452a989_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
