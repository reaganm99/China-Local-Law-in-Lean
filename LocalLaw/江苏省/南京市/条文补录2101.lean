import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十七条（节选）　年度计划草案和预算草案批准以前，市人民政府可以先按上一年同期的计划和预算支出数额预作安排；
许可条件与完整事项
-/
def check_553514854e2c_17 : Rule := ⟨.may, some "年度计划草案和预算草案批准以前", some "市人民政府", .none, "先按上一年同期的计划和预算支出数额预作安排"⟩
theorem rule_553514854e2c_17 (e : Evidence) :
    review check_553514854e2c_17 e = .allowed ↔ established check_553514854e2c_17 e :=
  established_iff check_553514854e2c_17 e
example : tests check_553514854e2c_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十一条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_7790d977aa8b_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_7790d977aa8b_11 (e : Evidence) :
    review check_7790d977aa8b_11 e = .allowed ↔ established check_7790d977aa8b_11 e :=
  established_iff check_7790d977aa8b_11 e
example : tests check_7790d977aa8b_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十一条（节选）　主席团可以召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_7790d977aa8b_21 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_7790d977aa8b_21 (e : Evidence) :
    review check_7790d977aa8b_21 e = .allowed ↔ established check_7790d977aa8b_21 e :=
  established_iff check_7790d977aa8b_21 e
example : tests check_7790d977aa8b_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十五条（节选）　市人民代表大会会议可以举行新闻发布会，根据需要设新闻发言人。
许可条件与完整事项
-/
def check_7790d977aa8b_25 : Rule := ⟨.may, none, some "市人民代表大会会议", .none, "举行新闻发布会，根据需要设新闻发言人"⟩
theorem rule_7790d977aa8b_25 (e : Evidence) :
    review check_7790d977aa8b_25 e = .allowed ↔ established check_7790d977aa8b_25 e :=
  established_iff check_7790d977aa8b_25 e
example : tests check_7790d977aa8b_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第四十条（节选）　任何单位和个人有权对违法养犬行为进行批评、劝阻，并举报、投诉。
行使条件与完整事项
-/
def check_7856588b0f28_40 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对违法养犬行为进行批评、劝阻，并举报、投诉"⟩
theorem rule_7856588b0f28_40 (e : Evidence) :
    review check_7856588b0f28_40 e = .entitled ↔ established check_7856588b0f28_40 e :=
  established_iff check_7856588b0f28_40 e
example : tests check_7856588b0f28_40 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十五条（节选）　专门委员会、常务委员会工作机构可以根据需要，对立法项目建议及其主要制度的必要性、可行性、出台时机以及实施的社会效果等进行立法前评估。
许可条件与完整事项
-/
def check_6e31a4b6b7a9_15 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", .none, "根据需要，对立法项目建议及其主要制度的必要性、可行性、出台时机以及实施的社会效果等进行立法前评估"⟩
theorem rule_6e31a4b6b7a9_15 (e : Evidence) :
    review check_6e31a4b6b7a9_15 e = .allowed ↔ established check_6e31a4b6b7a9_15 e :=
  established_iff check_6e31a4b6b7a9_15 e
example : tests check_6e31a4b6b7a9_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_6e31a4b6b7a9_25 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_6e31a4b6b7a9_25 (e : Evidence) :
    review check_6e31a4b6b7a9_25 e = .allowed ↔ established check_6e31a4b6b7a9_25 e :=
  established_iff check_6e31a4b6b7a9_25 e
example : tests check_6e31a4b6b7a9_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十四条（节选）　政府及其城市管理相关部门可以通过购买服务等方式，将社区服务、市政养护、环卫作业等转移给企业、事业单位、社会组织，推进政府公共服务社会化和市场化。
许可条件与方式
-/
def check_d8a6dd6de064_14 : Rule := ⟨.may, none, some "政府及其城市管理相关部门", .method "通过购买服务等方式", "将社区服务、市政养护、环卫作业等转移给企业、事业单位、社会组织，推进政府公共服务社会化和市场化"⟩
theorem rule_d8a6dd6de064_14 (e : Evidence) :
    review check_d8a6dd6de064_14 e = .allowed ↔ established check_d8a6dd6de064_14 e :=
  established_iff check_d8a6dd6de064_14 e
example : tests check_d8a6dd6de064_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十三条（节选）　市人民政府根据本市大气环境质量改善目标和经济社会发展需要，可以拟定严于国家大气污染物排放标准的地方标准，按照规定程序报批后向社会公布。
许可条件与完整事项
-/
def check_7be9f2a3a457_13 : Rule := ⟨.may, some "市人民政府根据本市大气环境质量改善目标和经济社会发展需要", none, .none, "拟定严于国家大气污染物排放标准的地方标准，按照规定程序报批后向社会公布"⟩
theorem rule_7be9f2a3a457_13 (e : Evidence) :
    review check_7be9f2a3a457_13 e = .allowed ↔ established check_7be9f2a3a457_13 e :=
  established_iff check_7be9f2a3a457_13 e
example : tests check_7be9f2a3a457_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十二条（节选）　企业、行业协会、工会可以对灵活就业和新就业形态女性劳动者的特殊权益和相关待遇开展集体协商，依法合理确定假期时间和工资、社会保险、健康体检等待遇标准。
许可条件与完整事项
-/
def check_b4f23f7b5c93_32 : Rule := ⟨.may, none, some "企业、行业协会、工会", .none, "对灵活就业和新就业形态女性劳动者的特殊权益和相关待遇开展集体协商，依法合理确定假期时间和工资、社会保险、健康体检等待遇标准"⟩
theorem rule_b4f23f7b5c93_32 (e : Evidence) :
    review check_b4f23f7b5c93_32 e = .allowed ↔ established check_b4f23f7b5c93_32 e :=
  established_iff check_b4f23f7b5c93_32 e
example : tests check_b4f23f7b5c93_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五十三条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障等行政主管部门可以联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_b4f23f7b5c93_53 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障等行政主管部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_b4f23f7b5c93_53 (e : Evidence) :
    review check_b4f23f7b5c93_53 e = .allowed ↔ established check_b4f23f7b5c93_53 e :=
  established_iff check_b4f23f7b5c93_53 e
example : tests check_b4f23f7b5c93_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第十七条（节选）　消费者有权在家政服务内容需要的范围内了解家政服务机构、家政服务人员的有关信息，查验身份信息、技能证明、体检结论等材料；
行使条件与完整事项
-/
def check_592ed8f3fb06_17 : Rule := ⟨.right, none, some "消费者", .none, "在家政服务内容需要的范围内了解家政服务机构、家政服务人员的有关信息，查验身份信息、技能证明、体检结论等材料"⟩
theorem rule_592ed8f3fb06_17 (e : Evidence) :
    review check_592ed8f3fb06_17 e = .entitled ↔ established check_592ed8f3fb06_17 e :=
  established_iff check_592ed8f3fb06_17 e
example : tests check_592ed8f3fb06_17 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十三条（节选）　实施危险房屋应急抢险工程的，建设单位可以先行组织施工，同时向有关部门书面报告，并在其确定的期限内补办手续。
许可条件与完整事项
-/
def check_6d2f56e34b06_33 : Rule := ⟨.may, some "实施危险房屋应急抢险工程的", some "建设单位", .none, "先行组织施工，同时向有关部门书面报告，并在其确定的期限内补办手续"⟩
theorem rule_6d2f56e34b06_33 (e : Evidence) :
    review check_6d2f56e34b06_33 e = .allowed ↔ established check_6d2f56e34b06_33 e :=
  established_iff check_6d2f56e34b06_33 e
example : tests check_6d2f56e34b06_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第十八条（节选）　建设单位可以在招标文件中载明预留适当比例的工程价款，在竣工决算审计后结算。
许可条件与完整事项
-/
def check_b57331b048d5_18 : Rule := ⟨.may, none, some "建设单位", .none, "在招标文件中载明预留适当比例的工程价款，在竣工决算审计后结算"⟩
theorem rule_b57331b048d5_18 (e : Evidence) :
    review check_b57331b048d5_18 e = .allowed ↔ established check_b57331b048d5_18 e :=
  established_iff check_b57331b048d5_18 e
example : tests check_b57331b048d5_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十三条（节选）　在森林防火期内出现高温、干旱、大风等高火险天气时，市、县（区）人民政府可以发布森林防火戒严令，划定戒严区，规定戒严期。
许可条件与完整事项
-/
def check_70f6535ed6b5_13 : Rule := ⟨.may, some "在森林防火期内出现高温、干旱、大风等高火险天气时", some "市、县（区）人民政府", .none, "发布森林防火戒严令，划定戒严区，规定戒严期"⟩
theorem rule_70f6535ed6b5_13 (e : Evidence) :
    review check_70f6535ed6b5_13 e = .allowed ↔ established check_70f6535ed6b5_13 e :=
  established_iff check_70f6535ed6b5_13 e
example : tests check_70f6535ed6b5_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第六条（节选）　市人民政府根据本市水环境保护目标和经济社会发展需要，可以拟定严于国家水污染物排放标准的地方标准，按照规定程序报批后向社会公布。
许可条件与完整事项
-/
def check_ef787242ea2c_6 : Rule := ⟨.may, some "市人民政府根据本市水环境保护目标和经济社会发展需要", none, .none, "拟定严于国家水污染物排放标准的地方标准，按照规定程序报批后向社会公布"⟩
theorem rule_ef787242ea2c_6 (e : Evidence) :
    review check_ef787242ea2c_6 e = .allowed ↔ established check_ef787242ea2c_6 e :=
  established_iff check_ef787242ea2c_6 e
example : tests check_ef787242ea2c_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构可以依法申请设立自然保护区、自然公园，对湿地进行保护。
许可条件与完整事项
-/
def check_917950f65257_24 : Rule := ⟨.may, none, some "市、区人民政府和江北新区管理机构", .none, "依法申请设立自然保护区、自然公园，对湿地进行保护"⟩
theorem rule_917950f65257_24 (e : Evidence) :
    review check_917950f65257_24 e = .allowed ↔ established check_917950f65257_24 e :=
  established_iff check_917950f65257_24 e
example : tests check_917950f65257_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十一条（节选）　市公共信用信息管理机构、公共信用信息提供单位可以依法依约与市场主体开展社会信用信息合作，建立公共信用信息和市场信用信息的互通机制。
许可条件与完整事项
-/
def check_515e0fb155dc_31 : Rule := ⟨.may, none, some "市公共信用信息管理机构、公共信用信息提供单位", .none, "依法依约与市场主体开展社会信用信息合作，建立公共信用信息和市场信用信息的互通机制"⟩
theorem rule_515e0fb155dc_31 (e : Evidence) :
    review check_515e0fb155dc_31 e = .allowed ↔ established check_515e0fb155dc_31 e :=
  established_iff check_515e0fb155dc_31 e
example : tests check_515e0fb155dc_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十条（节选）　相关部门可以根据需要成立行政调解委员会，并配置行政调解室、接待室。
许可条件与完整事项
-/
def check_5567adcc145b_20 : Rule := ⟨.may, none, some "相关部门", .none, "根据需要成立行政调解委员会，并配置行政调解室、接待室"⟩
theorem rule_5567adcc145b_20 (e : Evidence) :
    review check_5567adcc145b_20 e = .allowed ↔ established check_5567adcc145b_20 e :=
  established_iff check_5567adcc145b_20 e
example : tests check_5567adcc145b_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十四条（节选）　台湾同胞投资企业可以依法在境内、外招收员工，并签订劳动合同。
许可条件与完整事项
-/
def check_d2c817345546_14 : Rule := ⟨.may, none, some "台湾同胞投资企业", .none, "依法在境内、外招收员工，并签订劳动合同"⟩
theorem rule_d2c817345546_14 (e : Evidence) :
    review check_d2c817345546_14 e = .allowed ↔ established check_d2c817345546_14 e :=
  established_iff check_d2c817345546_14 e
example : tests check_d2c817345546_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
