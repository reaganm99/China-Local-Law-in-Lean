import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十二条（节选）　知识城实行下列财政扶持措施：（一）知识城管委会可以设立专项资金，采用补助、贷款贴息、奖励或者创业投资等方式，对符合知识城产业发展方向的重要领域、重大项目和关键技术提供财政扶持，重点建设科技基础设施、科技创新平台，设立科技支撑服务机构；（二）采取财政资助、示范性使用等方式，建立对知识城新兴产业或者初创期企业的产品和服务的消费引导机制；（三）对知识城企业生产的创新装备产品，建立使用首台(套)装备的风险补偿机制；（四）对知识城产业发展作出突出贡献的单位和个人给予一定的奖励；（五）其他符合知识城产业发展方向的财政扶持措施。
连续编号分项核对·列举事项的分项归属
-/
def check_49c462488d24_32 : Rule :=
  ⟨"知识城实行下列财政扶持措施：", .candidate, ["知识城管委会可以设立专项资金，采用补助、贷款贴息、奖励或者创业投资等方式，对符合知识城产业发展方向的重要领域、重大项目和关键技术提供财政扶持，重点建设科技基础设施、科技创新平台，设立科技支撑服务机构", "采取财政资助、示范性使用等方式，建立对知识城新兴产业或者初创期企业的产品和服务的消费引导机制", "对知识城企业生产的创新装备产品，建立使用首台(套)装备的风险补偿机制", "对知识城产业发展作出突出贡献的单位和个人给予一定的奖励", "其他符合知识城产业发展方向的财政扶持措施"]⟩
theorem rule_49c462488d24_32 (e : Evidence) :
    confirmed check_49c462488d24_32 e = true ↔ e.sameCase = true ∧ e.common check_49c462488d24_32.head = .yes ∧
      (∃ s ∈ check_49c462488d24_32.items, matched check_49c462488d24_32 e s = true) ∧
      (requiresAll check_49c462488d24_32.mode = true → ∀ s ∈ check_49c462488d24_32.items, accounted check_49c462488d24_32 e s = true) :=
  confirmed_iff check_49c462488d24_32 e
set_option maxRecDepth 4096 in
example : tests check_49c462488d24_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十五条（节选）　知识城管委会应当采取政策引导、资金资助、场租优惠、快速通道服务等措施，支持建立为知识城产业发展和科技创新服务的金融体系，为企业或者其他组织提供下列服务：（一）支持各类金融机构在知识城设立营业机构，创新金融产品和服务方式；（二）支持商业银行、保险机构等各类金融机构和小额贷款机构、担保机构等为知识城企业提供贷款、保险等各类金融及相关服务；（三）支持金融机构和其他企业在知识城设立为科技型企业服务的科技支行、小额贷款机构、融资性担保机构和再担保机构；（四）通过设立基金等方式，建立贷款风险补偿机制，为商业银行、保险机构、小额贷款机构和担保机构开展针对知识城企业的知识产权质押、信用贷款、信用保险、贸易融资、产业链融资等提供风险补偿；（五）通过企业化运作，设立创业投资引导资金和基金，采取阶段参股、跟进投资、风险补助等多种方式，引导境内外创业投资机构在知识城开展投资业务；（六）支持境内外私募股权投资机构、风险投资机构、创业投资机构等各类股权投资机构在知识城设立机构或者开展投资业务；（七）支持知识城企业上市，支持非上市企业股权转让；（八）开展科技保险服务，对在知识城投保科技保险的高科技企业给予财政扶持，组织建立创新风险转移机制；（九）其他金融服务活动。
连续编号分项核对·列举事项的分项归属
-/
def check_49c462488d24_35 : Rule :=
  ⟨"知识城管委会应当采取政策引导、资金资助、场租优惠、快速通道服务等措施，支持建立为知识城产业发展和科技创新服务的金融体系，为企业或者其他组织提供下列服务：", .candidate, ["支持各类金融机构在知识城设立营业机构，创新金融产品和服务方式", "支持商业银行、保险机构等各类金融机构和小额贷款机构、担保机构等为知识城企业提供贷款、保险等各类金融及相关服务", "支持金融机构和其他企业在知识城设立为科技型企业服务的科技支行、小额贷款机构、融资性担保机构和再担保机构", "通过设立基金等方式，建立贷款风险补偿机制，为商业银行、保险机构、小额贷款机构和担保机构开展针对知识城企业的知识产权质押、信用贷款、信用保险、贸易融资、产业链融资等提供风险补偿", "通过企业化运作，设立创业投资引导资金和基金，采取阶段参股、跟进投资、风险补助等多种方式，引导境内外创业投资机构在知识城开展投资业务", "支持境内外私募股权投资机构、风险投资机构、创业投资机构等各类股权投资机构在知识城设立机构或者开展投资业务", "支持知识城企业上市，支持非上市企业股权转让", "开展科技保险服务，对在知识城投保科技保险的高科技企业给予财政扶持，组织建立创新风险转移机制", "其他金融服务活动"]⟩
theorem rule_49c462488d24_35 (e : Evidence) :
    confirmed check_49c462488d24_35 e = true ↔ e.sameCase = true ∧ e.common check_49c462488d24_35.head = .yes ∧
      (∃ s ∈ check_49c462488d24_35.items, matched check_49c462488d24_35 e s = true) ∧
      (requiresAll check_49c462488d24_35.mode = true → ∀ s ∈ check_49c462488d24_35.items, accounted check_49c462488d24_35 e s = true) :=
  confirmed_iff check_49c462488d24_35 e
set_option maxRecDepth 4096 in
example : tests check_49c462488d24_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十二条（节选）　游人应当履行以下义务：（一）文明游园，遵守公园管理规定，不得妨碍公园管理活动；（二）维护公园环境卫生，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟蒂、口香糖及其他物品；（三）维护公园休憩环境，不得大声喧哗妨碍他人游憩；（四）注意公园安全提示，不得在非开放时间进园或者露宿，不得在非指定区域游泳、垂钓、营火、烧烤、投喂动物等；（五）未经公园管理机构允许，不得放生动物或者种植园外植物；（六）维护公园游览秩序，不得携带危险品入园，不得在禁烟区或者禁火区吸烟、使用明火，不得擅自散发宣传品、贩卖物品，不得圈占场地；（七）爱护公园财物，不得损毁花草树木，不得捕捉或者伤害动物，不得损坏各类设施、设备或者乱涂写、乱刻画；（八）不得从事其他违反法律法规和社会公序良俗的活动。
连续编号分项核对·逐项要求的履行记录
-/
def check_7f49e8eb3eca_42 : Rule :=
  ⟨"游人应当履行以下义务：", .duty, ["文明游园，遵守公园管理规定，不得妨碍公园管理活动", "维护公园环境卫生，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟蒂、口香糖及其他物品", "维护公园休憩环境，不得大声喧哗妨碍他人游憩", "注意公园安全提示，不得在非开放时间进园或者露宿，不得在非指定区域游泳、垂钓、营火、烧烤、投喂动物等", "未经公园管理机构允许，不得放生动物或者种植园外植物", "维护公园游览秩序，不得携带危险品入园，不得在禁烟区或者禁火区吸烟、使用明火，不得擅自散发宣传品、贩卖物品，不得圈占场地", "爱护公园财物，不得损毁花草树木，不得捕捉或者伤害动物，不得损坏各类设施、设备或者乱涂写、乱刻画", "不得从事其他违反法律法规和社会公序良俗的活动"]⟩
theorem rule_7f49e8eb3eca_42 (e : Evidence) :
    confirmed check_7f49e8eb3eca_42 e = true ↔ e.sameCase = true ∧ e.common check_7f49e8eb3eca_42.head = .yes ∧
      (∃ s ∈ check_7f49e8eb3eca_42.items, matched check_7f49e8eb3eca_42 e s = true) ∧
      (requiresAll check_7f49e8eb3eca_42.mode = true → ∀ s ∈ check_7f49e8eb3eca_42.items, accounted check_7f49e8eb3eca_42 e s = true) :=
  confirmed_iff check_7f49e8eb3eca_42 e
set_option maxRecDepth 4096 in
example : tests check_7f49e8eb3eca_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第六十二条（节选）　本条例中下列用语的含义是：（一）“综合公园”是指为市或者区的居民服务，有相应设施，适合于公众开展各类户外活动的规模较大的公园，包括全市性公园和区域性公园；（二）“社区公园”是指为一定居住用地范围内的居民服务，具有一定活动内容和设施的公园，包括居住区公园和小区游园；（三）“专类公园”是指具有特定内容或者形式，有一定游憩设施的公园，包括儿童公园、动物园、植物园、历史名园、风景名胜公园、游乐公园、雕塑园、盆景园、体育公园、纪念性公园等；（四）“噪声敏感建筑物”是指医院、学校、机关、科研单位、住宅等需要保持安静的建筑物。
连续编号分项核对·列举事项的分项归属
-/
def check_7f49e8eb3eca_62 : Rule :=
  ⟨"本条例中下列用语的含义是：", .candidate, ["“综合公园”是指为市或者区的居民服务，有相应设施，适合于公众开展各类户外活动的规模较大的公园，包括全市性公园和区域性公园", "“社区公园”是指为一定居住用地范围内的居民服务，具有一定活动内容和设施的公园，包括居住区公园和小区游园", "“专类公园”是指具有特定内容或者形式，有一定游憩设施的公园，包括儿童公园、动物园、植物园、历史名园、风景名胜公园、游乐公园、雕塑园、盆景园、体育公园、纪念性公园等", "“噪声敏感建筑物”是指医院、学校、机关、科研单位、住宅等需要保持安静的建筑物"]⟩
theorem rule_7f49e8eb3eca_62 (e : Evidence) :
    confirmed check_7f49e8eb3eca_62 e = true ↔ e.sameCase = true ∧ e.common check_7f49e8eb3eca_62.head = .yes ∧
      (∃ s ∈ check_7f49e8eb3eca_62.items, matched check_7f49e8eb3eca_62 e s = true) ∧
      (requiresAll check_7f49e8eb3eca_62.mode = true → ∀ s ∈ check_7f49e8eb3eca_62.items, accounted check_7f49e8eb3eca_62 e s = true) :=
  confirmed_iff check_7f49e8eb3eca_62 e
set_option maxRecDepth 4096 in
example : tests check_7f49e8eb3eca_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十四条（节选）　下列区域，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入：（一）党政机关、医院、学校和幼儿园；（二）少年宫等少年儿童活动场所；（三）博物馆、美术馆、图书馆、影剧院和体育场馆；（四）餐厅和食品商店；（五）小型出租汽车以外的公共交通工具和候车室、候机室、候船室；（六）风景区、历史名园、名胜古迹园、纪念性公园和动物园。
连续编号分项核对·列举事项的分项归属
-/
def check_c559b71113f0_24 : Rule :=
  ⟨"下列区域，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入：", .candidate, ["党政机关、医院、学校和幼儿园", "少年宫等少年儿童活动场所", "博物馆、美术馆、图书馆、影剧院和体育场馆", "餐厅和食品商店", "小型出租汽车以外的公共交通工具和候车室、候机室、候船室", "风景区、历史名园、名胜古迹园、纪念性公园和动物园"]⟩
theorem rule_c559b71113f0_24 (e : Evidence) :
    confirmed check_c559b71113f0_24 e = true ↔ e.sameCase = true ∧ e.common check_c559b71113f0_24.head = .yes ∧
      (∃ s ∈ check_c559b71113f0_24.items, matched check_c559b71113f0_24 e s = true) ∧
      (requiresAll check_c559b71113f0_24.mode = true → ∀ s ∈ check_c559b71113f0_24.items, accounted check_c559b71113f0_24 e s = true) :=
  confirmed_iff check_c559b71113f0_24 e
set_option maxRecDepth 4096 in
example : tests check_c559b71113f0_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四条（节选）　对博物馆事业作出下列突出贡献的单位或者个人，由市、区人民政府按照国家和省有关规定给予表彰、奖励：（一）设立的博物馆产生重大社会影响的；（二）在藏品征集、收藏或者保护工作中有重大贡献的；（三）在与博物馆有关的科学研究、陈列展览、宣传教育、志愿服务、文化产业发展等工作中作出显著成绩的；（四）向国有博物馆捐赠重要文物和资料的；（五）有其他突出贡献的。
连续编号分项核对·列举事项的分项归属
-/
def check_a7d4bffbd845_4 : Rule :=
  ⟨"对博物馆事业作出下列突出贡献的单位或者个人，由市、区人民政府按照国家和省有关规定给予表彰、奖励：", .candidate, ["设立的博物馆产生重大社会影响的", "在藏品征集、收藏或者保护工作中有重大贡献的", "在与博物馆有关的科学研究、陈列展览、宣传教育、志愿服务、文化产业发展等工作中作出显著成绩的", "向国有博物馆捐赠重要文物和资料的", "有其他突出贡献的"]⟩
theorem rule_a7d4bffbd845_4 (e : Evidence) :
    confirmed check_a7d4bffbd845_4 e = true ↔ e.sameCase = true ∧ e.common check_a7d4bffbd845_4.head = .yes ∧
      (∃ s ∈ check_a7d4bffbd845_4.items, matched check_a7d4bffbd845_4 e s = true) ∧
      (requiresAll check_a7d4bffbd845_4.mode = true → ∀ s ∈ check_a7d4bffbd845_4.items, accounted check_a7d4bffbd845_4 e s = true) :=
  confirmed_iff check_a7d4bffbd845_4 e
set_option maxRecDepth 4096 in
example : tests check_a7d4bffbd845_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十五条（节选）　地名标志设置和维护的责任主体，按照下列规定确定：（一）自然地理实体名称标志，由所在地的区人民政府指定的部门负责；（二）镇、村牌由镇人民政府或者街道办事处负责；（三）道路、桥梁、隧道名称标志，由该交通设施管理单位负责；（四）建筑物、住宅区及其内部道路名称标志，由建设单位或者所有权人负责；（五）公共场所、专业设施、地铁车站名称标志，由建设单位或者管理单位负责；（六）门楼号牌由公安机关负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0bddd17f4d7f_15 : Rule :=
  ⟨"地名标志设置和维护的责任主体，按照下列规定确定：", .candidate, ["自然地理实体名称标志，由所在地的区人民政府指定的部门负责", "镇、村牌由镇人民政府或者街道办事处负责", "道路、桥梁、隧道名称标志，由该交通设施管理单位负责", "建筑物、住宅区及其内部道路名称标志，由建设单位或者所有权人负责", "公共场所、专业设施、地铁车站名称标志，由建设单位或者管理单位负责", "门楼号牌由公安机关负责"]⟩
theorem rule_0bddd17f4d7f_15 (e : Evidence) :
    confirmed check_0bddd17f4d7f_15 e = true ↔ e.sameCase = true ∧ e.common check_0bddd17f4d7f_15.head = .yes ∧
      (∃ s ∈ check_0bddd17f4d7f_15.items, matched check_0bddd17f4d7f_15 e s = true) ∧
      (requiresAll check_0bddd17f4d7f_15.mode = true → ∀ s ∈ check_0bddd17f4d7f_15.items, accounted check_0bddd17f4d7f_15 e s = true) :=
  confirmed_iff check_0bddd17f4d7f_15 e
set_option maxRecDepth 4096 in
example : tests check_0bddd17f4d7f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十七条（节选）　地名标志的设置和维护责任单位，应当对所负责的地名标志进行日常巡查，发现有下列情形的，及时进行维修、更换：（一）使用非标准地名或者地名用字、拼写不规范的；（二）地名已更名，地名标志未作相应更改的；（三）倾斜、锈蚀、破损或者字迹模糊、残缺不全的；（四）设置位置不当的。
连续编号分项核对·列举事项的分项归属
-/
def check_0bddd17f4d7f_17 : Rule :=
  ⟨"地名标志的设置和维护责任单位，应当对所负责的地名标志进行日常巡查，发现有下列情形的，及时进行维修、更换：", .candidate, ["使用非标准地名或者地名用字、拼写不规范的", "地名已更名，地名标志未作相应更改的", "倾斜、锈蚀、破损或者字迹模糊、残缺不全的", "设置位置不当的"]⟩
theorem rule_0bddd17f4d7f_17 (e : Evidence) :
    confirmed check_0bddd17f4d7f_17 e = true ↔ e.sameCase = true ∧ e.common check_0bddd17f4d7f_17.head = .yes ∧
      (∃ s ∈ check_0bddd17f4d7f_17.items, matched check_0bddd17f4d7f_17 e s = true) ∧
      (requiresAll check_0bddd17f4d7f_17.mode = true → ∀ s ∈ check_0bddd17f4d7f_17.items, accounted check_0bddd17f4d7f_17 e s = true) :=
  confirmed_iff check_0bddd17f4d7f_17 e
set_option maxRecDepth 4096 in
example : tests check_0bddd17f4d7f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第八条（节选）　在法定权限内，需要进行地方立法的，下列事项只能制定地方性法规：（一）授权具有管理公共事务职能的组织实施行政处罚的；（二）涉及地方性法规才能设定的行政处罚的；（三）设定行政许可的；（四）设定行政强制措施的；（五）依法应当由地方性法规规定的其他地方立法事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c864b564e634_8 : Rule :=
  ⟨"在法定权限内，需要进行地方立法的，下列事项只能制定地方性法规：", .candidate, ["授权具有管理公共事务职能的组织实施行政处罚的", "涉及地方性法规才能设定的行政处罚的", "设定行政许可的", "设定行政强制措施的", "依法应当由地方性法规规定的其他地方立法事项"]⟩
theorem rule_c864b564e634_8 (e : Evidence) :
    confirmed check_c864b564e634_8 e = true ↔ e.sameCase = true ∧ e.common check_c864b564e634_8.head = .yes ∧
      (∃ s ∈ check_c864b564e634_8.items, matched check_c864b564e634_8 e s = true) ∧
      (requiresAll check_c864b564e634_8.mode = true → ∀ s ∈ check_c864b564e634_8.items, accounted check_c864b564e634_8 e s = true) :=
  confirmed_iff check_c864b564e634_8 e
set_option maxRecDepth 4096 in
example : tests check_c864b564e634_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三条（节选）　城中村改造应当增进社会公共利益，实现下列目标：（一）加强基础设施和公共设施建设，消除公共卫生和城市安全风险隐患；（二）提升居住品质，改善居住条件和生态环境；（三）加强历史文化保护，塑造城市特色风貌；（四）促进产业转型升级，推动新旧动能转换；（五）高效综合利用土地资源，提高土地利用效率；（六）夯实基层治理基础，提高社会综合治理水平。
连续编号分项核对·列举事项的分项归属
-/
def check_b0f3d1000090_3 : Rule :=
  ⟨"城中村改造应当增进社会公共利益，实现下列目标：", .candidate, ["加强基础设施和公共设施建设，消除公共卫生和城市安全风险隐患", "提升居住品质，改善居住条件和生态环境", "加强历史文化保护，塑造城市特色风貌", "促进产业转型升级，推动新旧动能转换", "高效综合利用土地资源，提高土地利用效率", "夯实基层治理基础，提高社会综合治理水平"]⟩
theorem rule_b0f3d1000090_3 (e : Evidence) :
    confirmed check_b0f3d1000090_3 e = true ↔ e.sameCase = true ∧ e.common check_b0f3d1000090_3.head = .yes ∧
      (∃ s ∈ check_b0f3d1000090_3.items, matched check_b0f3d1000090_3 e s = true) ∧
      (requiresAll check_b0f3d1000090_3.mode = true → ∀ s ∈ check_b0f3d1000090_3.items, accounted check_b0f3d1000090_3 e s = true) :=
  confirmed_iff check_b0f3d1000090_3 e
set_option maxRecDepth 4096 in
example : tests check_b0f3d1000090_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十八条（节选）　本条例下列用语的含义：（一）拆除新建，是指除法律、法规明确需要保留的以外，拆除全部或者大部分城中村原有建筑物、构筑物及其他地上附着物，并按照城市标准规划、重新建设和管理的全面改造；（二）整治提升，是指对不具备拆除新建条件的城中村，在维持现状建设格局基本不变的前提下，按照文明城市标准进行建筑局部拆建、改变功能、整饰修缮、完善公共服务设施和基础设施的微改造；（三）拆整结合，是指以拆除新建和整治提升相结合的混合改造。
连续编号分项核对·列举事项的分项归属
-/
def check_b0f3d1000090_38 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["拆除新建，是指除法律、法规明确需要保留的以外，拆除全部或者大部分城中村原有建筑物、构筑物及其他地上附着物，并按照城市标准规划、重新建设和管理的全面改造", "整治提升，是指对不具备拆除新建条件的城中村，在维持现状建设格局基本不变的前提下，按照文明城市标准进行建筑局部拆建、改变功能、整饰修缮、完善公共服务设施和基础设施的微改造", "拆整结合，是指以拆除新建和整治提升相结合的混合改造"]⟩
theorem rule_b0f3d1000090_38 (e : Evidence) :
    confirmed check_b0f3d1000090_38 e = true ↔ e.sameCase = true ∧ e.common check_b0f3d1000090_38.head = .yes ∧
      (∃ s ∈ check_b0f3d1000090_38.items, matched check_b0f3d1000090_38 e s = true) ∧
      (requiresAll check_b0f3d1000090_38.mode = true → ∀ s ∈ check_b0f3d1000090_38.items, accounted check_b0f3d1000090_38 e s = true) :=
  confirmed_iff check_b0f3d1000090_38 e
set_option maxRecDepth 4096 in
example : tests check_b0f3d1000090_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十六条（节选）　负有安全生产监督管理职责的部门应当将下列生产经营单位列入重点监督管理名单，实行重点监督管理：（一）存在重大危险源的生产经营单位；（二）存在重大事故隐患的生产经营单位；（三）发生过较大、重大、特别重大生产安全事故的生产经营单位；（四）负有安全生产监督管理职责的部门认为应当重点监督管理的其他生产经营单位。
连续编号分项核对·列举事项的分项归属
-/
def check_bf01e52da037_46 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当将下列生产经营单位列入重点监督管理名单，实行重点监督管理：", .candidate, ["存在重大危险源的生产经营单位", "存在重大事故隐患的生产经营单位", "发生过较大、重大、特别重大生产安全事故的生产经营单位", "负有安全生产监督管理职责的部门认为应当重点监督管理的其他生产经营单位"]⟩
theorem rule_bf01e52da037_46 (e : Evidence) :
    confirmed check_bf01e52da037_46 e = true ↔ e.sameCase = true ∧ e.common check_bf01e52da037_46.head = .yes ∧
      (∃ s ∈ check_bf01e52da037_46.items, matched check_bf01e52da037_46 e s = true) ∧
      (requiresAll check_bf01e52da037_46.mode = true → ∀ s ∈ check_bf01e52da037_46.items, accounted check_bf01e52da037_46 e s = true) :=
  confirmed_iff check_bf01e52da037_46 e
set_option maxRecDepth 4096 in
example : tests check_bf01e52da037_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十八条（节选）　工会依法履行下列职责，维护职工在劳动安全保护方面的合法权益：（一）听取并及时反映职工关于改善劳动条件、保障安全生产和职业健康权益的意见和建议；（二）参与用人单位制定或者修改有关安全生产和职业病防治的规章制度；（三）监督用人单位落实劳动安全和职业病防治措施；（四）督促、协助用人单位开展安全生产和职业病防治教育培训；（五）组织职工开展安全生产竞赛活动；（六）发动职工参与安全生产隐患排查；（七）参加职工因工伤亡事故和其他严重危害职工健康问题的调查处理，监督安全生产事故防范和整改措施的落实；（八）法律、法规规定的其他职责。
连续编号分项核对·列举事项的分项归属
-/
def check_74b8b6e1b7e0_18 : Rule :=
  ⟨"工会依法履行下列职责，维护职工在劳动安全保护方面的合法权益：", .candidate, ["听取并及时反映职工关于改善劳动条件、保障安全生产和职业健康权益的意见和建议", "参与用人单位制定或者修改有关安全生产和职业病防治的规章制度", "监督用人单位落实劳动安全和职业病防治措施", "督促、协助用人单位开展安全生产和职业病防治教育培训", "组织职工开展安全生产竞赛活动", "发动职工参与安全生产隐患排查", "参加职工因工伤亡事故和其他严重危害职工健康问题的调查处理，监督安全生产事故防范和整改措施的落实", "法律、法规规定的其他职责"]⟩
theorem rule_74b8b6e1b7e0_18 (e : Evidence) :
    confirmed check_74b8b6e1b7e0_18 e = true ↔ e.sameCase = true ∧ e.common check_74b8b6e1b7e0_18.head = .yes ∧
      (∃ s ∈ check_74b8b6e1b7e0_18.items, matched check_74b8b6e1b7e0_18 e s = true) ∧
      (requiresAll check_74b8b6e1b7e0_18.mode = true → ∀ s ∈ check_74b8b6e1b7e0_18.items, accounted check_74b8b6e1b7e0_18 e s = true) :=
  confirmed_iff check_74b8b6e1b7e0_18 e
set_option maxRecDepth 4096 in
example : tests check_74b8b6e1b7e0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十四条（节选）　责任区的责任人按照以下规定确定:（一）实行物业管理的居住区的责任区，由物业管理单位负责；（二）机关、团体、部队、学校、医院、工厂等单位的责任区，各自负责；（三）临街店铺的责任区，由经营者负责；（四）集贸市场、展览展销场所、商场、饭店等场所的责任区，由开办者或者经营单位负责；（五）文化、体育、娱乐、游览、公园、公共绿地和机场、火车站、公共汽车始末车站、码头等公共场所的责任区，由经营或者管理单位负责；（六）城市轨道交通设施、隧道、高架道路、公路、铁路的责任区，由经营或者管理单位负责；（七）珠江广州河段、河涌沿岸单位使用的岸线水域的责任区，由使用单位负责；（八）施工工地的责任区由施工单位负责，待建地的责任区由土地使用权人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_96bfb17d468d_14 : Rule :=
  ⟨"责任区的责任人按照以下规定确定:", .candidate, ["实行物业管理的居住区的责任区，由物业管理单位负责", "机关、团体、部队、学校、医院、工厂等单位的责任区，各自负责", "临街店铺的责任区，由经营者负责", "集贸市场、展览展销场所、商场、饭店等场所的责任区，由开办者或者经营单位负责", "文化、体育、娱乐、游览、公园、公共绿地和机场、火车站、公共汽车始末车站、码头等公共场所的责任区，由经营或者管理单位负责", "城市轨道交通设施、隧道、高架道路、公路、铁路的责任区，由经营或者管理单位负责", "珠江广州河段、河涌沿岸单位使用的岸线水域的责任区，由使用单位负责", "施工工地的责任区由施工单位负责，待建地的责任区由土地使用权人负责"]⟩
theorem rule_96bfb17d468d_14 (e : Evidence) :
    confirmed check_96bfb17d468d_14 e = true ↔ e.sameCase = true ∧ e.common check_96bfb17d468d_14.head = .yes ∧
      (∃ s ∈ check_96bfb17d468d_14.items, matched check_96bfb17d468d_14 e s = true) ∧
      (requiresAll check_96bfb17d468d_14.mode = true → ∀ s ∈ check_96bfb17d468d_14.items, accounted check_96bfb17d468d_14 e s = true) :=
  confirmed_iff check_96bfb17d468d_14 e
set_option maxRecDepth 4096 in
example : tests check_96bfb17d468d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十四条（节选）　房地产中介服务机构以及人员在房地产中介服务活动中不得有下列行为：（一）索取合同以外的酬金或者其他财物；（二）提供虚假材料或者隐瞒真实情况；（三）与一方当事人串通损害另一方当事人利益；（四）以诋毁其他房地产中介服务人员、机构或者支付介绍费等不正当手段争揽业务；（五）为禁止转让、抵押的房地产提供转让、抵押中介服务；（六）法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_b8ecd6139c28_24 : Rule :=
  ⟨"房地产中介服务机构以及人员在房地产中介服务活动中不得有下列行为：", .prohibited, ["索取合同以外的酬金或者其他财物", "提供虚假材料或者隐瞒真实情况", "与一方当事人串通损害另一方当事人利益", "以诋毁其他房地产中介服务人员、机构或者支付介绍费等不正当手段争揽业务", "为禁止转让、抵押的房地产提供转让、抵押中介服务", "法律、法规禁止的其他行为"]⟩
theorem rule_b8ecd6139c28_24 (e : Evidence) :
    confirmed check_b8ecd6139c28_24 e = true ↔ e.sameCase = true ∧ e.common check_b8ecd6139c28_24.head = .yes ∧
      (∃ s ∈ check_b8ecd6139c28_24.items, matched check_b8ecd6139c28_24 e s = true) ∧
      (requiresAll check_b8ecd6139c28_24.mode = true → ∀ s ∈ check_b8ecd6139c28_24.items, accounted check_b8ecd6139c28_24 e s = true) :=
  confirmed_iff check_b8ecd6139c28_24 e
set_option maxRecDepth 4096 in
example : tests check_b8ecd6139c28_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三十五条（节选）　市房地产行政主管部门工作人员在房地产中介服务管理中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）违反本条例第八条规定不按时发放备案证明的；（二）违反本条例第九条规定不进行年度检查或者不公布年度检查结果的；（三）明知房地产中介机构及人员违法经营，损害当事人利益，但不依法处罚的；（四）其他违反法律、法规的行为。
连续编号分项核对·择一事由的触发
-/
def check_b8ecd6139c28_35 : Rule :=
  ⟨"市房地产行政主管部门工作人员在房地产中介服务管理中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：", .reason, ["违反本条例第八条规定不按时发放备案证明的", "违反本条例第九条规定不进行年度检查或者不公布年度检查结果的", "明知房地产中介机构及人员违法经营，损害当事人利益，但不依法处罚的", "其他违反法律、法规的行为"]⟩
theorem rule_b8ecd6139c28_35 (e : Evidence) :
    confirmed check_b8ecd6139c28_35 e = true ↔ e.sameCase = true ∧ e.common check_b8ecd6139c28_35.head = .yes ∧
      (∃ s ∈ check_b8ecd6139c28_35.items, matched check_b8ecd6139c28_35 e s = true) ∧
      (requiresAll check_b8ecd6139c28_35.mode = true → ∀ s ∈ check_b8ecd6139c28_35.items, accounted check_b8ecd6139c28_35 e s = true) :=
  confirmed_iff check_b8ecd6139c28_35 e
set_option maxRecDepth 4096 in
example : tests check_b8ecd6139c28_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十二条（节选）　公民在本市禁止吸烟场所或者区域内发现吸烟违法行为的，可以行使下列权利：（一）要求吸烟者立即停止吸烟；（二）向该场所的经营者或者管理者投诉，要求该场所的经营者或者管理者劝导吸烟者停止吸烟；（三）对不履行控制吸烟职责的经营者或者管理者，向市爱国卫生运动委员会举报和投诉。
连续编号分项核对·列举事项的分项归属
-/
def check_6da637f67460_12 : Rule :=
  ⟨"公民在本市禁止吸烟场所或者区域内发现吸烟违法行为的，可以行使下列权利：", .candidate, ["要求吸烟者立即停止吸烟", "向该场所的经营者或者管理者投诉，要求该场所的经营者或者管理者劝导吸烟者停止吸烟", "对不履行控制吸烟职责的经营者或者管理者，向市爱国卫生运动委员会举报和投诉"]⟩
theorem rule_6da637f67460_12 (e : Evidence) :
    confirmed check_6da637f67460_12 e = true ↔ e.sameCase = true ∧ e.common check_6da637f67460_12.head = .yes ∧
      (∃ s ∈ check_6da637f67460_12.items, matched check_6da637f67460_12 e s = true) ∧
      (requiresAll check_6da637f67460_12.mode = true → ∀ s ∈ check_6da637f67460_12.items, accounted check_6da637f67460_12 e s = true) :=
  confirmed_iff check_6da637f67460_12 e
set_option maxRecDepth 4096 in
example : tests check_6da637f67460_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十八条（节选）　发展改革、工业和信息化、城市管理综合执法、交通运输等部门应当统筹推进智慧能源体系建设，以数字化推动能源高效利用，助推实现碳达峰、碳中和目标，支持能源企业及用户开展下列智慧能源建设活动：（一）电厂、加油站、加气站、加氢站等智慧化建设和改造，太阳能分布式光伏发电、风光互补路灯等建设；（二）电网、配电、燃气管网等企业智能系统配置，电网、燃气管网智慧化建设和改造；（三）电力、热力、冷力、燃气等用户或者第三方机构配置负荷侧智慧终端设备；（四）第三方机构在负荷侧中心开展区域智慧能源综合服务；（五）电源、电网、负荷侧储能设施的建设与智慧联通；（六）主要能源企业、重点用能单位和区域智慧能源管理信息系统建设。
连续编号分项核对·列举事项的分项归属
-/
def check_7fd2a85a6232_58 : Rule :=
  ⟨"发展改革、工业和信息化、城市管理综合执法、交通运输等部门应当统筹推进智慧能源体系建设，以数字化推动能源高效利用，助推实现碳达峰、碳中和目标，支持能源企业及用户开展下列智慧能源建设活动：", .candidate, ["电厂、加油站、加气站、加氢站等智慧化建设和改造，太阳能分布式光伏发电、风光互补路灯等建设", "电网、配电、燃气管网等企业智能系统配置，电网、燃气管网智慧化建设和改造", "电力、热力、冷力、燃气等用户或者第三方机构配置负荷侧智慧终端设备", "第三方机构在负荷侧中心开展区域智慧能源综合服务", "电源、电网、负荷侧储能设施的建设与智慧联通", "主要能源企业、重点用能单位和区域智慧能源管理信息系统建设"]⟩
theorem rule_7fd2a85a6232_58 (e : Evidence) :
    confirmed check_7fd2a85a6232_58 e = true ↔ e.sameCase = true ∧ e.common check_7fd2a85a6232_58.head = .yes ∧
      (∃ s ∈ check_7fd2a85a6232_58.items, matched check_7fd2a85a6232_58 e s = true) ∧
      (requiresAll check_7fd2a85a6232_58.mode = true → ∀ s ∈ check_7fd2a85a6232_58.items, accounted check_7fd2a85a6232_58 e s = true) :=
  confirmed_iff check_7fd2a85a6232_58 e
set_option maxRecDepth 4096 in
example : tests check_7fd2a85a6232_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十九条（节选）　不可移动文物按照下列规定确定保护管理责任人：（一）不可移动文物为国有的，其使用人为保护管理责任人；（二）不可移动文物为非国有的，其所有人为保护管理责任人；（三）不可移动文物所有人不明确、国有不可移动文物无使用人或者使用人不明确的，由所在地的区文物行政主管部门指定保护管理责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_e055e87aa3da_19 : Rule :=
  ⟨"不可移动文物按照下列规定确定保护管理责任人：", .candidate, ["不可移动文物为国有的，其使用人为保护管理责任人", "不可移动文物为非国有的，其所有人为保护管理责任人", "不可移动文物所有人不明确、国有不可移动文物无使用人或者使用人不明确的，由所在地的区文物行政主管部门指定保护管理责任人"]⟩
theorem rule_e055e87aa3da_19 (e : Evidence) :
    confirmed check_e055e87aa3da_19 e = true ↔ e.sameCase = true ∧ e.common check_e055e87aa3da_19.head = .yes ∧
      (∃ s ∈ check_e055e87aa3da_19.items, matched check_e055e87aa3da_19 e s = true) ∧
      (requiresAll check_e055e87aa3da_19.mode = true → ∀ s ∈ check_e055e87aa3da_19.items, accounted check_e055e87aa3da_19 e s = true) :=
  confirmed_iff check_e055e87aa3da_19 e
set_option maxRecDepth 4096 in
example : tests check_e055e87aa3da_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十四条（节选）　学校、幼儿园及其教职员工不得对未成年学生实施下列行为：（一）强迫或者变相强迫未成年学生购买商品、教学辅助材料或者捐款捐物；（二）索要、变相索要或者收受财物；（三）以罚款手段惩处未成年学生；（四）组织未成年学生参与商业性活动；（五）法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_d166b0c88325_24 : Rule :=
  ⟨"学校、幼儿园及其教职员工不得对未成年学生实施下列行为：", .prohibited, ["强迫或者变相强迫未成年学生购买商品、教学辅助材料或者捐款捐物", "索要、变相索要或者收受财物", "以罚款手段惩处未成年学生", "组织未成年学生参与商业性活动", "法律、法规禁止的其他行为"]⟩
theorem rule_d166b0c88325_24 (e : Evidence) :
    confirmed check_d166b0c88325_24 e = true ↔ e.sameCase = true ∧ e.common check_d166b0c88325_24.head = .yes ∧
      (∃ s ∈ check_d166b0c88325_24.items, matched check_d166b0c88325_24 e s = true) ∧
      (requiresAll check_d166b0c88325_24.mode = true → ∀ s ∈ check_d166b0c88325_24.items, accounted check_d166b0c88325_24 e s = true) :=
  confirmed_iff check_d166b0c88325_24 e
set_option maxRecDepth 4096 in
example : tests check_d166b0c88325_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十条（节选）　居民委员会、村民委员会应当开展下列未成年人保护工作：（一）配合、协助学校、少年宫、儿童活动中心等单位在本社区、本村开展有益于未成年人身心健康成长的活动，提供便利和帮助；（二）督促家庭和协助学校防止义务教育阶段的学生辍学；（三）帮助缺乏教育能力的家庭教育未成年人；（四）制止父母或者其他监护人不依法履行监护责任或者侵害未成年人合法权益的行为；（五）对本社区、本村留守儿童的学习、生活给予必要的关心和帮助；（六）配合公安机关、社区矫正机构、学校和家庭对有违法和轻微犯罪行为的未成年人进行帮扶教育。
连续编号分项核对·列举事项的分项归属
-/
def check_d166b0c88325_40 : Rule :=
  ⟨"居民委员会、村民委员会应当开展下列未成年人保护工作：", .candidate, ["配合、协助学校、少年宫、儿童活动中心等单位在本社区、本村开展有益于未成年人身心健康成长的活动，提供便利和帮助", "督促家庭和协助学校防止义务教育阶段的学生辍学", "帮助缺乏教育能力的家庭教育未成年人", "制止父母或者其他监护人不依法履行监护责任或者侵害未成年人合法权益的行为", "对本社区、本村留守儿童的学习、生活给予必要的关心和帮助", "配合公安机关、社区矫正机构、学校和家庭对有违法和轻微犯罪行为的未成年人进行帮扶教育"]⟩
theorem rule_d166b0c88325_40 (e : Evidence) :
    confirmed check_d166b0c88325_40 e = true ↔ e.sameCase = true ∧ e.common check_d166b0c88325_40.head = .yes ∧
      (∃ s ∈ check_d166b0c88325_40.items, matched check_d166b0c88325_40 e s = true) ∧
      (requiresAll check_d166b0c88325_40.mode = true → ∀ s ∈ check_d166b0c88325_40.items, accounted check_d166b0c88325_40 e s = true) :=
  confirmed_iff check_d166b0c88325_40 e
set_option maxRecDepth 4096 in
example : tests check_d166b0c88325_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十五条（节选）　符合下列条件的残疾人，其非本市户籍配偶、未成年子女申请入户的，公安机关应当优先办理，并且减免有关费用：（一）具有本市户籍；（二）属于晚婚；（三）符合国家计划生育法律法规；（四）一、二级残疾人结婚满两年，三、四级残疾人结婚满四年。
连续编号分项核对·列举事项的分项归属
-/
def check_44d37c6babfb_35 : Rule :=
  ⟨"符合下列条件的残疾人，其非本市户籍配偶、未成年子女申请入户的，公安机关应当优先办理，并且减免有关费用：", .candidate, ["具有本市户籍", "属于晚婚", "符合国家计划生育法律法规", "一、二级残疾人结婚满两年，三、四级残疾人结婚满四年"]⟩
theorem rule_44d37c6babfb_35 (e : Evidence) :
    confirmed check_44d37c6babfb_35 e = true ↔ e.sameCase = true ∧ e.common check_44d37c6babfb_35.head = .yes ∧
      (∃ s ∈ check_44d37c6babfb_35.items, matched check_44d37c6babfb_35 e s = true) ∧
      (requiresAll check_44d37c6babfb_35.mode = true → ∀ s ∈ check_44d37c6babfb_35.items, accounted check_44d37c6babfb_35 e s = true) :=
  confirmed_iff check_44d37c6babfb_35 e
set_option maxRecDepth 4096 in
example : tests check_44d37c6babfb_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五十九条（节选）　本条例所称贫困残疾人或者贫困家庭是指领取了下列任何一项证明的残疾人或者残疾人家庭：（一）《广州市城镇居民最低生活保障金领取证》；（二）《广州市农村村民最低生活保障金领取证》；（三）《广州市低收入困难家庭证》。
连续编号分项核对·列举事项的分项归属
-/
def check_44d37c6babfb_59 : Rule :=
  ⟨"本条例所称贫困残疾人或者贫困家庭是指领取了下列任何一项证明的残疾人或者残疾人家庭：", .candidate, ["《广州市城镇居民最低生活保障金领取证》", "《广州市农村村民最低生活保障金领取证》", "《广州市低收入困难家庭证》"]⟩
theorem rule_44d37c6babfb_59 (e : Evidence) :
    confirmed check_44d37c6babfb_59 e = true ↔ e.sameCase = true ∧ e.common check_44d37c6babfb_59.head = .yes ∧
      (∃ s ∈ check_44d37c6babfb_59.items, matched check_44d37c6babfb_59 e s = true) ∧
      (requiresAll check_44d37c6babfb_59.mode = true → ∀ s ∈ check_44d37c6babfb_59.items, accounted check_44d37c6babfb_59 e s = true) :=
  confirmed_iff check_44d37c6babfb_59 e
set_option maxRecDepth 4096 in
example : tests check_44d37c6babfb_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十三条（节选）　湿地公园实行分区管理，根据湿地主要功能划分为以下区域：（一）湿地保育区，除开展保护、监测等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动；（二）恢复重建区，仅能开展培育和修复湿地的相关活动；（三）宣教展示区，在环境承载能力范围内可以开展以生态展示、科普教育为主的活动；（四）合理利用区，可以开展不损害湿地生态系统功能的生态旅游等活动；（五）管理服务区，可以开展不损害湿地生态系统功能的管理、接待和服务等活动。
连续编号分项核对·列举事项的分项归属
-/
def check_67d15eb20b3b_23 : Rule :=
  ⟨"湿地公园实行分区管理，根据湿地主要功能划分为以下区域：", .candidate, ["湿地保育区，除开展保护、监测等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动", "恢复重建区，仅能开展培育和修复湿地的相关活动", "宣教展示区，在环境承载能力范围内可以开展以生态展示、科普教育为主的活动", "合理利用区，可以开展不损害湿地生态系统功能的生态旅游等活动", "管理服务区，可以开展不损害湿地生态系统功能的管理、接待和服务等活动"]⟩
theorem rule_67d15eb20b3b_23 (e : Evidence) :
    confirmed check_67d15eb20b3b_23 e = true ↔ e.sameCase = true ∧ e.common check_67d15eb20b3b_23.head = .yes ∧
      (∃ s ∈ check_67d15eb20b3b_23.items, matched check_67d15eb20b3b_23 e s = true) ∧
      (requiresAll check_67d15eb20b3b_23.mode = true → ∀ s ∈ check_67d15eb20b3b_23.items, accounted check_67d15eb20b3b_23 e s = true) :=
  confirmed_iff check_67d15eb20b3b_23 e
set_option maxRecDepth 4096 in
example : tests check_67d15eb20b3b_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十条（节选）　任何单位和个人不得在湿地保护范围内非法从事以下活动：（一）围垦、开垦、填埋湿地；（二）挖塘、采砂、取土、烧荒；（三）排放湿地水资源，或者修建阻水、排水设施；（四）采集重点保护的野生植物；（五）采伐树木；（六）捕猎保护的野生动物或者捡拾鸟蛋；（七）引进、放生外来生物物种。
连续编号分项核对·列举事项的分项归属
-/
def check_67d15eb20b3b_30 : Rule :=
  ⟨"任何单位和个人不得在湿地保护范围内非法从事以下活动：", .candidate, ["围垦、开垦、填埋湿地", "挖塘、采砂、取土、烧荒", "排放湿地水资源，或者修建阻水、排水设施", "采集重点保护的野生植物", "采伐树木", "捕猎保护的野生动物或者捡拾鸟蛋", "引进、放生外来生物物种"]⟩
theorem rule_67d15eb20b3b_30 (e : Evidence) :
    confirmed check_67d15eb20b3b_30 e = true ↔ e.sameCase = true ∧ e.common check_67d15eb20b3b_30.head = .yes ∧
      (∃ s ∈ check_67d15eb20b3b_30.items, matched check_67d15eb20b3b_30 e s = true) ∧
      (requiresAll check_67d15eb20b3b_30.mode = true → ∀ s ∈ check_67d15eb20b3b_30.items, accounted check_67d15eb20b3b_30 e s = true) :=
  confirmed_iff check_67d15eb20b3b_30 e
set_option maxRecDepth 4096 in
example : tests check_67d15eb20b3b_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十九条（节选）　市人民政府可以根据大气污染防治需要，依法采取以下措施：（一）逐步淘汰高排放车辆；（二）合理控制燃油、燃气机动车保有量；（三）限制燃油、燃气机动车通行等其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_369481497de3_29 : Rule :=
  ⟨"市人民政府可以根据大气污染防治需要，依法采取以下措施：", .candidate, ["逐步淘汰高排放车辆", "合理控制燃油、燃气机动车保有量", "限制燃油、燃气机动车通行等其他措施"]⟩
theorem rule_369481497de3_29 (e : Evidence) :
    confirmed check_369481497de3_29 e = true ↔ e.sameCase = true ∧ e.common check_369481497de3_29.head = .yes ∧
      (∃ s ∈ check_369481497de3_29.items, matched check_369481497de3_29 e s = true) ∧
      (requiresAll check_369481497de3_29.mode = true → ∀ s ∈ check_369481497de3_29.items, accounted check_369481497de3_29 e s = true) :=
  confirmed_iff check_369481497de3_29 e
set_option maxRecDepth 4096 in
example : tests check_369481497de3_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三条（节选）　生活垃圾分为以下四类：（一）可回收物，是指适宜回收和可循环再利用的物品；（二）餐厨垃圾，是指餐饮垃圾、废弃食用油脂、家庭厨余垃圾以及废弃的蔬菜、瓜果等有机易腐垃圾；（三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的物质；（四）其他垃圾，是指除前三项以外的生活垃圾。
连续编号分项核对·列举事项的分项归属
-/
def check_b0306e9adc9d_3 : Rule :=
  ⟨"生活垃圾分为以下四类：", .candidate, ["可回收物，是指适宜回收和可循环再利用的物品", "餐厨垃圾，是指餐饮垃圾、废弃食用油脂、家庭厨余垃圾以及废弃的蔬菜、瓜果等有机易腐垃圾", "有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的物质", "其他垃圾，是指除前三项以外的生活垃圾"]⟩
theorem rule_b0306e9adc9d_3 (e : Evidence) :
    confirmed check_b0306e9adc9d_3 e = true ↔ e.sameCase = true ∧ e.common check_b0306e9adc9d_3.head = .yes ∧
      (∃ s ∈ check_b0306e9adc9d_3.items, matched check_b0306e9adc9d_3 e s = true) ∧
      (requiresAll check_b0306e9adc9d_3.mode = true → ∀ s ∈ check_b0306e9adc9d_3.items, accounted check_b0306e9adc9d_3 e s = true) :=
  confirmed_iff check_b0306e9adc9d_3 e
set_option maxRecDepth 4096 in
example : tests check_b0306e9adc9d_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十七条（节选）　生活垃圾应当采取下列方式进行分类处置：（一）有害垃圾由具有危险废物处置经营许可证的单位进行无害化处置；（二）可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置；（三）废弃食用油脂由特许经营企业进行处置；（四）餐饮垃圾由特许经营企业进行处置或者按规定就近就地自行处置；（五）厨余垃圾以及集贸市场、超市的有机易腐垃圾由具有经营许可证的处置单位进行处置或者按规定就近就地自行处置；（六）其他垃圾由具有经营许可证的处置单位进行无害化焚烧，超过无害化焚烧能力或者因紧急情况不能焚烧的，可以进行应急卫生填埋。
连续编号分项核对·逐项要求的履行记录
-/
def check_b0306e9adc9d_27 : Rule :=
  ⟨"生活垃圾应当采取下列方式进行分类处置：", .duty, ["有害垃圾由具有危险废物处置经营许可证的单位进行无害化处置", "可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置", "废弃食用油脂由特许经营企业进行处置", "餐饮垃圾由特许经营企业进行处置或者按规定就近就地自行处置", "厨余垃圾以及集贸市场、超市的有机易腐垃圾由具有经营许可证的处置单位进行处置或者按规定就近就地自行处置", "其他垃圾由具有经营许可证的处置单位进行无害化焚烧，超过无害化焚烧能力或者因紧急情况不能焚烧的，可以进行应急卫生填埋"]⟩
theorem rule_b0306e9adc9d_27 (e : Evidence) :
    confirmed check_b0306e9adc9d_27 e = true ↔ e.sameCase = true ∧ e.common check_b0306e9adc9d_27.head = .yes ∧
      (∃ s ∈ check_b0306e9adc9d_27.items, matched check_b0306e9adc9d_27 e s = true) ∧
      (requiresAll check_b0306e9adc9d_27.mode = true → ∀ s ∈ check_b0306e9adc9d_27.items, accounted check_b0306e9adc9d_27 e s = true) :=
  confirmed_iff check_b0306e9adc9d_27 e
set_option maxRecDepth 4096 in
example : tests check_b0306e9adc9d_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第六十三条（节选）　本条例下列用语的含义：（一）低值可回收物，是指本身具有一定循环利用价值，在垃圾投放过程中容易混入其他类别生活垃圾，单纯依靠市场调节难以有效回收，需要经过规模化回收处理才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物；（二）再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够重新获得使用价值的各种废弃物，包括生活垃圾中的可回收物；（三）餐饮垃圾，是指餐饮垃圾产生者在食品生产经营活动中产生的食物残余、食品加工废料、过期食品等；（四）废弃食用油脂，是指在食品生产经营过程中产生的不符合食品安全标准的动植物油脂、从餐饮垃圾中提炼的油脂，以及含油脂废水经油水分离器或者隔油池分离处理后产生的油脂；（五）厨余垃圾，是指居民在家庭中产生的菜帮菜叶、瓜果皮核、剩菜剩饭、废弃食物等易腐性垃圾；（六）餐饮垃圾产生者，是指通过即时加工制作、商业销售和服务性劳动等手段，向消费者提供食品的生产经营者，包括餐馆、小食店、快餐店、食堂及提供食品消费的商场、超市等。
连续编号分项核对·列举事项的分项归属
-/
def check_b0306e9adc9d_63 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["低值可回收物，是指本身具有一定循环利用价值，在垃圾投放过程中容易混入其他类别生活垃圾，单纯依靠市场调节难以有效回收，需要经过规模化回收处理才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物", "再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够重新获得使用价值的各种废弃物，包括生活垃圾中的可回收物", "餐饮垃圾，是指餐饮垃圾产生者在食品生产经营活动中产生的食物残余、食品加工废料、过期食品等", "废弃食用油脂，是指在食品生产经营过程中产生的不符合食品安全标准的动植物油脂、从餐饮垃圾中提炼的油脂，以及含油脂废水经油水分离器或者隔油池分离处理后产生的油脂", "厨余垃圾，是指居民在家庭中产生的菜帮菜叶、瓜果皮核、剩菜剩饭、废弃食物等易腐性垃圾", "餐饮垃圾产生者，是指通过即时加工制作、商业销售和服务性劳动等手段，向消费者提供食品的生产经营者，包括餐馆、小食店、快餐店、食堂及提供食品消费的商场、超市等"]⟩
theorem rule_b0306e9adc9d_63 (e : Evidence) :
    confirmed check_b0306e9adc9d_63 e = true ↔ e.sameCase = true ∧ e.common check_b0306e9adc9d_63.head = .yes ∧
      (∃ s ∈ check_b0306e9adc9d_63.items, matched check_b0306e9adc9d_63 e s = true) ∧
      (requiresAll check_b0306e9adc9d_63.mode = true → ∀ s ∈ check_b0306e9adc9d_63.items, accounted check_b0306e9adc9d_63 e s = true) :=
  confirmed_iff check_b0306e9adc9d_63 e
set_option maxRecDepth 4096 in
example : tests check_b0306e9adc9d_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十四条（节选）　行政机关按照属地管辖的原则，对下列矛盾纠纷进行调解：（一）法律、法规、规章规定可以调解的行政机关与个人、法人或者其他组织之间产生的行政争议；（二）法律、法规、规章规定应当由行政机关裁决或者调处的民事纠纷；（三）个人、法人或者其他组织之间产生的与行政管理有直接关系的民事纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_ebb6bed89426_24 : Rule :=
  ⟨"行政机关按照属地管辖的原则，对下列矛盾纠纷进行调解：", .candidate, ["法律、法规、规章规定可以调解的行政机关与个人、法人或者其他组织之间产生的行政争议", "法律、法规、规章规定应当由行政机关裁决或者调处的民事纠纷", "个人、法人或者其他组织之间产生的与行政管理有直接关系的民事纠纷"]⟩
theorem rule_ebb6bed89426_24 (e : Evidence) :
    confirmed check_ebb6bed89426_24 e = true ↔ e.sameCase = true ∧ e.common check_ebb6bed89426_24.head = .yes ∧
      (∃ s ∈ check_ebb6bed89426_24.items, matched check_ebb6bed89426_24 e s = true) ∧
      (requiresAll check_ebb6bed89426_24.mode = true → ∀ s ∈ check_ebb6bed89426_24.items, accounted check_ebb6bed89426_24 e s = true) :=
  confirmed_iff check_ebb6bed89426_24 e
set_option maxRecDepth 4096 in
example : tests check_ebb6bed89426_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十二条（节选）　下列人员参加本市城乡居民社会医疗保险，享受相应的城乡居民社会医疗保险待遇：（一）本市各类学校全日制在校学生；（二）具有本市户籍的学龄前儿童、灵活就业人员、非从业人员、农村居民以及其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_c44b958f285e_12 : Rule :=
  ⟨"下列人员参加本市城乡居民社会医疗保险，享受相应的城乡居民社会医疗保险待遇：", .candidate, ["本市各类学校全日制在校学生", "具有本市户籍的学龄前儿童、灵活就业人员、非从业人员、农村居民以及其他人员"]⟩
theorem rule_c44b958f285e_12 (e : Evidence) :
    confirmed check_c44b958f285e_12 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_12.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_12.items, matched check_c44b958f285e_12 e s = true) ∧
      (requiresAll check_c44b958f285e_12.mode = true → ∀ s ∈ check_c44b958f285e_12.items, accounted check_c44b958f285e_12 e s = true) :=
  confirmed_iff check_c44b958f285e_12 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十六条（节选）　参加职工社会医疗保险的人员建立的个人账户，其资金来源包括：（一）按照规定的比例划入个人账户的社会医疗保险费；（二）个人账户存储额的利息；（三）其他依法纳入个人账户的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_c44b958f285e_16 : Rule :=
  ⟨"参加职工社会医疗保险的人员建立的个人账户，其资金来源包括：", .candidate, ["按照规定的比例划入个人账户的社会医疗保险费", "个人账户存储额的利息", "其他依法纳入个人账户的资金"]⟩
theorem rule_c44b958f285e_16 (e : Evidence) :
    confirmed check_c44b958f285e_16 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_16.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_16.items, matched check_c44b958f285e_16 e s = true) ∧
      (requiresAll check_c44b958f285e_16.mode = true → ∀ s ∈ check_c44b958f285e_16.items, accounted check_c44b958f285e_16 e s = true) :=
  confirmed_iff check_c44b958f285e_16 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十七条（节选）　参加职工社会医疗保险的人员可以使用个人账户的资金支付本人或者其直系亲属的下列费用：（一）在本市定点医疗机构就医发生的应当由个人负担的医疗费用；（二）在本市定点医疗机构预防接种和体检的费用；（三）在本市定点零售药店购买药品的费用；（四）个人需补交的社会医疗保险费用；（五）其他符合国家、省、本市规定的医药费用。
连续编号分项核对·列举事项的分项归属
-/
def check_c44b958f285e_17 : Rule :=
  ⟨"参加职工社会医疗保险的人员可以使用个人账户的资金支付本人或者其直系亲属的下列费用：", .candidate, ["在本市定点医疗机构就医发生的应当由个人负担的医疗费用", "在本市定点医疗机构预防接种和体检的费用", "在本市定点零售药店购买药品的费用", "个人需补交的社会医疗保险费用", "其他符合国家、省、本市规定的医药费用"]⟩
theorem rule_c44b958f285e_17 (e : Evidence) :
    confirmed check_c44b958f285e_17 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_17.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_17.items, matched check_c44b958f285e_17 e s = true) ∧
      (requiresAll check_c44b958f285e_17.mode = true → ∀ s ∈ check_c44b958f285e_17.items, accounted check_c44b958f285e_17 e s = true) :=
  confirmed_iff check_c44b958f285e_17 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第三十九条（节选）　用人单位或者个人不得有下列骗取社会医疗保险待遇的行为：（一）伪造劳动关系或者冒用他人个人资料参加社会医疗保险；（二）冒用、伪造参保人员身份或者社会医疗保险有关凭证在定点医疗机构和定点零售药店就医购药；（三）伪造、变造票据或者有关证明材料，骗取社会医疗保险待遇；（四）将个人社会医疗保险凭证出借给他人使用，或者通过有偿转让诊疗凭证、结算单据，进行社会医疗保险费用结算；（五）变卖使用社会医疗保险基金所得药品或者医用材料；（六）使用个人账户资金支付非医疗费用或者套取个人账户中的现金；（七）以其他手段骗取社会医疗保险待遇的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c44b958f285e_39 : Rule :=
  ⟨"用人单位或者个人不得有下列骗取社会医疗保险待遇的行为：", .prohibited, ["伪造劳动关系或者冒用他人个人资料参加社会医疗保险", "冒用、伪造参保人员身份或者社会医疗保险有关凭证在定点医疗机构和定点零售药店就医购药", "伪造、变造票据或者有关证明材料，骗取社会医疗保险待遇", "将个人社会医疗保险凭证出借给他人使用，或者通过有偿转让诊疗凭证、结算单据，进行社会医疗保险费用结算", "变卖使用社会医疗保险基金所得药品或者医用材料", "使用个人账户资金支付非医疗费用或者套取个人账户中的现金", "以其他手段骗取社会医疗保险待遇的行为"]⟩
theorem rule_c44b958f285e_39 (e : Evidence) :
    confirmed check_c44b958f285e_39 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_39.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_39.items, matched check_c44b958f285e_39 e s = true) ∧
      (requiresAll check_c44b958f285e_39.mode = true → ∀ s ∈ check_c44b958f285e_39.items, accounted check_c44b958f285e_39 e s = true) :=
  confirmed_iff check_c44b958f285e_39 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十六条（节选）　工商、民政、教育行政管理部门和机构编制管理机关、公安机关应当按照市人民政府信息共享要求，及时向全市统一的信息共享平台提供与社会医疗保险有关的下列信息：（一）用人单位成立、终止的信息；（二）个人出生、死亡的信息；（三）个人户口登记、迁移、注销的信息；（四）在校学生入学、毕业的信息；（五）法律、法规规定的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_c44b958f285e_46 : Rule :=
  ⟨"工商、民政、教育行政管理部门和机构编制管理机关、公安机关应当按照市人民政府信息共享要求，及时向全市统一的信息共享平台提供与社会医疗保险有关的下列信息：", .candidate, ["用人单位成立、终止的信息", "个人出生、死亡的信息", "个人户口登记、迁移、注销的信息", "在校学生入学、毕业的信息", "法律、法规规定的其他信息"]⟩
theorem rule_c44b958f285e_46 (e : Evidence) :
    confirmed check_c44b958f285e_46 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_46.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_46.items, matched check_c44b958f285e_46 e s = true) ∧
      (requiresAll check_c44b958f285e_46.mode = true → ∀ s ∈ check_c44b958f285e_46.items, accounted check_c44b958f285e_46 e s = true) :=
  confirmed_iff check_c44b958f285e_46 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十八条（节选）　社会医疗保险基金来源包括：（一）用人单位和个人缴纳的社会医疗保险费；（二）各级人民政府的补贴；（三）按规定收取的滞纳金；（四）基金的利息；（五）其他合法收入。
连续编号分项核对·列举事项的分项归属
-/
def check_c44b958f285e_48 : Rule :=
  ⟨"社会医疗保险基金来源包括：", .candidate, ["用人单位和个人缴纳的社会医疗保险费", "各级人民政府的补贴", "按规定收取的滞纳金", "基金的利息", "其他合法收入"]⟩
theorem rule_c44b958f285e_48 (e : Evidence) :
    confirmed check_c44b958f285e_48 e = true ↔ e.sameCase = true ∧ e.common check_c44b958f285e_48.head = .yes ∧
      (∃ s ∈ check_c44b958f285e_48.items, matched check_c44b958f285e_48 e s = true) ∧
      (requiresAll check_c44b958f285e_48.mode = true → ∀ s ∈ check_c44b958f285e_48.items, accounted check_c44b958f285e_48 e s = true) :=
  confirmed_iff check_c44b958f285e_48 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十四条（节选）　鼓励和支持动物保护协会、动物学会、基金会等社会组织、企业事业单位、志愿者开展下列活动：（一）禁止滥食野生动物的宣传教育；（二）协助各级人民政府及其有关部门开展禁止滥食野生动物相关活动；（三）为开展禁止滥食野生动物活动提供资金或者技术支持；（四）与禁止滥食野生动物有关的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_3a5b581ffc8d_14 : Rule :=
  ⟨"鼓励和支持动物保护协会、动物学会、基金会等社会组织、企业事业单位、志愿者开展下列活动：", .candidate, ["禁止滥食野生动物的宣传教育", "协助各级人民政府及其有关部门开展禁止滥食野生动物相关活动", "为开展禁止滥食野生动物活动提供资金或者技术支持", "与禁止滥食野生动物有关的其他活动"]⟩
theorem rule_3a5b581ffc8d_14 (e : Evidence) :
    confirmed check_3a5b581ffc8d_14 e = true ↔ e.sameCase = true ∧ e.common check_3a5b581ffc8d_14.head = .yes ∧
      (∃ s ∈ check_3a5b581ffc8d_14.items, matched check_3a5b581ffc8d_14 e s = true) ∧
      (requiresAll check_3a5b581ffc8d_14.mode = true → ∀ s ∈ check_3a5b581ffc8d_14.items, accounted check_3a5b581ffc8d_14 e s = true) :=
  confirmed_iff check_3a5b581ffc8d_14 e
set_option maxRecDepth 4096 in
example : tests check_3a5b581ffc8d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十三条（节选）　符合下列条件的科普场所，可以向市社会科学界联合会申请认定为广州市社会科学普及基地：（一）属于人文社会科学研究、宣传单位，包括社会科学研究机构、历史文化场馆以及其他具备社会科学普及功能的机构或者场所；（二）具有能够开展社会科学普及活动的场地，具备进行社会科学普及所需要的硬件和软件，能够向公众开放；（三）配有专职或者兼职社会科学普及工作者；（四）能够根据自身特点和优势面向公众开展一定数量和规模的社会科学普及活动；（五）能够每年根据需要投入相应的经费用于社会科学普及活动和相关设施的更新。
连续编号分项核对·列举事项的分项归属
-/
def check_4b067e99f7ea_23 : Rule :=
  ⟨"符合下列条件的科普场所，可以向市社会科学界联合会申请认定为广州市社会科学普及基地：", .candidate, ["属于人文社会科学研究、宣传单位，包括社会科学研究机构、历史文化场馆以及其他具备社会科学普及功能的机构或者场所", "具有能够开展社会科学普及活动的场地，具备进行社会科学普及所需要的硬件和软件，能够向公众开放", "配有专职或者兼职社会科学普及工作者", "能够根据自身特点和优势面向公众开展一定数量和规模的社会科学普及活动", "能够每年根据需要投入相应的经费用于社会科学普及活动和相关设施的更新"]⟩
theorem rule_4b067e99f7ea_23 (e : Evidence) :
    confirmed check_4b067e99f7ea_23 e = true ↔ e.sameCase = true ∧ e.common check_4b067e99f7ea_23.head = .yes ∧
      (∃ s ∈ check_4b067e99f7ea_23.items, matched check_4b067e99f7ea_23 e s = true) ∧
      (requiresAll check_4b067e99f7ea_23.mode = true → ∀ s ∈ check_4b067e99f7ea_23.items, accounted check_4b067e99f7ea_23 e s = true) :=
  confirmed_iff check_4b067e99f7ea_23 e
set_option maxRecDepth 4096 in
example : tests check_4b067e99f7ea_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第二条（节选）　本条例所称国家机关和有关单位的工作人员，是指下列人员：（一）国家机关、国有公司、企业、事业单位和人民团体中从事公务的人员；（二）国家机关、国有公司、企业和事业单位委派到非国有企业、事业单位、社会团体从事公务的人员；（三）其他依照法律从事公务的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_d5f65e098446_2 : Rule :=
  ⟨"本条例所称国家机关和有关单位的工作人员，是指下列人员：", .candidate, ["国家机关、国有公司、企业、事业单位和人民团体中从事公务的人员", "国家机关、国有公司、企业和事业单位委派到非国有企业、事业单位、社会团体从事公务的人员", "其他依照法律从事公务的人员"]⟩
theorem rule_d5f65e098446_2 (e : Evidence) :
    confirmed check_d5f65e098446_2 e = true ↔ e.sameCase = true ∧ e.common check_d5f65e098446_2.head = .yes ∧
      (∃ s ∈ check_d5f65e098446_2.items, matched check_d5f65e098446_2 e s = true) ∧
      (requiresAll check_d5f65e098446_2.mode = true → ∀ s ∈ check_d5f65e098446_2.items, accounted check_d5f65e098446_2 e s = true) :=
  confirmed_iff check_d5f65e098446_2 e
set_option maxRecDepth 4096 in
example : tests check_d5f65e098446_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
