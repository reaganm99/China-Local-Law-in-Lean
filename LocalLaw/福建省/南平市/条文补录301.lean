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

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第二十九条　公共停车场、专用停车场的机动车停放者应当遵守下列规定：
（一）听从停车场工作人员引导，规范停车；
（二）按照规定缴纳停车服务费；
（三）不得损坏停车设施、设备；
（四）不得驾驶无号牌或者装载易燃易爆、有毒有害等危险物品及其他违禁物品的车辆进入停车场；
（五）不得设置障碍，影响机动车停放和通行；
（六）不得在停车场设备上涂抹、刻划或者张贴悬挂广告、招牌、标语等物品，拆除、损坏停车场相关设施设备；
（七）肢体残疾人驾驶或者乘坐的机动车以外的车辆不得占用无障碍停车位；
（八）法律、法规规定的其他禁止情形。
分项义务 · 「公共停车场、专用停车场的机动车停放者应当遵守下列规定：」
-/
def check_c885bab9d078_29 := review .obligation 8
theorem rule_c885bab9d078_29 (xs : List Item) :
    check_c885bab9d078_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c885bab9d078_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c885bab9d078_29 (List.replicate 8 .yes) = .clear := by decide
example : check_c885bab9d078_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_c885bab9d078_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第三十条　城市道路路内停车泊位的管理者应当遵守下列规定：
（一）公示管理者名称、收费项目和标准、车位数量、收费依据、停车时段、监督投诉电话；
（二）严格执行经核定的计费时段、计费方式和收费标准，出具收费票据；
（三）确保停车设施、设备的正常运行；
（四）做好安全防范和停车秩序巡查，发现火灾、破坏、偷盗等异常情况，应当及时采取相应处置措施并及时向公安机关等相关部门报告；
（五）按照智能化管理要求，及时将相关信息接入全市统一的停车综合管理服务系统；
（六）法律、法规规定的其他事项。
分项义务 · 「城市道路路内停车泊位的管理者应当遵守下列规定：」
-/
def check_c885bab9d078_30 := review .obligation 6
theorem rule_c885bab9d078_30 (xs : List Item) :
    check_c885bab9d078_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c885bab9d078_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c885bab9d078_30 (List.replicate 6 .yes) = .clear := by decide
example : check_c885bab9d078_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_c885bab9d078_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第三十一条　城市道路路内停车泊位使用人应当遵守下列规定：
（一）在允许停放的时段和范围停放车辆，不得持续停放超过四十八小时；
（二）按照标示方向停放车辆，不得压线、跨线或者逆向停放车辆；
（三）按照规定缴纳城市道路路内停车泊位使用费；
（四）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当按照要求驶离；
（五）按照允许的车辆类型停放车辆；
（六）法律、法规规定的其他事项。
分项义务 · 「城市道路路内停车泊位使用人应当遵守下列规定：」
-/
def check_c885bab9d078_31 := review .obligation 6
theorem rule_c885bab9d078_31 (xs : List Item) :
    check_c885bab9d078_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c885bab9d078_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c885bab9d078_31 (List.replicate 6 .yes) = .clear := by decide
example : check_c885bab9d078_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_c885bab9d078_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第二条　本办法适用于本市行政区域内城市防洪排涝规划建设、防治管理以及有关的各项活动。
地域和事项 · 「本办法适用于本市行政区域内城市防洪排涝规划建设、防治管理以及有关的各项活动。」
-/
def domain_1d6a08926a99_2 : Domain := ⟨"福建省", "南平市", "城市防洪排涝规划建设、防治管理以及有关的各项活动", false⟩
def check_1d6a08926a99_2 := route domain_1d6a08926a99_2
theorem rule_1d6a08926a99_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d6a08926a99_2 p c fact other = .included ↔ territory domain_1d6a08926a99_2 p c ∧
    fact domain_1d6a08926a99_2.subject = .yes ∧ (domain_1d6a08926a99_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d6a08926a99_2 p c fact other
example : check_1d6a08926a99_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_1d6a08926a99_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d6a08926a99_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第十一条　城市防洪规划应当符合下列要求：
（一）根据城市洪灾情况，结合防洪工程设施建设条件，依据城市规模及其重要性，确定城市防洪标准；
（二）根据城市用地布局、设施布点方面的差异性，进行城市用地防洪安全布局；
（三）确定城市防洪体系，规划安排堤防、河道整治工程、泵闸、排洪渠等重要城市防洪工程措施，以及超标准洪水应急措施等城市防洪非工程措施；
（四）法律、法规规定的其他要求。
分项义务 · 「城市防洪规划应当符合下列要求：」
-/
def check_1d6a08926a99_11 := review .obligation 4
theorem rule_1d6a08926a99_11 (xs : List Item) :
    check_1d6a08926a99_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1d6a08926a99_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1d6a08926a99_11 (List.replicate 4 .yes) = .clear := by decide
example : check_1d6a08926a99_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_1d6a08926a99_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第十三条　城市排涝规划应当符合下列要求：
（一）遵循源头减排、蓄排结合的原则，采用雨水收集回用、雨水入渗、调蓄排放等措施，构建城市雨水源头减排系统；
（二）根据城市水脉络格局、地势、用地布局，结合道路交通、竖向规划及城市雨水受纳水体位置，遵循高水高排、低水低排、涝水抽排的原则，确定雨水排水分区，构建雨水排放系统；
（三）充分考虑城市蓄排能力的平衡关系，以河、湖、沟、渠、洼地、集雨型绿地和生态用地等地表空间为基础，结合城市规划用地布局和生态安全格局，构建城市防涝系统；
（四）法律、法规规定的其他要求。
分项义务 · 「城市排涝规划应当符合下列要求：」
-/
def check_1d6a08926a99_13 := review .obligation 4
theorem rule_1d6a08926a99_13 (xs : List Item) :
    check_1d6a08926a99_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1d6a08926a99_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1d6a08926a99_13 (List.replicate 4 .yes) = .clear := by decide
example : check_1d6a08926a99_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_1d6a08926a99_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第二条　本办法适用于本市行政区域内的城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域。
地域和事项 · 「本办法适用于本市行政区域内的城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域。」
-/
def domain_0d5594b6f57e_2 : Domain := ⟨"福建省", "南平市", "的城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域", false⟩
def check_0d5594b6f57e_2 := route domain_0d5594b6f57e_2
theorem rule_0d5594b6f57e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d5594b6f57e_2 p c fact other = .included ↔ territory domain_0d5594b6f57e_2 p c ∧
    fact domain_0d5594b6f57e_2.subject = .yes ∧ (domain_0d5594b6f57e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d5594b6f57e_2 p c fact other
example : check_0d5594b6f57e_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_0d5594b6f57e_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d5594b6f57e_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第十一条　责任人应当履行下列职责：
（一）保持市容整洁，无乱停车、乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水等现象；
（三）保持城市景观、环境卫生设施整洁、完好；
（四）法律、法规规定的其他要求。
责任人对责任区内损害、破坏市容和环境卫生的行为，应当予以劝阻、制止；劝阻或者制止无效的，应当向所在地的县（市、区）城市管理综合执法部门报告，并协助查处。
分项义务 · 「责任人应当履行下列职责：」
-/
def check_0d5594b6f57e_11 := review .obligation 4
theorem rule_0d5594b6f57e_11 (xs : List Item) :
    check_0d5594b6f57e_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0d5594b6f57e_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0d5594b6f57e_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0d5594b6f57e_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0d5594b6f57e_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第三十一条　建设工程施工单位应当遵守下列规定：
（一）在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（二）建筑土方应当及时清运；在场地内堆存的，应当采用密闭式防尘网遮盖；
（三）工程渣土、建筑垃圾应当按照环境卫生主管部门的规定进行利用或者处置。
工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并在开工前向市容和环境卫生行政主管部门备案。
装饰、装修房屋产生的建筑垃圾，业主或者装饰装修单位应当自行运送、投放到指定场所；无法按规定运送、投放的，应当委托环境卫生作业单位有偿清理运送。
分项义务 · 「建设工程施工单位应当遵守下列规定：」
-/
def check_0d5594b6f57e_31 := review .obligation 3
theorem rule_0d5594b6f57e_31 (xs : List Item) :
    check_0d5594b6f57e_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0d5594b6f57e_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0d5594b6f57e_31 (List.replicate 3 .yes) = .clear := by decide
example : check_0d5594b6f57e_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_0d5594b6f57e_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文
第二条　本市行政区域内廊桥的认定、保护、管理和利用，以及廊桥传统营造技艺的保护、传承和发展，适用本办法。
地域和事项 · 「本市行政区域内廊桥的认定、保护、管理和利用，以及廊桥传统营造技艺的保护、传承和发展，适用本办法。」
-/
def domain_9abaa1212eef_2 : Domain := ⟨"福建省", "南平市", "廊桥的认定、保护、管理和利用，以及廊桥传统营造技艺的保护、传承和发展", false⟩
def check_9abaa1212eef_2 := route domain_9abaa1212eef_2
theorem rule_9abaa1212eef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9abaa1212eef_2 p c fact other = .included ↔ territory domain_9abaa1212eef_2 p c ∧
    fact domain_9abaa1212eef_2.subject = .yes ∧ (domain_9abaa1212eef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9abaa1212eef_2 p c fact other
example : check_9abaa1212eef_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_9abaa1212eef_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9abaa1212eef_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第十五条　招牌设置应当遵守下列规定：
（一）内容限于标明招牌设置人的名称、字号、标识等；
（二）历史文化保护区、历史建筑核心保护范围等重点区域以及城市主要道路两侧的招牌应当统筹规划，体现特有的文化或者风格特色；
（三）不得影响规划审批的建筑间距；
（四）不得影响建筑物采光、通风和消防救援等正常功能；
（五）不得在登记注册地址和合法经营场所以外或者建筑用地红线范围以外设置。
分项义务 · 「招牌设置应当遵守下列规定：」
-/
def check_2d0f699c5cce_15 := review .obligation 5
theorem rule_2d0f699c5cce_15 (xs : List Item) :
    check_2d0f699c5cce_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d0f699c5cce_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d0f699c5cce_15 (List.replicate 5 .yes) = .clear := by decide
example : check_2d0f699c5cce_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d0f699c5cce_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第二条　本市行政区域内的文明行为促进工作及相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，尊重他人合法权利和自由，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及相关活动，适用本条例。」
-/
def domain_f5323bec3bc2_2 : Domain := ⟨"福建省", "南平市", "的文明行为促进工作及相关活动", false⟩
def check_f5323bec3bc2_2 := route domain_f5323bec3bc2_2
theorem rule_f5323bec3bc2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5323bec3bc2_2 p c fact other = .included ↔ territory domain_f5323bec3bc2_2 p c ∧
    fact domain_f5323bec3bc2_2.subject = .yes ∧ (domain_f5323bec3bc2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5323bec3bc2_2 p c fact other
example : check_f5323bec3bc2_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_f5323bec3bc2_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5323bec3bc2_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第四条　市、县（市、区）精神文明建设指导委员会负责统筹推进本行政区域内文明行为促进工作。
市、县（市、区）精神文明建设指导委员会办事机构负责本行政区域内文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作规划、计划；
（二）指导协调、监督检查、考核通报文明行为促进工作；
（三）督促有关单位查处不文明行为；
（四）组织开展宣传、表彰活动，总结推广文明行为先进典型和经验；
（五）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）精神文明建设指导委员会办事机构负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_f5323bec3bc2_4 := review .obligation 5
theorem rule_f5323bec3bc2_4 (xs : List Item) :
    check_f5323bec3bc2_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f5323bec3bc2_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f5323bec3bc2_4 (List.replicate 5 .yes) = .clear := by decide
example : check_f5323bec3bc2_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_f5323bec3bc2_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文
第二条　本条例适用于本市行政区域内海绵城市的规划、设计、建设、运营维护及其监督管理活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划、设计、建设、运营维护及其监督管理活动。」
-/
def domain_fe51e9f285c0_2 : Domain := ⟨"福建省", "南平市", "海绵城市的规划、设计、建设、运营维护及其监督管理活动", false⟩
def check_fe51e9f285c0_2 := route domain_fe51e9f285c0_2
theorem rule_fe51e9f285c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe51e9f285c0_2 p c fact other = .included ↔ territory domain_fe51e9f285c0_2 p c ∧
    fact domain_fe51e9f285c0_2.subject = .yes ∧ (domain_fe51e9f285c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe51e9f285c0_2 p c fact other
example : check_fe51e9f285c0_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_fe51e9f285c0_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe51e9f285c0_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文
第二条　本市行政区域内革命旧址的保护、管理和利用，适用本条例。
地域和事项 · 「本市行政区域内革命旧址的保护、管理和利用，适用本条例。」
-/
def domain_d39b0398f916_2 : Domain := ⟨"福建省", "南平市", "革命旧址的保护、管理和利用", false⟩
def check_d39b0398f916_2 := route domain_d39b0398f916_2
theorem rule_d39b0398f916_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d39b0398f916_2 p c fact other = .included ↔ territory domain_d39b0398f916_2 p c ∧
    fact domain_d39b0398f916_2.subject = .yes ∧ (domain_d39b0398f916_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d39b0398f916_2 p c fact other
example : check_d39b0398f916_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_d39b0398f916_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d39b0398f916_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文
第二条　本办法适用于本市行政区域内饮用水水源的保护和管理活动。
本办法所称的饮用水水源，是指现用、备用城乡集中式供水的地表水水源和地下水水源。
前款所称的集中式供水，是指通过公共供水系统向城乡居民提供生活饮用水的供水方式。
地域和事项 · 「本办法适用于本市行政区域内饮用水水源的保护和管理活动。」
-/
def domain_a11bec652210_2 : Domain := ⟨"福建省", "南平市", "饮用水水源的保护和管理活动", false⟩
def check_a11bec652210_2 := route domain_a11bec652210_2
theorem rule_a11bec652210_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a11bec652210_2 p c fact other = .included ↔ territory domain_a11bec652210_2 p c ∧
    fact domain_a11bec652210_2.subject = .yes ∧ (domain_a11bec652210_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a11bec652210_2 p c fact other
example : check_a11bec652210_2 "福建省" "南平市" (fun _ => .yes) .no = .included := by decide
example : check_a11bec652210_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a11bec652210_2 "福建省" "南平市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文
第十一条　严格保护地下水水源。有下列情形之一的，不得开采地下水作为饮用水水源：
（一）可以利用地表水供水的；
（二）在地下水超采区域内的；
（三）在建筑物或者构筑物安全保护范围内的；
（四）容易造成地下水污染的。
开采地下水作为饮用水水源的，应当遵守国家和省有关地下水勘查、开采和保护规定。
列举情形之一 · 「有下列情形之一的，不得开采地下水作为饮用水水源：」
-/
def check_a11bec652210_11 := review .alternative 4
theorem rule_a11bec652210_11 (xs : List Item) :
    check_a11bec652210_11 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a11bec652210_11 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a11bec652210_11 (List.replicate 4 .no) = .clear := by decide
example : check_a11bec652210_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_a11bec652210_11 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
