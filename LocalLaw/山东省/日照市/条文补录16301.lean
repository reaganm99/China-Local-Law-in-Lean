import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第九条（节选）　公民应当爱国守法，勤劳简朴，团结友爱，诚实守信，并遵守下列基本文明行为规范：（一）家庭成员之间互相关爱，和谐相处，夫妻和睦，尊老爱幼，培育、传承和弘扬良好家风；（二）邻里之间相互尊重，互帮互助，关怀体谅，和睦相处；
按引导语核对前两项义务
-/
def check_bae0ef3174bd_9 : Rule :=
  ⟨"公民应当爱国守法，勤劳简朴，团结友爱，诚实守信，并遵守下列基本文明行为规范", .must, "家庭成员之间互相关爱，和谐相处，夫妻和睦，尊老爱幼，培育、传承和弘扬良好家风", "邻里之间相互尊重，互帮互助，关怀体谅，和睦相处"⟩
theorem rule_bae0ef3174bd_9 (e : Evidence) (i : Position) :
    review check_bae0ef3174bd_9 e i = .fulfilled ↔
    e.applies check_bae0ef3174bd_9 i (words check_bae0ef3174bd_9 i) = .yes ∧
    e.fact check_bae0ef3174bd_9 i (words check_bae0ef3174bd_9 i) = .yes :=
  positive_iff check_bae0ef3174bd_9 e i
example : tests check_bae0ef3174bd_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十一条（节选）　鼓励下列文明行为：（一）见义勇为；（二）参加赈灾捐赠、扶贫济困等慈善公益活动；
按引导语核对前两项的归属
-/
def check_bae0ef3174bd_11 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "参加赈灾捐赠、扶贫济困等慈善公益活动"⟩
theorem rule_bae0ef3174bd_11 (e : Evidence) (i : Position) :
    review check_bae0ef3174bd_11 e i = .listed ↔
    e.applies check_bae0ef3174bd_11 i (words check_bae0ef3174bd_11 i) = .yes ∧
    e.fact check_bae0ef3174bd_11 i (words check_bae0ef3174bd_11 i) = .yes :=
  positive_iff check_bae0ef3174bd_11 e i
example : tests check_bae0ef3174bd_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十二条（节选）　重点治理下列不文明行为：（一）驾驶机动车不按照规定礼让行人，拨打接听手持电话、浏览信息、观看视频；（二）机动车驾驶人、乘车人向车窗外抛洒物品；
按引导语核对前两项的归属
-/
def check_bae0ef3174bd_12 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "驾驶机动车不按照规定礼让行人，拨打接听手持电话、浏览信息、观看视频", "机动车驾驶人、乘车人向车窗外抛洒物品"⟩
theorem rule_bae0ef3174bd_12 (e : Evidence) (i : Position) :
    review check_bae0ef3174bd_12 e i = .listed ↔
    e.applies check_bae0ef3174bd_12 i (words check_bae0ef3174bd_12 i) = .yes ∧
    e.fact check_bae0ef3174bd_12 i (words check_bae0ef3174bd_12 i) = .yes :=
  positive_iff check_bae0ef3174bd_12 e i
example : tests check_bae0ef3174bd_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强与文明行为促进工作有关的基础设施的规划、建设和管理：（一）加快推进智慧城市建设，提升城市精细化管理水平；（二）依照规定的标准配套建设公共厕所并保持开放；
按引导语核对前两项的归属
-/
def check_bae0ef3174bd_26 : Rule :=
  ⟨"市、县（区）人民政府应当加强与文明行为促进工作有关的基础设施的规划、建设和管理", .member, "加快推进智慧城市建设，提升城市精细化管理水平", "依照规定的标准配套建设公共厕所并保持开放"⟩
theorem rule_bae0ef3174bd_26 (e : Evidence) (i : Position) :
    review check_bae0ef3174bd_26 e i = .listed ↔
    e.applies check_bae0ef3174bd_26 i (words check_bae0ef3174bd_26 i) = .yes ∧
    e.fact check_bae0ef3174bd_26 i (words check_bae0ef3174bd_26 i) = .yes :=
  positive_iff check_bae0ef3174bd_26 e i
example : tests check_bae0ef3174bd_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十七条（节选）　公共停车场、向社会开放的专用停车场的经营者或者管理者应当履行下列职责：（一）在显著位置设置停车场标志和信息公示牌，明示泊位数量、服务时段等内容;（二）维护和管理停车场标志标识和设施设备，保持正常使用；
按引导语核对前两项义务
-/
def check_59751a7ced43_27 : Rule :=
  ⟨"公共停车场、向社会开放的专用停车场的经营者或者管理者应当履行下列职责", .must, "在显著位置设置停车场标志和信息公示牌，明示泊位数量、服务时段等内容", "维护和管理停车场标志标识和设施设备，保持正常使用"⟩
theorem rule_59751a7ced43_27 (e : Evidence) (i : Position) :
    review check_59751a7ced43_27 e i = .fulfilled ↔
    e.applies check_59751a7ced43_27 i (words check_59751a7ced43_27 i) = .yes ∧
    e.fact check_59751a7ced43_27 i (words check_59751a7ced43_27 i) = .yes :=
  positive_iff check_59751a7ced43_27 e i
example : tests check_59751a7ced43_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十四条（节选）　在海岸带范围内，下列区域应当划为严格保护区域：（一）海洋特别保护区的重点保护区；（二）饮用水水源一级保护区；
按引导语核对前两项的归属
-/
def check_12cac828da32_14 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划为严格保护区域", .member, "海洋特别保护区的重点保护区", "饮用水水源一级保护区"⟩
theorem rule_12cac828da32_14 (e : Evidence) (i : Position) :
    review check_12cac828da32_14 e i = .listed ↔
    e.applies check_12cac828da32_14 i (words check_12cac828da32_14 i) = .yes ∧
    e.fact check_12cac828da32_14 i (words check_12cac828da32_14 i) = .yes :=
  positive_iff check_12cac828da32_14 e i
example : tests check_12cac828da32_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）海岸线，是指平均大潮高潮时水陆分界的痕迹线。（二）自然岸线，是指由海陆相互作用形成的海岸线，包括砂质岸线、淤泥质岸线、基岩岸线、生物岸线等原生岸线。
按引导语核对前两项的归属
-/
def check_12cac828da32_55 : Rule :=
  ⟨"本条例下列用语的含义", .member, "海岸线，是指平均大潮高潮时水陆分界的痕迹线", "自然岸线，是指由海陆相互作用形成的海岸线，包括砂质岸线、淤泥质岸线、基岩岸线、生物岸线等原生岸线"⟩
theorem rule_12cac828da32_55 (e : Evidence) (i : Position) :
    review check_12cac828da32_55 e i = .listed ↔
    e.applies check_12cac828da32_55 i (words check_12cac828da32_55 i) = .yes ∧
    e.fact check_12cac828da32_55 i (words check_12cac828da32_55 i) = .yes :=
  positive_iff check_12cac828da32_55 e i
example : tests check_12cac828da32_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第四十五条（节选）　物业服务人应当按照物业服务合同约定提供相应服务，并遵守下列规定：（一）符合国家、省和本市规定的技术标准、规范；（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_72c390d7a7aa_45 : Rule :=
  ⟨"物业服务人应当按照物业服务合同约定提供相应服务，并遵守下列规定", .member, "符合国家、省和本市规定的技术标准、规范", "及时向业主、物业使用人告知安全合理使用物业的注意事项"⟩
theorem rule_72c390d7a7aa_45 (e : Evidence) (i : Position) :
    review check_72c390d7a7aa_45 e i = .listed ↔
    e.applies check_72c390d7a7aa_45 i (words check_72c390d7a7aa_45 i) = .yes ∧
    e.fact check_72c390d7a7aa_45 i (words check_72c390d7a7aa_45 i) = .yes :=
  positive_iff check_72c390d7a7aa_45 e i
example : tests check_72c390d7a7aa_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十条（节选）　在地下水饮用水水源保护区、准保护区内从事生产经营活动，除遵守本条例第十七条、第十八条、第十九条的规定以外，应当遵守下列规定：（一）人工回灌补给地下水，不得恶化地下水质；（二）农田灌溉水的水质，应当符合国家农田灌溉水质标准；
按引导语核对前两项的归属
-/
def check_bf14dc861168_20 : Rule :=
  ⟨"在地下水饮用水水源保护区、准保护区内从事生产经营活动，除遵守本条例第十七条、第十八条、第十九条的规定以外，应当遵守下列规定", .member, "人工回灌补给地下水，不得恶化地下水质", "农田灌溉水的水质，应当符合国家农田灌溉水质标准"⟩
theorem rule_bf14dc861168_20 (e : Evidence) (i : Position) :
    review check_bf14dc861168_20 e i = .listed ↔
    e.applies check_bf14dc861168_20 i (words check_bf14dc861168_20 i) = .yes ∧
    e.fact check_bf14dc861168_20 i (words check_bf14dc861168_20 i) = .yes :=
  positive_iff check_bf14dc861168_20 e i
example : tests check_bf14dc861168_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
