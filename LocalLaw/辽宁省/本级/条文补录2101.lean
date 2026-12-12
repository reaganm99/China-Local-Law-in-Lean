import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第七条（节选）　重点区域管理委员会可以根据实际工作需要，按照科学、精简、高效的原则，在核定的编制数额内自行设立职能机构。
许可条件与依据
-/
def check_0021bdbda01c_7 : Rule := ⟨.may, none, some "重点区域管理委员会", .basis "根据实际工作需要", "按照科学、精简、高效的原则，在核定的编制数额内自行设立职能机构"⟩
theorem rule_0021bdbda01c_7 (e : Evidence) :
    review check_0021bdbda01c_7 e = .allowed ↔ established check_0021bdbda01c_7 e :=
  established_iff check_0021bdbda01c_7 e
example : tests check_0021bdbda01c_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十五条（节选）　重点区域管理委员会可以按照省有关规定实行灵活的薪酬制度，重点向优秀科技人员、有突出贡献人员和关键岗位工作人员倾斜。
许可条件与完整事项
-/
def check_0021bdbda01c_25 : Rule := ⟨.may, none, some "重点区域管理委员会", .none, "按照省有关规定实行灵活的薪酬制度，重点向优秀科技人员、有突出贡献人员和关键岗位工作人员倾斜"⟩
theorem rule_0021bdbda01c_25 (e : Evidence) :
    review check_0021bdbda01c_25 e = .allowed ↔ established check_0021bdbda01c_25 e :=
  established_iff check_0021bdbda01c_25 e
example : tests check_0021bdbda01c_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十六条（节选）　市人民政府可以根据需要设置专门学校，接收有法律规定的严重不良行为的适龄少年，完成义务教育。
许可条件与完整事项
-/
def check_97cce4475a5f_16 : Rule := ⟨.may, none, some "市人民政府", .none, "根据需要设置专门学校，接收有法律规定的严重不良行为的适龄少年，完成义务教育"⟩
theorem rule_97cce4475a5f_16 (e : Evidence) :
    review check_97cce4475a5f_16 e = .allowed ↔ established check_97cce4475a5f_16 e :=
  established_iff check_97cce4475a5f_16 e
example : tests check_97cce4475a5f_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第六条（节选）　乡、镇人民代表大会有权罢免本级人民代表大会主席、副主席、乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_645dd113abd4_6 : Rule := ⟨.right, none, some "乡、镇人民代表大会", .none, "罢免本级人民代表大会主席、副主席、乡长、副乡长，镇长、副镇长"⟩
theorem rule_645dd113abd4_6 (e : Evidence) :
    review check_645dd113abd4_6 e = .entitled ↔ established check_645dd113abd4_6 e :=
  established_iff check_645dd113abd4_6 e
example : tests check_645dd113abd4_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十六条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_98337048664b_36 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_98337048664b_36 (e : Evidence) :
    review check_98337048664b_36 e = .allowed ↔ established check_98337048664b_36 e :=
  established_iff check_98337048664b_36 e
example : tests check_98337048664b_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十九条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会可以向省人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_98337048664b_59 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会", .none, "向省人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_98337048664b_59 (e : Evidence) :
    review check_98337048664b_59 e = .allowed ↔ established check_98337048664b_59 e :=
  established_iff check_98337048664b_59 e
example : tests check_98337048664b_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十八条（节选）　省人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_98337048664b_88 : Rule := ⟨.may, some "省人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_98337048664b_88 (e : Evidence) :
    review check_98337048664b_88 e = .allowed ↔ established check_98337048664b_88 e :=
  established_iff check_98337048664b_88 e
example : tests check_98337048664b_88 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十四条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_98337048664b_94 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_98337048664b_94 (e : Evidence) :
    review check_98337048664b_94 e = .allowed ↔ established check_98337048664b_94 e :=
  established_iff check_98337048664b_94 e
example : tests check_98337048664b_94 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十四条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_fce6857bffaa_24 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_fce6857bffaa_24 (e : Evidence) :
    review check_fce6857bffaa_24 e = .allowed ↔ established check_fce6857bffaa_24 e :=
  established_iff check_fce6857bffaa_24 e
example : tests check_fce6857bffaa_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十四条（节选）　常务委员会全体会议听取报告后，可以由分组会议和联组会议进行审议。
许可条件与完整事项
-/
def check_fce6857bffaa_34 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议和联组会议进行审议"⟩
theorem rule_fce6857bffaa_34 (e : Evidence) :
    review check_fce6857bffaa_34 e = .allowed ↔ established check_fce6857bffaa_34 e :=
  established_iff check_fce6857bffaa_34 e
example : tests check_fce6857bffaa_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_43e1d2b81e64_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_43e1d2b81e64_11 (e : Evidence) :
    review check_43e1d2b81e64_11 e = .allowed ↔ established check_43e1d2b81e64_11 e :=
  established_iff check_43e1d2b81e64_11 e
example : tests check_43e1d2b81e64_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十八条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_43e1d2b81e64_18 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_43e1d2b81e64_18 (e : Evidence) :
    review check_43e1d2b81e64_18 e = .allowed ↔ established check_43e1d2b81e64_18 e :=
  established_iff check_43e1d2b81e64_18 e
example : tests check_43e1d2b81e64_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十二条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_43e1d2b81e64_22 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_43e1d2b81e64_22 (e : Evidence) :
    review check_43e1d2b81e64_22 e = .allowed ↔ established check_43e1d2b81e64_22 e :=
  established_iff check_43e1d2b81e64_22 e
example : tests check_43e1d2b81e64_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十三条（节选）　省人民代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_43e1d2b81e64_23 : Rule := ⟨.may, none, some "省人民代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_43e1d2b81e64_23 (e : Evidence) :
    review check_43e1d2b81e64_23 e = .allowed ↔ established check_43e1d2b81e64_23 e :=
  established_iff check_43e1d2b81e64_23 e
example : tests check_43e1d2b81e64_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第六条（节选）　县人民政府根据需要，可以授权一个部门代表本级人民政府履行出资人职责，依法对企业国有资产实行监督管理。
许可条件与完整事项
-/
def check_67cfe99e8bb9_6 : Rule := ⟨.may, some "县人民政府根据需要", none, .none, "授权一个部门代表本级人民政府履行出资人职责，依法对企业国有资产实行监督管理"⟩
theorem rule_67cfe99e8bb9_6 (e : Evidence) :
    review check_67cfe99e8bb9_6 e = .allowed ↔ established check_67cfe99e8bb9_6 e :=
  established_iff check_67cfe99e8bb9_6 e
example : tests check_67cfe99e8bb9_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第七条（节选）　各级总工会、产业工会、行业工会可以参与、指导企业工会开展工资集体协商和签订工资专项集体合同，对企业工资专项集体合同履行情况进行监督。
许可条件与完整事项
-/
def check_872e9c994410_7 : Rule := ⟨.may, none, some "各级总工会、产业工会、行业工会", .none, "参与、指导企业工会开展工资集体协商和签订工资专项集体合同，对企业工资专项集体合同履行情况进行监督"⟩
theorem rule_872e9c994410_7 (e : Evidence) :
    review check_872e9c994410_7 e = .allowed ↔ established check_872e9c994410_7 e :=
  established_iff check_872e9c994410_7 e
example : tests check_872e9c994410_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十四条（节选）　金融机构可以依托社会信用信息创新惠及小微企业和新型农业经营主体的金融产品，推进金融产品信息查询服务，提高小微企业和新型农业经营主体融资便利度、申贷获得率。
许可条件与完整事项
-/
def check_40647c718fb4_14 : Rule := ⟨.may, none, some "金融机构", .none, "依托社会信用信息创新惠及小微企业和新型农业经营主体的金融产品，推进金融产品信息查询服务，提高小微企业和新型农业经营主体融资便利度、申贷获得率"⟩
theorem rule_40647c718fb4_14 (e : Evidence) :
    review check_40647c718fb4_14 e = .allowed ↔ established check_40647c718fb4_14 e :=
  established_iff check_40647c718fb4_14 e
example : tests check_40647c718fb4_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十一条（节选）　市、县人民政府可以通过政府购买服务等方式，组织养老服务机构、社会组织等为失能老年人家庭成员提供照护技能培训。
许可条件与方式
-/
def check_a83ad8cdf931_21 : Rule := ⟨.may, none, some "市、县人民政府", .method "通过政府购买服务等方式", "组织养老服务机构、社会组织等为失能老年人家庭成员提供照护技能培训"⟩
theorem rule_a83ad8cdf931_21 (e : Evidence) :
    review check_a83ad8cdf931_21 e = .allowed ↔ established check_a83ad8cdf931_21 e :=
  established_iff check_a83ad8cdf931_21 e
example : tests check_a83ad8cdf931_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十条（节选）　选民居住比较集中的，可以召开选举大会，进行选举；
许可条件与完整事项
-/
def check_d2e74a1f21c2_30 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_d2e74a1f21c2_30 (e : Evidence) :
    review check_d2e74a1f21c2_30 e = .allowed ↔ established check_d2e74a1f21c2_30 e :=
  established_iff check_d2e74a1f21c2_30 e
example : tests check_d2e74a1f21c2_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十七条（节选）　省、市、县人民代表大会常务委员会可以委托具有专业能力和条件的高等院校、科研院所、行业协会以及人大代表、专家学者等，对规范性文件进行研究，提出意见和建议。
许可条件与完整事项
-/
def check_21c4442da8a2_27 : Rule := ⟨.may, none, some "省、市、县人民代表大会常务委员会", .none, "委托具有专业能力和条件的高等院校、科研院所、行业协会以及人大代表、专家学者等，对规范性文件进行研究，提出意见和建议"⟩
theorem rule_21c4442da8a2_27 (e : Evidence) :
    review check_21c4442da8a2_27 e = .allowed ↔ established check_21c4442da8a2_27 e :=
  established_iff check_21c4442da8a2_27 e
example : tests check_21c4442da8a2_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五条（节选）　省人民政府根据固体废物污染环境防治需要，可以加强与相邻省人民政府工作联动，协商建立跨行政区域固体废物污染环境的联防联控机制，统筹规划制定、设施建设、固体废物转移等工作。
许可条件与完整事项
-/
def check_4ccffeecb6d9_5 : Rule := ⟨.may, some "省人民政府根据固体废物污染环境防治需要", none, .none, "加强与相邻省人民政府工作联动，协商建立跨行政区域固体废物污染环境的联防联控机制，统筹规划制定、设施建设、固体废物转移等工作"⟩
theorem rule_4ccffeecb6d9_5 (e : Evidence) :
    review check_4ccffeecb6d9_5 e = .allowed ↔ established check_4ccffeecb6d9_5 e :=
  established_iff check_4ccffeecb6d9_5 e
example : tests check_4ccffeecb6d9_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十二条（节选）　因干旱、洪水以及突发性事件等造成水源水质达不到国家规定水质标准的，水源所在地的市、县人民政府可以对相关区域的排污单位依法采取限产、停产等措施，减少污染物排放，确保水源安全。
许可条件与完整事项
-/
def check_0d76753d5ac8_22 : Rule := ⟨.may, some "因干旱、洪水以及突发性事件等造成水源水质达不到国家规定水质标准的", some "水源所在地的市、县人民政府", .none, "对相关区域的排污单位依法采取限产、停产等措施，减少污染物排放，确保水源安全"⟩
theorem rule_0d76753d5ac8_22 (e : Evidence) :
    review check_0d76753d5ac8_22 e = .allowed ↔ established check_0d76753d5ac8_22 e :=
  established_iff check_0d76753d5ac8_22 e
example : tests check_0d76753d5ac8_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第八条（节选）　代表有权对本级人民代表大会主席团的人选，提出意见。
行使条件与完整事项
-/
def check_fb49ccef8641_8 : Rule := ⟨.right, none, some "代表", .none, "对本级人民代表大会主席团的人选，提出意见"⟩
theorem rule_fb49ccef8641_8 (e : Evidence) :
    review check_fb49ccef8641_8 e = .entitled ↔ established check_fb49ccef8641_8 e :=
  established_iff check_fb49ccef8641_8 e
example : tests check_fb49ccef8641_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十二条（节选）　被提出罢免的人员有权依法提出申辩意见。
行使条件与完整事项
-/
def check_fb49ccef8641_12 : Rule := ⟨.right, none, some "被提出罢免的人员", .none, "依法提出申辩意见"⟩
theorem rule_fb49ccef8641_12 (e : Evidence) :
    review check_fb49ccef8641_12 e = .entitled ↔ established check_fb49ccef8641_12 e :=
  established_iff check_fb49ccef8641_12 e
example : tests check_fb49ccef8641_12 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三十一条（节选）　被提出罢免的代表有权依法提出申辩意见。
行使条件与完整事项
-/
def check_fb49ccef8641_31 : Rule := ⟨.right, none, some "被提出罢免的代表", .none, "依法提出申辩意见"⟩
theorem rule_fb49ccef8641_31 (e : Evidence) :
    review check_fb49ccef8641_31 e = .entitled ↔ established check_fb49ccef8641_31 e :=
  established_iff check_fb49ccef8641_31 e
example : tests check_fb49ccef8641_31 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四条（节选）　常务委员会根据实际需要，可以运用符合宪法、法律规定的其他监督方式。
许可条件与完整事项
-/
def check_2f9819b82902_4 : Rule := ⟨.may, some "常务委员会根据实际需要", none, .none, "运用符合宪法、法律规定的其他监督方式"⟩
theorem rule_2f9819b82902_4 (e : Evidence) :
    review check_2f9819b82902_4 e = .allowed ↔ established check_2f9819b82902_4 e :=
  established_iff check_2f9819b82902_4 e
example : tests check_2f9819b82902_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二十四条（节选）　常务委员会可以根据需要，听取本级人民政府安排的重大建设项目执行情况的报告。
许可条件与完整事项
-/
def check_2f9819b82902_24 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，听取本级人民政府安排的重大建设项目执行情况的报告"⟩
theorem rule_2f9819b82902_24 (e : Evidence) :
    review check_2f9819b82902_24 e = .allowed ↔ established check_2f9819b82902_24 e :=
  established_iff check_2f9819b82902_24 e
example : tests check_2f9819b82902_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十八条（节选）　上级人民代表大会常务委员会可以就相同议题，与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_2f9819b82902_38 : Rule := ⟨.may, none, some "上级人民代表大会常务委员会", .none, "就相同议题，与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_2f9819b82902_38 (e : Evidence) :
    review check_2f9819b82902_38 e = .allowed ↔ established check_2f9819b82902_38 e :=
  established_iff check_2f9819b82902_38 e
example : tests check_2f9819b82902_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十九条（节选）　执法检查组根据工作需要，可以邀请有关专家协助执法检查工作。
许可条件与完整事项
-/
def check_2f9819b82902_39 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请有关专家协助执法检查工作"⟩
theorem rule_2f9819b82902_39 (e : Evidence) :
    review check_2f9819b82902_39 e = .allowed ↔ established check_2f9819b82902_39 e :=
  established_iff check_2f9819b82902_39 e
example : tests check_2f9819b82902_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十六条（节选）　质询案在专门委员会会议上答复的，提出质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_2f9819b82902_56 : Rule := ⟨.right, some "质询案在专门委员会会议上答复的", some "提出质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_2f9819b82902_56 (e : Evidence) :
    review check_2f9819b82902_56 e = .entitled ↔ established check_2f9819b82902_56 e :=
  established_iff check_2f9819b82902_56 e
example : tests check_2f9819b82902_56 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_2f9819b82902_60 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_2f9819b82902_60 (e : Evidence) :
    review check_2f9819b82902_60 e = .allowed ↔ established check_2f9819b82902_60 e :=
  established_iff check_2f9819b82902_60 e
example : tests check_2f9819b82902_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第九条（节选）　女职工人数较少的，可以在工会委员会中设女职工委员，代表和维护女职工的特殊权益。
许可条件与完整事项
-/
def check_d70e081f13f4_9 : Rule := ⟨.may, some "女职工人数较少的", none, .none, "在工会委员会中设女职工委员，代表和维护女职工的特殊权益"⟩
theorem rule_d70e081f13f4_9 (e : Evidence) :
    review check_d70e081f13f4_9 e = .allowed ↔ established check_d70e081f13f4_9 e :=
  established_iff check_d70e081f13f4_9 e
example : tests check_d70e081f13f4_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十八条（节选）　乡镇、城市街道以上的工会可以设立劳动争议调解指导委员会，指导所属劳动争议调解委员会开展工作，并调解未建立劳动争议调解委员会的企业发生的劳动争议。
许可条件与完整事项
-/
def check_d70e081f13f4_28 : Rule := ⟨.may, none, some "乡镇、城市街道以上的工会", .none, "设立劳动争议调解指导委员会，指导所属劳动争议调解委员会开展工作，并调解未建立劳动争议调解委员会的企业发生的劳动争议"⟩
theorem rule_d70e081f13f4_28 (e : Evidence) :
    review check_d70e081f13f4_28 e = .allowed ↔ established check_d70e081f13f4_28 e :=
  established_iff check_d70e081f13f4_28 e
example : tests check_d70e081f13f4_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十九条（节选）　县级以上各级总工会可以按有关规定设立职工法律援助组织，依法为所属工会和职工提供法律援助等法律服务。
许可条件与完整事项
-/
def check_d70e081f13f4_29 : Rule := ⟨.may, none, some "县级以上各级总工会", .none, "按有关规定设立职工法律援助组织，依法为所属工会和职工提供法律援助等法律服务"⟩
theorem rule_d70e081f13f4_29 (e : Evidence) :
    review check_d70e081f13f4_29 e = .allowed ↔ established check_d70e081f13f4_29 e :=
  established_iff check_d70e081f13f4_29 e
example : tests check_d70e081f13f4_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十条（节选）　学校可以聘请校外法律辅导员，对未成年学生进行法制教育。
许可条件与完整事项
-/
def check_af323d6bc0c2_10 : Rule := ⟨.may, none, some "学校", .none, "聘请校外法律辅导员，对未成年学生进行法制教育"⟩
theorem rule_af323d6bc0c2_10 (e : Evidence) :
    review check_af323d6bc0c2_10 e = .allowed ↔ established check_af323d6bc0c2_10 e :=
  established_iff check_af323d6bc0c2_10 e
example : tests check_af323d6bc0c2_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第三十条（节选）　自治县机关在通过公开选拔和竞争上岗方式配备领导干部时，可以划出相应的名额和岗位，定向选拔少数民族干部，并注意培养、选拔和使用少数民族女干部。
许可条件与完整事项
-/
def check_4d8ffbd0de34_30 : Rule := ⟨.may, some "自治县机关在通过公开选拔和竞争上岗方式配备领导干部时", none, .none, "划出相应的名额和岗位，定向选拔少数民族干部，并注意培养、选拔和使用少数民族女干部"⟩
theorem rule_4d8ffbd0de34_30 (e : Evidence) :
    review check_4d8ffbd0de34_30 e = .allowed ↔ established check_4d8ffbd0de34_30 e :=
  established_iff check_4d8ffbd0de34_30 e
example : tests check_4d8ffbd0de34_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十五条（节选）　研究开发机构可以在国外、省外投资，设立分支机构，创办技术经济实体。
许可条件与完整事项
-/
def check_6624395082bc_35 : Rule := ⟨.may, none, some "研究开发机构", .none, "在国外、省外投资，设立分支机构，创办技术经济实体"⟩
theorem rule_6624395082bc_35 (e : Evidence) :
    review check_6624395082bc_35 e = .allowed ↔ established check_6624395082bc_35 e :=
  established_iff check_6624395082bc_35 e
example : tests check_6624395082bc_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第三条（节选）　乡镇、街道、企业事业单位和学校可以建立红十字会基层组织，在本地区、本单位范围内开展红十字工作。
许可条件与完整事项
-/
def check_1a986b50da23_3 : Rule := ⟨.may, none, some "乡镇、街道、企业事业单位和学校", .none, "建立红十字会基层组织，在本地区、本单位范围内开展红十字工作"⟩
theorem rule_1a986b50da23_3 (e : Evidence) :
    review check_1a986b50da23_3 e = .allowed ↔ established check_1a986b50da23_3 e :=
  established_iff check_1a986b50da23_3 e
example : tests check_1a986b50da23_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十五条（节选）　县以上人民政府及其部门可以采取政府购买、市场安置等措施，拓宽公益性岗位范围，开发服务型等公益性岗位，优先安排符合要求的就业困难人员就业。
许可条件与方式
-/
def check_baf4a6cf44c1_35 : Rule := ⟨.may, none, some "县以上人民政府及其部门", .method "采取政府购买、市场安置等措施", "拓宽公益性岗位范围，开发服务型等公益性岗位，优先安排符合要求的就业困难人员就业"⟩
theorem rule_baf4a6cf44c1_35 (e : Evidence) :
    review check_baf4a6cf44c1_35 e = .allowed ↔ established check_baf4a6cf44c1_35 e :=
  established_iff check_baf4a6cf44c1_35 e
example : tests check_baf4a6cf44c1_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十二条（节选）　省、市、县人民政府及其有关部门可以依法通过购买服务等方式支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_64cbf5323ab4_32 : Rule := ⟨.may, none, some "省、市、县人民政府及其有关部门", .none, "依法通过购买服务等方式支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_64cbf5323ab4_32 (e : Evidence) :
    review check_64cbf5323ab4_32 e = .allowed ↔ established check_64cbf5323ab4_32 e :=
  established_iff check_64cbf5323ab4_32 e
example : tests check_64cbf5323ab4_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十二条（节选）　技术合同当事人可以享受国家有关税收方面的优惠政策，税务部门依据技术合同认定登记证明办理有关手续。
许可条件与完整事项
-/
def check_7edd109c8392_22 : Rule := ⟨.may, none, some "技术合同当事人", .none, "享受国家有关税收方面的优惠政策，税务部门依据技术合同认定登记证明办理有关手续"⟩
theorem rule_7edd109c8392_22 (e : Evidence) :
    review check_7edd109c8392_22 e = .allowed ↔ established check_7edd109c8392_22 e :=
  established_iff check_7edd109c8392_22 e
example : tests check_7edd109c8392_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十六条（节选）　省、市、县人民政府可以根据具体情况设立民办教育发展专项资金，用于资助民办学校的发展，奖励和表彰有突出贡献的集体和个人。
许可条件与完整事项
-/
def check_91b213a26f54_26 : Rule := ⟨.may, none, some "省、市、县人民政府", .none, "根据具体情况设立民办教育发展专项资金，用于资助民办学校的发展，奖励和表彰有突出贡献的集体和个人"⟩
theorem rule_91b213a26f54_26 (e : Evidence) :
    review check_91b213a26f54_26 e = .allowed ↔ established check_91b213a26f54_26 e :=
  established_iff check_91b213a26f54_26 e
example : tests check_91b213a26f54_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第四十二条（节选）　水环境质量因严重干旱等不可抗力达不到水功能区水质要求时，省、市、县人民政府可以根据水污染物排放情况，要求重点排污单位采取限制生产、停止生产等措施，减少水污染物排放，保障水功能区的水环境质量达标。
许可条件与依据
-/
def check_759fe2726129_42 : Rule := ⟨.may, some "水环境质量因严重干旱等不可抗力达不到水功能区水质要求时", some "省、市、县人民政府", .basis "根据水污染物排放情况", "要求重点排污单位采取限制生产、停止生产等措施，减少水污染物排放，保障水功能区的水环境质量达标"⟩
theorem rule_759fe2726129_42 (e : Evidence) :
    review check_759fe2726129_42 e = .allowed ↔ established check_759fe2726129_42 e :=
  established_iff check_759fe2726129_42 e
example : tests check_759fe2726129_42 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十七条（节选）　市、县人民政府根据生态环境保护的需要，可以依法对本行政区域内的河道砂石资源实行统一开采管理。
许可条件与完整事项
-/
def check_5f86fcfe0080_27 : Rule := ⟨.may, some "市、县人民政府根据生态环境保护的需要", none, .none, "依法对本行政区域内的河道砂石资源实行统一开采管理"⟩
theorem rule_5f86fcfe0080_27 (e : Evidence) :
    review check_5f86fcfe0080_27 e = .allowed ↔ established check_5f86fcfe0080_27 e :=
  established_iff check_5f86fcfe0080_27 e
example : tests check_5f86fcfe0080_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十九条（节选）　省、市、县人民政府可以从人大代表、政协委员、专家学者、新闻工作者和其他社会公众中聘请监督员，对有关行政管理部门保护消费者合法权益工作进行监督。
许可条件与完整事项
-/
def check_7a9adcfda7c8_39 : Rule := ⟨.may, none, some "省、市、县人民政府", .none, "从人大代表、政协委员、专家学者、新闻工作者和其他社会公众中聘请监督员，对有关行政管理部门保护消费者合法权益工作进行监督"⟩
theorem rule_7a9adcfda7c8_39 (e : Evidence) :
    review check_7a9adcfda7c8_39 e = .allowed ↔ established check_7a9adcfda7c8_39 e :=
  established_iff check_7a9adcfda7c8_39 e
example : tests check_7a9adcfda7c8_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十三条（节选）　消费者协会可以根据消费者的投诉情况和保护消费者合法权益工作的需要，与行业协会、商会建立消费维权协作机制，不定期发布消费警示信息和消费指导信息，引导消费者科学合理消费。
许可条件与依据
-/
def check_7a9adcfda7c8_43 : Rule := ⟨.may, none, some "消费者协会", .basis "根据消费者的投诉情况和保护消费者合法权益工作的需要", "与行业协会、商会建立消费维权协作机制，不定期发布消费警示信息和消费指导信息，引导消费者科学合理消费"⟩
theorem rule_7a9adcfda7c8_43 (e : Evidence) :
    review check_7a9adcfda7c8_43 e = .allowed ↔ established check_7a9adcfda7c8_43 e :=
  established_iff check_7a9adcfda7c8_43 e
example : tests check_7a9adcfda7c8_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十六条（节选）　省、市、县人民政府可以根据需要设立应急指挥部，领导和协调火灾事故应急处置工作。
许可条件与完整事项
-/
def check_7de84bb45287_46 : Rule := ⟨.may, none, some "省、市、县人民政府", .none, "根据需要设立应急指挥部，领导和协调火灾事故应急处置工作"⟩
theorem rule_7de84bb45287_46 (e : Evidence) :
    review check_7de84bb45287_46 e = .allowed ↔ established check_7de84bb45287_46 e :=
  established_iff check_7de84bb45287_46 e
example : tests check_7de84bb45287_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第三十三条（节选）　业主委员会办理备案后，可以持备案证明、申请人身份证等刻章材料，到所在地具有公章刻制资质的刻章企业，申请刻制业主大会印章和业主委员会印章。
许可条件与完整事项
-/
def check_c717c743a0b1_33 : Rule := ⟨.may, some "业主委员会办理备案后", none, .none, "持备案证明、申请人身份证等刻章材料，到所在地具有公章刻制资质的刻章企业，申请刻制业主大会印章和业主委员会印章"⟩
theorem rule_c717c743a0b1_33 (e : Evidence) :
    review check_c717c743a0b1_33 e = .allowed ↔ established check_c717c743a0b1_33 e :=
  established_iff check_c717c743a0b1_33 e
example : tests check_c717c743a0b1_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第三十八条（节选）　经业主大会同意，业主委员会可以聘请执行秘书，负责处理业主委员会日常事务。
许可条件与完整事项
-/
def check_c717c743a0b1_38 : Rule := ⟨.may, some "经业主大会同意", some "业主委员会", .none, "聘请执行秘书，负责处理业主委员会日常事务"⟩
theorem rule_c717c743a0b1_38 (e : Evidence) :
    review check_c717c743a0b1_38 e = .allowed ↔ established check_c717c743a0b1_38 e :=
  established_iff check_c717c743a0b1_38 e
example : tests check_c717c743a0b1_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十条（节选）　行业协会、商会、商事仲裁机构等社会组织可以依法设立商事调解组织，调解投资、贸易、金融、证券、保险、房地产、知识产权、技术转让等领域的民商事矛盾纠纷。
许可条件与完整事项
-/
def check_6eb7027b236e_40 : Rule := ⟨.may, none, some "行业协会、商会、商事仲裁机构等社会组织", .none, "依法设立商事调解组织，调解投资、贸易、金融、证券、保险、房地产、知识产权、技术转让等领域的民商事矛盾纠纷"⟩
theorem rule_6eb7027b236e_40 (e : Evidence) :
    review check_6eb7027b236e_40 e = .allowed ↔ established check_6eb7027b236e_40 e :=
  established_iff check_6eb7027b236e_40 e
example : tests check_6eb7027b236e_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十一条（节选）　市、县人民政府及其有关部门和其他组织根据工作需要，可以将矛盾纠纷多元化解和法律服务资源配置到乡镇人民政府、街道办事处、村（居）民委员会，依法及时化解矛盾纠纷。
许可条件与完整事项
-/
def check_6eb7027b236e_41 : Rule := ⟨.may, some "市、县人民政府及其有关部门和其他组织根据工作需要", none, .none, "将矛盾纠纷多元化解和法律服务资源配置到乡镇人民政府、街道办事处、村（居）民委员会，依法及时化解矛盾纠纷"⟩
theorem rule_6eb7027b236e_41 (e : Evidence) :
    review check_6eb7027b236e_41 e = .allowed ↔ established check_6eb7027b236e_41 e :=
  established_iff check_6eb7027b236e_41 e
example : tests check_6eb7027b236e_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十五条（节选）　市、县人民政府可以采取政府购买服务等形式，加强禁毒社会工作者队伍建设，充实社区戒毒、社区康复工作力量；
许可条件与方式
-/
def check_cb6b65fc9be5_35 : Rule := ⟨.may, none, some "市、县人民政府", .method "采取政府购买服务等形式", "加强禁毒社会工作者队伍建设，充实社区戒毒、社区康复工作力量"⟩
theorem rule_cb6b65fc9be5_35 (e : Evidence) :
    review check_cb6b65fc9be5_35 e = .allowed ↔ established check_cb6b65fc9be5_35 e :=
  established_iff check_cb6b65fc9be5_35 e
example : tests check_cb6b65fc9be5_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十条（节选）　高等院校、科研机构、企业和社会组织可以依法实行产权激励，采取科技成果折股、知识产权入股、科技成果收益分成、股权奖励、股权出售、股票期权等方式对科技人员、管理人员和技能人员进行激励，促进成果转化与产业化。
许可条件与完整事项
-/
def check_7cb127f765c1_20 : Rule := ⟨.may, none, some "高等院校、科研机构、企业和社会组织", .none, "依法实行产权激励，采取科技成果折股、知识产权入股、科技成果收益分成、股权奖励、股权出售、股票期权等方式对科技人员、管理人员和技能人员进行激励，促进成果转化与产业化"⟩
theorem rule_7cb127f765c1_20 (e : Evidence) :
    review check_7cb127f765c1_20 e = .allowed ↔ established check_7cb127f765c1_20 e :=
  established_iff check_7cb127f765c1_20 e
example : tests check_7cb127f765c1_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十七条（节选）　高等院校、科研机构、医疗卫生机构以及其他从事科技创新活动的事业单位可以按照国家和省有关规定，扩大机构设置、选人用人、科研立项、科研设备采购、经费管理、成果处置、职称评聘、薪酬分配等方面的自主权。
许可条件与依据
-/
def check_7cb127f765c1_37 : Rule := ⟨.may, none, some "高等院校、科研机构、医疗卫生机构以及其他从事科技创新活动的事业单位", .basis "按照国家和省有关规定", "扩大机构设置、选人用人、科研立项、科研设备采购、经费管理、成果处置、职称评聘、薪酬分配等方面的自主权"⟩
theorem rule_7cb127f765c1_37 (e : Evidence) :
    review check_7cb127f765c1_37 e = .allowed ↔ established check_7cb127f765c1_37 e :=
  established_iff check_7cb127f765c1_37 e
example : tests check_7cb127f765c1_37 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十二条（节选）　县级以上各级总工会可以成立职工法律援助组织，接受法律援助机构的指导，为职工提供劳动争议仲裁和诉讼法律援助。
许可条件与完整事项
-/
def check_8c9a21e0286c_42 : Rule := ⟨.may, none, some "县级以上各级总工会", .none, "成立职工法律援助组织，接受法律援助机构的指导，为职工提供劳动争议仲裁和诉讼法律援助"⟩
theorem rule_8c9a21e0286c_42 (e : Evidence) :
    review check_8c9a21e0286c_42 e = .allowed ↔ established check_8c9a21e0286c_42 e :=
  established_iff check_8c9a21e0286c_42 e
example : tests check_8c9a21e0286c_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十一条（节选）　交通运输主管部门可以根据客运市场的要求，采取公开方式对客运线路、站点、班次、时间和营运方式进行调整。
许可条件与依据
-/
def check_6d5bdf5144eb_21 : Rule := ⟨.may, none, some "交通运输主管部门", .basis "根据客运市场的要求", "采取公开方式对客运线路、站点、班次、时间和营运方式进行调整"⟩
theorem rule_6d5bdf5144eb_21 (e : Evidence) :
    review check_6d5bdf5144eb_21 e = .allowed ↔ established check_6d5bdf5144eb_21 e :=
  established_iff check_6d5bdf5144eb_21 e
example : tests check_6d5bdf5144eb_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十四条（节选）　国务院银行保险业监督管理机构和国务院证券监督管理机构的派出机构根据履行职责的需要，可以按照国家有关规定要求金融机构董事、高级管理人员就金融机构的业务活动和风险管理的重大事项作出说明。
许可条件与完整事项
-/
def check_319c27a2b260_14 : Rule := ⟨.may, some "国务院银行保险业监督管理机构和国务院证券监督管理机构的派出机构根据履行职责的需要", none, .none, "按照国家有关规定要求金融机构董事、高级管理人员就金融机构的业务活动和风险管理的重大事项作出说明"⟩
theorem rule_319c27a2b260_14 (e : Evidence) :
    review check_319c27a2b260_14 e = .allowed ↔ established check_319c27a2b260_14 e :=
  established_iff check_319c27a2b260_14 e
example : tests check_319c27a2b260_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
