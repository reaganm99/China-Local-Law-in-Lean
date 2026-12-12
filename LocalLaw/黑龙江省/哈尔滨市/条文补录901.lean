import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第六条（节选）　市人民政府、道里区人民政府可以决定街区管理机构履行市级、区级部分行政管理职能。
主体许可行为
-/
def check_e068ee31c40a_6 : Rule := ⟨.may, none, some "市人民政府、道里区人民政府", "决定街区管理机构履行市级、区级部分行政管理职能"⟩
theorem rule_e068ee31c40a_6 (x : Request) :
    basis check_e068ee31c40a_6 x = .allowed ↔ established check_e068ee31c40a_6 x :=
  basis_iff check_e068ee31c40a_6 x
example : tests check_e068ee31c40a_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第七条（节选）　人社部门可以通过媒体对用人单位诚信等级和发生重大劳动保障违法行为的情况向社会公布。
主体许可行为
-/
def check_0827004afcca_7 : Rule := ⟨.may, none, some "人社部门", "通过媒体对用人单位诚信等级和发生重大劳动保障违法行为的情况向社会公布"⟩
theorem rule_0827004afcca_7 (x : Request) :
    basis check_0827004afcca_7 x = .allowed ↔ established check_0827004afcca_7 x :=
  basis_iff check_0827004afcca_7 x
example : tests check_0827004afcca_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十一条（节选）　劳动者认为用人单位侵犯其劳动保障合法权益的，有权向人社部门投诉。
条件权利行使
-/
def check_0827004afcca_11 : Rule := ⟨.right, some "劳动者认为用人单位侵犯其劳动保障合法权益的", none, "向人社部门投诉"⟩
theorem rule_0827004afcca_11 (x : Request) :
    basis check_0827004afcca_11 x = .entitled ↔ established check_0827004afcca_11 x :=
  basis_iff check_0827004afcca_11 x
example : tests check_0827004afcca_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第九条（节选）　市、区县（市）人民政府可以委托符合条件的研究机构、行业协会和其他社会组织开展与历史文化名城保护相关的基础研究、专业培训、宣传教育活动。
主体许可行为
-/
def check_826390397154_9 : Rule := ⟨.may, none, some "市、区县（市）人民政府", "委托符合条件的研究机构、行业协会和其他社会组织开展与历史文化名城保护相关的基础研究、专业培训、宣传教育活动"⟩
theorem rule_826390397154_9 (x : Request) :
    basis check_826390397154_9 x = .allowed ↔ established check_826390397154_9 x :=
  basis_iff check_826390397154_9 x
example : tests check_826390397154_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十条（节选）　单位和个人可以向资源规划部门提出将具有价值的保护资源列入保护名录的建议。
主体许可行为
-/
def check_826390397154_20 : Rule := ⟨.may, none, some "单位和个人", "向资源规划部门提出将具有价值的保护资源列入保护名录的建议"⟩
theorem rule_826390397154_20 (x : Request) :
    basis check_826390397154_20 x = .allowed ↔ established check_826390397154_20 x :=
  basis_iff check_826390397154_20 x
example : tests check_826390397154_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十一条（节选）　单位和个人有权依法查询档案所记载的相关信息。
主体权利行使
-/
def check_826390397154_21 : Rule := ⟨.right, none, some "单位和个人", "依法查询档案所记载的相关信息"⟩
theorem rule_826390397154_21 (x : Request) :
    basis check_826390397154_21 x = .entitled ↔ established check_826390397154_21 x :=
  basis_iff check_826390397154_21 x
example : tests check_826390397154_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十五条（节选）　市人民政府可以发起设立历史建筑保护基金。
主体许可行为
-/
def check_826390397154_35 : Rule := ⟨.may, none, some "市人民政府", "发起设立历史建筑保护基金"⟩
theorem rule_826390397154_35 (x : Request) :
    basis check_826390397154_35 x = .allowed ↔ established check_826390397154_35 x :=
  basis_iff check_826390397154_35 x
example : tests check_826390397154_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十四条（节选）　历史建筑的保护责任人具备修缮能力而拒不依法履行修缮义务的，市、区县（市）人民政府可以先行抢救修缮。
条件许可行为
-/
def check_826390397154_54 : Rule := ⟨.may, some "历史建筑的保护责任人具备修缮能力而拒不依法履行修缮义务的", some "市、区县（市）人民政府", "先行抢救修缮"⟩
theorem rule_826390397154_54 (x : Request) :
    basis check_826390397154_54 x = .allowed ↔ established check_826390397154_54 x :=
  basis_iff check_826390397154_54 x
example : tests check_826390397154_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第三十条（节选）　通过公开招标方式无法确定的，可以采取邀请招标方式。
条件许可行为
-/
def check_3dc8d3147aba_30 : Rule := ⟨.may, some "通过公开招标方式无法确定的", none, "采取邀请招标方式"⟩
theorem rule_3dc8d3147aba_30 (x : Request) :
    basis check_3dc8d3147aba_30 x = .allowed ↔ established check_3dc8d3147aba_30 x :=
  basis_iff check_3dc8d3147aba_30 x
example : tests check_3dc8d3147aba_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十条（节选）　单位和个人逾期不履行行政处罚决定的，作出行政处罚决定的行政机关可以申请人民法院执行。
条件许可行为
-/
def check_3dc8d3147aba_70 : Rule := ⟨.may, some "单位和个人逾期不履行行政处罚决定的", some "作出行政处罚决定的行政机关", "申请人民法院执行"⟩
theorem rule_3dc8d3147aba_70 (x : Request) :
    basis check_3dc8d3147aba_70 x = .allowed ↔ established check_3dc8d3147aba_70 x :=
  basis_iff check_3dc8d3147aba_70 x
example : tests check_3dc8d3147aba_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三十六条（节选）　乘客对擅自提高票价或者城市通智能卡电子服务设施发生故障不能使用的，可以拒付车费。
条件许可行为
-/
def check_b5fb1aad4ce3_36 : Rule := ⟨.may, some "乘客对擅自提高票价或者城市通智能卡电子服务设施发生故障不能使用的", none, "拒付车费"⟩
theorem rule_b5fb1aad4ce3_36 (x : Request) :
    basis check_b5fb1aad4ce3_36 x = .allowed ↔ established check_b5fb1aad4ce3_36 x :=
  basis_iff check_b5fb1aad4ce3_36 x
example : tests check_b5fb1aad4ce3_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_bc0254bd9d34_44 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bc0254bd9d34_44 (x : Request) :
    basis check_bc0254bd9d34_44 x = .allowed ↔ established check_bc0254bd9d34_44 x :=
  basis_iff check_bc0254bd9d34_44 x
example : tests check_bc0254bd9d34_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第十三条（节选）　市人民政府可以依法委托有关单位对收费道路停车泊位进行日常管理和设施维护。
主体许可行为
-/
def check_cad4bcf4d01a_13 : Rule := ⟨.may, none, some "市人民政府", "依法委托有关单位对收费道路停车泊位进行日常管理和设施维护"⟩
theorem rule_cad4bcf4d01a_13 (x : Request) :
    basis check_cad4bcf4d01a_13 x = .allowed ↔ established check_cad4bcf4d01a_13 x :=
  basis_iff check_cad4bcf4d01a_13 x
example : tests check_cad4bcf4d01a_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十二条（节选）　街道办事处、乡（镇）人民政府可以依法将居家养老服务设施委托给专业组织、机构运营管理。
主体许可行为
-/
def check_4e8c88a4fc02_12 : Rule := ⟨.may, none, some "街道办事处、乡（镇）人民政府", "依法将居家养老服务设施委托给专业组织、机构运营管理"⟩
theorem rule_4e8c88a4fc02_12 (x : Request) :
    basis check_4e8c88a4fc02_12 x = .allowed ↔ established check_4e8c88a4fc02_12 x :=
  basis_iff check_4e8c88a4fc02_12 x
example : tests check_4e8c88a4fc02_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十四条（节选）　相邻行政村集中配置一处能够满足需求的，可以集中配置；
条件许可行为
-/
def check_4e8c88a4fc02_14 : Rule := ⟨.may, some "相邻行政村集中配置一处能够满足需求的", none, "集中配置"⟩
theorem rule_4e8c88a4fc02_14 (x : Request) :
    basis check_4e8c88a4fc02_14 x = .allowed ↔ established check_4e8c88a4fc02_14 x :=
  basis_iff check_4e8c88a4fc02_14 x
example : tests check_4e8c88a4fc02_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十九条（节选）　发包单位可以根据工程性质将勘察、设计、施工、采购、试运行的多项或者全部发包给一个工程总承包单位。
主体许可行为
-/
def check_8b7cb6ae18ec_19 : Rule := ⟨.may, none, some "发包单位", "根据工程性质将勘察、设计、施工、采购、试运行的多项或者全部发包给一个工程总承包单位"⟩
theorem rule_8b7cb6ae18ec_19 (x : Request) :
    basis check_8b7cb6ae18ec_19 x = .allowed ↔ established check_8b7cb6ae18ec_19 x :=
  basis_iff check_8b7cb6ae18ec_19 x
example : tests check_8b7cb6ae18ec_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十三条（节选）　总承包单位可以通过公开招标的方式选用分包工程承包单位。
主体许可行为
-/
def check_8b7cb6ae18ec_23 : Rule := ⟨.may, none, some "总承包单位", "通过公开招标的方式选用分包工程承包单位"⟩
theorem rule_8b7cb6ae18ec_23 (x : Request) :
    basis check_8b7cb6ae18ec_23 x = .allowed ↔ established check_8b7cb6ae18ec_23 x :=
  basis_iff check_8b7cb6ae18ec_23 x
example : tests check_8b7cb6ae18ec_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十条（节选）　任何组织或者个人有权投诉或者举报房地产经纪违法行为。
主体权利行使
-/
def check_149080b38a14_10 : Rule := ⟨.right, none, some "任何组织或者个人", "投诉或者举报房地产经纪违法行为"⟩
theorem rule_149080b38a14_10 (x : Request) :
    basis check_149080b38a14_10 x = .entitled ↔ established check_149080b38a14_10 x :=
  basis_iff check_149080b38a14_10 x
example : tests check_149080b38a14_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第三十条（节选）　技术合同经认定登记后，当事人可以按照国家和省的有关规定享受信贷、税收和奖励方面的优惠待遇。
条件许可行为
-/
def check_4bb0702fabce_30 : Rule := ⟨.may, some "技术合同经认定登记后", some "当事人", "按照国家和省的有关规定享受信贷、税收和奖励方面的优惠待遇"⟩
theorem rule_4bb0702fabce_30 (x : Request) :
    basis check_4bb0702fabce_30 x = .allowed ↔ established check_4bb0702fabce_30 x :=
  basis_iff check_4bb0702fabce_30 x
example : tests check_4bb0702fabce_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十九条（节选）　机关、团体、企业事业单位、其他组织和个人对档案界定及进馆档案范围有异议的，可以向档案行政管理部门申请认定。
条件许可行为
-/
def check_0dff670eab84_19 : Rule := ⟨.may, some "机关、团体、企业事业单位、其他组织和个人对档案界定及进馆档案范围有异议的", none, "向档案行政管理部门申请认定"⟩
theorem rule_0dff670eab84_19 (x : Request) :
    basis check_0dff670eab84_19 x = .allowed ↔ established check_0dff670eab84_19 x :=
  basis_iff check_0dff670eab84_19 x
example : tests check_0dff670eab84_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十一条（节选）　无能力自行进行病媒生物预防控制的，可以委托病媒生物预防控制专业机构进行。
条件许可行为
-/
def check_1f3345a79058_21 : Rule := ⟨.may, some "无能力自行进行病媒生物预防控制的", none, "委托病媒生物预防控制专业机构进行"⟩
theorem rule_1f3345a79058_21 (x : Request) :
    basis check_1f3345a79058_21 x = .allowed ↔ established check_1f3345a79058_21 x :=
  basis_iff check_1f3345a79058_21 x
example : tests check_1f3345a79058_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第二十六条（节选）　市容环卫等有关部门在监督检查过程中需要对生活垃圾分类处理数量、质量、成分和环境影响情况进行监测的，可以委托具有相应资质的第三方机构进行监测。
条件许可行为
-/
def check_c24cfc0948b1_26 : Rule := ⟨.may, some "市容环卫等有关部门在监督检查过程中需要对生活垃圾分类处理数量、质量、成分和环境影响情况进行监测的", none, "委托具有相应资质的第三方机构进行监测"⟩
theorem rule_c24cfc0948b1_26 (x : Request) :
    basis check_c24cfc0948b1_26 x = .allowed ↔ established check_c24cfc0948b1_26 x :=
  basis_iff check_c24cfc0948b1_26 x
example : tests check_c24cfc0948b1_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十六条（节选）　业主委员会有权对电梯费使用情况进行监督。
主体权利行使
-/
def check_7772e4cc1411_26 : Rule := ⟨.right, none, some "业主委员会", "对电梯费使用情况进行监督"⟩
theorem rule_7772e4cc1411_26 (x : Request) :
    basis check_7772e4cc1411_26 x = .entitled ↔ established check_7772e4cc1411_26 x :=
  basis_iff check_7772e4cc1411_26 x
example : tests check_7772e4cc1411_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第八条（节选）　市人大专门委员会、常务委员会法制工作机构可以决定单独或者联合举行听证会。
主体许可行为
-/
def check_38db80434386_8 : Rule := ⟨.may, none, some "市人大专门委员会、常务委员会法制工作机构", "决定单独或者联合举行听证会"⟩
theorem rule_38db80434386_8 (x : Request) :
    basis check_38db80434386_8 x = .allowed ↔ established check_38db80434386_8 x :=
  basis_iff check_38db80434386_8 x
example : tests check_38db80434386_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十七条（节选）　在意见相同或者相近的报名者较多时，听证会组织机构可以要求其协商后派代表参加。
条件许可行为
-/
def check_38db80434386_17 : Rule := ⟨.may, some "在意见相同或者相近的报名者较多时", some "听证会组织机构", "要求其协商后派代表参加"⟩
theorem rule_38db80434386_17 (x : Request) :
    basis check_38db80434386_17 x = .allowed ↔ established check_38db80434386_17 x :=
  basis_iff check_38db80434386_17 x
example : tests check_38db80434386_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十一条（节选）　公民、法人或者其他组织可以申请旁听听证会。
主体许可行为
-/
def check_38db80434386_21 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "申请旁听听证会"⟩
theorem rule_38db80434386_21 (x : Request) :
    basis check_38db80434386_21 x = .allowed ↔ established check_38db80434386_21 x :=
  basis_iff check_38db80434386_21 x
example : tests check_38db80434386_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十九条（节选）　听证主持人认为有必要当场口头作证的，可以准许证人参加听证；
条件许可行为
-/
def check_38db80434386_29 : Rule := ⟨.may, some "听证主持人认为有必要当场口头作证的", none, "准许证人参加听证"⟩
theorem rule_38db80434386_29 (x : Request) :
    basis check_38db80434386_29 x = .allowed ↔ established check_38db80434386_29 x :=
  basis_iff check_38db80434386_29 x
example : tests check_38db80434386_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十二条（节选）　市人民政府可以决定自行或者指定起草部门、审查部门举行听证会。
主体许可行为
-/
def check_38db80434386_42 : Rule := ⟨.may, none, some "市人民政府", "决定自行或者指定起草部门、审查部门举行听证会"⟩
theorem rule_38db80434386_42 (x : Request) :
    basis check_38db80434386_42 x = .allowed ↔ established check_38db80434386_42 x :=
  basis_iff check_38db80434386_42 x
example : tests check_38db80434386_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十九条（节选）　起草地方性法规草案时，起草部门可以依照本规定第二章规定的程序组织听证。
条件许可行为
-/
def check_38db80434386_49 : Rule := ⟨.may, some "起草地方性法规草案时", some "起草部门", "依照本规定第二章规定的程序组织听证"⟩
theorem rule_38db80434386_49 (x : Request) :
    basis check_38db80434386_49 x = .allowed ↔ established check_38db80434386_49 x :=
  basis_iff check_38db80434386_49 x
example : tests check_38db80434386_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
