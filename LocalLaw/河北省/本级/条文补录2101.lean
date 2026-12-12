import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十四条（节选）　对法律、法规明确规定由省、设区的市人民政府职能部门实施的，可以委托实施，并履行指导、协调和监督职责。
许可条件与完整事项
-/
def check_655c23a0381a_14 : Rule := ⟨.may, some "对法律、法规明确规定由省、设区的市人民政府职能部门实施的", none, .none, "委托实施，并履行指导、协调和监督职责"⟩
theorem rule_655c23a0381a_14 (e : Evidence) :
    review check_655c23a0381a_14 e = .allowed ↔ established check_655c23a0381a_14 e :=
  established_iff check_655c23a0381a_14 e
example : tests check_655c23a0381a_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十条（节选）　省人民政府可以根据对历史文化名城和世界文化遗产保护的需要，对保护范围和建设控制地带进行调整。
许可条件与依据
-/
def check_110a8015eabd_10 : Rule := ⟨.may, none, some "省人民政府", .basis "根据对历史文化名城和世界文化遗产保护的需要", "对保护范围和建设控制地带进行调整"⟩
theorem rule_110a8015eabd_10 (e : Evidence) :
    review check_110a8015eabd_10 e = .allowed ↔ established check_110a8015eabd_10 e :=
  established_iff check_110a8015eabd_10 e
example : tests check_110a8015eabd_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第四十四条（节选）　县级以上人民政府可以通过资金补助、风险补偿、创业投资引导等方式，鼓励、支持商业银行增加对专利技术产业化项目的信贷投入，引导金融机构开展专利质押贷款、专利保险等金融业务。
许可条件与方式
-/
def check_d0d27f7af7c3_44 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过资金补助、风险补偿、创业投资引导等方式", "鼓励、支持商业银行增加对专利技术产业化项目的信贷投入，引导金融机构开展专利质押贷款、专利保险等金融业务"⟩
theorem rule_d0d27f7af7c3_44 (e : Evidence) :
    review check_d0d27f7af7c3_44 e = .allowed ↔ established check_d0d27f7af7c3_44 e :=
  established_iff check_d0d27f7af7c3_44 e
example : tests check_d0d27f7af7c3_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十六条（节选）　县级以上人民政府可以通过规模引导、布局优化、标准控制、市场配置、盘活利用等手段，积极推进中小企业节约集约利用土地，按照有关规定适当提高中小企业厂房的容积率，提高土地利用率。
许可条件与方式
-/
def check_8d41e432a84e_16 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过规模引导、布局优化、标准控制、市场配置、盘活利用等手段", "积极推进中小企业节约集约利用土地，按照有关规定适当提高中小企业厂房的容积率，提高土地利用率"⟩
theorem rule_8d41e432a84e_16 (e : Evidence) :
    review check_8d41e432a84e_16 e = .allowed ↔ established check_8d41e432a84e_16 e :=
  established_iff check_8d41e432a84e_16 e
example : tests check_8d41e432a84e_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十六条（节选）　主任会议可以向常务委员会提出本办法第十四条所列国家机关工作人员的撤职案。
许可条件与完整事项
-/
def check_ed6cacded8fd_16 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提出本办法第十四条所列国家机关工作人员的撤职案"⟩
theorem rule_ed6cacded8fd_16 (e : Evidence) :
    review check_ed6cacded8fd_16 e = .allowed ↔ established check_ed6cacded8fd_16 e :=
  established_iff check_ed6cacded8fd_16 e
example : tests check_ed6cacded8fd_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十四条（节选）　经劝导仍不改正的，可以报告有关行政执法部门，并协助取证。
许可条件与完整事项
-/
def check_18b160e79133_24 : Rule := ⟨.may, some "经劝导仍不改正的", none, .none, "报告有关行政执法部门，并协助取证"⟩
theorem rule_18b160e79133_24 (e : Evidence) :
    review check_18b160e79133_24 e = .allowed ↔ established check_18b160e79133_24 e :=
  established_iff check_18b160e79133_24 e
example : tests check_18b160e79133_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十二条（节选）　省人大常委会有关工作机构可以组织专题立法调研，邀请常委会组成人员参加。
许可条件与完整事项
-/
def check_1d20e7b2c661_12 : Rule := ⟨.may, none, some "省人大常委会有关工作机构", .none, "组织专题立法调研，邀请常委会组成人员参加"⟩
theorem rule_1d20e7b2c661_12 (e : Evidence) :
    review check_1d20e7b2c661_12 e = .allowed ↔ established check_1d20e7b2c661_12 e :=
  established_iff check_1d20e7b2c661_12 e
example : tests check_1d20e7b2c661_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第六条（节选）　根据京津冀协同发展的需要，省人民代表大会常务委员会可以与北京市人民代表大会常务委员会、天津市人民代表大会常务委员会协同作出决议、决定。
许可条件与完整事项
-/
def check_f9c78d68042c_6 : Rule := ⟨.may, some "根据京津冀协同发展的需要", some "省人民代表大会常务委员会", .none, "与北京市人民代表大会常务委员会、天津市人民代表大会常务委员会协同作出决议、决定"⟩
theorem rule_f9c78d68042c_6 (e : Evidence) :
    review check_f9c78d68042c_6 e = .allowed ↔ established check_f9c78d68042c_6 e :=
  established_iff check_f9c78d68042c_6 e
example : tests check_f9c78d68042c_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第七条（节选）　省人民代表大会常务委员会主任会议、省人民政府、省监察委员会、省高级人民法院、省人民检察院以及省人民代表大会专门委员会可以依法向省人民代表大会常务委员会提出有关重大事项的报告。
许可条件与完整事项
-/
def check_f9c78d68042c_7 : Rule := ⟨.may, none, some "省人民代表大会常务委员会主任会议、省人民政府、省监察委员会、省高级人民法院、省人民检察院以及省人民代表大会专门委员会", .none, "依法向省人民代表大会常务委员会提出有关重大事项的报告"⟩
theorem rule_f9c78d68042c_7 (e : Evidence) :
    review check_f9c78d68042c_7 e = .allowed ↔ established check_f9c78d68042c_7 e :=
  established_iff check_f9c78d68042c_7 e
example : tests check_f9c78d68042c_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十九条（节选）　省人民代表大会常务委员会可以通过听取审议工作报告、开展执法检查、专题询问、质询、特定问题调查等方式，对决议、决定贯彻实施情况进行监督。
许可条件与方式
-/
def check_f9c78d68042c_19 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", .method "通过听取审议工作报告、开展执法检查、专题询问、质询、特定问题调查等方式", "对决议、决定贯彻实施情况进行监督"⟩
theorem rule_f9c78d68042c_19 (e : Evidence) :
    review check_f9c78d68042c_19 e = .allowed ↔ established check_f9c78d68042c_19 e :=
  established_iff check_f9c78d68042c_19 e
example : tests check_f9c78d68042c_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第六条（节选）　有特殊需要，可以临时召集会议。
许可条件与完整事项
-/
def check_f3694bfb8133_6 : Rule := ⟨.may, some "有特殊需要", none, .none, "临时召集会议"⟩
theorem rule_f3694bfb8133_6 (e : Evidence) :
    review check_f3694bfb8133_6 e = .allowed ↔ established check_f3694bfb8133_6 e :=
  established_iff check_f3694bfb8133_6 e
example : tests check_f3694bfb8133_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十八条（节选）　在专门委员会会议上答复的，提出质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_f3694bfb8133_38 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提出质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_f3694bfb8133_38 (e : Evidence) :
    review check_f3694bfb8133_38 e = .entitled ↔ established check_f3694bfb8133_38 e :=
  established_iff check_f3694bfb8133_38 e
example : tests check_f3694bfb8133_38 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十条（节选）　省人民代表大会会议举行前，常务委员会可以组织代表开展视察、专题调研等活动，采取走访、召开座谈会等形式听取人民群众的意见和建议，为代表参加会议依法履职作准备。
许可条件与完整事项
-/
def check_e331197abdc3_10 : Rule := ⟨.may, some "省人民代表大会会议举行前", some "常务委员会", .none, "组织代表开展视察、专题调研等活动，采取走访、召开座谈会等形式听取人民群众的意见和建议，为代表参加会议依法履职作准备"⟩
theorem rule_e331197abdc3_10 (e : Evidence) :
    review check_e331197abdc3_10 e = .allowed ↔ established check_e331197abdc3_10 e :=
  established_iff check_e331197abdc3_10 e
example : tests check_e331197abdc3_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_e331197abdc3_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_e331197abdc3_11 (e : Evidence) :
    review check_e331197abdc3_11 e = .allowed ↔ established check_e331197abdc3_11 e :=
  established_iff check_e331197abdc3_11 e
example : tests check_e331197abdc3_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十四条（节选）　每届省人民代表大会第一次会议可以设立议案审查委员会、计划预算审查委员会，在主席团领导下工作。
许可条件与完整事项
-/
def check_e331197abdc3_14 : Rule := ⟨.may, none, some "每届省人民代表大会第一次会议", .none, "设立议案审查委员会、计划预算审查委员会，在主席团领导下工作"⟩
theorem rule_e331197abdc3_14 (e : Evidence) :
    review check_e331197abdc3_14 e = .allowed ↔ established check_e331197abdc3_14 e :=
  established_iff check_e331197abdc3_14 e
example : tests check_e331197abdc3_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十条（节选）　主席团可以召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_e331197abdc3_20 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_e331197abdc3_20 (e : Evidence) :
    review check_e331197abdc3_20 e = .allowed ↔ established check_e331197abdc3_20 e :=
  established_iff check_e331197abdc3_20 e
example : tests check_e331197abdc3_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十四条（节选）　省人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_e331197abdc3_24 : Rule := ⟨.may, none, some "省人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_e331197abdc3_24 (e : Evidence) :
    review check_e331197abdc3_24 e = .allowed ↔ established check_e331197abdc3_24 e :=
  established_iff check_e331197abdc3_24 e
example : tests check_e331197abdc3_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十五条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_e331197abdc3_25 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_e331197abdc3_25 (e : Evidence) :
    review check_e331197abdc3_25 e = .allowed ↔ established check_e331197abdc3_25 e :=
  established_iff check_e331197abdc3_25 e
example : tests check_e331197abdc3_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第十七条（节选）　县级以上人民政府可以根据市场价格异常波动情况，组织价格、财政和市场监管等部门开展价格专项检查和重点检查。
许可条件与依据
-/
def check_5c978e7381f0_17 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据市场价格异常波动情况", "组织价格、财政和市场监管等部门开展价格专项检查和重点检查"⟩
theorem rule_5c978e7381f0_17 (e : Evidence) :
    review check_5c978e7381f0_17 e = .allowed ↔ established check_5c978e7381f0_17 e :=
  established_iff check_5c978e7381f0_17 e
example : tests check_5c978e7381f0_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十二条（节选）　县级以上人民政府价格主管部门可以邀请人大代表、政协委员和群团组织、社会公众代表参加监督检查活动，并对价格执法活动进行监督。
许可条件与完整事项
-/
def check_5c978e7381f0_22 : Rule := ⟨.may, none, some "县级以上人民政府价格主管部门", .none, "邀请人大代表、政协委员和群团组织、社会公众代表参加监督检查活动，并对价格执法活动进行监督"⟩
theorem rule_5c978e7381f0_22 (e : Evidence) :
    review check_5c978e7381f0_22 e = .allowed ↔ established check_5c978e7381f0_22 e :=
  established_iff check_5c978e7381f0_22 e
example : tests check_5c978e7381f0_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十三条（节选）　地方工会和产业工会可以接受职工方的委托，代其向企业方提出集体协商要约。
许可条件与完整事项
-/
def check_2e375e61cdda_23 : Rule := ⟨.may, none, some "地方工会和产业工会", .none, "接受职工方的委托，代其向企业方提出集体协商要约"⟩
theorem rule_2e375e61cdda_23 (e : Evidence) :
    review check_2e375e61cdda_23 e = .allowed ↔ established check_2e375e61cdda_23 e :=
  established_iff check_2e375e61cdda_23 e
example : tests check_2e375e61cdda_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十一条（节选）　县级以上人民代表大会及其常务委员会可以通过听取和审议专项工作报告、执法检查、询问、质询等方式，加强对本行政区域内行政审批工作的监督。
许可条件与方式
-/
def check_cf896130120c_51 : Rule := ⟨.may, none, some "县级以上人民代表大会及其常务委员会", .method "通过听取和审议专项工作报告、执法检查、询问、质询等方式", "加强对本行政区域内行政审批工作的监督"⟩
theorem rule_cf896130120c_51 (e : Evidence) :
    review check_cf896130120c_51 e = .allowed ↔ established check_cf896130120c_51 e :=
  established_iff check_cf896130120c_51 e
example : tests check_cf896130120c_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十一条（节选）　县级以上人民政府可以通过基金、贴息、补助等方式，引导社会资金投向新技术研究开发、中间试验、推广应用等企业技术创新活动。
许可条件与方式
-/
def check_7f143edc13b5_11 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过基金、贴息、补助等方式", "引导社会资金投向新技术研究开发、中间试验、推广应用等企业技术创新活动"⟩
theorem rule_7f143edc13b5_11 (e : Evidence) :
    review check_7f143edc13b5_11 e = .allowed ↔ established check_7f143edc13b5_11 e :=
  established_iff check_7f143edc13b5_11 e
example : tests check_7f143edc13b5_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十条（节选）　设区的市人民政府可以结合本地实际提高绿色建筑发展要求，促进绿色建筑规模化发展，推动城市新区、功能园区创建绿色生态城区、街区、住宅小区。
许可条件与依据
-/
def check_a3771ea957b4_10 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "结合本地实际提高绿色建筑发展要求", "促进绿色建筑规模化发展，推动城市新区、功能园区创建绿色生态城区、街区、住宅小区"⟩
theorem rule_a3771ea957b4_10 (e : Evidence) :
    review check_a3771ea957b4_10 e = .allowed ↔ established check_a3771ea957b4_10 e :=
  established_iff check_a3771ea957b4_10 e
example : tests check_a3771ea957b4_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二十三条（节选）　有条件的，可以举办运动会，开展体育锻炼测验、体质测定等活动。
许可条件与完整事项
-/
def check_0ddd2fef7141_23 : Rule := ⟨.may, some "有条件的", none, .none, "举办运动会，开展体育锻炼测验、体质测定等活动"⟩
theorem rule_0ddd2fef7141_23 (e : Evidence) :
    review check_0ddd2fef7141_23 e = .allowed ↔ established check_0ddd2fef7141_23 e :=
  established_iff check_0ddd2fef7141_23 e
example : tests check_0ddd2fef7141_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府根据本地农业经济发展实际需要，可以安排专项资金，对适合本地生产使用的农业机械给予补贴。
许可条件与完整事项
-/
def check_f7dd40b06231_12 : Rule := ⟨.may, some "设区的市、县（市、区）人民政府根据本地农业经济发展实际需要", none, .none, "安排专项资金，对适合本地生产使用的农业机械给予补贴"⟩
theorem rule_f7dd40b06231_12 (e : Evidence) :
    review check_f7dd40b06231_12 e = .allowed ↔ established check_f7dd40b06231_12 e :=
  established_iff check_f7dd40b06231_12 e
example : tests check_f7dd40b06231_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二十六条（节选）　农业机械驾驶、操作、维修人员可以自愿向省人民政府人力资源和社会保障部门、省人民政府农业机械主管部门申请参加职业技能鉴定，获取相应等级的国家职业资格证书。
许可条件与完整事项
-/
def check_f7dd40b06231_26 : Rule := ⟨.may, none, some "农业机械驾驶、操作、维修人员", .none, "自愿向省人民政府人力资源和社会保障部门、省人民政府农业机械主管部门申请参加职业技能鉴定，获取相应等级的国家职业资格证书"⟩
theorem rule_f7dd40b06231_26 (e : Evidence) :
    review check_f7dd40b06231_26 e = .allowed ↔ established check_f7dd40b06231_26 e :=
  established_iff check_f7dd40b06231_26 e
example : tests check_f7dd40b06231_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十三条（节选）　省人民政府可以根据重大战略实施需求和实际用水情况，在本省水量分配指标内，确定并调整受水区设区的市的水量分配指标。
许可条件与依据
-/
def check_2d3df403292f_23 : Rule := ⟨.may, none, some "省人民政府", .basis "根据重大战略实施需求和实际用水情况", "在本省水量分配指标内，确定并调整受水区设区的市的水量分配指标"⟩
theorem rule_2d3df403292f_23 (e : Evidence) :
    review check_2d3df403292f_23 e = .allowed ↔ established check_2d3df403292f_23 e :=
  established_iff check_2d3df403292f_23 e
example : tests check_2d3df403292f_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十一条（节选）　如经反复协商对正式代表候选人不能形成一致意见的，可以用无记名投票的方式进行预选，根据预选时得票多少的顺序确定正式代表候选人名单。
许可条件与完整事项
-/
def check_8cc259167bfe_31 : Rule := ⟨.may, some "如经反复协商对正式代表候选人不能形成一致意见的", none, .none, "用无记名投票的方式进行预选，根据预选时得票多少的顺序确定正式代表候选人名单"⟩
theorem rule_8cc259167bfe_31 (e : Evidence) :
    review check_8cc259167bfe_31 e = .allowed ↔ established check_8cc259167bfe_31 e :=
  established_iff check_8cc259167bfe_31 e
example : tests check_8cc259167bfe_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十二条（节选）　人民法院、人民检察院根据反家庭暴力工作情况，可以向有关部门、单位提出预防家庭暴力的司法建议、检察建议，并督促建议事项的落实。
许可条件与完整事项
-/
def check_5afa12e380ba_42 : Rule := ⟨.may, some "人民法院、人民检察院根据反家庭暴力工作情况", none, .none, "向有关部门、单位提出预防家庭暴力的司法建议、检察建议，并督促建议事项的落实"⟩
theorem rule_5afa12e380ba_42 (e : Evidence) :
    review check_5afa12e380ba_42 e = .allowed ↔ established check_5afa12e380ba_42 e :=
  established_iff check_5afa12e380ba_42 e
example : tests check_5afa12e380ba_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十三条（节选）　省人民代表大会常务委员会可以与北京市、天津市人民代表大会常务委员会建立备案审查协同工作机制，对协同领域的规范性文件开展联合审查。
许可条件与完整事项
-/
def check_947ea75fd192_23 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", .none, "与北京市、天津市人民代表大会常务委员会建立备案审查协同工作机制，对协同领域的规范性文件开展联合审查"⟩
theorem rule_947ea75fd192_23 (e : Evidence) :
    review check_947ea75fd192_23 e = .allowed ↔ established check_947ea75fd192_23 e :=
  established_iff check_947ea75fd192_23 e
example : tests check_947ea75fd192_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十九条（节选）　县级以上各级人民代表大会常务委员会可以探索建立备案审查工作专家咨询机制，邀请专家学者、实务工作者、法律工作者等参与备案审查，委托高等学校、科研机构、行业协会等对有关规范性文件进行研究，为备案审查工作提供参考意见和建议。
许可条件与完整事项
-/
def check_947ea75fd192_39 : Rule := ⟨.may, none, some "县级以上各级人民代表大会常务委员会", .none, "探索建立备案审查工作专家咨询机制，邀请专家学者、实务工作者、法律工作者等参与备案审查，委托高等学校、科研机构、行业协会等对有关规范性文件进行研究，为备案审查工作提供参考意见和建议"⟩
theorem rule_947ea75fd192_39 (e : Evidence) :
    review check_947ea75fd192_39 e = .allowed ↔ established check_947ea75fd192_39 e :=
  established_iff check_947ea75fd192_39 e
example : tests check_947ea75fd192_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第七条（节选）　省人民政府技术监督部门可以根据市场发展情况，会同有关部门制订并组织实施推广使用商品条码的计划。
许可条件与依据
-/
def check_a64179e8574b_7 : Rule := ⟨.may, none, some "省人民政府技术监督部门", .basis "根据市场发展情况", "会同有关部门制订并组织实施推广使用商品条码的计划"⟩
theorem rule_a64179e8574b_7 (e : Evidence) :
    review check_a64179e8574b_7 e = .allowed ↔ established check_a64179e8574b_7 e :=
  established_iff check_a64179e8574b_7 e
example : tests check_a64179e8574b_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十六条（节选）　县级以上人民政府技术监督部门可以查验印制、使用商品条码单位和个人的有关证书，并对商品条码质量实施监督检查。
许可条件与完整事项
-/
def check_a64179e8574b_26 : Rule := ⟨.may, none, some "县级以上人民政府技术监督部门", .none, "查验印制、使用商品条码单位和个人的有关证书，并对商品条码质量实施监督检查"⟩
theorem rule_a64179e8574b_26 (e : Evidence) :
    review check_a64179e8574b_26 e = .allowed ↔ established check_a64179e8574b_26 e :=
  established_iff check_a64179e8574b_26 e
example : tests check_a64179e8574b_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第五条（节选）　省人大常委会在举行会议时，可以邀请对议案、议题较为熟悉的代表列席会议，听取代表的意见。
许可条件与完整事项
-/
def check_595d2e57a812_5 : Rule := ⟨.may, some "省人大常委会在举行会议时", none, .none, "邀请对议案、议题较为熟悉的代表列席会议，听取代表的意见"⟩
theorem rule_595d2e57a812_5 (e : Evidence) :
    review check_595d2e57a812_5 e = .allowed ↔ established check_595d2e57a812_5 e :=
  established_iff check_595d2e57a812_5 e
example : tests check_595d2e57a812_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十三条（节选）　省人大常委会组成人员可以按照分工，重点联系与本人工作性质相近的省人大代表２至３名。
许可条件与完整事项
-/
def check_595d2e57a812_13 : Rule := ⟨.may, none, some "省人大常委会组成人员", .none, "按照分工，重点联系与本人工作性质相近的省人大代表２至３名"⟩
theorem rule_595d2e57a812_13 (e : Evidence) :
    review check_595d2e57a812_13 e = .allowed ↔ established check_595d2e57a812_13 e :=
  established_iff check_595d2e57a812_13 e
example : tests check_595d2e57a812_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十五条（节选）　省人大常委会驻会的组成人员可以根据分工，安排一定时间处理代表的重要来信，接待代表来访。
许可条件与完整事项
-/
def check_595d2e57a812_15 : Rule := ⟨.may, none, some "省人大常委会驻会的组成人员", .none, "根据分工，安排一定时间处理代表的重要来信，接待代表来访"⟩
theorem rule_595d2e57a812_15 (e : Evidence) :
    review check_595d2e57a812_15 e = .allowed ↔ established check_595d2e57a812_15 e :=
  established_iff check_595d2e57a812_15 e
example : tests check_595d2e57a812_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十四条（节选）　设区的市人大常委会、地区人大工作委员会和县级人大常委会负责人列席省人大常委会会议前，可以围绕将要审议的议案，征求当地的有关省人大代表的意见。
许可条件与完整事项
-/
def check_595d2e57a812_24 : Rule := ⟨.may, some "设区的市人大常委会、地区人大工作委员会和县级人大常委会负责人列席省人大常委会会议前", none, .none, "围绕将要审议的议案，征求当地的有关省人大代表的意见"⟩
theorem rule_595d2e57a812_24 (e : Evidence) :
    review check_595d2e57a812_24 e = .allowed ↔ established check_595d2e57a812_24 e :=
  established_iff check_595d2e57a812_24 e
example : tests check_595d2e57a812_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十二条（节选）　省人民政府、省高级人民法院、省人民检察院可以结合工作实际，制定联系省人大代表的具体工作规划。
许可条件与依据
-/
def check_595d2e57a812_32 : Rule := ⟨.may, none, some "省人民政府、省高级人民法院、省人民检察院", .basis "结合工作实际", "制定联系省人大代表的具体工作规划"⟩
theorem rule_595d2e57a812_32 (e : Evidence) :
    review check_595d2e57a812_32 e = .allowed ↔ established check_595d2e57a812_32 e :=
  established_iff check_595d2e57a812_32 e
example : tests check_595d2e57a812_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第六条（节选）　省人民代表大会常务委员会可以通过听取和审议政府专项工作报告、执法检查、规范性文件备案审查、询问、专题询问、质询、特定问题调查、专题调查研究和满意度测评等方式，加强计划审查监督。
许可条件与方式
-/
def check_d0deee9a156b_6 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", .method "通过听取和审议政府专项工作报告、执法检查、规范性文件备案审查、询问、专题询问、质询、特定问题调查、专题调查研究和满意度测评等方式", "加强计划审查监督"⟩
theorem rule_d0deee9a156b_6 (e : Evidence) :
    review check_d0deee9a156b_6 e = .allowed ↔ established check_d0deee9a156b_6 e :=
  established_iff check_d0deee9a156b_6 e
example : tests check_d0deee9a156b_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十三条（节选）　设区的市级以上人民政府可以根据全国土壤污染状况普查情况，结合本行政区域实际情况，组织开展土壤污染状况详查，查明土壤污染的分布、数量、面积及其污染程度。
许可条件与依据
-/
def check_81c1a6dd6b79_13 : Rule := ⟨.may, none, some "设区的市级以上人民政府", .basis "根据全国土壤污染状况普查情况", "结合本行政区域实际情况，组织开展土壤污染状况详查，查明土壤污染的分布、数量、面积及其污染程度"⟩
theorem rule_81c1a6dd6b79_13 (e : Evidence) :
    review check_81c1a6dd6b79_13 e = .allowed ↔ established check_81c1a6dd6b79_13 e :=
  established_iff check_81c1a6dd6b79_13 e
example : tests check_81c1a6dd6b79_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八条（节选）　自治县人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报省人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_acb76ce5812d_8 : Rule := ⟨.right, none, some "自治县人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例，报省人民代表大会常务委员会批准后生效"⟩
theorem rule_acb76ce5812d_8 (e : Evidence) :
    review check_acb76ce5812d_8 e = .entitled ↔ established check_acb76ce5812d_8 e :=
  established_iff check_acb76ce5812d_8 e
example : tests check_acb76ce5812d_8 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_acb76ce5812d_26 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_acb76ce5812d_26 (e : Evidence) :
    review check_acb76ce5812d_26 e = .allowed ↔ established check_acb76ce5812d_26 e :=
  established_iff check_acb76ce5812d_26 e
example : tests check_acb76ce5812d_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见，回答问题。
许可条件与完整事项
-/
def check_acb76ce5812d_37 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见，回答问题"⟩
theorem rule_acb76ce5812d_37 (e : Evidence) :
    review check_acb76ce5812d_37 e = .allowed ↔ established check_acb76ce5812d_37 e :=
  established_iff check_acb76ce5812d_37 e
example : tests check_acb76ce5812d_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十一条（节选）　省人民代表大会及其常务委员会可以根据区域协同发展的需要，与北京市、天津市及周边省、自治区人民代表大会及其常务委员会开展协同立法，推进解决改革发展中的共性问题、关联问题。
许可条件与依据
-/
def check_acb76ce5812d_71 : Rule := ⟨.may, none, some "省人民代表大会及其常务委员会", .basis "根据区域协同发展的需要", "与北京市、天津市及周边省、自治区人民代表大会及其常务委员会开展协同立法，推进解决改革发展中的共性问题、关联问题"⟩
theorem rule_acb76ce5812d_71 (e : Evidence) :
    review check_acb76ce5812d_71 e = .allowed ↔ established check_acb76ce5812d_71 e :=
  established_iff check_acb76ce5812d_71 e
example : tests check_acb76ce5812d_71 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十三条（节选）　探矿权人在勘查许可证有效期内探明可供开采的矿体后，可以按照国家有关规定，申请保留探矿权。
许可条件与依据
-/
def check_edd9a7f1d50c_23 : Rule := ⟨.may, some "探矿权人在勘查许可证有效期内探明可供开采的矿体后", none, .basis "按照国家有关规定", "申请保留探矿权"⟩
theorem rule_edd9a7f1d50c_23 (e : Evidence) :
    review check_edd9a7f1d50c_23 e = .allowed ↔ established check_edd9a7f1d50c_23 e :=
  established_iff check_edd9a7f1d50c_23 e
example : tests check_edd9a7f1d50c_23 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十四条（节选）　探矿权经省以上人民政府地质矿产主管部门批准，可以依法转让。
许可条件与完整事项
-/
def check_edd9a7f1d50c_34 : Rule := ⟨.may, some "探矿权经省以上人民政府地质矿产主管部门批准", none, .none, "依法转让"⟩
theorem rule_edd9a7f1d50c_34 (e : Evidence) :
    review check_edd9a7f1d50c_34 e = .allowed ↔ established check_edd9a7f1d50c_34 e :=
  established_iff check_edd9a7f1d50c_34 e
example : tests check_edd9a7f1d50c_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处可以在居住区设立生活垃圾分类投放指导员。
许可条件与完整事项
-/
def check_8b9a2175b1ed_51 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "在居住区设立生活垃圾分类投放指导员"⟩
theorem rule_8b9a2175b1ed_51 (e : Evidence) :
    review check_8b9a2175b1ed_51 e = .allowed ↔ established check_8b9a2175b1ed_51 e :=
  established_iff check_8b9a2175b1ed_51 e
example : tests check_8b9a2175b1ed_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十二条（节选）　省人民政府城乡规划主管部门可以根据京津冀协同发展的要求、实施省域城镇体系规划的需要，组织编制跨设区的市、省直管县（市）行政区域的城镇体系规划，报省人民政府审批。
许可条件与依据
-/
def check_0713ee63705a_12 : Rule := ⟨.may, none, some "省人民政府城乡规划主管部门", .basis "根据京津冀协同发展的要求、实施省域城镇体系规划的需要", "组织编制跨设区的市、省直管县（市）行政区域的城镇体系规划，报省人民政府审批"⟩
theorem rule_0713ee63705a_12 (e : Evidence) :
    review check_0713ee63705a_12 e = .allowed ↔ established check_0713ee63705a_12 e :=
  established_iff check_0713ee63705a_12 e
example : tests check_0713ee63705a_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十六条（节选）　行业协会、商会、民办非企业单位、民商事仲裁机构和其他社会组织可以依法设立行业性、专业性调解组织，依法提供行业性、专业性调解服务。
许可条件与完整事项
-/
def check_e8c1c5396bf2_26 : Rule := ⟨.may, none, some "行业协会、商会、民办非企业单位、民商事仲裁机构和其他社会组织", .none, "依法设立行业性、专业性调解组织，依法提供行业性、专业性调解服务"⟩
theorem rule_e8c1c5396bf2_26 (e : Evidence) :
    review check_e8c1c5396bf2_26 e = .allowed ↔ established check_e8c1c5396bf2_26 e :=
  established_iff check_e8c1c5396bf2_26 e
example : tests check_e8c1c5396bf2_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第十一条（节选）　省人民政府可以对国家大气环境质量标准和污染物排放标准中未作规定的，制定本省地方标准；
许可条件与完整事项
-/
def check_72943cdb3206_11 : Rule := ⟨.may, none, some "省人民政府", .none, "对国家大气环境质量标准和污染物排放标准中未作规定的，制定本省地方标准"⟩
theorem rule_72943cdb3206_11 (e : Evidence) :
    review check_72943cdb3206_11 e = .allowed ↔ established check_72943cdb3206_11 e :=
  established_iff check_72943cdb3206_11 e
example : tests check_72943cdb3206_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第六十二条（节选）　县级以上人民政府应急管理部门可以按照规定聘用应急管理综合行政执法技术检查员，为执法工作提供专业技术支撑；
许可条件与完整事项
-/
def check_16c5d607e5bb_62 : Rule := ⟨.may, none, some "县级以上人民政府应急管理部门", .none, "按照规定聘用应急管理综合行政执法技术检查员，为执法工作提供专业技术支撑"⟩
theorem rule_16c5d607e5bb_62 (e : Evidence) :
    review check_16c5d607e5bb_62 e = .allowed ↔ established check_16c5d607e5bb_62 e :=
  established_iff check_16c5d607e5bb_62 e
example : tests check_16c5d607e5bb_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二十二条（节选）　县级以上人民政府可以根据需要，为有预防未成年人犯罪法规定的严重不良行为的适龄少年设置专门学校，针对其严重不良行为产生的原因和心理特点开展法制教育和矫治工作，并实施义务教育。
许可条件与完整事项
-/
def check_f9114d1f9da8_22 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据需要，为有预防未成年人犯罪法规定的严重不良行为的适龄少年设置专门学校，针对其严重不良行为产生的原因和心理特点开展法制教育和矫治工作，并实施义务教育"⟩
theorem rule_f9114d1f9da8_22 (e : Evidence) :
    review check_f9114d1f9da8_22 e = .allowed ↔ established check_f9114d1f9da8_22 e :=
  established_iff check_f9114d1f9da8_22 e
example : tests check_f9114d1f9da8_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二十一条（节选）　县级以上人民政府可以根据需要，确定防空警报试鸣日，依法组织试鸣。
许可条件与完整事项
-/
def check_028a31227bda_21 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据需要，确定防空警报试鸣日，依法组织试鸣"⟩
theorem rule_028a31227bda_21 (e : Evidence) :
    review check_028a31227bda_21 e = .allowed ↔ established check_028a31227bda_21 e :=
  established_iff check_028a31227bda_21 e
example : tests check_028a31227bda_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十三条（节选）　提出议案的代表可以应邀列席专门委员会审议议案的会议，并发表意见。
许可条件与完整事项
-/
def check_ba99343dfed8_13 : Rule := ⟨.may, none, some "提出议案的代表", .none, "应邀列席专门委员会审议议案的会议，并发表意见"⟩
theorem rule_ba99343dfed8_13 (e : Evidence) :
    review check_ba99343dfed8_13 e = .allowed ↔ established check_ba99343dfed8_13 e :=
  established_iff check_ba99343dfed8_13 e
example : tests check_ba99343dfed8_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第八条（节选）　主任会议可以根据实际情况，对未列入听取和审议专项工作报告年度计划的新增项目，决定是否列入常务委员会会议议程。
许可条件与依据
-/
def check_8d5e0ad5b425_8 : Rule := ⟨.may, none, some "主任会议", .basis "根据实际情况", "对未列入听取和审议专项工作报告年度计划的新增项目，决定是否列入常务委员会会议议程"⟩
theorem rule_8d5e0ad5b425_8 (e : Evidence) :
    review check_8d5e0ad5b425_8 e = .allowed ↔ established check_8d5e0ad5b425_8 e :=
  established_iff check_8d5e0ad5b425_8 e
example : tests check_8d5e0ad5b425_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十一条（节选）　省人民代表大会常务委员会根据需要，可以委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查。
许可条件与完整事项
-/
def check_8d5e0ad5b425_41 : Rule := ⟨.may, some "省人民代表大会常务委员会根据需要", none, .none, "委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查"⟩
theorem rule_8d5e0ad5b425_41 (e : Evidence) :
    review check_8d5e0ad5b425_41 e = .allowed ↔ established check_8d5e0ad5b425_41 e :=
  established_iff check_8d5e0ad5b425_41 e
example : tests check_8d5e0ad5b425_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第六十五条（节选）　常务委员会可以通过听取和审议专项工作报告、组织执法检查等形式，对本行政区域内依法行使行政管理职能的垂直管理部门遵守和执行法律、法规的情况依法实施监督，垂直管理部门应依法接受常务委员会监督，保证法律法规在本行政区域内的遵守和执行。
许可条件与方式
-/
def check_8d5e0ad5b425_65 : Rule := ⟨.may, none, some "常务委员会", .method "通过听取和审议专项工作报告、组织执法检查等形式", "对本行政区域内依法行使行政管理职能的垂直管理部门遵守和执行法律、法规的情况依法实施监督，垂直管理部门应依法接受常务委员会监督，保证法律法规在本行政区域内的遵守和执行"⟩
theorem rule_8d5e0ad5b425_65 (e : Evidence) :
    review check_8d5e0ad5b425_65 e = .allowed ↔ established check_8d5e0ad5b425_65 e :=
  established_iff check_8d5e0ad5b425_65 e
example : tests check_8d5e0ad5b425_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十三条（节选）　工会可以建立劳动法律监督组织，聘任劳动法律监督员，对用人单位遵守劳动法律、法规的情况进行群众监督。
许可条件与完整事项
-/
def check_a3679e52960b_23 : Rule := ⟨.may, none, some "工会", .none, "建立劳动法律监督组织，聘任劳动法律监督员，对用人单位遵守劳动法律、法规的情况进行群众监督"⟩
theorem rule_a3679e52960b_23 (e : Evidence) :
    review check_a3679e52960b_23 e = .allowed ↔ established check_a3679e52960b_23 e :=
  established_iff check_a3679e52960b_23 e
example : tests check_a3679e52960b_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十一条（节选）　文物收藏单位以外的公民、法人和其他组织可以收藏通过依法继承、赠与、购买、交换、转让以及其他合法方式取得的文物；
许可条件与完整事项
-/
def check_b2b559d2d279_41 : Rule := ⟨.may, none, some "文物收藏单位以外的公民、法人和其他组织", .none, "收藏通过依法继承、赠与、购买、交换、转让以及其他合法方式取得的文物"⟩
theorem rule_b2b559d2d279_41 (e : Evidence) :
    review check_b2b559d2d279_41 e = .allowed ↔ established check_b2b559d2d279_41 e :=
  established_iff check_b2b559d2d279_41 e
example : tests check_b2b559d2d279_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十四条（节选）　县级以上地方人民政府可以根据城市中心区域的道路交通情况，对进入城市中心区域的大型货车、摩托车、人力三轮车和机动三轮车进行限制，限制内容经过听证后决定并公布。
许可条件与依据
-/
def check_50416c5d08e1_24 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "根据城市中心区域的道路交通情况", "对进入城市中心区域的大型货车、摩托车、人力三轮车和机动三轮车进行限制，限制内容经过听证后决定并公布"⟩
theorem rule_50416c5d08e1_24 (e : Evidence) :
    review check_50416c5d08e1_24 e = .allowed ↔ established check_50416c5d08e1_24 e :=
  established_iff check_50416c5d08e1_24 e
example : tests check_50416c5d08e1_24 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十条（节选）　各级人民政府及有关部门可以通过购买服务的方式，支持和引导符合条件的社会组织参与矛盾纠纷化解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等平安建设工作。
许可条件与方式
-/
def check_64f30e7d3c81_50 : Rule := ⟨.may, none, some "各级人民政府及有关部门", .method "通过购买服务的方式", "支持和引导符合条件的社会组织参与矛盾纠纷化解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等平安建设工作"⟩
theorem rule_64f30e7d3c81_50 (e : Evidence) :
    review check_64f30e7d3c81_50 e = .allowed ↔ established check_64f30e7d3c81_50 e :=
  established_iff check_64f30e7d3c81_50 e
example : tests check_64f30e7d3c81_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三条（节选）　省、设区市和县（市）人民政府建设行政主管部门可以委托其所属的具有管理公共事务职能的事业组织，对建筑活动实施具体的监督管理。
许可条件与完整事项
-/
def check_71241f330ea1_3 : Rule := ⟨.may, none, some "省、设区市和县（市）人民政府建设行政主管部门", .none, "委托其所属的具有管理公共事务职能的事业组织，对建筑活动实施具体的监督管理"⟩
theorem rule_71241f330ea1_3 (e : Evidence) :
    review check_71241f330ea1_3 e = .allowed ↔ established check_71241f330ea1_3 e :=
  established_iff check_71241f330ea1_3 e
example : tests check_71241f330ea1_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十八条（节选）　县级以上人民政府可以采取购买人身意外伤害保险等措施，为应征公民提供相应的权益保障。
许可条件与方式
-/
def check_e6db9c955604_38 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取购买人身意外伤害保险等措施", "为应征公民提供相应的权益保障"⟩
theorem rule_e6db9c955604_38 (e : Evidence) :
    review check_e6db9c955604_38 e = .allowed ↔ established check_e6db9c955604_38 e :=
  established_iff check_e6db9c955604_38 e
example : tests check_e6db9c955604_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十二条（节选）　志愿服务组织可以根据自身条件和实际需要，为志愿者办理相应的保险。
许可条件与依据
-/
def check_7e0768fe959d_22 : Rule := ⟨.may, none, some "志愿服务组织", .basis "根据自身条件和实际需要", "为志愿者办理相应的保险"⟩
theorem rule_7e0768fe959d_22 (e : Evidence) :
    review check_7e0768fe959d_22 e = .allowed ↔ established check_7e0768fe959d_22 e :=
  established_iff check_7e0768fe959d_22 e
example : tests check_7e0768fe959d_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十八条（节选）　选票部分无法辨认的，可以辨认的部分有效，无法辨认的部分无效。
许可条件与完整事项
-/
def check_861609c9625e_28 : Rule := ⟨.may, some "选票部分无法辨认的", none, .none, "辨认的部分有效，无法辨认的部分无效"⟩
theorem rule_861609c9625e_28 (e : Evidence) :
    review check_861609c9625e_28 e = .allowed ↔ established check_861609c9625e_28 e :=
  established_iff check_861609c9625e_28 e
example : tests check_861609c9625e_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十八条（节选）　县级以上档案主管部门可以按照规定依托国家档案馆，对属于国家所有的档案中具有永久保存价值的档案分类别汇集有关目录数据。
许可条件与完整事项
-/
def check_eba6ccc7c2d7_28 : Rule := ⟨.may, none, some "县级以上档案主管部门", .none, "按照规定依托国家档案馆，对属于国家所有的档案中具有永久保存价值的档案分类别汇集有关目录数据"⟩
theorem rule_eba6ccc7c2d7_28 (e : Evidence) :
    review check_eba6ccc7c2d7_28 e = .allowed ↔ established check_eba6ccc7c2d7_28 e :=
  established_iff check_eba6ccc7c2d7_28 e
example : tests check_eba6ccc7c2d7_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十条（节选）　省、设区的市人民政府生态环境主管部门可以约谈向水体违法排放水污染物的企业事业单位主要负责人和其他生产经营者，责令其制定整治方案，并向社会公开约谈情况、整改措施及结果。
许可条件与完整事项
-/
def check_2fc163dd2369_60 : Rule := ⟨.may, none, some "省、设区的市人民政府生态环境主管部门", .none, "约谈向水体违法排放水污染物的企业事业单位主要负责人和其他生产经营者，责令其制定整治方案，并向社会公开约谈情况、整改措施及结果"⟩
theorem rule_2fc163dd2369_60 (e : Evidence) :
    review check_2fc163dd2369_60 e = .allowed ↔ established check_2fc163dd2369_60 e :=
  established_iff check_2fc163dd2369_60 e
example : tests check_2fc163dd2369_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三十六条（节选）　根据本行政区域水环境质量状况和水污染防治工作的需要，可以对国家重点水污染物之外的其他水污染物排放实行总量控制。
许可条件与完整事项
-/
def check_6f3c9167d9fc_36 : Rule := ⟨.may, some "根据本行政区域水环境质量状况和水污染防治工作的需要", none, .none, "对国家重点水污染物之外的其他水污染物排放实行总量控制"⟩
theorem rule_6f3c9167d9fc_36 (e : Evidence) :
    review check_6f3c9167d9fc_36 e = .allowed ↔ established check_6f3c9167d9fc_36 e :=
  established_iff check_6f3c9167d9fc_36 e
example : tests check_6f3c9167d9fc_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第二十七条（节选）　提出机关对价格认定结论有异议的，可以在收到价格认定结论书之日起六十日内，向上一级人民政府价格主管部门提出复核申请。
许可条件与完整事项
-/
def check_a2ba1dbb9968_27 : Rule := ⟨.may, some "提出机关对价格认定结论有异议的", none, .none, "在收到价格认定结论书之日起六十日内，向上一级人民政府价格主管部门提出复核申请"⟩
theorem rule_a2ba1dbb9968_27 (e : Evidence) :
    review check_a2ba1dbb9968_27 e = .allowed ↔ established check_a2ba1dbb9968_27 e :=
  established_iff check_a2ba1dbb9968_27 e
example : tests check_a2ba1dbb9968_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十条（节选）　县级以上人民政府林业草原主管部门可以根据实际需要，会同有关部门依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施。
许可条件与依据
-/
def check_a1e3bca57542_10 : Rule := ⟨.may, none, some "县级以上人民政府林业草原主管部门", .basis "根据实际需要", "会同有关部门依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施"⟩
theorem rule_a1e3bca57542_10 (e : Evidence) :
    review check_a1e3bca57542_10 e = .allowed ↔ established check_a1e3bca57542_10 e :=
  established_iff check_a1e3bca57542_10 e
example : tests check_a1e3bca57542_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十一条（节选）　县级以上人民政府可以依法设立知识产权基金，支持知识产权培育和创造。
许可条件与完整事项
-/
def check_e6bc2931737d_21 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "依法设立知识产权基金，支持知识产权培育和创造"⟩
theorem rule_e6bc2931737d_21 (e : Evidence) :
    review check_e6bc2931737d_21 e = .allowed ↔ established check_e6bc2931737d_21 e :=
  established_iff check_e6bc2931737d_21 e
example : tests check_e6bc2931737d_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第八条（节选）　各级国家机关可以与企业事业单位等开展信息合作，建立公共信用信息和市场信用信息的互通、共享机制，实现公共信用信息和市场信用信息的共同应用。
许可条件与完整事项
-/
def check_c80fa973b298_8 : Rule := ⟨.may, none, some "各级国家机关", .none, "与企业事业单位等开展信息合作，建立公共信用信息和市场信用信息的互通、共享机制，实现公共信用信息和市场信用信息的共同应用"⟩
theorem rule_c80fa973b298_8 (e : Evidence) :
    review check_c80fa973b298_8 e = .allowed ↔ established check_c80fa973b298_8 e :=
  established_iff check_c80fa973b298_8 e
example : tests check_c80fa973b298_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十九条（节选）　各级人民政府及其有关部门可以通过购买社会服务的方式，委托社会力量提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
许可条件与方式
-/
def check_4797477adf6c_49 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .method "通过购买社会服务的方式", "委托社会力量提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务"⟩
theorem rule_4797477adf6c_49 (e : Evidence) :
    review check_4797477adf6c_49 e = .allowed ↔ established check_4797477adf6c_49 e :=
  established_iff check_4797477adf6c_49 e
example : tests check_4797477adf6c_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十六条（节选）　担负科普工作的单位、团体和人员可以在国家规定范围内，按照社会主义市场经济规律兴办科技实体，开展多种形式的有偿服务，走自我发展的道路。
许可条件与完整事项
-/
def check_a84fe293e96d_26 : Rule := ⟨.may, none, some "担负科普工作的单位、团体和人员", .none, "在国家规定范围内，按照社会主义市场经济规律兴办科技实体，开展多种形式的有偿服务，走自我发展的道路"⟩
theorem rule_a84fe293e96d_26 (e : Evidence) :
    review check_a84fe293e96d_26 e = .allowed ↔ established check_a84fe293e96d_26 e :=
  established_iff check_a84fe293e96d_26 e
example : tests check_a84fe293e96d_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门可以通过购买的方式，将企业和其他组织开发的教育学习资源用于终身教育。
许可条件与方式
-/
def check_1b439d67e303_29 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .method "通过购买的方式", "将企业和其他组织开发的教育学习资源用于终身教育"⟩
theorem rule_1b439d67e303_29 (e : Evidence) :
    review check_1b439d67e303_29 e = .allowed ↔ established check_1b439d67e303_29 e :=
  established_iff check_1b439d67e303_29 e
example : tests check_1b439d67e303_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十条（节选）　县级以上人民政府统计机构和有关部门根据统计工作需要，可以委托依法成立的社会统计服务机构进行统计调查，搜集有关统计数据。
许可条件与完整事项
-/
def check_874a5b5acecb_20 : Rule := ⟨.may, some "县级以上人民政府统计机构和有关部门根据统计工作需要", none, .none, "委托依法成立的社会统计服务机构进行统计调查，搜集有关统计数据"⟩
theorem rule_874a5b5acecb_20 (e : Evidence) :
    review check_874a5b5acecb_20 e = .allowed ↔ established check_874a5b5acecb_20 e :=
  established_iff check_874a5b5acecb_20 e
example : tests check_874a5b5acecb_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二十条（节选）　行政机关可以从公民、法人和其他组织以及新闻媒体中，聘请社会监督员，对其实施行政许可的行为进行监督。
许可条件与完整事项
-/
def check_2575c7f92102_20 : Rule := ⟨.may, none, some "行政机关", .none, "从公民、法人和其他组织以及新闻媒体中，聘请社会监督员，对其实施行政许可的行为进行监督"⟩
theorem rule_2575c7f92102_20 (e : Evidence) :
    review check_2575c7f92102_20 e = .allowed ↔ established check_2575c7f92102_20 e :=
  established_iff check_2575c7f92102_20 e
example : tests check_2575c7f92102_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十七条（节选）　被邀请的退役军人参加重大庆典活动时，可以穿着退役时的制式服装，佩戴服现役期间和退役后荣获的勋章、奖章、纪念章等徽章。
许可条件与完整事项
-/
def check_9542cafb405c_57 : Rule := ⟨.may, some "被邀请的退役军人参加重大庆典活动时", none, .none, "穿着退役时的制式服装，佩戴服现役期间和退役后荣获的勋章、奖章、纪念章等徽章"⟩
theorem rule_9542cafb405c_57 (e : Evidence) :
    review check_9542cafb405c_57 e = .allowed ↔ established check_9542cafb405c_57 e :=
  established_iff check_9542cafb405c_57 e
example : tests check_9542cafb405c_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十二条（节选）　县级以上人民政府可以将本级非物质文化遗产代表性项目向上一级人民政府文化主管部门推荐，经认定后列入上一级非物质文化遗产代表性项目名录。
许可条件与完整事项
-/
def check_0930f9e5febf_12 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "将本级非物质文化遗产代表性项目向上一级人民政府文化主管部门推荐，经认定后列入上一级非物质文化遗产代表性项目名录"⟩
theorem rule_0930f9e5febf_12 (e : Evidence) :
    review check_0930f9e5febf_12 e = .allowed ↔ established check_0930f9e5febf_12 e :=
  established_iff check_0930f9e5febf_12 e
example : tests check_0930f9e5febf_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十一条（节选）　人大财政经济委员会开展初步审查时，有关专门委员会可以对本领域的部门预算初步方案、转移支付资金、重大政策资金安排与使用情况开展专项审查，提出专项审查意见。
许可条件与完整事项
-/
def check_7de628630cf4_21 : Rule := ⟨.may, some "人大财政经济委员会开展初步审查时", some "有关专门委员会", .none, "对本领域的部门预算初步方案、转移支付资金、重大政策资金安排与使用情况开展专项审查，提出专项审查意见"⟩
theorem rule_7de628630cf4_21 (e : Evidence) :
    review check_7de628630cf4_21 e = .allowed ↔ established check_7de628630cf4_21 e :=
  established_iff check_7de628630cf4_21 e
example : tests check_7de628630cf4_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十五条（节选）　县级以上人民代表大会常务委员会可以根据预算执行监督工作需要，就预算执行中重大财税改革和政策调整的贯彻实施、重点领域财政资金管理和使用、重大投资项目落实、财政体制变化、财政资金使用绩效等情况，听取和审议本级人民政府专项工作报告。
许可条件与依据
-/
def check_7de628630cf4_25 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .basis "根据预算执行监督工作需要", "就预算执行中重大财税改革和政策调整的贯彻实施、重点领域财政资金管理和使用、重大投资项目落实、财政体制变化、财政资金使用绩效等情况，听取和审议本级人民政府专项工作报告"⟩
theorem rule_7de628630cf4_25 (e : Evidence) :
    review check_7de628630cf4_25 e = .allowed ↔ established check_7de628630cf4_25 e :=
  established_iff check_7de628630cf4_25 e
example : tests check_7de628630cf4_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
