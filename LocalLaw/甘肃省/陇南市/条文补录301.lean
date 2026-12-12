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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_344d81a25f43_3 := review .obligation 7
theorem rule_344d81a25f43_3 (xs : List Item) :
    check_344d81a25f43_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_344d81a25f43_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_344d81a25f43_3 (List.replicate 7 .yes) = .clear := by decide
example : check_344d81a25f43_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_344d81a25f43_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第二十条　个人养犬应当具有完全民事行为能力。个人申请办理养犬登记应当提供下列材料：
（一）养犬人的身份证明、住所证明；
（二）犬只免疫证和电子标识植入证明；
（三）所在社区出具的养犬人告知证明。
分项义务 · 「个人申请办理养犬登记应当提供下列材料：」
-/
def check_e400bf82e349_20 := review .obligation 3
theorem rule_e400bf82e349_20 (xs : List Item) :
    check_e400bf82e349_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e400bf82e349_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e400bf82e349_20 (List.replicate 3 .yes) = .clear := by decide
example : check_e400bf82e349_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_e400bf82e349_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第二十一条　单位申请养犬登记应当提供下列材料：
（一）单位主体资格证明，法定代表人或者负责人的身份证明；
（二）看管犬只专门人员的身份证明；
（三）安全牢固的圈养设施证明、养犬安全管理制度、醒目警示标志证明；
（四）犬只免疫证和电子标识植入证明；
（五）所在社区出具的养犬人告知证明。
分项义务 · 「单位申请养犬登记应当提供下列材料：」
-/
def check_e400bf82e349_21 := review .obligation 5
theorem rule_e400bf82e349_21 (xs : List Item) :
    check_e400bf82e349_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e400bf82e349_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e400bf82e349_21 (List.replicate 5 .yes) = .clear := by decide
example : check_e400bf82e349_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_e400bf82e349_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第二十七条　养犬人应当遵守下列规定：
（一）不得在集体宿舍饲养犬只；
（二）不得因犬吠影响他人正常生活；
（三）不得驱使、放纵犬只恐吓、伤害他人；
（四）不得遗弃、虐待或者擅自处死犬只；
（五）不得擅自掩埋或者随意抛弃犬只尸体；
（六）除因免疫、诊疗等原因之外，不得携带禁养犬进入严格管理区；
（七）不得占用楼道、楼顶、绿地等公共区域养犬。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_e400bf82e349_27 := review .obligation 7
theorem rule_e400bf82e349_27 (xs : List Item) :
    check_e400bf82e349_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e400bf82e349_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e400bf82e349_27 (List.replicate 7 .yes) = .clear := by decide
example : check_e400bf82e349_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_e400bf82e349_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第二条　本市行政区域内的城乡环境卫生综合治理及其相关活动，适用本条例。
本条例所称城乡环境卫生综合治理，是指对城乡的环境卫生、容貌秩序、设施建设、公共服务和绿化生态等进行规范和综合治理的活动。
地域和事项 · 「本市行政区域内的城乡环境卫生综合治理及其相关活动，适用本条例。」
-/
def domain_f6fb202c9c35_2 : Domain := ⟨"甘肃省", "陇南市", "的城乡环境卫生综合治理及其相关活动", false⟩
def check_f6fb202c9c35_2 := route domain_f6fb202c9c35_2
theorem rule_f6fb202c9c35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6fb202c9c35_2 p c fact other = .included ↔ territory domain_f6fb202c9c35_2 p c ∧
    fact domain_f6fb202c9c35_2.subject = .yes ∧ (domain_f6fb202c9c35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6fb202c9c35_2 p c fact other
example : check_f6fb202c9c35_2 "甘肃省" "陇南市" (fun _ => .yes) .no = .included := by decide
example : check_f6fb202c9c35_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6fb202c9c35_2 "甘肃省" "陇南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第二十五条　旅游景区环境卫生治理应当符合下列要求：
（一）环境整洁，无垃圾和其他废弃物；
（二）供游人游览休憩的设施设备完好、整洁，建筑物墙壁无乱刻乱画；
（三）河、湖等水域无倾倒的废弃物和超标排放的污水，保持水面清洁；
（四）垃圾箱等设置规范，标识明显，清理及时；
（五）公共厕所（含残疾人蹲位）布局合理，标识标准规范；
（六）法律法规规定的其他环境卫生要求。
分项义务 · 「旅游景区环境卫生治理应当符合下列要求：」
-/
def check_f6fb202c9c35_25 := review .obligation 6
theorem rule_f6fb202c9c35_25 (xs : List Item) :
    check_f6fb202c9c35_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f6fb202c9c35_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f6fb202c9c35_25 (List.replicate 6 .yes) = .clear := by decide
example : check_f6fb202c9c35_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_f6fb202c9c35_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第二十八条　停车场经营者应当自觉接受相关部门的监督管理，并履行下列职责：
（一）在停车场附近道路和停车场出入口显著位置设立醒目的停车引导和停车场标识、标志；
（二）在停车场出入口显著位置公示经营者的名称、管理制度、服务项目、使用时间、泊位动态、收费依据和标准、停车人义务、监督举报电话等；
（三）在停车场内按照规定设置明显的出入口标志、行驶导向标志、停车泊位线、通（坡）道防滑线和弯道安全照视镜，保持停车设施及其交通安全标志、标线正常使用和运转；
（四）落实车辆停放、安全保卫、消防管理、环境卫生等制度，维护车辆停放以及出入秩序，发现火灾、盗窃、抢劫、可疑车辆、场内交通事故等情况，应当采取相应紧急措施并及时向有关部门报告；
（五）对停车场管理人员进行业务培训，并配发统一服务标识；
（六）按照相关规定收取停车费并提供发票；
（七）按规定为免收停车费的车辆和残疾人代步机动车提供免费停车服务；
（八）法律、法规规定的其他职责。
分项义务 · 「停车场经营者应当自觉接受相关部门的监督管理，并履行下列职责：」
-/
def check_0eab1c420efe_28 := review .obligation 8
theorem rule_0eab1c420efe_28 (xs : List Item) :
    check_0eab1c420efe_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0eab1c420efe_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0eab1c420efe_28 (List.replicate 8 .yes) = .clear := by decide
example : check_0eab1c420efe_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_0eab1c420efe_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文
第五条　武都区人民政府南北两山绿化主管部门主要履行下列职责：
（一）组织实施南北两山绿化总体规划与专项规划；
（二）负责实施南北两山的植树造林、裸坡裸坎裸岩裸沟治理、林木抚育等绿化建设，对绿化工作进行监督检查；
（三）协调实施供水、供电、灌溉、道路、通讯等绿化基础设施建设项目；
（四）分解下达武都城区各单位的绿化任务；
（五）需要履行的其他职责。
市、武都区人民政府林业和草原、财政、自然资源、水务、交通运输、公安、住房和城乡建设、农业农村、应急管理等部门在各自职责范围内做好南北两山绿化相关工作。
分项义务 · 「武都区人民政府南北两山绿化主管部门主要履行下列职责：」
-/
def check_2147d27e730c_5 := review .obligation 5
theorem rule_2147d27e730c_5 (xs : List Item) :
    check_2147d27e730c_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2147d27e730c_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2147d27e730c_5 (List.replicate 5 .yes) = .clear := by decide
example : check_2147d27e730c_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_2147d27e730c_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第二十六条　物业服务人提供物业服务应当遵守下列规定：
（一）提供的物业服务符合相关标准、规范；
（二）及时向业主告知安全、合理使用物业的注意事项；
（三）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
（四）对业主提出的询问，应当及时答复；情况复杂需要进一步核实、协调的，可以延长至五个工作日，并应当在前述期限内告知业主延长的理由和预计答复时间；
（五）定期或者不定期向业主大会、业主委员会报告工作情况；
（六）对物业服务区域内违反有关治安、环保、消防、房屋使用安全等法律、法规的行为，应当及时采取合理措施制止、向有关主管部门报告并协助处理；
（七）建立健全物业服务区域内应急预案，定期组织应急演练，提高突发事件应对能力；
（八）落实安全生产管理责任，加强对电梯、消防、供电、供水等设施设备的日常巡查和维护保养，必须确保设施设备安全运行；
（九）配合有关部门做好物业服务区域内治安防范、消防安全、环境卫生、流动人口管理等工作；
（十）配合业主大会、业主委员会或者物业管理委员会依法使用建筑物及其附属设施的维修资金，对物业共有部分进行维护、更新和改造；
（十一）建立物业服务工作档案，如实记录物业服务合同履行情况、设施设备维修保养情况、投诉处理情况等信息。
分项义务 · 「物业服务人提供物业服务应当遵守下列规定：」
-/
def check_7c74d41aef51_26 := review .obligation 11
theorem rule_7c74d41aef51_26 (xs : List Item) :
    check_7c74d41aef51_26 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_7c74d41aef51_26 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_7c74d41aef51_26 (List.replicate 11 .yes) = .clear := by decide
example : check_7c74d41aef51_26 (List.replicate 11 .unknown) = .pending := by decide
example : check_7c74d41aef51_26 (List.replicate 10 .no) = .wrongCount := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第二十八条　物业服务人不得有下列行为：
（一）违反物业服务合同约定减少服务内容，降低服务标准或者擅自提高物业服务收费标准；
（二）擅自处分业主共有财产，擅自允许他人利用共有部分设备从事广告、宣传、经营等活动；
（三）以业主拖欠物业服务费为由，停止供电、供水、供热、供燃气等；
（四）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（五）阻挠业主大会召开、业主委员会成立或者履行职责的；
（六）非法买卖、提供或者公开业主个人信息的；
（七）变相收取物业服务合同外费用的；
（八）法律法规和管理规约禁止的其他行为。
物业服务人有前款禁止性行为的，应当录入物业服务人信用档案。
分项禁止 · 「物业服务人不得有下列行为：」
-/
def check_7c74d41aef51_28 := review .prohibition 8
theorem rule_7c74d41aef51_28 (xs : List Item) :
    check_7c74d41aef51_28 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_7c74d41aef51_28 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_7c74d41aef51_28 (List.replicate 8 .no) = .clear := by decide
example : check_7c74d41aef51_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_7c74d41aef51_28 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第三十七条　业主在物业使用中不得危及建筑物的安全，不得损害其他业主的合法权益，不得有下列行为：
（一）损坏、拆改房屋承重结构、主体结构，破坏房屋外貌，擅自改变房屋用途；
（二）侵占或者损坏物业共有部分，擅自移动共有部分设施设备或者擅自改变共有部分设施设备用途；
（三）损害、占用、堵塞、封闭燃气、供暖、供排水管道及其他管道设施，影响公共安全；
（四）违法搭建、改建建筑物、构筑物；
（五）违法挖掘房屋地下空间；
（六）擅自占用绿地，损毁树木、绿化设施；
（七）排放超过规定标准的噪声；
（八）高空抛掷物品；
（九）存放易燃、易爆、剧毒、放射性物品，排放有毒、有害物质；
（十）损坏消防设施，占用、堵塞、封闭消防通道、消防登高面等消防场地；
（十一）违反安全用电要求私拉电线；
（十二）违反规定饲养动物，干扰他人正常生活，破坏环境卫生和公共设施；
（十三）法律、法规以及管理规约禁止的其他行为。
有前款所列行为之一的，其他业主和物业使用人、业主大会或者业主委员会、物业服务人等有权及时劝阻、制止；劝阻、制止无效的，应当报告相关主管部门，相关主管部门应当依法进行处理。
发现侵占消防通道、疏散通道、安全出口、楼梯通道以及堆放易燃、易爆、剧毒、放射性、腐蚀性物品危害公共安全等情形的，物业服务人应当采取措施及时消除安全障碍和安全隐患，在处理过程中做好安全警示。
分项禁止 · 「业主在物业使用中不得危及建筑物的安全，不得损害其他业主的合法权益，不得有下列行为：」
-/
def check_7c74d41aef51_37 := review .prohibition 13
theorem rule_7c74d41aef51_37 (xs : List Item) :
    check_7c74d41aef51_37 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_7c74d41aef51_37 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_7c74d41aef51_37 (List.replicate 13 .no) = .clear := by decide
example : check_7c74d41aef51_37 (List.replicate 13 .unknown) = .pending := by decide
example : check_7c74d41aef51_37 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文
第二条　本条例适用于本市行政区域内饮用水水源地保护及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地保护及相关管理活动。」
-/
def domain_83f1837a87aa_2 : Domain := ⟨"甘肃省", "陇南市", "饮用水水源地保护及相关管理活动", false⟩
def check_83f1837a87aa_2 := route domain_83f1837a87aa_2
theorem rule_83f1837a87aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83f1837a87aa_2 p c fact other = .included ↔ territory domain_83f1837a87aa_2 p c ∧
    fact domain_83f1837a87aa_2.subject = .yes ∧ (domain_83f1837a87aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83f1837a87aa_2 p c fact other
example : check_83f1837a87aa_2 "甘肃省" "陇南市" (fun _ => .yes) .no = .included := by decide
example : check_83f1837a87aa_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83f1837a87aa_2 "甘肃省" "陇南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文
第五条　市、县（区）人民政府负责本行政区域饮用水水源地保护工作，将饮用水水源地保护纳入国民经济和社会发展规划、国土空间规划、水资源综合规划、生态环境保护规划和水污染防治规划，履行下列职责：
（一）组织开展饮用水水源地普查和环境状况调查工作；
（二）依法公布市人民政府确定的饮用水水源地名录以及保护范围；
（三）应当对已经探明或者正在使用但未划定的饮用水水源进行保护；
（四）加大饮用水水源地保护的财政投入，提高财政资金使用效益；
（五）合理布局和调整饮用水水源地以及周边地区的产业结构；
（六）法律、法规规定的其他职责。
乡（镇）人民政府、街道办事处协助做好本辖区内饮用水水源地保护基础设施的日常监督管理、饮用水水源地保护巡查、饮用水水源地污染投诉调查以及损害纠纷调解等工作。
分项义务 · 「市、县（区）人民政府负责本行政区域饮用水水源地保护工作，将饮用水水源地保护纳入国民经济和社会发展规划、国土空间规划、水资源综合规划、生态环境保护规划和水污染防治规划，履行下列职责：」
-/
def check_83f1837a87aa_5 := review .obligation 6
theorem rule_83f1837a87aa_5 (xs : List Item) :
    check_83f1837a87aa_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_83f1837a87aa_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_83f1837a87aa_5 (List.replicate 6 .yes) = .clear := by decide
example : check_83f1837a87aa_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_83f1837a87aa_5 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
