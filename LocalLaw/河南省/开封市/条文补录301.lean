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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第十五条　开封古城建筑风貌应当符合下列要求：
（一）建筑以小体量为主，空间布局以分散为主；
（二）建筑色彩以冷灰色系为主，红色、褐色为辅；
（三）建筑风格以宋式建筑为主，体现宋式建筑精致开放、清雅秀逸的建筑特色。
分项义务 · 「开封古城建筑风貌应当符合下列要求：」
-/
def check_fdace2a45291_15 := review .obligation 3
theorem rule_fdace2a45291_15 (xs : List Item) :
    check_fdace2a45291_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fdace2a45291_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fdace2a45291_15 (List.replicate 3 .yes) = .clear := by decide
example : check_fdace2a45291_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_fdace2a45291_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第六条　市、区人民政府有关部门依据事权分工履行下列职责：
（一）公安机关负责停车管理的统筹、协调、监督、指导，具体工作由公安机关交通管理部门负责；
（二）自然资源和规划部门负责公共停车场、专用停车场的规划管理以及用地保障、不动产登记等工作；
（三）住房城乡建设部门负责停车场建设管理、公共停车场建设计划制定和居住区停车物业服务的监督管理等工作；
（四）城市管理部门负责公共场所非机动车停放秩序的管理工作；
（五）发展改革部门负责制定或者调整政府定价、政府指导价的停车收费标准等工作；
（六）市场监管部门负责停车收费价格行为的监督管理等工作。
财政、交通运输、文化广电和旅游、工业和信息化、生态环境、应急管理、人防、卫生健康、教育体育等部门及消防救援机构在各自职责范围内做好停车管理相关工作。
分项义务 · 「市、区人民政府有关部门依据事权分工履行下列职责：」
-/
def check_222aa06450e5_6 := review .obligation 6
theorem rule_222aa06450e5_6 (xs : List Item) :
    check_222aa06450e5_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_222aa06450e5_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_222aa06450e5_6 (List.replicate 6 .yes) = .clear := by decide
example : check_222aa06450e5_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_222aa06450e5_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第三十三条　经营性公共停车场的经营管理者应当遵守下列规定：
（一）制定管理制度和突发事件应急预案，做好停车场安全防范工作；
（二）在显著位置设置统一的停车场标志和信息公示牌，公示停车场名称、备案证明、泊位数量、服务时段和监督电话等事项，以及公示收费依据、收费标准、计费方式、免费时间等信息；
（三）实行智能化停车管理，动态显示泊位状况，提供电子计费、在线支付等智能化服务，并接驳机动车停车管理服务平台，实时上传停车泊位使用等信息；
（四）按照规定标准收取停车费并提供合法票据；
（五）确保停车标志、标线清晰完整，智能化管理、照明、排水、通风、消防、电动汽车充电等设施正常运行；
（六）采取措施控制停车噪声、扬尘对附近居民的影响；
（七）服务、管理人员经过岗前培训，统一标识、仪容整洁、文明服务；
（八）维护停车场内环境卫生、车辆停放和通行秩序，协助疏导停车场出入口的交通；
（九）法律、法规的其他规定。
投入使用的公共停车场不得擅自停止使用或者改作他用。确有特殊原因需要停止经营的，经营管理者应当报告公安机关，并在停止经营前三十日内向社会公告。
分项义务 · 「经营性公共停车场的经营管理者应当遵守下列规定：」
-/
def check_222aa06450e5_33 := review .obligation 9
theorem rule_222aa06450e5_33 (xs : List Item) :
    check_222aa06450e5_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_222aa06450e5_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_222aa06450e5_33 (List.replicate 9 .yes) = .clear := by decide
example : check_222aa06450e5_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_222aa06450e5_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第三十五条　任何单位和个人不得实施下列行为：
（一）擅自设置、撤除道路停车泊位，或者涂抹道路停车泊位标志、标线；
（二）擅自采取接坡、地桩、地锁、喷涂等方式圈占道路停车泊位；
（三）擅自占用道路或者利用其他公共场地收取机动车停车费；
（四）占用道路停车泊位从事机动车保洁、装饰、维修和从事商品宣传促销、摆摊兜售等经营活动；
（五）将废弃的机动车在道路、广场等公共区域或者公共停车场内停放；
（六）其他阻碍、影响道路停车泊位使用的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_222aa06450e5_35 := review .prohibition 6
theorem rule_222aa06450e5_35 (xs : List Item) :
    check_222aa06450e5_35 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_222aa06450e5_35 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_222aa06450e5_35 (List.replicate 6 .no) = .clear := by decide
example : check_222aa06450e5_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_222aa06450e5_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第二十三条　设置夜景灯饰应当符合下列规定：
（一）设施美观、整洁，不影响白昼的景观效果；
（二）设施安全、环保、节能；
（三）局部景观灯饰效果与周围环境协调；
（四）不影响道路交通安全和市民正常生活。
分项义务 · 「设置夜景灯饰应当符合下列规定：」
-/
def check_9c5f62fb3172_23 := review .obligation 4
theorem rule_9c5f62fb3172_23 (xs : List Item) :
    check_9c5f62fb3172_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9c5f62fb3172_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9c5f62fb3172_23 (List.replicate 4 .yes) = .clear := by decide
example : check_9c5f62fb3172_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c5f62fb3172_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第二十五条　市区水系应当体现北方水城风貌，实施生态用水补给工程，实现河湖沟渠贯通，改善城市生态。
城市水域的容貌应当符合下列要求：
（一）水面无漂浮垃圾、杂物，保持水域清洁；
（二）坡岸、护栏、涵闸、泵站、亲水平台、码头等设施外观与周围环境协调，无违规悬挂物品，无存积污物、垃圾；
（三）各类船舶保持外观容貌整洁。
分项义务 · 「城市水域的容貌应当符合下列要求：」
-/
def check_9c5f62fb3172_25 := review .obligation 3
theorem rule_9c5f62fb3172_25 (xs : List Item) :
    check_9c5f62fb3172_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9c5f62fb3172_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9c5f62fb3172_25 (List.replicate 3 .yes) = .clear := by decide
example : check_9c5f62fb3172_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_9c5f62fb3172_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第二十二条　在城市饮用水水源二级保护区内，除本条例第二十一条规定的禁止行为以外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）建设畜禽养殖场；
（三）设置装卸垃圾、危险化学品、煤炭、矿砂、水泥、粪污、油渍和有毒物品的码头；
（四）经营有污染物排放的餐饮、住宿和娱乐场所；
（五）使用农药和对人体有害的鱼药；
（六）法律、法规规定的其他污染水体的行为。
已建成的排放污染物的建设项目，由区人民政府责令拆除或者关闭。
分项禁止 · 「在城市饮用水水源二级保护区内，除本条例第二十一条规定的禁止行为以外，还禁止下列行为：」
-/
def check_bf13622f74fc_22 := review .prohibition 6
theorem rule_bf13622f74fc_22 (xs : List Item) :
    check_bf13622f74fc_22 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_bf13622f74fc_22 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_bf13622f74fc_22 (List.replicate 6 .no) = .clear := by decide
example : check_bf13622f74fc_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf13622f74fc_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第二十三条　在城市饮用水水源一级保护区内，除本条例第二十一条、第二十二条规定的禁止行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、畜禽养殖、开挖池塘、餐饮经营、旅游、游泳、垂钓、捕捞、野炊、水上训练等可能污染水体的活动；
（三）清洗车辆、农机农具，在水体清洗衣物和其他物品；
（四）排放污水、废液，倾倒、堆放、填埋建筑垃圾、生活垃圾、粪污等废弃物；
（五）丢弃、掩埋动物尸体；
（六）修建厕所、粪坑；
（七）截流取水；
（八）使用爆炸性、毒害性物质捕杀水生动物。
已建成的与供水设施和保护水源无关的建设项目，由区人民政府责令拆除或者关闭。
分项禁止 · 「在城市饮用水水源一级保护区内，除本条例第二十一条、第二十二条规定的禁止行为以外，还禁止下列行为：」
-/
def check_bf13622f74fc_23 := review .prohibition 8
theorem rule_bf13622f74fc_23 (xs : List Item) :
    check_bf13622f74fc_23 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_bf13622f74fc_23 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_bf13622f74fc_23 (List.replicate 8 .no) = .clear := by decide
example : check_bf13622f74fc_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_bf13622f74fc_23 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文
第二条　本市行政区域内的居家社区养老服务及其发展促进、监督管理等活动，适用本条例。
本条例所称居家社区养老服务，是指以家庭为基础，以社区（村）为依托，由政府提供的基本公共服务、企业事业单位和社会组织提供的专业化服务、基层群众性自治组织和志愿者提供的公益服务组成，满足老年人需求的养老服务。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内的居家社区养老服务及其发展促进、监督管理等活动，适用本条例。」
-/
def domain_31f37b2dcf2a_2 : Domain := ⟨"河南省", "开封市", "的居家社区养老服务及其发展促进、监督管理等活动", false⟩
def check_31f37b2dcf2a_2 := route domain_31f37b2dcf2a_2
theorem rule_31f37b2dcf2a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31f37b2dcf2a_2 p c fact other = .included ↔ territory domain_31f37b2dcf2a_2 p c ∧
    fact domain_31f37b2dcf2a_2.subject = .yes ∧ (domain_31f37b2dcf2a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31f37b2dcf2a_2 p c fact other
example : check_31f37b2dcf2a_2 "河南省" "开封市" (fun _ => .yes) .no = .included := by decide
example : check_31f37b2dcf2a_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31f37b2dcf2a_2 "河南省" "开封市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文
第十五条　居家社区养老服务机构应当遵守下列规定：
（一）依法办理登记手续，建立健全管理制度，配备与服务规模相适应的场所、设施设备和工作人员；
（二）依法履行安全生产主体责任，建立健全消防、防汛、食品药品、卫生消毒、传染病防治、安全值守、设施设备等安全管理制度，制定突发事件应急预案，定期组织开展应急演练，开展经常性安全检查，及时消除安全隐患；
（三）定期开展养老服务从业人员职业道德、职业技能和安全培训；
（四）与接受服务的老年人或者其代理人依法订立服务协议，明确服务内容、权利和义务、违约责任等事项，建立服务档案；
（五）在服务场所显著位置公示服务项目、服务内容、收费标准、投诉渠道等，规范开展服务，接受社会监督；
（六）法律、法规的其他规定。
分项义务 · 「居家社区养老服务机构应当遵守下列规定：」
-/
def check_31f37b2dcf2a_15 := review .obligation 6
theorem rule_31f37b2dcf2a_15 (xs : List Item) :
    check_31f37b2dcf2a_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_31f37b2dcf2a_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_31f37b2dcf2a_15 (List.replicate 6 .yes) = .clear := by decide
example : check_31f37b2dcf2a_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_31f37b2dcf2a_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第十一条　建设单位应当遵守下列规定：
（一）制定扬尘污染的评估和防治措施，并列入建设项目生态环境影响报告书、生态环境影响报告表；
（二）将扬尘污染防治费用列入工程造价，作为不可竞争费用纳入工程建设成本，并按照合同约定将扬尘污染防治费用及时足额支付给施工单位；
（三）将扬尘污染防治责任明确纳入建设项目招标文件和施工、运输、监理等合同。
分项义务 · 「建设单位应当遵守下列规定：」
-/
def check_c89daa6b24a1_11 := review .obligation 3
theorem rule_c89daa6b24a1_11 (xs : List Item) :
    check_c89daa6b24a1_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c89daa6b24a1_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c89daa6b24a1_11 (List.replicate 3 .yes) = .clear := by decide
example : check_c89daa6b24a1_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_c89daa6b24a1_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第二十五条　在河湖管理范围内，禁止下列行为：
（一）建设妨碍行洪、排涝、过水的建筑物、构筑物；
（二）修建围堤、阻水渠道、阻水道路；
（三）种植高秆农作物、芦苇、荻柴、杞柳和树木（堤防防护林除外）；
（四）设置拦河渔具；
（五）侵占或者破坏堤防、护岸、闸坝等水工程建筑物和防汛工程、水文监测、河岸地质监测、通信等设施；
（六）弃置、倾倒或者填埋矿渣、石渣、煤灰、建筑垃圾、生活垃圾、秸秆等固体废弃物；
（七）非管理人员开启、关闭河湖工程设备与设施；
（八）其他危害河湖保护管理的行为。
分项禁止 · 「在河湖管理范围内，禁止下列行为：」
-/
def check_f8defeea56dd_25 := review .prohibition 8
theorem rule_f8defeea56dd_25 (xs : List Item) :
    check_f8defeea56dd_25 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_f8defeea56dd_25 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_f8defeea56dd_25 (List.replicate 8 .no) = .clear := by decide
example : check_f8defeea56dd_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_f8defeea56dd_25 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文
第二条　本市行政区域内海绵城市的规划建设、运营维护和监督管理等活动，适用本条例。
本条例所称海绵城市是指通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效调控雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运营维护和监督管理等活动，适用本条例。」
-/
def domain_572b128e372c_2 : Domain := ⟨"河南省", "开封市", "海绵城市的规划建设、运营维护和监督管理等活动", false⟩
def check_572b128e372c_2 := route domain_572b128e372c_2
theorem rule_572b128e372c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_572b128e372c_2 p c fact other = .included ↔ territory domain_572b128e372c_2 p c ∧
    fact domain_572b128e372c_2.subject = .yes ∧ (domain_572b128e372c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_572b128e372c_2 p c fact other
example : check_572b128e372c_2 "河南省" "开封市" (fun _ => .yes) .no = .included := by decide
example : check_572b128e372c_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_572b128e372c_2 "河南省" "开封市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文
第十九条　编制贾鲁河综合规划应当遵循下列要求：
（一）符合本市国民经济和社会发展规划、国土空间规划；
（二）结合贾鲁河水资源条件及其生态环境承载能力，正确处理生态环境保护、经济社会发展、开发利用之间的关系，制定贾鲁河水体、土壤等生态环境指标；
（三）科学处理业态发展布局、开发建设项目等与贾鲁河整体风貌之间的关系；
（四）注重历史文化保护与传承。
分项义务 · 「编制贾鲁河综合规划应当遵循下列要求：」
-/
def check_f66a9407ccef_19 := review .obligation 4
theorem rule_f66a9407ccef_19 (xs : List Item) :
    check_f66a9407ccef_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f66a9407ccef_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f66a9407ccef_19 (List.replicate 4 .yes) = .clear := by decide
example : check_f66a9407ccef_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_f66a9407ccef_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文
第二十七条　在贾鲁河河道管理范围内，除其他法律、法规规定的禁止行为以外，还禁止下列行为：
（一）在禁止区域野炊、露营；
（二）清洗车辆；
（三）捕捞野生水生动物，擅自引进、释放或者丢弃外来物种；
（四）建设光伏发电项目、风力发电项目；
（五）其他影响河势稳定、干扰水文与水质监测、危害河岸堤防安全、妨碍河道行洪的活动。
前款第一项规定的禁止区域由尉氏县、祥符区人民政府水行政主管部门划定，并向社会公布。
分项禁止 · 「在贾鲁河河道管理范围内，除其他法律、法规规定的禁止行为以外，还禁止下列行为：」
-/
def check_f66a9407ccef_27 := review .prohibition 5
theorem rule_f66a9407ccef_27 (xs : List Item) :
    check_f66a9407ccef_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_f66a9407ccef_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_f66a9407ccef_27 (List.replicate 5 .no) = .clear := by decide
example : check_f66a9407ccef_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_f66a9407ccef_27 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
