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

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文
第二条　本市行政区域内农作物秸秆露天禁烧、综合利用及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内农作物秸秆露天禁烧、综合利用及其监督管理，适用本条例。」
-/
def domain_d9b303518fd9_2 : Domain := ⟨"湖南省", "衡阳市", "农作物秸秆露天禁烧、综合利用及其监督管理", false⟩
def check_d9b303518fd9_2 := route domain_d9b303518fd9_2
theorem rule_d9b303518fd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9b303518fd9_2 p c fact other = .included ↔ territory domain_d9b303518fd9_2 p c ∧
    fact domain_d9b303518fd9_2.subject = .yes ∧ (domain_d9b303518fd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9b303518fd9_2 p c fact other
example : check_d9b303518fd9_2 "湖南省" "衡阳市" (fun _ => .yes) .no = .included := by decide
example : check_d9b303518fd9_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9b303518fd9_2 "湖南省" "衡阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域。」
-/
def domain_756c57fa6d76_2 : Domain := ⟨"湖南省", "衡阳市", "城市建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的区域", false⟩
def check_756c57fa6d76_2 := route domain_756c57fa6d76_2
theorem rule_756c57fa6d76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_756c57fa6d76_2 p c fact other = .included ↔ territory domain_756c57fa6d76_2 p c ∧
    fact domain_756c57fa6d76_2.subject = .yes ∧ (domain_756c57fa6d76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_756c57fa6d76_2 p c fact other
example : check_756c57fa6d76_2 "湖南省" "衡阳市" (fun _ => .yes) .no = .included := by decide
example : check_756c57fa6d76_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_756c57fa6d76_2 "湖南省" "衡阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文
第六条　城市道路挖掘施工单位或者个人在施工现场应当遵守下列规定：
（一）规范设置醒目的公示牌，公示城市道路挖掘许可证、施工方、监理方、现场责任人及监督举报电话等；
（二）规范设置安全警示标志，需要车辆绕行的，应当在绕行路口设置明显的指示标志，指示车辆提前绕行；
（三）按照批准的位置、面积、期限挖掘城市道路，规范设置封闭围挡等安全防护设施，并有序堆放施工材料；
（四）设置安全员，负责施工安全，并协助做好道路交通管理工作；
（五）施工中不得擅自移动或者损毁绿化、排水、交通安全等城市道路附属设施和地下管线；
（六）按照环保要求做好扬尘、噪声、污水、固体废物等污染防治工作；
（七）其他法律、法规的规定。
分项义务 · 「城市道路挖掘施工单位或者个人在施工现场应当遵守下列规定：」
-/
def check_29b665f23472_6 := review .obligation 7
theorem rule_29b665f23472_6 (xs : List Item) :
    check_29b665f23472_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_29b665f23472_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_29b665f23472_6 (List.replicate 7 .yes) = .clear := by decide
example : check_29b665f23472_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_29b665f23472_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文
第二条　本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。
本条例所称扬尘污染是指建设工程施工、装饰装修施工、建（构）筑物拆除、预拌混凝土和预拌砂浆生产、市容环境卫生作业、绿化作业、物料运输与堆放、矿产开采、石材加工等活动以及因土地裸露产生的颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。」
-/
def domain_0fa6217eeb6c_2 : Domain := ⟨"湖南省", "衡阳市", "扬尘污染的防治及其监督管理活动", false⟩
def check_0fa6217eeb6c_2 := route domain_0fa6217eeb6c_2
theorem rule_0fa6217eeb6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0fa6217eeb6c_2 p c fact other = .included ↔ territory domain_0fa6217eeb6c_2 p c ∧
    fact domain_0fa6217eeb6c_2.subject = .yes ∧ (domain_0fa6217eeb6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0fa6217eeb6c_2 p c fact other
example : check_0fa6217eeb6c_2 "湖南省" "衡阳市" (fun _ => .yes) .no = .included := by decide
example : check_0fa6217eeb6c_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0fa6217eeb6c_2 "湖南省" "衡阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律法规，恪守社会主义道德，维护公序良俗，推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_5c08062ae83b_2 : Domain := ⟨"湖南省", "衡阳市", "的文明行为促进工作", false⟩
def check_5c08062ae83b_2 := route domain_5c08062ae83b_2
theorem rule_5c08062ae83b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c08062ae83b_2 p c fact other = .included ↔ territory domain_5c08062ae83b_2 p c ∧
    fact domain_5c08062ae83b_2.subject = .yes ∧ (domain_5c08062ae83b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c08062ae83b_2 p c fact other
example : check_5c08062ae83b_2 "湖南省" "衡阳市" (fun _ => .yes) .no = .included := by decide
example : check_5c08062ae83b_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c08062ae83b_2 "湖南省" "衡阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第四条　市、县（市、区）精神文明建设指导委员会统筹本行政区域内文明行为促进工作。
市、县（市、区）精神文明建设工作机构具体负责本行政区域内文明行为促进工作，履行下列职责：
（一）制定并组织实施文明行为促进工作规划、计划；
（二）建立并落实文明行为促进工作目标管理责任制；
（三）指导、协调、检查、监督文明行为促进工作；
（四）组织开展文明行为宣传、表彰活动；
（五）订立并适时调整重点治理清单；
（六）法律法规规定的其他职责。
分项义务 · 「市、县（市、区）精神文明建设工作机构具体负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_5c08062ae83b_4 := review .obligation 6
theorem rule_5c08062ae83b_4 (xs : List Item) :
    check_5c08062ae83b_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c08062ae83b_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c08062ae83b_4 (List.replicate 6 .yes) = .clear := by decide
example : check_5c08062ae83b_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c08062ae83b_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第二十七条　具有下列情形之一的，应当免收机动车停车费：
（一）进入国家机关、社会团体办理业务的社会机动车辆；
（二）进入公益、公用企事业单位办理业务的社会机动车辆,但是,进入医院、高等学校的免费停车时长由发展和改革主管部门确定；
（三）进入住宅小区停放二个小时以内的社会机动车辆；
（四）军队、警察、消防、救护、行政执法、救灾抢险等执行公务的机动车辆，以及邮递、搬家、环卫、殡葬机动车辆；
（五）除独立专业机械立体停车设施外，进入公共停车设施、向社会提供服务的专用停车设施停放三十分钟以内的机动车辆；
（六）各类非住宅小区停车设施对持有本人残疾人证、驾驶证的残疾人驾驶的机动车辆；
（七）在夜间免费停车时段或者其他限时免费停车时段，停泊在规定停车设施的机动车辆；
（八）法律、法规和省、市相关部门规定免收停车费的其他情形。
鼓励对前款规定以外的短时停车实行免费或者低价收费。
列举情形之一 · 「具有下列情形之一的，应当免收机动车停车费：」
-/
def check_6354d1eb0403_27 := review .alternative 8
theorem rule_6354d1eb0403_27 (xs : List Item) :
    check_6354d1eb0403_27 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_6354d1eb0403_27 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_6354d1eb0403_27 (List.replicate 8 .no) = .clear := by decide
example : check_6354d1eb0403_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_6354d1eb0403_27 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第三十条　机动车驾驶人应当遵守下列规定：
（一）遵守停车设施管理制度，服从管理人员指挥；
（二）将车辆停放在停车设施泊位内，不得影响其它车辆、行人正常通行；
（三）按照标识方向或者道路顺行方向停车，不得逆向停车；
（四）非残疾人驾驶的机动车不得占用无障碍停车泊位，非电动汽车不得占用电动汽车充电泊位；
（五）不得占用消防车通道、安全出口停车；
（六）法律、法规的其他规定。
分项义务 · 「机动车驾驶人应当遵守下列规定：」
-/
def check_6354d1eb0403_30 := review .obligation 6
theorem rule_6354d1eb0403_30 (xs : List Item) :
    check_6354d1eb0403_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6354d1eb0403_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6354d1eb0403_30 (List.replicate 6 .yes) = .clear := by decide
example : check_6354d1eb0403_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_6354d1eb0403_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第十五条　森林防火期内，在森林防火区野外禁止下列行为：
（一）上坟烧纸、烧香点烛；
（二）燃放烟花爆竹、点放孔明灯；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火取暖、使用火把照明、玩火；
（五）烧黄蜂、熏蛇鼠、烧山狩猎；
（六）炼山、烧火积肥以及烧稻草、秸秆、杂草、枝叶；
（七）其他容易引起森林火灾的行为。
森林高火险期内，市、县（市、区）人民政府可以根据需要发布禁火命令，禁止在森林高火险区实施一切野外用火行为。
分项禁止 · 「森林防火期内，在森林防火区野外禁止下列行为：」
-/
def check_87b13c36a89b_15 := review .prohibition 7
theorem rule_87b13c36a89b_15 (xs : List Item) :
    check_87b13c36a89b_15 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_87b13c36a89b_15 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_87b13c36a89b_15 (List.replicate 7 .no) = .clear := by decide
example : check_87b13c36a89b_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_87b13c36a89b_15 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作及其监督管理。」
-/
def domain_5f325bef89f7_2 : Domain := ⟨"湖南省", "衡阳市", "的爱国卫生工作及其监督管理", false⟩
def check_5f325bef89f7_2 := route domain_5f325bef89f7_2
theorem rule_5f325bef89f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f325bef89f7_2 p c fact other = .included ↔ territory domain_5f325bef89f7_2 p c ∧
    fact domain_5f325bef89f7_2.subject = .yes ∧ (domain_5f325bef89f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f325bef89f7_2 p c fact other
example : check_5f325bef89f7_2 "湖南省" "衡阳市" (fun _ => .yes) .no = .included := by decide
example : check_5f325bef89f7_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f325bef89f7_2 "湖南省" "衡阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文
第六条　市、县（市、区）人民政府应当建立违法建设防控与查处联动机制，设立由自然资源、住房和城乡建设、城市管理、综合执法、市场监管、公安、应急、民政、人民防空、教育、文化旅游、卫生健康、生态环境等部门参加的指导协调机构。
指导协调机构履行下列职责：
（一）制定违法建设防控与查处联动制度和方案，并组织实施；
（二）协调处理违法建设防控与查处的管辖问题；
（三）定期研究、通报违法建设防控与查处情况，协调处理违法建设查处中的突出问题；
（四）根据查处需要，指导、部署违法建设强制拆除；
（五）落实上级政府督促、交办的违法建设查处事项。
分项义务 · 「指导协调机构履行下列职责：」
-/
def check_bb257f50462f_6 := review .obligation 5
theorem rule_bb257f50462f_6 (xs : List Item) :
    check_bb257f50462f_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bb257f50462f_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bb257f50462f_6 (List.replicate 5 .yes) = .clear := by decide
example : check_bb257f50462f_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_bb257f50462f_6 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
