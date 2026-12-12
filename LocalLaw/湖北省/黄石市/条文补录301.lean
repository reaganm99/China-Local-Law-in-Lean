import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文
第二十六条　经营性停车场的经营者应当遵守下列规定：
（一）在停车场的出入口醒目位置，公示停车场名称、车位数量、车型分类、计费时段、收费标准、收费依据、举报投诉电话等内容，收取停车费用，出具合法的收费票据；
（二）配建停车引导设施、进出车辆号牌识别系统，并按照接入标准和规范将停车数据上传至智慧停车管理服务系统；
（三）制定并落实车辆停放、设施维护、环境卫生、安全防范等管理制度和突发事件应急预案；
（四）按照规范标准建设停车场标志、标线及交通安全设施，并保持正常使用；
（五）按照规定保存车辆出入记录和视频监控资料，加强停车信息隐私保护和数据安全防范；
（六）做好场内安全防范工作，发生火险、盗抢及场内交通事故等情况时，应当采取紧急措施并及时向有关部门报告；
（七）法律、法规的其他规定。
分项义务 · 「经营性停车场的经营者应当遵守下列规定：」
-/
def check_526414e6e088_26 := review .obligation 7
theorem rule_526414e6e088_26 (xs : List Item) :
    check_526414e6e088_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_526414e6e088_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_526414e6e088_26 (List.replicate 7 .yes) = .clear := by decide
example : check_526414e6e088_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_526414e6e088_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文
第二十七条　机动车驾驶人停放车辆，应当遵守下列规定：
（一）遵守停车场管理制度，按照场内标示有序停车；
（二）正确使用场内设施设备，不得破坏停车场相关设施设备；
（三）不得装载易燃易爆、有毒有害等危险物品进入停车场；
（四）按照规定或者约定支付停车费用；
（五）非残障人士驾驶或者乘坐的机动车不得占用无障碍停车泊位；
（六）除法定节假日外，不得持续占用免费道路停车泊位超过四十八小时；
（七）法律、法规的其他规定。
分项义务 · 「机动车驾驶人停放车辆，应当遵守下列规定：」
-/
def check_526414e6e088_27 := review .obligation 7
theorem rule_526414e6e088_27 (xs : List Item) :
    check_526414e6e088_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_526414e6e088_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_526414e6e088_27 (List.replicate 7 .yes) = .clear := by decide
example : check_526414e6e088_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_526414e6e088_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第二条　本条例适用于本市行政区域内公共交通的规划、建设、管理、服务以及保障、监督等活动。
本条例所称公共交通，是指在市、县（市）人民政府确定的区域内，利用公共汽车、城市轨道交通车辆和有关系统、设施，按照核定的线路、站点、时间、票价等运营，为公众提供基本出行服务的活动。
本条例所称公共交通设施，是指保障公共交通服务的停车场、保养场、站务用房、候车亭、站台、站牌、信号系统、轨道和油气电供配设施、智能化客运系统设施等。
地域和事项 · 「本条例适用于本市行政区域内公共交通的规划、建设、管理、服务以及保障、监督等活动。」
-/
def domain_80299e21f8eb_2 : Domain := ⟨"湖北省", "黄石市", "公共交通的规划、建设、管理、服务以及保障、监督等活动", false⟩
def check_80299e21f8eb_2 := route domain_80299e21f8eb_2
theorem rule_80299e21f8eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80299e21f8eb_2 p c fact other = .included ↔ territory domain_80299e21f8eb_2 p c ∧
    fact domain_80299e21f8eb_2.subject = .yes ∧ (domain_80299e21f8eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80299e21f8eb_2 p c fact other
example : check_80299e21f8eb_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_80299e21f8eb_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80299e21f8eb_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第二十四条　公共交通运营企业应当遵守下列规定：
（一）执行国家和行业标准、规范，保证服务质量；
（二）按照核定的线路、站点、运营间隔、首末班次时间和票价运营；
（三）定期检测、维修运营车辆，确保车辆行车安全；
（四）建立重点岗位从业人员的安全背景审查制度，定期对从业人员进行安全教育、应急处置等培训；
（五）遇有抢险救灾、突发性事件以及重大活动等情况时，服从当地政府的统一调度和指挥；
（六）法律、法规规定的其他运营服务规定。
分项义务 · 「公共交通运营企业应当遵守下列规定：」
-/
def check_80299e21f8eb_24 := review .obligation 6
theorem rule_80299e21f8eb_24 (xs : List Item) :
    check_80299e21f8eb_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80299e21f8eb_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80299e21f8eb_24 (List.replicate 6 .yes) = .clear := by decide
example : check_80299e21f8eb_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_80299e21f8eb_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第二十条　养犬人应当遵守下列规定：
（一）个人养犬应当在住所内饲养，禁止在住宅共有部分、小区公共区域饲养；单位养犬应当实行拴养或者圈养，在护卫区域巡逻时由管理人员牵引；
（二）不得干扰他人正常工作和生活，犬吠影响他人时，应当采取有效措施予以制止；
（三）不得遗弃犬只；
（四）不得放任或者驱使犬只恐吓、伤害他人；
（五）不得随意弃置死亡犬只；
（六）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_10b47653f684_20 := review .obligation 6
theorem rule_10b47653f684_20 (xs : List Item) :
    check_10b47653f684_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_10b47653f684_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_10b47653f684_20 (List.replicate 6 .yes) = .clear := by decide
example : check_10b47653f684_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_10b47653f684_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第二十四条　从事犬只交易、美容、诊疗等经营活动的单位与个人，应当遵守下列规定：
（一）有独立的经营场所，不得设在住宅小区、商住楼等区域，并依法取得营业执照；
（二）具备良好的排污、隔音设施；
（三）符合国家规定的防疫条件，建立健全并严格执行消毒制度；
（四）禁止销售大型犬、烈性犬；
（五）销售的犬只应当按照规定接种狂犬病疫苗，建立销售档案；
（六）法律、法规规定的其他情形。
分项义务 · 「从事犬只交易、美容、诊疗等经营活动的单位与个人，应当遵守下列规定：」
-/
def check_10b47653f684_24 := review .obligation 6
theorem rule_10b47653f684_24 (xs : List Item) :
    check_10b47653f684_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_10b47653f684_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_10b47653f684_24 (List.replicate 6 .yes) = .clear := by decide
example : check_10b47653f684_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_10b47653f684_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第二条　本条例适用于本市行政区域内商业网点的规划、建设和管理。
本条例所称商业网点，是指依法从事商品流通，为生产、经营和生活服务的商业经营场所。
地域和事项 · 「本条例适用于本市行政区域内商业网点的规划、建设和管理。」
-/
def domain_0b16ab7dc0c1_2 : Domain := ⟨"湖北省", "黄石市", "商业网点的规划、建设和管理", false⟩
def check_0b16ab7dc0c1_2 := route domain_0b16ab7dc0c1_2
theorem rule_0b16ab7dc0c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b16ab7dc0c1_2 p c fact other = .included ↔ territory domain_0b16ab7dc0c1_2 p c ∧
    fact domain_0b16ab7dc0c1_2.subject = .yes ∧ (domain_0b16ab7dc0c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b16ab7dc0c1_2 p c fact other
example : check_0b16ab7dc0c1_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_0b16ab7dc0c1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b16ab7dc0c1_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第八条　编制商业网点专项规划，应当符合下列规定：
（一）符合改革发展要求，与全市产业发展目标、功能分区、交通体系、文化景观相协调；
（二）统筹经济社会发展水平、人口分布、服务半径、消费升级、环境保护等因素，加强商业网点分类引导，推进商业网点的标准化、均衡化建设；
（三）结合商业发展新模式、新技术，调整提升传统业态，培育发展新型业态，推动商业转型升级，满足社会多样化、个性化的消费新需求；
（四）合理利用现有建筑物，推动商业网点与历史、民俗、产业等相关的文化资源有机融合；
（五）明确规划期内商业网点的发展目标、发展规模、发展重点、区域布局、行业结构、配套设施和实施措施，重点规划建设城市商业中心、区域（片区）商业中心、社区商业中心、特色商业街区、商品交易市场、农副产品市场等。
分项义务 · 「编制商业网点专项规划，应当符合下列规定：」
-/
def check_0b16ab7dc0c1_8 := review .obligation 5
theorem rule_0b16ab7dc0c1_8 (xs : List Item) :
    check_0b16ab7dc0c1_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b16ab7dc0c1_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b16ab7dc0c1_8 (List.replicate 5 .yes) = .clear := by decide
example : check_0b16ab7dc0c1_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b16ab7dc0c1_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文
第五条　市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）领导本辖区市容和环境卫生工作，履行下列职责：
（一）将市容和环境卫生工作纳入本级国民经济和社会发展规划；
（二）将市容和环境卫生事业所需经费列入本级财政预算；
（三）建立市容和环境卫生管理工作协调机制，研究解决重大问题；
（四）建立市容和环境卫生数字化管理系统，推进市容和环境卫生信息与其他公共信息依法互联共享；
（五）逐步推进市容和环境卫生服务市场化；
（六）指导开展市容和环境卫生知识以及法律、法规宣传教育；
（七）对在市容和环境卫生管理工作中取得突出成绩的单位和个人依据有关规定给予奖励。
分项义务 · 「市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）领导本辖区市容和环境卫生工作，履行下列职责：」
-/
def check_87aa5a181f3a_5 := review .obligation 7
theorem rule_87aa5a181f3a_5 (xs : List Item) :
    check_87aa5a181f3a_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_87aa5a181f3a_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_87aa5a181f3a_5 (List.replicate 7 .yes) = .clear := by decide
example : check_87aa5a181f3a_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_87aa5a181f3a_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文
第六条　市、县（市、区）城市管理部门负责本辖区市容和环境卫生管理工作，履行下列职责：
（一）会同本级自然资源、生态环境、城乡建设、水行政等部门，编制、实施本辖区市容和环境卫生专项规划；
（二）组织制定、实施环境卫生设施建设管理计划；
（三）运用市容和环境卫生数字化管理系统，建立智慧化运行、网格化管理、常态化巡查和投诉举报、工作联动等机制；
（四）依法查处违反市容和环境卫生管理规定的行为；
（五）建立市容和环境卫生管理突发事件应急处理机制，做好应急处理工作；
（六）督促有关单位落实环卫工人劳动保障，改善环卫工人工作条件，保障环卫工人劳动安全；
（七）推广使用先进技术和设备，提高市容和环境卫生工作科学化、专业化水平。
市城市管理部门负责会同市场监督管理部门依据有关标准和规定，制定本市容貌标准和环境卫生标准，报市人民政府同意后公布实施。
分项义务 · 「市、县（市、区）城市管理部门负责本辖区市容和环境卫生管理工作，履行下列职责：」
-/
def check_87aa5a181f3a_6 := review .obligation 7
theorem rule_87aa5a181f3a_6 (xs : List Item) :
    check_87aa5a181f3a_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_87aa5a181f3a_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_87aa5a181f3a_6 (List.replicate 7 .yes) = .clear := by decide
example : check_87aa5a181f3a_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_87aa5a181f3a_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第十六条　房屋所有权人或者实际使用人、管理人禁止实施下列危害房屋安全的行为：
（一）拆改具有抗震、防火整体功能的房屋主体结构和承重结构；
（二）扩大房屋承重结构上原有的门窗尺寸；
（三）违反法律、法规等规定开挖房屋地下空间或者降低室内地坪标高；
（四）违反法律、法规等规定储存爆炸性、毒害性、放射性、腐蚀性等危险物质；
（五）法律、法规等规定禁止的其他行为。
分项禁止 · 「房屋所有权人或者实际使用人、管理人禁止实施下列危害房屋安全的行为：」
-/
def check_706422380809_16 := review .prohibition 5
theorem rule_706422380809_16 (xs : List Item) :
    check_706422380809_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_706422380809_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_706422380809_16 (List.replicate 5 .no) = .clear := by decide
example : check_706422380809_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_706422380809_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第二十三条　有下列情形之一的，房屋安全责任人应当及时委托房屋安全鉴定机构进行鉴定，确定房屋安全状况：
（一）房屋因遭受自然灾害，发生爆炸、火灾等事故或者人为损坏，出现裂缝、变形、不均匀沉降等；
（二）房屋地基及主体结构出现明显下沉、裂缝、变形、腐蚀等；
（三）拟进行结构改造，改变房屋用途可能影响房屋安全的；
（四）法律、法规等规定的其他需要鉴定的情形。
房屋达到合理使用年限仍需继续使用的，应当在合理使用期满当年进行房屋安全鉴定，并重新界定使用期。
学校、医院、体育场馆、车站、商场等大中型公共建筑投入使用后，除按照前款规定进行房屋安全鉴定外，房屋安全责任人还应当在房屋合理使用年限满三分之二的当年，委托进行房屋安全鉴定。
列举情形之一 · 「有下列情形之一的，房屋安全责任人应当及时委托房屋安全鉴定机构进行鉴定，确定房屋安全状况：」
-/
def check_706422380809_23 := review .alternative 4
theorem rule_706422380809_23 (xs : List Item) :
    check_706422380809_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_706422380809_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_706422380809_23 (List.replicate 4 .no) = .clear := by decide
example : check_706422380809_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_706422380809_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律法规规定，弘扬社会主义核心价值观，符合社会主义道德和公序良俗，体现新时代社会发展进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_c5c7a528b6c9_2 : Domain := ⟨"湖北省", "黄石市", "的文明行为促进工作", false⟩
def check_c5c7a528b6c9_2 := route domain_c5c7a528b6c9_2
theorem rule_c5c7a528b6c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5c7a528b6c9_2 p c fact other = .included ↔ territory domain_c5c7a528b6c9_2 p c ∧
    fact domain_c5c7a528b6c9_2.subject = .yes ∧ (domain_c5c7a528b6c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5c7a528b6c9_2 p c fact other
example : check_c5c7a528b6c9_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_c5c7a528b6c9_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5c7a528b6c9_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文
第二条　本市行政区域内国有土地上的既有住宅加装电梯，适用本条例。
本条例所称既有住宅，是指已建成投入使用、具有合法权属证明、未列入房屋征收范围或者计划、非单一产权的无电梯住宅。
地域和事项 · 「本市行政区域内国有土地上的既有住宅加装电梯，适用本条例。」
-/
def domain_5f2d3d3fe0f5_2 : Domain := ⟨"湖北省", "黄石市", "国有土地上的既有住宅加装电梯", false⟩
def check_5f2d3d3fe0f5_2 := route domain_5f2d3d3fe0f5_2
theorem rule_5f2d3d3fe0f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f2d3d3fe0f5_2 p c fact other = .included ↔ territory domain_5f2d3d3fe0f5_2 p c ∧
    fact domain_5f2d3d3fe0f5_2.subject = .yes ∧ (domain_5f2d3d3fe0f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f2d3d3fe0f5_2 p c fact other
example : check_5f2d3d3fe0f5_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_5f2d3d3fe0f5_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f2d3d3fe0f5_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运营维护及其监督管理等活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市自然山体、河湖、湿地、耕地、林地等生态空间，发挥建筑、道路和绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运营维护及其监督管理等活动。」
-/
def domain_1dc2b558c1ff_2 : Domain := ⟨"湖北省", "黄石市", "海绵城市的规划建设、运营维护及其监督管理等活动", false⟩
def check_1dc2b558c1ff_2 := route domain_1dc2b558c1ff_2
theorem rule_1dc2b558c1ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dc2b558c1ff_2 p c fact other = .included ↔ territory domain_1dc2b558c1ff_2 p c ∧
    fact domain_1dc2b558c1ff_2.subject = .yes ∧ (domain_1dc2b558c1ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dc2b558c1ff_2 p c fact other
example : check_1dc2b558c1ff_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_1dc2b558c1ff_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dc2b558c1ff_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电以及相关管理活动，适用本条例。
本条例所称电动自行车，是指符合国家安全技术标准，以车载蓄电池作为辅助能源，具备脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电以及相关管理活动，适用本条例。」
-/
def domain_0f57e5f208ac_2 : Domain := ⟨"湖北省", "黄石市", "电动自行车的生产、销售、登记、通行、停放、充电以及相关管理活动", false⟩
def check_0f57e5f208ac_2 := route domain_0f57e5f208ac_2
theorem rule_0f57e5f208ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f57e5f208ac_2 p c fact other = .included ↔ territory domain_0f57e5f208ac_2 p c ∧
    fact domain_0f57e5f208ac_2.subject = .yes ∧ (domain_0f57e5f208ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f57e5f208ac_2 p c fact other
example : check_0f57e5f208ac_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_0f57e5f208ac_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f57e5f208ac_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第二十四条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶、乘坐电动自行车应当佩戴安全头盔；
（二）不得曲折竞驶、逆向行驶；
（三）在非机动车道内行驶时，最高时速不得超过十五公里；
（四）遇红灯时，在非机动车道停止线或者待驶（转）区内依次等候；
（五）不得有手持物品或者浏览电子设备等影响安全驾驶的行为；
（六）不得醉酒或者服用国家管制的精神药品、麻醉药品后驾驶；
（七）不得驾驶拼装或者影响安全的改装、加装的电动自行车上道路行驶；
（八）法律、法规有关非机动车道路通行的其他规定。
分项义务 · 「驾驶电动自行车上道路行驶，应当遵守下列规定：」
-/
def check_0f57e5f208ac_24 := review .obligation 8
theorem rule_0f57e5f208ac_24 (xs : List Item) :
    check_0f57e5f208ac_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0f57e5f208ac_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0f57e5f208ac_24 (List.replicate 8 .yes) = .clear := by decide
example : check_0f57e5f208ac_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_0f57e5f208ac_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文
第二条　本条例适用于本市行政区域内的矿山生态修复及其监督管理活动。
本条例所称矿山生态修复是指对因矿产资源勘查、开采等活动造成的生态环境破坏，采取水土保持、生态复绿、复垦利用等方式进行的治理恢复。
地域和事项 · 「本条例适用于本市行政区域内的矿山生态修复及其监督管理活动。」
-/
def domain_8b5312fe23c7_2 : Domain := ⟨"湖北省", "黄石市", "的矿山生态修复及其监督管理活动", false⟩
def check_8b5312fe23c7_2 := route domain_8b5312fe23c7_2
theorem rule_8b5312fe23c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b5312fe23c7_2 p c fact other = .included ↔ territory domain_8b5312fe23c7_2 p c ∧
    fact domain_8b5312fe23c7_2.subject = .yes ∧ (domain_8b5312fe23c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b5312fe23c7_2 p c fact other
example : check_8b5312fe23c7_2 "湖北省" "黄石市" (fun _ => .yes) .no = .included := by decide
example : check_8b5312fe23c7_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b5312fe23c7_2 "湖北省" "黄石市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第十七条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建冶炼、化工、制药、电镀、电子制造、纺织等对水体污染严重的建设项目或者改建建设项目增加排污量；
（二）向水体排放、倾倒工业废渣、垃圾、粪便或者其他污染物；
（三）矿物洗选；
（四）破坏水源涵养林、护岸林、与水源保护相关的其他植被或者破坏水环境生态平衡；
（五）围栏、围网（箱）、投肥（粪、饵）、投药养殖或者养殖珍珠；
（六）清洗装贮过油类或者有毒有害污染物的车辆、容器；
（七）使用剧毒、高毒、高残留农药（含除草剂）或者滥用化肥；
（八）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法捕捞鱼类；
（九）法律法规禁止的其他行为。
运输有毒有害物质、油类、粪便的船舶和车辆不得进入饮用水水源准保护区；确需进入的，应当事先申请，经有关部门批准、登记，并设置防渗、防溢、防漏设施。
已经建成的对水体污染严重的建设项目，由市、县（市、区）人民政府依法限期拆除或者关闭。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_915e26d67ffc_17 := review .prohibition 9
theorem rule_915e26d67ffc_17 (xs : List Item) :
    check_915e26d67ffc_17 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_915e26d67ffc_17 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_915e26d67ffc_17 (List.replicate 9 .no) = .clear := by decide
example : check_915e26d67ffc_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_915e26d67ffc_17 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第十八条　在饮用水水源二级保护区内，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放、贮存、填埋工业废渣、垃圾、粪便或者其他污染物；
（四）设立装卸垃圾、粪便、油类或者有毒有害物品等的码头；
（五）取土、采砂或者矿产勘查、开采；
（六）使用农药；
（七）建设畜禽养殖场、养殖小区；
（八）建造墓地；
（九）丢弃、掩埋动物尸体；
（十）未按照规定采取保证水体免受污染的防护性措施，从事餐饮、娱乐、旅游等活动；
（十一）本条例第十七条禁止的行为和法律法规禁止的其他行为。
已经设置的排污口，建成的排放污染物的建设项目和畜禽养殖场、养殖小区，由市、县（市、区）人民政府依法限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，禁止下列行为：」
-/
def check_915e26d67ffc_18 := review .prohibition 11
theorem rule_915e26d67ffc_18 (xs : List Item) :
    check_915e26d67ffc_18 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_915e26d67ffc_18 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_915e26d67ffc_18 (List.replicate 11 .no) = .clear := by decide
example : check_915e26d67ffc_18 (List.replicate 11 .unknown) = .pending := by decide
example : check_915e26d67ffc_18 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第十九条　在饮用水水源一级保护区内，禁止下列行为：
（一）新建、改建、扩建与供水设施、保护水源无关的建设项目；
（二）设置与供水需要无关的码头，停靠与保护水源无关的船舶；
（三）设置油库；
（四）放养畜禽或者种植农作物、经济林；
（五）从事餐饮、娱乐、旅游、游泳、垂钓或者其他可能污染水体的活动；
（六）本条例第十八条禁止的行为和法律法规禁止的其他行为。
已经建成的与供水设施、保护水源无关的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，禁止下列行为：」
-/
def check_915e26d67ffc_19 := review .prohibition 6
theorem rule_915e26d67ffc_19 (xs : List Item) :
    check_915e26d67ffc_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_915e26d67ffc_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_915e26d67ffc_19 (List.replicate 6 .no) = .clear := by decide
example : check_915e26d67ffc_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_915e26d67ffc_19 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
