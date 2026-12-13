import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十七条（节选）　承包期内，除下列特殊情形之外，发包方不得调整承包地：（一）因自然灾害严重毁损承包地的；（二）承包地被国家征收，承包方自愿放弃货币等补偿（地上附着物和青苗补偿费除外），要求继续承包土地的；
按引导语核对前两项的归属
-/
def check_80fe59cdfa5f_17 : Rule :=
  ⟨"承包期内，除下列特殊情形之外，发包方不得调整承包地", .member, "因自然灾害严重毁损承包地的", "承包地被国家征收，承包方自愿放弃货币等补偿（地上附着物和青苗补偿费除外），要求继续承包土地的"⟩
theorem rule_80fe59cdfa5f_17 (e : Evidence) (i : Position) :
    review check_80fe59cdfa5f_17 e i = .listed ↔
    e.applies check_80fe59cdfa5f_17 i (words check_80fe59cdfa5f_17 i) = .yes ∧
    e.fact check_80fe59cdfa5f_17 i (words check_80fe59cdfa5f_17 i) = .yes :=
  positive_iff check_80fe59cdfa5f_17 e i
example : tests check_80fe59cdfa5f_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十二条（节选）　承包期内，发包方不得收回以家庭承包方式承包的农村土地，但是有下列情形之一的除外：（一）耕地、草地农村承包经营户内家庭成员全部死亡的；（二）林地农村承包经营户内家庭成员全部死亡且无继承人的；
按引导语核对前两项的归属
-/
def check_80fe59cdfa5f_22 : Rule :=
  ⟨"承包期内，发包方不得收回以家庭承包方式承包的农村土地，但是有下列情形之一的除外", .member, "耕地、草地农村承包经营户内家庭成员全部死亡的", "林地农村承包经营户内家庭成员全部死亡且无继承人的"⟩
theorem rule_80fe59cdfa5f_22 (e : Evidence) (i : Position) :
    review check_80fe59cdfa5f_22 e i = .listed ↔
    e.applies check_80fe59cdfa5f_22 i (words check_80fe59cdfa5f_22 i) = .yes ∧
    e.fact check_80fe59cdfa5f_22 i (words check_80fe59cdfa5f_22 i) = .yes :=
  positive_iff check_80fe59cdfa5f_22 e i
example : tests check_80fe59cdfa5f_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第五条（节选）　农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：（一）农业生产资料的购买、使用；（二）农产品的生产、销售、加工、运输、贮藏及其他相关服务；
按引导语核对前两项的归属
-/
def check_9c84d3cee64d_5 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务", .member, "农业生产资料的购买、使用", "农产品的生产、销售、加工、运输、贮藏及其他相关服务"⟩
theorem rule_9c84d3cee64d_5 (e : Evidence) (i : Position) :
    review check_9c84d3cee64d_5 e i = .listed ↔
    e.applies check_9c84d3cee64d_5 i (words check_9c84d3cee64d_5 i) = .yes ∧
    e.fact check_9c84d3cee64d_5 i (words check_9c84d3cee64d_5 i) = .yes :=
  positive_iff check_9c84d3cee64d_5 e i
example : tests check_9c84d3cee64d_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十九条（节选）　台湾同胞投资者及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，享受下列待遇：（一）在购买或者租赁住房、住宿、医疗、旅游、交通、通信等生活消费方面，按照有关规定享受大陆同胞同等待遇。（二）在台湾地区或者其他国家和地区取得有效机动车驾驶资格的，可以按照有关规定在居留或者居住地公安机关车辆管理所提出申领机动车驾驶证或者临时机动车驾驶许可。
按引导语核对前两项的归属
-/
def check_831bb188b522_19 : Rule :=
  ⟨"台湾同胞投资者及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，享受下列待遇", .member, "在购买或者租赁住房、住宿、医疗、旅游、交通、通信等生活消费方面，按照有关规定享受大陆同胞同等待遇", "在台湾地区或者其他国家和地区取得有效机动车驾驶资格的，可以按照有关规定在居留或者居住地公安机关车辆管理所提出申领机动车驾驶证或者临时机动车驾驶许可"⟩
theorem rule_831bb188b522_19 (e : Evidence) (i : Position) :
    review check_831bb188b522_19 e i = .listed ↔
    e.applies check_831bb188b522_19 i (words check_831bb188b522_19 i) = .yes ∧
    e.fact check_831bb188b522_19 i (words check_831bb188b522_19 i) = .yes :=
  positive_iff check_831bb188b522_19 e i
example : tests check_831bb188b522_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十四条（节选）　有下列侵害妇女合法权益行为之一尚不构成犯罪的，由其户籍所在地或者经常居住地的乡（镇）人民政府、城市街道办事处予以批评教育；属干部、职工的，由所在单位或者上级主管部门责令改正，并根据其情节轻重给予行政处分；构成犯罪的，依法追究刑事责任：（一）干涉妇女婚姻自由的；（二）歧视、虐待生育女婴或者不生育、无生育能力妇女的；
按引导语核对前两项的归属
-/
def check_b7a8eaecd83d_44 : Rule :=
  ⟨"有下列侵害妇女合法权益行为之一尚不构成犯罪的，由其户籍所在地或者经常居住地的乡（镇）人民政府、城市街道办事处予以批评教育；属干部、职工的，由所在单位或者上级主管部门责令改正，并根据其情节轻重给予行政处分；构成犯罪的，依法追究刑事责任", .member, "干涉妇女婚姻自由的", "歧视、虐待生育女婴或者不生育、无生育能力妇女的"⟩
theorem rule_b7a8eaecd83d_44 (e : Evidence) (i : Position) :
    review check_b7a8eaecd83d_44 e i = .listed ↔
    e.applies check_b7a8eaecd83d_44 i (words check_b7a8eaecd83d_44 i) = .yes ∧
    e.fact check_b7a8eaecd83d_44 i (words check_b7a8eaecd83d_44 i) = .yes :=
  positive_iff check_b7a8eaecd83d_44 e i
example : tests check_b7a8eaecd83d_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四条（节选）　乡、民族乡、镇的人民政府对依法属于村民自治范围内的事项不得干预，但对下列工作应当给予指导、支持和帮助：（一）村民自治章程、村规民约、村务公开等管理制度的建立与完善；（二）村民委员会及其成员的换届选举和民主评议；
按引导语核对前两项的归属
-/
def check_e485c6895669_4 : Rule :=
  ⟨"乡、民族乡、镇的人民政府对依法属于村民自治范围内的事项不得干预，但对下列工作应当给予指导、支持和帮助", .member, "村民自治章程、村规民约、村务公开等管理制度的建立与完善", "村民委员会及其成员的换届选举和民主评议"⟩
theorem rule_e485c6895669_4 (e : Evidence) (i : Position) :
    review check_e485c6895669_4 e i = .listed ↔
    e.applies check_e485c6895669_4 i (words check_e485c6895669_4 i) = .yes ∧
    e.fact check_e485c6895669_4 i (words check_e485c6895669_4 i) = .yes :=
  positive_iff check_e485c6895669_4 e i
example : tests check_e485c6895669_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四条（节选）　母婴保健技术服务主要包括下列事项：（一）有关母婴保健的科普知识宣传、教育和咨询；（二）婚前医学检查；
按引导语核对前两项的归属
-/
def check_9d360930a176_4 : Rule :=
  ⟨"母婴保健技术服务主要包括下列事项", .member, "有关母婴保健的科普知识宣传、教育和咨询", "婚前医学检查"⟩
theorem rule_9d360930a176_4 (e : Evidence) (i : Position) :
    review check_9d360930a176_4 e i = .listed ↔
    e.applies check_9d360930a176_4 i (words check_9d360930a176_4 i) = .yes ∧
    e.fact check_9d360930a176_4 i (words check_9d360930a176_4 i) = .yes :=
  positive_iff check_9d360930a176_4 e i
example : tests check_9d360930a176_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十条（节选）　专利权人及利害关系人应当依法行使其权利，不得有下列行为:（一）强制专利实施被许可人购买其他专利使用权;（二）强制专利实施被许可人只能将基于专利权人专利作出的改进专利卖回给专利权人;
按引导语核对前两项的归属
-/
def check_f1f6318e690d_40 : Rule :=
  ⟨"专利权人及利害关系人应当依法行使其权利，不得有下列行为", .member, "强制专利实施被许可人购买其他专利使用权", "强制专利实施被许可人只能将基于专利权人专利作出的改进专利卖回给专利权人"⟩
theorem rule_f1f6318e690d_40 (e : Evidence) (i : Position) :
    review check_f1f6318e690d_40 e i = .listed ↔
    e.applies check_f1f6318e690d_40 i (words check_f1f6318e690d_40 i) = .yes ∧
    e.fact check_f1f6318e690d_40 i (words check_f1f6318e690d_40 i) = .yes :=
  positive_iff check_f1f6318e690d_40 e i
example : tests check_f1f6318e690d_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十二条（节选）　世界遗产地禁止实施以下行为：（一）污染环境，破坏生物多样性、地质遗迹、自然景观以及文物的；（二）非法采伐林木、采挖野生植物，损坏古树名木和珍贵树木的；
按引导语核对前两项禁止事项
-/
def check_bd567fc22f64_32 : Rule :=
  ⟨"世界遗产地禁止实施以下行为", .ban, "污染环境，破坏生物多样性、地质遗迹、自然景观以及文物的", "非法采伐林木、采挖野生植物，损坏古树名木和珍贵树木的"⟩
theorem rule_bd567fc22f64_32 (e : Evidence) (i : Position) :
    review check_bd567fc22f64_32 e i = .prohibited ↔
    e.applies check_bd567fc22f64_32 i (words check_bd567fc22f64_32 i) = .yes ∧
    e.fact check_bd567fc22f64_32 i (words check_bd567fc22f64_32 i) = .yes :=
  positive_iff check_bd567fc22f64_32 e i
example : tests check_bd567fc22f64_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第八条（节选）　经营者依法享有下列价格权利：（一）制定、调整属于经营者定价范围的价格；（二）在政府指导价规定的幅度内制定价格；
按引导语核对前两项的归属
-/
def check_b18bf3acba7a_8 : Rule :=
  ⟨"经营者依法享有下列价格权利", .member, "制定、调整属于经营者定价范围的价格", "在政府指导价规定的幅度内制定价格"⟩
theorem rule_b18bf3acba7a_8 (e : Evidence) (i : Position) :
    review check_b18bf3acba7a_8 e i = .listed ↔
    e.applies check_b18bf3acba7a_8 i (words check_b18bf3acba7a_8 i) = .yes ∧
    e.fact check_b18bf3acba7a_8 i (words check_b18bf3acba7a_8 i) = .yes :=
  positive_iff check_b18bf3acba7a_8 e i
example : tests check_b18bf3acba7a_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十五条（节选）　以下列情节之一的，从重处罚：（一）屡查屡犯的；（二）伪造、涂改账簿或毁损凭证的；
按引导语核对前两项的归属
-/
def check_b18bf3acba7a_45 : Rule :=
  ⟨"以下列情节之一的，从重处罚", .member, "屡查屡犯的", "伪造、涂改账簿或毁损凭证的"⟩
theorem rule_b18bf3acba7a_45 (e : Evidence) (i : Position) :
    review check_b18bf3acba7a_45 e i = .listed ↔
    e.applies check_b18bf3acba7a_45 i (words check_b18bf3acba7a_45 i) = .yes ∧
    e.fact check_b18bf3acba7a_45 i (words check_b18bf3acba7a_45 i) = .yes :=
  positive_iff check_b18bf3acba7a_45 e i
example : tests check_b18bf3acba7a_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十五条（节选）　省人民政府企业技术创新主管部门应通过下列形式对企业技术创新进行指导和服务：（一）编制、公布本省行政区域内的企业技术创新规划；（二）根据国家和省产业、技术政策编制、发布本省行政区域内企业技术创新的指南；
按引导语核对前两项的归属
-/
def check_6672fb9fa0a5_15 : Rule :=
  ⟨"省人民政府企业技术创新主管部门应通过下列形式对企业技术创新进行指导和服务", .member, "编制、公布本省行政区域内的企业技术创新规划", "根据国家和省产业、技术政策编制、发布本省行政区域内企业技术创新的指南"⟩
theorem rule_6672fb9fa0a5_15 (e : Evidence) (i : Position) :
    review check_6672fb9fa0a5_15 e i = .listed ↔
    e.applies check_6672fb9fa0a5_15 i (words check_6672fb9fa0a5_15 i) = .yes ∧
    e.fact check_6672fb9fa0a5_15 i (words check_6672fb9fa0a5_15 i) = .yes :=
  positive_iff check_6672fb9fa0a5_15 e i
example : tests check_6672fb9fa0a5_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十五条（节选）　禁止在传统村落保护范围内进行下列违反传统村落保护发展规划的活动：（一）破坏传统格局和历史风貌的开山、采石、取土、开矿、填湖造地等活动；（二）占用传统村落保护发展规划确定保留的生态绿地、河湖水域、塔桥亭阁、堤坝涵洞、道路等自然景观和历史环境要素；
按引导语核对前两项的归属
-/
def check_2faf9ab3acd2_25 : Rule :=
  ⟨"禁止在传统村落保护范围内进行下列违反传统村落保护发展规划的活动", .member, "破坏传统格局和历史风貌的开山、采石、取土、开矿、填湖造地等活动", "占用传统村落保护发展规划确定保留的生态绿地、河湖水域、塔桥亭阁、堤坝涵洞、道路等自然景观和历史环境要素"⟩
theorem rule_2faf9ab3acd2_25 (e : Evidence) (i : Position) :
    review check_2faf9ab3acd2_25 e i = .listed ↔
    e.applies check_2faf9ab3acd2_25 i (words check_2faf9ab3acd2_25 i) = .yes ∧
    e.fact check_2faf9ab3acd2_25 i (words check_2faf9ab3acd2_25 i) = .yes :=
  positive_iff check_2faf9ab3acd2_25 e i
example : tests check_2faf9ab3acd2_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十六条（节选）　禁止在传统村落保护范围内进行下列损坏传统建筑的行为：（一）擅自拆除、迁建传统建筑；（二）拆卸传统建筑的构件；
按引导语核对前两项的归属
-/
def check_2faf9ab3acd2_26 : Rule :=
  ⟨"禁止在传统村落保护范围内进行下列损坏传统建筑的行为", .member, "擅自拆除、迁建传统建筑", "拆卸传统建筑的构件"⟩
theorem rule_2faf9ab3acd2_26 (e : Evidence) (i : Position) :
    review check_2faf9ab3acd2_26 e i = .listed ↔
    e.applies check_2faf9ab3acd2_26 i (words check_2faf9ab3acd2_26 i) = .yes ∧
    e.fact check_2faf9ab3acd2_26 i (words check_2faf9ab3acd2_26 i) = .yes :=
  positive_iff check_2faf9ab3acd2_26 e i
example : tests check_2faf9ab3acd2_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十五条（节选）　见义勇为保护奖励基金的来源：（一）本级人民政府财政预算拨款；（二）社会团体、企业事业单位及个人捐赠；
按引导语核对前两项的归属
-/
def check_4596a561c399_25 : Rule :=
  ⟨"见义勇为保护奖励基金的来源", .member, "本级人民政府财政预算拨款", "社会团体、企业事业单位及个人捐赠"⟩
theorem rule_4596a561c399_25 (e : Evidence) (i : Position) :
    review check_4596a561c399_25 e i = .listed ↔
    e.applies check_4596a561c399_25 i (words check_4596a561c399_25 i) = .yes ∧
    e.fact check_4596a561c399_25 i (words check_4596a561c399_25 i) = .yes :=
  positive_iff check_4596a561c399_25 e i
example : tests check_4596a561c399_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十四条（节选）　地方各级人民政府、相关职能部门和单位有下列行为之一，造成严重后果的，由有权机关对相关责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照国家规定、国土空间规划和消防专项规划以及相关技术标准建设城市消防站、乡镇（街道）消防站（队）、专业消防站、微型消防站、消防通信指挥中心、消防训练基地和灭火救援装备储备基地的；（二）未按照城乡消防规划和国家有关标准安装、维修市政消火栓的；
按引导语核对前两项的归属
-/
def check_bb0f49ef4a59_24 : Rule :=
  ⟨"地方各级人民政府、相关职能部门和单位有下列行为之一，造成严重后果的，由有权机关对相关责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照国家规定、国土空间规划和消防专项规划以及相关技术标准建设城市消防站、乡镇（街道）消防站（队）、专业消防站、微型消防站、消防通信指挥中心、消防训练基地和灭火救援装备储备基地的", "未按照城乡消防规划和国家有关标准安装、维修市政消火栓的"⟩
theorem rule_bb0f49ef4a59_24 (e : Evidence) (i : Position) :
    review check_bb0f49ef4a59_24 e i = .listed ↔
    e.applies check_bb0f49ef4a59_24 i (words check_bb0f49ef4a59_24 i) = .yes ∧
    e.fact check_bb0f49ef4a59_24 i (words check_bb0f49ef4a59_24 i) = .yes :=
  positive_iff check_bb0f49ef4a59_24 e i
example : tests check_bb0f49ef4a59_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十条（节选）　符合下列情形之一的，由县级以上人民政府或卫生行政部门、红十字会依照国家有关规定给予表彰和奖励：（一）公民无偿献血累计1000毫升以上的；（二）单位或街道办事处、乡（镇）人民政府连续五年超额完成献血工作计划任务的；
按引导语核对前两项的归属
-/
def check_ca6aba71fa52_20 : Rule :=
  ⟨"符合下列情形之一的，由县级以上人民政府或卫生行政部门、红十字会依照国家有关规定给予表彰和奖励", .member, "公民无偿献血累计1000毫升以上的", "单位或街道办事处、乡（镇）人民政府连续五年超额完成献血工作计划任务的"⟩
theorem rule_ca6aba71fa52_20 (e : Evidence) (i : Position) :
    review check_ca6aba71fa52_20 e i = .listed ↔
    e.applies check_ca6aba71fa52_20 i (words check_ca6aba71fa52_20 i) = .yes ∧
    e.fact check_ca6aba71fa52_20 i (words check_ca6aba71fa52_20 i) = .yes :=
  positive_iff check_ca6aba71fa52_20 e i
example : tests check_ca6aba71fa52_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六十九条（节选）　本条例下列用语的含义：（一）县道是指除国道、省道以外的县际间公路以及连接县（市、区）人民政府所在地与乡（镇）人民政府所在地和主要商品生产、集散地的公路；（二）乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡（镇）人民政府所在地与建制村的公路；
按引导语核对前两项的归属
-/
def check_a98e25c936a4_69 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道是指除国道、省道以外的县际间公路以及连接县（市、区）人民政府所在地与乡（镇）人民政府所在地和主要商品生产、集散地的公路", "乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡（镇）人民政府所在地与建制村的公路"⟩
theorem rule_a98e25c936a4_69 (e : Evidence) (i : Position) :
    review check_a98e25c936a4_69 e i = .listed ↔
    e.applies check_a98e25c936a4_69 i (words check_a98e25c936a4_69 i) = .yes ∧
    e.fact check_a98e25c936a4_69 i (words check_a98e25c936a4_69 i) = .yes :=
  positive_iff check_a98e25c936a4_69 e i
example : tests check_a98e25c936a4_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十一条（节选）　有下列情形之一的，不予受理农药登记申请：（一）申请资料的真实性、完整性或者规范性不符合要求；（二）申请人不符合规定的资格；
按引导语核对前两项的归属
-/
def check_feb8921bf9fd_11 : Rule :=
  ⟨"有下列情形之一的，不予受理农药登记申请", .member, "申请资料的真实性、完整性或者规范性不符合要求", "申请人不符合规定的资格"⟩
theorem rule_feb8921bf9fd_11 (e : Evidence) (i : Position) :
    review check_feb8921bf9fd_11 e i = .listed ↔
    e.applies check_feb8921bf9fd_11 i (words check_feb8921bf9fd_11 i) = .yes ∧
    e.fact check_feb8921bf9fd_11 i (words check_feb8921bf9fd_11 i) = .yes :=
  positive_iff check_feb8921bf9fd_11 e i
example : tests check_feb8921bf9fd_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十八条（节选）　从事农药经营，应当具备国家规定的条件并取得农药经营许可证，但有下列情形之一的，不需要取得农药经营许可证：（一）专门经营卫生用农药的;（二）农药经营者在发证机关管辖的行政区域内设立分支机构的;
按引导语核对前两项的归属
-/
def check_feb8921bf9fd_18 : Rule :=
  ⟨"从事农药经营，应当具备国家规定的条件并取得农药经营许可证，但有下列情形之一的，不需要取得农药经营许可证", .member, "专门经营卫生用农药的", "农药经营者在发证机关管辖的行政区域内设立分支机构的"⟩
theorem rule_feb8921bf9fd_18 (e : Evidence) (i : Position) :
    review check_feb8921bf9fd_18 e i = .listed ↔
    e.applies check_feb8921bf9fd_18 i (words check_feb8921bf9fd_18 i) = .yes ∧
    e.fact check_feb8921bf9fd_18 i (words check_feb8921bf9fd_18 i) = .yes :=
  positive_iff check_feb8921bf9fd_18 e i
example : tests check_feb8921bf9fd_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第四十一条（节选）　县级以上地方人民政府农业农村主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正；对负有责任的领导人员和直接责任人员，依法给予处分；负有责任的领导人员和直接责任人员构成犯罪的，依法追究刑事责任：（一）不履行监督管理职责，所辖行政区域的违法农药生产、经营活动造成重大损失或者恶劣社会影响；（二）对不符合条件的申请人准予许可或者对符合条件的申请人拒不准予许可；
按引导语核对前两项的归属
-/
def check_feb8921bf9fd_41 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正；对负有责任的领导人员和直接责任人员，依法给予处分；负有责任的领导人员和直接责任人员构成犯罪的，依法追究刑事责任", .member, "不履行监督管理职责，所辖行政区域的违法农药生产、经营活动造成重大损失或者恶劣社会影响", "对不符合条件的申请人准予许可或者对符合条件的申请人拒不准予许可"⟩
theorem rule_feb8921bf9fd_41 (e : Evidence) (i : Position) :
    review check_feb8921bf9fd_41 e i = .listed ↔
    e.applies check_feb8921bf9fd_41 i (words check_feb8921bf9fd_41 i) = .yes ∧
    e.fact check_feb8921bf9fd_41 i (words check_feb8921bf9fd_41 i) = .yes :=
  positive_iff check_feb8921bf9fd_41 e i
example : tests check_feb8921bf9fd_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十条（节选）　司法鉴定机构有下列情形之一的，由省司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记；有违法所得的，没收违法所得：（一）因严重不负责任给当事人合法权益造成重大损失的；（二）具有本条例第四十九条规定的情形之一，并造成严重后果的；
按引导语核对前两项的归属
-/
def check_7268988f6dfc_50 : Rule :=
  ⟨"司法鉴定机构有下列情形之一的，由省司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记；有违法所得的，没收违法所得", .member, "因严重不负责任给当事人合法权益造成重大损失的", "具有本条例第四十九条规定的情形之一，并造成严重后果的"⟩
theorem rule_7268988f6dfc_50 (e : Evidence) (i : Position) :
    review check_7268988f6dfc_50 e i = .listed ↔
    e.applies check_7268988f6dfc_50 i (words check_7268988f6dfc_50 i) = .yes ∧
    e.fact check_7268988f6dfc_50 i (words check_7268988f6dfc_50 i) = .yes :=
  positive_iff check_7268988f6dfc_50 e i
example : tests check_7268988f6dfc_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十一条（节选）　司法鉴定人有下列情形之一的，由省或者市（州）司法行政部门依法给予警告，并责令改正；有违法所得的，没收违法所得：（一）同时在两个以上司法鉴定机构执业的；（二）超出登记的执业类别执业的；
按引导语核对前两项的归属
-/
def check_7268988f6dfc_51 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由省或者市（州）司法行政部门依法给予警告，并责令改正；有违法所得的，没收违法所得", .member, "同时在两个以上司法鉴定机构执业的", "超出登记的执业类别执业的"⟩
theorem rule_7268988f6dfc_51 (e : Evidence) (i : Position) :
    review check_7268988f6dfc_51 e i = .listed ↔
    e.applies check_7268988f6dfc_51 i (words check_7268988f6dfc_51 i) = .yes ∧
    e.fact check_7268988f6dfc_51 i (words check_7268988f6dfc_51 i) = .yes :=
  positive_iff check_7268988f6dfc_51 e i
example : tests check_7268988f6dfc_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十二条（节选）　司法鉴定人有下列情形之一的，由省司法行政部门给予停止执业三个月以上一年以下的处罚；情节严重的，撤销登记；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）因严重不负责任给当事人合法权益造成重大损失的；（二）具有本条例第五十一条规定的情形之一，造成严重后果的；
按引导语核对前两项的归属
-/
def check_7268988f6dfc_52 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由省司法行政部门给予停止执业三个月以上一年以下的处罚；情节严重的，撤销登记；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任", .member, "因严重不负责任给当事人合法权益造成重大损失的", "具有本条例第五十一条规定的情形之一，造成严重后果的"⟩
theorem rule_7268988f6dfc_52 (e : Evidence) (i : Position) :
    review check_7268988f6dfc_52 e i = .listed ↔
    e.applies check_7268988f6dfc_52 i (words check_7268988f6dfc_52 i) = .yes ∧
    e.fact check_7268988f6dfc_52 i (words check_7268988f6dfc_52 i) = .yes :=
  positive_iff check_7268988f6dfc_52 e i
example : tests check_7268988f6dfc_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十六条（节选）　对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见：（一）制定机关超越权限范围制定规范性文件；（二）超越法定权限减损公民、法人和其他组织权利或者增加其义务；
按引导语核对前两项的归属
-/
def check_7247cfc6f78e_26 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见", .member, "制定机关超越权限范围制定规范性文件", "超越法定权限减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_7247cfc6f78e_26 (e : Evidence) (i : Position) :
    review check_7247cfc6f78e_26 e i = .listed ↔
    e.applies check_7247cfc6f78e_26 i (words check_7247cfc6f78e_26 i) = .yes ∧
    e.fact check_7247cfc6f78e_26 i (words check_7247cfc6f78e_26 i) = .yes :=
  positive_iff check_7247cfc6f78e_26 e i
example : tests check_7247cfc6f78e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十七条（节选）　对规范性文件进行审查，发现规范性文件存在下列不适当情形之一的，应当提出意见：（一）采取的措施与其目的不符合比例原则；（二）明显违背社会主义核心价值观或者公序良俗；
按引导语核对前两项的归属
-/
def check_7247cfc6f78e_27 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列不适当情形之一的，应当提出意见", .member, "采取的措施与其目的不符合比例原则", "明显违背社会主义核心价值观或者公序良俗"⟩
theorem rule_7247cfc6f78e_27 (e : Evidence) (i : Position) :
    review check_7247cfc6f78e_27 e i = .listed ↔
    e.applies check_7247cfc6f78e_27 i (words check_7247cfc6f78e_27 i) = .yes ∧
    e.fact check_7247cfc6f78e_27 i (words check_7247cfc6f78e_27 i) = .yes :=
  positive_iff check_7247cfc6f78e_27 e i
example : tests check_7247cfc6f78e_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十六条（节选）　转移危险废物的，应当按照国家规定填写、运行危险废物电子或者纸质转移联单，并符合下列条件：（一）危险废物接受单位持有危险废物经营许可证，并同意接收；（二）危险废物的包装、运输符合国家有关标准、技术规范和要求；
按引导语核对前两项的归属
-/
def check_4c3f3d7c25e8_46 : Rule :=
  ⟨"转移危险废物的，应当按照国家规定填写、运行危险废物电子或者纸质转移联单，并符合下列条件", .member, "危险废物接受单位持有危险废物经营许可证，并同意接收", "危险废物的包装、运输符合国家有关标准、技术规范和要求"⟩
theorem rule_4c3f3d7c25e8_46 (e : Evidence) (i : Position) :
    review check_4c3f3d7c25e8_46 e i = .listed ↔
    e.applies check_4c3f3d7c25e8_46 i (words check_4c3f3d7c25e8_46 i) = .yes ∧
    e.fact check_4c3f3d7c25e8_46 i (words check_4c3f3d7c25e8_46 i) = .yes :=
  positive_iff check_4c3f3d7c25e8_46 e i
example : tests check_4c3f3d7c25e8_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十七条（节选）　有下列土地违法行为之一的，国土资源行政主管部门应当发出《责令停止土地违法行为通知书》或者《责令停止使用土地通知书》：（一）未经批准或者采取欺骗手段骗取批准非法占用土地的；（二）无权、越权批准占用土地的；
按引导语核对前两项的归属
-/
def check_adafe324f6f5_17 : Rule :=
  ⟨"有下列土地违法行为之一的，国土资源行政主管部门应当发出《责令停止土地违法行为通知书》或者《责令停止使用土地通知书》", .member, "未经批准或者采取欺骗手段骗取批准非法占用土地的", "无权、越权批准占用土地的"⟩
theorem rule_adafe324f6f5_17 (e : Evidence) (i : Position) :
    review check_adafe324f6f5_17 e i = .listed ↔
    e.applies check_adafe324f6f5_17 i (words check_adafe324f6f5_17 i) = .yes ∧
    e.fact check_adafe324f6f5_17 i (words check_adafe324f6f5_17 i) = .yes :=
  positive_iff check_adafe324f6f5_17 e i
example : tests check_adafe324f6f5_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十九条（节选）　本条例下列用语的含义：（一）土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象；（二）农用地，是指直接用于农业生产的土地，包括耕地、林地、草地、农田水利用地、养殖水面等；
按引导语核对前两项的归属
-/
def check_bc2c28dcaf05_69 : Rule :=
  ⟨"本条例下列用语的含义", .member, "土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象", "农用地，是指直接用于农业生产的土地，包括耕地、林地、草地、农田水利用地、养殖水面等"⟩
theorem rule_bc2c28dcaf05_69 (e : Evidence) (i : Position) :
    review check_bc2c28dcaf05_69 e i = .listed ↔
    e.applies check_bc2c28dcaf05_69 i (words check_bc2c28dcaf05_69 i) = .yes ∧
    e.fact check_bc2c28dcaf05_69 i (words check_bc2c28dcaf05_69 i) = .yes :=
  positive_iff check_bc2c28dcaf05_69 e i
example : tests check_bc2c28dcaf05_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十五条（节选）　居民选举委员会在投票选举前应当做如下工作：（一）核实参加选举的人数；（二）核实并公布委托投票情况；
按引导语核对前两项的归属
-/
def check_460ad363fe79_25 : Rule :=
  ⟨"居民选举委员会在投票选举前应当做如下工作", .member, "核实参加选举的人数", "核实并公布委托投票情况"⟩
theorem rule_460ad363fe79_25 (e : Evidence) (i : Position) :
    review check_460ad363fe79_25 e i = .listed ↔
    e.applies check_460ad363fe79_25 i (words check_460ad363fe79_25 i) = .yes ∧
    e.fact check_460ad363fe79_25 i (words check_460ad363fe79_25 i) = .yes :=
  positive_iff check_460ad363fe79_25 e i
example : tests check_460ad363fe79_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十二条（节选）　居民委员会主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：（一）有妇女获得过半数选票的，应当首先确定得票最多的妇女当选，其余委员的当选人按照得票多少的顺序确定；（二）没有妇女获得过半数选票的，应当在委员的应选人数中确定一个名额另行选举妇女成员，其余委员的当选人按照得票多少的顺序确定。
按引导语核对前两项的归属
-/
def check_460ad363fe79_32 : Rule :=
  ⟨"居民委员会主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定", .member, "有妇女获得过半数选票的，应当首先确定得票最多的妇女当选，其余委员的当选人按照得票多少的顺序确定", "没有妇女获得过半数选票的，应当在委员的应选人数中确定一个名额另行选举妇女成员，其余委员的当选人按照得票多少的顺序确定"⟩
theorem rule_460ad363fe79_32 (e : Evidence) (i : Position) :
    review check_460ad363fe79_32 e i = .listed ↔
    e.applies check_460ad363fe79_32 i (words check_460ad363fe79_32 i) = .yes ∧
    e.fact check_460ad363fe79_32 i (words check_460ad363fe79_32 i) = .yes :=
  positive_iff check_460ad363fe79_32 e i
example : tests check_460ad363fe79_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第四十四条（节选）　本条例下列用语的含义是：（一）“城镇排水”是指在城镇生活、生产活动中产生的（属于或处理后达到国家允许排放标准的）污水和降水径流，经城镇排水系统收集、输送、处理（净化、利用，如中水、再生水利用等）与达标排放的行为。（二）“城镇排水与污水处理设施”是指依照国家标准设计建设的城镇污水处理厂（站）、排水管网、中水管网、检查井、雨水井、跌水井、计量器、加压站等各类设施以及城镇区域内具有排水功能的河道、沟渠等组成的总体。
按引导语核对前两项的归属
-/
def check_54a1352e089c_44 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "“城镇排水”是指在城镇生活、生产活动中产生的（属于或处理后达到国家允许排放标准的）污水和降水径流，经城镇排水系统收集、输送、处理（净化、利用，如中水、再生水利用等）与达标排放的行为", "“城镇排水与污水处理设施”是指依照国家标准设计建设的城镇污水处理厂（站）、排水管网、中水管网、检查井、雨水井、跌水井、计量器、加压站等各类设施以及城镇区域内具有排水功能的河道、沟渠等组成的总体"⟩
theorem rule_54a1352e089c_44 (e : Evidence) (i : Position) :
    review check_54a1352e089c_44 e i = .listed ↔
    e.applies check_54a1352e089c_44 i (words check_54a1352e089c_44 i) = .yes ∧
    e.fact check_54a1352e089c_44 i (words check_54a1352e089c_44 i) = .yes :=
  positive_iff check_54a1352e089c_44 e i
example : tests check_54a1352e089c_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十九条（节选）　省人民政府根据国家和省有关规定，建立重点区域的大气污染联合防治协调机制：（一）建立沟通协调机制，对在省、市（州）边界建设可能对相邻省、自治区、直辖市、市（州）大气环境产生重大影响的开发利用项目，及时通报有关信息，实施环评会商；（二）建立大气环境质量信息共享机制，实现气象、大气污染源、大气环境质量监测、机动车排气污染检测、企业环境征信等信息的区域共享；
按引导语核对前两项的归属
-/
def check_f8489137bad8_29 : Rule :=
  ⟨"省人民政府根据国家和省有关规定，建立重点区域的大气污染联合防治协调机制", .member, "建立沟通协调机制，对在省、市（州）边界建设可能对相邻省、自治区、直辖市、市（州）大气环境产生重大影响的开发利用项目，及时通报有关信息，实施环评会商", "建立大气环境质量信息共享机制，实现气象、大气污染源、大气环境质量监测、机动车排气污染检测、企业环境征信等信息的区域共享"⟩
theorem rule_f8489137bad8_29 (e : Evidence) (i : Position) :
    review check_f8489137bad8_29 e i = .listed ↔
    e.applies check_f8489137bad8_29 i (words check_f8489137bad8_29 i) = .yes ∧
    e.fact check_f8489137bad8_29 i (words check_f8489137bad8_29 i) = .yes :=
  positive_iff check_f8489137bad8_29 e i
example : tests check_f8489137bad8_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第八十条（节选）　本条例中下列用语的含义：（一）重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，作为约束性指标纳入国民经济和社会发展规划，确定实施排放总量控制和削减的大气污染物，如氮氧化物、挥发性有机物等。（二）高污染燃料，是指《高污染燃料目录》规定的根据产品品质、燃用方式、环境影响等因素确定的需要强化管理的燃料。
按引导语核对前两项的归属
-/
def check_f8489137bad8_80 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，作为约束性指标纳入国民经济和社会发展规划，确定实施排放总量控制和削减的大气污染物，如氮氧化物、挥发性有机物等", "高污染燃料，是指《高污染燃料目录》规定的根据产品品质、燃用方式、环境影响等因素确定的需要强化管理的燃料"⟩
theorem rule_f8489137bad8_80 (e : Evidence) (i : Position) :
    review check_f8489137bad8_80 e i = .listed ↔
    e.applies check_f8489137bad8_80 i (words check_f8489137bad8_80 i) = .yes ∧
    e.fact check_f8489137bad8_80 i (words check_f8489137bad8_80 i) = .yes :=
  positive_iff check_f8489137bad8_80 e i
example : tests check_f8489137bad8_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_d190300b76ac_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_d190300b76ac_9 (e : Evidence) (i : Position) :
    review check_d190300b76ac_9 e i = .listed ↔
    e.applies check_d190300b76ac_9 i (words check_d190300b76ac_9 i) = .yes ∧
    e.fact check_d190300b76ac_9 i (words check_d190300b76ac_9 i) = .yes :=
  positive_iff check_d190300b76ac_9 e i
example : tests check_d190300b76ac_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十五条（节选）　禁止制作、播放载有下列内容的节目：（一）危害国家的统一、主权和领土完整的；（二）危害国家的安全、荣誉和利益的；
按引导语核对前两项禁止事项
-/
def check_e334d9eded5e_25 : Rule :=
  ⟨"禁止制作、播放载有下列内容的节目", .ban, "危害国家的统一、主权和领土完整的", "危害国家的安全、荣誉和利益的"⟩
theorem rule_e334d9eded5e_25 (e : Evidence) (i : Position) :
    review check_e334d9eded5e_25 e i = .prohibited ↔
    e.applies check_e334d9eded5e_25 i (words check_e334d9eded5e_25 i) = .yes ∧
    e.fact check_e334d9eded5e_25 i (words check_e334d9eded5e_25 i) = .yes :=
  positive_iff check_e334d9eded5e_25 e i
example : tests check_e334d9eded5e_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十六条（节选）　有下列情况之一，建设单位应当依法到有关部门办理申报批准手续：（一）临时占用规划批准范围以外场地的；（二）损坏道路、管线、电力、通讯等公共设施及砍伐树木、迁移古树名木的；
按引导语核对前两项的归属
-/
def check_c7d575a98049_46 : Rule :=
  ⟨"有下列情况之一，建设单位应当依法到有关部门办理申报批准手续", .member, "临时占用规划批准范围以外场地的", "损坏道路、管线、电力、通讯等公共设施及砍伐树木、迁移古树名木的"⟩
theorem rule_c7d575a98049_46 (e : Evidence) (i : Position) :
    review check_c7d575a98049_46 e i = .listed ↔
    e.applies check_c7d575a98049_46 i (words check_c7d575a98049_46 i) = .yes ∧
    e.fact check_c7d575a98049_46 i (words check_c7d575a98049_46 i) = .yes :=
  positive_iff check_c7d575a98049_46 e i
example : tests check_c7d575a98049_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第十五条（节选）　省人民政府及其有关部门应当采取下列措施，健全科技成果转化机制：（一）布局建设概念验证中心、中试熟化平台，构建综合性、专业化的中试服务体系；（二）完善科技服务业发展的支持政策，推动成果交易、检验检测等专业化科技服务平台建设，加强科技服务质量监督，支持科技服务机构创新服务业态、服务模式，促进科技服务业发展；
按引导语核对前两项义务
-/
def check_9d06f69eb09e_15 : Rule :=
  ⟨"省人民政府及其有关部门应当采取下列措施，健全科技成果转化机制", .must, "布局建设概念验证中心、中试熟化平台，构建综合性、专业化的中试服务体系", "完善科技服务业发展的支持政策，推动成果交易、检验检测等专业化科技服务平台建设，加强科技服务质量监督，支持科技服务机构创新服务业态、服务模式，促进科技服务业发展"⟩
theorem rule_9d06f69eb09e_15 (e : Evidence) (i : Position) :
    review check_9d06f69eb09e_15 e i = .fulfilled ↔
    e.applies check_9d06f69eb09e_15 i (words check_9d06f69eb09e_15 i) = .yes ∧
    e.fact check_9d06f69eb09e_15 i (words check_9d06f69eb09e_15 i) = .yes :=
  positive_iff check_9d06f69eb09e_15 e i
example : tests check_9d06f69eb09e_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十七条（节选）　未成年人的父母或者其他监护人应当支持、配合学校及教师，督促教育或者纠正未成年人的下列行为：（一）扰乱学校教育、教学秩序；（二）不敬师长、欺凌同学等失范行为；
按引导语核对前两项的归属
-/
def check_fc14fff78fca_27 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当支持、配合学校及教师，督促教育或者纠正未成年人的下列行为", .member, "扰乱学校教育、教学秩序", "不敬师长、欺凌同学等失范行为"⟩
theorem rule_fc14fff78fca_27 (e : Evidence) (i : Position) :
    review check_fc14fff78fca_27 e i = .listed ↔
    e.applies check_fc14fff78fca_27 i (words check_fc14fff78fca_27 i) = .yes ∧
    e.fact check_fc14fff78fca_27 i (words check_fc14fff78fca_27 i) = .yes :=
  positive_iff check_fc14fff78fca_27 e i
example : tests check_fc14fff78fca_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十七条（节选）　村民选举委员会在投票选举前应当做如下工作：（一）核实参加选举的人数；（二）核实并公布委托投票情况；
按引导语核对前两项的归属
-/
def check_68b2532774be_27 : Rule :=
  ⟨"村民选举委员会在投票选举前应当做如下工作", .member, "核实参加选举的人数", "核实并公布委托投票情况"⟩
theorem rule_68b2532774be_27 (e : Evidence) (i : Position) :
    review check_68b2532774be_27 e i = .listed ↔
    e.applies check_68b2532774be_27 i (words check_68b2532774be_27 i) = .yes ∧
    e.fact check_68b2532774be_27 i (words check_68b2532774be_27 i) = .yes :=
  positive_iff check_68b2532774be_27 e i
example : tests check_68b2532774be_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十四条（节选）　村民委员会主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：（一）有妇女获得过半数选票的，应当首先确定得票最多的妇女当选，其余委员的当选人按照得票多少的顺序确定；（二）没有妇女获得过半数选票的，应当在委员的应选人数中确定一个名额另行选举妇女成员，其余委员的当选人按照得票多少的顺序确定。
按引导语核对前两项的归属
-/
def check_68b2532774be_34 : Rule :=
  ⟨"村民委员会主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定", .member, "有妇女获得过半数选票的，应当首先确定得票最多的妇女当选，其余委员的当选人按照得票多少的顺序确定", "没有妇女获得过半数选票的，应当在委员的应选人数中确定一个名额另行选举妇女成员，其余委员的当选人按照得票多少的顺序确定"⟩
theorem rule_68b2532774be_34 (e : Evidence) (i : Position) :
    review check_68b2532774be_34 e i = .listed ↔
    e.applies check_68b2532774be_34 i (words check_68b2532774be_34 i) = .yes ∧
    e.fact check_68b2532774be_34 i (words check_68b2532774be_34 i) = .yes :=
  positive_iff check_68b2532774be_34 e i
example : tests check_68b2532774be_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十八条（节选）　在村镇区域内，除国家征用集体所有的土地进行的建设外，进行生产经营类建筑及公共设施、公益事业和单位住宅类建设的，按照下列审批程序办理：（一）兴建生产经营类建筑和单位住宅的，必须持县级以上人民政府批准的设计任务书或者其他批准文件，向县级人民政府建设行政主管部门申请选址定点，县级人民政府建设行政主管部门审查同意，并出具选址建设意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地。（二）兴建公共设施、公益事业建设的，须经乡级人民政府审核、县级人民政府建设行政主管部门审查同意，并出具选址建设意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地。
按引导语核对前两项的归属
-/
def check_2ae89507143a_18 : Rule :=
  ⟨"在村镇区域内，除国家征用集体所有的土地进行的建设外，进行生产经营类建筑及公共设施、公益事业和单位住宅类建设的，按照下列审批程序办理", .member, "兴建生产经营类建筑和单位住宅的，必须持县级以上人民政府批准的设计任务书或者其他批准文件，向县级人民政府建设行政主管部门申请选址定点，县级人民政府建设行政主管部门审查同意，并出具选址建设意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地", "兴建公共设施、公益事业建设的，须经乡级人民政府审核、县级人民政府建设行政主管部门审查同意，并出具选址建设意见书后，建设单位方可依法向县级人民政府土地管理部门申请用地"⟩
theorem rule_2ae89507143a_18 (e : Evidence) (i : Position) :
    review check_2ae89507143a_18 e i = .listed ↔
    e.applies check_2ae89507143a_18 i (words check_2ae89507143a_18 i) = .yes ∧
    e.fact check_2ae89507143a_18 i (words check_2ae89507143a_18 i) = .yes :=
  positive_iff check_2ae89507143a_18 e i
example : tests check_2ae89507143a_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第九条（节选）　森林公园管理机构具体负责森林公园的管理，其主要职责是：（一）贯彻有关法律法规，保护和合理利用森林资源；（二）组织实施森林公园规划；
按引导语核对前两项义务
-/
def check_ff6dbec764d2_9 : Rule :=
  ⟨"森林公园管理机构具体负责森林公园的管理，其主要职责是", .must, "贯彻有关法律法规，保护和合理利用森林资源", "组织实施森林公园规划"⟩
theorem rule_ff6dbec764d2_9 (e : Evidence) (i : Position) :
    review check_ff6dbec764d2_9 e i = .fulfilled ↔
    e.applies check_ff6dbec764d2_9 i (words check_ff6dbec764d2_9 i) = .yes ∧
    e.fact check_ff6dbec764d2_9 i (words check_ff6dbec764d2_9 i) = .yes :=
  positive_iff check_ff6dbec764d2_9 e i
example : tests check_ff6dbec764d2_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第七条（节选）　县级以上人民政府的水上交通安全管理职责：（一）建立本级政府水上交通安全联席会议制度和联动机制，制定水上交通安全管理措施，组织、督促、支持有关部门、单位依法履行水上交通安全的监督和管理职责，协调解决水上交通安全管理工作中的重大问题；（二）依据水上交通安全法律、法规、规章和国家、省的有关规定，建立健全水上交通安全目标管理制度、安全责任制度和安全责任追究制度；
按引导语核对前两项义务
-/
def check_034771c40f9d_7 : Rule :=
  ⟨"县级以上人民政府的水上交通安全管理职责", .must, "建立本级政府水上交通安全联席会议制度和联动机制，制定水上交通安全管理措施，组织、督促、支持有关部门、单位依法履行水上交通安全的监督和管理职责，协调解决水上交通安全管理工作中的重大问题", "依据水上交通安全法律、法规、规章和国家、省的有关规定，建立健全水上交通安全目标管理制度、安全责任制度和安全责任追究制度"⟩
theorem rule_034771c40f9d_7 (e : Evidence) (i : Position) :
    review check_034771c40f9d_7 e i = .fulfilled ↔
    e.applies check_034771c40f9d_7 i (words check_034771c40f9d_7 i) = .yes ∧
    e.fact check_034771c40f9d_7 i (words check_034771c40f9d_7 i) = .yes :=
  positive_iff check_034771c40f9d_7 e i
example : tests check_034771c40f9d_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第六十六条（节选）　本条例下列用语的含义是：（一）通航水域，是指可供船舶航行并经航务海事管理机构认定的江、河、湖泊、水库、运河等水域；其他水域为非通航水域。（二）船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置。
按引导语核对前两项的归属
-/
def check_034771c40f9d_66 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "通航水域，是指可供船舶航行并经航务海事管理机构认定的江、河、湖泊、水库、运河等水域；其他水域为非通航水域", "船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置"⟩
theorem rule_034771c40f9d_66 (e : Evidence) (i : Position) :
    review check_034771c40f9d_66 e i = .listed ↔
    e.applies check_034771c40f9d_66 i (words check_034771c40f9d_66 i) = .yes ∧
    e.fact check_034771c40f9d_66 i (words check_034771c40f9d_66 i) = .yes :=
  positive_iff check_034771c40f9d_66 e i
example : tests check_034771c40f9d_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十三条（节选）　省人民政府生态环境主管部门应当会同水行政等主管部门和有关市级人民政府，定期召开联席会议，建立沱江流域水生态环境保护联合协调机制，协调解决水生态环境保护重大事项：（一）组织编制并指导实施沱江流域水生态环境保护规划；（二）开展重大涉水项目环境影响评价会商；
按引导语核对前两项的归属
-/
def check_faf4e3e98b56_23 : Rule :=
  ⟨"省人民政府生态环境主管部门应当会同水行政等主管部门和有关市级人民政府，定期召开联席会议，建立沱江流域水生态环境保护联合协调机制，协调解决水生态环境保护重大事项", .member, "组织编制并指导实施沱江流域水生态环境保护规划", "开展重大涉水项目环境影响评价会商"⟩
theorem rule_faf4e3e98b56_23 (e : Evidence) (i : Position) :
    review check_faf4e3e98b56_23 e i = .listed ↔
    e.applies check_faf4e3e98b56_23 i (words check_faf4e3e98b56_23 i) = .yes ∧
    e.fact check_faf4e3e98b56_23 i (words check_faf4e3e98b56_23 i) = .yes :=
  positive_iff check_faf4e3e98b56_23 e i
example : tests check_faf4e3e98b56_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第四十条（节选）　乡级以上总河长、河湖长有下列情形之一的，由上级总河长、河湖长、总河长办公室、河长制办公室按照国家和省有关规定进行提示、约谈；造成不良后果或者影响的，由任免机关、单位或者监察机关依法给予处理：（一）河湖长制工作任务推进滞后的；（二）未按照有关规定巡河巡湖的；
按引导语核对前两项的归属
-/
def check_f73a5d331b4b_40 : Rule :=
  ⟨"乡级以上总河长、河湖长有下列情形之一的，由上级总河长、河湖长、总河长办公室、河长制办公室按照国家和省有关规定进行提示、约谈；造成不良后果或者影响的，由任免机关、单位或者监察机关依法给予处理", .member, "河湖长制工作任务推进滞后的", "未按照有关规定巡河巡湖的"⟩
theorem rule_f73a5d331b4b_40 (e : Evidence) (i : Position) :
    review check_f73a5d331b4b_40 e i = .listed ↔
    e.applies check_f73a5d331b4b_40 i (words check_f73a5d331b4b_40 i) = .yes ∧
    e.fact check_f73a5d331b4b_40 i (words check_f73a5d331b4b_40 i) = .yes :=
  positive_iff check_f73a5d331b4b_40 e i
example : tests check_f73a5d331b4b_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十条（节选）　经审查符合下列条件的.有许可权的水行政主管部门应当作出准予许可的决定，向申请人发放统一印制的河道采砂许可证，并向社会公布；不符合下列条件的，应当作出不予同意的书面决定，说明理由，并告知申请人依法享有申请行政复议或者提起行政诉讼的权利：（一）符合河道采砂规划；（二）符合河道采砂年度实施方案；
按引导语核对前两项的归属
-/
def check_eed328498255_20 : Rule :=
  ⟨"经审查符合下列条件的.有许可权的水行政主管部门应当作出准予许可的决定，向申请人发放统一印制的河道采砂许可证，并向社会公布；不符合下列条件的，应当作出不予同意的书面决定，说明理由，并告知申请人依法享有申请行政复议或者提起行政诉讼的权利", .member, "符合河道采砂规划", "符合河道采砂年度实施方案"⟩
theorem rule_eed328498255_20 (e : Evidence) (i : Position) :
    review check_eed328498255_20 e i = .listed ↔
    e.applies check_eed328498255_20 i (words check_eed328498255_20 i) = .yes ∧
    e.fact check_eed328498255_20 i (words check_eed328498255_20 i) = .yes :=
  positive_iff check_eed328498255_20 e i
example : tests check_eed328498255_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第十七条（节选）　省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：(一)建设与维护省级测绘基准和测绘系统；(二)组织实施全省基础航空摄影、获取与处理基础地理信息遥感资料；
按引导语核对前两项的归属
-/
def check_1e26ca2df728_17 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目", .member, "建设与维护省级测绘基准和测绘系统", "组织实施全省基础航空摄影、获取与处理基础地理信息遥感资料"⟩
theorem rule_1e26ca2df728_17 (e : Evidence) (i : Position) :
    review check_1e26ca2df728_17 e i = .listed ↔
    e.applies check_1e26ca2df728_17 i (words check_1e26ca2df728_17 i) = .yes ∧
    e.fact check_1e26ca2df728_17 i (words check_1e26ca2df728_17 i) = .yes :=
  positive_iff check_1e26ca2df728_17 e i
example : tests check_1e26ca2df728_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当履行下列消防工作职责：（一）确定负责消防工作的机构和人员，制定消防安全制度；（二）根据当地经济发展和消防工作的需要，建立政府专职消防队、志愿消防队；
按引导语核对前两项义务
-/
def check_f0d06874fe7c_11 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当履行下列消防工作职责", .must, "确定负责消防工作的机构和人员，制定消防安全制度", "根据当地经济发展和消防工作的需要，建立政府专职消防队、志愿消防队"⟩
theorem rule_f0d06874fe7c_11 (e : Evidence) (i : Position) :
    review check_f0d06874fe7c_11 e i = .fulfilled ↔
    e.applies check_f0d06874fe7c_11 i (words check_f0d06874fe7c_11 i) = .yes ∧
    e.fact check_f0d06874fe7c_11 i (words check_f0d06874fe7c_11 i) = .yes :=
  positive_iff check_f0d06874fe7c_11 e i
example : tests check_f0d06874fe7c_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十三条（节选）　县级以上地方人民政府住房城乡建设主管部门应当履行下列消防工作职责：（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（二）监督、指导建设工程消防设计审查验收技术服务活动；
按引导语核对前两项义务
-/
def check_f0d06874fe7c_13 : Rule :=
  ⟨"县级以上地方人民政府住房城乡建设主管部门应当履行下列消防工作职责", .must, "对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "监督、指导建设工程消防设计审查验收技术服务活动"⟩
theorem rule_f0d06874fe7c_13 (e : Evidence) (i : Position) :
    review check_f0d06874fe7c_13 e i = .fulfilled ↔
    e.applies check_f0d06874fe7c_13 i (words check_f0d06874fe7c_13 i) = .yes ∧
    e.fact check_f0d06874fe7c_13 i (words check_f0d06874fe7c_13 i) = .yes :=
  positive_iff check_f0d06874fe7c_13 e i
example : tests check_f0d06874fe7c_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第五十一条（节选）　物业服务人应当按照物业服务合同的约定提供物业服务，并且履行下列义务：（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；（二）听取业主的意见和建议，接受业主监督；
按引导语核对前两项的归属
-/
def check_c3961b007c34_51 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供物业服务，并且履行下列义务", .member, "及时向业主、物业使用人告知安全、合理使用物业的注意事项", "听取业主的意见和建议，接受业主监督"⟩
theorem rule_c3961b007c34_51 (e : Evidence) (i : Position) :
    review check_c3961b007c34_51 e i = .listed ↔
    e.applies check_c3961b007c34_51 i (words check_c3961b007c34_51 i) = .yes ∧
    e.fact check_c3961b007c34_51 i (words check_c3961b007c34_51 i) = .yes :=
  positive_iff check_c3961b007c34_51 e i
example : tests check_c3961b007c34_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十七条（节选）　生态环境主管部门作出的批准建设项目生态环境影响评价文件的决定，应当采取以下方式之一及时予以公布，供公众查阅：（一）通过同级人民政府网站公布；（二）通过生态环境主管部门网站公布；
按引导语核对前两项的归属
-/
def check_138321ee86d2_27 : Rule :=
  ⟨"生态环境主管部门作出的批准建设项目生态环境影响评价文件的决定，应当采取以下方式之一及时予以公布，供公众查阅", .member, "通过同级人民政府网站公布", "通过生态环境主管部门网站公布"⟩
theorem rule_138321ee86d2_27 (e : Evidence) (i : Position) :
    review check_138321ee86d2_27 e i = .listed ↔
    e.applies check_138321ee86d2_27 i (words check_138321ee86d2_27 i) = .yes ∧
    e.fact check_138321ee86d2_27 i (words check_138321ee86d2_27 i) = .yes :=
  positive_iff check_138321ee86d2_27 e i
example : tests check_138321ee86d2_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十五条（节选）　在发电系统、供电系统正常情况下，供电人应当连续供电，除下列情形外不得中止供电：（一）接入电网的用电设备影响电网供电质量或者对电网的安全运行构成干扰、妨碍的；（二）擅自向外转供电的；
按引导语核对前两项的归属
-/
def check_3d0f2a230e2c_35 : Rule :=
  ⟨"在发电系统、供电系统正常情况下，供电人应当连续供电，除下列情形外不得中止供电", .member, "接入电网的用电设备影响电网供电质量或者对电网的安全运行构成干扰、妨碍的", "擅自向外转供电的"⟩
theorem rule_3d0f2a230e2c_35 (e : Evidence) (i : Position) :
    review check_3d0f2a230e2c_35 e i = .listed ↔
    e.applies check_3d0f2a230e2c_35 i (words check_3d0f2a230e2c_35 i) = .yes ∧
    e.fact check_3d0f2a230e2c_35 i (words check_3d0f2a230e2c_35 i) = .yes :=
  positive_iff check_3d0f2a230e2c_35 e i
example : tests check_3d0f2a230e2c_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十一条（节选）　将信用主体列入严重失信主体名单，应当执行法律、法规和国家规定的依据和认定标准，并限于下列行为：（一）严重危害人民群众身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_cce8bf4aba01_41 : Rule :=
  ⟨"将信用主体列入严重失信主体名单，应当执行法律、法规和国家规定的依据和认定标准，并限于下列行为", .member, "严重危害人民群众身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_cce8bf4aba01_41 (e : Evidence) (i : Position) :
    review check_cce8bf4aba01_41 e i = .listed ↔
    e.applies check_cce8bf4aba01_41 i (words check_cce8bf4aba01_41 i) = .yes ∧
    e.fact check_cce8bf4aba01_41 i (words check_cce8bf4aba01_41 i) = .yes :=
  positive_iff check_cce8bf4aba01_41 e i
example : tests check_cce8bf4aba01_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第五十条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_1228c84fcc44_50 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_1228c84fcc44_50 (e : Evidence) (i : Position) :
    review check_1228c84fcc44_50 e i = .listed ↔
    e.applies check_1228c84fcc44_50 i (words check_1228c84fcc44_50 i) = .yes ∧
    e.fact check_1228c84fcc44_50 i (words check_1228c84fcc44_50 i) = .yes :=
  positive_iff check_1228c84fcc44_50 e i
example : tests check_1228c84fcc44_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第五十二条（节选）　违反本条例规定，有下列行为之一的，由有关主管部门责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）歪曲、丑化、亵渎、否定红色精神资源的；（二）以歪曲、丑化、亵渎、否定等方式利用红色资源的；
按引导语核对前两项的归属
-/
def check_0896c3aaf8a9_52 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由有关主管部门责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "歪曲、丑化、亵渎、否定红色精神资源的", "以歪曲、丑化、亵渎、否定等方式利用红色资源的"⟩
theorem rule_0896c3aaf8a9_52 (e : Evidence) (i : Position) :
    review check_0896c3aaf8a9_52 e i = .listed ↔
    e.applies check_0896c3aaf8a9_52 i (words check_0896c3aaf8a9_52 i) = .yes ∧
    e.fact check_0896c3aaf8a9_52 i (words check_0896c3aaf8a9_52 i) = .yes :=
  positive_iff check_0896c3aaf8a9_52 e i
example : tests check_0896c3aaf8a9_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第三十六条（节选）　县级以上地方各级人民政府统计机构或者有关部门在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分：（一）未经批准擅自组织实施统计调查的；（二）未经批准擅自变更统计调查制度的内容的；
按引导语核对前两项的归属
-/
def check_931a7814ace7_36 : Rule :=
  ⟨"县级以上地方各级人民政府统计机构或者有关部门在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分", .member, "未经批准擅自组织实施统计调查的", "未经批准擅自变更统计调查制度的内容的"⟩
theorem rule_931a7814ace7_36 (e : Evidence) (i : Position) :
    review check_931a7814ace7_36 e i = .listed ↔
    e.applies check_931a7814ace7_36 i (words check_931a7814ace7_36 i) = .yes ∧
    e.fact check_931a7814ace7_36 i (words check_931a7814ace7_36 i) = .yes :=
  positive_iff check_931a7814ace7_36 e i
example : tests check_931a7814ace7_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十条（节选）　主要任务是：（一）开展消防安全宣传教育，普及消防知识；（二）进行防火检查，督促消除火险隐患，制止违章行为；
按引导语核对前两项义务
-/
def check_98b3c83a6de2_10 : Rule :=
  ⟨"主要任务是", .must, "开展消防安全宣传教育，普及消防知识", "进行防火检查，督促消除火险隐患，制止违章行为"⟩
theorem rule_98b3c83a6de2_10 (e : Evidence) (i : Position) :
    review check_98b3c83a6de2_10 e i = .fulfilled ↔
    e.applies check_98b3c83a6de2_10 i (words check_98b3c83a6de2_10 i) = .yes ∧
    e.fact check_98b3c83a6de2_10 i (words check_98b3c83a6de2_10 i) = .yes :=
  positive_iff check_98b3c83a6de2_10 e i
example : tests check_98b3c83a6de2_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十五条（节选）　有下列先进事迹之一的消防队，由本单位或上级主管部门，以及公安机关给予表彰、奖励：（一）组织健全，坚持训练，器材完好，发动群众充分，防火安全措施落实，在防火、灭火中贡献较大的；（二）积极支援邻近单位和居民扑救火灾，使公共财产和公民生命财产免受重大损失的。
按引导语核对前两项的归属
-/
def check_98b3c83a6de2_15 : Rule :=
  ⟨"有下列先进事迹之一的消防队，由本单位或上级主管部门，以及公安机关给予表彰、奖励", .member, "组织健全，坚持训练，器材完好，发动群众充分，防火安全措施落实，在防火、灭火中贡献较大的", "积极支援邻近单位和居民扑救火灾，使公共财产和公民生命财产免受重大损失的"⟩
theorem rule_98b3c83a6de2_15 (e : Evidence) (i : Position) :
    review check_98b3c83a6de2_15 e i = .listed ↔
    e.applies check_98b3c83a6de2_15 i (words check_98b3c83a6de2_15 i) = .yes ∧
    e.fact check_98b3c83a6de2_15 i (words check_98b3c83a6de2_15 i) = .yes :=
  positive_iff check_98b3c83a6de2_15 e i
example : tests check_98b3c83a6de2_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十六条（节选）　有下列先进事迹之一的义务消防队队员，由本单位或上级主管部门、公安机关给予表彰、奖励：（一）及时发现和消除火灾隐患，事迹突出的；（二）及时发现和扑救火灾，避免重大损失的；
按引导语核对前两项的归属
-/
def check_98b3c83a6de2_16 : Rule :=
  ⟨"有下列先进事迹之一的义务消防队队员，由本单位或上级主管部门、公安机关给予表彰、奖励", .member, "及时发现和消除火灾隐患，事迹突出的", "及时发现和扑救火灾，避免重大损失的"⟩
theorem rule_98b3c83a6de2_16 (e : Evidence) (i : Position) :
    review check_98b3c83a6de2_16 e i = .listed ↔
    e.applies check_98b3c83a6de2_16 i (words check_98b3c83a6de2_16 i) = .yes ∧
    e.fact check_98b3c83a6de2_16 i (words check_98b3c83a6de2_16 i) = .yes :=
  positive_iff check_98b3c83a6de2_16 e i
example : tests check_98b3c83a6de2_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十一条（节选）　职工代表的义务：（一）认真履行职工代表的职责，如实反映职工的意见和要求，维护职工的合法权益，执行职工代表大会的决议、决定，承担职工代表大会交办的各项工作；（二）对本选区职工负责，定期向职工通报履行职工代表职责的情况，接受职工的评议和监督；
按引导语核对前两项的归属
-/
def check_74559b725473_11 : Rule :=
  ⟨"职工代表的义务", .member, "认真履行职工代表的职责，如实反映职工的意见和要求，维护职工的合法权益，执行职工代表大会的决议、决定，承担职工代表大会交办的各项工作", "对本选区职工负责，定期向职工通报履行职工代表职责的情况，接受职工的评议和监督"⟩
theorem rule_74559b725473_11 (e : Evidence) (i : Position) :
    review check_74559b725473_11 e i = .listed ↔
    e.applies check_74559b725473_11 i (words check_74559b725473_11 i) = .yes ∧
    e.fact check_74559b725473_11 i (words check_74559b725473_11 i) = .yes :=
  positive_iff check_74559b725473_11 e i
example : tests check_74559b725473_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十四条（节选）　办理备案时应当出具下列材料：（一）快递企业的业务经营许可证；（二）有与经营的地域范围相适应的服务能力的相关证明；
按引导语核对前两项的归属
-/
def check_128215ca4c03_34 : Rule :=
  ⟨"办理备案时应当出具下列材料", .member, "快递企业的业务经营许可证", "有与经营的地域范围相适应的服务能力的相关证明"⟩
theorem rule_128215ca4c03_34 (e : Evidence) (i : Position) :
    review check_128215ca4c03_34 e i = .listed ↔
    e.applies check_128215ca4c03_34 i (words check_128215ca4c03_34 i) = .yes ∧
    e.fact check_128215ca4c03_34 i (words check_128215ca4c03_34 i) = .yes :=
  positive_iff check_128215ca4c03_34 e i
example : tests check_128215ca4c03_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十七条（节选）　编制风景名胜区规划应当依法通过招标、比选等公平竞争的方式选择具有相应资质等级的单位承担：（一）国家级风景名胜区总体规划和详细规划，应当选择具有甲级城市规划或者风景园林资质证书的单位编制；（二）省级风景名胜区总体规划和详细规划，应当选择具有乙级以上城市规划或者风景园林资质证书的单位编制。
按引导语核对前两项的归属
-/
def check_176ca4b79cef_17 : Rule :=
  ⟨"编制风景名胜区规划应当依法通过招标、比选等公平竞争的方式选择具有相应资质等级的单位承担", .member, "国家级风景名胜区总体规划和详细规划，应当选择具有甲级城市规划或者风景园林资质证书的单位编制", "省级风景名胜区总体规划和详细规划，应当选择具有乙级以上城市规划或者风景园林资质证书的单位编制"⟩
theorem rule_176ca4b79cef_17 (e : Evidence) (i : Position) :
    review check_176ca4b79cef_17 e i = .listed ↔
    e.applies check_176ca4b79cef_17 i (words check_176ca4b79cef_17 i) = .yes ∧
    e.fact check_176ca4b79cef_17 i (words check_176ca4b79cef_17 i) = .yes :=
  positive_iff check_176ca4b79cef_17 e i
example : tests check_176ca4b79cef_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
