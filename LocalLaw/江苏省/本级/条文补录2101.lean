import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十八条（节选）　符合条件的台湾地区居民可以担任人民陪审员、人民监督员、人民调解员，参与办理涉台案件、处理涉台纠纷。
许可条件与完整事项
-/
def check_7fc69fc23cde_48 : Rule := ⟨.may, none, some "符合条件的台湾地区居民", .none, "担任人民陪审员、人民监督员、人民调解员，参与办理涉台案件、处理涉台纠纷"⟩
theorem rule_7fc69fc23cde_48 (e : Evidence) :
    review check_7fc69fc23cde_48 e = .allowed ↔ established check_7fc69fc23cde_48 e :=
  established_iff check_7fc69fc23cde_48 e
example : tests check_7fc69fc23cde_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第十九条（节选）　县级以上地方人民政府可以根据应对灾害性天气、保障大型活动等需要，组织有关部门、单位人员集中进驻12345热线现场，协同办理、联动处置，及时回应企业和群众诉求。
许可条件与依据
-/
def check_aa13687ab1fb_19 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "根据应对灾害性天气、保障大型活动等需要", "组织有关部门、单位人员集中进驻12345热线现场，协同办理、联动处置，及时回应企业和群众诉求"⟩
theorem rule_aa13687ab1fb_19 (e : Evidence) :
    review check_aa13687ab1fb_19 e = .allowed ↔ established check_aa13687ab1fb_19 e :=
  established_iff check_aa13687ab1fb_19 e
example : tests check_aa13687ab1fb_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十一条（节选）　县级以上地方人民政府可以根据实际需要设立中小企业发展基金，主要用于引导和带动社会资金支持初创期中小企业，促进创业创新。
许可条件与完整事项
-/
def check_9d2013bf8d66_11 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "根据实际需要设立中小企业发展基金，主要用于引导和带动社会资金支持初创期中小企业，促进创业创新"⟩
theorem rule_9d2013bf8d66_11 (e : Evidence) :
    review check_9d2013bf8d66_11 e = .allowed ↔ established check_9d2013bf8d66_11 e :=
  established_iff check_9d2013bf8d66_11 e
example : tests check_9d2013bf8d66_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十八条（节选）　中小企业可以通过12345服务热线、有关部门公布的投诉举报平台等方式，进行投诉、举报。
许可条件与方式
-/
def check_9d2013bf8d66_68 : Rule := ⟨.may, none, some "中小企业", .method "通过12345服务热线、有关部门公布的投诉举报平台等方式", "进行投诉、举报"⟩
theorem rule_9d2013bf8d66_68 (e : Evidence) :
    review check_9d2013bf8d66_68 e = .allowed ↔ established check_9d2013bf8d66_68 e :=
  established_iff check_9d2013bf8d66_68 e
example : tests check_9d2013bf8d66_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第六条（节选）　乡镇人民代表大会有权罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_b2708d2804de_6 : Rule := ⟨.right, none, some "乡镇人民代表大会", .none, "罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_b2708d2804de_6 (e : Evidence) :
    review check_b2708d2804de_6 e = .entitled ↔ established check_b2708d2804de_6 e :=
  established_iff check_b2708d2804de_6 e
example : tests check_b2708d2804de_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十二条（节选）　主席因故不能列席会议时，可以由副主席列席。
许可条件与完整事项
-/
def check_b2708d2804de_32 : Rule := ⟨.may, some "主席因故不能列席会议时", none, .none, "由副主席列席"⟩
theorem rule_b2708d2804de_32 (e : Evidence) :
    review check_b2708d2804de_32 e = .allowed ↔ established check_b2708d2804de_32 e :=
  established_iff check_b2708d2804de_32 e
example : tests check_b2708d2804de_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十五条（节选）　专业研究机构可以实行多元化投入、企业化管理的运行机制，实施科研团队持股、参与决策等激励措施。
许可条件与完整事项
-/
def check_ac22b8742974_15 : Rule := ⟨.may, none, some "专业研究机构", .none, "实行多元化投入、企业化管理的运行机制，实施科研团队持股、参与决策等激励措施"⟩
theorem rule_ac22b8742974_15 (e : Evidence) :
    review check_ac22b8742974_15 e = .allowed ↔ established check_ac22b8742974_15 e :=
  established_iff check_ac22b8742974_15 e
example : tests check_ac22b8742974_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四条（节选）　乡（镇）人民政府和城市街道办事处可以与本管辖区域内的机关、团体、企业事业单位和其他组织，签订计划生育管理责任状。
许可条件与完整事项
-/
def check_eb2e8e50a99c_4 : Rule := ⟨.may, none, some "乡（镇）人民政府和城市街道办事处", .none, "与本管辖区域内的机关、团体、企业事业单位和其他组织，签订计划生育管理责任状"⟩
theorem rule_eb2e8e50a99c_4 (e : Evidence) :
    review check_eb2e8e50a99c_4 e = .allowed ↔ established check_eb2e8e50a99c_4 e :=
  established_iff check_eb2e8e50a99c_4 e
example : tests check_eb2e8e50a99c_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第六条（节选）　代表可以围绕全省经济、政治、文化、社会生活中的重大问题和人民群众普遍关心的问题，在充分调查研究、深入了解人民群众意见和要求以及有关情况的基础上，对省人民代表大会及其常务委员会、省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见。
许可条件与完整事项
-/
def check_dc69ed600c13_6 : Rule := ⟨.may, none, some "代表", .none, "围绕全省经济、政治、文化、社会生活中的重大问题和人民群众普遍关心的问题，在充分调查研究、深入了解人民群众意见和要求以及有关情况的基础上，对省人民代表大会及其常务委员会、省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见"⟩
theorem rule_dc69ed600c13_6 (e : Evidence) :
    review check_dc69ed600c13_6 e = .allowed ↔ established check_dc69ed600c13_6 e :=
  established_iff check_dc69ed600c13_6 e
example : tests check_dc69ed600c13_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十二条（节选）　省人民代表大会常务委员会主任会议可以根据需要，听取有关承办单位办理情况的汇报。
许可条件与完整事项
-/
def check_dc69ed600c13_22 : Rule := ⟨.may, none, some "省人民代表大会常务委员会主任会议", .none, "根据需要，听取有关承办单位办理情况的汇报"⟩
theorem rule_dc69ed600c13_22 (e : Evidence) :
    review check_dc69ed600c13_22 e = .allowed ↔ established check_dc69ed600c13_22 e :=
  established_iff check_dc69ed600c13_22 e
example : tests check_dc69ed600c13_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构起草议案草案。
许可条件与完整事项
-/
def check_4ed353778875_22 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构起草议案草案"⟩
theorem rule_4ed353778875_22 (e : Evidence) :
    review check_4ed353778875_22 e = .allowed ↔ established check_4ed353778875_22 e :=
  established_iff check_4ed353778875_22 e
example : tests check_4ed353778875_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十九条（节选）　常务委员会根据年度工作计划和需要，可以结合听取和审议专项工作报告，开展工作评议。
许可条件与完整事项
-/
def check_4ed353778875_39 : Rule := ⟨.may, some "常务委员会根据年度工作计划和需要", none, .none, "结合听取和审议专项工作报告，开展工作评议"⟩
theorem rule_4ed353778875_39 (e : Evidence) :
    review check_4ed353778875_39 e = .allowed ↔ established check_4ed353778875_39 e :=
  established_iff check_4ed353778875_39 e
example : tests check_4ed353778875_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十四条（节选）　常务委员会可以结合审议，在常务委员会组成人员中对审议意见落实情况开展满意度测评。
许可条件与完整事项
-/
def check_4ed353778875_64 : Rule := ⟨.may, none, some "常务委员会", .none, "结合审议，在常务委员会组成人员中对审议意见落实情况开展满意度测评"⟩
theorem rule_4ed353778875_64 (e : Evidence) :
    review check_4ed353778875_64 e = .allowed ↔ established check_4ed353778875_64 e :=
  established_iff check_4ed353778875_64 e
example : tests check_4ed353778875_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十一条（节选）　代表团可以分若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_294b2a91c307_11 : Rule := ⟨.may, none, some "代表团", .none, "分若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_294b2a91c307_11 (e : Evidence) :
    review check_294b2a91c307_11 e = .allowed ↔ established check_294b2a91c307_11 e :=
  established_iff check_294b2a91c307_11 e
example : tests check_294b2a91c307_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十条（节选）　主席团可以召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_294b2a91c307_20 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_294b2a91c307_20 (e : Evidence) :
    review check_294b2a91c307_20 e = .allowed ↔ established check_294b2a91c307_20 e :=
  established_iff check_294b2a91c307_20 e
example : tests check_294b2a91c307_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第五十四条（节选）　志愿服务组织以外的其他组织可以开展力所能及的志愿服务活动。
许可条件与完整事项
-/
def check_1baaeea07f40_54 : Rule := ⟨.may, none, some "志愿服务组织以外的其他组织", .none, "开展力所能及的志愿服务活动"⟩
theorem rule_1baaeea07f40_54 (e : Evidence) :
    review check_1baaeea07f40_54 e = .allowed ↔ established check_1baaeea07f40_54 e :=
  established_iff check_1baaeea07f40_54 e
example : tests check_1baaeea07f40_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十一条（节选）　县级以上地方人民政府、有关部门可以通过政府资金扶持、产学研用合作等方式，支持和鼓励个人、组织依法开发利用数据；
许可条件与方式
-/
def check_6b8312be9606_51 : Rule := ⟨.may, none, some "县级以上地方人民政府、有关部门", .method "通过政府资金扶持、产学研用合作等方式", "支持和鼓励个人、组织依法开发利用数据"⟩
theorem rule_6b8312be9606_51 (e : Evidence) :
    review check_6b8312be9606_51 e = .allowed ↔ established check_6b8312be9606_51 e :=
  established_iff check_6b8312be9606_51 e
example : tests check_6b8312be9606_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第三十七条（节选）　县级以上地方人民政府旅游主管部门可以通过政府购买服务等方式，鼓励、引导社会资本和社会力量参与旅游公共服务。
许可条件与方式
-/
def check_744ed1c0d3b9_37 : Rule := ⟨.may, none, some "县级以上地方人民政府旅游主管部门", .method "通过政府购买服务等方式", "鼓励、引导社会资本和社会力量参与旅游公共服务"⟩
theorem rule_744ed1c0d3b9_37 (e : Evidence) :
    review check_744ed1c0d3b9_37 e = .allowed ↔ established check_744ed1c0d3b9_37 e :=
  established_iff check_744ed1c0d3b9_37 e
example : tests check_744ed1c0d3b9_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十三条（节选）　县级以上地方人民政府及其有关部门可以采取给予经济补偿、依法限制使用等措施，逐步推进高排放机动车和非道路移动机械提前淘汰。
许可条件与方式
-/
def check_8efdf5b0b9d4_13 : Rule := ⟨.may, none, some "县级以上地方人民政府及其有关部门", .method "采取给予经济补偿、依法限制使用等措施", "逐步推进高排放机动车和非道路移动机械提前淘汰"⟩
theorem rule_8efdf5b0b9d4_13 (e : Evidence) :
    review check_8efdf5b0b9d4_13 e = .allowed ↔ established check_8efdf5b0b9d4_13 e :=
  established_iff check_8efdf5b0b9d4_13 e
example : tests check_8efdf5b0b9d4_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十二条（节选）　因核事故应急处置工作需要，执行核事故应急任务的行政机关可以依法征用所需的设施、设备、器材和其他物资。
许可条件与完整事项
-/
def check_933d4736365f_32 : Rule := ⟨.may, some "因核事故应急处置工作需要", some "执行核事故应急任务的行政机关", .none, "依法征用所需的设施、设备、器材和其他物资"⟩
theorem rule_933d4736365f_32 (e : Evidence) :
    review check_933d4736365f_32 e = .allowed ↔ established check_933d4736365f_32 e :=
  established_iff check_933d4736365f_32 e
example : tests check_933d4736365f_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十四条（节选）　检验检测监督管理部门可以根据需要建立专家库并实施动态管理，为检验检测资质许可和监督管理提供咨询、论证等服务。
许可条件与完整事项
-/
def check_b8e7e3acf88d_34 : Rule := ⟨.may, none, some "检验检测监督管理部门", .none, "根据需要建立专家库并实施动态管理，为检验检测资质许可和监督管理提供咨询、论证等服务"⟩
theorem rule_b8e7e3acf88d_34 (e : Evidence) :
    review check_b8e7e3acf88d_34 e = .allowed ↔ established check_b8e7e3acf88d_34 e :=
  established_iff check_b8e7e3acf88d_34 e
example : tests check_b8e7e3acf88d_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十一条（节选）　使用期届满，可以办理续用手续；
许可条件与完整事项
-/
def check_13b1277af2ef_31 : Rule := ⟨.may, some "使用期届满", none, .none, "办理续用手续"⟩
theorem rule_13b1277af2ef_31 (e : Evidence) :
    review check_13b1277af2ef_31 e = .allowed ↔ established check_13b1277af2ef_31 e :=
  established_iff check_13b1277af2ef_31 e
example : tests check_13b1277af2ef_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十条（节选）　县级以上地方人民政府可以根据河道的水情、工情、汛情和管理需要，设定河道禁采区和设立禁采期，并予以公告。
许可条件与依据
-/
def check_8acff79b0580_40 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "根据河道的水情、工情、汛情和管理需要", "设定河道禁采区和设立禁采期，并予以公告"⟩
theorem rule_8acff79b0580_40 (e : Evidence) :
    review check_8acff79b0580_40 e = .allowed ↔ established check_8acff79b0580_40 e :=
  established_iff check_8acff79b0580_40 e
example : tests check_8acff79b0580_40 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十四条（节选）　省人民政府可以根据洪泽湖水生态环境保护的需要，对国家水污染物排放标准中未作规定的项目制定地方水污染物排放标准，对国家水污染物排放标准已作规定的项目制定严于国家水污染物排放标准的地方水污染物排放标准。
许可条件与依据
-/
def check_5e510dac9013_34 : Rule := ⟨.may, none, some "省人民政府", .basis "根据洪泽湖水生态环境保护的需要", "对国家水污染物排放标准中未作规定的项目制定地方水污染物排放标准，对国家水污染物排放标准已作规定的项目制定严于国家水污染物排放标准的地方水污染物排放标准"⟩
theorem rule_5e510dac9013_34 (e : Evidence) :
    review check_5e510dac9013_34 e = .allowed ↔ established check_5e510dac9013_34 e :=
  established_iff check_5e510dac9013_34 e
example : tests check_5e510dac9013_34 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十六条（节选）　省人民政府可以根据洪泽湖水生态环境保护的需要，增加严格限制新建的生产项目类别。
许可条件与依据
-/
def check_5e510dac9013_36 : Rule := ⟨.may, none, some "省人民政府", .basis "根据洪泽湖水生态环境保护的需要", "增加严格限制新建的生产项目类别"⟩
theorem rule_5e510dac9013_36 (e : Evidence) :
    review check_5e510dac9013_36 e = .allowed ↔ established check_5e510dac9013_36 e :=
  established_iff check_5e510dac9013_36 e
example : tests check_5e510dac9013_36 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十五条（节选）　消费者权益保护委员会根据消费者权益保护工作的实际需要，可以会同当地有关单位设立基层投诉、监督站等工作站点，方便消费者投诉和监督。
许可条件与完整事项
-/
def check_5105daa0642a_55 : Rule := ⟨.may, some "消费者权益保护委员会根据消费者权益保护工作的实际需要", none, .none, "会同当地有关单位设立基层投诉、监督站等工作站点，方便消费者投诉和监督"⟩
theorem rule_5105daa0642a_55 (e : Evidence) :
    review check_5105daa0642a_55 e = .allowed ↔ established check_5105daa0642a_55 e :=
  established_iff check_5105daa0642a_55 e
example : tests check_5105daa0642a_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十七条（节选）　省住房和城乡建设主管部门可以会同省交通运输、水利、能源、铁路等部门和单位，根据需要建立专业建设工程消防设计审查验收工作机制，制定各专业建设工程消防设计审查验收管理办法。
许可条件与完整事项
-/
def check_01a9c73ee46d_37 : Rule := ⟨.may, none, some "省住房和城乡建设主管部门", .none, "会同省交通运输、水利、能源、铁路等部门和单位，根据需要建立专业建设工程消防设计审查验收工作机制，制定各专业建设工程消防设计审查验收管理办法"⟩
theorem rule_01a9c73ee46d_37 (e : Evidence) :
    review check_01a9c73ee46d_37 e = .allowed ↔ established check_01a9c73ee46d_37 e :=
  established_iff check_01a9c73ee46d_37 e
example : tests check_01a9c73ee46d_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十条（节选）　县级以上地方人民政府可以成立开发机构，投资开发建设渔业港口。
许可条件与完整事项
-/
def check_8b440ac3f355_10 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "成立开发机构，投资开发建设渔业港口"⟩
theorem rule_8b440ac3f355_10 (e : Evidence) :
    review check_8b440ac3f355_10 e = .allowed ↔ established check_8b440ac3f355_10 e :=
  established_iff check_8b440ac3f355_10 e
example : tests check_8b440ac3f355_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第十三条（节选）　省林业主管部门可以根据实际需要会同有关部门，依据省国民经济和社会发展规划、国土空间规划、国土空间生态保护修复规划、生态环境保护规划和全国湿地保护规划编制省湿地保护规划，报省人民政府批准后组织实施。
许可条件与完整事项
-/
def check_76bd6ac33b75_13 : Rule := ⟨.may, none, some "省林业主管部门", .none, "根据实际需要会同有关部门，依据省国民经济和社会发展规划、国土空间规划、国土空间生态保护修复规划、生态环境保护规划和全国湿地保护规划编制省湿地保护规划，报省人民政府批准后组织实施"⟩
theorem rule_76bd6ac33b75_13 (e : Evidence) :
    review check_76bd6ac33b75_13 e = .allowed ↔ established check_76bd6ac33b75_13 e :=
  established_iff check_76bd6ac33b75_13 e
example : tests check_76bd6ac33b75_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十二条（节选）　业主户数超过三百户的，可以成立业主代表大会，履行业主大会的职责。
许可条件与完整事项
-/
def check_4ba1afce5484_12 : Rule := ⟨.may, some "业主户数超过三百户的", none, .none, "成立业主代表大会，履行业主大会的职责"⟩
theorem rule_4ba1afce5484_12 (e : Evidence) :
    review check_4ba1afce5484_12 e = .allowed ↔ established check_4ba1afce5484_12 e :=
  established_iff check_4ba1afce5484_12 e
example : tests check_4ba1afce5484_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第八条（节选）　设区的市人民政府可以根据省电力规划，编制本区域电力设施布局实施规划。
许可条件与依据
-/
def check_f19cabe5c762_8 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据省电力规划", "编制本区域电力设施布局实施规划"⟩
theorem rule_f19cabe5c762_8 (e : Evidence) :
    review check_f19cabe5c762_8 e = .allowed ↔ established check_f19cabe5c762_8 e :=
  established_iff check_f19cabe5c762_8 e
example : tests check_f19cabe5c762_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十六条（节选）　负有知识产权管理职责的部门可以通过行政指导等方式，引导组织和个人遵守知识产权法律法规，尊重他人知识产权，维护自身合法权益。
许可条件与方式
-/
def check_62f02681b3e1_26 : Rule := ⟨.may, none, some "负有知识产权管理职责的部门", .method "通过行政指导等方式", "引导组织和个人遵守知识产权法律法规，尊重他人知识产权，维护自身合法权益"⟩
theorem rule_62f02681b3e1_26 (e : Evidence) :
    review check_62f02681b3e1_26 e = .allowed ↔ established check_62f02681b3e1_26 e :=
  established_iff check_62f02681b3e1_26 e
example : tests check_62f02681b3e1_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十九条（节选）　省、设区的市知识产权部门可以将专利侵权纠纷行政裁决案件交由有承接能力的县（市、区）知识产权部门办理，并定期对承接情况组织评估。
许可条件与完整事项
-/
def check_62f02681b3e1_29 : Rule := ⟨.may, none, some "省、设区的市知识产权部门", .none, "将专利侵权纠纷行政裁决案件交由有承接能力的县（市、区）知识产权部门办理，并定期对承接情况组织评估"⟩
theorem rule_62f02681b3e1_29 (e : Evidence) :
    review check_62f02681b3e1_29 e = .allowed ↔ established check_62f02681b3e1_29 e :=
  established_iff check_62f02681b3e1_29 e
example : tests check_62f02681b3e1_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十一条（节选）　上级行政部门根据工作需要，可以直接调查处理下级行政部门负责的社会保险基金管理事项。
许可条件与完整事项
-/
def check_c4ffbea6240c_21 : Rule := ⟨.may, some "上级行政部门根据工作需要", none, .none, "直接调查处理下级行政部门负责的社会保险基金管理事项"⟩
theorem rule_c4ffbea6240c_21 (e : Evidence) :
    review check_c4ffbea6240c_21 e = .allowed ↔ established check_c4ffbea6240c_21 e :=
  established_iff check_c4ffbea6240c_21 e
example : tests check_c4ffbea6240c_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十五条（节选）　省人民政府可以根据社会经济发展情况，决定第三条规定以外的用人单位及其职工参加社会保险。
许可条件与依据
-/
def check_5503d16dbad6_35 : Rule := ⟨.may, none, some "省人民政府", .basis "根据社会经济发展情况", "决定第三条规定以外的用人单位及其职工参加社会保险"⟩
theorem rule_5503d16dbad6_35 (e : Evidence) :
    review check_5503d16dbad6_35 e = .allowed ↔ established check_5503d16dbad6_35 e :=
  established_iff check_5503d16dbad6_35 e
example : tests check_5503d16dbad6_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十三条（节选）　社会信用综合管理部门可以根据国家有关规定，对市场主体开展公共信用综合评价。
许可条件与依据
-/
def check_1e7b9c7ee0a1_33 : Rule := ⟨.may, none, some "社会信用综合管理部门", .basis "根据国家有关规定", "对市场主体开展公共信用综合评价"⟩
theorem rule_1e7b9c7ee0a1_33 (e : Evidence) :
    review check_1e7b9c7ee0a1_33 e = .allowed ↔ established check_1e7b9c7ee0a1_33 e :=
  established_iff check_1e7b9c7ee0a1_33 e
example : tests check_1e7b9c7ee0a1_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十六条（节选）　社区矫正机构可以根据社区矫正对象的心理健康状况和需求，组织开展心理健康教育、测评，提供心理咨询服务，实施心理危机干预。
许可条件与依据
-/
def check_a6691669b07e_26 : Rule := ⟨.may, none, some "社区矫正机构", .basis "根据社区矫正对象的心理健康状况和需求", "组织开展心理健康教育、测评，提供心理咨询服务，实施心理危机干预"⟩
theorem rule_a6691669b07e_26 (e : Evidence) :
    review check_a6691669b07e_26 e = .allowed ↔ established check_a6691669b07e_26 e :=
  established_iff check_a6691669b07e_26 e
example : tests check_a6691669b07e_26 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十八条（节选）　社区矫正机构可以组织开展面向社区矫正对象、被害人及其家属，受损害社区、社会关系等的损害修复工作，促使社区矫正对象顺利融入社会，自觉接受和遵守社会规范。
许可条件与完整事项
-/
def check_a6691669b07e_28 : Rule := ⟨.may, none, some "社区矫正机构", .none, "组织开展面向社区矫正对象、被害人及其家属，受损害社区、社会关系等的损害修复工作，促使社区矫正对象顺利融入社会，自觉接受和遵守社会规范"⟩
theorem rule_a6691669b07e_28 (e : Evidence) :
    review check_a6691669b07e_28 e = .allowed ↔ established check_a6691669b07e_28 e :=
  established_iff check_a6691669b07e_28 e
example : tests check_a6691669b07e_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十一条（节选）　根据社区矫正工作需要，公共法律服务机构可以在社区矫正场所为社区矫正对象提供法律咨询、法治教育、法律援助等公共法律服务。
许可条件与完整事项
-/
def check_a6691669b07e_31 : Rule := ⟨.may, some "根据社区矫正工作需要", some "公共法律服务机构", .none, "在社区矫正场所为社区矫正对象提供法律咨询、法治教育、法律援助等公共法律服务"⟩
theorem rule_a6691669b07e_31 (e : Evidence) :
    review check_a6691669b07e_31 e = .allowed ↔ established check_a6691669b07e_31 e :=
  established_iff check_a6691669b07e_31 e
example : tests check_a6691669b07e_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十八条（节选）　地方各级人民政府及其有关部门可以设立科普奖励项目，用于奖励在本地区、本系统内对科普工作作出突出贡献的组织和个人。
许可条件与完整事项
-/
def check_612dcd9a0340_38 : Rule := ⟨.may, none, some "地方各级人民政府及其有关部门", .none, "设立科普奖励项目，用于奖励在本地区、本系统内对科普工作作出突出贡献的组织和个人"⟩
theorem rule_612dcd9a0340_38 (e : Evidence) :
    review check_612dcd9a0340_38 e = .allowed ↔ established check_612dcd9a0340_38 e :=
  established_iff check_612dcd9a0340_38 e
example : tests check_612dcd9a0340_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第二十八条（节选）　县级以上地方人民政府可以根据需要建立成品粮协议动态储备机制，与符合条件的粮食加工、销售企业签订成品粮储备协议。
许可条件与完整事项
-/
def check_41ab8e815aa6_28 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "根据需要建立成品粮协议动态储备机制，与符合条件的粮食加工、销售企业签订成品粮储备协议"⟩
theorem rule_41ab8e815aa6_28 (e : Evidence) :
    review check_41ab8e815aa6_28 e = .allowed ↔ established check_41ab8e815aa6_28 e :=
  established_iff check_41ab8e815aa6_28 e
example : tests check_41ab8e815aa6_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第十四条（节选）　县级以上地方人民政府可以依据国土空间总体规划，组织编制红色资源保护利用专项规划。
许可条件与依据
-/
def check_0b778cd6cc46_14 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "依据国土空间总体规划", "组织编制红色资源保护利用专项规划"⟩
theorem rule_0b778cd6cc46_14 (e : Evidence) :
    review check_0b778cd6cc46_14 e = .allowed ↔ established check_0b778cd6cc46_14 e :=
  established_iff check_0b778cd6cc46_14 e
example : tests check_0b778cd6cc46_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十九条（节选）　地方各级人民政府、政府统计机构和有关部门可以按照政府采购的法律、法规规定，委托民间统计调查组织进行统计调查，实施数据搜集、核实、整理、分析和相关培训等活动。
许可条件与依据
-/
def check_b2af5621c42d_19 : Rule := ⟨.may, none, some "地方各级人民政府、政府统计机构和有关部门", .basis "按照政府采购的法律、法规规定", "委托民间统计调查组织进行统计调查，实施数据搜集、核实、整理、分析和相关培训等活动"⟩
theorem rule_b2af5621c42d_19 (e : Evidence) :
    review check_b2af5621c42d_19 e = .allowed ↔ established check_b2af5621c42d_19 e :=
  established_iff check_b2af5621c42d_19 e
example : tests check_b2af5621c42d_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十二条（节选）　学校可以与企业合作，开展职工继续教育、职业培训、社区教育和技能等级评价等服务。
许可条件与完整事项
-/
def check_0b90049f13c7_12 : Rule := ⟨.may, none, some "学校", .none, "与企业合作，开展职工继续教育、职业培训、社区教育和技能等级评价等服务"⟩
theorem rule_0b90049f13c7_12 (e : Evidence) :
    review check_0b90049f13c7_12 e = .allowed ↔ established check_0b90049f13c7_12 e :=
  established_iff check_0b90049f13c7_12 e
example : tests check_0b90049f13c7_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十二条（节选）　有关行业主管部门、行业组织可以组织各类企业与学校共同建设互联互通的信息化校企合作平台，组织开展项目洽谈等活动。
许可条件与完整事项
-/
def check_0b90049f13c7_42 : Rule := ⟨.may, none, some "有关行业主管部门、行业组织", .none, "组织各类企业与学校共同建设互联互通的信息化校企合作平台，组织开展项目洽谈等活动"⟩
theorem rule_0b90049f13c7_42 (e : Evidence) :
    review check_0b90049f13c7_42 e = .allowed ↔ established check_0b90049f13c7_42 e :=
  established_iff check_0b90049f13c7_42 e
example : tests check_0b90049f13c7_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九条（节选）　公民、法人和其他组织有权对行政行为提出意见和建议，依法参与行政活动。
行使条件与完整事项
-/
def check_9058c6e11002_9 : Rule := ⟨.right, none, some "公民、法人和其他组织", .none, "对行政行为提出意见和建议，依法参与行政活动"⟩
theorem rule_9058c6e11002_9 (e : Evidence) :
    review check_9058c6e11002_9 e = .entitled ↔ established check_9058c6e11002_9 e :=
  established_iff check_9058c6e11002_9 e
example : tests check_9058c6e11002_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十七条（节选）　经受送达人同意，行政机关可以采用手机短信、传真、电子邮件、即时通讯账号等能够确认其收悉的电子方式送达行政文书。
许可条件与完整事项
-/
def check_9058c6e11002_57 : Rule := ⟨.may, some "经受送达人同意", some "行政机关", .none, "采用手机短信、传真、电子邮件、即时通讯账号等能够确认其收悉的电子方式送达行政文书"⟩
theorem rule_9058c6e11002_57 (e : Evidence) :
    review check_9058c6e11002_57 e = .allowed ↔ established check_9058c6e11002_57 e :=
  established_iff check_9058c6e11002_57 e
example : tests check_9058c6e11002_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十五条（节选）　设区的市、县（市、区）人民政府可以根据本地实际，统筹相关资金支持软件产业发展。
许可条件与依据
-/
def check_07f71b14e6f5_45 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .basis "根据本地实际", "统筹相关资金支持软件产业发展"⟩
theorem rule_07f71b14e6f5_45 (e : Evidence) :
    review check_07f71b14e6f5_45 e = .allowed ↔ established check_07f71b14e6f5_45 e :=
  established_iff check_07f71b14e6f5_45 e
example : tests check_07f71b14e6f5_45 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十九条（节选）　海事管理机构因船舶污染事故应急处置的需要，可以依法采取组织清除、打捞、拖航、引航、卸载等必要措施，发生的费用由责任者承担。
许可条件与完整事项
-/
def check_f7c43b52ef60_49 : Rule := ⟨.may, some "海事管理机构因船舶污染事故应急处置的需要", none, .none, "依法采取组织清除、打捞、拖航、引航、卸载等必要措施，发生的费用由责任者承担"⟩
theorem rule_f7c43b52ef60_49 (e : Evidence) :
    review check_f7c43b52ef60_49 e = .allowed ↔ established check_f7c43b52ef60_49 e :=
  established_iff check_f7c43b52ef60_49 e
example : tests check_f7c43b52ef60_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第十条（节选）　人力资源社会保障部门和有关行业主管部门、地方工会和产业（行业）工会、企业代表组织可以建立行业性劳动关系三方协商机制，共同研究、协调处理本行业集体协商中的重要事项和重大问题。
许可条件与完整事项
-/
def check_7456336c1af2_10 : Rule := ⟨.may, none, some "人力资源社会保障部门和有关行业主管部门、地方工会和产业（行业）工会、企业代表组织", .none, "建立行业性劳动关系三方协商机制，共同研究、协调处理本行业集体协商中的重要事项和重大问题"⟩
theorem rule_7456336c1af2_10 (e : Evidence) :
    review check_7456336c1af2_10 e = .allowed ↔ established check_7456336c1af2_10 e :=
  established_iff check_7456336c1af2_10 e
example : tests check_7456336c1af2_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十八条（节选）　集体协商双方产生协商代表的同时，可以各自确定候补协商代表一至两名。
许可条件与完整事项
-/
def check_7456336c1af2_28 : Rule := ⟨.may, some "集体协商双方产生协商代表的同时", none, .none, "各自确定候补协商代表一至两名"⟩
theorem rule_7456336c1af2_28 (e : Evidence) :
    review check_7456336c1af2_28 e = .allowed ↔ established check_7456336c1af2_28 e :=
  established_iff check_7456336c1af2_28 e
example : tests check_7456336c1af2_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十条（节选）　区域工会和行业工会可以组织职工与本区域、行业内企业代表组织，就区域、行业内用人单位具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同。
许可条件与完整事项
-/
def check_7456336c1af2_40 : Rule := ⟨.may, none, some "区域工会和行业工会", .none, "组织职工与本区域、行业内企业代表组织，就区域、行业内用人单位具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同"⟩
theorem rule_7456336c1af2_40 (e : Evidence) :
    review check_7456336c1af2_40 e = .allowed ↔ established check_7456336c1af2_40 e :=
  established_iff check_7456336c1af2_40 e
example : tests check_7456336c1af2_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十四条（节选）　人民法院在办理诉讼标的为同一种类并且一方当事人为同一主体的群体性诉讼案件时，可以选取具有代表性的案件先行审理和裁判，发挥示范裁判作用，推动相关矛盾纠纷化解。
许可条件与完整事项
-/
def check_bfddedf5b047_34 : Rule := ⟨.may, some "人民法院在办理诉讼标的为同一种类并且一方当事人为同一主体的群体性诉讼案件时", none, .none, "选取具有代表性的案件先行审理和裁判，发挥示范裁判作用，推动相关矛盾纠纷化解"⟩
theorem rule_bfddedf5b047_34 (e : Evidence) :
    review check_bfddedf5b047_34 e = .allowed ↔ established check_bfddedf5b047_34 e :=
  established_iff check_bfddedf5b047_34 e
example : tests check_bfddedf5b047_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十七条（节选）　根据工作需要，有关部门可以安排人员进驻，共同开展工作。
许可条件与完整事项
-/
def check_bfddedf5b047_37 : Rule := ⟨.may, some "根据工作需要", some "有关部门", .none, "安排人员进驻，共同开展工作"⟩
theorem rule_bfddedf5b047_37 (e : Evidence) :
    review check_bfddedf5b047_37 e = .allowed ↔ established check_bfddedf5b047_37 e :=
  established_iff check_bfddedf5b047_37 e
example : tests check_bfddedf5b047_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十五条（节选）　学校可以聘请社会工作服务机构和社会工作者进驻学校，参与预防未成年人犯罪相关工作。
许可条件与完整事项
-/
def check_e484e80ff537_45 : Rule := ⟨.may, none, some "学校", .none, "聘请社会工作服务机构和社会工作者进驻学校，参与预防未成年人犯罪相关工作"⟩
theorem rule_e484e80ff537_45 (e : Evidence) :
    review check_e484e80ff537_45 e = .allowed ↔ established check_e484e80ff537_45 e :=
  established_iff check_e484e80ff537_45 e
example : tests check_e484e80ff537_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十三条（节选）　设区的市、县（市、区）人民政府可以根据本地区实际建设特色食品街区，为食品摊贩经营提供统一摊位，并提供水、电、垃圾处理等便利。
许可条件与完整事项
-/
def check_2a254412145f_23 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "根据本地区实际建设特色食品街区，为食品摊贩经营提供统一摊位，并提供水、电、垃圾处理等便利"⟩
theorem rule_2a254412145f_23 (e : Evidence) :
    review check_2a254412145f_23 e = .allowed ↔ established check_2a254412145f_23 e :=
  established_iff check_2a254412145f_23 e
example : tests check_2a254412145f_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十七条（节选）　示范区所在地县级以上地方人民政府及其有关部门可以采取前资助、后补助、贷款贴息、风险补偿、奖励等方式，支持企业、高等院校、研究开发机构开展原始创新、前沿技术研发、关键共性技术开发、科技成果转化和研发平台建设等科技创新活动。
许可条件与方式
-/
def check_b469cd6bb122_17 : Rule := ⟨.may, none, some "示范区所在地县级以上地方人民政府及其有关部门", .method "采取前资助、后补助、贷款贴息、风险补偿、奖励等方式", "支持企业、高等院校、研究开发机构开展原始创新、前沿技术研发、关键共性技术开发、科技成果转化和研发平台建设等科技创新活动"⟩
theorem rule_b469cd6bb122_17 (e : Evidence) :
    review check_b469cd6bb122_17 e = .allowed ↔ established check_b469cd6bb122_17 e :=
  established_iff check_b469cd6bb122_17 e
example : tests check_b469cd6bb122_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十一条（节选）　符合条件的国有科技型企业可以采取股权出售、股权奖励、股权期权、项目收益分红、岗位分红等方式，对企业重要技术人员和经营管理人员实施激励。
许可条件与方式
-/
def check_b469cd6bb122_41 : Rule := ⟨.may, none, some "符合条件的国有科技型企业", .method "采取股权出售、股权奖励、股权期权、项目收益分红、岗位分红等方式", "对企业重要技术人员和经营管理人员实施激励"⟩
theorem rule_b469cd6bb122_41 (e : Evidence) :
    review check_b469cd6bb122_41 e = .allowed ↔ established check_b469cd6bb122_41 e :=
  established_iff check_b469cd6bb122_41 e
example : tests check_b469cd6bb122_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
