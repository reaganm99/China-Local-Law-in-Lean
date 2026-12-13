import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十一条（节选）　产品质量监督抽查的结果应当公布。
适用语境与履行义务
-/
def check_8eac5d407c67_21 : Rule :=
  ⟨"产品质量监督抽查的结果", "产品质量监督抽查的结果", "", "公布", .duty⟩
theorem rule_8eac5d407c67_21 (e : Evidence) :
    review check_8eac5d407c67_21 e = outcome check_8eac5d407c67_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eac5d407c67_21.context = .yes ∧ e.party check_8eac5d407c67_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eac5d407c67_21.action = .yes ∧ qualification check_8eac5d407c67_21 e = .yes :=
  review_iff check_8eac5d407c67_21 e
example : tests check_8eac5d407c67_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十二条（节选）　对举报人以工作、职务、工资、福利待遇等进行打击报复的，经查证属实，由监察部门做出决定予以纠正，有关单位应当执行。
适用语境与履行义务
-/
def check_faca61ffbb45_12 : Rule :=
  ⟨"对举报人以工作、职务、工资、福利待遇等进行打击报复的，经查证属实，由监察部门做出决定予以纠正", "有关单位", "", "执行", .duty⟩
theorem rule_faca61ffbb45_12 (e : Evidence) :
    review check_faca61ffbb45_12 e = outcome check_faca61ffbb45_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_faca61ffbb45_12.context = .yes ∧ e.party check_faca61ffbb45_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faca61ffbb45_12.action = .yes ∧ qualification check_faca61ffbb45_12 e = .yes :=
  review_iff check_faca61ffbb45_12 e
example : tests check_faca61ffbb45_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四十二条（节选）　收费公路的养护、绿化由该公路的经营者负责，公路管理机构应当加强监督、检查。
适用语境与履行义务
-/
def check_98c9515980b5_42 : Rule :=
  ⟨"收费公路的养护、绿化由该公路的经营者负责", "公路管理机构", "", "加强监督、检查", .duty⟩
theorem rule_98c9515980b5_42 (e : Evidence) :
    review check_98c9515980b5_42 e = outcome check_98c9515980b5_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_98c9515980b5_42.context = .yes ∧ e.party check_98c9515980b5_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98c9515980b5_42.action = .yes ∧ qualification check_98c9515980b5_42 e = .yes :=
  review_iff check_98c9515980b5_42 e
example : tests check_98c9515980b5_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十四条（节选）　乡道、村道可以分批组织验收。
适用语境与选择办理
-/
def check_03304b9e1c24_24 : Rule :=
  ⟨"乡道、村道", "乡道、村道", "", "分批组织验收", .choice⟩
theorem rule_03304b9e1c24_24 (e : Evidence) :
    review check_03304b9e1c24_24 e = outcome check_03304b9e1c24_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_03304b9e1c24_24.context = .yes ∧ e.party check_03304b9e1c24_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03304b9e1c24_24.action = .yes ∧ qualification check_03304b9e1c24_24 e = .yes :=
  review_iff check_03304b9e1c24_24 e
example : tests check_03304b9e1c24_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十一条（节选）　确定为人民代表大会专门委员会、常务委员会工作机构重点督办的代表建议、批评和意见，应当由具体承办单位或者部门的负责人牵头办理。
适用语境与履行义务
-/
def check_80a74871a5b7_31 : Rule :=
  ⟨"确定为人民代表大会专门委员会、常务委员会工作机构重点督办的代表建议、批评和意见", "确定为人民代表大会专门委员会、常务委员会工作机构重点督办的代表建议、批评和意见", "", "由具体承办单位或者部门的负责人牵头办理", .duty⟩
theorem rule_80a74871a5b7_31 (e : Evidence) :
    review check_80a74871a5b7_31 e = outcome check_80a74871a5b7_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_80a74871a5b7_31.context = .yes ∧ e.party check_80a74871a5b7_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80a74871a5b7_31.action = .yes ∧ qualification check_80a74871a5b7_31 e = .yes :=
  review_iff check_80a74871a5b7_31 e
example : tests check_80a74871a5b7_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十七条（节选）　代表候选人在一个选区未获当选的，在本次选举中，不得再推荐到另一个选区参加选举。
适用语境与禁止行为
-/
def check_de57a38d7235_37 : Rule :=
  ⟨"代表候选人在一个选区未获当选的，在本次选举中", "代表候选人在一个选区未获当选的，在本次选举中", "", "再推荐到另一个选区参加选举", .ban⟩
theorem rule_de57a38d7235_37 (e : Evidence) :
    review check_de57a38d7235_37 e = outcome check_de57a38d7235_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_de57a38d7235_37.context = .yes ∧ e.party check_de57a38d7235_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de57a38d7235_37.action = .yes ∧ qualification check_de57a38d7235_37 e = .yes :=
  review_iff check_de57a38d7235_37 e
example : tests check_de57a38d7235_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十条（节选）　预售人发布的预售商品房广告和印发的宣传资料所明示的事项，预购人有权要求在商品房预购销合同中约定。
适用语境与行使权利
-/
def check_104061040fa4_20 : Rule :=
  ⟨"预售人发布的预售商品房广告和印发的宣传资料所明示的事项", "预购人", "", "要求在商品房预购销合同中约定", .right⟩
theorem rule_104061040fa4_20 (e : Evidence) :
    review check_104061040fa4_20 e = outcome check_104061040fa4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_104061040fa4_20.context = .yes ∧ e.party check_104061040fa4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104061040fa4_20.action = .yes ∧ qualification check_104061040fa4_20 e = .yes :=
  review_iff check_104061040fa4_20 e
example : tests check_104061040fa4_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第十二条（节选）　建设产生固体废物的项目以及建设贮存、利用、处置固体废物的项目，应当依法进行环境影响评价。
限定方式与履行义务
-/
def check_1a1749b365d1_12 : Rule :=
  ⟨"建设产生固体废物的项目以及建设贮存、利用、处置固体废物的项目", "建设产生固体废物的项目以及建设贮存、利用、处置固体废物的项目", "依法", "进行环境影响评价", .duty⟩
theorem rule_1a1749b365d1_12 (e : Evidence) :
    review check_1a1749b365d1_12 e = outcome check_1a1749b365d1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a1749b365d1_12.context = .yes ∧ e.party check_1a1749b365d1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a1749b365d1_12.action = .yes ∧ qualification check_1a1749b365d1_12 e = .yes :=
  review_iff check_1a1749b365d1_12 e
example : tests check_1a1749b365d1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第六十一条（节选）　企业事业单位和其他生产经营者、公民应当配合县级以上人民政府及其有关部门采取的重污染天气应对响应措施。
适用语境与履行义务
-/
def check_2365ca7868c5_61 : Rule :=
  ⟨"企业事业单位和其他生产经营者、公民", "企业事业单位和其他生产经营者、公民", "", "配合县级以上人民政府及其有关部门采取的重污染天气应对响应措施", .duty⟩
theorem rule_2365ca7868c5_61 (e : Evidence) :
    review check_2365ca7868c5_61 e = outcome check_2365ca7868c5_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_61.context = .yes ∧ e.party check_2365ca7868c5_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_61.action = .yes ∧ qualification check_2365ca7868c5_61 e = .yes :=
  review_iff check_2365ca7868c5_61 e
example : tests check_2365ca7868c5_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十九条（节选）　失业保险金标准不得低于当地城市居民最低生活保障标准。
适用语境与禁止行为
-/
def check_9a248f14b8e5_19 : Rule :=
  ⟨"失业保险金标准", "失业保险金标准", "", "低于当地城市居民最低生活保障标准", .ban⟩
theorem rule_9a248f14b8e5_19 (e : Evidence) :
    review check_9a248f14b8e5_19 e = outcome check_9a248f14b8e5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a248f14b8e5_19.context = .yes ∧ e.party check_9a248f14b8e5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a248f14b8e5_19.action = .yes ∧ qualification check_9a248f14b8e5_19 e = .yes :=
  review_iff check_9a248f14b8e5_19 e
example : tests check_9a248f14b8e5_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十三条（节选）　前两款规定以外的其他生产经营单位应当配备专职或者兼职的安全生产管理人员。
适用语境与履行义务
-/
def check_030df7071791_13 : Rule :=
  ⟨"前两款规定以外的其他生产经营单位", "前两款规定以外的其他生产经营单位", "", "配备专职或者兼职的安全生产管理人员", .duty⟩
theorem rule_030df7071791_13 (e : Evidence) :
    review check_030df7071791_13 e = outcome check_030df7071791_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_13.context = .yes ∧ e.party check_030df7071791_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_13.action = .yes ∧ qualification check_030df7071791_13 e = .yes :=
  review_iff check_030df7071791_13 e
example : tests check_030df7071791_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第六条（节选）　经营者不得使用与他人知名商品的整体形象（包括文字、图形、颜色等）近似的名称、包装、装潢，使普通消费者误认为是该知名商品。
适用语境与禁止行为
-/
def check_1cd413525f61_6 : Rule :=
  ⟨"经营者", "经营者", "", "使用与他人知名商品的整体形象（包括文字、图形、颜色等）近似的名称、包装、装潢，使普通消费者误认为是该知名商品", .ban⟩
theorem rule_1cd413525f61_6 (e : Evidence) :
    review check_1cd413525f61_6 e = outcome check_1cd413525f61_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd413525f61_6.context = .yes ∧ e.party check_1cd413525f61_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd413525f61_6.action = .yes ∧ qualification check_1cd413525f61_6 e = .yes :=
  review_iff check_1cd413525f61_6 e
example : tests check_1cd413525f61_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十九条（节选）　就业失业登记凭证由公共就业服务机构为劳动者办理首次就业、失业登记时发放，由劳动者自行保管，用人单位不得扣押。
适用语境与禁止行为
-/
def check_2445601d2c54_29 : Rule :=
  ⟨"就业失业登记凭证由公共就业服务机构为劳动者办理首次就业、失业登记时发放，由劳动者自行保管", "用人单位", "", "扣押", .ban⟩
theorem rule_2445601d2c54_29 (e : Evidence) :
    review check_2445601d2c54_29 e = outcome check_2445601d2c54_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2445601d2c54_29.context = .yes ∧ e.party check_2445601d2c54_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2445601d2c54_29.action = .yes ∧ qualification check_2445601d2c54_29 e = .yes :=
  review_iff check_2445601d2c54_29 e
example : tests check_2445601d2c54_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第七条（节选）　乡镇文化站、文物保护管理所、村民委员会、居民委员会等应当在文物行政主管部门指导下开展相应的文物保护工作。
适用语境与履行义务
-/
def check_796684305ebc_7 : Rule :=
  ⟨"乡镇文化站、文物保护管理所、村民委员会、居民委员会等", "乡镇文化站、文物保护管理所、村民委员会、居民委员会等", "", "在文物行政主管部门指导下开展相应的文物保护工作", .duty⟩
theorem rule_796684305ebc_7 (e : Evidence) :
    review check_796684305ebc_7 e = outcome check_796684305ebc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_796684305ebc_7.context = .yes ∧ e.party check_796684305ebc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_796684305ebc_7.action = .yes ∧ qualification check_796684305ebc_7 e = .yes :=
  review_iff check_796684305ebc_7 e
example : tests check_796684305ebc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十一条（节选）　文物藏品借用协议应当包括借用馆藏文物藏品的名称、等级、借用期限、无偿或者有偿方式、保护责任等内容。
适用语境与履行义务
-/
def check_796684305ebc_31 : Rule :=
  ⟨"文物藏品借用协议", "文物藏品借用协议", "", "包括借用馆藏文物藏品的名称、等级、借用期限、无偿或者有偿方式、保护责任等内容", .duty⟩
theorem rule_796684305ebc_31 (e : Evidence) :
    review check_796684305ebc_31 e = outcome check_796684305ebc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_796684305ebc_31.context = .yes ∧ e.party check_796684305ebc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_796684305ebc_31.action = .yes ∧ qualification check_796684305ebc_31 e = .yes :=
  review_iff check_796684305ebc_31 e
example : tests check_796684305ebc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第四条（节选）　政府及其劳动和社会保障、卫生、安全生产、质量技术监督等有关行政管理部门应当在各自职权范围内支持工会做好劳动法律监督工作。
适用语境与履行义务
-/
def check_b96782351f07_4 : Rule :=
  ⟨"政府及其劳动和社会保障、卫生、安全生产、质量技术监督等有关行政管理部门", "政府及其劳动和社会保障、卫生、安全生产、质量技术监督等有关行政管理部门", "", "在各自职权范围内支持工会做好劳动法律监督工作", .duty⟩
theorem rule_b96782351f07_4 (e : Evidence) :
    review check_b96782351f07_4 e = outcome check_b96782351f07_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96782351f07_4.context = .yes ∧ e.party check_b96782351f07_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96782351f07_4.action = .yes ∧ qualification check_b96782351f07_4 e = .yes :=
  review_iff check_b96782351f07_4 e
example : tests check_b96782351f07_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十五条（节选）　扣除赔偿费后的月工资余额不得低于当地最低工资标准。
适用语境与禁止行为
-/
def check_f9550d03b971_15 : Rule :=
  ⟨"扣除赔偿费后的月工资余额", "扣除赔偿费后的月工资余额", "", "低于当地最低工资标准", .ban⟩
theorem rule_f9550d03b971_15 (e : Evidence) :
    review check_f9550d03b971_15 e = outcome check_f9550d03b971_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9550d03b971_15.context = .yes ∧ e.party check_f9550d03b971_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9550d03b971_15.action = .yes ∧ qualification check_f9550d03b971_15 e = .yes :=
  review_iff check_f9550d03b971_15 e
example : tests check_f9550d03b971_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十七条（节选）　劳动者被人民法院判处管制、拘役适用缓刑或者有期徒刑适用缓刑，被假释、取保候审、监外执行期间，为用人单位提供正常劳动的，用人单位应当支付工资。
适用语境与履行义务
-/
def check_f9550d03b971_27 : Rule :=
  ⟨"劳动者被人民法院判处管制、拘役适用缓刑或者有期徒刑适用缓刑，被假释、取保候审、监外执行期间，为用人单位提供正常劳动的", "用人单位", "", "支付工资", .duty⟩
theorem rule_f9550d03b971_27 (e : Evidence) :
    review check_f9550d03b971_27 e = outcome check_f9550d03b971_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9550d03b971_27.context = .yes ∧ e.party check_f9550d03b971_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9550d03b971_27.action = .yes ∧ qualification check_f9550d03b971_27 e = .yes :=
  review_iff check_f9550d03b971_27 e
example : tests check_f9550d03b971_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第九条（节选）　广播、电视、报刊、互联网等媒体和基础电信业务经营企业应当开展公益性征兵宣传。
适用语境与履行义务
-/
def check_6d95c28e5955_9 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体和基础电信业务经营企业", "广播、电视、报刊、互联网等媒体和基础电信业务经营企业", "", "开展公益性征兵宣传", .duty⟩
theorem rule_6d95c28e5955_9 (e : Evidence) :
    review check_6d95c28e5955_9 e = outcome check_6d95c28e5955_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d95c28e5955_9.context = .yes ∧ e.party check_6d95c28e5955_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d95c28e5955_9.action = .yes ∧ qualification check_6d95c28e5955_9 e = .yes :=
  review_iff check_6d95c28e5955_9 e
example : tests check_6d95c28e5955_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十二条（节选）　邮政管理机构应当推动标准地名、地址在快递业的应用。
适用语境与履行义务
-/
def check_cddbaa8c4725_12 : Rule :=
  ⟨"邮政管理机构", "邮政管理机构", "", "推动标准地名、地址在快递业的应用", .duty⟩
theorem rule_cddbaa8c4725_12 (e : Evidence) :
    review check_cddbaa8c4725_12 e = outcome check_cddbaa8c4725_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cddbaa8c4725_12.context = .yes ∧ e.party check_cddbaa8c4725_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cddbaa8c4725_12.action = .yes ∧ qualification check_cddbaa8c4725_12 e = .yes :=
  review_iff check_cddbaa8c4725_12 e
example : tests check_cddbaa8c4725_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十三条（节选）　成品油零售经营应当取得成品油零售经营许可。
适用语境与履行义务
-/
def check_c1cb9277218b_13 : Rule :=
  ⟨"成品油零售经营", "成品油零售经营", "", "取得成品油零售经营许可", .duty⟩
theorem rule_c1cb9277218b_13 (e : Evidence) :
    review check_c1cb9277218b_13 e = outcome check_c1cb9277218b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1cb9277218b_13.context = .yes ∧ e.party check_c1cb9277218b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1cb9277218b_13.action = .yes ∧ qualification check_c1cb9277218b_13 e = .yes :=
  review_iff check_c1cb9277218b_13 e
example : tests check_c1cb9277218b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第二十六条（节选）　县级以上人民政府可以组织有关行政部门，对重点商品、重点市场、重点地区实施专项查处。
适用语境与选择办理
-/
def check_cc1bc7fc310f_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织有关行政部门，对重点商品、重点市场、重点地区实施专项查处", .choice⟩
theorem rule_cc1bc7fc310f_26 (e : Evidence) :
    review check_cc1bc7fc310f_26 e = outcome check_cc1bc7fc310f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc1bc7fc310f_26.context = .yes ∧ e.party check_cc1bc7fc310f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc1bc7fc310f_26.action = .yes ∧ qualification check_cc1bc7fc310f_26 e = .yes :=
  review_iff check_cc1bc7fc310f_26 e
example : tests check_cc1bc7fc310f_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十条（节选）　任何单位和个人有权对生产、销售假冒伪劣商品的违法行为，向监督管理部门举报。
适用语境与行使权利
-/
def check_cc1bc7fc310f_50 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对生产、销售假冒伪劣商品的违法行为，向监督管理部门举报", .right⟩
theorem rule_cc1bc7fc310f_50 (e : Evidence) :
    review check_cc1bc7fc310f_50 e = outcome check_cc1bc7fc310f_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc1bc7fc310f_50.context = .yes ∧ e.party check_cc1bc7fc310f_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc1bc7fc310f_50.action = .yes ∧ qualification check_cc1bc7fc310f_50 e = .yes :=
  review_iff check_cc1bc7fc310f_50 e
example : tests check_cc1bc7fc310f_50 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十三条（节选）　生产者、销售者不得捏造、散布虚假信息，损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_cc1bc7fc310f_53 : Rule :=
  ⟨"生产者、销售者", "生产者、销售者", "", "捏造、散布虚假信息，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_cc1bc7fc310f_53 (e : Evidence) :
    review check_cc1bc7fc310f_53 e = outcome check_cc1bc7fc310f_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc1bc7fc310f_53.context = .yes ∧ e.party check_cc1bc7fc310f_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc1bc7fc310f_53.action = .yes ∧ qualification check_cc1bc7fc310f_53 e = .yes :=
  review_iff check_cc1bc7fc310f_53 e
example : tests check_cc1bc7fc310f_53 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十九条（节选）　森林防火设施应当与该项目同步规划、同步设计、同步施工、同步验收。
适用语境与履行义务
-/
def check_c93d9065b1c4_19 : Rule :=
  ⟨"森林防火设施", "森林防火设施", "", "与该项目同步规划、同步设计、同步施工、同步验收", .duty⟩
theorem rule_c93d9065b1c4_19 (e : Evidence) :
    review check_c93d9065b1c4_19 e = outcome check_c93d9065b1c4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93d9065b1c4_19.context = .yes ∧ e.party check_c93d9065b1c4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93d9065b1c4_19.action = .yes ∧ qualification check_c93d9065b1c4_19 e = .yes :=
  review_iff check_c93d9065b1c4_19 e
example : tests check_c93d9065b1c4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第十一条（节选）　省、地级以上市人民政府应当落实关于规划限制区的产业发展、设施建设等管理要求，对规划限制区经济社会发展给予扶持。
适用语境与履行义务
-/
def check_c7da45bb7b2d_11 : Rule :=
  ⟨"省、地级以上市人民政府", "省、地级以上市人民政府", "", "落实关于规划限制区的产业发展、设施建设等管理要求，对规划限制区经济社会发展给予扶持", .duty⟩
theorem rule_c7da45bb7b2d_11 (e : Evidence) :
    review check_c7da45bb7b2d_11 e = outcome check_c7da45bb7b2d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7da45bb7b2d_11.context = .yes ∧ e.party check_c7da45bb7b2d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7da45bb7b2d_11.action = .yes ∧ qualification check_c7da45bb7b2d_11 e = .yes :=
  review_iff check_c7da45bb7b2d_11 e
example : tests check_c7da45bb7b2d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十一条（节选）　挖填土石方总量五十万立方米以上或者征占地面积五十公顷以上的生产建设项目，生产建设单位应当自行或者委托相应机构对水土流失进行监测。
适用语境与履行义务
-/
def check_ffbf3ebc24fb_31 : Rule :=
  ⟨"挖填土石方总量五十万立方米以上或者征占地面积五十公顷以上的生产建设项目", "生产建设单位", "", "自行或者委托相应机构对水土流失进行监测", .duty⟩
theorem rule_ffbf3ebc24fb_31 (e : Evidence) :
    review check_ffbf3ebc24fb_31 e = outcome check_ffbf3ebc24fb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffbf3ebc24fb_31.context = .yes ∧ e.party check_ffbf3ebc24fb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffbf3ebc24fb_31.action = .yes ∧ qualification check_ffbf3ebc24fb_31 e = .yes :=
  review_iff check_ffbf3ebc24fb_31 e
example : tests check_ffbf3ebc24fb_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十一条（节选）　本条例第十四条规定的河道应当设置停泊区。
适用语境与履行义务
-/
def check_bdb86caab565_31 : Rule :=
  ⟨"本条例第十四条规定的河道", "本条例第十四条规定的河道", "", "设置停泊区", .duty⟩
theorem rule_bdb86caab565_31 (e : Evidence) :
    review check_bdb86caab565_31 e = outcome check_bdb86caab565_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb86caab565_31.context = .yes ∧ e.party check_bdb86caab565_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb86caab565_31.action = .yes ∧ qualification check_bdb86caab565_31 e = .yes :=
  review_iff check_bdb86caab565_31 e
example : tests check_bdb86caab565_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第六条（节选）　县级以上人民政府可以根据实际需要指定或者成立负责流动人口服务管理统筹工作的机构，组织、协调、指导、督促各有关部门的流动人口服务管理工作。
适用语境与选择办理
-/
def check_a6d1dc385501_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据实际需要指定或者成立负责流动人口服务管理统筹工作的机构，组织、协调、指导、督促各有关部门的流动人口服务管理工作", .choice⟩
theorem rule_a6d1dc385501_6 (e : Evidence) :
    review check_a6d1dc385501_6 e = outcome check_a6d1dc385501_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6d1dc385501_6.context = .yes ∧ e.party check_a6d1dc385501_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6d1dc385501_6.action = .yes ∧ qualification check_a6d1dc385501_6 e = .yes :=
  review_iff check_a6d1dc385501_6 e
example : tests check_a6d1dc385501_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十条（节选）　经审核批准的地图和附有地图的产品，送审单位应当在发行、登载、展示、销售前将样品或者样图一式两份报审批部门备案。
适用语境与履行义务
-/
def check_ba3a17fc959b_40 : Rule :=
  ⟨"经审核批准的地图和附有地图的产品", "送审单位", "", "在发行、登载、展示、销售前将样品或者样图一式两份报审批部门备案", .duty⟩
theorem rule_ba3a17fc959b_40 (e : Evidence) :
    review check_ba3a17fc959b_40 e = outcome check_ba3a17fc959b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba3a17fc959b_40.context = .yes ∧ e.party check_ba3a17fc959b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba3a17fc959b_40.action = .yes ∧ qualification check_ba3a17fc959b_40 e = .yes :=
  review_iff check_ba3a17fc959b_40 e
example : tests check_ba3a17fc959b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十四条（节选）　合作区应当创新社会矛盾预防和化解机制，加强各方利益诉求协调，促进社会和谐稳定发展。
适用语境与履行义务
-/
def check_4b047e1ff6a9_34 : Rule :=
  ⟨"合作区", "合作区", "", "创新社会矛盾预防和化解机制，加强各方利益诉求协调，促进社会和谐稳定发展", .duty⟩
theorem rule_4b047e1ff6a9_34 (e : Evidence) :
    review check_4b047e1ff6a9_34 e = outcome check_4b047e1ff6a9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b047e1ff6a9_34.context = .yes ∧ e.party check_4b047e1ff6a9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b047e1ff6a9_34.action = .yes ∧ qualification check_4b047e1ff6a9_34 e = .yes :=
  review_iff check_4b047e1ff6a9_34 e
example : tests check_4b047e1ff6a9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十一条（节选）　合作区应当深化商事制度改革，推进经营主体登记注册服务便利化，落实国家各项减税降费政策，加大对市场主体的支持力度，强化要素市场化配置，推动人力资源有序流动，保护市场主体合法权益，营造公平竞争的市场环境。
适用语境与履行义务
-/
def check_4b047e1ff6a9_41 : Rule :=
  ⟨"合作区", "合作区", "", "深化商事制度改革，推进经营主体登记注册服务便利化，落实国家各项减税降费政策，加大对市场主体的支持力度，强化要素市场化配置，推动人力资源有序流动，保护市场主体合法权益，营造公平竞争的市场环境", .duty⟩
theorem rule_4b047e1ff6a9_41 (e : Evidence) :
    review check_4b047e1ff6a9_41 e = outcome check_4b047e1ff6a9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b047e1ff6a9_41.context = .yes ∧ e.party check_4b047e1ff6a9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b047e1ff6a9_41.action = .yes ∧ qualification check_4b047e1ff6a9_41 e = .yes :=
  review_iff check_4b047e1ff6a9_41 e
example : tests check_4b047e1ff6a9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十七条（节选）　深圳市人民政府应当根据合作区发展需要和公共财政承受能力，统筹政府资金和鼓励社会资本支持重大基础设施项目建设。
适用语境与履行义务
-/
def check_4b047e1ff6a9_47 : Rule :=
  ⟨"深圳市人民政府", "深圳市人民政府", "", "根据合作区发展需要和公共财政承受能力，统筹政府资金和鼓励社会资本支持重大基础设施项目建设", .duty⟩
theorem rule_4b047e1ff6a9_47 (e : Evidence) :
    review check_4b047e1ff6a9_47 e = outcome check_4b047e1ff6a9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b047e1ff6a9_47.context = .yes ∧ e.party check_4b047e1ff6a9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b047e1ff6a9_47.action = .yes ∧ qualification check_4b047e1ff6a9_47 e = .yes :=
  review_iff check_4b047e1ff6a9_47 e
example : tests check_4b047e1ff6a9_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十九条（节选）　港口经营人为客运船舶提供码头服务的，应当提供适宜的旅客候船条件，保持良好的候船环境，维护客运候船秩序，以及采取保证安全的有效措施。
适用语境与履行义务
-/
def check_5cb5fa1f73a2_19 : Rule :=
  ⟨"港口经营人为客运船舶提供码头服务的", "港口经营人为客运船舶提供码头服务的", "", "提供适宜的旅客候船条件，保持良好的候船环境，维护客运候船秩序，以及采取保证安全的有效措施", .duty⟩
theorem rule_5cb5fa1f73a2_19 (e : Evidence) :
    review check_5cb5fa1f73a2_19 e = outcome check_5cb5fa1f73a2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cb5fa1f73a2_19.context = .yes ∧ e.party check_5cb5fa1f73a2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cb5fa1f73a2_19.action = .yes ∧ qualification check_5cb5fa1f73a2_19 e = .yes :=
  review_iff check_5cb5fa1f73a2_19 e
example : tests check_5cb5fa1f73a2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十四条（节选）　建设单位和物业服务企业应当协助业主大会筹备组工作，向业主大会筹备组提供业主清册、物业建筑的基本资料（包括物业管理区域内地上、地下的建筑物、设施设备和相关场地等）、已筹集的专项维修资金清册等文件资料，并在物业管理区域提供相应的人力、场地支持。
适用语境与履行义务
-/
def check_ed8512bba398_14 : Rule :=
  ⟨"建设单位和物业服务企业", "建设单位和物业服务企业", "", "协助业主大会筹备组工作，向业主大会筹备组提供业主清册、物业建筑的基本资料（包括物业管理区域内地上、地下的建筑物、设施设备和相关场地等）、已筹集的专项维修资金清册等文件资料，并在物业管理区域提供相应的人力、场地支持", .duty⟩
theorem rule_ed8512bba398_14 (e : Evidence) :
    review check_ed8512bba398_14 e = outcome check_ed8512bba398_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed8512bba398_14.context = .yes ∧ e.party check_ed8512bba398_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed8512bba398_14.action = .yes ∧ qualification check_ed8512bba398_14 e = .yes :=
  review_iff check_ed8512bba398_14 e
example : tests check_ed8512bba398_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十二条（节选）　单位应缴纳的养老保险费，由开户银行凭社会保险费征收机构开具的托收单向单位扣缴，任何单位不得拒付。
适用语境与禁止行为
-/
def check_dbc68c29efae_12 : Rule :=
  ⟨"单位应缴纳的养老保险费，由开户银行凭社会保险费征收机构开具的托收单向单位扣缴", "任何单位", "", "拒付", .ban⟩
theorem rule_dbc68c29efae_12 (e : Evidence) :
    review check_dbc68c29efae_12 e = outcome check_dbc68c29efae_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbc68c29efae_12.context = .yes ∧ e.party check_dbc68c29efae_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbc68c29efae_12.action = .yes ∧ qualification check_dbc68c29efae_12 e = .yes :=
  review_iff check_dbc68c29efae_12 e
example : tests check_dbc68c29efae_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十六条（节选）　灾害发生后，依法成立的公益性社会组织、公益性非营利的事业单位可以接受捐赠，筹措救灾款物。
适用语境与选择办理
-/
def check_2602c837660d_16 : Rule :=
  ⟨"灾害发生后", "依法成立的公益性社会组织、公益性非营利的事业单位", "", "接受捐赠，筹措救灾款物", .choice⟩
theorem rule_2602c837660d_16 (e : Evidence) :
    review check_2602c837660d_16 e = outcome check_2602c837660d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2602c837660d_16.context = .yes ∧ e.party check_2602c837660d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2602c837660d_16.action = .yes ∧ qualification check_2602c837660d_16 e = .yes :=
  review_iff check_2602c837660d_16 e
example : tests check_2602c837660d_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四条（节选）　科技创新工作应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，深入实施科教兴国战略、人才强国战略、创新驱动发展战略，统筹推进教育科技人才体制机制一体改革，尊重科技创新规律，充分发挥市场配置创新资源的决定性作用，更好发挥政府作用，统筹发展和安全，坚持自主创新和开放创新相互促进，加强科技创新和产业创新深度融合，推动构建新发展格局。
适用语境与履行义务
-/
def check_85cd4dd0c58e_4 : Rule :=
  ⟨"科技创新工作", "科技创新工作", "", "面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，深入实施科教兴国战略、人才强国战略、创新驱动发展战略，统筹推进教育科技人才体制机制一体改革，尊重科技创新规律，充分发挥市场配置创新资源的决定性作用，更好发挥政府作用，统筹发展和安全，坚持自主创新和开放创新相互促进，加强科技创新和产业创新深度融合，推动构建新发展格局", .duty⟩
theorem rule_85cd4dd0c58e_4 (e : Evidence) :
    review check_85cd4dd0c58e_4 e = outcome check_85cd4dd0c58e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_85cd4dd0c58e_4.context = .yes ∧ e.party check_85cd4dd0c58e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85cd4dd0c58e_4.action = .yes ∧ qualification check_85cd4dd0c58e_4 e = .yes :=
  review_iff check_85cd4dd0c58e_4 e
example : tests check_85cd4dd0c58e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第二十三条（节选）　相关单位应当掌握并及时处理本单位存在的可能引发社会安全事件的问题，并按照规定向所在地人民政府或者有关部门报告有关情况。
适用语境与履行义务
-/
def check_200647ffa78f_23 : Rule :=
  ⟨"相关单位", "相关单位", "", "掌握并及时处理本单位存在的可能引发社会安全事件的问题，并按照规定向所在地人民政府或者有关部门报告有关情况", .duty⟩
theorem rule_200647ffa78f_23 (e : Evidence) :
    review check_200647ffa78f_23 e = outcome check_200647ffa78f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_200647ffa78f_23.context = .yes ∧ e.party check_200647ffa78f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200647ffa78f_23.action = .yes ∧ qualification check_200647ffa78f_23 e = .yes :=
  review_iff check_200647ffa78f_23 e
example : tests check_200647ffa78f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十八条（节选）　股份可以分为普通股和优先股。
适用语境与选择办理
-/
def check_6cddcc966663_18 : Rule :=
  ⟨"股份", "股份", "", "分为普通股和优先股", .choice⟩
theorem rule_6cddcc966663_18 (e : Evidence) :
    review check_6cddcc966663_18 e = outcome check_6cddcc966663_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cddcc966663_18.context = .yes ∧ e.party check_6cddcc966663_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cddcc966663_18.action = .yes ∧ qualification check_6cddcc966663_18 e = .yes :=
  review_iff check_6cddcc966663_18 e
example : tests check_6cddcc966663_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十条（节选）　优先股不得超过股份总额的百分之四十九。
适用语境与禁止行为
-/
def check_6cddcc966663_20 : Rule :=
  ⟨"优先股", "优先股", "", "超过股份总额的百分之四十九", .ban⟩
theorem rule_6cddcc966663_20 (e : Evidence) :
    review check_6cddcc966663_20 e = outcome check_6cddcc966663_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cddcc966663_20.context = .yes ∧ e.party check_6cddcc966663_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cddcc966663_20.action = .yes ∧ qualification check_6cddcc966663_20 e = .yes :=
  review_iff check_6cddcc966663_20 e
example : tests check_6cddcc966663_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十七条（节选）　航道部门对缴费义务人的缴费情况有权进行稽查或委托审计部门进行专项审计。
适用语境与行使权利
-/
def check_07285a1726b2_27 : Rule :=
  ⟨"航道部门对缴费义务人的缴费情况", "航道部门对缴费义务人的缴费情况", "", "进行稽查或委托审计部门进行专项审计", .right⟩
theorem rule_07285a1726b2_27 (e : Evidence) :
    review check_07285a1726b2_27 e = outcome check_07285a1726b2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_07285a1726b2_27.context = .yes ∧ e.party check_07285a1726b2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07285a1726b2_27.action = .yes ∧ qualification check_07285a1726b2_27 e = .yes :=
  review_iff check_07285a1726b2_27 e
example : tests check_07285a1726b2_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第五条（节选）　见义勇为评定委员会的办公地址、联系方式和办事指南应当向社会公开。
适用语境与履行义务
-/
def check_7bee37c14c0c_5 : Rule :=
  ⟨"见义勇为评定委员会的办公地址、联系方式和办事指南", "见义勇为评定委员会的办公地址、联系方式和办事指南", "", "向社会公开", .duty⟩
theorem rule_7bee37c14c0c_5 (e : Evidence) :
    review check_7bee37c14c0c_5 e = outcome check_7bee37c14c0c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bee37c14c0c_5.context = .yes ∧ e.party check_7bee37c14c0c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bee37c14c0c_5.action = .yes ∧ qualification check_7bee37c14c0c_5 e = .yes :=
  review_iff check_7bee37c14c0c_5 e
example : tests check_7bee37c14c0c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十九条（节选）　接入服务提供者、信息服务提供者以及数据中心服务提供者应当加强对本网络用户的安全宣传，落实安全保护措施，确保网络正常运行。
适用语境与履行义务
-/
def check_ff0f08617738_29 : Rule :=
  ⟨"接入服务提供者、信息服务提供者以及数据中心服务提供者", "接入服务提供者、信息服务提供者以及数据中心服务提供者", "", "加强对本网络用户的安全宣传，落实安全保护措施，确保网络正常运行", .duty⟩
theorem rule_ff0f08617738_29 (e : Evidence) :
    review check_ff0f08617738_29 e = outcome check_ff0f08617738_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_29.context = .yes ∧ e.party check_ff0f08617738_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_29.action = .yes ∧ qualification check_ff0f08617738_29 e = .yes :=
  review_iff check_ff0f08617738_29 e
example : tests check_ff0f08617738_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十二条（节选）　直通港澳道路运输管理部门应当实现直通港澳道路运输企业、车辆指标、车辆、人员、运输量等信息互联共享。
适用语境与履行义务
-/
def check_853061e5b1f4_22 : Rule :=
  ⟨"直通港澳道路运输管理部门", "直通港澳道路运输管理部门", "", "实现直通港澳道路运输企业、车辆指标、车辆、人员、运输量等信息互联共享", .duty⟩
theorem rule_853061e5b1f4_22 (e : Evidence) :
    review check_853061e5b1f4_22 e = outcome check_853061e5b1f4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_853061e5b1f4_22.context = .yes ∧ e.party check_853061e5b1f4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_853061e5b1f4_22.action = .yes ∧ qualification check_853061e5b1f4_22 e = .yes :=
  review_iff check_853061e5b1f4_22 e
example : tests check_853061e5b1f4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十七条（节选）　有关单位、物业服务企业和个人应当采取措施，防止阳台、窗台、露台、屋顶上的搁置物、悬挂物坠落。
适用语境与履行义务
-/
def check_86217c80e785_37 : Rule :=
  ⟨"有关单位、物业服务企业和个人", "有关单位、物业服务企业和个人", "", "采取措施，防止阳台、窗台、露台、屋顶上的搁置物、悬挂物坠落", .duty⟩
theorem rule_86217c80e785_37 (e : Evidence) :
    review check_86217c80e785_37 e = outcome check_86217c80e785_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_37.context = .yes ∧ e.party check_86217c80e785_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_37.action = .yes ∧ qualification check_86217c80e785_37 e = .yes :=
  review_iff check_86217c80e785_37 e
example : tests check_86217c80e785_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三条（节选）　非物质文化遗产保护、保存应当坚持政府主导、社会参与，正确处理经济建设、社会发展与非物质文化遗产保护的关系，加强对非物质文化遗产的认定、记录、建档等保存工作，加强对体现优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产的传承、传播等保护工作。
适用语境与履行义务
-/
def check_f545c813c3d9_3 : Rule :=
  ⟨"非物质文化遗产保护、保存", "非物质文化遗产保护、保存", "", "坚持政府主导、社会参与，正确处理经济建设、社会发展与非物质文化遗产保护的关系，加强对非物质文化遗产的认定、记录、建档等保存工作，加强对体现优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产的传承、传播等保护工作", .duty⟩
theorem rule_f545c813c3d9_3 (e : Evidence) :
    review check_f545c813c3d9_3 e = outcome check_f545c813c3d9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f545c813c3d9_3.context = .yes ∧ e.party check_f545c813c3d9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f545c813c3d9_3.action = .yes ∧ qualification check_f545c813c3d9_3 e = .yes :=
  review_iff check_f545c813c3d9_3 e
example : tests check_f545c813c3d9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十六条（节选）　观众人数不得超过举办该项经营性体育竞赛、体育表演活动场所核定的容纳限度。
适用语境与禁止行为
-/
def check_85a933f48918_16 : Rule :=
  ⟨"观众人数", "观众人数", "", "超过举办该项经营性体育竞赛、体育表演活动场所核定的容纳限度", .ban⟩
theorem rule_85a933f48918_16 (e : Evidence) :
    review check_85a933f48918_16 e = outcome check_85a933f48918_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a933f48918_16.context = .yes ∧ e.party check_85a933f48918_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a933f48918_16.action = .yes ∧ qualification check_85a933f48918_16 e = .yes :=
  review_iff check_85a933f48918_16 e
example : tests check_85a933f48918_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第十九条（节选）　学校组织学生在实习基地实习，学校、实习基地和实习学生应当签订三方实习协议，明确各方的权利、义务和责任。
适用语境与履行义务
-/
def check_ba9d2c273243_19 : Rule :=
  ⟨"学校组织学生在实习基地实习", "学校、实习基地和实习学生", "", "签订三方实习协议，明确各方的权利、义务和责任", .duty⟩
theorem rule_ba9d2c273243_19 (e : Evidence) :
    review check_ba9d2c273243_19 e = outcome check_ba9d2c273243_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9d2c273243_19.context = .yes ∧ e.party check_ba9d2c273243_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9d2c273243_19.action = .yes ∧ qualification check_ba9d2c273243_19 e = .yes :=
  review_iff check_ba9d2c273243_19 e
example : tests check_ba9d2c273243_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十八条（节选）　见习单位当期接收见习人员的人数不得超过本单位在职职工总人数的百分之三十。
适用语境与禁止行为
-/
def check_ba9d2c273243_38 : Rule :=
  ⟨"见习单位当期接收见习人员的人数", "见习单位当期接收见习人员的人数", "", "超过本单位在职职工总人数的百分之三十", .ban⟩
theorem rule_ba9d2c273243_38 (e : Evidence) :
    review check_ba9d2c273243_38 e = outcome check_ba9d2c273243_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9d2c273243_38.context = .yes ∧ e.party check_ba9d2c273243_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9d2c273243_38.action = .yes ∧ qualification check_ba9d2c273243_38 e = .yes :=
  review_iff check_ba9d2c273243_38 e
example : tests check_ba9d2c273243_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
