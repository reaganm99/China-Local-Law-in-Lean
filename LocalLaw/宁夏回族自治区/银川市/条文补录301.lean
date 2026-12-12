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

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文
第二条　本市行政区域内的中小学校、幼儿园用地的规划和保护，适用本条例。
本条例所称中小学校、幼儿园用地，包括教育教学用地、运动场地、学生（幼儿）生活设施用地、绿化用地等。
地域和事项 · 「本市行政区域内的中小学校、幼儿园用地的规划和保护，适用本条例。」
-/
def domain_913ff38b5243_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的中小学校、幼儿园用地的规划和保护", false⟩
def check_913ff38b5243_2 := route domain_913ff38b5243_2
theorem rule_913ff38b5243_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_913ff38b5243_2 p c fact other = .included ↔ territory domain_913ff38b5243_2 p c ∧
    fact domain_913ff38b5243_2.subject = .yes ∧ (domain_913ff38b5243_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_913ff38b5243_2 p c fact other
example : check_913ff38b5243_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_913ff38b5243_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_913ff38b5243_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文
第九条　新建中小学校、幼儿园的生均用地定额标准应当符合下列规定：
（一）幼儿园每生用地不少于十五平方米；
（二）完全小学每生用地不少于二十三平方米；
（三）初级中学每生用地不少于三十平方米；
（四）高级中学每生用地不少于三十五平方米。
规划中小学校、幼儿园建设用地时，应当适当预留发展余地。寄宿制学校以及因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加用地面积。
分项义务 · 「新建中小学校、幼儿园的生均用地定额标准应当符合下列规定：」
-/
def check_913ff38b5243_9 := review .obligation 4
theorem rule_913ff38b5243_9 (xs : List Item) :
    check_913ff38b5243_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_913ff38b5243_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_913ff38b5243_9 (List.replicate 4 .yes) = .clear := by decide
example : check_913ff38b5243_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_913ff38b5243_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第二十八条　机动车驾驶人在公共停车场、向社会开放的专用停车场停车时，应当遵守下列规定：
（一）服从停车场管理人员指挥，有序停放车辆，不得妨碍其他车辆、行人通行，影响停车场交通安全；
（二）按照规定支付停车费；
（三）正确使用停车场设施、设备；
（四）燃油车辆不得占用新能源车辆充电车位，新能源车辆充电完成后及时驶离充电车位；
（五）不得停放载有易燃、易爆、有毒、有害等危险物品的车辆；
（六）做好车辆防盗的必要安全措施；
（七）不得在停车场内从事影响停车场安全的活动；
（八）法律、法规的其他规定。
分项义务 · 「机动车驾驶人在公共停车场、向社会开放的专用停车场停车时，应当遵守下列规定：」
-/
def check_ed070bb04c60_28 := review .obligation 8
theorem rule_ed070bb04c60_28 (xs : List Item) :
    check_ed070bb04c60_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ed070bb04c60_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ed070bb04c60_28 (List.replicate 8 .yes) = .clear := by decide
example : check_ed070bb04c60_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_ed070bb04c60_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第四十一条　施划非机动车道路临时停放区（点）应当符合下列要求：
（一）不影响道路交通有序、安全和畅通；
（二）不占用疏散通道、消防通道、无障碍设施通道和城市绿地；
（三）标志、标线清晰醒目、规范。
分项义务 · 「施划非机动车道路临时停放区（点）应当符合下列要求：」
-/
def check_ed070bb04c60_41 := review .obligation 3
theorem rule_ed070bb04c60_41 (xs : List Item) :
    check_ed070bb04c60_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ed070bb04c60_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ed070bb04c60_41 (List.replicate 3 .yes) = .clear := by decide
example : check_ed070bb04c60_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_ed070bb04c60_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文
第二条　本市行政区域内的全民义务植树活动，适用本条例。
地域和事项 · 「本市行政区域内的全民义务植树活动，适用本条例。」
-/
def domain_dee6175aa738_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的全民义务植树活动", false⟩
def check_dee6175aa738_2 := route domain_dee6175aa738_2
theorem rule_dee6175aa738_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dee6175aa738_2 p c fact other = .included ↔ territory domain_dee6175aa738_2 p c ∧
    fact domain_dee6175aa738_2.subject = .yes ∧ (domain_dee6175aa738_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dee6175aa738_2 p c fact other
example : check_dee6175aa738_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_dee6175aa738_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dee6175aa738_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第二条　本市行政区域内全民健身活动、全民健身设施、全民健身保障以及相关的管理和服务，适用本条例。
地域和事项 · 「本市行政区域内全民健身活动、全民健身设施、全民健身保障以及相关的管理和服务，适用本条例。」
-/
def domain_4e84499d2e10_2 : Domain := ⟨"宁夏回族自治区", "银川市", "全民健身活动、全民健身设施、全民健身保障以及相关的管理和服务", false⟩
def check_4e84499d2e10_2 := route domain_4e84499d2e10_2
theorem rule_4e84499d2e10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e84499d2e10_2 p c fact other = .included ↔ territory domain_4e84499d2e10_2 p c ∧
    fact domain_4e84499d2e10_2.subject = .yes ∧ (domain_4e84499d2e10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e84499d2e10_2 p c fact other
example : check_4e84499d2e10_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_4e84499d2e10_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e84499d2e10_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第二十四条　全民健身设施的管理单位应当履行下列职责：
（一）建立健全设施的使用、维修、安全和卫生管理制度；
（二）使用符合国家安全标准的设施和设备；
（三）标明设施和设备的使用方法、注意事项及安全提示；
（四）按照设施的使用标准进行保养、检查并及时维修；
（五）按照国家标准配备安全防护人员及相关设备；
（六）在设施所属场地公示管理单位的联系方式；
（七）国家和自治区相关规定确定的其他职责。
分项义务 · 「全民健身设施的管理单位应当履行下列职责：」
-/
def check_4e84499d2e10_24 := review .obligation 7
theorem rule_4e84499d2e10_24 (xs : List Item) :
    check_4e84499d2e10_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4e84499d2e10_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4e84499d2e10_24 (List.replicate 7 .yes) = .clear := by decide
example : check_4e84499d2e10_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_4e84499d2e10_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文
第七条　按照本条例第五条规定设置吸烟室或者划定吸烟区的，应当遵守下列规定：
（一）符合消防安全要求；
（二）设置明显的标识；
（三）与非吸烟室、非吸烟区隔离；
（四）远离人员密集区域和行人必经的主要通道。
设置吸烟室或者划定吸烟区的公共场所所在单位，应当加强禁止吸烟的宣传教育，采取有效措施，逐步取消吸烟室或者吸烟区。
分项义务 · 「按照本条例第五条规定设置吸烟室或者划定吸烟区的，应当遵守下列规定：」
-/
def check_ba9a56074b51_7 := review .obligation 4
theorem rule_ba9a56074b51_7 (xs : List Item) :
    check_ba9a56074b51_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ba9a56074b51_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ba9a56074b51_7 (List.replicate 4 .yes) = .clear := by decide
example : check_ba9a56074b51_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_ba9a56074b51_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文
第十条　禁止吸烟场所的所在单位应当履行下列职责：
（一）建立健全公共场所禁止吸烟的管理责任制度；
（二）做好公共场所禁止吸烟的宣传教育工作；
（三）在禁止吸烟场所内设置醒目的禁止吸烟标志；
（四）在禁止吸烟场所内不设置吸烟器具，不设置附有烟草广告（含隐性烟草广告）的标志和物品；
（五）负责公共场所禁止吸烟的日常管理工作。
分项义务 · 「禁止吸烟场所的所在单位应当履行下列职责：」
-/
def check_ba9a56074b51_10 := review .obligation 5
theorem rule_ba9a56074b51_10 (xs : List Item) :
    check_ba9a56074b51_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ba9a56074b51_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ba9a56074b51_10 (List.replicate 5 .yes) = .clear := by decide
example : check_ba9a56074b51_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_ba9a56074b51_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文
第十一条　公共消火栓的维护管理应当符合下列要求：
（一）统一编号、建档；
（二）完好，无部件缺损；
（三）定期油漆，无油漆剥落和生锈；
（四）栓体的栓口、阀轴、闷盖启闭灵活，无锈死、漏水；
（五）每年定期试水两次，并清除井室内的污水、杂物。
分项义务 · 「公共消火栓的维护管理应当符合下列要求：」
-/
def check_4396f13557cf_11 := review .obligation 5
theorem rule_4396f13557cf_11 (xs : List Item) :
    check_4396f13557cf_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4396f13557cf_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4396f13557cf_11 (List.replicate 5 .yes) = .clear := by decide
example : check_4396f13557cf_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_4396f13557cf_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文
第十二条　消防车取水设施的维护管理应当符合下列要求：
（一）建立维护管理制度；
（二）定期检查、监测消防水源的水质、水量；
（三）设施完好有效，取水通道畅通；
（四）外观标志明显。
分项义务 · 「消防车取水设施的维护管理应当符合下列要求：」
-/
def check_4396f13557cf_12 := review .obligation 4
theorem rule_4396f13557cf_12 (xs : List Item) :
    check_4396f13557cf_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4396f13557cf_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4396f13557cf_12 (List.replicate 4 .yes) = .clear := by decide
example : check_4396f13557cf_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_4396f13557cf_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文
第二十四条　公园园容应当符合下列要求：
（一）草木长势良好；
（二）建筑物、构筑物外型美观；
（三）水质清洁，符合观赏景观用水标准，并保持正常水位；
（四）公厕卫生整洁、设施完好，无外露垃圾，无积水，无污物以及烟头等杂物。
分项义务 · 「公园园容应当符合下列要求：」
-/
def check_136b1c01fea5_24 := review .obligation 4
theorem rule_136b1c01fea5_24 (xs : List Item) :
    check_136b1c01fea5_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_136b1c01fea5_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_136b1c01fea5_24 (List.replicate 4 .yes) = .clear := by decide
example : check_136b1c01fea5_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_136b1c01fea5_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文
第三十条　游人应当文明游园、爱护公物、保护环境，禁止下列行为：
（一）携带犬类以及其他宠物入园，导盲犬除外；
（二）捕捞、捕捉动物，恐吓、投打、伤害动物或者在非投喂区投喂动物；
（三）擅自挖土采石、破坏公园地貌，在建（构）筑物、各类设施以及树木上钉拴、刻画、涂写，损坏公园设施；
（四）攀折花木，采挖植物，损毁绿地林木；
（五）随意堆放物料、拉绳挂物，焚烧树枝树叶、垃圾和其他杂物；
（六）在禁止区域游泳、滑冰、钓鱼、踢球、打陀螺、野炊、露营；
（七）用绿化用水、湖水、河水以及喷泉、水池等水景用水洗澡、洗衣、洗车、洗物；
（八）破坏水体设施或者向水体倾倒垃圾和其他污染物；
（九）擅自张贴、悬挂、发放广告宣传品；
（十）酗酒、赌博或者从事算命等封建迷信活动；
（十一）擅自搭建棚舍、摆摊设点、兜售物品；
（十二）法律、法规禁止的其他行为。
分项禁止 · 「游人应当文明游园、爱护公物、保护环境，禁止下列行为：」
-/
def check_136b1c01fea5_30 := review .prohibition 12
theorem rule_136b1c01fea5_30 (xs : List Item) :
    check_136b1c01fea5_30 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_136b1c01fea5_30 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_136b1c01fea5_30 (List.replicate 12 .no) = .clear := by decide
example : check_136b1c01fea5_30 (List.replicate 12 .unknown) = .pending := by decide
example : check_136b1c01fea5_30 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第十四条　劳动保障监察员执行公务时，应当遵守下列规定：
（一）不得妨碍被检查单位正常工作、生产、经营活动；
（二）不得利用职务之便谋取私利；
（三）不得泄露被检查单位的保密资料及商业秘密；
（四）不得参与被检查单位安排的任何有碍公正执法的活动；
（五）与被检查单位或者当事人有直接利害关系的应当回避。
分项义务 · 「劳动保障监察员执行公务时，应当遵守下列规定：」
-/
def check_c4e0bfa237bb_14 := review .obligation 5
theorem rule_c4e0bfa237bb_14 (xs : List Item) :
    check_c4e0bfa237bb_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c4e0bfa237bb_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c4e0bfa237bb_14 (List.replicate 5 .yes) = .clear := by decide
example : check_c4e0bfa237bb_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_c4e0bfa237bb_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第十五条　用人单位和劳动中介与服务机构应当遵守下列规定：
（一）不得拒绝、阻碍劳动保障行政部门执行公务；
（二）不得提供虚假材料、出具伪证或者隐匿、毁灭有关证据；
（三）不得打击报复举报人。
分项义务 · 「用人单位和劳动中介与服务机构应当遵守下列规定：」
-/
def check_c4e0bfa237bb_15 := review .obligation 3
theorem rule_c4e0bfa237bb_15 (xs : List Item) :
    check_c4e0bfa237bb_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c4e0bfa237bb_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c4e0bfa237bb_15 (List.replicate 3 .yes) = .clear := by decide
example : check_c4e0bfa237bb_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_c4e0bfa237bb_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文
第十二条　市人民政府组织编制历史文化名城保护规划，报自治区人民政府批准，并报国务院住房和城乡建设主管部门和国务院文物主管部门备案。
历史文化名城保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）历史文化街区、历史建筑核心保护范围和建设控制地带；
（五）保护规划分期实施方案。
分项义务 · 「历史文化名城保护规划应当包括下列内容：」
-/
def check_c0619fd4103b_12 := review .obligation 5
theorem rule_c0619fd4103b_12 (xs : List Item) :
    check_c0619fd4103b_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0619fd4103b_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0619fd4103b_12 (List.replicate 5 .yes) = .clear := by decide
example : check_c0619fd4103b_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0619fd4103b_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文
第二条　本市行政区域内的古树名木的保护管理，适用本条例。
地域和事项 · 「本市行政区域内的古树名木的保护管理，适用本条例。」
-/
def domain_43ae04c9d50b_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的古树名木的保护管理", false⟩
def check_43ae04c9d50b_2 := route domain_43ae04c9d50b_2
theorem rule_43ae04c9d50b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43ae04c9d50b_2 p c fact other = .included ↔ territory domain_43ae04c9d50b_2 p c ∧
    fact domain_43ae04c9d50b_2.subject = .yes ∧ (domain_43ae04c9d50b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43ae04c9d50b_2 p c fact other
example : check_43ae04c9d50b_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_43ae04c9d50b_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43ae04c9d50b_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第十五条　有下列情形之一的，市、县（市）自然资源主管部门可以对其组织编制的控制性详细规划进行修改：
（一）因总体规划修改，用地布局和功能发生变化的；
（二）因实施国家、自治区、市级重点工程需要修改的；
（三）经评估、论证确需修改的；
（四）法律、法规规定的其他情形。
控制性详细规划的修改应当征求规划地段内利害关系人的意见。涉及总体规划的，应当先修改总体规划。控制性详细规划的修改方案，按照制定的审批程序报批。
列举情形之一 · 「有下列情形之一的，市、县（市）自然资源主管部门可以对其组织编制的控制性详细规划进行修改：」
-/
def check_1b8f1ea5abd0_15 := review .alternative 4
theorem rule_1b8f1ea5abd0_15 (xs : List Item) :
    check_1b8f1ea5abd0_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1b8f1ea5abd0_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1b8f1ea5abd0_15 (List.replicate 4 .no) = .clear := by decide
example : check_1b8f1ea5abd0_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_1b8f1ea5abd0_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第二十七条　城市供水企业应当遵守下列规定：
（一）保障城市供水不间断供应，不得擅自停水；
（二）具备水质检测能力，供水水质符合国家生活饮用水卫生标准；
（三）按照国家有关规定设置管网测压点，做好水压监测工作，确保供水管网压力符合城市供水水压标准；
（四）安装的注册水表符合国家计量规定，并定期检定、更换和维修；
（五）按照有关城市供水服务标准，设置经营、维修服务网点，公示收费、维修的标准和期限等；
（六）对用户提出的服务要求和投诉及时解决和答复。
分项义务 · 「城市供水企业应当遵守下列规定：」
-/
def check_148f56f02fb0_27 := review .obligation 6
theorem rule_148f56f02fb0_27 (xs : List Item) :
    check_148f56f02fb0_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_148f56f02fb0_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_148f56f02fb0_27 (List.replicate 6 .yes) = .clear := by decide
example : check_148f56f02fb0_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_148f56f02fb0_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第十二条　城市供热实行特许经营。
经营者应当具备下列条件：
（一）有与其经营规模相适应的资金；
（二）有健全的服务和安全管理制度；
（三）有具备相应的从业资格的供热技术人员和安全管理人员；
（四）法律、法规规定的其他条件。
城市供热特许经营应当通过招标投标的方式选择经营者。
分项义务 · 「经营者应当具备下列条件：」
-/
def check_7643bc850a98_12 := review .obligation 4
theorem rule_7643bc850a98_12 (xs : List Item) :
    check_7643bc850a98_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7643bc850a98_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7643bc850a98_12 (List.replicate 4 .yes) = .clear := by decide
example : check_7643bc850a98_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_7643bc850a98_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第二十一条　热用户应当遵守下列规定：
（一）不得损坏共用供热设施和设备；
（二）不得擅自增加散热器、拆改室内供热设施；
（三）严禁取用、排放供热系统循环水；
（四）不得向暖沟内排入污水、倾倒垃圾；
（五）不得影响共用采暖设施的正常维修。
分项义务 · 「热用户应当遵守下列规定：」
-/
def check_7643bc850a98_21 := review .obligation 5
theorem rule_7643bc850a98_21 (xs : List Item) :
    check_7643bc850a98_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7643bc850a98_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7643bc850a98_21 (List.replicate 5 .yes) = .clear := by decide
example : check_7643bc850a98_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_7643bc850a98_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第十条　出租汽车经营者应当遵守下列规定：
（一）建立健全营运管理制度，为乘客、用户提供文明方便、及时安全的服务；
（二）执行市、县（市）人民政府批准的收费标准，使用税务部门监制的专用车费票据；
（三）不得聘用无相应从业资格证的人员营运；
（四）不得非法转让出租汽车经营权；
（五）制定安全服务标准规程以及车辆检修、安全行车制度，并检查落实；
（六）加强对出租汽车驾驶员的职业道德教育和安全教育，建立业务培训制度。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_c8cff48f3701_10 := review .obligation 6
theorem rule_c8cff48f3701_10 (xs : List Item) :
    check_c8cff48f3701_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8cff48f3701_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8cff48f3701_10 (List.replicate 6 .yes) = .clear := by decide
example : check_c8cff48f3701_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8cff48f3701_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第十一条　出租汽车除符合国家、地方规定的出租汽车技术条件外，还应当符合下列要求：
（一）车辆技术性能、设施完好，车容整洁卫生；
（二）装置经县（市）区人民政府计量行政部门指定的计量检定机构检定合格的计程计价设备；
（三）装置具有行驶记录、应急报警、录音录像、数据实时传输等功能的智能终端；
（四）按照要求喷涂车身颜色和标志，装置统一的顶灯和显示空车待租的明显标志；
（五）在车身明显部位标设经营者全称及投诉电话，张贴标价牌；
（六）符合客运服务规范的其他要求。
分项义务 · 「出租汽车除符合国家、地方规定的出租汽车技术条件外，还应当符合下列要求：」
-/
def check_c8cff48f3701_11 := review .obligation 6
theorem rule_c8cff48f3701_11 (xs : List Item) :
    check_c8cff48f3701_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8cff48f3701_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8cff48f3701_11 (List.replicate 6 .yes) = .clear := by decide
example : check_c8cff48f3701_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8cff48f3701_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第十二条　出租汽车驾驶员在营运中应当遵守下列规定：
（一）携带道路运输证、从业资格证；
（二）按照合理路线或者乘客要求的路线行驶，不得无故绕道或拒载，营运途中无正当理由不得中断服务，未经乘客允许不得另载他人；
（三）按照规定使用顶灯、计程计价设备等客运服务设施；
（四）不得利用车辆进行违法犯罪活动；
（五）发现违法犯罪嫌疑人，应当及时报告公安机关；
（六）遵守客运服务的其他规定。
分项义务 · 「出租汽车驾驶员在营运中应当遵守下列规定：」
-/
def check_c8cff48f3701_12 := review .obligation 6
theorem rule_c8cff48f3701_12 (xs : List Item) :
    check_c8cff48f3701_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8cff48f3701_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8cff48f3701_12 (List.replicate 6 .yes) = .clear := by decide
example : check_c8cff48f3701_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8cff48f3701_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文
第二条　本条例适用于本市行政区域内的城市市容和环境卫生的监督管理。
地域和事项 · 「本条例适用于本市行政区域内的城市市容和环境卫生的监督管理。」
-/
def domain_0375b653bad7_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的城市市容和环境卫生的监督管理", false⟩
def check_0375b653bad7_2 := route domain_0375b653bad7_2
theorem rule_0375b653bad7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0375b653bad7_2 p c fact other = .included ↔ territory domain_0375b653bad7_2 p c ∧
    fact domain_0375b653bad7_2.subject = .yes ∧ (domain_0375b653bad7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0375b653bad7_2 p c fact other
example : check_0375b653bad7_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_0375b653bad7_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0375b653bad7_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文
第二十一条　城市内的工程施工现场应当符合下列规定：
（一）在批准的占地范围内封闭作业；
（二）及时清运渣土，保持整洁；
（三）出入工地的车辆保持清洁；
（四）施工用水按照规定排放，不得外泄污染路面；
（五）临街工地周围设置安全护栏和围蔽设施应当符合有关规定；
（六）停工场地应当及时整理并做必要的覆盖；
（七）工程竣工后，应当及时清理和平整场地；
（八）有符合卫生要求的厕所和垃圾容器。
分项义务 · 「城市内的工程施工现场应当符合下列规定：」
-/
def check_0375b653bad7_21 := review .obligation 8
theorem rule_0375b653bad7_21 (xs : List Item) :
    check_0375b653bad7_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0375b653bad7_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0375b653bad7_21 (List.replicate 8 .yes) = .clear := by decide
example : check_0375b653bad7_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_0375b653bad7_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第二十七条　申请办理商品房预售许可证，应当提交下列文件：
（一）房地产开发企业的营业执照和资质等级证书；
（二）土地使用权证、建设工程规划许可证、施工许可证；
（三）工程施工合同；
（四）投入开发建设的资金符合规定条件的证明材料；
（五）已完成工程进度符合规定条件，并已确定竣工交付日期的证明材料；
（六）商品房预售方案。预售方案应当说明商品房位置、幢号、层次、朝向、结构、装修标准、用途、交付使用日期、预售总面积、价格、不利因素等，并附预售商品房总平面图及分层平面图。
分项义务 · 「申请办理商品房预售许可证，应当提交下列文件：」
-/
def check_1b968d79ad37_27 := review .obligation 6
theorem rule_1b968d79ad37_27 (xs : List Item) :
    check_1b968d79ad37_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1b968d79ad37_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1b968d79ad37_27 (List.replicate 6 .yes) = .clear := by decide
example : check_1b968d79ad37_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_1b968d79ad37_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文
第二条　本市行政区域内的城市更新及其监督管理，适用本条例。
本条例所称城市更新，是指以实现城市功能完善、品质提升、可持续发展为目的，对城市空间形态和功能进行整治、改善、优化的活动。
地域和事项 · 「本市行政区域内的城市更新及其监督管理，适用本条例。」
-/
def domain_919a965d6b6f_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的城市更新及其监督管理", false⟩
def check_919a965d6b6f_2 := route domain_919a965d6b6f_2
theorem rule_919a965d6b6f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_919a965d6b6f_2 p c fact other = .included ↔ territory domain_919a965d6b6f_2 p c ∧
    fact domain_919a965d6b6f_2.subject = .yes ∧ (domain_919a965d6b6f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_919a965d6b6f_2 p c fact other
example : check_919a965d6b6f_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_919a965d6b6f_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_919a965d6b6f_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第十八条　临时占用、挖掘城市道路的单位和个人，应当遵守下列规定：
（一）在占用或者挖掘范围醒目处公示占用、挖掘城市道路批准或者备案文件，工程责任人以及工期等事项；
（二）按照国家、自治区以及本市有关技术规范和规程，采用低噪声、防扬尘的施工设备和施工方法；
（三）挖掘现场应当设置护栏、明显标志等安全设施；
（四）设立施工围挡，并刊载与城市景观相融合的社会主义核心价值观等公益广告；
（五）挖掘城市道路铺设地下管线的，能够采取顶（拉）管等非开挖新工艺的，采取新工艺施工；
（六）在施工中发现原有地下管线埋设位置不准确或者不明地下管线时，及时向地下管线工程建设单位报告；
（七）临时占道堆放施工材料、建筑弃土，搭建临时工棚的，保持规范、整洁；
（八）临时占用或者挖掘城市道路期限届满后，依法留存或者向有关主管部门移交相关档案资料。
分项义务 · 「临时占用、挖掘城市道路的单位和个人，应当遵守下列规定：」
-/
def check_bf4c1a855f11_18 := review .obligation 8
theorem rule_bf4c1a855f11_18 (xs : List Item) :
    check_bf4c1a855f11_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bf4c1a855f11_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bf4c1a855f11_18 (List.replicate 8 .yes) = .clear := by decide
example : check_bf4c1a855f11_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_bf4c1a855f11_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第二十九条　纳入城市道路照明系统的照明设施，应当符合下列规定：
（一）符合照明安装和施工质量标准；
（二）提供必要的维修条件和有关设计文件、施工图纸。
对符合上述规定的照明设施，经市政设施主管部门验收合格后，方可办理资产移交手续，纳入城市道路照明系统。
分项义务 · 「纳入城市道路照明系统的照明设施，应当符合下列规定：」
-/
def check_bf4c1a855f11_29 := review .obligation 2
theorem rule_bf4c1a855f11_29 (xs : List Item) :
    check_bf4c1a855f11_29 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_bf4c1a855f11_29 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_bf4c1a855f11_29 (List.replicate 2 .yes) = .clear := by decide
example : check_bf4c1a855f11_29 (List.replicate 2 .unknown) = .pending := by decide
example : check_bf4c1a855f11_29 (List.replicate 1 .no) = .wrongCount := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第二条　本市行政区域内建筑垃圾的排放、运输、消纳、综合利用等环节及其相关管理活动，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本市行政区域内建筑垃圾的排放、运输、消纳、综合利用等环节及其相关管理活动，适用本条例。」
-/
def domain_254ddd4837d0_2 : Domain := ⟨"宁夏回族自治区", "银川市", "建筑垃圾的排放、运输、消纳、综合利用等环节及其相关管理活动", false⟩
def check_254ddd4837d0_2 := route domain_254ddd4837d0_2
theorem rule_254ddd4837d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_254ddd4837d0_2 p c fact other = .included ↔ territory domain_254ddd4837d0_2 p c ∧
    fact domain_254ddd4837d0_2.subject = .yes ∧ (domain_254ddd4837d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_254ddd4837d0_2 p c fact other
example : check_254ddd4837d0_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_254ddd4837d0_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_254ddd4837d0_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第十四条　运输建筑垃圾应当遵守下列规定：
（一）按照建筑垃圾分类标准实行分类运输，运输车辆应当采取密闭或者其他措施防止物料遗撒，保持车辆整洁，按照规定的路线行驶；
（二）运输过程中不得丢弃、抛撒、遗撒或者随意倾倒建筑垃圾；
（三）承运经核准处置的建筑垃圾；
（四）将建筑垃圾运输至经核准的消纳场；
（五）运输车辆应当悬挂建筑垃圾运输车辆专用牌并随车携带建筑垃圾处置（运输）证。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_254ddd4837d0_14 := review .obligation 5
theorem rule_254ddd4837d0_14 (xs : List Item) :
    check_254ddd4837d0_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_254ddd4837d0_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_254ddd4837d0_14 (List.replicate 5 .yes) = .clear := by decide
example : check_254ddd4837d0_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_254ddd4837d0_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第二十条　建筑垃圾消纳场的管理单位应当遵守下列规定：
（一）按照规定消纳和堆放建筑垃圾，不得消纳其他物料；
（二）保持消纳场道路畅通，相关设备和设施正常使用；
（三）保持消纳场和周边环境整洁；
（四）对进入消纳场的运输车辆、消纳建筑垃圾数量等情况进行记录，并定期将汇总数据报城市管理部门；
（五）制定安全生产应急预案，并定期组织演练。
分项义务 · 「建筑垃圾消纳场的管理单位应当遵守下列规定：」
-/
def check_254ddd4837d0_20 := review .obligation 5
theorem rule_254ddd4837d0_20 (xs : List Item) :
    check_254ddd4837d0_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_254ddd4837d0_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_254ddd4837d0_20 (List.replicate 5 .yes) = .clear := by decide
example : check_254ddd4837d0_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_254ddd4837d0_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第二十三条　既有建筑节能改造应当遵循下列原则：
（一）技术可行，经济合理；
（二）建筑围护结构改造应当与用能系统改造同步进行；
（三）符合建筑节能标准要求；
（四）确保结构安全，不影响建筑使用功能。
本条例所称既有建筑节能改造，是指对不符合建筑节能标准的既有建筑的围护结构、供热系统、采暖制冷系统、照明设备和热水供应设施等实施节能改造的活动。
分项义务 · 「既有建筑节能改造应当遵循下列原则：」
-/
def check_7a9044e63150_23 := review .obligation 4
theorem rule_7a9044e63150_23 (xs : List Item) :
    check_7a9044e63150_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7a9044e63150_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7a9044e63150_23 (List.replicate 4 .yes) = .clear := by decide
example : check_7a9044e63150_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a9044e63150_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文
第二条　在本市行政区域内开展的志愿服务以及与志愿服务有关的活动，适用本条例。
地域和事项 · 「在本市行政区域内开展的志愿服务以及与志愿服务有关的活动，适用本条例。」
-/
def domain_ce6b0e3ee5d8_2 : Domain := ⟨"宁夏回族自治区", "银川市", "开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_ce6b0e3ee5d8_2 := route domain_ce6b0e3ee5d8_2
theorem rule_ce6b0e3ee5d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce6b0e3ee5d8_2 p c fact other = .included ↔ territory domain_ce6b0e3ee5d8_2 p c ∧
    fact domain_ce6b0e3ee5d8_2.subject = .yes ∧ (domain_ce6b0e3ee5d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce6b0e3ee5d8_2 p c fact other
example : check_ce6b0e3ee5d8_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_ce6b0e3ee5d8_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce6b0e3ee5d8_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第十条　申请设置户外广告设施的，应当提交下列材料：
（一）设置户外广告设施申请表；
（二）营业执照或者组织机构代码证等复印件；
（三）设置户外广告设施的位置示意图及效果图；
（四）户外广告设施载体的使用权证明文件；
（五）场地属业主共有部分的，应当提交相关业主或者业主委员会、物业管理企业同意使用该场地的书面材料；
（六）设置大型户外广告设施的，应当提交具备相应资质的专业设计机构出具的结构设计图、施工说明书和施工结构图；
（七）利用工地围挡设置户外广告的，应当提供建设项目相关批准文件。
分项义务 · 「申请设置户外广告设施的，应当提交下列材料：」
-/
def check_eb1a1ed4a351_10 := review .obligation 7
theorem rule_eb1a1ed4a351_10 (xs : List Item) :
    check_eb1a1ed4a351_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eb1a1ed4a351_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eb1a1ed4a351_10 (List.replicate 7 .yes) = .clear := by decide
example : check_eb1a1ed4a351_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_eb1a1ed4a351_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十四条　房屋出租人应当遵守下列规定：
（一）不得向未提供身份证件的个人出租房屋；
（二）督促流动人口办理《流动人口婚育证明》，发现房屋承租人和居住人员生育或者怀孕的，及时向所在地计划生育主管部门报告；
（三）办理房屋租赁登记备案后，应当到房屋所在地公安派出所签订治安责任保证书；
（四）发现出租房屋内有涉嫌违法犯罪行为的，应当及时向公安机关或者其他相关主管部门报告；
（五）对出租房屋进行安全检查，及时发现和排除安全隐患。
房屋出租人委托代理人履行管理职责的，受委托的代理人应当履行出租人的义务。
分项义务 · 「房屋出租人应当遵守下列规定：」
-/
def check_a5bef903a226_24 := review .obligation 5
theorem rule_a5bef903a226_24 (xs : List Item) :
    check_a5bef903a226_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a5bef903a226_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a5bef903a226_24 (List.replicate 5 .yes) = .clear := by decide
example : check_a5bef903a226_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_a5bef903a226_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十五条　房屋承租人应当遵守下列规定：
（一）提供真实有效的身份证件，如实填报有关表格；
（二）非本市户籍的房屋承租人应当到房屋所在地公安机关办理居住登记手续；
（三）主动向承租房屋所在地计划生育部门交验《流动人口婚育证明》；
（四）不得利用出租房屋从事违法犯罪活动；
（五）不得利用居住的房屋非法生产、加工、储存或者经营易燃、易爆、剧毒等危险物品；
（六）按照房屋规划用途、结构、消防安全及环境保护规定使用房屋，不得擅自改变建筑物使用性质，或者实施其他违法建设行为。发现承租房屋有安全隐患的，及时告知出租人予以消除。
分项义务 · 「房屋承租人应当遵守下列规定：」
-/
def check_a5bef903a226_25 := review .obligation 6
theorem rule_a5bef903a226_25 (xs : List Item) :
    check_a5bef903a226_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a5bef903a226_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a5bef903a226_25 (List.replicate 6 .yes) = .clear := by decide
example : check_a5bef903a226_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_a5bef903a226_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_c8cd96b0ebe2_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的文明行为促进工作", false⟩
def check_c8cd96b0ebe2_2 := route domain_c8cd96b0ebe2_2
theorem rule_c8cd96b0ebe2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8cd96b0ebe2_2 p c fact other = .included ↔ territory domain_c8cd96b0ebe2_2 p c ∧
    fact domain_c8cd96b0ebe2_2.subject = .yes ∧ (domain_c8cd96b0ebe2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8cd96b0ebe2_2 p c fact other
example : check_c8cd96b0ebe2_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_c8cd96b0ebe2_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8cd96b0ebe2_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文
第二十二条　市、县（市）区精神文明建设指导委员会统一领导本区域内的文明行为促进工作。
市、县（市）区精神文明建设工作机构应当建立文明行为促进工作联席会议制度，研究制定文明行为促进相关政策，根据实际工作需要做出任务分工，协调解决有关重大问题。具体负责文明行为促进的日常工作，履行下列职责：
（一）制定文明行为促进工作相关规划和计划；
（二）指导、协调相关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报本条例的实施情况；
（五）其他有关文明行为促进工作。
分项义务 · 「具体负责文明行为促进的日常工作，履行下列职责：」
-/
def check_c8cd96b0ebe2_22 := review .obligation 5
theorem rule_c8cd96b0ebe2_22 (xs : List Item) :
    check_c8cd96b0ebe2_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c8cd96b0ebe2_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c8cd96b0ebe2_22 (List.replicate 5 .yes) = .clear := by decide
example : check_c8cd96b0ebe2_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_c8cd96b0ebe2_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文
第二条　本市行政区域内从事旅游发展规划编制、旅游资源开发、旅游经营以及旅游市场监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事旅游发展规划编制、旅游资源开发、旅游经营以及旅游市场监督管理活动，适用本条例。」
-/
def domain_1f28022bcdd8_2 : Domain := ⟨"宁夏回族自治区", "银川市", "从事旅游发展规划编制、旅游资源开发、旅游经营以及旅游市场监督管理活动", false⟩
def check_1f28022bcdd8_2 := route domain_1f28022bcdd8_2
theorem rule_1f28022bcdd8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f28022bcdd8_2 p c fact other = .included ↔ territory domain_1f28022bcdd8_2 p c ∧
    fact domain_1f28022bcdd8_2.subject = .yes ∧ (domain_1f28022bcdd8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f28022bcdd8_2 p c fact other
example : check_1f28022bcdd8_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_1f28022bcdd8_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f28022bcdd8_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第二条　在本市行政区域内开发、利用、节约、保护、管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护、管理水资源，适用本条例。」
-/
def domain_7a952116babf_2 : Domain := ⟨"宁夏回族自治区", "银川市", "开发、利用、节约、保护、管理水资源", false⟩
def check_7a952116babf_2 := route domain_7a952116babf_2
theorem rule_7a952116babf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a952116babf_2 p c fact other = .included ↔ territory domain_7a952116babf_2 p c ∧
    fact domain_7a952116babf_2.subject = .yes ∧ (domain_7a952116babf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a952116babf_2 p c fact other
example : check_7a952116babf_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_7a952116babf_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a952116babf_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第四十三条　有下列情形之一的，批准取水的部门可以对取水单位或者个人的年度取水量予以限制：
（一）因自然原因，水源不能满足本地区正常供水的；
（二）取水、退水对水功能区水域使用功能、生态与环境造成严重影响的；
（三）地下水严重超采或者因地下水开采引起地面沉降等地质灾害的；
（四）出现需要限制取水量的其他特殊情况的。
发生重大旱情时，批准取水的部门可以对取水单位或者个人的取水量予以紧急限制。
列举情形之一 · 「有下列情形之一的，批准取水的部门可以对取水单位或者个人的年度取水量予以限制：」
-/
def check_7a952116babf_43 := review .alternative 4
theorem rule_7a952116babf_43 (xs : List Item) :
    check_7a952116babf_43 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7a952116babf_43 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7a952116babf_43 (List.replicate 4 .no) = .clear := by decide
example : check_7a952116babf_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a952116babf_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文
第七条　设置牌匾标识应当符合下列要求：
（一）牌匾标识的设置施行“一店一牌”；
（二）牌匾标识的设置应当符合牌匾标识设置规划要求，达到美化环境，夜晚与灯光夜景相结合的整体效果；
（三）银行、邮政、电信、连锁经营等机构设置的牌匾标识，在不影响所在街道整体风格的情况下，可依照其统一风格设置；
（四）牌匾标识用字必须符合《中华人民共和国国家通用语言文字法》的规定，书写规范，字迹清晰。
分项义务 · 「设置牌匾标识应当符合下列要求：」
-/
def check_246ce45bf2fa_7 := review .obligation 4
theorem rule_246ce45bf2fa_7 (xs : List Item) :
    check_246ce45bf2fa_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_246ce45bf2fa_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_246ce45bf2fa_7 (List.replicate 4 .yes) = .clear := by decide
example : check_246ce45bf2fa_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_246ce45bf2fa_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文
第八条　多家单位共用同一建筑物或场所设置牌匾标识的，应当符合下列规定：
（一）对外有独立出入口的，由物业管理部门协调，制作统一规格样式的牌匾标识；
（二）对外无独立出入口的，应当由物业管理部门协调，在建筑物内指定位置设置统一的牌匾标识，任何单位不得单独在建筑物外立面设置牌匾标识。
分项义务 · 「多家单位共用同一建筑物或场所设置牌匾标识的，应当符合下列规定：」
-/
def check_246ce45bf2fa_8 := review .obligation 2
theorem rule_246ce45bf2fa_8 (xs : List Item) :
    check_246ce45bf2fa_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_246ce45bf2fa_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_246ce45bf2fa_8 (List.replicate 2 .yes) = .clear := by decide
example : check_246ce45bf2fa_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_246ce45bf2fa_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第五十八条　物业管理区域内禁止下列行为：
（一）擅自改变房屋设计用途，影响相邻关系人的生活；
（二）占用或者损坏物业共用部位、共用设施设备、共有部分，擅自移动、改装共用设施设备；
（三）对房屋的内外承重墙、梁、柱、楼板、阳台、天台、屋面等进行违章凿拆、搭占等；
（四）放置、排放易燃、易爆、剧毒、放射性等有害物质；
（五）发出超过规定标准的噪音；
（六）存放、铺设超负荷物品；
（七）利用物业从事危害公共利益或者侵害他人合法权益的活动；
（八）占用公共场地，损毁绿化、人造景观、文体设施等；
（九）随意倾倒或者抛弃垃圾、杂物；
（十）违章搭建、改建或者以其他方式改变物业共用部位、共用设施设备、共有部分，影响其正常使用功能；
（十一）在建筑物或者构筑物上违规悬挂、张贴、涂写、刻画；
（十二）违规饲养动物影响他人正常生活；
（十三）法律、法规及管理规约禁止的其他行为。
有前款行为之一的，其他业主、业主委员会、物业服务企业有权予以劝阻，要求行为人停止侵害、消除危险、排除危害、赔偿损失。劝阻无效的，物业服务企业、业主委员会应当及时报告有关行政主管部门。有关行政主管部门接到报告后，应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_c722dd296872_58 := review .prohibition 13
theorem rule_c722dd296872_58 (xs : List Item) :
    check_c722dd296872_58 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_c722dd296872_58 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_c722dd296872_58 (List.replicate 13 .no) = .clear := by decide
example : check_c722dd296872_58 (List.replicate 13 .unknown) = .pending := by decide
example : check_c722dd296872_58 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第四条　本市行政区域内生活垃圾的源头减量、分类投放、收集、运输、处置、循环利用及其保障监督活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、收集、运输、处置、循环利用及其保障监督活动，适用本条例。」
-/
def domain_2ca310dfe2c6_4 : Domain := ⟨"宁夏回族自治区", "银川市", "生活垃圾的源头减量、分类投放、收集、运输、处置、循环利用及其保障监督活动", false⟩
def check_2ca310dfe2c6_4 := route domain_2ca310dfe2c6_4
theorem rule_2ca310dfe2c6_4 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ca310dfe2c6_4 p c fact other = .included ↔ territory domain_2ca310dfe2c6_4 p c ∧
    fact domain_2ca310dfe2c6_4.subject = .yes ∧ (domain_2ca310dfe2c6_4.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ca310dfe2c6_4 p c fact other
example : check_2ca310dfe2c6_4 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_2ca310dfe2c6_4 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ca310dfe2c6_4 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第二十七条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度；
（二）开展生活垃圾分类知识宣传，动员、指导单位和个人分类投放生活垃圾；
（三）根据生活垃圾产生量和分类方法，设置生活垃圾分类收集容器，并保持完好和整洁；
（四）公示生活垃圾的投放时间、地点、方式；
（五）对不按照分类标准、时段投放或者混合已分类的生活垃圾的行为，予以劝阻；对不听劝阻的，及时向所在地生活垃圾主管部门或者街道办事处、乡（镇）人民政府报告；
（六）将分类投放的生活垃圾交给符合规定条件的生活垃圾收集、运输企业；
（七）建立生活垃圾分类管理台账，记录生活垃圾种类、数量、去向等情况，并按照有关要求报送；
（八）国家、自治区和本市的其他规定。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_2ca310dfe2c6_27 := review .obligation 8
theorem rule_2ca310dfe2c6_27 (xs : List Item) :
    check_2ca310dfe2c6_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2ca310dfe2c6_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2ca310dfe2c6_27 (List.replicate 8 .yes) = .clear := by decide
example : check_2ca310dfe2c6_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_2ca310dfe2c6_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第三十四条　生活垃圾经营性处置企业应当遵守下列规定：
（一）按照有关规定和技术规范处置生活垃圾；
（二）配备处置设施以及合格的管理人员和作业人员；
（三）按照市、县（市、区）生活垃圾主管部门规定的时间和要求接收并分类处置生活垃圾；
（四）建立管理台账，记录每日生活垃圾的运输单位、车辆、种类、数量、分类质量等信息，并按照规定上传至生活垃圾管理信息系统；
（五）按照规定处置生活垃圾处理过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（六）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况、公开污染排放数据，并与所在地生态环境主管部门的监控设备联网；
（七）制定应对设施故障、事故等突发事件的应急预案，报市、县（市、区）生活垃圾主管部门备案；
（八）法律、法规规定的其他要求。
分项义务 · 「生活垃圾经营性处置企业应当遵守下列规定：」
-/
def check_2ca310dfe2c6_34 := review .obligation 8
theorem rule_2ca310dfe2c6_34 (xs : List Item) :
    check_2ca310dfe2c6_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2ca310dfe2c6_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2ca310dfe2c6_34 (List.replicate 8 .yes) = .clear := by decide
example : check_2ca310dfe2c6_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_2ca310dfe2c6_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第十四条　住宅小区电梯使用安全管理除执行本条例第十三条规定外，还应当遵守下列规定：
（一）建设单位、业主在《临时管理规约》或者《管理规约》中约定电梯日常管理、维护保养、改造、修理、检验检测、安全评估、更新等费用的筹集和使用规则；
（二）业主委员会与物业服务企业签订物业服务合同时，明确约定电梯使用安全管理方面的权利、义务和责任；
（三）物业服务企业公开电梯安全管理的相关记录，并接受业主、业主大会、业主委员会的监督；
（四）电梯发生故障影响正常使用或者经检验检测存在事故隐患的，物业服务企业向业主委员会报告。
分项义务 · 「住宅小区电梯使用安全管理除执行本条例第十三条规定外，还应当遵守下列规定：」
-/
def check_5d1210f9f77a_14 := review .obligation 4
theorem rule_5d1210f9f77a_14 (xs : List Item) :
    check_5d1210f9f77a_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5d1210f9f77a_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5d1210f9f77a_14 (List.replicate 4 .yes) = .clear := by decide
example : check_5d1210f9f77a_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d1210f9f77a_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第二十五条　电梯检验合格有效期届满前一个月，电梯使用单位应当向电梯检验检测机构提出定期检验要求。有下列情形之一的，电梯使用单位应当向电梯检验检测机构提出监督检验要求：
（一）安全技术规范、国家强制性标准变更且有明确要求的；
（二）电梯安装、改造、重大修理的；
（三）法律法规规定的其他情形。
电梯使用单位应当按照安全技术规范的要求提交检验所需的相关书面材料，并对材料的真实性负责。
列举情形之一 · 「有下列情形之一的，电梯使用单位应当向电梯检验检测机构提出监督检验要求：」
-/
def check_5d1210f9f77a_25 := review .alternative 3
theorem rule_5d1210f9f77a_25 (xs : List Item) :
    check_5d1210f9f77a_25 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_5d1210f9f77a_25 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_5d1210f9f77a_25 (List.replicate 3 .no) = .clear := by decide
example : check_5d1210f9f77a_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_5d1210f9f77a_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文
第二条　本条例适用于本市行政区域内的各类青年志愿者组织和青年志愿者及其志愿服务活动。
地域和事项 · 「本条例适用于本市行政区域内的各类青年志愿者组织和青年志愿者及其志愿服务活动。」
-/
def domain_c05034812ede_2 : Domain := ⟨"宁夏回族自治区", "银川市", "的各类青年志愿者组织和青年志愿者及其志愿服务活动", false⟩
def check_c05034812ede_2 := route domain_c05034812ede_2
theorem rule_c05034812ede_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c05034812ede_2 p c fact other = .included ↔ territory domain_c05034812ede_2 p c ∧
    fact domain_c05034812ede_2.subject = .yes ∧ (domain_c05034812ede_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c05034812ede_2 p c fact other
example : check_c05034812ede_2 "宁夏回族自治区" "银川市" (fun _ => .yes) .no = .included := by decide
example : check_c05034812ede_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c05034812ede_2 "宁夏回族自治区" "银川市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文
第六条　各级人民政府在开展预防和制止家庭暴力工作中，应当履行下列职责：
(一)开展预防和制止家庭暴力的宣传、培训工作，监督检查预防和制止家庭暴力法律、法规的贯彻实施；
(二)建立预防和制止家庭暴力工作网络和合作机制，指导建立村（居）民委员会家庭暴力投诉站（点）；
(三)协调、督促预防和制止家庭暴力工作有关机关和组织，依法及时受理、调解、查处家庭暴力案件，为家庭暴力受害人提供帮助、救助等服务。
分项义务 · 「各级人民政府在开展预防和制止家庭暴力工作中，应当履行下列职责：」
-/
def check_ca49136fdf95_6 := review .obligation 3
theorem rule_ca49136fdf95_6 (xs : List Item) :
    check_ca49136fdf95_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ca49136fdf95_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ca49136fdf95_6 (List.replicate 3 .yes) = .clear := by decide
example : check_ca49136fdf95_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_ca49136fdf95_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文
第七条　各级妇联组织开展预防和制止家庭暴力工作，应当履行下列职责：
(一)开展宣传培训，建立、健全反对家庭暴力热线、妇女儿童援助机构；
(二)受理投诉，为受害人提供必要的帮助；
(三)协调、配合有关部门及时、公正地处理家庭暴力案件。
分项义务 · 「各级妇联组织开展预防和制止家庭暴力工作，应当履行下列职责：」
-/
def check_ca49136fdf95_7 := review .obligation 3
theorem rule_ca49136fdf95_7 (xs : List Item) :
    check_ca49136fdf95_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ca49136fdf95_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ca49136fdf95_7 (List.replicate 3 .yes) = .clear := by decide
example : check_ca49136fdf95_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_ca49136fdf95_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文
第九条　村（居）民委员会开展预防和制止家庭暴力工作，应当履行下列职责：
(一)运用多种形式开展创建文明家庭活动；
(二) 开展预防和制止家庭暴力的宣传教育活动；
(三)调解辖区内的家庭纠纷，化解家庭矛盾。
分项义务 · 「村（居）民委员会开展预防和制止家庭暴力工作，应当履行下列职责：」
-/
def check_ca49136fdf95_9 := review .obligation 3
theorem rule_ca49136fdf95_9 (xs : List Item) :
    check_ca49136fdf95_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ca49136fdf95_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ca49136fdf95_9 (List.replicate 3 .yes) = .clear := by decide
example : check_ca49136fdf95_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_ca49136fdf95_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十四条　餐厨垃圾产生单位应当遵守下列规定：
（一）建立餐厨垃圾处置台账，载明餐厨垃圾的种类、数量及流向；
（二）设置有明显标志的餐厨垃圾收集容器，并保持容器完好、密闭、整洁；
（三）安装隔油、隔渣池等污染防治设施并保持正常使用；
（四）餐厨垃圾与非餐厨垃圾应当分开收集，食物残留、食品加工废料和废弃食用油脂应当分别单独收集。
分项义务 · 「餐厨垃圾产生单位应当遵守下列规定：」
-/
def check_9ae426393193_14 := review .obligation 4
theorem rule_9ae426393193_14 (xs : List Item) :
    check_9ae426393193_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ae426393193_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ae426393193_14 (List.replicate 4 .yes) = .clear := by decide
example : check_9ae426393193_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ae426393193_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十六条　从事餐厨垃圾经营性收集、运输服务的企业应当遵守下列规定：
（一）建立餐厨垃圾收集、运输台账，载明所收集、运输餐厨垃圾的种类、数量及流向；
（二）运输工具外观应当保持整洁和完好，实行完全密闭化运输，防止滴漏、洒落；
（三）每年的11月30日前，向市餐厨垃圾主管部门申报下一年度的收运线路图及收运时刻表，并按照批准的线路以及同餐厨垃圾产生单位约定的时间收运，做到日产日清。
分项义务 · 「从事餐厨垃圾经营性收集、运输服务的企业应当遵守下列规定：」
-/
def check_9ae426393193_16 := review .obligation 3
theorem rule_9ae426393193_16 (xs : List Item) :
    check_9ae426393193_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9ae426393193_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9ae426393193_16 (List.replicate 3 .yes) = .clear := by decide
example : check_9ae426393193_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_9ae426393193_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十八条　从事餐厨垃圾经营性处置服务的企业应当遵守下列规定：
（一）建立餐厨垃圾接收、处置和产品台账，载明所接收、处置餐厨垃圾的种类、数量及其加工产品的种类、数量、流向等；
（二）按照规定的时间和要求接收餐厨垃圾；
（三）按照国家有关规定和技术标准处置餐厨垃圾；
（四）在处理过程中采取有效的污染防治措施。
分项义务 · 「从事餐厨垃圾经营性处置服务的企业应当遵守下列规定：」
-/
def check_9ae426393193_18 := review .obligation 4
theorem rule_9ae426393193_18 (xs : List Item) :
    check_9ae426393193_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ae426393193_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ae426393193_18 (List.replicate 4 .yes) = .clear := by decide
example : check_9ae426393193_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ae426393193_18 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
