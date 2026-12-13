import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第四十九条（节选）　依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立以中医药专家为主的中医药评审、评估、鉴定专门组织：（一）中医药科研课题的立项评审、成果评价和奖励；（二）中医药专业技术职务任职资格的评审；
按引导语核对前两项的归属
-/
def check_a5727a6fbf98_49 : Rule :=
  ⟨"依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立以中医药专家为主的中医药评审、评估、鉴定专门组织", .member, "中医药科研课题的立项评审、成果评价和奖励", "中医药专业技术职务任职资格的评审"⟩
theorem rule_a5727a6fbf98_49 (e : Evidence) (i : Position) :
    review check_a5727a6fbf98_49 e i = .listed ↔
    e.applies check_a5727a6fbf98_49 i (words check_a5727a6fbf98_49 i) = .yes ∧
    e.fact check_a5727a6fbf98_49 i (words check_a5727a6fbf98_49 i) = .yes :=
  positive_iff check_a5727a6fbf98_49 e i
example : tests check_a5727a6fbf98_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第四十二条（节选）　国家工作人员有下列情况之一的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）利用职权，包庇有本条例所列违法行为的单位或者个人的；（二）负有追查责任的国家工作人员玩忽职守、徇私舞弊，对有本条例所列违法行为的单位或者个人，不履行法律规定的追究职责的；
按引导语核对前两项的归属
-/
def check_8eac5d407c67_42 : Rule :=
  ⟨"国家工作人员有下列情况之一的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任", .member, "利用职权，包庇有本条例所列违法行为的单位或者个人的", "负有追查责任的国家工作人员玩忽职守、徇私舞弊，对有本条例所列违法行为的单位或者个人，不履行法律规定的追究职责的"⟩
theorem rule_8eac5d407c67_42 (e : Evidence) (i : Position) :
    review check_8eac5d407c67_42 e i = .listed ↔
    e.applies check_8eac5d407c67_42 i (words check_8eac5d407c67_42 i) = .yes ∧
    e.fact check_8eac5d407c67_42 i (words check_8eac5d407c67_42 i) = .yes :=
  positive_iff check_8eac5d407c67_42 e i
example : tests check_8eac5d407c67_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十九条（节选）　任何单位和个人不得有下列干扰企业正常生产经营活动或者侵害企业和企业经营者合法权益的行为：（一）没有法律、法规规定或者未经有权机关批准，要求企业接受考核、评比、评优、鉴定、达标、升级、排序等活动；（二）没有法律、法规明确规定，要求企业接受指定培训；
按引导语核对前两项禁止事项
-/
def check_ee848b5b04cf_19 : Rule :=
  ⟨"任何单位和个人不得有下列干扰企业正常生产经营活动或者侵害企业和企业经营者合法权益的行为", .ban, "没有法律、法规规定或者未经有权机关批准，要求企业接受考核、评比、评优、鉴定、达标、升级、排序等活动", "没有法律、法规明确规定，要求企业接受指定培训"⟩
theorem rule_ee848b5b04cf_19 (e : Evidence) (i : Position) :
    review check_ee848b5b04cf_19 e i = .prohibited ↔
    e.applies check_ee848b5b04cf_19 i (words check_ee848b5b04cf_19 i) = .yes ∧
    e.fact check_ee848b5b04cf_19 i (words check_ee848b5b04cf_19 i) = .yes :=
  positive_iff check_ee848b5b04cf_19 e i
example : tests check_ee848b5b04cf_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第八十六条（节选）　本条例下列用语的含义：（一）养老服务组织，是指养老机构、医养结合机构、从事居家社区养老服务的组织以及其他为老年人提供养老服务的组织。（二）养老机构，是指依法设立并办理登记的为老年人提供集中居住和照料服务的机构。
按引导语核对前两项的归属
-/
def check_5097f06455cc_86 : Rule :=
  ⟨"本条例下列用语的含义", .member, "养老服务组织，是指养老机构、医养结合机构、从事居家社区养老服务的组织以及其他为老年人提供养老服务的组织", "养老机构，是指依法设立并办理登记的为老年人提供集中居住和照料服务的机构"⟩
theorem rule_5097f06455cc_86 (e : Evidence) (i : Position) :
    review check_5097f06455cc_86 e i = .listed ↔
    e.applies check_5097f06455cc_86 i (words check_5097f06455cc_86 i) = .yes ∧
    e.fact check_5097f06455cc_86 i (words check_5097f06455cc_86 i) = .yes :=
  positive_iff check_5097f06455cc_86 e i
example : tests check_5097f06455cc_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十七条（节选）　对下列情形之一的劳动保障监察，由地级以上市人民政府人力资源社会保障行政部门管辖：（一）劳动保障违法行为跨县级行政区域的；（二）劳动保障违法行为涉及吊销其核发的许可证的；
按引导语核对前两项的归属
-/
def check_65bb8addd3c0_27 : Rule :=
  ⟨"对下列情形之一的劳动保障监察，由地级以上市人民政府人力资源社会保障行政部门管辖", .member, "劳动保障违法行为跨县级行政区域的", "劳动保障违法行为涉及吊销其核发的许可证的"⟩
theorem rule_65bb8addd3c0_27 (e : Evidence) (i : Position) :
    review check_65bb8addd3c0_27 e i = .listed ↔
    e.applies check_65bb8addd3c0_27 i (words check_65bb8addd3c0_27 i) = .yes ∧
    e.fact check_65bb8addd3c0_27 i (words check_65bb8addd3c0_27 i) = .yes :=
  positive_iff check_65bb8addd3c0_27 e i
example : tests check_65bb8addd3c0_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十八条（节选）　对下列情形之一的劳动保障监察，由省人民政府人力资源社会保障行政部门管辖：（一）劳动保障违法行为跨地级以上市行政区域的；（二）劳动保障违法行为涉及吊销其核发的许可证的。
按引导语核对前两项的归属
-/
def check_65bb8addd3c0_28 : Rule :=
  ⟨"对下列情形之一的劳动保障监察，由省人民政府人力资源社会保障行政部门管辖", .member, "劳动保障违法行为跨地级以上市行政区域的", "劳动保障违法行为涉及吊销其核发的许可证的"⟩
theorem rule_65bb8addd3c0_28 (e : Evidence) (i : Position) :
    review check_65bb8addd3c0_28 e i = .listed ↔
    e.applies check_65bb8addd3c0_28 i (words check_65bb8addd3c0_28 i) = .yes ∧
    e.fact check_65bb8addd3c0_28 i (words check_65bb8addd3c0_28 i) = .yes :=
  positive_iff check_65bb8addd3c0_28 e i
example : tests check_65bb8addd3c0_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十五条（节选）　化妆品经营者应当根据其经营品种向供货商索取并查验下列相关资料：（一）化妆品生产企业生产许可证和营业执照；（二）供货商的营业执照；
按引导语核对前两项的归属
-/
def check_da649505dfcc_25 : Rule :=
  ⟨"化妆品经营者应当根据其经营品种向供货商索取并查验下列相关资料", .member, "化妆品生产企业生产许可证和营业执照", "供货商的营业执照"⟩
theorem rule_da649505dfcc_25 (e : Evidence) (i : Position) :
    review check_da649505dfcc_25 e i = .listed ↔
    e.applies check_da649505dfcc_25 i (words check_da649505dfcc_25 i) = .yes ∧
    e.fact check_da649505dfcc_25 i (words check_da649505dfcc_25 i) = .yes :=
  positive_iff check_da649505dfcc_25 e i
example : tests check_da649505dfcc_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十八条（节选）　禁止销售下列化妆品：（一）未取得化妆品生产许可证生产的或者超出许可范围生产的；（二）未履行化妆品产品注册或者备案手续的；
按引导语核对前两项禁止事项
-/
def check_da649505dfcc_28 : Rule :=
  ⟨"禁止销售下列化妆品", .ban, "未取得化妆品生产许可证生产的或者超出许可范围生产的", "未履行化妆品产品注册或者备案手续的"⟩
theorem rule_da649505dfcc_28 (e : Evidence) (i : Position) :
    review check_da649505dfcc_28 e i = .prohibited ↔
    e.applies check_da649505dfcc_28 i (words check_da649505dfcc_28 i) = .yes ∧
    e.fact check_da649505dfcc_28 i (words check_da649505dfcc_28 i) = .yes :=
  positive_iff check_da649505dfcc_28 e i
example : tests check_da649505dfcc_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第八条（节选）　具备下列条件可以申报省历史文化名城：（一）保存文物比较丰富；（二）历史建筑相对集中；
按引导语核对前两项的归属
-/
def check_4d2c208bd80d_8 : Rule :=
  ⟨"具备下列条件可以申报省历史文化名城", .member, "保存文物比较丰富", "历史建筑相对集中"⟩
theorem rule_4d2c208bd80d_8 (e : Evidence) (i : Position) :
    review check_4d2c208bd80d_8 e i = .listed ↔
    e.applies check_4d2c208bd80d_8 i (words check_4d2c208bd80d_8 i) = .yes ∧
    e.fact check_4d2c208bd80d_8 i (words check_4d2c208bd80d_8 i) = .yes :=
  positive_iff check_4d2c208bd80d_8 e i
example : tests check_4d2c208bd80d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十六条（节选）　在历史文化名城、名镇、名村保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_4d2c208bd80d_26 : Rule :=
  ⟨"在历史文化名城、名镇、名村保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_4d2c208bd80d_26 (e : Evidence) (i : Position) :
    review check_4d2c208bd80d_26 e i = .prohibited ↔
    e.applies check_4d2c208bd80d_26 i (words check_4d2c208bd80d_26 i) = .yes ∧
    e.fact check_4d2c208bd80d_26 i (words check_4d2c208bd80d_26 i) = .yes :=
  positive_iff check_4d2c208bd80d_26 e i
example : tests check_4d2c208bd80d_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十二条（节选）　市场开办者或者市场服务管理机构履行以下职责：（一）负责市场内经营、安全、消防等设施的建设、维护和更新改造，保证相关设备处于完好状态；（二）按规定建立治安、消防、环境卫生等制度；
按引导语核对前两项义务
-/
def check_a240eddbb710_12 : Rule :=
  ⟨"市场开办者或者市场服务管理机构履行以下职责", .must, "负责市场内经营、安全、消防等设施的建设、维护和更新改造，保证相关设备处于完好状态", "按规定建立治安、消防、环境卫生等制度"⟩
theorem rule_a240eddbb710_12 (e : Evidence) (i : Position) :
    review check_a240eddbb710_12 e i = .fulfilled ↔
    e.applies check_a240eddbb710_12 i (words check_a240eddbb710_12 i) = .yes ∧
    e.fact check_a240eddbb710_12 i (words check_a240eddbb710_12 i) = .yes :=
  positive_iff check_a240eddbb710_12 e i
example : tests check_a240eddbb710_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第二十条（节选）　市场内禁止销售下列物品：（一）假冒伪劣商品；（二）赃物、赈灾物资和来历不明的物品；
按引导语核对前两项禁止事项
-/
def check_a240eddbb710_20 : Rule :=
  ⟨"市场内禁止销售下列物品", .ban, "假冒伪劣商品", "赃物、赈灾物资和来历不明的物品"⟩
theorem rule_a240eddbb710_20 (e : Evidence) (i : Position) :
    review check_a240eddbb710_20 e i = .prohibited ↔
    e.applies check_a240eddbb710_20 i (words check_a240eddbb710_20 i) = .yes ∧
    e.fact check_a240eddbb710_20 i (words check_a240eddbb710_20 i) = .yes :=
  positive_iff check_a240eddbb710_20 e i
example : tests check_a240eddbb710_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十七条（节选）　预售商品房时，预售人应当以书面方式向预购人明示下列事项：（一）预售人的名称、注册地址、联系电话和法定代表人；（二）商品房预售许可证或者其经发证机关确认的复印件；
按引导语核对前两项的归属
-/
def check_104061040fa4_17 : Rule :=
  ⟨"预售商品房时，预售人应当以书面方式向预购人明示下列事项", .member, "预售人的名称、注册地址、联系电话和法定代表人", "商品房预售许可证或者其经发证机关确认的复印件"⟩
theorem rule_104061040fa4_17 (e : Evidence) (i : Position) :
    review check_104061040fa4_17 e i = .listed ↔
    e.applies check_104061040fa4_17 i (words check_104061040fa4_17 i) = .yes ∧
    e.fact check_104061040fa4_17 i (words check_104061040fa4_17 i) = .yes :=
  positive_iff check_104061040fa4_17 e i
example : tests check_104061040fa4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十一条（节选）　在保护对象核心保护范围和建设控制地带内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_af315c3996bd_61 : Rule :=
  ⟨"在保护对象核心保护范围和建设控制地带内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_af315c3996bd_61 (e : Evidence) (i : Position) :
    review check_af315c3996bd_61 e i = .prohibited ↔
    e.applies check_af315c3996bd_61 i (words check_af315c3996bd_61 i) = .yes ∧
    e.fact check_af315c3996bd_61 i (words check_af315c3996bd_61 i) = .yes :=
  positive_iff check_af315c3996bd_61 e i
example : tests check_af315c3996bd_61 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十九条（节选）　建设单位应当履行下列职责：（一）将扬尘污染防治费用列入工程造价，实行单列支付。在招标文件中要求投标人制定施工现场扬尘污染防治措施。在施工合同中明确施工单位的扬尘污染防治责任；（二）将扬尘污染防治内容纳入工程监理合同；
按引导语核对前两项义务
-/
def check_2365ca7868c5_49 : Rule :=
  ⟨"建设单位应当履行下列职责", .must, "将扬尘污染防治费用列入工程造价，实行单列支付。在招标文件中要求投标人制定施工现场扬尘污染防治措施。在施工合同中明确施工单位的扬尘污染防治责任", "将扬尘污染防治内容纳入工程监理合同"⟩
theorem rule_2365ca7868c5_49 (e : Evidence) (i : Position) :
    review check_2365ca7868c5_49 e i = .fulfilled ↔
    e.applies check_2365ca7868c5_49 i (words check_2365ca7868c5_49 i) = .yes ∧
    e.fact check_2365ca7868c5_49 i (words check_2365ca7868c5_49 i) = .yes :=
  positive_iff check_2365ca7868c5_49 e i
example : tests check_2365ca7868c5_49 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二条（节选）　本省行政区域内下列单位和人员应当参加失业保险：（一）企业、非参照公务员法管理的事业单位和社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织及其职工；（二）与劳动者建立劳动关系的机关、参照公务员法管理的事业单位和社会团体及与其建立劳动关系的劳动者；
按引导语核对前两项的归属
-/
def check_9a248f14b8e5_2 : Rule :=
  ⟨"本省行政区域内下列单位和人员应当参加失业保险", .member, "企业、非参照公务员法管理的事业单位和社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织及其职工", "与劳动者建立劳动关系的机关、参照公务员法管理的事业单位和社会团体及与其建立劳动关系的劳动者"⟩
theorem rule_9a248f14b8e5_2 (e : Evidence) (i : Position) :
    review check_9a248f14b8e5_2 e i = .listed ↔
    e.applies check_9a248f14b8e5_2 i (words check_9a248f14b8e5_2 i) = .yes ∧
    e.fact check_9a248f14b8e5_2 i (words check_9a248f14b8e5_2 i) = .yes :=
  positive_iff check_9a248f14b8e5_2 e i
example : tests check_9a248f14b8e5_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第四十三条（节选）　本条例施行前按照原农民合同制工人办法参加失业保险的职工，在本条例施行前失业的，失业保险待遇按照原规定执行；在本条例施行时处于参保状态，本条例施行后失业的，失业保险待遇按照以下规定处理：（一）在本条例施行前的连续缴费时间不满十二个月的，本条例施行前的连续缴费时间与本条例施行后的累计缴费时间合并计算，失业保险待遇按照本条例执行。（二）在本条例施行前的连续缴费时间满十二个月的，其中的十二个月缴费时间与施行后的累计缴费时间合并计算，失业保险待遇按照本条例执行；施行前缴费时间超出十二个月的部分，每满一个月按照失业前十二个月平均缴费工资的百分之二的标准计发一次性生活补助。
按引导语核对前两项的归属
-/
def check_9a248f14b8e5_43 : Rule :=
  ⟨"本条例施行前按照原农民合同制工人办法参加失业保险的职工，在本条例施行前失业的，失业保险待遇按照原规定执行；在本条例施行时处于参保状态，本条例施行后失业的，失业保险待遇按照以下规定处理", .member, "在本条例施行前的连续缴费时间不满十二个月的，本条例施行前的连续缴费时间与本条例施行后的累计缴费时间合并计算，失业保险待遇按照本条例执行", "在本条例施行前的连续缴费时间满十二个月的，其中的十二个月缴费时间与施行后的累计缴费时间合并计算，失业保险待遇按照本条例执行；施行前缴费时间超出十二个月的部分，每满一个月按照失业前十二个月平均缴费工资的百分之二的标准计发一次性生活补助"⟩
theorem rule_9a248f14b8e5_43 (e : Evidence) (i : Position) :
    review check_9a248f14b8e5_43 e i = .listed ↔
    e.applies check_9a248f14b8e5_43 i (words check_9a248f14b8e5_43 i) = .yes ∧
    e.fact check_9a248f14b8e5_43 i (words check_9a248f14b8e5_43 i) = .yes :=
  positive_iff check_9a248f14b8e5_43 e i
example : tests check_9a248f14b8e5_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十三条（节选）　未成年学生的监护人在学校安全工作中应当履行以下责任：（一）向学校提供有效的联系方式；（二）书面告知学校学生特异体质、特定疾病或者其他生理、心理异常情况；
按引导语核对前两项的归属
-/
def check_1f6be3fb7d81_13 : Rule :=
  ⟨"未成年学生的监护人在学校安全工作中应当履行以下责任", .member, "向学校提供有效的联系方式", "书面告知学校学生特异体质、特定疾病或者其他生理、心理异常情况"⟩
theorem rule_1f6be3fb7d81_13 (e : Evidence) (i : Position) :
    review check_1f6be3fb7d81_13 e i = .listed ↔
    e.applies check_1f6be3fb7d81_13 i (words check_1f6be3fb7d81_13 i) = .yes ∧
    e.fact check_1f6be3fb7d81_13 i (words check_1f6be3fb7d81_13 i) = .yes :=
  positive_iff check_1f6be3fb7d81_13 e i
example : tests check_1f6be3fb7d81_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十九条（节选）　教职工有下列行为之一的，应当按照有关规定给予处分；涉嫌违法犯罪的，应当及时报告公安机关；公安机关接到报告后，应当依法及时处理：（一）歧视、侮辱学生的；（二）虐待、伤害学生的；
按引导语核对前两项的归属
-/
def check_1f6be3fb7d81_59 : Rule :=
  ⟨"教职工有下列行为之一的，应当按照有关规定给予处分；涉嫌违法犯罪的，应当及时报告公安机关；公安机关接到报告后，应当依法及时处理", .member, "歧视、侮辱学生的", "虐待、伤害学生的"⟩
theorem rule_1f6be3fb7d81_59 (e : Evidence) (i : Position) :
    review check_1f6be3fb7d81_59 e i = .listed ↔
    e.applies check_1f6be3fb7d81_59 i (words check_1f6be3fb7d81_59 i) = .yes ∧
    e.fact check_1f6be3fb7d81_59 i (words check_1f6be3fb7d81_59 i) = .yes :=
  positive_iff check_1f6be3fb7d81_59 e i
example : tests check_1f6be3fb7d81_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第五十二条（节选）　本条例下列用语的含义：（一）生产经营单位包括从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户和自然人等生产经营主体。（二）生产经营单位的主要负责人包括生产经营单位参与经营管理的法定代表人、投资人和实际负有本单位生产经营最高管理权限的人员。
按引导语核对前两项的归属
-/
def check_030df7071791_52 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生产经营单位包括从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户和自然人等生产经营主体", "生产经营单位的主要负责人包括生产经营单位参与经营管理的法定代表人、投资人和实际负有本单位生产经营最高管理权限的人员"⟩
theorem rule_030df7071791_52 (e : Evidence) (i : Position) :
    review check_030df7071791_52 e i = .listed ↔
    e.applies check_030df7071791_52 i (words check_030df7071791_52 i) = .yes ∧
    e.fact check_030df7071791_52 i (words check_030df7071791_52 i) = .yes :=
  positive_iff check_030df7071791_52 e i
example : tests check_030df7071791_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十六条（节选）　下列人员进入景区前往宗教活动场所，应当免收门票，但使用景区索道、观光车、游艇及其他服务项目产生的费用除外：（一）景区内宗教活动场所所属的宗教教职人员及其工作人员；（二）与景区内宗教活动场所所属宗教是同一宗教的宗教教职人员，持有宗教类有效证件的同一宗教其他信教公民；
按引导语核对前两项的归属
-/
def check_64a6d65d61f0_26 : Rule :=
  ⟨"下列人员进入景区前往宗教活动场所，应当免收门票，但使用景区索道、观光车、游艇及其他服务项目产生的费用除外", .member, "景区内宗教活动场所所属的宗教教职人员及其工作人员", "与景区内宗教活动场所所属宗教是同一宗教的宗教教职人员，持有宗教类有效证件的同一宗教其他信教公民"⟩
theorem rule_64a6d65d61f0_26 (e : Evidence) (i : Position) :
    review check_64a6d65d61f0_26 e i = .listed ↔
    e.applies check_64a6d65d61f0_26 i (words check_64a6d65d61f0_26 i) = .yes ∧
    e.fact check_64a6d65d61f0_26 i (words check_64a6d65d61f0_26 i) = .yes :=
  positive_iff check_64a6d65d61f0_26 e i
example : tests check_64a6d65d61f0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第九条（节选）　人民调解委员会的任务是：（一）调解民间纠纷；（二）通过调解工作宣传法律、法规和政策，教育公民遵纪守法，尊重社会公德；
按引导语核对前两项的归属
-/
def check_7bba3c8420ee_9 : Rule :=
  ⟨"人民调解委员会的任务是", .member, "调解民间纠纷", "通过调解工作宣传法律、法规和政策，教育公民遵纪守法，尊重社会公德"⟩
theorem rule_7bba3c8420ee_9 (e : Evidence) (i : Position) :
    review check_7bba3c8420ee_9 e i = .listed ↔
    e.applies check_7bba3c8420ee_9 i (words check_7bba3c8420ee_9 i) = .yes ∧
    e.fact check_7bba3c8420ee_9 i (words check_7bba3c8420ee_9 i) = .yes :=
  positive_iff check_7bba3c8420ee_9 e i
example : tests check_7bba3c8420ee_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十八条（节选）　人民调解委员会不得受理调解下列纠纷：（一）法律、法规规定只能由专门机关管辖处理的；（二）法律、法规禁止采用人民调解方式解决的；
按引导语核对前两项禁止事项
-/
def check_7bba3c8420ee_28 : Rule :=
  ⟨"人民调解委员会不得受理调解下列纠纷", .ban, "法律、法规规定只能由专门机关管辖处理的", "法律、法规禁止采用人民调解方式解决的"⟩
theorem rule_7bba3c8420ee_28 (e : Evidence) (i : Position) :
    review check_7bba3c8420ee_28 e i = .prohibited ↔
    e.applies check_7bba3c8420ee_28 i (words check_7bba3c8420ee_28 i) = .yes ∧
    e.fact check_7bba3c8420ee_28 i (words check_7bba3c8420ee_28 i) = .yes :=
  positive_iff check_7bba3c8420ee_28 e i
example : tests check_7bba3c8420ee_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第八条（节选）　除依法降价处理的鲜活商品、季节性商品、积压商品等商品外，经营者不得以排挤竞争对手或者独占市场为目的从事下列行为，扰乱正常的生产经营秩序，损害其他经营者的合法权益：（一）以低于自身生产、经营成本的价格销售商品或者提供服务；（二）采取回扣、补贴、赠送等方式使商品或者服务的实际价格低于自身生产、经营成本。
按引导语核对前两项的归属
-/
def check_a286ee24b324_8 : Rule :=
  ⟨"除依法降价处理的鲜活商品、季节性商品、积压商品等商品外，经营者不得以排挤竞争对手或者独占市场为目的从事下列行为，扰乱正常的生产经营秩序，损害其他经营者的合法权益", .member, "以低于自身生产、经营成本的价格销售商品或者提供服务", "采取回扣、补贴、赠送等方式使商品或者服务的实际价格低于自身生产、经营成本"⟩
theorem rule_a286ee24b324_8 (e : Evidence) (i : Position) :
    review check_a286ee24b324_8 e i = .listed ↔
    e.applies check_a286ee24b324_8 i (words check_a286ee24b324_8 i) = .yes ∧
    e.fact check_a286ee24b324_8 i (words check_a286ee24b324_8 i) = .yes :=
  positive_iff check_a286ee24b324_8 e i
example : tests check_a286ee24b324_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第七条（节选）　经营者不得在商品上作下列引人误解的虚假表示：（一）伪造产品质量认证标志；（二）使用与实际不符的产品质量认证标志；
按引导语核对前两项禁止事项
-/
def check_1cd413525f61_7 : Rule :=
  ⟨"经营者不得在商品上作下列引人误解的虚假表示", .ban, "伪造产品质量认证标志", "使用与实际不符的产品质量认证标志"⟩
theorem rule_1cd413525f61_7 (e : Evidence) (i : Position) :
    review check_1cd413525f61_7 e i = .prohibited ↔
    e.applies check_1cd413525f61_7 i (words check_1cd413525f61_7 i) = .yes ∧
    e.fact check_1cd413525f61_7 i (words check_1cd413525f61_7 i) = .yes :=
  positive_iff check_1cd413525f61_7 e i
example : tests check_1cd413525f61_7 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十三条（节选）　经营者提供商品或者服务，有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍；增加赔偿的金额不足五百元的，为五百元：（一）销售掺杂、掺假、以假充真、以次充好、以不合格商品冒充合格商品、短尺少秤、过期、失效、受污染的商品的；（二）以虚假的清仓价、甩卖价、优惠价、最低价等欺骗性价格销售商品的；
按引导语核对前两项的归属
-/
def check_4b7ae1f89117_13 : Rule :=
  ⟨"经营者提供商品或者服务，有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍；增加赔偿的金额不足五百元的，为五百元", .member, "销售掺杂、掺假、以假充真、以次充好、以不合格商品冒充合格商品、短尺少秤、过期、失效、受污染的商品的", "以虚假的清仓价、甩卖价、优惠价、最低价等欺骗性价格销售商品的"⟩
theorem rule_4b7ae1f89117_13 (e : Evidence) (i : Position) :
    review check_4b7ae1f89117_13 e i = .listed ↔
    e.applies check_4b7ae1f89117_13 i (words check_4b7ae1f89117_13 i) = .yes ∧
    e.fact check_4b7ae1f89117_13 i (words check_4b7ae1f89117_13 i) = .yes :=
  positive_iff check_4b7ae1f89117_13 e i
example : tests check_4b7ae1f89117_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）将思想品德教育和法治教育融入日常生活，教育未成年人崇德向善、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_b7f049e921a7_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "将思想品德教育和法治教育融入日常生活，教育未成年人崇德向善、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_b7f049e921a7_14 (e : Evidence) (i : Position) :
    review check_b7f049e921a7_14 e i = .listed ↔
    e.applies check_b7f049e921a7_14 i (words check_b7f049e921a7_14 i) = .yes ∧
    e.fact check_b7f049e921a7_14 i (words check_b7f049e921a7_14 i) = .yes :=
  positive_iff check_b7f049e921a7_14 e i
example : tests check_b7f049e921a7_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第六十条（节选）　人力资源社会保障部门及其工作人员违反本条例规定，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）未建立用人单位工资支付违法行为举报制度的；（二）未为举报人保密的；
按引导语核对前两项的归属
-/
def check_f9550d03b971_60 : Rule :=
  ⟨"人力资源社会保障部门及其工作人员违反本条例规定，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "未建立用人单位工资支付违法行为举报制度的", "未为举报人保密的"⟩
theorem rule_f9550d03b971_60 (e : Evidence) (i : Position) :
    review check_f9550d03b971_60 e i = .listed ↔
    e.applies check_f9550d03b971_60 i (words check_f9550d03b971_60 i) = .yes ∧
    e.fact check_f9550d03b971_60 i (words check_f9550d03b971_60 i) = .yes :=
  positive_iff check_f9550d03b971_60 e i
example : tests check_f9550d03b971_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第八条（节选）　监管部门的监管职责依照法律、法规确定；法律、法规没有明确监管部门的，按照下列规定确定：（一）涉及行政许可或者备案的，实施行政许可或者备案的部门为监管部门；（二）不涉及行政许可或者备案但有行业主管部门的，行业主管部门为监管部门；
按引导语核对前两项的归属
-/
def check_4dc9ee201108_8 : Rule :=
  ⟨"监管部门的监管职责依照法律、法规确定；法律、法规没有明确监管部门的，按照下列规定确定", .member, "涉及行政许可或者备案的，实施行政许可或者备案的部门为监管部门", "不涉及行政许可或者备案但有行业主管部门的，行业主管部门为监管部门"⟩
theorem rule_4dc9ee201108_8 (e : Evidence) (i : Position) :
    review check_4dc9ee201108_8 e i = .listed ↔
    e.applies check_4dc9ee201108_8 i (words check_4dc9ee201108_8 i) = .yes ∧
    e.fact check_4dc9ee201108_8 i (words check_4dc9ee201108_8 i) = .yes :=
  positive_iff check_4dc9ee201108_8 e i
example : tests check_4dc9ee201108_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十八条（节选）　市场主体有下列妨碍监管活动的行为之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）阻碍监管部门工作人员依法执行职务的；（二）隐藏、转移、变卖或者损毁监管部门依法扣押、查封、冻结的财物的；
按引导语核对前两项的归属
-/
def check_4dc9ee201108_68 : Rule :=
  ⟨"市场主体有下列妨碍监管活动的行为之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍监管部门工作人员依法执行职务的", "隐藏、转移、变卖或者损毁监管部门依法扣押、查封、冻结的财物的"⟩
theorem rule_4dc9ee201108_68 (e : Evidence) (i : Position) :
    review check_4dc9ee201108_68 e i = .listed ↔
    e.applies check_4dc9ee201108_68 i (words check_4dc9ee201108_68 i) = .yes ∧
    e.fact check_4dc9ee201108_68 i (words check_4dc9ee201108_68 i) = .yes :=
  positive_iff check_4dc9ee201108_68 e i
example : tests check_4dc9ee201108_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第五条（节选）　兵役机关和有关部门应当在本级人民政府征兵办公室的统一组织下，按照下列职责做好征兵有关工作：（一）兵役机关负责兵役登记、通知应征等征兵准备和送兵工作，会同有关部门开展征兵宣传、对征兵工作实施监督检查；（二）教育主管部门负责核查应征公民的文化程度信息，指导其主管的学校开展征兵宣传教育，指导普通高等学校做好兵员预征预储、优待政策落实等工作；
按引导语核对前两项的归属
-/
def check_6d95c28e5955_5 : Rule :=
  ⟨"兵役机关和有关部门应当在本级人民政府征兵办公室的统一组织下，按照下列职责做好征兵有关工作", .member, "兵役机关负责兵役登记、通知应征等征兵准备和送兵工作，会同有关部门开展征兵宣传、对征兵工作实施监督检查", "教育主管部门负责核查应征公民的文化程度信息，指导其主管的学校开展征兵宣传教育，指导普通高等学校做好兵员预征预储、优待政策落实等工作"⟩
theorem rule_6d95c28e5955_5 (e : Evidence) (i : Position) :
    review check_6d95c28e5955_5 e i = .listed ↔
    e.applies check_6d95c28e5955_5 i (words check_6d95c28e5955_5 i) = .yes ∧
    e.fact check_6d95c28e5955_5 i (words check_6d95c28e5955_5 i) = .yes :=
  positive_iff check_6d95c28e5955_5 e i
example : tests check_6d95c28e5955_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十四条（节选）　发生下列情形之一的，公安机关发现或者接到报案后应当及时调查处理：（一）冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查他人快件的；（二）扰乱快递经营企业营业场所正常秩序的；
按引导语核对前两项的归属
-/
def check_cddbaa8c4725_34 : Rule :=
  ⟨"发生下列情形之一的，公安机关发现或者接到报案后应当及时调查处理", .member, "冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查他人快件的", "扰乱快递经营企业营业场所正常秩序的"⟩
theorem rule_cddbaa8c4725_34 (e : Evidence) (i : Position) :
    review check_cddbaa8c4725_34 e i = .listed ↔
    e.applies check_cddbaa8c4725_34 i (words check_cddbaa8c4725_34 i) = .yes ∧
    e.fact check_cddbaa8c4725_34 i (words check_cddbaa8c4725_34 i) = .yes :=
  positive_iff check_cddbaa8c4725_34 e i
example : tests check_cddbaa8c4725_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十三条（节选）　在维护公共卫生方面，自觉遵守下列规定：（一）维护公共场所干净、整洁；（二）依法依规分类投放垃圾；
按引导语核对前两项的归属
-/
def check_74e9b18dd9da_13 : Rule :=
  ⟨"在维护公共卫生方面，自觉遵守下列规定", .member, "维护公共场所干净、整洁", "依法依规分类投放垃圾"⟩
theorem rule_74e9b18dd9da_13 (e : Evidence) (i : Position) :
    review check_74e9b18dd9da_13 e i = .listed ↔
    e.applies check_74e9b18dd9da_13 i (words check_74e9b18dd9da_13 i) = .yes ∧
    e.fact check_74e9b18dd9da_13 i (words check_74e9b18dd9da_13 i) = .yes :=
  positive_iff check_74e9b18dd9da_13 e i
example : tests check_74e9b18dd9da_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十四条（节选）　在维护交通安全与秩序、文明出行方面，自觉遵守下列规定：（一）按照交通信号灯、交通标志、交通标线和交通警察的指挥通行；（二）驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，应当减速慢行，遵守让行有关规定；
按引导语核对前两项的归属
-/
def check_74e9b18dd9da_14 : Rule :=
  ⟨"在维护交通安全与秩序、文明出行方面，自觉遵守下列规定", .member, "按照交通信号灯、交通标志、交通标线和交通警察的指挥通行", "驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，应当减速慢行，遵守让行有关规定"⟩
theorem rule_74e9b18dd9da_14 (e : Evidence) (i : Position) :
    review check_74e9b18dd9da_14 e i = .listed ↔
    e.applies check_74e9b18dd9da_14 i (words check_74e9b18dd9da_14 i) = .yes ∧
    e.fact check_74e9b18dd9da_14 i (words check_74e9b18dd9da_14 i) = .yes :=
  positive_iff check_74e9b18dd9da_14 e i
example : tests check_74e9b18dd9da_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十三条（节选）　有下列情形之一，依照《中华人民共和国治安管理处罚法》处理；构成犯罪的，依法追究刑事责任：（一）违反本条例第二十七条第二款规定，伪造、变造权属凭证等有关证明材料的；（二）违反本条例第二十八条第一款规定，当事人人数众多拒不按规定推举代表扰乱调处活动的；
按引导语核对前两项的归属
-/
def check_49b213a3db02_53 : Rule :=
  ⟨"有下列情形之一，依照《中华人民共和国治安管理处罚法》处理；构成犯罪的，依法追究刑事责任", .member, "违反本条例第二十七条第二款规定，伪造、变造权属凭证等有关证明材料的", "违反本条例第二十八条第一款规定，当事人人数众多拒不按规定推举代表扰乱调处活动的"⟩
theorem rule_49b213a3db02_53 (e : Evidence) (i : Position) :
    review check_49b213a3db02_53 e i = .listed ↔
    e.applies check_49b213a3db02_53 i (words check_49b213a3db02_53 i) = .yes ∧
    e.fact check_49b213a3db02_53 i (words check_49b213a3db02_53 i) = .yes :=
  positive_iff check_49b213a3db02_53 e i
example : tests check_49b213a3db02_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十八条（节选）　禁止实施下列损害古树名木及其生长环境的行为：（一）砍伐古树名木；（二）擅自迁移古树名木；
按引导语核对前两项禁止事项
-/
def check_3dc273cf44ae_58 : Rule :=
  ⟨"禁止实施下列损害古树名木及其生长环境的行为", .ban, "砍伐古树名木", "擅自迁移古树名木"⟩
theorem rule_3dc273cf44ae_58 (e : Evidence) (i : Position) :
    review check_3dc273cf44ae_58 e i = .prohibited ↔
    e.applies check_3dc273cf44ae_58 i (words check_3dc273cf44ae_58 i) = .yes ∧
    e.fact check_3dc273cf44ae_58 i (words check_3dc273cf44ae_58 i) = .yes :=
  positive_iff check_3dc273cf44ae_58 e i
example : tests check_3dc273cf44ae_58 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十四条（节选）　县级以上人民政府应当按照森林防火规划，加强下列森林防火基础设施建设和物资装备配备：（一）设置火险预警、火情监测设施，建立森林防火预警监测系统；（二）按照国家和省的有关标准，因地制宜营造生物防火林带；
按引导语核对前两项的归属
-/
def check_c93d9065b1c4_14 : Rule :=
  ⟨"县级以上人民政府应当按照森林防火规划，加强下列森林防火基础设施建设和物资装备配备", .member, "设置火险预警、火情监测设施，建立森林防火预警监测系统", "按照国家和省的有关标准，因地制宜营造生物防火林带"⟩
theorem rule_c93d9065b1c4_14 (e : Evidence) (i : Position) :
    review check_c93d9065b1c4_14 e i = .listed ↔
    e.applies check_c93d9065b1c4_14 i (words check_c93d9065b1c4_14 i) = .yes ∧
    e.fact check_c93d9065b1c4_14 i (words check_c93d9065b1c4_14 i) = .yes :=
  positive_iff check_c93d9065b1c4_14 e i
example : tests check_c93d9065b1c4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第二十三条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府有关部门依法给予处罚；构成犯罪的，依法追究刑事责任：（一）医疗卫生机构及其工作人员向孕产妇和婴儿家庭宣传、推荐和违规提供母乳代用品的；（二）医疗卫生机构或者医务人员伪造分娩病历、出具虚假出生医学证明的；
按引导语核对前两项的归属
-/
def check_fadcd7aa31ed_23 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府有关部门依法给予处罚；构成犯罪的，依法追究刑事责任", .member, "医疗卫生机构及其工作人员向孕产妇和婴儿家庭宣传、推荐和违规提供母乳代用品的", "医疗卫生机构或者医务人员伪造分娩病历、出具虚假出生医学证明的"⟩
theorem rule_fadcd7aa31ed_23 (e : Evidence) (i : Position) :
    review check_fadcd7aa31ed_23 e i = .listed ↔
    e.applies check_fadcd7aa31ed_23 i (words check_fadcd7aa31ed_23 i) = .yes ∧
    e.fact check_fadcd7aa31ed_23 i (words check_fadcd7aa31ed_23 i) = .yes :=
  positive_iff check_fadcd7aa31ed_23 e i
example : tests check_fadcd7aa31ed_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第十七条（节选）　气瓶充装单位不得充装有以下情形之一的气瓶：（一）未在本单位登记的；（二）瓶体未设置唯一识别编号的；
按引导语核对前两项禁止事项
-/
def check_77abbe477540_17 : Rule :=
  ⟨"气瓶充装单位不得充装有以下情形之一的气瓶", .ban, "未在本单位登记的", "瓶体未设置唯一识别编号的"⟩
theorem rule_77abbe477540_17 (e : Evidence) (i : Position) :
    review check_77abbe477540_17 e i = .prohibited ↔
    e.applies check_77abbe477540_17 i (words check_77abbe477540_17 i) = .yes ∧
    e.fact check_77abbe477540_17 i (words check_77abbe477540_17 i) = .yes :=
  positive_iff check_77abbe477540_17 e i
example : tests check_77abbe477540_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十八条（节选）　从事生产建设活动，依法应当编制水土保持方案的，应当按照水土保持方案采取相应的水土保持措施；依法可以不编制水土保持方案的，应当按照水土保持技术规范、标准，合理采取下列水土保持措施，预防和治理水土流失：（一）截水、排水、拦挡、覆盖等；（二）将产生的泥浆存放于专门的消纳场所或者进行无害化处理；
按引导语核对前两项的归属
-/
def check_ffbf3ebc24fb_28 : Rule :=
  ⟨"从事生产建设活动，依法应当编制水土保持方案的，应当按照水土保持方案采取相应的水土保持措施；依法可以不编制水土保持方案的，应当按照水土保持技术规范、标准，合理采取下列水土保持措施，预防和治理水土流失", .member, "截水、排水、拦挡、覆盖等", "将产生的泥浆存放于专门的消纳场所或者进行无害化处理"⟩
theorem rule_ffbf3ebc24fb_28 (e : Evidence) (i : Position) :
    review check_ffbf3ebc24fb_28 e i = .listed ↔
    e.applies check_ffbf3ebc24fb_28 i (words check_ffbf3ebc24fb_28 i) = .yes ∧
    e.fact check_ffbf3ebc24fb_28 i (words check_ffbf3ebc24fb_28 i) = .yes :=
  positive_iff check_ffbf3ebc24fb_28 e i
example : tests check_ffbf3ebc24fb_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十二条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_722b769ff7dd_22 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_722b769ff7dd_22 (e : Evidence) (i : Position) :
    review check_722b769ff7dd_22 e i = .listed ↔
    e.applies check_722b769ff7dd_22 i (words check_722b769ff7dd_22 i) = .yes ∧
    e.fact check_722b769ff7dd_22 i (words check_722b769ff7dd_22 i) = .yes :=
  positive_iff check_722b769ff7dd_22 e i
example : tests check_722b769ff7dd_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第三十一条（节选）　行政管理部门、公安派出所和乡镇、街道承担流动人口服务管理工作的机构及其工作人员有下列行为之一的，由其上级主管部门或者所在单位视情节轻重，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）对侵害流动人口合法权益的行为不依法及时处理的；（二）对流动人口申报居住登记、居住变更登记或者申办居住证不依法办理的；
按引导语核对前两项的归属
-/
def check_a6d1dc385501_31 : Rule :=
  ⟨"行政管理部门、公安派出所和乡镇、街道承担流动人口服务管理工作的机构及其工作人员有下列行为之一的，由其上级主管部门或者所在单位视情节轻重，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "对侵害流动人口合法权益的行为不依法及时处理的", "对流动人口申报居住登记、居住变更登记或者申办居住证不依法办理的"⟩
theorem rule_a6d1dc385501_31 (e : Evidence) (i : Position) :
    review check_a6d1dc385501_31 e i = .listed ↔
    e.applies check_a6d1dc385501_31 i (words check_a6d1dc385501_31 i) = .yes ∧
    e.fact check_a6d1dc385501_31 i (words check_a6d1dc385501_31 i) = .yes :=
  positive_iff check_a6d1dc385501_31 e i
example : tests check_a6d1dc385501_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十一条（节选）　沿海县级以上人民政府及海洋行政主管部门应当采取措施，重点保护下列海域：（一）依法批准设立的海洋特别保护区和海洋自然保护区；（二）具有保护价值的海洋自然生态系统海域；
按引导语核对前两项的归属
-/
def check_fc170a2f30e4_31 : Rule :=
  ⟨"沿海县级以上人民政府及海洋行政主管部门应当采取措施，重点保护下列海域", .member, "依法批准设立的海洋特别保护区和海洋自然保护区", "具有保护价值的海洋自然生态系统海域"⟩
theorem rule_fc170a2f30e4_31 (e : Evidence) (i : Position) :
    review check_fc170a2f30e4_31 e i = .listed ↔
    e.applies check_fc170a2f30e4_31 i (words check_fc170a2f30e4_31 i) = .yes ∧
    e.fact check_fc170a2f30e4_31 i (words check_fc170a2f30e4_31 i) = .yes :=
  positive_iff check_fc170a2f30e4_31 e i
example : tests check_fc170a2f30e4_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十六条（节选）　禁止在湿地范围内从事下列活动：（一）围垦、开垦、填埋自然湿地；（二）排干自然湿地或者永久性截断自然湿地水源；
按引导语核对前两项的归属
-/
def check_282842e0aa2d_26 : Rule :=
  ⟨"禁止在湿地范围内从事下列活动", .member, "围垦、开垦、填埋自然湿地", "排干自然湿地或者永久性截断自然湿地水源"⟩
theorem rule_282842e0aa2d_26 (e : Evidence) (i : Position) :
    review check_282842e0aa2d_26 e i = .listed ↔
    e.applies check_282842e0aa2d_26 i (words check_282842e0aa2d_26 i) = .yes ∧
    e.fact check_282842e0aa2d_26 i (words check_282842e0aa2d_26 i) = .yes :=
  positive_iff check_282842e0aa2d_26 e i
example : tests check_282842e0aa2d_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第九条（节选）　禁止在盐场保护区内从事以下活动：（一）海水养殖；（二）填（围）海或取土、取水；
按引导语核对前两项的归属
-/
def check_c7a0b5ac66f3_9 : Rule :=
  ⟨"禁止在盐场保护区内从事以下活动", .member, "海水养殖", "填（围）海或取土、取水"⟩
theorem rule_c7a0b5ac66f3_9 (e : Evidence) (i : Position) :
    review check_c7a0b5ac66f3_9 e i = .listed ↔
    e.applies check_c7a0b5ac66f3_9 i (words check_c7a0b5ac66f3_9 i) = .yes ∧
    e.fact check_c7a0b5ac66f3_9 i (words check_c7a0b5ac66f3_9 i) = .yes :=
  positive_iff check_c7a0b5ac66f3_9 e i
example : tests check_c7a0b5ac66f3_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第十三条（节选）　有关行政措施包括：（一）询问有关当事人，调查与涉嫌违法行为有关的情况；（二）对当事人涉嫌违法行为的场所实施现场检查；
按引导语核对前两项的归属
-/
def check_8e1f04055e97_13 : Rule :=
  ⟨"有关行政措施包括", .member, "询问有关当事人，调查与涉嫌违法行为有关的情况", "对当事人涉嫌违法行为的场所实施现场检查"⟩
theorem rule_8e1f04055e97_13 (e : Evidence) (i : Position) :
    review check_8e1f04055e97_13 e i = .listed ↔
    e.applies check_8e1f04055e97_13 i (words check_8e1f04055e97_13 i) = .yes ∧
    e.fact check_8e1f04055e97_13 i (words check_8e1f04055e97_13 i) = .yes :=
  positive_iff check_8e1f04055e97_13 e i
example : tests check_8e1f04055e97_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第六十二条（节选）　社会保险费征收机构有下列行为之一的，由本级人民政府或者有关行政部门依法责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反规定核准参保人资格的；（二）不按规定将社会保险基金存入社会保障基金财政专户，或者违反规定开设社会保险基金收入户的；
按引导语核对前两项的归属
-/
def check_1f31acfacfe0_62 : Rule :=
  ⟨"社会保险费征收机构有下列行为之一的，由本级人民政府或者有关行政部门依法责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "违反规定核准参保人资格的", "不按规定将社会保险基金存入社会保障基金财政专户，或者违反规定开设社会保险基金收入户的"⟩
theorem rule_1f31acfacfe0_62 (e : Evidence) (i : Position) :
    review check_1f31acfacfe0_62 e i = .listed ↔
    e.applies check_1f31acfacfe0_62 i (words check_1f31acfacfe0_62 i) = .yes ∧
    e.fact check_1f31acfacfe0_62 i (words check_1f31acfacfe0_62 i) = .yes :=
  positive_iff check_1f31acfacfe0_62 e i
example : tests check_1f31acfacfe0_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第八条（节选）　养老保险基金的来源：（一）单位和被保险人缴纳的养老保险费；（二）养老保险基金的银行存款利息；
按引导语核对前两项的归属
-/
def check_dbc68c29efae_8 : Rule :=
  ⟨"养老保险基金的来源", .member, "单位和被保险人缴纳的养老保险费", "养老保险基金的银行存款利息"⟩
theorem rule_dbc68c29efae_8 (e : Evidence) (i : Position) :
    review check_dbc68c29efae_8 e i = .listed ↔
    e.applies check_dbc68c29efae_8 i (words check_dbc68c29efae_8 i) = .yes ∧
    e.fact check_dbc68c29efae_8 i (words check_dbc68c29efae_8 i) = .yes :=
  positive_iff check_dbc68c29efae_8 e i
example : tests check_dbc68c29efae_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十二条（节选）　租赁房屋治安信息包括：（一）出租人、承租人以及实际居住人的姓名、身份证件种类及号码、联系方式；出租人、承租人为单位的，提供单位名称、统一社会信用代码、联系人及联系方式。（二）租期或者实际入住、离开时间。
按引导语核对前两项的归属
-/
def check_d6857baa7519_12 : Rule :=
  ⟨"租赁房屋治安信息包括", .member, "出租人、承租人以及实际居住人的姓名、身份证件种类及号码、联系方式；出租人、承租人为单位的，提供单位名称、统一社会信用代码、联系人及联系方式", "租期或者实际入住、离开时间"⟩
theorem rule_d6857baa7519_12 (e : Evidence) (i : Position) :
    review check_d6857baa7519_12 e i = .listed ↔
    e.applies check_d6857baa7519_12 i (words check_d6857baa7519_12 i) = .yes ∧
    e.fact check_d6857baa7519_12 i (words check_d6857baa7519_12 i) = .yes :=
  positive_iff check_d6857baa7519_12 e i
example : tests check_d6857baa7519_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第六条（节选）　内地九市符合下列条件的医疗机构，可以向所在地地级以上市人民政府卫生健康主管部门提出申请，经评估后报省人民政府卫生健康主管部门审核确认为进口使用急需港澳药械的指定医疗机构：（一）港澳医疗卫生服务提供主体以独资、合资或者合作方式设置的医疗机构；（二）依法取得医疗机构执业许可证并正常营业的二级以上医疗机构；
按引导语核对前两项的归属
-/
def check_8311c39bb2bf_6 : Rule :=
  ⟨"内地九市符合下列条件的医疗机构，可以向所在地地级以上市人民政府卫生健康主管部门提出申请，经评估后报省人民政府卫生健康主管部门审核确认为进口使用急需港澳药械的指定医疗机构", .member, "港澳医疗卫生服务提供主体以独资、合资或者合作方式设置的医疗机构", "依法取得医疗机构执业许可证并正常营业的二级以上医疗机构"⟩
theorem rule_8311c39bb2bf_6 (e : Evidence) (i : Position) :
    review check_8311c39bb2bf_6 e i = .listed ↔
    e.applies check_8311c39bb2bf_6 i (words check_8311c39bb2bf_6 i) = .yes ∧
    e.fact check_8311c39bb2bf_6 i (words check_8311c39bb2bf_6 i) = .yes :=
  positive_iff check_8311c39bb2bf_6 e i
example : tests check_8311c39bb2bf_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十八条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）阻碍红十字会工作人员依法履行救援、救助、救护职责的；（二）制造、发布、传播涉及红十字会的虚假信息的；
按引导语核对前两项的归属
-/
def check_fc2036c8f60a_38 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍红十字会工作人员依法履行救援、救助、救护职责的", "制造、发布、传播涉及红十字会的虚假信息的"⟩
theorem rule_fc2036c8f60a_38 (e : Evidence) (i : Position) :
    review check_fc2036c8f60a_38 e i = .listed ↔
    e.applies check_fc2036c8f60a_38 i (words check_fc2036c8f60a_38 i) = .yes ∧
    e.fact check_fc2036c8f60a_38 i (words check_fc2036c8f60a_38 i) = .yes :=
  positive_iff check_fc2036c8f60a_38 e i
example : tests check_fc2036c8f60a_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十九条（节选）　对违反本条例规定的单位或个人，地级市以上航道部门除责令其停止违法行为、限期采取补救措施、排除妨碍、赔偿损失外，按下列规定处罚：（一）违反本条例第九条、第二十五条规定，侵占、损毁航道、航道设施或船闸及其附属设施的，处以不超过损失赔偿费４０％的罚款；（二）违反本条例第十三条、第十四条、第十九条规定，未经批准或不按批准范围擅自进行施工作业的，责令其停止施工、限期拆除建筑物或设施，并处１万元以上３万元以下罚款；施工完毕不及时清除遗留物的，责令其限期清除，并处以１万元以上２万元以下罚款；
按引导语核对前两项的归属
-/
def check_07285a1726b2_29 : Rule :=
  ⟨"对违反本条例规定的单位或个人，地级市以上航道部门除责令其停止违法行为、限期采取补救措施、排除妨碍、赔偿损失外，按下列规定处罚", .member, "违反本条例第九条、第二十五条规定，侵占、损毁航道、航道设施或船闸及其附属设施的，处以不超过损失赔偿费４０％的罚款", "违反本条例第十三条、第十四条、第十九条规定，未经批准或不按批准范围擅自进行施工作业的，责令其停止施工、限期拆除建筑物或设施，并处１万元以上３万元以下罚款；施工完毕不及时清除遗留物的，责令其限期清除，并处以１万元以上２万元以下罚款"⟩
theorem rule_07285a1726b2_29 (e : Evidence) (i : Position) :
    review check_07285a1726b2_29 e i = .listed ↔
    e.applies check_07285a1726b2_29 i (words check_07285a1726b2_29 i) = .yes ∧
    e.fact check_07285a1726b2_29 i (words check_07285a1726b2_29 i) = .yes :=
  positive_iff check_07285a1726b2_29 e i
example : tests check_07285a1726b2_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第七条（节选）　设立行政事业性收费项目，应当有下列依据之一：（一）法律；（二）行政法规、国务院有关规定；
按引导语核对前两项的归属
-/
def check_89d8cbfbea7f_7 : Rule :=
  ⟨"设立行政事业性收费项目，应当有下列依据之一", .member, "法律", "行政法规、国务院有关规定"⟩
theorem rule_89d8cbfbea7f_7 (e : Evidence) (i : Position) :
    review check_89d8cbfbea7f_7 e i = .listed ↔
    e.applies check_89d8cbfbea7f_7 i (words check_89d8cbfbea7f_7 i) = .yes ∧
    e.fact check_89d8cbfbea7f_7 i (words check_89d8cbfbea7f_7 i) = .yes :=
  positive_iff check_89d8cbfbea7f_7 e i
example : tests check_89d8cbfbea7f_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十四条（节选）　行政机关及其工作人员违反本条例的规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予记过处分；情节严重的，给予记大过、降级、撤职处分：（一）对不符合法定条件的申请批准行政许可或者超越法定职权作出批准行政许可决定的；（二）对符合法定条件的申请不予批准的；
按引导语核对前两项的归属
-/
def check_dcb392ab084b_44 : Rule :=
  ⟨"行政机关及其工作人员违反本条例的规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予记过处分；情节严重的，给予记大过、降级、撤职处分", .member, "对不符合法定条件的申请批准行政许可或者超越法定职权作出批准行政许可决定的", "对符合法定条件的申请不予批准的"⟩
theorem rule_dcb392ab084b_44 (e : Evidence) (i : Position) :
    review check_dcb392ab084b_44 e i = .listed ↔
    e.applies check_dcb392ab084b_44 i (words check_dcb392ab084b_44 i) = .yes ∧
    e.fact check_dcb392ab084b_44 i (words check_dcb392ab084b_44 i) = .yes :=
  positive_iff check_dcb392ab084b_44 e i
example : tests check_dcb392ab084b_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十四条（节选）　各级人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由有关机关责令改正，对主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定调查核实、确认见义勇为的；（二）未按照规定奖励、保障见义勇为人员的；
按引导语核对前两项的归属
-/
def check_7bee37c14c0c_34 : Rule :=
  ⟨"各级人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由有关机关责令改正，对主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定调查核实、确认见义勇为的", "未按照规定奖励、保障见义勇为人员的"⟩
theorem rule_7bee37c14c0c_34 (e : Evidence) (i : Position) :
    review check_7bee37c14c0c_34 e i = .listed ↔
    e.applies check_7bee37c14c0c_34 i (words check_7bee37c14c0c_34 i) = .yes ∧
    e.fact check_7bee37c14c0c_34 i (words check_7bee37c14c0c_34 i) = .yes :=
  positive_iff check_7bee37c14c0c_34 e i
example : tests check_7bee37c14c0c_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第八条（节选）　计算机信息系统安全保护等级根据计算机信息系统在国家安全、经济建设、社会生活中的重要程度，计算机信息系统受到破坏后对国家安全、社会秩序、公共利益以及公民、法人和其他组织的合法权益的危害程度等因素确定，分为五级：（一）计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益造成损害，但不损害国家安全、社会秩序和公共利益的，为第一级；（二）计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益产生严重损害，或者可能对社会秩序和公共利益造成损害，但不损害国家安全的，为第二级；
按引导语核对前两项的归属
-/
def check_ff0f08617738_8 : Rule :=
  ⟨"计算机信息系统安全保护等级根据计算机信息系统在国家安全、经济建设、社会生活中的重要程度，计算机信息系统受到破坏后对国家安全、社会秩序、公共利益以及公民、法人和其他组织的合法权益的危害程度等因素确定，分为五级", .member, "计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益造成损害，但不损害国家安全、社会秩序和公共利益的，为第一级", "计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益产生严重损害，或者可能对社会秩序和公共利益造成损害，但不损害国家安全的，为第二级"⟩
theorem rule_ff0f08617738_8 (e : Evidence) (i : Position) :
    review check_ff0f08617738_8 e i = .listed ↔
    e.applies check_ff0f08617738_8 i (words check_ff0f08617738_8 i) = .yes ∧
    e.fact check_ff0f08617738_8 i (words check_ff0f08617738_8 i) = .yes :=
  positive_iff check_ff0f08617738_8 e i
example : tests check_ff0f08617738_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十八条（节选）　第二级以上计算机信息系统的运营、使用单位应当建立并执行下列安全管理制度：（一）计算机机房安全管理制度；（二）安全责任制度；
按引导语核对前两项义务
-/
def check_ff0f08617738_18 : Rule :=
  ⟨"第二级以上计算机信息系统的运营、使用单位应当建立并执行下列安全管理制度", .must, "计算机机房安全管理制度", "安全责任制度"⟩
theorem rule_ff0f08617738_18 (e : Evidence) (i : Position) :
    review check_ff0f08617738_18 e i = .fulfilled ↔
    e.applies check_ff0f08617738_18 i (words check_ff0f08617738_18 i) = .yes ∧
    e.fact check_ff0f08617738_18 i (words check_ff0f08617738_18 i) = .yes :=
  positive_iff check_ff0f08617738_18 e i
example : tests check_ff0f08617738_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十五条（节选）　任何单位和个人不得利用计算机信息系统制作、传播、复制下列信息：（一）反对宪法确定的基本原则的；（二）危害国家统一、主权和领土完整的；
按引导语核对前两项禁止事项
-/
def check_ff0f08617738_25 : Rule :=
  ⟨"任何单位和个人不得利用计算机信息系统制作、传播、复制下列信息", .ban, "反对宪法确定的基本原则的", "危害国家统一、主权和领土完整的"⟩
theorem rule_ff0f08617738_25 (e : Evidence) (i : Position) :
    review check_ff0f08617738_25 e i = .prohibited ↔
    e.applies check_ff0f08617738_25 i (words check_ff0f08617738_25 i) = .yes ∧
    e.fact check_ff0f08617738_25 i (words check_ff0f08617738_25 i) = .yes :=
  positive_iff check_ff0f08617738_25 e i
example : tests check_ff0f08617738_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十条（节选）　违反本条例，有下列行为之一的，由公安机关责令限期改正，给予警告；逾期不改的，对单位的主管人员、其他直接责任人员可以处五千元以下罚款，对单位可以处一万五千元以下罚款:（一）第二级以上计算机信息系统的运营、使用单位违反本条例第十一条规定，未建立安全保护组织的；（二）第二级以上计算机信息系统的运营、使用单位违反本条例第十二条规定，计算机信息系统投入使用前未经符合国家规定的安全等级测评机构测评合格的;
按引导语核对前两项的归属
-/
def check_ff0f08617738_40 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由公安机关责令限期改正，给予警告；逾期不改的，对单位的主管人员、其他直接责任人员可以处五千元以下罚款，对单位可以处一万五千元以下罚款", .member, "第二级以上计算机信息系统的运营、使用单位违反本条例第十一条规定，未建立安全保护组织的", "第二级以上计算机信息系统的运营、使用单位违反本条例第十二条规定，计算机信息系统投入使用前未经符合国家规定的安全等级测评机构测评合格的"⟩
theorem rule_ff0f08617738_40 (e : Evidence) (i : Position) :
    review check_ff0f08617738_40 e i = .listed ↔
    e.applies check_ff0f08617738_40 i (words check_ff0f08617738_40 i) = .yes ∧
    e.fact check_ff0f08617738_40 i (words check_ff0f08617738_40 i) = .yes :=
  positive_iff check_ff0f08617738_40 e i
example : tests check_ff0f08617738_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第五十九条（节选）　驾驶机动车有下列行为之一的，责令改正，处警告或者二百元罚款：（一）在机动车道内未按照规定车道行驶，或者变更车道时影响其他车辆正常行驶的；（二）遇前方停车排队等候或者缓慢行驶时，未依次等候，从前方车辆两侧穿插或者超越行驶的；
按引导语核对前两项的归属
-/
def check_9798e26ad56c_59 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，责令改正，处警告或者二百元罚款", .member, "在机动车道内未按照规定车道行驶，或者变更车道时影响其他车辆正常行驶的", "遇前方停车排队等候或者缓慢行驶时，未依次等候，从前方车辆两侧穿插或者超越行驶的"⟩
theorem rule_9798e26ad56c_59 (e : Evidence) (i : Position) :
    review check_9798e26ad56c_59 e i = .listed ↔
    e.applies check_9798e26ad56c_59 i (words check_9798e26ad56c_59 i) = .yes ∧
    e.fact check_9798e26ad56c_59 i (words check_9798e26ad56c_59 i) = .yes :=
  positive_iff check_9798e26ad56c_59 e i
example : tests check_9798e26ad56c_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十九条（节选）　公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员、其他直接责任人员，或者有关工作人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定条件、程序作出审批决定或者发放牌证、许可证的；（二）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的；
按引导语核对前两项的归属
-/
def check_9798e26ad56c_69 : Rule :=
  ⟨"公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员、其他直接责任人员，或者有关工作人员给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定条件、程序作出审批决定或者发放牌证、许可证的", "违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的"⟩
theorem rule_9798e26ad56c_69 (e : Evidence) (i : Position) :
    review check_9798e26ad56c_69 e i = .listed ↔
    e.applies check_9798e26ad56c_69 i (words check_9798e26ad56c_69 i) = .yes ∧
    e.fact check_9798e26ad56c_69 i (words check_9798e26ad56c_69 i) = .yes :=
  positive_iff check_9798e26ad56c_69 e i
example : tests check_9798e26ad56c_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十三条（节选）　对预算草案及其报告、预算执行情况的报告，主要审查以下内容：（一）遵守预算法和有关法律、法规的情况；（二）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；
按引导语核对前两项的归属
-/
def check_591612901918_13 : Rule :=
  ⟨"对预算草案及其报告、预算执行情况的报告，主要审查以下内容", .member, "遵守预算法和有关法律、法规的情况", "上一年预算执行情况是否符合本级人民代表大会预算决议的要求"⟩
theorem rule_591612901918_13 (e : Evidence) (i : Position) :
    review check_591612901918_13 e i = .listed ↔
    e.applies check_591612901918_13 i (words check_591612901918_13 i) = .yes ∧
    e.fact check_591612901918_13 i (words check_591612901918_13 i) = .yes :=
  positive_iff check_591612901918_13 e i
example : tests check_591612901918_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十三条（节选）　在本级预算执行中遇有下列预算收支变化之一的，人民政府财政部门应当及时向本级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构通报：（一）预计预算总收入减收额超过预算额5%的；（二）人民代表大会批准预算决议中强调确保的预算支出项目预计需要调减指标的；
按引导语核对前两项的归属
-/
def check_591612901918_23 : Rule :=
  ⟨"在本级预算执行中遇有下列预算收支变化之一的，人民政府财政部门应当及时向本级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构通报", .member, "预计预算总收入减收额超过预算额5%的", "人民代表大会批准预算决议中强调确保的预算支出项目预计需要调减指标的"⟩
theorem rule_591612901918_23 (e : Evidence) (i : Position) :
    review check_591612901918_23 e i = .listed ↔
    e.applies check_591612901918_23 i (words check_591612901918_23 i) = .yes ∧
    e.fact check_591612901918_23 i (words check_591612901918_23 i) = .yes :=
  positive_iff check_591612901918_23 e i
example : tests check_591612901918_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十四条（节选）　各级人民代表大会常务委员会对本级预算调整方案重点审查下列内容：（一）预算调整是否符合预算法及本条例的规定；（二）预算调整方案的编制是否完整、细化，是否符合本条例第三十三条的规定；
按引导语核对前两项的归属
-/
def check_591612901918_34 : Rule :=
  ⟨"各级人民代表大会常务委员会对本级预算调整方案重点审查下列内容", .member, "预算调整是否符合预算法及本条例的规定", "预算调整方案的编制是否完整、细化，是否符合本条例第三十三条的规定"⟩
theorem rule_591612901918_34 (e : Evidence) (i : Position) :
    review check_591612901918_34 e i = .listed ↔
    e.applies check_591612901918_34 i (words check_591612901918_34 i) = .yes ∧
    e.fact check_591612901918_34 i (words check_591612901918_34 i) = .yes :=
  positive_iff check_591612901918_34 e i
example : tests check_591612901918_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十五条（节选）　食品小作坊生产加工食品不得使用下列原料：（一）超过保质期食品、腐败变质或者其他感官性状异常的食品原料；（二）废弃食用油脂及其制品；
按引导语核对前两项禁止事项
-/
def check_3a2b557dc59b_15 : Rule :=
  ⟨"食品小作坊生产加工食品不得使用下列原料", .ban, "超过保质期食品、腐败变质或者其他感官性状异常的食品原料", "废弃食用油脂及其制品"⟩
theorem rule_3a2b557dc59b_15 (e : Evidence) (i : Position) :
    review check_3a2b557dc59b_15 e i = .prohibited ↔
    e.applies check_3a2b557dc59b_15 i (words check_3a2b557dc59b_15 i) = .yes ∧
    e.fact check_3a2b557dc59b_15 i (words check_3a2b557dc59b_15 i) = .yes :=
  positive_iff check_3a2b557dc59b_15 e i
example : tests check_3a2b557dc59b_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第五十九条（节选）　食品药品监督管理部门有下列情形之一的，责令改正；对其直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不按照本条例和相关法律法规规定履行职责的；（二）实施监督检查、监督抽查时违反规定的；
按引导语核对前两项的归属
-/
def check_3a2b557dc59b_59 : Rule :=
  ⟨"食品药品监督管理部门有下列情形之一的，责令改正；对其直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "不按照本条例和相关法律法规规定履行职责的", "实施监督检查、监督抽查时违反规定的"⟩
theorem rule_3a2b557dc59b_59 (e : Evidence) (i : Position) :
    review check_3a2b557dc59b_59 e i = .listed ↔
    e.applies check_3a2b557dc59b_59 i (words check_3a2b557dc59b_59 i) = .yes ∧
    e.fact check_3a2b557dc59b_59 i (words check_3a2b557dc59b_59 i) = .yes :=
  positive_iff check_3a2b557dc59b_59 e i
example : tests check_3a2b557dc59b_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
