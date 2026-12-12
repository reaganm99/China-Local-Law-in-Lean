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

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第二条　地方立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以高质量立法推动高质量发展；
（二）坚持符合宪法的规定、原则和精神，遵循法定权限和程序，维护社会主义法制的统一、尊严、权威；
（三）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）坚持倡导和弘扬社会主义核心价值观，推动社会主义精神文明建设；
（五）坚持问题导向，突出地方特色，增强法规的针对性和可操作性。
分项义务 · 「地方立法应当遵循下列原则：」
-/
def check_3b295c1678ae_2 := review .obligation 5
theorem rule_3b295c1678ae_2 (xs : List Item) :
    check_3b295c1678ae_2 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b295c1678ae_2 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b295c1678ae_2 (List.replicate 5 .yes) = .clear := by decide
example : check_3b295c1678ae_2 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b295c1678ae_2 (List.replicate 4 .no) = .wrongCount := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_73e2ce57868f_2 : Domain := ⟨"甘肃省", "平凉市", "扬尘污染防治及其监督管理活动", false⟩
def check_73e2ce57868f_2 := route domain_73e2ce57868f_2
theorem rule_73e2ce57868f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73e2ce57868f_2 p c fact other = .included ↔ territory domain_73e2ce57868f_2 p c ∧
    fact domain_73e2ce57868f_2.subject = .yes ∧ (domain_73e2ce57868f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73e2ce57868f_2 p c fact other
example : check_73e2ce57868f_2 "甘肃省" "平凉市" (fun _ => .yes) .no = .included := by decide
example : check_73e2ce57868f_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73e2ce57868f_2 "甘肃省" "平凉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第二十三条　城市道路清扫保洁作业应当符合下列要求：
（一）气温高于零摄氏度的非雨雪天气，主要道路增加洒水、喷雾次数；
（二）城市主干道路、高架道路应当实行机械化吸尘式湿法清扫，其它道路逐步推广机械化吸尘式湿法清扫；
（三）采用人工方式清扫的，应当采取有效降尘措施，低尘作业。
广场、公园、停车场、车站、市场等露天公共场所，经营管理单位应当参照前款规定进行清扫保洁，减少扬尘污染。
分项义务 · 「城市道路清扫保洁作业应当符合下列要求：」
-/
def check_73e2ce57868f_23 := review .obligation 3
theorem rule_73e2ce57868f_23 (xs : List Item) :
    check_73e2ce57868f_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_73e2ce57868f_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_73e2ce57868f_23 (List.replicate 3 .yes) = .clear := by decide
example : check_73e2ce57868f_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_73e2ce57868f_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文
第二条　本条例适用于本市行政区域内文明行为的促进及相关工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为的促进及相关工作。」
-/
def domain_b9227ab85a19_2 : Domain := ⟨"甘肃省", "平凉市", "文明行为的促进及相关工作", false⟩
def check_b9227ab85a19_2 := route domain_b9227ab85a19_2
theorem rule_b9227ab85a19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9227ab85a19_2 p c fact other = .included ↔ territory domain_b9227ab85a19_2 p c ∧
    fact domain_b9227ab85a19_2.subject = .yes ∧ (domain_b9227ab85a19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9227ab85a19_2 p c fact other
example : check_b9227ab85a19_2 "甘肃省" "平凉市" (fun _ => .yes) .no = .included := by decide
example : check_b9227ab85a19_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9227ab85a19_2 "甘肃省" "平凉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文
第二十四条　停车设施经营者应当遵守下列规定：
（一）在停车设施出入口显著位置设置标牌和车辆进出引导标志，明示经营者信息、收费标准、服务项目及监督电话等内容；
（二）规范施划标识标线，引导机动车按照指示方向规范停车，劝阻和制止非机动车占用机动车停车设施；
（三）具备条件的停车设施，安装公共安全视频监控设备，按照标准配建智能化停车设施及设备，并接入智慧停车信息系统，履行数据安全主体责任，确保数据安全；
（四）依法设置并标明无障碍停车设施；
（五）停车设施的管理及收费人员需经岗前培训，佩戴工作牌、仪容整洁、文明服务、按照规定收费并提供合法票据；
（六）制定并落实安全防范、消防安全管理、应急处置、车辆停放和设施维护保养制度，定期检查、维护停车设施，维护场内车辆停放秩序、行驶秩序和保障停车区域内干净整洁；
（七）配合有关部门定期清理长期占用车位且未支付停车服务费的车辆；
（八）法律、法规及其他规定。
分项义务 · 「停车设施经营者应当遵守下列规定：」
-/
def check_32af51031136_24 := review .obligation 8
theorem rule_32af51031136_24 (xs : List Item) :
    check_32af51031136_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_32af51031136_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_32af51031136_24 (List.replicate 8 .yes) = .clear := by decide
example : check_32af51031136_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_32af51031136_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文
第二十八条　有下列情形之一的，应当免收机动车停放服务费：
（一）停车不足半小时的；
（二）道路停车泊位每日二十时至次日八时；
（三）执行任务的军车、警车、消防车、救护车、抢险救援车、环卫车、市政设施维护维修车以及残疾人专用车辆；
（四）新能源汽车在充电时间内已收取充电服务费的；
（五）法律、法规规定的其他情形。
鼓励对法定节假日和旅游旺季的停车服务收费实行优惠。
列举情形之一 · 「有下列情形之一的，应当免收机动车停放服务费：」
-/
def check_32af51031136_28 := review .alternative 5
theorem rule_32af51031136_28 (xs : List Item) :
    check_32af51031136_28 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_32af51031136_28 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_32af51031136_28 (List.replicate 5 .no) = .clear := by decide
example : check_32af51031136_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_32af51031136_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_a9ee6ca36ba4_2 : Domain := ⟨"甘肃省", "平凉市", "的住宅物业管理及其监督管理活动", false⟩
def check_a9ee6ca36ba4_2 := route domain_a9ee6ca36ba4_2
theorem rule_a9ee6ca36ba4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9ee6ca36ba4_2 p c fact other = .included ↔ territory domain_a9ee6ca36ba4_2 p c ∧
    fact domain_a9ee6ca36ba4_2.subject = .yes ∧ (domain_a9ee6ca36ba4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9ee6ca36ba4_2 p c fact other
example : check_a9ee6ca36ba4_2 "甘肃省" "平凉市" (fun _ => .yes) .no = .included := by decide
example : check_a9ee6ca36ba4_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9ee6ca36ba4_2 "甘肃省" "平凉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第十六条　有下列情形之一的，由街道办事处（城市社区管理委员会）或者乡（镇）人民政府负责组建物业管理委员会，代行业主大会和业主委员会职责，组织业主共同决定物业服务管理事项：
（一）不具备成立业主大会条件，未实行业主自主管理或委托物业服务企业管理的；
（二）具备成立业主大会条件，但因各种原因未成立的；
（三）业主大会成立后，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，经物业所在地街道办事处（城市社区管理委员会）或者乡（镇）人民政府组织、指导后仍不能选举产生业主委员会的。
物业管理委员会由物业所在地街道办事处（城市社区管理委员会）或者乡（镇）人民政府组织成立，委员可以由街道办事处（城市社区管理委员会）或者乡（镇）人民政府、辖区派出所、居（村）民委员会、建设单位、业主代表等组成。
列举情形之一 · 「有下列情形之一的，由街道办事处（城市社区管理委员会）或者乡（镇）人民政府负责组建物业管理委员会，代行业主大会和业主委员会职责，组织业主共同决定物业服务管理事项：」
-/
def check_a9ee6ca36ba4_16 := review .alternative 4
theorem rule_a9ee6ca36ba4_16 (xs : List Item) :
    check_a9ee6ca36ba4_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a9ee6ca36ba4_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a9ee6ca36ba4_16 (List.replicate 4 .no) = .clear := by decide
example : check_a9ee6ca36ba4_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_a9ee6ca36ba4_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第二十一条　物业服务人应当履行下列义务：
（一）物业共有部位，消防、安防、人民防空工程设施等共用设施设备的管理和维护；
（二）公共绿化的养护、公共区域环境卫生的保洁以及垃圾分类管理；
（三）公共区域内秩序维护、安全隐患的排查整治，实行二十四小时值勤制，及时处理物业服务中的突发事件；
（四）车辆行驶和停放秩序的服务、管理；
（五）公开住宅专项维修资金、业主共有收益使用等情况；
（六）处理业主投诉，对物业使用中禁止行为的告知、劝阻、制止和报告；
（七）建立健全物业管理档案，建立物业服务信息平台，为业主、物业使用人提供免费查询服务；
（八）为业主接收邮件、快递等提供便利；
（九）协助居（村）民委员会开展相关工作；
（十）物业服务合同约定的以及法律、法规规定的其他事项。
分项义务 · 「物业服务人应当履行下列义务：」
-/
def check_a9ee6ca36ba4_21 := review .obligation 10
theorem rule_a9ee6ca36ba4_21 (xs : List Item) :
    check_a9ee6ca36ba4_21 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a9ee6ca36ba4_21 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a9ee6ca36ba4_21 (List.replicate 10 .yes) = .clear := by decide
example : check_a9ee6ca36ba4_21 (List.replicate 10 .unknown) = .pending := by decide
example : check_a9ee6ca36ba4_21 (List.replicate 9 .no) = .wrongCount := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第二十九条　物业管理区域内禁止下列行为：
（一）损坏房屋承重结构、主体结构，破坏房屋外貌，擅自改变房屋用途；
（二）侵占或者损坏物业共有部位、共有设施设备；
（三）擅自挖掘、占用物业管理区域内道路、场地和地上地下空间，损害业主共同利益；
（四）损害、占用、堵塞、封闭供热或燃气及其他管道设施，影响公共安全；
（五）违法搭建、改建建筑物、构筑物；
（六）擅自利用物业共有部位、共有设施设备进行经营；
（七）从建筑物中抛掷物品；
（八）随意倾倒垃圾、污水，在楼道、楼梯间堆放杂物；
（九）在非划定区域内停放电动车，擅自架设或者私自拉设电线、电缆为电动车充电；
（十）违反规定饲养犬只等动物且影响环境卫生和业主正常生活；
（十一）违反安全管理规定存放易燃、易爆、剧毒、腐蚀性、放射性等危险物品；
（十二）排放超过规定标准的噪声、烟尘和有毒、有害等污染环境的物质；
（十三）损坏消防设施，占用、堵塞、封闭消防通道、消防登高面等消防场地；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_a9ee6ca36ba4_29 := review .prohibition 14
theorem rule_a9ee6ca36ba4_29 (xs : List Item) :
    check_a9ee6ca36ba4_29 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_a9ee6ca36ba4_29 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_a9ee6ca36ba4_29 (List.replicate 14 .no) = .clear := by decide
example : check_a9ee6ca36ba4_29 (List.replicate 14 .unknown) = .pending := by decide
example : check_a9ee6ca36ba4_29 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第二条　本条例适用于本市行政区域内在用、备用和规划的集中式饮用水水源地的设置、环境保护和监督管理。
地域和事项 · 「本条例适用于本市行政区域内在用、备用和规划的集中式饮用水水源地的设置、环境保护和监督管理。」
-/
def domain_a55d12502045_2 : Domain := ⟨"甘肃省", "平凉市", "在用、备用和规划的集中式饮用水水源地的设置、环境保护和监督管理", false⟩
def check_a55d12502045_2 := route domain_a55d12502045_2
theorem rule_a55d12502045_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a55d12502045_2 p c fact other = .included ↔ territory domain_a55d12502045_2 p c ∧
    fact domain_a55d12502045_2.subject = .yes ∧ (domain_a55d12502045_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a55d12502045_2 p c fact other
example : check_a55d12502045_2 "甘肃省" "平凉市" (fun _ => .yes) .no = .included := by decide
example : check_a55d12502045_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a55d12502045_2 "甘肃省" "平凉市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
