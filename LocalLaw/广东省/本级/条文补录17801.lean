import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十二条（节选）　自贸试验区应当在风险可控的前提下，探索以资本项目可兑换为重点的外汇管理改革；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_15853e7aa7af_42 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "在风险可控的前提下，探索以资本项目可兑换为重点的外汇管理改革", .duty⟩
theorem rule_15853e7aa7af_42 (e : Evidence) :
    review check_15853e7aa7af_42 e = outcome check_15853e7aa7af_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_15853e7aa7af_42.context = .yes ∧ e.party check_15853e7aa7af_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15853e7aa7af_42.action = .yes ∧ qualification check_15853e7aa7af_42 e = .yes :=
  review_iff check_15853e7aa7af_42 e
example : tests check_15853e7aa7af_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零六条（节选）　县级以上人民代表大会专门委员会、常务委员会工作机构依法对报送备案的规范性文件进行主动审查，并可以根据需要进行专项审查。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a9ef6a47ad76_106 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会工作机构依法对报送备案的规范性文件进行主动审查，并", "本分句依上下文确定的适用主体", "", "根据需要进行专项审查", .choice⟩
theorem rule_a9ef6a47ad76_106 (e : Evidence) :
    review check_a9ef6a47ad76_106 e = outcome check_a9ef6a47ad76_106.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9ef6a47ad76_106.context = .yes ∧ e.party check_a9ef6a47ad76_106.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9ef6a47ad76_106.action = .yes ∧ qualification check_a9ef6a47ad76_106 e = .yes :=
  review_iff check_a9ef6a47ad76_106 e
example : tests check_a9ef6a47ad76_106 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十一条（节选）　征收华侨房屋附属设施（包括天井、庭院、花园等）不作产权调换，但应当予以货币补偿。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f3b68abb5c63_11 : Rule :=
  ⟨"征收华侨房屋附属设施（包括天井、庭院、花园等）不作产权调换，但", "本分句依上下文确定的适用主体", "", "予以货币补偿", .duty⟩
theorem rule_f3b68abb5c63_11 (e : Evidence) :
    review check_f3b68abb5c63_11 e = outcome check_f3b68abb5c63_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3b68abb5c63_11.context = .yes ∧ e.party check_f3b68abb5c63_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3b68abb5c63_11.action = .yes ∧ qualification check_f3b68abb5c63_11 e = .yes :=
  review_iff check_f3b68abb5c63_11 e
example : tests check_f3b68abb5c63_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十条（节选）　其应当缴纳的基本医疗保险费由失业保险金领取地社会保险经办机构从失业保险基金中支付，个人不缴纳基本医疗保险费。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a248f14b8e5_20 : Rule :=
  ⟨"其", "本分句依上下文确定的适用主体", "", "缴纳的基本医疗保险费由失业保险金领取地社会保险经办机构从失业保险基金中支付，个人不缴纳基本医疗保险费", .duty⟩
theorem rule_9a248f14b8e5_20 (e : Evidence) :
    review check_9a248f14b8e5_20 e = outcome check_9a248f14b8e5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a248f14b8e5_20.context = .yes ∧ e.party check_9a248f14b8e5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a248f14b8e5_20.action = .yes ∧ qualification check_9a248f14b8e5_20 e = .yes :=
  review_iff check_9a248f14b8e5_20 e
example : tests check_9a248f14b8e5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十六条（节选）　人民调解委员会在不违反法律、法规强制性规定的前提下，可以参考行业惯例、村规民约、社区公约和公序良俗等，引导当事人达成调解协议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7bba3c8420ee_36 : Rule :=
  ⟨"人民调解委员会在不违反法律、法规强制性规定的前提下，", "本分句依上下文确定的适用主体", "", "参考行业惯例、村规民约、社区公约和公序良俗等，引导当事人达成调解协议", .choice⟩
theorem rule_7bba3c8420ee_36 (e : Evidence) :
    review check_7bba3c8420ee_36 e = outcome check_7bba3c8420ee_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bba3c8420ee_36.context = .yes ∧ e.party check_7bba3c8420ee_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bba3c8420ee_36.action = .yes ∧ qualification check_7bba3c8420ee_36 e = .yes :=
  review_iff check_7bba3c8420ee_36 e
example : tests check_7bba3c8420ee_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十二条（节选）　古文化遗址、古墓葬、古建筑、石窟寺、石刻、壁画、近代现代重要史迹和代表性建筑等不可移动文物，根据它们的历史、艺术、科学价值，可以分别确定为全国重点文物保护单位，省级文物保护单位，市、县级文物保护单位。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_796684305ebc_12 : Rule :=
  ⟨"古文化遗址、古墓葬、古建筑、石窟寺、石刻、壁画、近代现代重要史迹和代表性建筑等不可移动文物，根据它们的历史、艺术、科学价值，", "本分句依上下文确定的适用主体", "分别", "确定为全国重点文物保护单位，省级文物保护单位，市、县级文物保护单位", .choice⟩
theorem rule_796684305ebc_12 (e : Evidence) :
    review check_796684305ebc_12 e = outcome check_796684305ebc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_796684305ebc_12.context = .yes ∧ e.party check_796684305ebc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_796684305ebc_12.action = .yes ∧ qualification check_796684305ebc_12 e = .yes :=
  review_iff check_796684305ebc_12 e
example : tests check_796684305ebc_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第八条（节选）　矿山企业工会对矿山安全工作依法进行群众监督，工会发现企业行政违章指挥，强令工人冒险作业或生产过程中发现明显的重大事故隐患和职业危害，有权提出解决的建议，并督促、协助行政方面组织职工采取必要的避险措施。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0450a1482a92_8 : Rule :=
  ⟨"矿山企业工会对矿山安全工作依法进行群众监督，工会发现企业行政违章指挥，强令工人冒险作业或生产过程中发现明显的重大事故隐患和职业危害，", "本分句依上下文确定的适用主体", "", "提出解决的建议，并督促、协助行政方面组织职工采取必要的避险措施", .right⟩
theorem rule_0450a1482a92_8 (e : Evidence) :
    review check_0450a1482a92_8 e = outcome check_0450a1482a92_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0450a1482a92_8.context = .yes ∧ e.party check_0450a1482a92_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0450a1482a92_8.action = .yes ∧ qualification check_0450a1482a92_8 e = .yes :=
  review_iff check_0450a1482a92_8 e
example : tests check_0450a1482a92_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十八条（节选）　列入国家实行能源效率标识产品目录的产品的生产者、进口商，应当对其在产品上标注或者在产品外包装物、说明书以及广告宣传使用的能源效率标识的准确性负责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee598fe0c04e_38 : Rule :=
  ⟨"列入国家实行能源效率标识产品目录的产品的生产者、进口商，", "本分句依上下文确定的适用主体", "", "对其在产品上标注或者在产品外包装物、说明书以及广告宣传使用的能源效率标识的准确性负责", .duty⟩
theorem rule_ee598fe0c04e_38 (e : Evidence) :
    review check_ee598fe0c04e_38 e = outcome check_ee598fe0c04e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee598fe0c04e_38.context = .yes ∧ e.party check_ee598fe0c04e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee598fe0c04e_38.action = .yes ∧ qualification check_ee598fe0c04e_38 e = .yes :=
  review_iff check_ee598fe0c04e_38 e
example : tests check_ee598fe0c04e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第八条（节选）　县级以上工会接到投诉、举报、报告，或者通过其他途径发现用人单位违反劳动法律、法规的情况，可以对用人单位进行调查，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b96782351f07_8 : Rule :=
  ⟨"县级以上工会接到投诉、举报、报告，或者通过其他途径发现用人单位违反劳动法律、法规的情况，", "本分句依上下文确定的适用主体", "", "对用人单位进行调查", .choice⟩
theorem rule_b96782351f07_8 (e : Evidence) :
    review check_b96782351f07_8 e = outcome check_b96782351f07_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96782351f07_8.context = .yes ∧ e.party check_b96782351f07_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96782351f07_8.action = .yes ∧ qualification check_b96782351f07_8 e = .yes :=
  review_iff check_b96782351f07_8 e
example : tests check_b96782351f07_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十六条（节选）　建设单位不得支解发包工程，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd2496bc8ea2_16 : Rule :=
  ⟨"本条适用范围与共同条件", "建设单位", "", "支解发包工程", .ban⟩
theorem rule_fd2496bc8ea2_16 (e : Evidence) :
    review check_fd2496bc8ea2_16 e = outcome check_fd2496bc8ea2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd2496bc8ea2_16.context = .yes ∧ e.party check_fd2496bc8ea2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd2496bc8ea2_16.action = .yes ∧ qualification check_fd2496bc8ea2_16 e = .yes :=
  review_iff check_fd2496bc8ea2_16 e
example : tests check_fd2496bc8ea2_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十条（节选）　公共文化设施管理单位可以开展与其管理的文化设施功能、特点相配套的服务项目，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_296539ecca20_20 : Rule :=
  ⟨"本条适用范围与共同条件", "公共文化设施管理单位", "", "开展与其管理的文化设施功能、特点相配套的服务项目", .choice⟩
theorem rule_296539ecca20_20 (e : Evidence) :
    review check_296539ecca20_20 e = outcome check_296539ecca20_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_296539ecca20_20.context = .yes ∧ e.party check_296539ecca20_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_296539ecca20_20.action = .yes ∧ qualification check_296539ecca20_20 e = .yes :=
  review_iff check_296539ecca20_20 e
example : tests check_296539ecca20_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十三条（节选）　县级以上生态环境主管部门可以对实施了前款规定的维修后待出厂的机动车进行排气污染抽检。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_648788fd1c7e_23 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上生态环境主管部门", "", "对实施了前款规定的维修后待出厂的机动车进行排气污染抽检", .choice⟩
theorem rule_648788fd1c7e_23 (e : Evidence) :
    review check_648788fd1c7e_23 e = outcome check_648788fd1c7e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_648788fd1c7e_23.context = .yes ∧ e.party check_648788fd1c7e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_648788fd1c7e_23.action = .yes ∧ qualification check_648788fd1c7e_23 e = .yes :=
  review_iff check_648788fd1c7e_23 e
example : tests check_648788fd1c7e_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十五条（节选）　消费者协会等保护消费者权益的组织就消费者反映的商品质量问题，有权建议有关部门负责处理，支持和协助消费者对因商品质量造成的损害向人民法院起诉。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cc1bc7fc310f_45 : Rule :=
  ⟨"消费者协会等保护消费者权益的组织就消费者反映的商品质量问题，", "本分句依上下文确定的适用主体", "", "建议有关部门负责处理，支持和协助消费者对因商品质量造成的损害向人民法院起诉", .right⟩
theorem rule_cc1bc7fc310f_45 (e : Evidence) :
    review check_cc1bc7fc310f_45 e = outcome check_cc1bc7fc310f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc1bc7fc310f_45.context = .yes ∧ e.party check_cc1bc7fc310f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc1bc7fc310f_45.action = .yes ∧ qualification check_cc1bc7fc310f_45 e = .yes :=
  review_iff check_cc1bc7fc310f_45 e
example : tests check_cc1bc7fc310f_45 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十三条（节选）　对无力支付急救费用的危重孕产妇、新生儿，医疗卫生机构应当实施救治，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fadcd7aa31ed_13 : Rule :=
  ⟨"对无力支付急救费用的危重孕产妇、新生儿", "医疗卫生机构", "", "实施救治", .duty⟩
theorem rule_fadcd7aa31ed_13 (e : Evidence) :
    review check_fadcd7aa31ed_13 e = outcome check_fadcd7aa31ed_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fadcd7aa31ed_13.context = .yes ∧ e.party check_fadcd7aa31ed_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fadcd7aa31ed_13.action = .yes ∧ qualification check_fadcd7aa31ed_13 e = .yes :=
  review_iff check_fadcd7aa31ed_13 e
example : tests check_fadcd7aa31ed_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十九条（节选）　水利工程保护范围内的土地，其权属不变，但必须按本条例的规定限制使用。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_986893156eb5_19 : Rule :=
  ⟨"水利工程保护范围内的土地，其权属不变，但", "本分句依上下文确定的适用主体", "", "按本条例的规定限制使用", .duty⟩
theorem rule_986893156eb5_19 (e : Evidence) :
    review check_986893156eb5_19 e = outcome check_986893156eb5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_986893156eb5_19.context = .yes ∧ e.party check_986893156eb5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986893156eb5_19.action = .yes ∧ qualification check_986893156eb5_19 e = .yes :=
  review_iff check_986893156eb5_19 e
example : tests check_986893156eb5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十六条（节选）　值班律师法律帮助案件，由人民法院、人民检察院、公安机关所在地的同级司法行政部门所属法律援助机构统一组织办理，也可以由被羁押的犯罪嫌疑人、被告人监管场所所在地的法律援助机构组织办理。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_722b769ff7dd_26 : Rule :=
  ⟨"值班律师法律帮助案件，由人民法院、人民检察院、公安机关所在地的同级司法行政部门所属法律援助机构统一组织办理，也", "本分句依上下文确定的适用主体", "", "由被羁押的犯罪嫌疑人、被告人监管场所所在地的法律援助机构组织办理", .choice⟩
theorem rule_722b769ff7dd_26 (e : Evidence) :
    review check_722b769ff7dd_26 e = outcome check_722b769ff7dd_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_722b769ff7dd_26.context = .yes ∧ e.party check_722b769ff7dd_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_722b769ff7dd_26.action = .yes ∧ qualification check_722b769ff7dd_26 e = .yes :=
  review_iff check_722b769ff7dd_26 e
example : tests check_722b769ff7dd_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十八条（节选）　鼓励行业协会商会加强行业信用建设，依据组织章程等实施守信激励和失信惩戒措施，但不得损害会员的合法权益。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f33edbcd2fa9_38 : Rule :=
  ⟨"鼓励行业协会商会加强行业信用建设，依据组织章程等实施守信激励和失信惩戒措施，但", "本分句依上下文确定的适用主体", "", "损害会员的合法权益", .ban⟩
theorem rule_f33edbcd2fa9_38 (e : Evidence) :
    review check_f33edbcd2fa9_38 e = outcome check_f33edbcd2fa9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33edbcd2fa9_38.context = .yes ∧ e.party check_f33edbcd2fa9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33edbcd2fa9_38.action = .yes ∧ qualification check_f33edbcd2fa9_38 e = .yes :=
  review_iff check_f33edbcd2fa9_38 e
example : tests check_f33edbcd2fa9_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十九条（节选）　公民参加应急救援工作或者协助维护社会秩序期间，其所在单位应当保证其工资待遇和福利不变，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_200647ffa78f_59 : Rule :=
  ⟨"公民参加应急救援工作或者协助维护社会秩序期间", "其所在单位", "", "保证其工资待遇和福利不变", .duty⟩
theorem rule_200647ffa78f_59 (e : Evidence) :
    review check_200647ffa78f_59 e = outcome check_200647ffa78f_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_200647ffa78f_59.context = .yes ∧ e.party check_200647ffa78f_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200647ffa78f_59.action = .yes ∧ qualification check_200647ffa78f_59 e = .yes :=
  review_iff check_200647ffa78f_59 e
example : tests check_200647ffa78f_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第四条（节选）　也可以委托航道部门代管。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_07285a1726b2_4 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "委托航道部门代管", .choice⟩
theorem rule_07285a1726b2_4 (e : Evidence) :
    review check_07285a1726b2_4 e = outcome check_07285a1726b2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_07285a1726b2_4.context = .yes ∧ e.party check_07285a1726b2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07285a1726b2_4.action = .yes ∧ qualification check_07285a1726b2_4 e = .yes :=
  review_iff check_07285a1726b2_4 e
example : tests check_07285a1726b2_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十二条（节选）　因见义勇为遭受人身损害的，在救治期间的医疗费、护理费等合理的治疗费用，可以从见义勇为专项经费中先行垫付；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7bee37c14c0c_22 : Rule :=
  ⟨"因见义勇为遭受人身损害的，在救治期间的医疗费、护理费等合理的治疗费用，", "本分句依上下文确定的适用主体", "", "从见义勇为专项经费中先行垫付", .choice⟩
theorem rule_7bee37c14c0c_22 (e : Evidence) :
    review check_7bee37c14c0c_22 e = outcome check_7bee37c14c0c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bee37c14c0c_22.context = .yes ∧ e.party check_7bee37c14c0c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bee37c14c0c_22.action = .yes ∧ qualification check_7bee37c14c0c_22 e = .yes :=
  review_iff check_7bee37c14c0c_22 e
example : tests check_7bee37c14c0c_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十七条（节选）　任何单位和个人不得利用计算机信息系统非法传递或者交易涉及国家秘密的文件、资料和其他物品，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff0f08617738_27 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "利用计算机信息系统非法传递或者交易涉及国家秘密的文件、资料和其他物品", .ban⟩
theorem rule_ff0f08617738_27 (e : Evidence) :
    review check_ff0f08617738_27 e = outcome check_ff0f08617738_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_27.context = .yes ∧ e.party check_ff0f08617738_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_27.action = .yes ∧ qualification check_ff0f08617738_27 e = .yes :=
  review_iff check_ff0f08617738_27 e
example : tests check_ff0f08617738_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十二条（节选）　因调查交通事故的需要，公安机关交通管理部门可以查阅或者复制道路收费站、停车场、渡口，以及道路管理部门和其他有关单位记录的车辆信息、相关人员的有关资料，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9798e26ad56c_42 : Rule :=
  ⟨"因调查交通事故的需要", "公安机关交通管理部门", "", "查阅或者复制道路收费站、停车场、渡口，以及道路管理部门和其他有关单位记录的车辆信息、相关人员的有关资料", .choice⟩
theorem rule_9798e26ad56c_42 (e : Evidence) :
    review check_9798e26ad56c_42 e = outcome check_9798e26ad56c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9798e26ad56c_42.context = .yes ∧ e.party check_9798e26ad56c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9798e26ad56c_42.action = .yes ∧ qualification check_9798e26ad56c_42 e = .yes :=
  review_iff check_9798e26ad56c_42 e
example : tests check_9798e26ad56c_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十七条（节选）　出售和非食用性利用列入前款规定名录的野生动物的，应当提供合法来源证明。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_325032f06bc0_17 : Rule :=
  ⟨"出售和非食用性利用列入前款规定名录的野生动物的，", "本分句依上下文确定的适用主体", "", "提供合法来源证明", .duty⟩
theorem rule_325032f06bc0_17 (e : Evidence) :
    review check_325032f06bc0_17 e = outcome check_325032f06bc0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_325032f06bc0_17.context = .yes ∧ e.party check_325032f06bc0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325032f06bc0_17.action = .yes ∧ qualification check_325032f06bc0_17 e = .yes :=
  review_iff check_325032f06bc0_17 e
example : tests check_325032f06bc0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十九条（节选）　并可以将本级人民政府及有关部门的整改情况向社会公布。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25e18ebc5137_19 : Rule :=
  ⟨"并", "本分句依上下文确定的适用主体", "", "将本级人民政府及有关部门的整改情况向社会公布", .choice⟩
theorem rule_25e18ebc5137_19 (e : Evidence) :
    review check_25e18ebc5137_19 e = outcome check_25e18ebc5137_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_25e18ebc5137_19.context = .yes ∧ e.party check_25e18ebc5137_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25e18ebc5137_19.action = .yes ∧ qualification check_25e18ebc5137_19 e = .yes :=
  review_iff check_25e18ebc5137_19 e
example : tests check_25e18ebc5137_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第六十条（节选）　公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并可以依托符合观护条件的企业事业单位、社会组织等建立社会观护基地。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f20e1015ece9_60 : Rule :=
  ⟨"公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并", "本分句依上下文确定的适用主体", "", "依托符合观护条件的企业事业单位、社会组织等建立社会观护基地", .choice⟩
theorem rule_f20e1015ece9_60 (e : Evidence) :
    review check_f20e1015ece9_60 e = outcome check_f20e1015ece9_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20e1015ece9_60.context = .yes ∧ e.party check_f20e1015ece9_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20e1015ece9_60.action = .yes ∧ qualification check_f20e1015ece9_60 e = .yes :=
  review_iff check_f20e1015ece9_60 e
example : tests check_f20e1015ece9_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
