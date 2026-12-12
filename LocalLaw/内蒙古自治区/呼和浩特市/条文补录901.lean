import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十七条（节选）　代表可以参加市人民代表大会常务委员会组织的执法检查和其他活动。
主体许可行为
-/
def check_271db2382d6f_17 : Rule := ⟨.may, none, some "代表", "参加市人民代表大会常务委员会组织的执法检查和其他活动"⟩
theorem rule_271db2382d6f_17 (x : Request) :
    basis check_271db2382d6f_17 x = .allowed ↔ established check_271db2382d6f_17 x :=
  basis_iff check_271db2382d6f_17 x
example : tests check_271db2382d6f_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十九条（节选）　市人民代表大会常务委员会和旗县区人民代表大会常务委员会可以根据实际情况在办公区内设立人大代表之家。
主体许可行为
-/
def check_271db2382d6f_19 : Rule := ⟨.may, none, some "市人民代表大会常务委员会和旗县区人民代表大会常务委员会", "根据实际情况在办公区内设立人大代表之家"⟩
theorem rule_271db2382d6f_19 (x : Request) :
    basis check_271db2382d6f_19 x = .allowed ↔ established check_271db2382d6f_19 x :=
  basis_iff check_271db2382d6f_19 x
example : tests check_271db2382d6f_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十条（节选）　专业代表可以入驻专业代表之家（站）。
主体许可行为
-/
def check_271db2382d6f_20 : Rule := ⟨.may, none, some "专业代表", "入驻专业代表之家（站）"⟩
theorem rule_271db2382d6f_20 (x : Request) :
    basis check_271db2382d6f_20 x = .allowed ↔ established check_271db2382d6f_20 x :=
  basis_iff check_271db2382d6f_20 x
example : tests check_271db2382d6f_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十八条（节选）　在起草地方性法规或者开展专题调研活动时，可以邀请专业代表小组成员参加。
条件许可行为
-/
def check_271db2382d6f_28 : Rule := ⟨.may, some "在起草地方性法规或者开展专题调研活动时", none, "邀请专业代表小组成员参加"⟩
theorem rule_271db2382d6f_28 (x : Request) :
    basis check_271db2382d6f_28 x = .allowed ↔ established check_271db2382d6f_28 x :=
  basis_iff check_271db2382d6f_28 x
example : tests check_271db2382d6f_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第三十二条（节选）　原选举单位有权依照法律程序罢免由它选出的代表。
主体权利行使
-/
def check_271db2382d6f_32 : Rule := ⟨.right, none, some "原选举单位", "依照法律程序罢免由它选出的代表"⟩
theorem rule_271db2382d6f_32 (x : Request) :
    basis check_271db2382d6f_32 x = .entitled ↔ established check_271db2382d6f_32 x :=
  basis_iff check_271db2382d6f_32 x
example : tests check_271db2382d6f_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十条（节选）　常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_6d9f1df4566d_30 : Rule := ⟨.may, some "常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_6d9f1df4566d_30 (x : Request) :
    basis check_6d9f1df4566d_30 x = .allowed ↔ established check_6d9f1df4566d_30 x :=
  basis_iff check_6d9f1df4566d_30 x
example : tests check_6d9f1df4566d_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十三条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_1e6d29cf4ee6_23 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_1e6d29cf4ee6_23 (x : Request) :
    basis check_1e6d29cf4ee6_23 x = .allowed ↔ established check_1e6d29cf4ee6_23 x :=
  basis_iff check_1e6d29cf4ee6_23 x
example : tests check_1e6d29cf4ee6_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第十一条（节选）　执行时间较长的，可以分阶段报告。
条件许可行为
-/
def check_ae071b282b93_11 : Rule := ⟨.may, some "执行时间较长的", none, "分阶段报告"⟩
theorem rule_ae071b282b93_11 (x : Request) :
    basis check_ae071b282b93_11 x = .allowed ↔ established check_ae071b282b93_11 x :=
  basis_iff check_ae071b282b93_11 x
example : tests check_ae071b282b93_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十四条（节选）　市长、主任、院长、检察长因故不能到会时，可以委托副市长、副主任、副院长、副检察长到会作报告。
条件许可行为
-/
def check_225dcff0277c_24 : Rule := ⟨.may, some "市长、主任、院长、检察长因故不能到会时", none, "委托副市长、副主任、副院长、副检察长到会作报告"⟩
theorem rule_225dcff0277c_24 (x : Request) :
    basis check_225dcff0277c_24 x = .allowed ↔ established check_225dcff0277c_24 x :=
  basis_iff check_225dcff0277c_24 x
example : tests check_225dcff0277c_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十六条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_c55ad1cb84af_56 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_c55ad1cb84af_56 (x : Request) :
    basis check_c55ad1cb84af_56 x = .allowed ↔ established check_c55ad1cb84af_56 x :=
  basis_iff check_c55ad1cb84af_56 x
example : tests check_c55ad1cb84af_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十五条（节选）　业主委员会可以设立候补委员制度。
主体许可行为
-/
def check_09efb66b2d87_25 : Rule := ⟨.may, none, some "业主委员会", "设立候补委员制度"⟩
theorem rule_09efb66b2d87_25 (x : Request) :
    basis check_09efb66b2d87_25 x = .allowed ↔ established check_09efb66b2d87_25 x :=
  basis_iff check_09efb66b2d87_25 x
example : tests check_09efb66b2d87_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第二十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8b889ea7ac66_21 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8b889ea7ac66_21 (x : Request) :
    basis check_8b889ea7ac66_21 x = .allowed ↔ established check_8b889ea7ac66_21 x :=
  basis_iff check_8b889ea7ac66_21 x
example : tests check_8b889ea7ac66_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
原文节选
第十六条（节选）　各级国防教育工作机构可以利用全民国防教育日组织举办国防教育报告会、国防知识竞赛、文艺演出、参观国防教育基地等多种活动形式集中开展国防教育。
主体许可行为
-/
def check_e3b179dc95d2_16 : Rule := ⟨.may, none, some "各级国防教育工作机构", "利用全民国防教育日组织举办国防教育报告会、国防知识竞赛、文艺演出、参观国防教育基地等多种活动形式集中开展国防教育"⟩
theorem rule_e3b179dc95d2_16 (x : Request) :
    basis check_e3b179dc95d2_16 x = .allowed ↔ established check_e3b179dc95d2_16 x :=
  basis_iff check_e3b179dc95d2_16 x
example : tests check_e3b179dc95d2_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十条（节选）　建设单位根据规划条件委托编制用地权属范围内的修建性详细规划或者建设工程设计方案后，可以申请规划审查。
条件许可行为
-/
def check_24cb41f81f3e_40 : Rule := ⟨.may, some "建设单位根据规划条件委托编制用地权属范围内的修建性详细规划或者建设工程设计方案后", none, "申请规划审查"⟩
theorem rule_24cb41f81f3e_40 (x : Request) :
    basis check_24cb41f81f3e_40 x = .allowed ↔ established check_24cb41f81f3e_40 x :=
  basis_iff check_24cb41f81f3e_40 x
example : tests check_24cb41f81f3e_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十五条（节选）　市人民政府可以根据国家标准和技术规范制定城乡规划管理技术规定。
主体许可行为
-/
def check_24cb41f81f3e_75 : Rule := ⟨.may, none, some "市人民政府", "根据国家标准和技术规范制定城乡规划管理技术规定"⟩
theorem rule_24cb41f81f3e_75 (x : Request) :
    basis check_24cb41f81f3e_75 x = .allowed ↔ established check_24cb41f81f3e_75 x :=
  basis_iff check_24cb41f81f3e_75 x
example : tests check_24cb41f81f3e_75 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十五条（节选）　对自管供热设施无管理能力的，可以委托供热单位有偿代管。
条件许可行为
-/
def check_56ef24c27cfe_15 : Rule := ⟨.may, some "对自管供热设施无管理能力的", none, "委托供热单位有偿代管"⟩
theorem rule_56ef24c27cfe_15 (x : Request) :
    basis check_56ef24c27cfe_15 x = .allowed ↔ established check_56ef24c27cfe_15 x :=
  basis_iff check_56ef24c27cfe_15 x
example : tests check_56ef24c27cfe_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十三条（节选）　负有生态环境保护监督管理职责的部门有权依法对管辖范围内污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查。
主体权利行使
-/
def check_27e40f54ab2c_13 : Rule := ⟨.right, none, some "负有生态环境保护监督管理职责的部门", "依法对管辖范围内污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查"⟩
theorem rule_27e40f54ab2c_13 (x : Request) :
    basis check_27e40f54ab2c_13 x = .entitled ↔ established check_27e40f54ab2c_13 x :=
  basis_iff check_27e40f54ab2c_13 x
example : tests check_27e40f54ab2c_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十一条（节选）　市人民政府生态环境主管部门可以对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测。
主体许可行为
-/
def check_27e40f54ab2c_21 : Rule := ⟨.may, none, some "市人民政府生态环境主管部门", "对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_27e40f54ab2c_21 (x : Request) :
    basis check_27e40f54ab2c_21 x = .allowed ↔ established check_27e40f54ab2c_21 x :=
  basis_iff check_27e40f54ab2c_21 x
example : tests check_27e40f54ab2c_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第七条（节选）　新就业形态劳动者可以加入平台企业、平台合作用工企业等用人单位的工会；
主体许可行为
-/
def check_267bdf562330_7 : Rule := ⟨.may, none, some "新就业形态劳动者", "加入平台企业、平台合作用工企业等用人单位的工会"⟩
theorem rule_267bdf562330_7 (x : Request) :
    basis check_267bdf562330_7 x = .allowed ↔ established check_267bdf562330_7 x :=
  basis_iff check_267bdf562330_7 x
example : tests check_267bdf562330_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第十九条（节选）　市人民政府认为有必要实行政府指导价的，可以向自治区人民政府价格主管部门申请。
条件许可行为
-/
def check_36f1bc958b6e_19 : Rule := ⟨.may, some "市人民政府认为有必要实行政府指导价的", none, "向自治区人民政府价格主管部门申请"⟩
theorem rule_36f1bc958b6e_19 (x : Request) :
    basis check_36f1bc958b6e_19 x = .allowed ↔ established check_36f1bc958b6e_19 x :=
  basis_iff check_36f1bc958b6e_19 x
example : tests check_36f1bc958b6e_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第九条（节选）　投标人或者其他利害关系人认为招标投标活动不符合法律、法规和规章规定的，有权依法向住房和城乡建设行政主管部门投诉。
条件权利行使
-/
def check_ec59706402f5_9 : Rule := ⟨.right, some "投标人或者其他利害关系人认为招标投标活动不符合法律、法规和规章规定的", none, "依法向住房和城乡建设行政主管部门投诉"⟩
theorem rule_ec59706402f5_9 (x : Request) :
    basis check_ec59706402f5_9 x = .entitled ↔ established check_ec59706402f5_9 x :=
  basis_iff check_ec59706402f5_9 x
example : tests check_ec59706402f5_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十五条（节选）　房屋使用安全责任人认为房屋使用安全存在隐患的，可以向房屋安全鉴定机构和其他符合条件的单位申请鉴定。
条件许可行为
-/
def check_c6254c05db57_15 : Rule := ⟨.may, some "房屋使用安全责任人认为房屋使用安全存在隐患的", none, "向房屋安全鉴定机构和其他符合条件的单位申请鉴定"⟩
theorem rule_c6254c05db57_15 (x : Request) :
    basis check_c6254c05db57_15 x = .allowed ↔ established check_c6254c05db57_15 x :=
  basis_iff check_c6254c05db57_15 x
example : tests check_c6254c05db57_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十三条（节选）　任何单位和个人发现房屋存在安全隐患的，有权向房屋所在地乡镇、街道办事处、房屋使用安全管理行政主管部门报告。
条件权利行使
-/
def check_c6254c05db57_23 : Rule := ⟨.right, some "任何单位和个人发现房屋存在安全隐患的", none, "向房屋所在地乡镇、街道办事处、房屋使用安全管理行政主管部门报告"⟩
theorem rule_c6254c05db57_23 (x : Request) :
    basis check_c6254c05db57_23 x = .entitled ↔ established check_c6254c05db57_23 x :=
  basis_iff check_c6254c05db57_23 x
example : tests check_c6254c05db57_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十九条（节选）　当事人不服的，可以向人民法院起诉。
条件许可行为
-/
def check_c6254c05db57_29 : Rule := ⟨.may, some "当事人不服的", none, "向人民法院起诉"⟩
theorem rule_c6254c05db57_29 (x : Request) :
    basis check_c6254c05db57_29 x = .allowed ↔ established check_c6254c05db57_29 x :=
  basis_iff check_c6254c05db57_29 x
example : tests check_c6254c05db57_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十三条（节选）　旅游经营者可以依法成立或者加入旅游行业协会。
主体许可行为
-/
def check_664afed4335e_13 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者加入旅游行业协会"⟩
theorem rule_664afed4335e_13 (x : Request) :
    basis check_664afed4335e_13 x = .allowed ↔ established check_664afed4335e_13 x :=
  basis_iff check_664afed4335e_13 x
example : tests check_664afed4335e_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十九条（节选）　旅游者有特殊需求的，可以与旅行社特别约定。
条件许可行为
-/
def check_664afed4335e_19 : Rule := ⟨.may, some "旅游者有特殊需求的", none, "与旅行社特别约定"⟩
theorem rule_664afed4335e_19 (x : Request) :
    basis check_664afed4335e_19 x = .allowed ↔ established check_664afed4335e_19 x :=
  basis_iff check_664afed4335e_19 x
example : tests check_664afed4335e_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十九条（节选）　残疾人的合法权益受到侵害的，有权向市和旗县区残疾人联合会投诉。
条件权利行使
-/
def check_b0f34160bb11_29 : Rule := ⟨.right, some "残疾人的合法权益受到侵害的", none, "向市和旗县区残疾人联合会投诉"⟩
theorem rule_b0f34160bb11_29 (x : Request) :
    basis check_b0f34160bb11_29 x = .entitled ↔ established check_b0f34160bb11_29 x :=
  basis_iff check_b0f34160bb11_29 x
example : tests check_b0f34160bb11_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十二条（节选）　有关当事人对事故原因有争议的，可以委托具有相应资质的技术鉴定机构进行技术鉴定。
条件许可行为
-/
def check_88d370355f8e_52 : Rule := ⟨.may, some "有关当事人对事故原因有争议的", none, "委托具有相应资质的技术鉴定机构进行技术鉴定"⟩
theorem rule_88d370355f8e_52 (x : Request) :
    basis check_88d370355f8e_52 x = .allowed ↔ established check_88d370355f8e_52 x :=
  basis_iff check_88d370355f8e_52 x
example : tests check_88d370355f8e_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十条（节选）　工业用水重复利用率达不到要求的，可以酌减用水计划。
条件许可行为
-/
def check_f1a076bad943_20 : Rule := ⟨.may, some "工业用水重复利用率达不到要求的", none, "酌减用水计划"⟩
theorem rule_f1a076bad943_20 (x : Request) :
    basis check_f1a076bad943_20 x = .allowed ↔ established check_f1a076bad943_20 x :=
  basis_iff check_f1a076bad943_20 x
example : tests check_f1a076bad943_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第八条（节选）　任何单位和个人有权对破坏文化轴带内公共文化设施、艺术作品、景观大道和公园绿地等违法行为向人民政府及其有关部门举报。
主体权利行使
-/
def check_81a747b44da5_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏文化轴带内公共文化设施、艺术作品、景观大道和公园绿地等违法行为向人民政府及其有关部门举报"⟩
theorem rule_81a747b44da5_8 (x : Request) :
    basis check_81a747b44da5_8 x = .entitled ↔ established check_81a747b44da5_8 x :=
  basis_iff check_81a747b44da5_8 x
example : tests check_81a747b44da5_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第十二条（节选）　长城点段有实际管辖单位或者利用单位的，可以确定该单位为保护机构。
条件许可行为
-/
def check_c3a324e72b22_12 : Rule := ⟨.may, some "长城点段有实际管辖单位或者利用单位的", none, "确定该单位为保护机构"⟩
theorem rule_c3a324e72b22_12 (x : Request) :
    basis check_c3a324e72b22_12 x = .allowed ↔ established check_c3a324e72b22_12 x :=
  basis_iff check_c3a324e72b22_12 x
example : tests check_c3a324e72b22_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
