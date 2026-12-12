import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_6d9f1df4566d_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_6d9f1df4566d_47 (e : Evidence) :
    review check_6d9f1df4566d_47 e = .matched ↔ confirmed check_6d9f1df4566d_47 e :=
  matched_iff check_6d9f1df4566d_47 e
example : tests check_6d9f1df4566d_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十条（节选）　本市地方性法规的规定需要进一步明确具体含义或者地方性法规制定后出现新的情况需要明确适用依据的，由市人民代表大会常务委员会解释，
明示承办与办理环节
-/
def check_6d9f1df4566d_50 : Rule :=
  ⟨"本市地方性法规的规定需要进一步明确具体含义或者地方性法规制定后出现新的情况需要明确适用依据的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_6d9f1df4566d_50 (e : Evidence) :
    review check_6d9f1df4566d_50 e = .matched ↔ confirmed check_6d9f1df4566d_50 e :=
  matched_iff check_6d9f1df4566d_50 e
example : tests check_6d9f1df4566d_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十二条（节选）　有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会议程。
明示承办与办理环节
-/
def check_6d9f1df4566d_52 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会议程"⟩
theorem rule_6d9f1df4566d_52 (e : Evidence) :
    review check_6d9f1df4566d_52 e = .matched ↔ confirmed check_6d9f1df4566d_52 e :=
  matched_iff check_6d9f1df4566d_52 e
example : tests check_6d9f1df4566d_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第十二条（节选）　市人大常委会应当对有关重大事项决议、决定的贯彻执行情况进行检查，必要时，由主任会议决定将有关重大事项决议、决定执行情况提请市人大常委会审议。
明示承办与办理环节
-/
def check_ae071b282b93_12 : Rule :=
  ⟨"市人大常委会应当对有关重大事项决议、决定的贯彻执行情况进行检查，必要时，", false, .meeting, "主任会议", .decision, "决定将有关重大事项决议、决定执行情况提请市人大常委会审议"⟩
theorem rule_ae071b282b93_12 (e : Evidence) :
    review check_ae071b282b93_12 e = .matched ↔ confirmed check_ae071b282b93_12 e :=
  matched_iff check_ae071b282b93_12 e
example : tests check_ae071b282b93_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第七条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_c55ad1cb84af_7 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_c55ad1cb84af_7 (e : Evidence) :
    review check_c55ad1cb84af_7 e = .matched ↔ confirmed check_c55ad1cb84af_7 e :=
  matched_iff check_c55ad1cb84af_7 e
example : tests check_c55ad1cb84af_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十一条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_c55ad1cb84af_11 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_c55ad1cb84af_11 (e : Evidence) :
    review check_c55ad1cb84af_11 e = .matched ↔ confirmed check_c55ad1cb84af_11 e :=
  matched_iff check_c55ad1cb84af_11 e
example : tests check_c55ad1cb84af_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十三条（节选）　会议表决议案采用举手表决或者无记名按表决器方式，由主席团决定。
明示承办与办理环节
-/
def check_c55ad1cb84af_63 : Rule :=
  ⟨"会议表决议案采用举手表决或者无记名按表决器方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_c55ad1cb84af_63 (e : Evidence) :
    review check_c55ad1cb84af_63 e = .matched ↔ confirmed check_c55ad1cb84af_63 e :=
  matched_iff check_c55ad1cb84af_63 e
example : tests check_c55ad1cb84af_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十条（节选）　城市总体规划由市人民政府组织编制，
明示承办与办理环节
-/
def check_24cb41f81f3e_10 : Rule :=
  ⟨"城市总体规划", false, .government, "市人民政府", .operation, "组织编制"⟩
theorem rule_24cb41f81f3e_10 (e : Evidence) :
    review check_24cb41f81f3e_10 e = .matched ↔ confirmed check_24cb41f81f3e_10 e :=
  matched_iff check_24cb41f81f3e_10 e
example : tests check_24cb41f81f3e_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十四条（节选）　中心城区的控制性详细规划由市人民政府城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_24cb41f81f3e_14 : Rule :=
  ⟨"中心城区的控制性详细规划", false, .department, "市人民政府城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_24cb41f81f3e_14 (e : Evidence) :
    review check_24cb41f81f3e_14 e = .matched ↔ confirmed check_24cb41f81f3e_14 e :=
  matched_iff check_24cb41f81f3e_14 e
example : tests check_24cb41f81f3e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十九条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门责令停止建设；
明示承办与办理环节
-/
def check_24cb41f81f3e_69 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，", false, .department, "城乡规划主管部门", .order, "责令停止建设"⟩
theorem rule_24cb41f81f3e_69 (e : Evidence) :
    review check_24cb41f81f3e_69 e = .matched ↔ confirmed check_24cb41f81f3e_69 e :=
  matched_iff check_24cb41f81f3e_69 e
example : tests check_24cb41f81f3e_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十条（节选）　建设单位或者个人在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的，由乡镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_24cb41f81f3e_70 : Rule :=
  ⟨"建设单位或者个人在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的，", false, .government, "乡镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_24cb41f81f3e_70 (e : Evidence) :
    review check_24cb41f81f3e_70 e = .matched ↔ confirmed check_24cb41f81f3e_70 e :=
  matched_iff check_24cb41f81f3e_70 e
example : tests check_24cb41f81f3e_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十条（节选）　擅自拆迁或者占用中小学、幼儿园校园校舍，或者虽经批准，但未按规定归还和重建的，由市人民政府责令其限期改正，
明示承办与办理环节
-/
def check_c2c3829f3f39_20 : Rule :=
  ⟨"擅自拆迁或者占用中小学、幼儿园校园校舍，或者虽经批准，但未按规定归还和重建的，", false, .government, "市人民政府", .order, "责令其限期改正"⟩
theorem rule_c2c3829f3f39_20 (e : Evidence) :
    review check_c2c3829f3f39_20 e = .matched ↔ confirmed check_c2c3829f3f39_20 e :=
  matched_iff check_c2c3829f3f39_20 e
example : tests check_c2c3829f3f39_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二十九条（节选）　房地产中介服务人员承办业务，由其所在中介服务机构统一受理并与委托人签订书面中介服务合同，
明示承办与办理环节
-/
def check_fc7e751185bc_29 : Rule :=
  ⟨"房地产中介服务人员承办业务，", false, .agency, "其所在中介服务机构", .operation, "统一受理并与委托人签订书面中介服务合同"⟩
theorem rule_fc7e751185bc_29 (e : Evidence) :
    review check_fc7e751185bc_29 e = .matched ↔ confirmed check_fc7e751185bc_29 e :=
  matched_iff check_fc7e751185bc_29 e
example : tests check_fc7e751185bc_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十三条（节选）　本条例规定的行政处罚由城市管理综合执法部门负责实施，
明示承办与办理环节
-/
def check_e4c762e9c138_43 : Rule :=
  ⟨"本条例规定的行政处罚", false, .department, "城市管理综合执法部门", .operation, "负责实施"⟩
theorem rule_e4c762e9c138_43 (e : Evidence) :
    review check_e4c762e9c138_43 e = .matched ↔ confirmed check_e4c762e9c138_43 e :=
  matched_iff check_e4c762e9c138_43 e
example : tests check_e4c762e9c138_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十条（节选）　旗县区人民政府依据基本菜田保护区规划，负责划定基本菜田和后备菜田的区域、面积，经市农业行政主管部门核定后，由市国土资源和规划行政主管部门备案。
明示承办与办理环节
-/
def check_e87c20c9ba9e_10 : Rule :=
  ⟨"旗县区人民政府依据基本菜田保护区规划，负责划定基本菜田和后备菜田的区域、面积，经市农业行政主管部门核定后，", false, .department, "市国土资源和规划行政主管部门", .operation, "备案"⟩
theorem rule_e87c20c9ba9e_10 (e : Evidence) :
    review check_e87c20c9ba9e_10 e = .matched ↔ confirmed check_e87c20c9ba9e_10 e :=
  matched_iff check_e87c20c9ba9e_10 e
example : tests check_e87c20c9ba9e_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第七条（节选）　乡（镇）的总体规划和建设规划，要在旗县级人民政府建设行政主管部门的指导下，由所在乡（镇）人民政府负责组织编制，
明示承办与办理环节
-/
def check_5da3b8f500b4_7 : Rule :=
  ⟨"乡（镇）的总体规划和建设规划，要在旗县级人民政府建设行政主管部门的指导下，", false, .government, "所在乡（镇）人民政府", .drafting, "负责组织编制"⟩
theorem rule_5da3b8f500b4_7 (e : Evidence) :
    review check_5da3b8f500b4_7 e = .matched ↔ confirmed check_5da3b8f500b4_7 e :=
  matched_iff check_5da3b8f500b4_7 e
example : tests check_5da3b8f500b4_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十四条（节选）　违反本条例规定，在村庄、集镇规划区内，未按规划审批程序取得建设用地批准文件占用土地的，批准文件无效，占用的土地由旗县级人民政府责令退回。
明示承办与办理环节
-/
def check_5da3b8f500b4_34 : Rule :=
  ⟨"违反本条例规定，在村庄、集镇规划区内，未按规划审批程序取得建设用地批准文件占用土地的，批准文件无效，占用的土地", false, .government, "旗县级人民政府", .order, "责令退回"⟩
theorem rule_5da3b8f500b4_34 (e : Evidence) :
    review check_5da3b8f500b4_34 e = .matched ↔ confirmed check_5da3b8f500b4_34 e :=
  matched_iff check_5da3b8f500b4_34 e
example : tests check_5da3b8f500b4_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第五条（节选）　市、旗县区人民政府应急管理部门对本行政区域内的电动自行车消防安全管理工作实施监督管理，并由本级人民政府消防救援机构负责实施。
明示承办与办理环节
-/
def check_fd4f3347fa18_5 : Rule :=
  ⟨"市、旗县区人民政府应急管理部门对本行政区域内的电动自行车消防安全管理工作实施监督管理，并", false, .agency, "本级人民政府消防救援机构", .operation, "负责实施"⟩
theorem rule_fd4f3347fa18_5 (e : Evidence) :
    review check_fd4f3347fa18_5 e = .matched ↔ confirmed check_fd4f3347fa18_5 e :=
  matched_iff check_fd4f3347fa18_5 e
example : tests check_fd4f3347fa18_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
