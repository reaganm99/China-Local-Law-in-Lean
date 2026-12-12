import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十五条（节选）　以专利权作价出资入股的，可以占公司注册资本中非货币财产作价出资金额的法定最高限额。
条件许可行为
-/
def check_c68baed0e66b_15 : Rule := ⟨.may, some "以专利权作价出资入股的", none, "占公司注册资本中非货币财产作价出资金额的法定最高限额"⟩
theorem rule_c68baed0e66b_15 (x : Request) :
    basis check_c68baed0e66b_15 x = .allowed ↔ established check_c68baed0e66b_15 x :=
  basis_iff check_c68baed0e66b_15 x
example : tests check_c68baed0e66b_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十三条（节选）　评选省科学技术奖励、人才奖励等项目时，可以在医药卫生序列中实行对中医药专业的单独评审或者划定比例。
条件许可行为
-/
def check_83c1cf6cfbdb_53 : Rule := ⟨.may, some "评选省科学技术奖励、人才奖励等项目时", none, "在医药卫生序列中实行对中医药专业的单独评审或者划定比例"⟩
theorem rule_83c1cf6cfbdb_53 (x : Request) :
    basis check_83c1cf6cfbdb_53 x = .allowed ↔ established check_83c1cf6cfbdb_53 x :=
  basis_iff check_83c1cf6cfbdb_53 x
example : tests check_83c1cf6cfbdb_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十五条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_645dd113abd4_15 : Rule := ⟨.may, none, some "不同选区选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_645dd113abd4_15 (x : Request) :
    basis check_645dd113abd4_15 x = .allowed ↔ established check_645dd113abd4_15 x :=
  basis_iff check_645dd113abd4_15 x
example : tests check_645dd113abd4_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十八条（节选）　接受辞职时，可以采用无记名表决方式或者其他方式。
条件许可行为
-/
def check_645dd113abd4_18 : Rule := ⟨.may, some "接受辞职时", none, "采用无记名表决方式或者其他方式"⟩
theorem rule_645dd113abd4_18 (x : Request) :
    basis check_645dd113abd4_18 x = .allowed ↔ established check_645dd113abd4_18 x :=
  basis_iff check_645dd113abd4_18 x
example : tests check_645dd113abd4_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十九条（节选）　有代表三人以上的居民地区或者生产单位可以组织代表小组。
主体许可行为
-/
def check_645dd113abd4_29 : Rule := ⟨.may, none, some "有代表三人以上的居民地区或者生产单位", "组织代表小组"⟩
theorem rule_645dd113abd4_29 (x : Request) :
    basis check_645dd113abd4_29 x = .allowed ↔ established check_645dd113abd4_29 x :=
  basis_iff check_645dd113abd4_29 x
example : tests check_645dd113abd4_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十四条（节选）　处理个人信息有误的，个人有权请求更正或者删除；
条件权利行使
-/
def check_7dddee3249dd_34 : Rule := ⟨.right, some "处理个人信息有误的", some "个人", "请求更正或者删除"⟩
theorem rule_7dddee3249dd_34 (x : Request) :
    basis check_7dddee3249dd_34 x = .entitled ↔ established check_7dddee3249dd_34 x :=
  basis_iff check_7dddee3249dd_34 x
example : tests check_7dddee3249dd_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四十二条（节选）　人力资源社会保障行政部门可以依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容。
主体许可行为
-/
def check_7dddee3249dd_42 : Rule := ⟨.may, none, some "人力资源社会保障行政部门", "依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容"⟩
theorem rule_7dddee3249dd_42 (x : Request) :
    basis check_7dddee3249dd_42 x = .allowed ↔ established check_7dddee3249dd_42 x :=
  basis_iff check_7dddee3249dd_42 x
example : tests check_7dddee3249dd_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十五条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_98337048664b_25 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_98337048664b_25 (x : Request) :
    basis check_98337048664b_25 x = .allowed ↔ established check_98337048664b_25 x :=
  basis_iff check_98337048664b_25 x
example : tests check_98337048664b_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十三条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_98337048664b_33 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_98337048664b_33 (x : Request) :
    basis check_98337048664b_33 x = .allowed ↔ established check_98337048664b_33 x :=
  basis_iff check_98337048664b_33 x
example : tests check_98337048664b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十条（节选）　设区的市的人民代表大会常务委员会在地方性法规通过前，可以就地方性法规案有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通。
条件许可行为
-/
def check_98337048664b_50 : Rule := ⟨.may, some "设区的市的人民代表大会常务委员会在地方性法规通过前", none, "就地方性法规案有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通"⟩
theorem rule_98337048664b_50 (x : Request) :
    basis check_98337048664b_50 x = .allowed ↔ established check_98337048664b_50 x :=
  basis_iff check_98337048664b_50 x
example : tests check_98337048664b_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十八条（节选）　省人民代表大会有权改变或者撤销省人民代表大会常务委员会制定的和批准的不适当的地方性法规。
主体权利行使
-/
def check_98337048664b_68 : Rule := ⟨.right, none, some "省人民代表大会", "改变或者撤销省人民代表大会常务委员会制定的和批准的不适当的地方性法规"⟩
theorem rule_98337048664b_68 (x : Request) :
    basis check_98337048664b_68 x = .entitled ↔ established check_98337048664b_68 x :=
  basis_iff check_98337048664b_68 x
example : tests check_98337048664b_68 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十一条（节选）　专门委员会或者常务委员会工作机构组织起草的，可以成立由人大专门委员会、常务委员会工作机构、省政府部门、专家学者等共同参加的起草小组。
条件许可行为
-/
def check_98337048664b_81 : Rule := ⟨.may, some "专门委员会或者常务委员会工作机构组织起草的", none, "成立由人大专门委员会、常务委员会工作机构、省政府部门、专家学者等共同参加的起草小组"⟩
theorem rule_98337048664b_81 (x : Request) :
    basis check_98337048664b_81 x = .allowed ↔ established check_98337048664b_81 x :=
  basis_iff check_98337048664b_81 x
example : tests check_98337048664b_81 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十六条（节选）　地方性法规实施一段时间后，省人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构可以组织对地方性法规或者地方性法规中的有关规定进行立法后评估。
条件许可行为
-/
def check_98337048664b_86 : Rule := ⟨.may, some "地方性法规实施一段时间后", some "省人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构", "组织对地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_98337048664b_86 (x : Request) :
    basis check_98337048664b_86 x = .allowed ↔ established check_98337048664b_86 x :=
  basis_iff check_98337048664b_86 x
example : tests check_98337048664b_86 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十六条（节选）　常务委员会在省人民代表大会闭会期间，可以决定撤销个别副省长的职务；
条件许可行为
-/
def check_8b1f4985a375_26 : Rule := ⟨.may, some "常务委员会在省人民代表大会闭会期间", none, "决定撤销个别副省长的职务"⟩
theorem rule_8b1f4985a375_26 (x : Request) :
    basis check_8b1f4985a375_26 x = .allowed ↔ established check_8b1f4985a375_26 x :=
  basis_iff check_8b1f4985a375_26 x
example : tests check_8b1f4985a375_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_43e1d2b81e64_30 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_43e1d2b81e64_30 (x : Request) :
    basis check_43e1d2b81e64_30 x = .allowed ↔ established check_43e1d2b81e64_30 x :=
  basis_iff check_43e1d2b81e64_30 x
example : tests check_43e1d2b81e64_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_43e1d2b81e64_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_43e1d2b81e64_58 (x : Request) :
    basis check_43e1d2b81e64_58 x = .allowed ↔ established check_43e1d2b81e64_58 x :=
  basis_iff check_43e1d2b81e64_58 x
example : tests check_43e1d2b81e64_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十五条（节选）　人力资源和社会保障主管部门、同级总工会、企业代表组织可以对聘任的工资集体协商指导员和协商代表进行培训。
主体许可行为
-/
def check_872e9c994410_15 : Rule := ⟨.may, none, some "人力资源和社会保障主管部门、同级总工会、企业代表组织", "对聘任的工资集体协商指导员和协商代表进行培训"⟩
theorem rule_872e9c994410_15 (x : Request) :
    basis check_872e9c994410_15 x = .allowed ↔ established check_872e9c994410_15 x :=
  basis_iff check_872e9c994410_15 x
example : tests check_872e9c994410_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十六条（节选）　上一级工会和上一级企业代表组织可以派员指导。
主体许可行为
-/
def check_872e9c994410_26 : Rule := ⟨.may, none, some "上一级工会和上一级企业代表组织", "派员指导"⟩
theorem rule_872e9c994410_26 (x : Request) :
    basis check_872e9c994410_26 x = .allowed ↔ established check_872e9c994410_26 x :=
  basis_iff check_872e9c994410_26 x
example : tests check_872e9c994410_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十六条（节选）　对拒不改正的，可以向人力资源和社会保障主管部门提出处理意见和建议。
条件许可行为
-/
def check_872e9c994410_46 : Rule := ⟨.may, some "对拒不改正的", none, "向人力资源和社会保障主管部门提出处理意见和建议"⟩
theorem rule_872e9c994410_46 (x : Request) :
    basis check_872e9c994410_46 x = .allowed ↔ established check_872e9c994410_46 x :=
  basis_iff check_872e9c994410_46 x
example : tests check_872e9c994410_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十七条（节选）　职工方与企业方因履行工资专项集体合同发生争议的，可以协商解决；
条件许可行为
-/
def check_872e9c994410_47 : Rule := ⟨.may, some "职工方与企业方因履行工资专项集体合同发生争议的", none, "协商解决"⟩
theorem rule_872e9c994410_47 (x : Request) :
    basis check_872e9c994410_47 x = .allowed ↔ established check_872e9c994410_47 x :=
  basis_iff check_872e9c994410_47 x
example : tests check_872e9c994410_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十七条（节选）　任何单位和个人有权向有关机关投诉举报侵害企业和企业经营者合法权益的行为。
主体权利行使
-/
def check_53e4e1419acc_27 : Rule := ⟨.right, none, some "任何单位和个人", "向有关机关投诉举报侵害企业和企业经营者合法权益的行为"⟩
theorem rule_53e4e1419acc_27 (x : Request) :
    basis check_53e4e1419acc_27 x = .entitled ↔ established check_53e4e1419acc_27 x :=
  basis_iff check_53e4e1419acc_27 x
example : tests check_53e4e1419acc_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十一条（节选）　职工代表可以连选连任。
主体许可行为
-/
def check_4b53a8c74d37_11 : Rule := ⟨.may, none, some "职工代表", "连选连任"⟩
theorem rule_4b53a8c74d37_11 (x : Request) :
    basis check_4b53a8c74d37_11 x = .allowed ↔ established check_4b53a8c74d37_11 x :=
  basis_iff check_4b53a8c74d37_11 x
example : tests check_4b53a8c74d37_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第二十条（节选）　企业工会或者企业可以对成绩突出的职工予以奖励。
主体许可行为
-/
def check_4b53a8c74d37_20 : Rule := ⟨.may, none, some "企业工会或者企业", "对成绩突出的职工予以奖励"⟩
theorem rule_4b53a8c74d37_20 (x : Request) :
    basis check_4b53a8c74d37_20 x = .allowed ↔ established check_4b53a8c74d37_20 x :=
  basis_iff check_4b53a8c74d37_20 x
example : tests check_4b53a8c74d37_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十一条（节选）　为营利性体育健身服务机构提供健身指导服务的，可以收取费用。
条件许可行为
-/
def check_8524f5f043c9_31 : Rule := ⟨.may, some "为营利性体育健身服务机构提供健身指导服务的", none, "收取费用"⟩
theorem rule_8524f5f043c9_31 (x : Request) :
    basis check_8524f5f043c9_31 x = .allowed ↔ established check_8524f5f043c9_31 x :=
  basis_iff check_8524f5f043c9_31 x
example : tests check_8524f5f043c9_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十条（节选）　符合国家规定要求的，可以使用农民集体所有的土地建设养老服务设施。
条件许可行为
-/
def check_a83ad8cdf931_10 : Rule := ⟨.may, some "符合国家规定要求的", none, "使用农民集体所有的土地建设养老服务设施"⟩
theorem rule_a83ad8cdf931_10 (x : Request) :
    basis check_a83ad8cdf931_10 x = .allowed ↔ established check_a83ad8cdf931_10 x :=
  basis_iff check_a83ad8cdf931_10 x
example : tests check_a83ad8cdf931_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三十八条（节选）　新建社区卫生服务机构时，可以同步建设医养结合服务设施。
条件许可行为
-/
def check_a83ad8cdf931_38 : Rule := ⟨.may, some "新建社区卫生服务机构时", none, "同步建设医养结合服务设施"⟩
theorem rule_a83ad8cdf931_38 (x : Request) :
    basis check_a83ad8cdf931_38 x = .allowed ↔ established check_a83ad8cdf931_38 x :=
  basis_iff check_a83ad8cdf931_38 x
example : tests check_a83ad8cdf931_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十八条（节选）　市、县人民政府可以结合实际开发养老服务公益性岗位。
主体许可行为
-/
def check_a83ad8cdf931_48 : Rule := ⟨.may, none, some "市、县人民政府", "结合实际开发养老服务公益性岗位"⟩
theorem rule_a83ad8cdf931_48 (x : Request) :
    basis check_a83ad8cdf931_48 x = .allowed ↔ established check_a83ad8cdf931_48 x :=
  basis_iff check_a83ad8cdf931_48 x
example : tests check_a83ad8cdf931_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十五条（节选）　因仲裁决定、复议决定不能执行影响生产的，县农业承包合同仲裁委员会或人民法院可以裁定当事人采取临时补救措施。
条件许可行为
-/
def check_77494c24e603_35 : Rule := ⟨.may, some "因仲裁决定、复议决定不能执行影响生产的", some "县农业承包合同仲裁委员会或人民法院", "裁定当事人采取临时补救措施"⟩
theorem rule_77494c24e603_35 (x : Request) :
    basis check_77494c24e603_35 x = .allowed ↔ established check_77494c24e603_35 x :=
  basis_iff check_77494c24e603_35 x
example : tests check_77494c24e603_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第二十九条（节选）　发生种子质量纠纷时，当事人可以向纠纷发生地的县农业农村主管部门提出申请；
条件许可行为
-/
def check_84f422e01734_29 : Rule := ⟨.may, some "发生种子质量纠纷时", some "当事人", "向纠纷发生地的县农业农村主管部门提出申请"⟩
theorem rule_84f422e01734_29 (x : Request) :
    basis check_84f422e01734_29 x = .allowed ↔ established check_84f422e01734_29 x :=
  basis_iff check_84f422e01734_29 x
example : tests check_84f422e01734_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第九条（节选）　农村集体经济组织有权依法决定集体资产的经营方式。
主体权利行使
-/
def check_5695f3c00412_9 : Rule := ⟨.right, none, some "农村集体经济组织", "依法决定集体资产的经营方式"⟩
theorem rule_5695f3c00412_9 (x : Request) :
    basis check_5695f3c00412_9 x = .entitled ↔ established check_5695f3c00412_9 x :=
  basis_iff check_5695f3c00412_9 x
example : tests check_5695f3c00412_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第十条（节选）　上级劳动保障行政部门可以将其管辖的劳动监察事项交由下级劳动保障行政部门办理；
主体许可行为
-/
def check_507fe8d4dca0_10 : Rule := ⟨.may, none, some "上级劳动保障行政部门", "将其管辖的劳动监察事项交由下级劳动保障行政部门办理"⟩
theorem rule_507fe8d4dca0_10 (x : Request) :
    basis check_507fe8d4dca0_10 x = .allowed ↔ established check_507fe8d4dca0_10 x :=
  basis_iff check_507fe8d4dca0_10 x
example : tests check_507fe8d4dca0_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三条（节选）　旅居国外的中华人民共和国公民在人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
条件许可行为
-/
def check_d2e74a1f21c2_3 : Rule := ⟨.may, some "旅居国外的中华人民共和国公民在人民代表大会代表选举期间在国内的", none, "参加原籍地或者出国前居住地的选举"⟩
theorem rule_d2e74a1f21c2_3 (x : Request) :
    basis check_d2e74a1f21c2_3 x = .allowed ↔ established check_d2e74a1f21c2_3 x :=
  basis_iff check_d2e74a1f21c2_3 x
example : tests check_d2e74a1f21c2_3 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十六条（节选）　镇内街道居民可以一个或者几个居民委员会划为一个选区；
主体许可行为
-/
def check_d2e74a1f21c2_16 : Rule := ⟨.may, none, some "镇内街道居民", "一个或者几个居民委员会划为一个选区"⟩
theorem rule_d2e74a1f21c2_16 (x : Request) :
    basis check_d2e74a1f21c2_16 x = .allowed ↔ established check_d2e74a1f21c2_16 x :=
  basis_iff check_d2e74a1f21c2_16 x
example : tests check_d2e74a1f21c2_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十条（节选）　以上人员可以在现住地或者户口所在地进行登记。
主体许可行为
-/
def check_d2e74a1f21c2_20 : Rule := ⟨.may, none, some "以上人员", "在现住地或者户口所在地进行登记"⟩
theorem rule_d2e74a1f21c2_20 (x : Request) :
    basis check_d2e74a1f21c2_20 x = .allowed ↔ established check_d2e74a1f21c2_20 x :=
  basis_iff check_d2e74a1f21c2_20 x
example : tests check_d2e74a1f21c2_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十五条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_d2e74a1f21c2_35 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_d2e74a1f21c2_35 (x : Request) :
    basis check_d2e74a1f21c2_35 x = .allowed ↔ established check_d2e74a1f21c2_35 x :=
  basis_iff check_d2e74a1f21c2_35 x
example : tests check_d2e74a1f21c2_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第八条（节选）　街道人大工委主任因故不能召集会议的，可以委托副主任召集。
条件许可行为
-/
def check_d6cbd0c27456_8 : Rule := ⟨.may, some "街道人大工委主任因故不能召集会议的", none, "委托副主任召集"⟩
theorem rule_d6cbd0c27456_8 (x : Request) :
    basis check_d6cbd0c27456_8 x = .allowed ↔ established check_d6cbd0c27456_8 x :=
  basis_iff check_d6cbd0c27456_8 x
example : tests check_d6cbd0c27456_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十三条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_21c4442da8a2_13 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_21c4442da8a2_13 (x : Request) :
    basis check_21c4442da8a2_13 x = .allowed ↔ established check_21c4442da8a2_13 x :=
  basis_iff check_21c4442da8a2_13 x
example : tests check_21c4442da8a2_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十二条（节选）　工业固体废物符合国家有关规定的，可以进入生活垃圾焚烧设施协同处置。
条件许可行为
-/
def check_4ccffeecb6d9_22 : Rule := ⟨.may, some "工业固体废物符合国家有关规定的", none, "进入生活垃圾焚烧设施协同处置"⟩
theorem rule_4ccffeecb6d9_22 (x : Request) :
    basis check_4ccffeecb6d9_22 x = .allowed ↔ established check_4ccffeecb6d9_22 x :=
  basis_iff check_4ccffeecb6d9_22 x
example : tests check_4ccffeecb6d9_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第六条（节选）　捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_6dc80aa549da_6 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_6dc80aa549da_6 (x : Request) :
    basis check_6dc80aa549da_6 x = .allowed ↔ established check_6dc80aa549da_6 x :=
  basis_iff check_6dc80aa549da_6 x
example : tests check_6dc80aa549da_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十三条（节选）　依法获取的数据经处理无法识别特定数据提供者且不能复原的，可以交易、交换或者以其他方式开发利用。
条件许可行为
-/
def check_7cf02a14d973_33 : Rule := ⟨.may, some "依法获取的数据经处理无法识别特定数据提供者且不能复原的", none, "交易、交换或者以其他方式开发利用"⟩
theorem rule_7cf02a14d973_33 (x : Request) :
    basis check_7cf02a14d973_33 x = .allowed ↔ established check_7cf02a14d973_33 x :=
  basis_iff check_7cf02a14d973_33 x
example : tests check_7cf02a14d973_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十一条（节选）　不属于强制检定范围的，重点排污单位可以委托有资质的计量检定机构进行计量检定。
条件许可行为
-/
def check_c35d5f74b45e_21 : Rule := ⟨.may, some "不属于强制检定范围的", some "重点排污单位", "委托有资质的计量检定机构进行计量检定"⟩
theorem rule_c35d5f74b45e_21 (x : Request) :
    basis check_c35d5f74b45e_21 x = .allowed ↔ established check_c35d5f74b45e_21 x :=
  basis_iff check_c35d5f74b45e_21 x
example : tests check_c35d5f74b45e_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十八条（节选）　生态环境主管部门可以在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测；
主体许可行为
-/
def check_c35d5f74b45e_38 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_c35d5f74b45e_38 (x : Request) :
    basis check_c35d5f74b45e_38 x = .allowed ↔ established check_c35d5f74b45e_38 x :=
  basis_iff check_c35d5f74b45e_38 x
example : tests check_c35d5f74b45e_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十五条（节选）　市、县人民政府可以采取购买服务和出租、转让闲置的国有资产、政府补贴、基金奖励、捐资激励、师资培训等措施对普惠性民办幼儿园予以扶持。
主体许可行为
-/
def check_c9f258317277_35 : Rule := ⟨.may, none, some "市、县人民政府", "采取购买服务和出租、转让闲置的国有资产、政府补贴、基金奖励、捐资激励、师资培训等措施对普惠性民办幼儿园予以扶持"⟩
theorem rule_c9f258317277_35 (x : Request) :
    basis check_c9f258317277_35 x = .allowed ↔ established check_c9f258317277_35 x :=
  basis_iff check_c9f258317277_35 x
example : tests check_c9f258317277_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十七条（节选）　上级应急管理部门可以直接组织调查下级应急管理部门负责调查的事故。
主体许可行为
-/
def check_bc112a34703f_57 : Rule := ⟨.may, none, some "上级应急管理部门", "直接组织调查下级应急管理部门负责调查的事故"⟩
theorem rule_bc112a34703f_57 (x : Request) :
    basis check_bc112a34703f_57 x = .allowed ↔ established check_bc112a34703f_57 x :=
  basis_iff check_bc112a34703f_57 x
example : tests check_bc112a34703f_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十四条（节选）　确有需要的，可以兼任一个宗教活动场所的主要教职。
条件许可行为
-/
def check_882c7199b59d_24 : Rule := ⟨.may, some "确有需要的", none, "兼任一个宗教活动场所的主要教职"⟩
theorem rule_882c7199b59d_24 (x : Request) :
    basis check_882c7199b59d_24 x = .allowed ↔ established check_882c7199b59d_24 x :=
  basis_iff check_882c7199b59d_24 x
example : tests check_882c7199b59d_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十三条（节选）　政府有关部门可以组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_882c7199b59d_33 : Rule := ⟨.may, none, some "政府有关部门", "组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_882c7199b59d_33 (x : Request) :
    basis check_882c7199b59d_33 x = .allowed ↔ established check_882c7199b59d_33 x :=
  basis_iff check_882c7199b59d_33 x
example : tests check_882c7199b59d_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十六条（节选）　省外人员带来的项目适合本省需要的，可以择优列入本省科技计划；
条件许可行为
-/
def check_41c39ffe8a20_16 : Rule := ⟨.may, some "省外人员带来的项目适合本省需要的", none, "择优列入本省科技计划"⟩
theorem rule_41c39ffe8a20_16 (x : Request) :
    basis check_41c39ffe8a20_16 x = .allowed ↔ established check_41c39ffe8a20_16 x :=
  basis_iff check_41c39ffe8a20_16 x
example : tests check_41c39ffe8a20_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第九条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_fb49ccef8641_9 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_fb49ccef8641_9 (x : Request) :
    basis check_fb49ccef8641_9 x = .allowed ↔ established check_fb49ccef8641_9 x :=
  basis_iff check_fb49ccef8641_9 x
example : tests check_fb49ccef8641_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十三条（节选）　代表有权向本级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_fb49ccef8641_13 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_fb49ccef8641_13 (x : Request) :
    basis check_fb49ccef8641_13 x = .entitled ↔ established check_fb49ccef8641_13 x :=
  basis_iff check_fb49ccef8641_13 x
example : tests check_fb49ccef8641_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十四条（节选）　代表对办理工作或者办理答复不满意的，可以提出具体意见。
条件许可行为
-/
def check_fb49ccef8641_14 : Rule := ⟨.may, some "代表对办理工作或者办理答复不满意的", none, "提出具体意见"⟩
theorem rule_fb49ccef8641_14 (x : Request) :
    basis check_fb49ccef8641_14 x = .allowed ↔ established check_fb49ccef8641_14 x :=
  basis_iff check_fb49ccef8641_14 x
example : tests check_fb49ccef8641_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十一条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_fb49ccef8641_21 : Rule := ⟨.may, none, some "县、自治县、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_fb49ccef8641_21 (x : Request) :
    basis check_fb49ccef8641_21 x = .allowed ↔ established check_fb49ccef8641_21 x :=
  basis_iff check_fb49ccef8641_21 x
example : tests check_fb49ccef8641_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十八条（节选）　县级以上农业农村、林业草原等行政主管部门对土地承包和承包合同管理依法实施监督检查时，有权要求被检查单位或者个人提供有关土地承包的文件或者资料。
条件权利行使
-/
def check_06a8b8388e5b_18 : Rule := ⟨.right, some "县级以上农业农村、林业草原等行政主管部门对土地承包和承包合同管理依法实施监督检查时", none, "要求被检查单位或者个人提供有关土地承包的文件或者资料"⟩
theorem rule_06a8b8388e5b_18 (x : Request) :
    basis check_06a8b8388e5b_18 x = .entitled ↔ established check_06a8b8388e5b_18 x :=
  basis_iff check_06a8b8388e5b_18 x
example : tests check_06a8b8388e5b_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十九条（节选）　省、市、县人民政府可以出资建立农民专业合作社贷款担保专项资金。
主体许可行为
-/
def check_7ce4974ab7a9_19 : Rule := ⟨.may, none, some "省、市、县人民政府", "出资建立农民专业合作社贷款担保专项资金"⟩
theorem rule_7ce4974ab7a9_19 (x : Request) :
    basis check_7ce4974ab7a9_19 x = .allowed ↔ established check_7ce4974ab7a9_19 x :=
  basis_iff check_7ce4974ab7a9_19 x
example : tests check_7ce4974ab7a9_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十四条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务；
条件许可行为
-/
def check_2f9819b82902_64 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务"⟩
theorem rule_2f9819b82902_64 (x : Request) :
    basis check_2f9819b82902_64 x = .allowed ↔ established check_2f9819b82902_64 x :=
  basis_iff check_2f9819b82902_64 x
example : tests check_2f9819b82902_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第七十二条（节选）　常务委员会可以通过常务委员会公报、代表履职网络平台等向本级人民代表大会代表通报有关行使监督职权的情况；
主体许可行为
-/
def check_2f9819b82902_72 : Rule := ⟨.may, none, some "常务委员会", "通过常务委员会公报、代表履职网络平台等向本级人民代表大会代表通报有关行使监督职权的情况"⟩
theorem rule_2f9819b82902_72 (x : Request) :
    basis check_2f9819b82902_72 x = .allowed ↔ established check_2f9819b82902_72 x :=
  basis_iff check_2f9819b82902_72 x
example : tests check_2f9819b82902_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第十五条（节选）　市、县城乡规划主管部门和镇人民政府可以组织编制重要街区、重点景观区、广场、公园、重要交通枢纽用地、城乡主要出入口、公共设施用地以及其他重要地块的修建性详细规划和城市设计。
主体许可行为
-/
def check_13dc0411ae5a_15 : Rule := ⟨.may, none, some "市、县城乡规划主管部门和镇人民政府", "组织编制重要街区、重点景观区、广场、公园、重要交通枢纽用地、城乡主要出入口、公共设施用地以及其他重要地块的修建性详细规划和城市设计"⟩
theorem rule_13dc0411ae5a_15 (x : Request) :
    basis check_13dc0411ae5a_15 x = .allowed ↔ established check_13dc0411ae5a_15 x :=
  basis_iff check_13dc0411ae5a_15 x
example : tests check_13dc0411ae5a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十九条（节选）　未经同意的，居民委员会有权拒绝或实行有偿服务。
条件权利行使
-/
def check_db8fea1af39f_19 : Rule := ⟨.right, some "未经同意的", some "居民委员会", "拒绝或实行有偿服务"⟩
theorem rule_db8fea1af39f_19 (x : Request) :
    basis check_db8fea1af39f_19 x = .entitled ↔ established check_db8fea1af39f_19 x :=
  basis_iff check_db8fea1af39f_19 x
example : tests check_db8fea1af39f_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第二十二条（节选）　对侵害妇女合法权益的，妇女儿童工作机构有权要求有关部门及时依法查处；
条件权利行使
-/
def check_41c4ef9adeeb_22 : Rule := ⟨.right, some "对侵害妇女合法权益的", some "妇女儿童工作机构", "要求有关部门及时依法查处"⟩
theorem rule_41c4ef9adeeb_22 (x : Request) :
    basis check_41c4ef9adeeb_22 x = .entitled ↔ established check_41c4ef9adeeb_22 x :=
  basis_iff check_41c4ef9adeeb_22 x
example : tests check_41c4ef9adeeb_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十二条（节选）　企业、事业单位、社会组织职工人数200人以下的，可以设工会专职工作人员；
条件许可行为
-/
def check_d70e081f13f4_12 : Rule := ⟨.may, some "企业、事业单位、社会组织职工人数200人以下的", none, "设工会专职工作人员"⟩
theorem rule_d70e081f13f4_12 (x : Request) :
    basis check_d70e081f13f4_12 x = .allowed ↔ established check_d70e081f13f4_12 x :=
  basis_iff check_d70e081f13f4_12 x
example : tests check_d70e081f13f4_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十一条（节选）　未吸收工会参加或者未征求工会意见的，工会组织有权要求本级或者上一级人民政府予以处理。
条件权利行使
-/
def check_d70e081f13f4_31 : Rule := ⟨.right, some "未吸收工会参加或者未征求工会意见的", some "工会组织", "要求本级或者上一级人民政府予以处理"⟩
theorem rule_d70e081f13f4_31 (x : Request) :
    basis check_d70e081f13f4_31 x = .entitled ↔ established check_d70e081f13f4_31 x :=
  basis_iff check_d70e081f13f4_31 x
example : tests check_d70e081f13f4_31 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第四十条（节选）　上级工会经费审查委员会认为必要或者在下一级工会经费审查委员会提出要求时，上级工会经费审查委员会可以对下级工会及其直属企业、事业单位的经费收支和财产管理情况进行审查。
条件许可行为
-/
def check_d70e081f13f4_40 : Rule := ⟨.may, some "上级工会经费审查委员会认为必要或者在下一级工会经费审查委员会提出要求时", some "上级工会经费审查委员会", "对下级工会及其直属企业、事业单位的经费收支和财产管理情况进行审查"⟩
theorem rule_d70e081f13f4_40 (x : Request) :
    basis check_d70e081f13f4_40 x = .allowed ↔ established check_d70e081f13f4_40 x :=
  basis_iff check_d70e081f13f4_40 x
example : tests check_d70e081f13f4_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十一条（节选）　符合国家规定条件的，可以享受社会保险待遇。
条件许可行为
-/
def check_81124c499603_11 : Rule := ⟨.may, some "符合国家规定条件的", none, "享受社会保险待遇"⟩
theorem rule_81124c499603_11 (x : Request) :
    basis check_81124c499603_11 x = .allowed ↔ established check_81124c499603_11 x :=
  basis_iff check_81124c499603_11 x
example : tests check_81124c499603_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十六条（节选）　合同期满或者承租人不履行合同的，房屋所有人有权收回房屋使用权。
条件权利行使
-/
def check_81124c499603_16 : Rule := ⟨.right, some "合同期满或者承租人不履行合同的", some "房屋所有人", "收回房屋使用权"⟩
theorem rule_81124c499603_16 (x : Request) :
    basis check_81124c499603_16 x = .entitled ↔ established check_81124c499603_16 x :=
  basis_iff check_81124c499603_16 x
example : tests check_81124c499603_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十八条（节选）　未成年人的合法权益受到侵害时，任何单位和个人有权予以制止。
条件权利行使
-/
def check_af323d6bc0c2_28 : Rule := ⟨.right, some "未成年人的合法权益受到侵害时", some "任何单位和个人", "予以制止"⟩
theorem rule_af323d6bc0c2_28 (x : Request) :
    basis check_af323d6bc0c2_28 x = .entitled ↔ established check_af323d6bc0c2_28 x :=
  basis_iff check_af323d6bc0c2_28 x
example : tests check_af323d6bc0c2_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第八条（节选）　村民委员会可以设若干村民小组。
主体许可行为
-/
def check_c28e43681fd5_8 : Rule := ⟨.may, none, some "村民委员会", "设若干村民小组"⟩
theorem rule_c28e43681fd5_8 (x : Request) :
    basis check_c28e43681fd5_8 x = .allowed ↔ established check_c28e43681fd5_8 x :=
  basis_iff check_c28e43681fd5_8 x
example : tests check_c28e43681fd5_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十五条（节选）　县以上人民政府的水行政主管部门有权对管辖范围内排污单位进行现场检查。
主体权利行使
-/
def check_4f3523a4c652_15 : Rule := ⟨.right, none, some "县以上人民政府的水行政主管部门", "对管辖范围内排污单位进行现场检查"⟩
theorem rule_4f3523a4c652_15 (x : Request) :
    basis check_4f3523a4c652_15 x = .entitled ↔ established check_4f3523a4c652_15 x :=
  basis_iff check_4f3523a4c652_15 x
example : tests check_4f3523a4c652_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十四条（节选）　逾期不交的，水行政主管部门可以申请人民法院强制执行。
条件许可行为
-/
def check_4f3523a4c652_34 : Rule := ⟨.may, some "逾期不交的", some "水行政主管部门", "申请人民法院强制执行"⟩
theorem rule_4f3523a4c652_34 (x : Request) :
    basis check_4f3523a4c652_34 x = .allowed ↔ established check_4f3523a4c652_34 x :=
  basis_iff check_4f3523a4c652_34 x
example : tests check_4f3523a4c652_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十条（节选）　情况紧急时，有权要求立即停止作业并从危险区内撤出作业人员；
条件权利行使
-/
def check_8b7aaf407bf8_50 : Rule := ⟨.right, some "情况紧急时", none, "要求立即停止作业并从危险区内撤出作业人员"⟩
theorem rule_8b7aaf407bf8_50 (x : Request) :
    basis check_8b7aaf407bf8_50 x = .entitled ↔ established check_8b7aaf407bf8_50 x :=
  basis_iff check_8b7aaf407bf8_50 x
example : tests check_8b7aaf407bf8_50 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议、提起诉讼。
条件许可行为
-/
def check_8b7aaf407bf8_56 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议、提起诉讼"⟩
theorem rule_8b7aaf407bf8_56 (x : Request) :
    basis check_8b7aaf407bf8_56 x = .allowed ↔ established check_8b7aaf407bf8_56 x :=
  basis_iff check_8b7aaf407bf8_56 x
example : tests check_8b7aaf407bf8_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十三条（节选）　农业研究开发机构可以依法销售自己研究培育的种子、苗木等优良品种。
主体许可行为
-/
def check_6624395082bc_33 : Rule := ⟨.may, none, some "农业研究开发机构", "依法销售自己研究培育的种子、苗木等优良品种"⟩
theorem rule_6624395082bc_33 (x : Request) :
    basis check_6624395082bc_33 x = .allowed ↔ established check_6624395082bc_33 x :=
  basis_iff check_6624395082bc_33 x
example : tests check_6624395082bc_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第八条（节选）　具备条件的，可以建立固定服务区。
条件许可行为
-/
def check_88b55be550a7_8 : Rule := ⟨.may, some "具备条件的", none, "建立固定服务区"⟩
theorem rule_88b55be550a7_8 (x : Request) :
    basis check_88b55be550a7_8 x = .allowed ↔ established check_88b55be550a7_8 x :=
  basis_iff check_88b55be550a7_8 x
example : tests check_88b55be550a7_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第五十六条（节选）　经整顿仍达不到要求的，可以吊销经营许可证、道路运输证。
条件许可行为
-/
def check_88b55be550a7_56 : Rule := ⟨.may, some "经整顿仍达不到要求的", none, "吊销经营许可证、道路运输证"⟩
theorem rule_88b55be550a7_56 (x : Request) :
    basis check_88b55be550a7_56 x = .allowed ↔ established check_88b55be550a7_56 x :=
  basis_iff check_88b55be550a7_56 x
example : tests check_88b55be550a7_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第六十条（节选）　违法当事人逾期不接受处理的，道路运输管理机构可以依法作出处罚决定。
条件许可行为
-/
def check_88b55be550a7_60 : Rule := ⟨.may, some "违法当事人逾期不接受处理的", some "道路运输管理机构", "依法作出处罚决定"⟩
theorem rule_88b55be550a7_60 (x : Request) :
    basis check_88b55be550a7_60 x = .allowed ↔ established check_88b55be550a7_60 x :=
  basis_iff check_88b55be550a7_60 x
example : tests check_88b55be550a7_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第八条（节选）　任何单位或者个人发现中介组织及其从业人员违法从业的，有权向负有监管职责的行政管理部门投诉、举报。
条件权利行使
-/
def check_08781e342b86_8 : Rule := ⟨.right, some "任何单位或者个人发现中介组织及其从业人员违法从业的", none, "向负有监管职责的行政管理部门投诉、举报"⟩
theorem rule_08781e342b86_8 (x : Request) :
    basis check_08781e342b86_8 x = .entitled ↔ established check_08781e342b86_8 x :=
  basis_iff check_08781e342b86_8 x
example : tests check_08781e342b86_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第六条（节选）　一切单位和个人有权就建设工程质量问题向建设行政管理部门及其他有关部门检举和控告。
主体权利行使
-/
def check_9b8b0c46fd08_6 : Rule := ⟨.right, none, some "一切单位和个人", "就建设工程质量问题向建设行政管理部门及其他有关部门检举和控告"⟩
theorem rule_9b8b0c46fd08_6 (x : Request) :
    basis check_9b8b0c46fd08_6 x = .entitled ↔ established check_9b8b0c46fd08_6 x :=
  basis_iff check_9b8b0c46fd08_6 x
example : tests check_9b8b0c46fd08_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十八条（节选）　当事人不愿协商、调解解决或者协商、调解不成的，可以依法申请仲裁或者向人民法院起诉。
条件许可行为
-/
def check_9b8b0c46fd08_28 : Rule := ⟨.may, some "当事人不愿协商、调解解决或者协商、调解不成的", none, "依法申请仲裁或者向人民法院起诉"⟩
theorem rule_9b8b0c46fd08_28 (x : Request) :
    basis check_9b8b0c46fd08_28 x = .allowed ↔ established check_9b8b0c46fd08_28 x :=
  basis_iff check_9b8b0c46fd08_28 x
example : tests check_9b8b0c46fd08_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_9b8b0c46fd08_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_9b8b0c46fd08_42 (x : Request) :
    basis check_9b8b0c46fd08_42 x = .allowed ↔ established check_9b8b0c46fd08_42 x :=
  basis_iff check_9b8b0c46fd08_42 x
example : tests check_9b8b0c46fd08_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十五条（节选）　企业和社会组织可以在同等条件下优先招用有良好志愿服务记录的志愿者。
主体许可行为
-/
def check_64cbf5323ab4_35 : Rule := ⟨.may, none, some "企业和社会组织", "在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_64cbf5323ab4_35 (x : Request) :
    basis check_64cbf5323ab4_35 x = .allowed ↔ established check_64cbf5323ab4_35 x :=
  basis_iff check_64cbf5323ab4_35 x
example : tests check_64cbf5323ab4_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十八条（节选）　技术合同发生争议时，当事人可以依照有关法律的规定选择协商、调解、仲裁、诉讼方式解决。
条件许可行为
-/
def check_7edd109c8392_18 : Rule := ⟨.may, some "技术合同发生争议时", some "当事人", "依照有关法律的规定选择协商、调解、仲裁、诉讼方式解决"⟩
theorem rule_7edd109c8392_18 (x : Request) :
    basis check_7edd109c8392_18 x = .allowed ↔ established check_7edd109c8392_18 x :=
  basis_iff check_7edd109c8392_18 x
example : tests check_7edd109c8392_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十五条（节选）　散居少数民族公民合法权益受到侵害时，有权向民族事务行政部门申诉、控告；
条件权利行使
-/
def check_9c78eff26d9c_25 : Rule := ⟨.right, some "散居少数民族公民合法权益受到侵害时", none, "向民族事务行政部门申诉、控告"⟩
theorem rule_9c78eff26d9c_25 (x : Request) :
    basis check_9c78eff26d9c_25 x = .entitled ↔ established check_9c78eff26d9c_25 x :=
  basis_iff check_9c78eff26d9c_25 x
example : tests check_9c78eff26d9c_25 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第十五条（节选）　文化市场经营者有权拒绝各种非法收费、摊派行为。
主体权利行使
-/
def check_808fd3eea8c1_15 : Rule := ⟨.right, none, some "文化市场经营者", "拒绝各种非法收费、摊派行为"⟩
theorem rule_808fd3eea8c1_15 (x : Request) :
    basis check_808fd3eea8c1_15 x = .entitled ↔ established check_808fd3eea8c1_15 x :=
  basis_iff check_808fd3eea8c1_15 x
example : tests check_808fd3eea8c1_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十七条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_6d71afaefa2a_17 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_6d71afaefa2a_17 (x : Request) :
    basis check_6d71afaefa2a_17 x = .allowed ↔ established check_6d71afaefa2a_17 x :=
  basis_iff check_6d71afaefa2a_17 x
example : tests check_6d71afaefa2a_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十三条（节选）　生态环境主管部门可以采取技术手段对高排放机动车进行监督抽测。
主体许可行为
-/
def check_0d77b392756f_23 : Rule := ⟨.may, none, some "生态环境主管部门", "采取技术手段对高排放机动车进行监督抽测"⟩
theorem rule_0d77b392756f_23 (x : Request) :
    basis check_0d77b392756f_23 x = .allowed ↔ established check_0d77b392756f_23 x :=
  basis_iff check_0d77b392756f_23 x
example : tests check_0d77b392756f_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十六条（节选）　县以上卫生行政部门可以聘任母婴保健监督员。
主体许可行为
-/
def check_e4c371b8f299_36 : Rule := ⟨.may, none, some "县以上卫生行政部门", "聘任母婴保健监督员"⟩
theorem rule_e4c371b8f299_36 (x : Request) :
    basis check_e4c371b8f299_36 x = .allowed ↔ established check_e4c371b8f299_36 x :=
  basis_iff check_e4c371b8f299_36 x
example : tests check_e4c371b8f299_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第十六条（节选）　民办学校可以根据办学宗旨、培养目标自主确定招生的范围、标准和方式。
主体许可行为
-/
def check_91b213a26f54_16 : Rule := ⟨.may, none, some "民办学校", "根据办学宗旨、培养目标自主确定招生的范围、标准和方式"⟩
theorem rule_91b213a26f54_16 (x : Request) :
    basis check_91b213a26f54_16 x = .allowed ↔ established check_91b213a26f54_16 x :=
  basis_iff check_91b213a26f54_16 x
example : tests check_91b213a26f54_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第三十三条（节选）　司法行政部门可以会同有关部门委托第三方机构对法治宣传教育工作进度、质量、效果等方面进行评估。
主体许可行为
-/
def check_5723ff26baf8_33 : Rule := ⟨.may, none, some "司法行政部门", "会同有关部门委托第三方机构对法治宣传教育工作进度、质量、效果等方面进行评估"⟩
theorem rule_5723ff26baf8_33 (x : Request) :
    basis check_5723ff26baf8_33 x = .allowed ↔ established check_5723ff26baf8_33 x :=
  basis_iff check_5723ff26baf8_33 x
example : tests check_5723ff26baf8_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第六条（节选）　任何单位和个人有权对损害消费者合法权益的行为进行社会监督。
主体权利行使
-/
def check_7a9adcfda7c8_6 : Rule := ⟨.right, none, some "任何单位和个人", "对损害消费者合法权益的行为进行社会监督"⟩
theorem rule_7a9adcfda7c8_6 (x : Request) :
    basis check_7a9adcfda7c8_6 x = .entitled ↔ established check_7a9adcfda7c8_6 x :=
  basis_iff check_7a9adcfda7c8_6 x
example : tests check_7a9adcfda7c8_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十二条（节选）　省消费者协会对诉讼收集证据确有困难的，可以提请有关行政管理部门协助。
条件许可行为
-/
def check_7a9adcfda7c8_42 : Rule := ⟨.may, some "省消费者协会对诉讼收集证据确有困难的", none, "提请有关行政管理部门协助"⟩
theorem rule_7a9adcfda7c8_42 (x : Request) :
    basis check_7a9adcfda7c8_42 x = .allowed ↔ established check_7a9adcfda7c8_42 x :=
  basis_iff check_7a9adcfda7c8_42 x
example : tests check_7a9adcfda7c8_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十八条（节选）　当事人对检验结论有异议的，可以向上一级渔业船舶检验机构申请复检；
条件许可行为
-/
def check_31a9e93aeb2b_18 : Rule := ⟨.may, some "当事人对检验结论有异议的", none, "向上一级渔业船舶检验机构申请复检"⟩
theorem rule_31a9e93aeb2b_18 (x : Request) :
    basis check_31a9e93aeb2b_18 x = .allowed ↔ established check_31a9e93aeb2b_18 x :=
  basis_iff check_31a9e93aeb2b_18 x
example : tests check_31a9e93aeb2b_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十七条（节选）　学校、科研机构以及其他组织可以开展符合湿地保护要求的科学知识普及、现场教学和学术交流等活动。
主体许可行为
-/
def check_bf7631348d3d_27 : Rule := ⟨.may, none, some "学校、科研机构以及其他组织", "开展符合湿地保护要求的科学知识普及、现场教学和学术交流等活动"⟩
theorem rule_bf7631348d3d_27 (x : Request) :
    basis check_bf7631348d3d_27 x = .allowed ↔ established check_bf7631348d3d_27 x :=
  basis_iff check_bf7631348d3d_27 x
example : tests check_bf7631348d3d_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十四条（节选）　电信业务经营者可以与电信用户约定交费方式、期限。
主体许可行为
-/
def check_d7c453eee350_14 : Rule := ⟨.may, none, some "电信业务经营者", "与电信用户约定交费方式、期限"⟩
theorem rule_d7c453eee350_14 (x : Request) :
    basis check_d7c453eee350_14 x = .allowed ↔ established check_d7c453eee350_14 x :=
  basis_iff check_d7c453eee350_14 x
example : tests check_d7c453eee350_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十九条（节选）　造成损失的，有权要求依法赔偿。
条件权利行使
-/
def check_28c7987d7db7_19 : Rule := ⟨.right, some "造成损失的", none, "要求依法赔偿"⟩
theorem rule_28c7987d7db7_19 (x : Request) :
    basis check_28c7987d7db7_19 x = .entitled ↔ established check_28c7987d7db7_19 x :=
  basis_iff check_28c7987d7db7_19 x
example : tests check_28c7987d7db7_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第二十九条（节选）　协商不成的，可以报请县以上人民政府协调解决。
条件许可行为
-/
def check_28c7987d7db7_29 : Rule := ⟨.may, some "协商不成的", none, "报请县以上人民政府协调解决"⟩
theorem rule_28c7987d7db7_29 (x : Request) :
    basis check_28c7987d7db7_29 x = .allowed ↔ established check_28c7987d7db7_29 x :=
  basis_iff check_28c7987d7db7_29 x
example : tests check_28c7987d7db7_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第二十七条（节选）　调解不成的，当事人可以申请仲裁或者向人民法院起诉。
条件许可行为
-/
def check_3003a132e844_27 : Rule := ⟨.may, some "调解不成的", some "当事人", "申请仲裁或者向人民法院起诉"⟩
theorem rule_3003a132e844_27 (x : Request) :
    basis check_3003a132e844_27 x = .allowed ↔ established check_3003a132e844_27 x :=
  basis_iff check_3003a132e844_27 x
example : tests check_3003a132e844_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十六条（节选）　信用主体认为社会信用信息的归集、采集、披露、使用等过程中存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私等合法权益的，可以向公共信用信息工作机构或者市场信用信息采集单位等提出异议申请。
条件许可行为
-/
def check_3605e77d032a_36 : Rule := ⟨.may, some "信用主体认为社会信用信息的归集、采集、披露、使用等过程中存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私等合法权益的", none, "向公共信用信息工作机构或者市场信用信息采集单位等提出异议申请"⟩
theorem rule_3605e77d032a_36 (x : Request) :
    basis check_3605e77d032a_36 x = .allowed ↔ established check_3605e77d032a_36 x :=
  basis_iff check_3605e77d032a_36 x
example : tests check_3605e77d032a_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十二条（节选）　高等院校、科研机构可以聘请有创新实践经验的科技人才、管理人才担任兼职教师或者兼职研究人员。
主体许可行为
-/
def check_7cb127f765c1_32 : Rule := ⟨.may, none, some "高等院校、科研机构", "聘请有创新实践经验的科技人才、管理人才担任兼职教师或者兼职研究人员"⟩
theorem rule_7cb127f765c1_32 (x : Request) :
    basis check_7cb127f765c1_32 x = .allowed ↔ established check_7cb127f765c1_32 x :=
  basis_iff check_7cb127f765c1_32 x
example : tests check_7cb127f765c1_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_9fd599223f74_2 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_9fd599223f74_2 (x : Request) :
    basis check_9fd599223f74_2 x = .entitled ↔ established check_9fd599223f74_2 x :=
  basis_iff check_9fd599223f74_2 x
example : tests check_9fd599223f74_2 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十条（节选）　民间资本举办的公益性养老机构和政府举办的养老机构可以依法使用国有划拨土地或者农民集体所有的土地。
主体许可行为
-/
def check_02b3454c6206_30 : Rule := ⟨.may, none, some "民间资本举办的公益性养老机构和政府举办的养老机构", "依法使用国有划拨土地或者农民集体所有的土地"⟩
theorem rule_02b3454c6206_30 (x : Request) :
    basis check_02b3454c6206_30 x = .allowed ↔ established check_02b3454c6206_30 x :=
  basis_iff check_02b3454c6206_30 x
example : tests check_02b3454c6206_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十二条（节选）　符合条件的，可以按照有关规定享受职业培训补贴。
条件许可行为
-/
def check_b0b24fbeb586_52 : Rule := ⟨.may, some "符合条件的", none, "按照有关规定享受职业培训补贴"⟩
theorem rule_b0b24fbeb586_52 (x : Request) :
    basis check_b0b24fbeb586_52 x = .allowed ↔ established check_b0b24fbeb586_52 x :=
  basis_iff check_b0b24fbeb586_52 x
example : tests check_b0b24fbeb586_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十一条（节选）　职工认为人民政府及其所属部门的具体行政行为侵犯其劳动权益的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_8c9a21e0286c_41 : Rule := ⟨.may, some "职工认为人民政府及其所属部门的具体行政行为侵犯其劳动权益的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_8c9a21e0286c_41 (x : Request) :
    basis check_8c9a21e0286c_41 x = .allowed ↔ established check_8c9a21e0286c_41 x :=
  basis_iff check_8c9a21e0286c_41 x
example : tests check_8c9a21e0286c_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十九条（节选）　当地人民政府发现省垂直领导的行政执法部门的行政执法工作存在问题时，可以向其提出改正建议；
条件许可行为
-/
def check_3c0159d4cd24_29 : Rule := ⟨.may, some "当地人民政府发现省垂直领导的行政执法部门的行政执法工作存在问题时", none, "向其提出改正建议"⟩
theorem rule_3c0159d4cd24_29 (x : Request) :
    basis check_3c0159d4cd24_29 x = .allowed ↔ established check_3c0159d4cd24_29 x :=
  basis_iff check_3c0159d4cd24_29 x
example : tests check_3c0159d4cd24_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十三条（节选）　逾期不改正的，可以处一万五千元罚款；
条件许可行为
-/
def check_f66d40c6aacc_23 : Rule := ⟨.may, some "逾期不改正的", none, "处一万五千元罚款"⟩
theorem rule_f66d40c6aacc_23 (x : Request) :
    basis check_f66d40c6aacc_23 x = .allowed ↔ established check_f66d40c6aacc_23 x :=
  basis_iff check_f66d40c6aacc_23 x
example : tests check_f66d40c6aacc_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第十八条（节选）　拒不执行的，可以暂停财政拨款或者停止拨付与财政违法行为直接有关的款项；
条件许可行为
-/
def check_3a5c9980dd4d_18 : Rule := ⟨.may, some "拒不执行的", none, "暂停财政拨款或者停止拨付与财政违法行为直接有关的款项"⟩
theorem rule_3a5c9980dd4d_18 (x : Request) :
    basis check_3a5c9980dd4d_18 x = .allowed ↔ established check_3a5c9980dd4d_18 x :=
  basis_iff check_3a5c9980dd4d_18 x
example : tests check_3a5c9980dd4d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第五条（节选）　如确实无法书面送达机动车驾驶人、所有人或者管理人的，可以采取其他方式送达。
条件许可行为
-/
def check_f9cae2df8ec3_5 : Rule := ⟨.may, some "如确实无法书面送达机动车驾驶人、所有人或者管理人的", none, "采取其他方式送达"⟩
theorem rule_f9cae2df8ec3_5 (x : Request) :
    basis check_f9cae2df8ec3_5 x = .allowed ↔ established check_f9cae2df8ec3_5 x :=
  basis_iff check_f9cae2df8ec3_5 x
example : tests check_f9cae2df8ec3_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三十三条（节选）　快递企业车辆取得道路运输证件后，可以申请办理快递服务车辆统一的专用标识。
条件许可行为
-/
def check_d654b16c1caf_33 : Rule := ⟨.may, some "快递企业车辆取得道路运输证件后", none, "申请办理快递服务车辆统一的专用标识"⟩
theorem rule_d654b16c1caf_33 (x : Request) :
    basis check_d654b16c1caf_33 x = .allowed ↔ established check_d654b16c1caf_33 x :=
  basis_iff check_d654b16c1caf_33 x
example : tests check_d654b16c1caf_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三十三条（节选）　拒绝接受安全检查或者携带违禁物品进站的，铁路运输企业有权拒绝其进站乘车。
条件权利行使
-/
def check_6c13638bc8ac_33 : Rule := ⟨.right, some "拒绝接受安全检查或者携带违禁物品进站的", some "铁路运输企业", "拒绝其进站乘车"⟩
theorem rule_6c13638bc8ac_33 (x : Request) :
    basis check_6c13638bc8ac_33 x = .entitled ↔ established check_6c13638bc8ac_33 x :=
  basis_iff check_6c13638bc8ac_33 x
example : tests check_6c13638bc8ac_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十五条（节选）　驻辽金融管理部门和省、市、县人民政府需要有关金融机构协助处置金融风险的，可以商请有关金融机构提供救助。
条件许可行为
-/
def check_319c27a2b260_25 : Rule := ⟨.may, some "驻辽金融管理部门和省、市、县人民政府需要有关金融机构协助处置金融风险的", none, "商请有关金融机构提供救助"⟩
theorem rule_319c27a2b260_25 (x : Request) :
    basis check_319c27a2b260_25 x = .allowed ↔ established check_319c27a2b260_25 x :=
  basis_iff check_319c27a2b260_25 x
example : tests check_319c27a2b260_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十条（节选）　公民、法人和其他组织认为某项非物质文化遗产能够体现优秀传统文化并具有历史、文学、艺术、科学价值的，可以建议所在地的市、县文化主管部门将其列入代表性项目名录。
条件许可行为
-/
def check_2465e5b3a339_10 : Rule := ⟨.may, some "公民、法人和其他组织认为某项非物质文化遗产能够体现优秀传统文化并具有历史、文学、艺术、科学价值的", none, "建议所在地的市、县文化主管部门将其列入代表性项目名录"⟩
theorem rule_2465e5b3a339_10 (x : Request) :
    basis check_2465e5b3a339_10 x = .allowed ↔ established check_2465e5b3a339_10 x :=
  basis_iff check_2465e5b3a339_10 x
example : tests check_2465e5b3a339_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十二条（节选）　代表性传承人死亡的，文化主管部门可以重新认定代表性传承人；
条件许可行为
-/
def check_2465e5b3a339_22 : Rule := ⟨.may, some "代表性传承人死亡的", some "文化主管部门", "重新认定代表性传承人"⟩
theorem rule_2465e5b3a339_22 (x : Request) :
    basis check_2465e5b3a339_22 x = .allowed ↔ established check_2465e5b3a339_22 x :=
  basis_iff check_2465e5b3a339_22 x
example : tests check_2465e5b3a339_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第九条（节选）　其他专门委员会、常务委员会其他工作机构可以对相关领域部门预决算草案、相关重点支出和重大投资项目、有关转移支付资金和政策等开展调查研究。
主体许可行为
-/
def check_1310e570443d_9 : Rule := ⟨.may, none, some "其他专门委员会、常务委员会其他工作机构", "对相关领域部门预决算草案、相关重点支出和重大投资项目、有关转移支付资金和政策等开展调查研究"⟩
theorem rule_1310e570443d_9 (x : Request) :
    basis check_1310e570443d_9 x = .allowed ↔ established check_1310e570443d_9 x :=
  basis_iff check_1310e570443d_9 x
example : tests check_1310e570443d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第十一条（节选）　任何组织和个人有权举报食品安全违法行为。
主体权利行使
-/
def check_7eb974fe22eb_11 : Rule := ⟨.right, none, some "任何组织和个人", "举报食品安全违法行为"⟩
theorem rule_7eb974fe22eb_11 (x : Request) :
    basis check_7eb974fe22eb_11 x = .entitled ↔ established check_7eb974fe22eb_11 x :=
  basis_iff check_7eb974fe22eb_11 x
example : tests check_7eb974fe22eb_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议、提起诉讼。
条件许可行为
-/
def check_8f1a263e830b_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议、提起诉讼"⟩
theorem rule_8f1a263e830b_36 (x : Request) :
    basis check_8f1a263e830b_36 x = .allowed ↔ established check_8f1a263e830b_36 x :=
  basis_iff check_8f1a263e830b_36 x
example : tests check_8f1a263e830b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
