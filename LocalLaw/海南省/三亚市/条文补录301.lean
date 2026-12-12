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

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文
第二条　本市行政区域内中小学校、幼儿园的规划建设，适用本条例。
本条例所称中小学校、幼儿园，包括市、区人民政府和社会力量依法举办的小学、初级中学、高级中学、完全中学、九年一贯制学校、十二年一贯制学校、十五年一贯制学校、中等职业学校、特殊教育学校、专门学校和幼儿园。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划建设，适用本条例。」
-/
def domain_b5a4d57e07a4_2 : Domain := ⟨"海南省", "三亚市", "中小学校、幼儿园的规划建设", false⟩
def check_b5a4d57e07a4_2 := route domain_b5a4d57e07a4_2
theorem rule_b5a4d57e07a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5a4d57e07a4_2 p c fact other = .included ↔ territory domain_b5a4d57e07a4_2 p c ∧
    fact domain_b5a4d57e07a4_2.subject = .yes ∧ (domain_b5a4d57e07a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5a4d57e07a4_2 p c fact other
example : check_b5a4d57e07a4_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_b5a4d57e07a4_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5a4d57e07a4_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文
第二条　本市行政区域内乡村民宿产业促进和经营、管理等活动，适用本条例。
地域和事项 · 「本市行政区域内乡村民宿产业促进和经营、管理等活动，适用本条例。」
-/
def domain_c97512fdbe0e_2 : Domain := ⟨"海南省", "三亚市", "乡村民宿产业促进和经营、管理等活动", false⟩
def check_c97512fdbe0e_2 := route domain_c97512fdbe0e_2
theorem rule_c97512fdbe0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c97512fdbe0e_2 p c fact other = .included ↔ territory domain_c97512fdbe0e_2 p c ∧
    fact domain_c97512fdbe0e_2.subject = .yes ∧ (domain_c97512fdbe0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c97512fdbe0e_2 p c fact other
example : check_c97512fdbe0e_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_c97512fdbe0e_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c97512fdbe0e_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文
第二十二条　历史建筑保护责任人应当履行下列责任：
（一）按照有关消防技术标准和规范设置消防设施；
（二）保障历史建筑结构安全，发现存在安全隐患时应当及时采取安全防范措施，并向崖州区人民政府报告；
（三）依照有关法律、法规的规定以及保护规划的要求对历史建筑进行修缮；
（四）按照保护规划的要求合理使用历史建筑；
（五）法律、法规规定的其他责任。
分项义务 · 「历史建筑保护责任人应当履行下列责任：」
-/
def check_f3a2a7d50f39_22 := review .obligation 5
theorem rule_f3a2a7d50f39_22 (xs : List Item) :
    check_f3a2a7d50f39_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f3a2a7d50f39_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f3a2a7d50f39_22 (List.replicate 5 .yes) = .clear := by decide
example : check_f3a2a7d50f39_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_f3a2a7d50f39_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第二条　本办法适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本办法适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_b054d8ec9ad5_2 : Domain := ⟨"海南省", "三亚市", "扬尘污染防治及其监督管理活动", false⟩
def check_b054d8ec9ad5_2 := route domain_b054d8ec9ad5_2
theorem rule_b054d8ec9ad5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b054d8ec9ad5_2 p c fact other = .included ↔ territory domain_b054d8ec9ad5_2 p c ∧
    fact domain_b054d8ec9ad5_2.subject = .yes ∧ (domain_b054d8ec9ad5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b054d8ec9ad5_2 p c fact other
example : check_b054d8ec9ad5_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_b054d8ec9ad5_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b054d8ec9ad5_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文
第五条　在本市行政区域内居住、工作、生活、学习、旅游以及从事经营等活动的单位和个人，应当遵守下列文明行为规范：
（一）保护海洋、河流、红树林、热带雨林、湿地等自然生态系统以及珍稀濒危物种和本土特有物种；
（二）保护海洋渔业资源，严格遵守海洋伏季休渔等有关规定；
（三）注重国际交往文明礼仪，维护海南自由贸易港文明形象；
（四）礼貌友善对待游客，耐心热情回答问询，主动介绍本市风土人情和优秀文化；
（五）安全文明旅游，在规定区域和安全地带参加旅游项目，听从工作人员安排，做好各项安全措施；
（六）诚信经营，明码标价，提供真实、准确的产品信息，按照规定的质量标准提供服务，保障消费者的合法权益；
（七）爱护公共卫生，规范分类投放生活垃圾，在户外进行露营、徒步、垂钓等休闲活动时自行清理产生的垃圾；
（八）维护公共秩序，购买商品、等候服务时依次排队，观看展览、演出、赛事时遵守场馆秩序、服从现场管理；
（九）开展娱乐、健身、宣传等活动时，遵守有关活动区域、时段、音量、灯光等规定；
（十）维护道路交通秩序，安全文明出行，在规定区域内规范有序停车，乘坐公共交通工具时主动为有需要的乘客让座；
（十一）网络直播时保持良好的声屏形象，参与直播互动时理性表达、合理消费；
（十二）文明用餐，反对浪费，节俭操办婚丧喜庆事宜；
（十三）文明饲养宠物，按照有关规定采取必要的安全、卫生、免疫等措施；
（十四）法律、法规规定的其他文明行为规范。
分项义务 · 「在本市行政区域内居住、工作、生活、学习、旅游以及从事经营等活动的单位和个人，应当遵守下列文明行为规范：」
-/
def check_0dba877a5a9f_5 := review .obligation 14
theorem rule_0dba877a5a9f_5 (xs : List Item) :
    check_0dba877a5a9f_5 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_0dba877a5a9f_5 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_0dba877a5a9f_5 (List.replicate 14 .yes) = .clear := by decide
example : check_0dba877a5a9f_5 (List.replicate 14 .unknown) = .pending := by decide
example : check_0dba877a5a9f_5 (List.replicate 13 .no) = .wrongCount := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第三十四条　车辆停放者使用公共停车场、专用停车场和临时停车场的，应当遵守下列规定：
（一）按照规定支付车辆停放服务费；
（二）按照允许停放的车辆类型停放车辆；
（三）遵守停车场管理制度，接受工作人员指挥调度，按照场内交通标志、标线有序停放车辆；
（四）按照规定使用停车场设施设备；
（五）不得违规占用人行通道、消防通道或者无障碍通道；
（六）肢体残疾人驾驶或者乘坐的机动车以外的机动车不得占用无障碍停车泊位；
（七）不得停放载有易燃、易爆、毒害、腐蚀、放射性等危险物品的车辆；
（八）法律、法规规定的其他事项。
分项义务 · 「车辆停放者使用公共停车场、专用停车场和临时停车场的，应当遵守下列规定：」
-/
def check_1c2267857186_34 := review .obligation 8
theorem rule_1c2267857186_34 (xs : List Item) :
    check_1c2267857186_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1c2267857186_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1c2267857186_34 (List.replicate 8 .yes) = .clear := by decide
example : check_1c2267857186_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_1c2267857186_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第三十六条　任何单位和个人不得实施下列行为：
（一）擅自改变公共停车场的性质；
（二）擅自改变公共停车场、专用停车场的用途；
（三）擅自减少公共停车场、专用停车场现有停车泊位的数量；
（四）擅自将投入使用的公共停车场、专用停车场停止使用；
（五）擅自在城市道路范围内或者其他公共区域设置道闸、地桩、地锁、锥筒等障碍物；
（六）非法占用道路临时停车泊位，或者阻挠、妨碍道路临时停车泊位的使用；
（七）擅自设置、毁损、消除道路临时停车泊位标志、标线和公告牌；
（八）破坏道路临时停车泊位的设施设备；
（九）在道路临时停车泊位的设施设备上涂抹、刻画或者张贴、悬挂广告、招牌、标语等物品；
（十）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_1c2267857186_36 := review .prohibition 10
theorem rule_1c2267857186_36 (xs : List Item) :
    check_1c2267857186_36 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_1c2267857186_36 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_1c2267857186_36 (List.replicate 10 .no) = .clear := by decide
example : check_1c2267857186_36 (List.replicate 10 .unknown) = .pending := by decide
example : check_1c2267857186_36 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文
第二条　本市行政区域内河道的规划、整治、建设、保护、利用及其监督管理活动，适用本条例。
本条例所称河道，包括三亚河、宁远河、藤桥河等河流，大隆水库、赤田水库、水源池水库等水库，以及湖泊、人工水道、行洪区、蓄洪区、滞洪区。
入海河口自海岸线向海一侧的区域，适用海域管理相关法律、法规的规定。
河道内的航道，同时适用航道管理相关法律、法规的规定。
地域和事项 · 「本市行政区域内河道的规划、整治、建设、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_6dc159cc91c3_2 : Domain := ⟨"海南省", "三亚市", "河道的规划、整治、建设、保护、利用及其监督管理活动", false⟩
def check_6dc159cc91c3_2 := route domain_6dc159cc91c3_2
theorem rule_6dc159cc91c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6dc159cc91c3_2 p c fact other = .included ↔ territory domain_6dc159cc91c3_2 p c ∧
    fact domain_6dc159cc91c3_2.subject = .yes ∧ (domain_6dc159cc91c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6dc159cc91c3_2 p c fact other
example : check_6dc159cc91c3_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_6dc159cc91c3_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6dc159cc91c3_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文
第十四条　河道有下列情形之一的，市、区水务主管部门应当及时进行清淤疏浚：
（一）有效行洪断面或者蓄水容积明显减少；
（二）因淤积导致河道水位小于最低通航水深要求；
（三）淤积物污染严重，影响水体自净能力；
（四）其他应当进行清淤疏浚的情形。
河道清淤疏浚应当服从流域综合规划，符合国家规定的防洪、通航标准及其他有关技术要求。
河道清淤疏浚不得破坏河道生态环境，产生的淤泥应当按照规定进行稳定化、无害化和资源化处置。
列举情形之一 · 「河道有下列情形之一的，市、区水务主管部门应当及时进行清淤疏浚：」
-/
def check_6dc159cc91c3_14 := review .alternative 4
theorem rule_6dc159cc91c3_14 (xs : List Item) :
    check_6dc159cc91c3_14 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_6dc159cc91c3_14 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_6dc159cc91c3_14 (List.replicate 4 .no) = .clear := by decide
example : check_6dc159cc91c3_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_6dc159cc91c3_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文
第二十四条　本市河道管理范围内禁止下列行为：
（一）在禁止游泳区域游泳；
（二）在禁止垂钓区域垂钓，或者在限制垂钓区域违反关于垂钓时间、饵料、钓具等的规定垂钓；
（三）猎捕鸟类，捡拾鸟卵和雏鸟，损毁鸟巢，以鸣笛、追赶等方式惊吓鸟类，干扰鸟类觅食、繁殖；
（四）破坏河道护岸、沿河栏杆、栈道和园林绿化、休闲娱乐等设施；
（五）法律、法规禁止的其他行为。
市水务主管部门应当及时会同其他主管部门，梳理河道管理、防洪安全、水资源保护、水污染防治等与河道管理和保护相关的法律、法规，编制本市河道管理范围内的禁止性和限制性行为清单，向社会公布，并通过多种形式广泛宣传。
分项禁止 · 「本市河道管理范围内禁止下列行为：」
-/
def check_6dc159cc91c3_24 := review .prohibition 5
theorem rule_6dc159cc91c3_24 (xs : List Item) :
    check_6dc159cc91c3_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6dc159cc91c3_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6dc159cc91c3_24 (List.replicate 5 .no) = .clear := by decide
example : check_6dc159cc91c3_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_6dc159cc91c3_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第二条　本办法适用于本市行政区域内的爱国卫生工作。
地域和事项 · 「本办法适用于本市行政区域内的爱国卫生工作。」
-/
def domain_d457c7ee24ad_2 : Domain := ⟨"海南省", "三亚市", "的爱国卫生工作", false⟩
def check_d457c7ee24ad_2 := route domain_d457c7ee24ad_2
theorem rule_d457c7ee24ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d457c7ee24ad_2 p c fact other = .included ↔ territory domain_d457c7ee24ad_2 p c ∧
    fact domain_d457c7ee24ad_2.subject = .yes ∧ (domain_d457c7ee24ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d457c7ee24ad_2 p c fact other
example : check_d457c7ee24ad_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_d457c7ee24ad_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d457c7ee24ad_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第十一条　市、区爱卫会履行下列职责：
（一）宣传、组织贯彻有关爱国卫生工作的法律、法规和政策，依法拟定并组织实施本行政区域内有关爱国卫生工作的规划和措施；
（二）落实国家和本省爱国卫生有关标准，组织实施爱国卫生监督，开展爱国卫生检查，巩固和发展国家卫生城市创建成果；
（三）组织群众性的社会卫生监督活动，组织协调城市市容环境卫生整治和应急工作；
（四）负责普及爱国卫生知识、动员群众参与爱国卫生活动，协调全面健康教育工作；
（五）开展爱国卫生工作的交流、合作及相关科学研究；
（六）协调推进健康城市和健康村（社区）、健康单位、健康学校、健康家庭等建设，推进健康影响评估工作，并组织开展相关评价评估；
（七）组织开展病媒生物预防控制工作、公共场所控烟工作，指导监督农村改厕等工作，加大对爱国卫生工作的检查、监督和考核评比力度；
（八）对有关违反爱国卫生管理法律法规的行为进行监督管理；
（九）承办同级人民政府和上级部门交办的爱国卫生工作；
（十）与爱国卫生有关的其他工作。
分项义务 · 「市、区爱卫会履行下列职责：」
-/
def check_d457c7ee24ad_11 := review .obligation 10
theorem rule_d457c7ee24ad_11 (xs : List Item) :
    check_d457c7ee24ad_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d457c7ee24ad_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d457c7ee24ad_11 (List.replicate 10 .yes) = .clear := by decide
example : check_d457c7ee24ad_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_d457c7ee24ad_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第十八条　物业服务人作为电梯使用单位的，还应当遵守下列规定：
（一）在物业服务合同中约定电梯安全使用管理和更新、改造、修理、安全评估、检验、检测等费用筹措、使用方面的权利、义务和法律责任；
（二）在物业管理区域显著位置及时公开电梯更新、改造、修理、维护保养、动用住宅专项维修资金等相关信息，接受业主监督；
（三）电梯发生故障影响正常使用，或者经检验、检测存在事故隐患的，及时向电梯所有权人或者业主委员会报告；
（四）不得以业主未交纳物业服务费为由限制业主乘用电梯；
（五）不再作为物业管理区域电梯使用单位时，按照规定向电梯所有权人或者业主委员会移交完整的电梯安全技术档案等相关资料；未成立业主委员会或者业主委员会任期届满未完成换届选举的，向电梯所在地的区住房和城乡建设部门移交。
分项义务 · 「物业服务人作为电梯使用单位的，还应当遵守下列规定：」
-/
def check_c81e1785719e_18 := review .obligation 5
theorem rule_c81e1785719e_18 (xs : List Item) :
    check_c81e1785719e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c81e1785719e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c81e1785719e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_c81e1785719e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_c81e1785719e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第二十条　乘客应当安全、文明使用电梯，遵守电梯安全注意事项和安全警示标志的要求，服从有关人员的管理和指挥，不得有下列行为：
（一）乘用明示处于停用状态的电梯；
（二）超过电梯额定载重量使用电梯；
（三）拆除、破坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者与电梯安全相关的标志、标识；
（四）强行开启或者阻挡关闭电梯门；
（五）倚靠电梯门或者扶梯扶手，在电梯轿厢内打闹、蹦跳，在运行的自动扶梯、自动人行道上攀爬、逆行，或者在电梯出入口滞留；
（六）将电动自行车或者其蓄电池带入乘客电梯；
（七）未采取安全防护、防洒漏措施运送装修材料和家具、电器等易造成电梯损坏的物品；
（八）在电梯轿厢内吸烟或者乱涂乱画、遗撒垃圾、便溺、吐槟榔汁；
（九）携带犬只乘坐乘客电梯时，未采取收紧牵引带、戴犬嘴套、怀抱、装入犬袋或者犬笼等安全措施；
（十）非紧急状态下使用紧急停止装置；
（十一）其他影响电梯安全使用的行为。
发现乘客违反前款规定，有影响电梯安全使用行为的，其他乘客可以进行劝阻；电梯使用单位应当予以劝阻，不听劝阻的，应当报告有关部门依法处理。
分项禁止 · 「乘客应当安全、文明使用电梯，遵守电梯安全注意事项和安全警示标志的要求，服从有关人员的管理和指挥，不得有下列行为：」
-/
def check_c81e1785719e_20 := review .prohibition 11
theorem rule_c81e1785719e_20 (xs : List Item) :
    check_c81e1785719e_20 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_c81e1785719e_20 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_c81e1785719e_20 (List.replicate 11 .no) = .clear := by decide
example : check_c81e1785719e_20 (List.replicate 11 .unknown) = .pending := by decide
example : check_c81e1785719e_20 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第十九条　白鹭公园内禁止下列行为：
（一）破坏红树林；
（二）伤害、捕捉、惊扰白鹭等动物；
（三）携带易燃、易爆物品及其他危险品；
（四）从事赌博、封建迷信活动；
（五）排放污水、烟尘或者有毒有害气体；
（六）偷盗、践踏、损毁树木花草，损坏设备设施；
（七）倾倒垃圾、废渣、油类或者堆放杂物；
（八）挖坑取土或者焚烧垃圾；
（九）游泳、捕鱼、垂钓、宿营、烧烤，燃放孔明灯和烟花爆竹；
（十）擅自在自然景物、园林建筑、雕塑及各类设施上攀爬、涂写、刻划、张贴、悬挂；
（十一）散发广告，兜售物品；
（十二）随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔烟头、果皮（果核）等废弃物及其他不文明行为；
（十三）其他损害公园绿化及设施、影响园容和游览秩序的行为。
分项禁止 · 「白鹭公园内禁止下列行为：」
-/
def check_0ceddbb4cf84_19 := review .prohibition 13
theorem rule_0ceddbb4cf84_19 (xs : List Item) :
    check_0ceddbb4cf84_19 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_0ceddbb4cf84_19 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_0ceddbb4cf84_19 (List.replicate 13 .no) = .clear := by decide
example : check_0ceddbb4cf84_19 (List.replicate 13 .unknown) = .pending := by decide
example : check_0ceddbb4cf84_19 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二条　本市行政区域内餐厨垃圾的产生、收运、处置及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内餐厨垃圾的产生、收运、处置及相关监督管理活动，适用本规定。」
-/
def domain_fcd175a53953_2 : Domain := ⟨"海南省", "三亚市", "餐厨垃圾的产生、收运、处置及相关监督管理活动", false⟩
def check_fcd175a53953_2 := route domain_fcd175a53953_2
theorem rule_fcd175a53953_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcd175a53953_2 p c fact other = .included ↔ territory domain_fcd175a53953_2 p c ∧
    fact domain_fcd175a53953_2.subject = .yes ∧ (domain_fcd175a53953_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcd175a53953_2 p c fact other
example : check_fcd175a53953_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_fcd175a53953_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcd175a53953_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第十三条　餐厨垃圾产生者应当遵守下列规定：
（一）按照规定单独投放、分类存放、密闭存储餐厨垃圾，不得混入其他生活垃圾；
（二）使用符合标准的餐厨垃圾专用收集容器；
（三）按照有关规定安装油水分离设施；
（四）保持收集容器、设施完好、封闭、整洁；
（五）每日按时在指定的接收点分类交付餐厨垃圾；
（六）将餐厨垃圾交付给依照本规定取得餐厨垃圾收运特许经营权的企业收运，不得交付给其他企业或者个人收运。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_fcd175a53953_13 := review .obligation 6
theorem rule_fcd175a53953_13 (xs : List Item) :
    check_fcd175a53953_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fcd175a53953_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fcd175a53953_13 (List.replicate 6 .yes) = .clear := by decide
example : check_fcd175a53953_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_fcd175a53953_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第十四条　餐厨垃圾收运服务企业应当遵守下列规定：
（一）严格执行相关技术规范，每日按时在指定的接收点分类收运餐厨垃圾，实现应收尽收、日产日清；
（二）保持餐厨垃圾收运车辆密闭、完好、整洁；
（三）将收运的餐厨垃圾交付给依照本规定取得餐厨垃圾处置特许经营权并取得餐厨垃圾处置服务行政许可的企业进行无害化处理。
分项义务 · 「餐厨垃圾收运服务企业应当遵守下列规定：」
-/
def check_fcd175a53953_14 := review .obligation 3
theorem rule_fcd175a53953_14 (xs : List Item) :
    check_fcd175a53953_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fcd175a53953_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fcd175a53953_14 (List.replicate 3 .yes) = .clear := by decide
example : check_fcd175a53953_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_fcd175a53953_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第十五条　餐厨垃圾处置服务企业应当遵守下列规定：
（一）按照规定的分类标准接收、处置餐厨垃圾；
（二）按照规定对餐厨垃圾进行无害化处理；
（三）按照规定处理餐厨垃圾处置过程中产生的废液、废气、废渣等，防止二次污染；
（四）定期对处置设施的性能进行检测、评价，并向环境卫生主管部门报告检测、评价结果；
（五）按照国家有关规定安装使用监测设备，并与生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开。
分项义务 · 「餐厨垃圾处置服务企业应当遵守下列规定：」
-/
def check_fcd175a53953_15 := review .obligation 5
theorem rule_fcd175a53953_15 (xs : List Item) :
    check_fcd175a53953_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fcd175a53953_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fcd175a53953_15 (List.replicate 5 .yes) = .clear := by decide
example : check_fcd175a53953_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_fcd175a53953_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二条　本办法适用于本市行政区域内餐饮业油烟污染防治及其监督管理活动。
地域和事项 · 「本办法适用于本市行政区域内餐饮业油烟污染防治及其监督管理活动。」
-/
def domain_314e030b4cd6_2 : Domain := ⟨"海南省", "三亚市", "餐饮业油烟污染防治及其监督管理活动", false⟩
def check_314e030b4cd6_2 := route domain_314e030b4cd6_2
theorem rule_314e030b4cd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_314e030b4cd6_2 p c fact other = .included ↔ territory domain_314e030b4cd6_2 p c ∧
    fact domain_314e030b4cd6_2.subject = .yes ∧ (domain_314e030b4cd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_314e030b4cd6_2 p c fact other
example : check_314e030b4cd6_2 "海南省" "三亚市" (fun _ => .yes) .no = .included := by decide
example : check_314e030b4cd6_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_314e030b4cd6_2 "海南省" "三亚市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
