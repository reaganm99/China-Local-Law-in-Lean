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

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文
第二条　本条例适用于本市行政区域内的人才引进与培养、评价与使用、激励与保障等工作。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献，能力和素质较高的劳动者。
地域和事项 · 「本条例适用于本市行政区域内的人才引进与培养、评价与使用、激励与保障等工作。」
-/
def domain_cfb2d66d102a_2 : Domain := ⟨"浙江省", "绍兴市", "的人才引进与培养、评价与使用、激励与保障等工作", false⟩
def check_cfb2d66d102a_2 := route domain_cfb2d66d102a_2
theorem rule_cfb2d66d102a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cfb2d66d102a_2 p c fact other = .included ↔ territory domain_cfb2d66d102a_2 p c ∧
    fact domain_cfb2d66d102a_2.subject = .yes ∧ (domain_cfb2d66d102a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cfb2d66d102a_2 p c fact other
example : check_cfb2d66d102a_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_cfb2d66d102a_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cfb2d66d102a_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第二条　本市行政区域内地铁、轻轨、市域快速轨道等城市轨道交通的规划、建设、运营及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内地铁、轻轨、市域快速轨道等城市轨道交通的规划、建设、运营及其监督管理活动，适用本条例。」
-/
def domain_1cd8e404c84f_2 : Domain := ⟨"浙江省", "绍兴市", "地铁、轻轨、市域快速轨道等城市轨道交通的规划、建设、运营及其监督管理活动", false⟩
def check_1cd8e404c84f_2 := route domain_1cd8e404c84f_2
theorem rule_1cd8e404c84f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1cd8e404c84f_2 p c fact other = .included ↔ territory domain_1cd8e404c84f_2 p c ∧
    fact domain_1cd8e404c84f_2.subject = .yes ∧ (domain_1cd8e404c84f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1cd8e404c84f_2 p c fact other
example : check_1cd8e404c84f_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_1cd8e404c84f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1cd8e404c84f_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第三十四条　禁止下列危害或者可能危害城市轨道交通运营安全的行为：
（一）拦截列车或者阻断列车运行；
（二）强行上下车；
（三）擅自操作有警示标志的按钮、开关装置，在非紧急状态下动用紧急或者安全装置；
（四）妨碍或者破坏车门、站台门；
（五）擅自进入控制室、车辆驾驶室、轨道、桥梁、隧道、通风亭等禁入区域；
（六）攀爬、翻越隔离围墙、护栏、护网、闸机、列车等城市轨道交通设施；
（七）在城市轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（八）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（九）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十）在地面线路或者高架线路两侧各一百米范围内升放风筝、气球、航空模型、无人机等空飘物和低空飞行器；
（十一）在轨道上放置、丢弃物品，向列车、工程车、轨道、通风亭、接触网等城市轨道交通设施投掷物品；
（十二）在城市轨道交通线路两侧修建影响行车视线的建筑物、构筑物或者种植有碍行车视线的植物；
（十三）在车站、列车、通风亭等城市轨道交通设施内吸烟、用火；
（十四）在运行的自动扶梯上逆行；
（十五）其他影响城市轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害或者可能危害城市轨道交通运营安全的行为：」
-/
def check_1cd8e404c84f_34 := review .prohibition 15
theorem rule_1cd8e404c84f_34 (xs : List Item) :
    check_1cd8e404c84f_34 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_1cd8e404c84f_34 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_1cd8e404c84f_34 (List.replicate 15 .no) = .clear := by decide
example : check_1cd8e404c84f_34 (List.replicate 15 .unknown) = .pending := by decide
example : check_1cd8e404c84f_34 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_94a8a79196ed_2 : Domain := ⟨"浙江省", "绍兴市", "大气污染防治及其监督管理活动", false⟩
def check_94a8a79196ed_2 := route domain_94a8a79196ed_2
theorem rule_94a8a79196ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94a8a79196ed_2 p c fact other = .included ↔ territory domain_94a8a79196ed_2 p c ∧
    fact domain_94a8a79196ed_2.subject = .yes ∧ (domain_94a8a79196ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94a8a79196ed_2 p c fact other
example : check_94a8a79196ed_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_94a8a79196ed_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94a8a79196ed_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文
第二条　本市行政区域内大运河世界文化遗产的保护、管理和利用，适用本条例。
本条例所称大运河世界文化遗产包括：
（一）浙东运河河道：西兴运河（钱清顾家荡至迎恩门段）、绍兴环城河、城内运河（迎恩门至都泗门之间的上大路河、萧山街河、蕺山河香桥至长桥段、都泗河）、山阴故水道（都泗门至曹娥老坝底）、虞余运河（百官赵家坝至五夫长坝段）等；
（二）遗产点：古纤道（钱清板桥至柯桥上谢桥）、八字桥、八字桥历史文化街区。
大运河沿线具有保护价值的运河聚落遗产、运河水利工程与航运设施遗产、文物遗存以及运河生态与景观环境等大运河其他遗产要素，依照本条例予以保护。国家、省有关法律法规已有规定的，从其规定。
地域和事项 · 「本市行政区域内大运河世界文化遗产的保护、管理和利用，适用本条例。」
-/
def domain_635aa00eeb3c_2 : Domain := ⟨"浙江省", "绍兴市", "大运河世界文化遗产的保护、管理和利用", false⟩
def check_635aa00eeb3c_2 := route domain_635aa00eeb3c_2
theorem rule_635aa00eeb3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_635aa00eeb3c_2 p c fact other = .included ↔ territory domain_635aa00eeb3c_2 p c ∧
    fact domain_635aa00eeb3c_2.subject = .yes ∧ (domain_635aa00eeb3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_635aa00eeb3c_2 p c fact other
example : check_635aa00eeb3c_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_635aa00eeb3c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_635aa00eeb3c_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文
第二条　本市行政区域内开展居家养老服务及其监督管理工作，适用本条例。
本条例所称居家养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益互助服务共同组成的，为居家老年人提供的养老服务。
地域和事项 · 「本市行政区域内开展居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_289913d1a614_2 : Domain := ⟨"浙江省", "绍兴市", "开展居家养老服务及其监督管理工作", false⟩
def check_289913d1a614_2 := route domain_289913d1a614_2
theorem rule_289913d1a614_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_289913d1a614_2 p c fact other = .included ↔ territory domain_289913d1a614_2 p c ∧
    fact domain_289913d1a614_2.subject = .yes ∧ (domain_289913d1a614_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_289913d1a614_2 p c fact other
example : check_289913d1a614_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_289913d1a614_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_289913d1a614_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二条　本规定适用于本市行政区域内城市建成区、镇建成区和省级以上经济开发区（工业园区）以及各区、县（市）人民政府划定并公布的其他实行城市化管理的区域。
地域和事项 · 「本规定适用于本市行政区域内城市建成区、镇建成区和省级以上经济开发区（工业园区）以及各区、县（市）人民政府划定并公布的其他实行城市化管理的区域。」
-/
def domain_a1d6f6b3aecc_2 : Domain := ⟨"浙江省", "绍兴市", "城市建成区、镇建成区和省级以上经济开发区（工业园区）以及各区、县（市）人民政府划定并公布的其他实行城市化管理的区域", false⟩
def check_a1d6f6b3aecc_2 := route domain_a1d6f6b3aecc_2
theorem rule_a1d6f6b3aecc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1d6f6b3aecc_2 p c fact other = .included ↔ territory domain_a1d6f6b3aecc_2 p c ∧
    fact domain_a1d6f6b3aecc_2.subject = .yes ∧ (domain_a1d6f6b3aecc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1d6f6b3aecc_2 p c fact other
example : check_a1d6f6b3aecc_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_a1d6f6b3aecc_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1d6f6b3aecc_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_77715e9478cf_2 : Domain := ⟨"浙江省", "绍兴市", "的文明行为促进工作", false⟩
def check_77715e9478cf_2 := route domain_77715e9478cf_2
theorem rule_77715e9478cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_77715e9478cf_2 p c fact other = .included ↔ territory domain_77715e9478cf_2 p c ∧
    fact domain_77715e9478cf_2.subject = .yes ∧ (domain_77715e9478cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_77715e9478cf_2 p c fact other
example : check_77715e9478cf_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_77715e9478cf_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_77715e9478cf_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第二条　本条例适用于本市行政区域内水资源保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内水资源保护及其监督管理活动。」
-/
def domain_28af1bb4ab61_2 : Domain := ⟨"浙江省", "绍兴市", "水资源保护及其监督管理活动", false⟩
def check_28af1bb4ab61_2 := route domain_28af1bb4ab61_2
theorem rule_28af1bb4ab61_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28af1bb4ab61_2 p c fact other = .included ↔ territory domain_28af1bb4ab61_2 p c ∧
    fact domain_28af1bb4ab61_2.subject = .yes ∧ (domain_28af1bb4ab61_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28af1bb4ab61_2 p c fact other
example : check_28af1bb4ab61_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_28af1bb4ab61_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28af1bb4ab61_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第九条　申请取水或者新增取水的项目有下列情形之一的，水行政主管部门不予批准其申请：
（一）在地下水禁采区取用地下水的；
（二）在取水许可总量已经达到取水许可控制总量的地区增加取水量的；
（三）可能对水功能区水域使用功能造成重大损害的；
（四）取水、退水布局不合理的；
（五）城市公共供水管网能够满足用水需要时，建设项目自备取水设施取用地下水的；
（六）可能对第三者或者社会公共利益产生重大损害的；
（七）属于备案项目，未报送备案的；
（八）法律、行政法规规定的其他情形。
发展和改革、经济和信息化等行政主管部门制定产业政策、投资项目指导目录时，应当综合考虑水资源条件和水污染防治要求，将耗水量大（不符合行业用水定额标准）或者严重污染水环境的项目列入负面清单。
列举情形之一 · 「申请取水或者新增取水的项目有下列情形之一的，水行政主管部门不予批准其申请：」
-/
def check_28af1bb4ab61_9 := review .alternative 8
theorem rule_28af1bb4ab61_9 (xs : List Item) :
    check_28af1bb4ab61_9 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_28af1bb4ab61_9 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_28af1bb4ab61_9 (List.replicate 8 .no) = .clear := by decide
example : check_28af1bb4ab61_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_28af1bb4ab61_9 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十一条　有下列情形之一的，市人民政府应当对下级人民政府及有关部门主要负责人进行问责：
（一）不执行水资源保护法律、法规、规章；
（二）未在规定期限内完成水资源保护重点任务；
（三）对辖区内发生重大水污染事件和其他涉及水资源保护的公共事件处置不力。
市水行政主管部门会同有关部门对落实水资源保护工作不力的县（市、区）人民政府和有关市级部门，可以要求其说明情况，提出整改措施，并督促落实。
列举情形之一 · 「有下列情形之一的，市人民政府应当对下级人民政府及有关部门主要负责人进行问责：」
-/
def check_28af1bb4ab61_31 := review .alternative 3
theorem rule_28af1bb4ab61_31 (xs : List Item) :
    check_28af1bb4ab61_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_28af1bb4ab61_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_28af1bb4ab61_31 (List.replicate 3 .no) = .clear := by decide
example : check_28af1bb4ab61_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_28af1bb4ab61_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文
第二条　本市行政区域内浙东唐诗之路文化资源的保护、利用及其监督管理等活动，适用本条例。
本条例所称浙东唐诗之路文化资源，是指本市与浙东唐诗之路相关的，具有历史、文学、艺术、科学、经济、生态等价值的物质和非物质文化资源。
法律、法规对属于浙东唐诗之路文化资源的文物、非物质文化遗产、历史文化名城名镇名村、历史文化街区和历史建筑、传统村落、风景名胜区等已有规定的，从其规定。
地域和事项 · 「本市行政区域内浙东唐诗之路文化资源的保护、利用及其监督管理等活动，适用本条例。」
-/
def domain_4f57cfc90048_2 : Domain := ⟨"浙江省", "绍兴市", "浙东唐诗之路文化资源的保护、利用及其监督管理等活动", false⟩
def check_4f57cfc90048_2 := route domain_4f57cfc90048_2
theorem rule_4f57cfc90048_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f57cfc90048_2 p c fact other = .included ↔ territory domain_4f57cfc90048_2 p c ∧
    fact domain_4f57cfc90048_2.subject = .yes ∧ (domain_4f57cfc90048_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f57cfc90048_2 p c fact other
example : check_4f57cfc90048_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_4f57cfc90048_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f57cfc90048_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第二条　本市行政区域内的物业管理、使用及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内的物业管理、使用及其监督管理工作，适用本条例。」
-/
def domain_c234ef54cf3c_2 : Domain := ⟨"浙江省", "绍兴市", "的物业管理、使用及其监督管理工作", false⟩
def check_c234ef54cf3c_2 := route domain_c234ef54cf3c_2
theorem rule_c234ef54cf3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c234ef54cf3c_2 p c fact other = .included ↔ territory domain_c234ef54cf3c_2 p c ∧
    fact domain_c234ef54cf3c_2.subject = .yes ∧ (domain_c234ef54cf3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c234ef54cf3c_2 p c fact other
example : check_c234ef54cf3c_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_c234ef54cf3c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c234ef54cf3c_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二条　本市行政区域内电梯的选型配置、制造、安装、改造、修理、使用、维护保养、检验检测、应急救援及安全监督管理等活动，适用本规定。
本规定所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的选型配置、制造、安装、改造、修理、使用、维护保养、检验检测、应急救援及安全监督管理等活动，适用本规定。」
-/
def domain_34aa106691ef_2 : Domain := ⟨"浙江省", "绍兴市", "电梯的选型配置、制造、安装、改造、修理、使用、维护保养、检验检测、应急救援及安全监督管理等活动", false⟩
def check_34aa106691ef_2 := route domain_34aa106691ef_2
theorem rule_34aa106691ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34aa106691ef_2 p c fact other = .included ↔ territory domain_34aa106691ef_2 p c ∧
    fact domain_34aa106691ef_2.subject = .yes ∧ (domain_34aa106691ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34aa106691ef_2 p c fact other
example : check_34aa106691ef_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_34aa106691ef_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34aa106691ef_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第九条　电梯有下列情形之一的，电梯使用单位或者电梯所有权人可以委托电梯检验、检测机构对电梯进行安全评估：
（一）整机使用年限超过十五年或者主要零部件达到设计使用年限的；
（二）因故障导致人员死亡或者严重人身伤害的；
（三）故障频率高影响正常使用的；
（四）曾遭受水浸、火灾、雷击等灾害影响的；
（五）其他情形需要安全评估的。
电梯安全评估结论应当作为是否继续使用电梯或者对电梯进行修理、改造、更新的参考。
电梯存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用单位应当依法履行报废义务，采取必要措施消除电梯使用功能，并向原登记的市场监督管理部门办理使用登记证书注销手续。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位或者电梯所有权人可以委托电梯检验、检测机构对电梯进行安全评估：」
-/
def check_34aa106691ef_9 := review .alternative 5
theorem rule_34aa106691ef_9 (xs : List Item) :
    check_34aa106691ef_9 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_34aa106691ef_9 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_34aa106691ef_9 (List.replicate 5 .no) = .clear := by decide
example : check_34aa106691ef_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_34aa106691ef_9 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第十四条　物业服务人作为住宅电梯使用单位的，除履行本法第十三条规定的义务外，还应当遵守下列规定：
（一）在物业管理区域的显著位置及时公开电梯重大修理、改造、更新、维护保养等经费使用和电梯相关商业广告收支等共有收益收支情况；
（二）电梯发生故障影响正常使用，或者经检验、检测存在事故隐患的，及时向业主或者业主委员会报告，并及时组织修理；
（三）非电梯故障等安全原因，不得擅自停用住宅电梯或者限制业主乘用电梯；
（四）接受业主委员会、义务监督员、业主对电梯使用管理、维护保养、费用收支等事项的监督。
分项义务 · 「物业服务人作为住宅电梯使用单位的，除履行本法第十三条规定的义务外，还应当遵守下列规定：」
-/
def check_34aa106691ef_14 := review .obligation 4
theorem rule_34aa106691ef_14 (xs : List Item) :
    check_34aa106691ef_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_34aa106691ef_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_34aa106691ef_14 (List.replicate 4 .yes) = .clear := by decide
example : check_34aa106691ef_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_34aa106691ef_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文
第二条　本市行政区域内知识产权的保护、促进以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本市行政区域内知识产权的保护、促进以及相关活动，适用本条例。」
-/
def domain_aeebc9a1b2d1_2 : Domain := ⟨"浙江省", "绍兴市", "知识产权的保护、促进以及相关活动", false⟩
def check_aeebc9a1b2d1_2 := route domain_aeebc9a1b2d1_2
theorem rule_aeebc9a1b2d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aeebc9a1b2d1_2 p c fact other = .included ↔ territory domain_aeebc9a1b2d1_2 p c ∧
    fact domain_aeebc9a1b2d1_2.subject = .yes ∧ (domain_aeebc9a1b2d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aeebc9a1b2d1_2 p c fact other
example : check_aeebc9a1b2d1_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_aeebc9a1b2d1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aeebc9a1b2d1_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文
第二条　本市行政区域内的越剧保护、传承、发展及其保障、监督等活动，适用本条例。
本条例所称越剧，是指发源于本市嵊州，以嵊州方言和民间音乐为渊源，汲取昆曲、话剧、绍剧等多种艺术精华，表演以唱为主、长于抒情，由众多流派呈现的传统戏曲剧种。
地域和事项 · 「本市行政区域内的越剧保护、传承、发展及其保障、监督等活动，适用本条例。」
-/
def domain_da67583dbcee_2 : Domain := ⟨"浙江省", "绍兴市", "的越剧保护、传承、发展及其保障、监督等活动", false⟩
def check_da67583dbcee_2 := route domain_da67583dbcee_2
theorem rule_da67583dbcee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da67583dbcee_2 p c fact other = .included ↔ territory domain_da67583dbcee_2 p c ∧
    fact domain_da67583dbcee_2.subject = .yes ∧ (domain_da67583dbcee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da67583dbcee_2 p c fact other
example : check_da67583dbcee_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_da67583dbcee_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da67583dbcee_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第三十一条　绍兴老字号市场主体具有下列情形之一的，由所在地县（市、区）商务主管部门向市商务主管部门提出取消绍兴老字号称号的书面建议，市商务主管部门应当会同相关部门审核认定后取消绍兴老字号称号并向社会公布：
（一）通过提供虚假资料等方式骗取绍兴老字号称号的；
（二）发生严重损害消费者合法权益事件的；
（三）出现重大质量问题或者发生重大生产安全事故的；
（四）严重侵害他人知识产权的；
（五）严重扰乱市场秩序等其他严重违法行为的。
依照前款规定被取消绍兴老字号称号的，自取消决定作出之日起两个申报周期内不得再次申报绍兴老字号。
列举情形之一 · 「绍兴老字号市场主体具有下列情形之一的，由所在地县（市、区）商务主管部门向市商务主管部门提出取消绍兴老字号称号的书面建议，市商务主管部门应当会同相关部门审核认定后取消绍兴老字号称号并向社会公布：」
-/
def check_bb72ebc40a63_31 := review .alternative 5
theorem rule_bb72ebc40a63_31 (xs : List Item) :
    check_bb72ebc40a63_31 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bb72ebc40a63_31 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bb72ebc40a63_31 (List.replicate 5 .no) = .clear := by decide
example : check_bb72ebc40a63_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_bb72ebc40a63_31 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
