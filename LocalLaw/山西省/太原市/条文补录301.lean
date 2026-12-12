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

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文
第十二条　新建中小学校、幼儿园规模及生均占地面积，应当符合下列规定：
（一）城区每千人口按七十名、县（市）人民政府所在地每千人口按六十名小学生计算配建相应规模小学，生均占地面积不低于二十平方米，服务半径为五百至八百米；
（二）城区每千人口按七十名、县（市）人民政府所在地每千人口按六十名中学生计算配建相应规模中学，生均占地面积不低于二十平方米，初中服务半径为一千至一千五百米；
（三）城区和县（市）人民政府所在地每千人口按四十名学龄前儿童计算配建相应规模幼儿园，生均占地面积不低于十一平方米。
普通高中（含完全中学）和中等职业学校的规模及生均占地面积按照国家有关标准执行。
因用地环境限制无法满足上述用地要求的，个别中小学校、幼儿园的生均占地面积可以按照实际情况确定，但是必须满足教学功能要求。
分项义务 · 「新建中小学校、幼儿园规模及生均占地面积，应当符合下列规定：」
-/
def check_664e89766914_12 := review .obligation 3
theorem rule_664e89766914_12 (xs : List Item) :
    check_664e89766914_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_664e89766914_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_664e89766914_12 (List.replicate 3 .yes) = .clear := by decide
example : check_664e89766914_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_664e89766914_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文
第二条　本办法适用于本市行政区域内中小学校教学用地的管理和保护。
本办法所称中小学校包括全日制普通中学校、中等职业（专业）学校和小学校。
本办法所称中小学校教学用地是指学校的建筑用地、运动场地、绿化用地和规划预留的教学用地。
地域和事项 · 「本办法适用于本市行政区域内中小学校教学用地的管理和保护。」
-/
def domain_22dbd4157278_2 : Domain := ⟨"山西省", "太原市", "中小学校教学用地的管理和保护", false⟩
def check_22dbd4157278_2 := route domain_22dbd4157278_2
theorem rule_22dbd4157278_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22dbd4157278_2 p c fact other = .included ↔ territory domain_22dbd4157278_2 p c ∧
    fact domain_22dbd4157278_2.subject = .yes ∧ (domain_22dbd4157278_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22dbd4157278_2 p c fact other
example : check_22dbd4157278_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_22dbd4157278_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22dbd4157278_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文
第八条　结建人防工程，建设单位应当遵循下列规定：
（一）十层以上的民用建筑，按照不低于地面首层建筑面积修建防护级别为六级以上的防空地下室；
（二）除前项规定以外的其他民用建筑，一次性规划地面总建筑面积在二千平方米以上的，按照不低于地面建筑总面积的百分之五修建防护级别为六级以上的防空地下室。
分项义务 · 「结建人防工程，建设单位应当遵循下列规定：」
-/
def check_3e9bd1489c3a_8 := review .obligation 2
theorem rule_3e9bd1489c3a_8 (xs : List Item) :
    check_3e9bd1489c3a_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_3e9bd1489c3a_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_3e9bd1489c3a_8 (List.replicate 2 .yes) = .clear := by decide
example : check_3e9bd1489c3a_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_3e9bd1489c3a_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文
第二条　本办法适用于本市行政区域内国有企业、集体企业以及国家控股和集体控股企业。
地域和事项 · 「本办法适用于本市行政区域内国有企业、集体企业以及国家控股和集体控股企业。」
-/
def domain_ed16f8c80978_2 : Domain := ⟨"山西省", "太原市", "国有企业、集体企业以及国家控股和集体控股企业", false⟩
def check_ed16f8c80978_2 := route domain_ed16f8c80978_2
theorem rule_ed16f8c80978_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed16f8c80978_2 p c fact other = .included ↔ territory domain_ed16f8c80978_2 p c ∧
    fact domain_ed16f8c80978_2.subject = .yes ∧ (domain_ed16f8c80978_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed16f8c80978_2 p c fact other
example : check_ed16f8c80978_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_ed16f8c80978_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed16f8c80978_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_9910a0d76cfa_2 : Domain := ⟨"山西省", "太原市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_9910a0d76cfa_2 := route domain_9910a0d76cfa_2
theorem rule_9910a0d76cfa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9910a0d76cfa_2 p c fact other = .included ↔ territory domain_9910a0d76cfa_2 p c ∧
    fact domain_9910a0d76cfa_2.subject = .yes ∧ (domain_9910a0d76cfa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9910a0d76cfa_2 p c fact other
example : check_9910a0d76cfa_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_9910a0d76cfa_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9910a0d76cfa_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文
第二条　本市行政区域内进行体育设施的规划、建设、管理、保护和使用，适用本办法。
地域和事项 · 「本市行政区域内进行体育设施的规划、建设、管理、保护和使用，适用本办法。」
-/
def domain_4d6bf2d4a39f_2 : Domain := ⟨"山西省", "太原市", "进行体育设施的规划、建设、管理、保护和使用", false⟩
def check_4d6bf2d4a39f_2 := route domain_4d6bf2d4a39f_2
theorem rule_4d6bf2d4a39f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d6bf2d4a39f_2 p c fact other = .included ↔ territory domain_4d6bf2d4a39f_2 p c ∧
    fact domain_4d6bf2d4a39f_2.subject = .yes ∧ (domain_4d6bf2d4a39f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d6bf2d4a39f_2 p c fact other
example : check_4d6bf2d4a39f_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_4d6bf2d4a39f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d6bf2d4a39f_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文
第二条　在本市行政区域内进行专利转化活动，适用本办法。
地域和事项 · 「在本市行政区域内进行专利转化活动，适用本办法。」
-/
def domain_1a7ec86dc159_2 : Domain := ⟨"山西省", "太原市", "进行专利转化活动", false⟩
def check_1a7ec86dc159_2 := route domain_1a7ec86dc159_2
theorem rule_1a7ec86dc159_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a7ec86dc159_2 p c fact other = .included ↔ territory domain_1a7ec86dc159_2 p c ∧
    fact domain_1a7ec86dc159_2.subject = .yes ∧ (domain_1a7ec86dc159_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a7ec86dc159_2 p c fact other
example : check_1a7ec86dc159_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_1a7ec86dc159_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a7ec86dc159_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文
第六条　市、县（市、区）科技服务行政主管部门负责本行政区域内科技服务业的管理工作，履行下列职责：
（一）组织实施科技服务业发展规划；
（二）协调解决科技服务业发展中的问题；
（三）提供公共信息和咨询服务；
（四）对科技服务机构和组织进行分类指导；
（五）对科技服务机构和组织进行备案管理。
分项义务 · 「市、县（市、区）科技服务行政主管部门负责本行政区域内科技服务业的管理工作，履行下列职责：」
-/
def check_c37173d4ef99_6 := review .obligation 5
theorem rule_c37173d4ef99_6 (xs : List Item) :
    check_c37173d4ef99_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c37173d4ef99_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c37173d4ef99_6 (List.replicate 5 .yes) = .clear := by decide
example : check_c37173d4ef99_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_c37173d4ef99_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第二十九条　公园的园容管理应当符合下列要求：
（一）按照园林植物栽植和养护的技术规程，进行养护和管理，绿化植被长势良好；
（二）保持建筑、游乐、服务等设施完好；
（三）依法对古树名木、文物古迹、优秀近代建筑实行重点保护，并设置简介牌；
（四）保持环境整洁，环境卫生设施完好；
（五）保持水体清洁，符合观赏标准；
（六）噪声不得超过环境保护部门规定的标准；
（七）公园的各类牌示保持整洁完备，牌示上的文字图形规范、清晰。
分项义务 · 「公园的园容管理应当符合下列要求：」
-/
def check_22daefde6d10_29 := review .obligation 7
theorem rule_22daefde6d10_29 (xs : List Item) :
    check_22daefde6d10_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_22daefde6d10_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_22daefde6d10_29 (List.replicate 7 .yes) = .clear := by decide
example : check_22daefde6d10_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_22daefde6d10_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第三十条　公园的安全管理应当符合下列要求：
（一）有健全的安全管理制度；
（二）设备、设施的操作人员持证上岗；
（三）除老、幼、病、残者专用的非机动车外，其他车辆未经同意不得进入公园；
（四）公园建（构）筑物、高大游乐设施、公园制高点等安装防雷设备；
（五）有消防水源、消防设施，消防通道畅通；
（六）对设备、设施定期维护检查，保持完好、安全、有效；
（七）非游泳区、非滑冰区、防火区、禁烟区及其他游人禁止入内的区域设置明显的禁止标志。
分项义务 · 「公园的安全管理应当符合下列要求：」
-/
def check_22daefde6d10_30 := review .obligation 7
theorem rule_22daefde6d10_30 (xs : List Item) :
    check_22daefde6d10_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_22daefde6d10_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_22daefde6d10_30 (List.replicate 7 .yes) = .clear := by decide
example : check_22daefde6d10_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_22daefde6d10_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第四十条　公园内禁止下列行为：
（一）向湖面、水系、喷泉内排放污水，倾倒有毒有害物质；
（二）倾倒垃圾、渣土、流体废弃物，堆放物料；
（三）炸鱼、电鱼、网鱼或者在非钓鱼区垂钓；
（四）在非指定区域内游泳、滑冰、踢球；
（五）影响和威胁他人健康、人身安全的活动；
（六）损坏公园内建筑、雕塑、座椅、牌示及绿化、照明、健身、经营、安全、通讯、保洁等设施；
（七）恐吓、投打、伤害动物或者在非投喂区投喂动物；
（八）燃放烟花爆竹、焚烧枯枝落叶、燃烧物品；
（九）跨越围墙、栏杆，移动座椅、保洁设施，攀爬园林建筑和雕塑；
（十）攀折、刻划、钉栓、摇晃树木、采摘花果、采集种籽；
（十一）携带易燃易爆物品及其他危险品或者具有侵害性和易传播疾病的宠物入园；
（十二）随地吐痰、便溺，乱丢果皮（核）、烟头、口香糖等废弃物；
（十三）在树木、建（构）筑物等各类设施上涂抹、悬挂张贴以及散发各类广告宣传品；
（十四）算命、看相等迷信活动；
（十五）强行兜售物品；
（十六）影响园容和游览秩序的其他行为。
分项禁止 · 「公园内禁止下列行为：」
-/
def check_22daefde6d10_40 := review .prohibition 16
theorem rule_22daefde6d10_40 (xs : List Item) :
    check_22daefde6d10_40 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_22daefde6d10_40 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_22daefde6d10_40 (List.replicate 16 .no) = .clear := by decide
example : check_22daefde6d10_40 (List.replicate 16 .unknown) = .pending := by decide
example : check_22daefde6d10_40 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文
第八条　一级保护区为重点保护区，其范围：
汾河渗漏段：由泉域西边界汾河扫石—上兰村的峡谷河段及其两侧各一公里范围内；
兰村—西张水源区：主要为兰村及西张水源地分布区，其边界北东部由五梯-西村-南翟村-西留-赵道峪-新店-中涧河；南部三给地垒以北，由三给-古城-中涧河；西部边山断裂带由五梯-上兰村-大留-西张-岗城-小石河；
北山、东山山前断裂带：包括枣沟水源地，其范围为沿断裂带两侧各一公里。北山断裂带由五梯-杨家井-西高庄-南塔地；东山断裂带由南塔地-峰西-中涧河。
在一级保护区内，不得从事下列行为：
（一）采煤、开矿、开山采石；
（二）擅自打井、挖泉、截流、引水；
（三）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）排放、倾倒工业废水、生活污水；
（五）将已污染含水层与未污染含水层的地下水混合开采；
（六）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（七）法律、法规禁止从事的其他行为。
前款第六项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入泉域重点保护区，经专家充分论证采取严格保护措施后不会对泉域水资源造成污染和影响，由省人民政府水行政主管部门决定批准的除外。
分项禁止 · 「在一级保护区内，不得从事下列行为：」
-/
def check_d37420083469_8 := review .prohibition 7
theorem rule_d37420083469_8 (xs : List Item) :
    check_d37420083469_8 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_d37420083469_8 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_d37420083469_8 (List.replicate 7 .no) = .clear := by decide
example : check_d37420083469_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_d37420083469_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第三条　公民在本市举行集会、游行、示威，必须向主管机关递交书面申请，并填写《集会、游行、示威申请表》，经审查批准后,方可举行。法律规定不需要申请的除外。
申请书中应当载明下列事项：
（一）举行集会、游行、示威的目的、方式、人数、标语、口号；
（二）集会、游行、示威的日期、起止时间、地点（包括集合地和解散地）、行进路线；
（三）集会、游行、示威负责人的姓名、性别、年龄、职业、居民身份证号码、工作单位、户籍所在地、电话号码；
（四）集会、游行、示威如使用机动车辆或者音响设备的，需载明车辆数、车型及牌照号码、驾驶员姓名、音响设备的种类、功率和数量；
（五）集会、游行、示威负责人认为需要说明的其他事项。
分项义务 · 「申请书中应当载明下列事项：」
-/
def check_833d1365f39a_3 := review .obligation 5
theorem rule_833d1365f39a_3 (xs : List Item) :
    check_833d1365f39a_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_833d1365f39a_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_833d1365f39a_3 (List.replicate 5 .yes) = .clear := by decide
example : check_833d1365f39a_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_833d1365f39a_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第二十二条　举行集会、游行、示威有下列情形之一的，执勤人民警察应当予以制止：
（一）未依法申请或者申请未获许可的；
（二）未按照公安机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；
（三）违反本规定第十九条、二十条、二十一条规定的；
（四）在行进中出现危害公共安全或者严重破坏社会秩序情况的。
有前款所列情形之一，不听制止的，人民警察现场负责人有权命令解散。对拒不解散的，人民警察现场负责人有权依据国家有关规定决定采取必要手段强行驱散，并对拒不服从的人员强行带离现场。
列举情形之一 · 「举行集会、游行、示威有下列情形之一的，执勤人民警察应当予以制止：」
-/
def check_833d1365f39a_22 := review .alternative 4
theorem rule_833d1365f39a_22 (xs : List Item) :
    check_833d1365f39a_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_833d1365f39a_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_833d1365f39a_22 (List.replicate 4 .no) = .clear := by decide
example : check_833d1365f39a_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_833d1365f39a_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文
第二十一条　在一般管理区域内饲养烈性犬只、大型犬只的，养犬人应当遵守下列规定：
（一）由完全民事行为能力人携带；
（二）实行圈养、拴养；
（三）外出束牵引带，牵引带长度不得超过1.2米；
（四）不得进入重点管理区域内；
（五）法律法规规定的其他情形。
分项义务 · 「在一般管理区域内饲养烈性犬只、大型犬只的，养犬人应当遵守下列规定：」
-/
def check_8d9d6755b5dc_21 := review .obligation 5
theorem rule_8d9d6755b5dc_21 (xs : List Item) :
    check_8d9d6755b5dc_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8d9d6755b5dc_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8d9d6755b5dc_21 (List.replicate 5 .yes) = .clear := by decide
example : check_8d9d6755b5dc_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_8d9d6755b5dc_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第二条　本市行政区域内养老机构的规划建设、机构设立、扶持发展、服务规范、运营管理和监督检查，适用本条例。
地域和事项 · 「本市行政区域内养老机构的规划建设、机构设立、扶持发展、服务规范、运营管理和监督检查，适用本条例。」
-/
def domain_b05487710c02_2 : Domain := ⟨"山西省", "太原市", "养老机构的规划建设、机构设立、扶持发展、服务规范、运营管理和监督检查", false⟩
def check_b05487710c02_2 := route domain_b05487710c02_2
theorem rule_b05487710c02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b05487710c02_2 p c fact other = .included ↔ territory domain_b05487710c02_2 p c ∧
    fact domain_b05487710c02_2.subject = .yes ∧ (domain_b05487710c02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b05487710c02_2 p c fact other
example : check_b05487710c02_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_b05487710c02_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b05487710c02_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文
第六条　农业行政主管部门在农业资源综合管理工作中应当履行下列职责：
（一）协调、监督、检查农业综合规划、区域规划和专业规划的实施；
（二）监督、检查重大开发项目、可持续发展影响评价内容的实施情况，并进行后期评估；
（三）协调在农业资源开发利用和保护管理方面的争议，并向人民政府提出处理意见。
分项义务 · 「农业行政主管部门在农业资源综合管理工作中应当履行下列职责：」
-/
def check_6b77e4da44fc_6 := review .obligation 3
theorem rule_6b77e4da44fc_6 (xs : List Item) :
    check_6b77e4da44fc_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6b77e4da44fc_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6b77e4da44fc_6 (List.replicate 3 .yes) = .clear := by decide
example : check_6b77e4da44fc_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b77e4da44fc_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文
第二条　本市行政区域内农民专业合作社的设立、经营、扶持、服务、管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农民专业合作社的设立、经营、扶持、服务、管理等活动，适用本条例。」
-/
def domain_e843eefbe43f_2 : Domain := ⟨"山西省", "太原市", "农民专业合作社的设立、经营、扶持、服务、管理等活动", false⟩
def check_e843eefbe43f_2 := route domain_e843eefbe43f_2
theorem rule_e843eefbe43f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e843eefbe43f_2 p c fact other = .included ↔ territory domain_e843eefbe43f_2 p c ∧
    fact domain_e843eefbe43f_2.subject = .yes ∧ (domain_e843eefbe43f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e843eefbe43f_2 p c fact other
example : check_e843eefbe43f_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_e843eefbe43f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e843eefbe43f_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文
第二条　本条例适用于本市行政区域内动物、动物产品的检疫及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内动物、动物产品的检疫及其监督管理等活动。」
-/
def domain_6db6170ec30e_2 : Domain := ⟨"山西省", "太原市", "动物、动物产品的检疫及其监督管理等活动", false⟩
def check_6db6170ec30e_2 := route domain_6db6170ec30e_2
theorem rule_6db6170ec30e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6db6170ec30e_2 p c fact other = .included ↔ territory domain_6db6170ec30e_2 p c ∧
    fact domain_6db6170ec30e_2.subject = .yes ∧ (domain_6db6170ec30e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6db6170ec30e_2 p c fact other
example : check_6db6170ec30e_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_6db6170ec30e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6db6170ec30e_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文
第二条　本市行政区域内促进博物馆发展以及相关保障、管理和服务等活动，适用本条例。
本条例所称博物馆，包括各类博物馆、纪念馆、展览馆、陈列馆等（以下统称博物馆）。
《博物馆条例》以及有关法律、行政法规、山西省人大及其常委会地方性法规等上位法对博物馆有规定的，适用上位法规定。
地域和事项 · 「本市行政区域内促进博物馆发展以及相关保障、管理和服务等活动，适用本条例。」
-/
def domain_d61fdf7a08d0_2 : Domain := ⟨"山西省", "太原市", "促进博物馆发展以及相关保障、管理和服务等活动", false⟩
def check_d61fdf7a08d0_2 := route domain_d61fdf7a08d0_2
theorem rule_d61fdf7a08d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d61fdf7a08d0_2 p c fact other = .included ↔ territory domain_d61fdf7a08d0_2 p c ∧
    fact domain_d61fdf7a08d0_2.subject = .yes ∧ (domain_d61fdf7a08d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d61fdf7a08d0_2 p c fact other
example : check_d61fdf7a08d0_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_d61fdf7a08d0_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d61fdf7a08d0_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第二条　本市行政区域内历史文化名城的规划、保护、利用等活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城的规划、保护、利用等活动及其监督管理，适用本条例。」
-/
def domain_0484d56bea63_2 : Domain := ⟨"山西省", "太原市", "历史文化名城的规划、保护、利用等活动及其监督管理", false⟩
def check_0484d56bea63_2 := route domain_0484d56bea63_2
theorem rule_0484d56bea63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0484d56bea63_2 p c fact other = .included ↔ territory domain_0484d56bea63_2 p c ∧
    fact domain_0484d56bea63_2.subject = .yes ∧ (domain_0484d56bea63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0484d56bea63_2 p c fact other
example : check_0484d56bea63_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_0484d56bea63_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0484d56bea63_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文
第二条　本条例适用于本市行政区域内新型墙体材料的研发、生产、销售、使用和监督管理活动。
本条例所称新型墙体材料，是指符合国家产业政策，具有资源综合利用、节约能源、保护土地和环境、改善建筑功能等特性，以非粘土为主要原料生产的，用于建筑物墙体的建材产品。
地域和事项 · 「本条例适用于本市行政区域内新型墙体材料的研发、生产、销售、使用和监督管理活动。」
-/
def domain_fa05841297a5_2 : Domain := ⟨"山西省", "太原市", "新型墙体材料的研发、生产、销售、使用和监督管理活动", false⟩
def check_fa05841297a5_2 := route domain_fa05841297a5_2
theorem rule_fa05841297a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa05841297a5_2 p c fact other = .included ↔ territory domain_fa05841297a5_2 p c ∧
    fact domain_fa05841297a5_2.subject = .yes ∧ (domain_fa05841297a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa05841297a5_2 p c fact other
example : check_fa05841297a5_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_fa05841297a5_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa05841297a5_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文
第二条　本条例适用于本市行政区域内古树名木的保护管理。
地域和事项 · 「本条例适用于本市行政区域内古树名木的保护管理。」
-/
def domain_0b4e1c458090_2 : Domain := ⟨"山西省", "太原市", "古树名木的保护管理", false⟩
def check_0b4e1c458090_2 := route domain_0b4e1c458090_2
theorem rule_0b4e1c458090_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b4e1c458090_2 p c fact other = .included ↔ territory domain_0b4e1c458090_2 p c ∧
    fact domain_0b4e1c458090_2.subject = .yes ∧ (domain_0b4e1c458090_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b4e1c458090_2 p c fact other
example : check_0b4e1c458090_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_0b4e1c458090_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b4e1c458090_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十九条　城乡建设档案管理机构应当遵守下列规定：
（一）馆库建设符合档案馆建设标准；
（二）配置适宜安全保存档案的专门库房，配备恒温、恒湿、防盗、防火、防虫、防磁、防尘、防有害生物和防污染等必要设施；
（三）需要永久保存的档案，采取光盘、磁盘及其他现代技术手段备份保存和保护；
（四）电子文件档案的存放，符合信息安全要求，具备载体存放环境，同时进行异地备份；
（五）建立档案资料信息库、目录库，汇编档案综合信息。
分项义务 · 「城乡建设档案管理机构应当遵守下列规定：」
-/
def check_3241ce50f9c9_19 := review .obligation 5
theorem rule_3241ce50f9c9_19 (xs : List Item) :
    check_3241ce50f9c9_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3241ce50f9c9_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3241ce50f9c9_19 (List.replicate 5 .yes) = .clear := by decide
example : check_3241ce50f9c9_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_3241ce50f9c9_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文
第二条　本市行政区域内城乡环境卫生设施的规划、建设、管理和维护，适用本条例。
地域和事项 · 「本市行政区域内城乡环境卫生设施的规划、建设、管理和维护，适用本条例。」
-/
def domain_a40f2a7cf73e_2 : Domain := ⟨"山西省", "太原市", "城乡环境卫生设施的规划、建设、管理和维护", false⟩
def check_a40f2a7cf73e_2 := route domain_a40f2a7cf73e_2
theorem rule_a40f2a7cf73e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a40f2a7cf73e_2 p c fact other = .included ↔ territory domain_a40f2a7cf73e_2 p c ∧
    fact domain_a40f2a7cf73e_2.subject = .yes ∧ (domain_a40f2a7cf73e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a40f2a7cf73e_2 p c fact other
example : check_a40f2a7cf73e_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_a40f2a7cf73e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a40f2a7cf73e_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文
第二条　本条例适用于本市行政区域内城乡社区建设、治理、服务等活动。
本条例所称城乡社区治理，是指在党的领导下，以城乡社区为基本单元，政府、居（村）民委员会、社会组织、居民等各类主体广泛参与，共同推进城乡社区高质量发展、高效能治理、高品质生活，建设人人有责、人人尽责、人人享有的社会治理共同体的活动。
地域和事项 · 「本条例适用于本市行政区域内城乡社区建设、治理、服务等活动。」
-/
def domain_d8e921adfebe_2 : Domain := ⟨"山西省", "太原市", "城乡社区建设、治理、服务等活动", false⟩
def check_d8e921adfebe_2 := route domain_d8e921adfebe_2
theorem rule_d8e921adfebe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8e921adfebe_2 p c fact other = .included ↔ territory domain_d8e921adfebe_2 p c ∧
    fact domain_d8e921adfebe_2.subject = .yes ∧ (domain_d8e921adfebe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8e921adfebe_2 p c fact other
example : check_d8e921adfebe_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_d8e921adfebe_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8e921adfebe_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文
第三条　城乡社区治理工作应当遵守下列原则：
（一）坚持党的领导，党建引领；
（二）坚持以人为本，为民服务；
（三）坚持社会主义核心价值观；
（四）坚持自治、法治、德治相结合；
（五）坚持共建、共治、共享；
（六）坚持城乡统筹、因地制宜。
分项义务 · 「城乡社区治理工作应当遵守下列原则：」
-/
def check_d8e921adfebe_3 := review .obligation 6
theorem rule_d8e921adfebe_3 (xs : List Item) :
    check_d8e921adfebe_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d8e921adfebe_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d8e921adfebe_3 (List.replicate 6 .yes) = .clear := by decide
example : check_d8e921adfebe_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_d8e921adfebe_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第三条　本条例适用于本市行政区域内城市供热的规划、建设、管理、经营和使用。
地域和事项 · 「本条例适用于本市行政区域内城市供热的规划、建设、管理、经营和使用。」
-/
def domain_0d7fe684ef23_3 : Domain := ⟨"山西省", "太原市", "城市供热的规划、建设、管理、经营和使用", false⟩
def check_0d7fe684ef23_3 := route domain_0d7fe684ef23_3
theorem rule_0d7fe684ef23_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d7fe684ef23_3 p c fact other = .included ↔ territory domain_0d7fe684ef23_3 p c ∧
    fact domain_0d7fe684ef23_3.subject = .yes ∧ (domain_0d7fe684ef23_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d7fe684ef23_3 p c fact other
example : check_0d7fe684ef23_3 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_0d7fe684ef23_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d7fe684ef23_3 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第十九条　在道路建设和地下管线新建、改建、扩建过程中，地下管线建设单位应当遵守下列规定：
（一）按照建设工期组织施工；
（二）向设计、施工单位提供地下管线现状资料；
（三）安排人员现场巡查；
（四）督促和检查测绘单位在地下管线覆土前完成跟踪测量工作；
（五）做好地下管线工程资料的收集和归档等工作。
分项义务 · 「在道路建设和地下管线新建、改建、扩建过程中，地下管线建设单位应当遵守下列规定：」
-/
def check_95e8e9156565_19 := review .obligation 5
theorem rule_95e8e9156565_19 (xs : List Item) :
    check_95e8e9156565_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95e8e9156565_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95e8e9156565_19 (List.replicate 5 .yes) = .clear := by decide
example : check_95e8e9156565_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_95e8e9156565_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第二十七条　非地下管线单位在建设时应当遵守下列规定：
（一）对于可能损害地下管线的建设工程，应当与地下管线产权单位或者管理单位签订保护协议，提出保护措施；
（二）对于可能涉及危险化学品管道的施工作业，施工前应当与有关单位，制定施工方案，明确安全责任，按照安全施工要求作业，禁止在情况不明时开挖作业；
（三）在施工过程中发现产权不明的地下管线，应当立即停止施工，采取保护措施，并查明地下管线产权单位或者管理单位。
分项义务 · 「非地下管线单位在建设时应当遵守下列规定：」
-/
def check_95e8e9156565_27 := review .obligation 3
theorem rule_95e8e9156565_27 (xs : List Item) :
    check_95e8e9156565_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_95e8e9156565_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_95e8e9156565_27 (List.replicate 3 .yes) = .clear := by decide
example : check_95e8e9156565_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_95e8e9156565_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第四十四条　综合管廊管理单位应当遵守下列规定：
（一）保持管廊整洁和通风良好；
（二）建立健全维护管理制度，做好监控和巡查等安全保障工作；
（三）统筹安排管线单位日常维护管理，配合和协助管线单位巡查、养护和维修管线；
（四）负责管廊内共用设施设备养护维修，建立工程维修档案，保证设施设备正常运转；
（五）管廊内发生险情时，采取紧急措施并及时通知管线单位进行抢修；
（六）保障管廊安全运行的其他规定。
分项义务 · 「综合管廊管理单位应当遵守下列规定：」
-/
def check_95e8e9156565_44 := review .obligation 6
theorem rule_95e8e9156565_44 (xs : List Item) :
    check_95e8e9156565_44 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_95e8e9156565_44 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_95e8e9156565_44 (List.replicate 6 .yes) = .clear := by decide
example : check_95e8e9156565_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_95e8e9156565_44 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第四十五条　综合管廊使用单位应当遵守下列规定：
（一）建立健全安全责任制度，配合管廊管理单位做好管廊安全运行工作；
（二）入廊管线的使用和维护执行相关安全技术规程；
（三）编制管廊管线维护计划，建立管线定期巡查制度，并接受管廊管理单位监督检查；
（四）在管廊内实施明火作业的，应当符合消防要求并制定施工方案；
（五）保障入廊管线安全的其他规定。
分项义务 · 「综合管廊使用单位应当遵守下列规定：」
-/
def check_95e8e9156565_45 := review .obligation 5
theorem rule_95e8e9156565_45 (xs : List Item) :
    check_95e8e9156565_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95e8e9156565_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95e8e9156565_45 (List.replicate 5 .yes) = .clear := by decide
example : check_95e8e9156565_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_95e8e9156565_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第六条　申请人申请办理房地产交易，应当遵守下列规定：
（一）申请人为自然人的，由其本人申请，并使用其法定身份证明上的姓名；
（二）申请人为法人的，由该法人申请，并使用其法定名称；
（三）申请人为其他组织的，由该组织申请，并使用其法定名称；
（四）申请人为共同共有人的，由共同共有人共同申请。
分项义务 · 「申请人申请办理房地产交易，应当遵守下列规定：」
-/
def check_e25811167d23_6 := review .obligation 4
theorem rule_e25811167d23_6 (xs : List Item) :
    check_e25811167d23_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e25811167d23_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e25811167d23_6 (List.replicate 4 .yes) = .clear := by decide
example : check_e25811167d23_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_e25811167d23_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第十四条　房地产开发企业预售商品房应当在房产管理部门办理商品房预售许可证。申请办理商品房预售许可证，应当符合下列条件：
（一）取得国有土地使用权证；
（二）取得建设工程规划许可证；
（三）取得建筑工程施工许可证；
（四）完成建筑物主体工程三分之一以上或者按提供预售的商品房计算，投入开发建设的资金达到工程建设总投资额的百分之二十五以上，并已经确定施工进度和竣工交付日期。
土地使用权已抵押经抵押权人同意的，可以预售。实现抵押权时，不得影响房屋买受人的权益。
在建工程抵押预售时，未经抵押权人同意，不得销售。
预售许可的最低规模以栋为单位，不得分层、分单元办理预售许可。
分项义务 · 「申请办理商品房预售许可证，应当符合下列条件：」
-/
def check_e25811167d23_14 := review .obligation 4
theorem rule_e25811167d23_14 (xs : List Item) :
    check_e25811167d23_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e25811167d23_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e25811167d23_14 (List.replicate 4 .yes) = .clear := by decide
example : check_e25811167d23_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_e25811167d23_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十三条　办理商品房所有权转移登记应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）初始登记的房屋所有权证；
（四）证明房屋所有权发生转让的材料；
（五）其他必要材料。
前款第四项所称材料，可以是商品房买卖合同、拆迁安置协议，或者其他证明房屋所有权发生转让的材料。
分项义务 · 「办理商品房所有权转移登记应当提交下列材料：」
-/
def check_e25811167d23_23 := review .obligation 5
theorem rule_e25811167d23_23 (xs : List Item) :
    check_e25811167d23_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e25811167d23_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e25811167d23_23 (List.replicate 5 .yes) = .clear := by decide
example : check_e25811167d23_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_e25811167d23_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十六条　办理存量房转让登记应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证；
（四）证明房屋所有权发生转让的材料；
（五）其他必要材料。
前款第四项所称材料，可以是买卖合同、互换合同、赠与合同、遗赠证明、继承证明、分割协议、合并协议、出资入股协议、人民法院或者仲裁委员会生效的法律文书，或者其他证明房屋所有权发生转让的材料。上述材料需要公证的应当进行公证。
分项义务 · 「办理存量房转让登记应当提交下列材料：」
-/
def check_e25811167d23_26 := review .obligation 5
theorem rule_e25811167d23_26 (xs : List Item) :
    check_e25811167d23_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e25811167d23_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e25811167d23_26 (List.replicate 5 .yes) = .clear := by decide
example : check_e25811167d23_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_e25811167d23_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第三十三条　办理房地产抵押登记，应当提供下列材料：
（一）当事人的身份证件或者主体资格证明；
（二）抵押登记申请书；
（三）主合同和抵押合同；
（四）房屋所有权证书，共有的房屋还应当提供其他共有人同意抵押的证明；
（五）可以证明房地产抵押价值的评估报告书或者其他材料；
（六）其他必要材料。
办理在建工程抵押还应当提供建设用地使用权证书、建设工程规划许可证等材料；同时抵押人应当按照有关规定到国土部门办理国有建设用地使用权抵押登记。
办理预购商品房抵押还应当提供预告登记证明，其预售的商品房未在在建工程已设定的抵押的范围。
办理最高额抵押还应当提交最高额抵押合同和一定期间将要连续发生的债权的合同或者其他登记原因证明材料。
分项义务 · 「办理房地产抵押登记，应当提供下列材料：」
-/
def check_e25811167d23_33 := review .obligation 6
theorem rule_e25811167d23_33 (xs : List Item) :
    check_e25811167d23_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e25811167d23_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e25811167d23_33 (List.replicate 6 .yes) = .clear := by decide
example : check_e25811167d23_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_e25811167d23_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第十条　城市桥梁竣工验收合格后，应当由建设单位在六个月内移交城市桥梁行政主管部门。建设单位移交城市桥梁，应当提交下列材料：
（一）建设工程规划许可证、施工许可证、施工图设计审查文件等城市桥梁建设前期有关档案；
（二）勘察、设计、施工、工程监理、质监等单位分别签署的质量合格文件及验收人员签署的竣工验收合格文件；
（三）工程质量保修书；
（四）城市桥梁检测评估机构出具的检测报告；
（五）投资主管部门出具的审查意见书；
（六）法律、法规规定的其他材料。
分项义务 · 「建设单位移交城市桥梁，应当提交下列材料：」
-/
def check_51625aff058f_10 := review .obligation 6
theorem rule_51625aff058f_10 (xs : List Item) :
    check_51625aff058f_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_51625aff058f_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_51625aff058f_10 (List.replicate 6 .yes) = .clear := by decide
example : check_51625aff058f_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_51625aff058f_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十条　使用桥下空间的单位或者个人应当遵守下列规定：
（一）按照约定的期限、面积和用途使用；
（二）配合城市桥梁管理机构进行城市桥梁日常养护维修、检测评估；
（三）桥下空间安装照明、给排水、护栏、岗亭等必要设施的，其设计方案应当事先经城市桥梁行政主管部门同意；
（四）桥下空间需要修建为道路或者有特殊养护、维修、建设需要的，桥下空间使用者应当配合；
（五）定期对桥下空间使用情况进行自查，维护城市桥梁安全。发现城市桥梁设施受损或者其他异常情况，应当及时采取有效措施，并向城市桥梁管理机构报告。
分项义务 · 「使用桥下空间的单位或者个人应当遵守下列规定：」
-/
def check_51625aff058f_30 := review .obligation 5
theorem rule_51625aff058f_30 (xs : List Item) :
    check_51625aff058f_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_51625aff058f_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_51625aff058f_30 (List.replicate 5 .yes) = .clear := by decide
example : check_51625aff058f_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_51625aff058f_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文
第二条　本市行政区域内大数据发展促进及其相关活动，适用本条例。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对其开发利用形成的新技术和新业态。
地域和事项 · 「本市行政区域内大数据发展促进及其相关活动，适用本条例。」
-/
def domain_6f42d9794473_2 : Domain := ⟨"山西省", "太原市", "大数据发展促进及其相关活动", false⟩
def check_6f42d9794473_2 := route domain_6f42d9794473_2
theorem rule_6f42d9794473_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f42d9794473_2 p c fact other = .included ↔ territory domain_6f42d9794473_2 p c ∧
    fact domain_6f42d9794473_2.subject = .yes ∧ (domain_6f42d9794473_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f42d9794473_2 p c fact other
example : check_6f42d9794473_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_6f42d9794473_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f42d9794473_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理。」
-/
def domain_a835eea91058_2 : Domain := ⟨"山西省", "太原市", "大气污染防治及其监督管理", false⟩
def check_a835eea91058_2 := route domain_a835eea91058_2
theorem rule_a835eea91058_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a835eea91058_2 p c fact other = .included ↔ territory domain_a835eea91058_2 p c ∧
    fact domain_a835eea91058_2.subject = .yes ∧ (domain_a835eea91058_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a835eea91058_2 p c fact other
example : check_a835eea91058_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_a835eea91058_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a835eea91058_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文
第二条　本条例适用于本市行政区域内学校的安全保障与风险防范、学校安全教育与管理、应急处置与事故处理等相关工作。
本条例所称学校，包括幼儿园、普通中小学校、中等职业学校、特殊教育学校和专门学校。
本条例所称学生，包括前款所列学校的幼儿和学生。
本条例所称学校安全，包括学校及其周边和学校组织的校外活动中学生和教职员工的人身、财产安全以及学校的教育教学秩序。
地域和事项 · 「本条例适用于本市行政区域内学校的安全保障与风险防范、学校安全教育与管理、应急处置与事故处理等相关工作。」
-/
def domain_be0e44880a10_2 : Domain := ⟨"山西省", "太原市", "学校的安全保障与风险防范、学校安全教育与管理、应急处置与事故处理等相关工作", false⟩
def check_be0e44880a10_2 := route domain_be0e44880a10_2
theorem rule_be0e44880a10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be0e44880a10_2 p c fact other = .included ↔ territory domain_be0e44880a10_2 p c ∧
    fact domain_be0e44880a10_2.subject = .yes ∧ (domain_be0e44880a10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be0e44880a10_2 p c fact other
example : check_be0e44880a10_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_be0e44880a10_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be0e44880a10_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文
第四十三条　学校教职员工在教育教学活动中应当遵守下列规定：
（一）遵守法律、法规、规章和学校制度、教学规范，恪守职业道德，履行岗位职责；
（二）尊重学生人格尊严，不得对学生实施侮辱、体罚、变相体罚或者其他侵害人格尊严的行为；
（三）发现学生行为具有危险性或者存在身心异常情况时，应当及时采取告诫、制止、保护等相应措施，并及时报告学校，告知监护人；
（四）在工作岗位上遇到紧急情况时，应当优先保护学生人身安全，不得擅离职守；
（五）其他应当遵守的安全规定。
分项义务 · 「学校教职员工在教育教学活动中应当遵守下列规定：」
-/
def check_be0e44880a10_43 := review .obligation 5
theorem rule_be0e44880a10_43 (xs : List Item) :
    check_be0e44880a10_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_be0e44880a10_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_be0e44880a10_43 (List.replicate 5 .yes) = .clear := by decide
example : check_be0e44880a10_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_be0e44880a10_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营、服务和管理活动。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营、服务和管理活动。」
-/
def domain_3d90e3285a65_2 : Domain := ⟨"山西省", "太原市", "客运出租汽车的经营、服务和管理活动", false⟩
def check_3d90e3285a65_2 := route domain_3d90e3285a65_2
theorem rule_3d90e3285a65_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d90e3285a65_2 p c fact other = .included ↔ territory domain_3d90e3285a65_2 p c ∧
    fact domain_3d90e3285a65_2.subject = .yes ∧ (domain_3d90e3285a65_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d90e3285a65_2 p c fact other
example : check_3d90e3285a65_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_3d90e3285a65_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d90e3285a65_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十六条　客运出租汽车驾驶员应当具备下列条件：
（一）取得符合准驾车型的驾驶证并有三年以上驾龄，且近三年内无重大以上交通事故责任记录；
（二）年龄60周岁以下，身体健康；
（三）具有初中毕业以上文化水平；
（四）具有完全民事行为能力；
（五）经市客运出租汽车管理机构考试合格。
客运出租汽车驾驶员从业资格证被吊销的，自吊销之日起三年内不得在本市从事客运出租汽车营运活动。
分项义务 · 「客运出租汽车驾驶员应当具备下列条件：」
-/
def check_3d90e3285a65_16 := review .obligation 5
theorem rule_3d90e3285a65_16 (xs : List Item) :
    check_3d90e3285a65_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3d90e3285a65_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3d90e3285a65_16 (List.replicate 5 .yes) = .clear := by decide
example : check_3d90e3285a65_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_3d90e3285a65_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二十二条　客运出租汽车经营者应当遵守下列规定：
（一）建立健全与经营服务方式相配套的管理制度；
（二）受理乘客来信来访和投诉，接受客运出租汽车管理机构的监督检查；
（三）办理投保承运人责任险、机动车交通事故责任强制险；
（四）按照相关部门核准或者合同约定的标准收费；
（五）遇抢险救灾、重大活动、突发公共事件等特殊情况，服从政府或者客运出租汽车管理机构的调度指挥；
（六）定期向客运出租汽车管理机构填报车辆管理档案和营运资料；
（七）与驾驶员签订由客运出租汽车管理机构监制的合同；
（八）法律、法规的其他规定。
客运出租汽车经营者不得利用客运出租汽车经营权以车辆挂靠、托管、一次性买断等方式向客运出租汽车驾驶员收取风险抵押金、运营收入保证金以及高额承包费，转嫁经营和投资风险。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_3d90e3285a65_22 := review .obligation 8
theorem rule_3d90e3285a65_22 (xs : List Item) :
    check_3d90e3285a65_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3d90e3285a65_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3d90e3285a65_22 (List.replicate 8 .yes) = .clear := by decide
example : check_3d90e3285a65_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_3d90e3285a65_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二十四条　客运出租汽车驾驶员营运中应当遵守下列规定：
（一）统一着装，举止端庄，使用文明服务用语，不在车内吸烟；
（二）保持车辆卫生、整洁、设施完好，不手持接打电话，不乱扔杂物；
（三）遵守交通法规，按照方便乘客和不妨碍交通的原则，选择路边安全位置或者临时停靠站点上下乘客；
（四）按照规定开启空车待租或者暂停服务标志；
（五）按照计价器显示金额收费，主动出具客运出租汽车专用发票；
（六）进入客运出租汽车停车场、站或者专用候客区，服从管理人员调度指挥；
（七）按照乘客合理要求使用车内空调、音响等设备；
（八）随车携带客运出租汽车营运证、从业资格证；
（九）提醒乘客带好随身物品，发现遗失物品，及时归还失主或者上交有关部门处置；
（十）不得拒载、拼客、强揽、甩客、倒客、故意绕行；
（十一）不得殴打、辱骂或者敲诈、勒索、刁难乘客；
（十二）不得利用客运出租汽车进行违法犯罪活动。
分项义务 · 「客运出租汽车驾驶员营运中应当遵守下列规定：」
-/
def check_3d90e3285a65_24 := review .obligation 12
theorem rule_3d90e3285a65_24 (xs : List Item) :
    check_3d90e3285a65_24 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_3d90e3285a65_24 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_3d90e3285a65_24 (List.replicate 12 .yes) = .clear := by decide
example : check_3d90e3285a65_24 (List.replicate 12 .unknown) = .pending := by decide
example : check_3d90e3285a65_24 (List.replicate 11 .no) = .wrongCount := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第三十一条　客运出租汽车管理机构应当遵守下列规定：
（一）建立先进的服务管理系统，完善服务质量综合考核体系，为客运出租汽车经营者、驾驶员提供高效服务；
（二）公开办事制度，简化工作程序，文明执法，秉公办事；
（三）对客运出租汽车经营者和驾驶员进行服务质量信誉考核；
（四）每年对客运出租汽车进行一次审验。
前款第四项规定的审验内容包括：车辆结构、外观颜色变动情况，按照规定安装、使用客运出租汽车标志灯、空车待租标志、计价器、安全防护装置和服务设施以及相关证件等情况。客运出租汽车年度审验不合格的，不得营运。
客运出租汽车经营者、驾驶员应当接受服务质量信誉考核。
分项义务 · 「客运出租汽车管理机构应当遵守下列规定：」
-/
def check_3d90e3285a65_31 := review .obligation 4
theorem rule_3d90e3285a65_31 (xs : List Item) :
    check_3d90e3285a65_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3d90e3285a65_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3d90e3285a65_31 (List.replicate 4 .yes) = .clear := by decide
example : check_3d90e3285a65_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_3d90e3285a65_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文
第二条　本市行政区域内户外广告设施的设置和管理，适用本办法。
地域和事项 · 「本市行政区域内户外广告设施的设置和管理，适用本办法。」
-/
def domain_ade98f2ce3fb_2 : Domain := ⟨"山西省", "太原市", "户外广告设施的设置和管理", false⟩
def check_ade98f2ce3fb_2 := route domain_ade98f2ce3fb_2
theorem rule_ade98f2ce3fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ade98f2ce3fb_2 p c fact other = .included ↔ territory domain_ade98f2ce3fb_2 p c ∧
    fact domain_ade98f2ce3fb_2.subject = .yes ∧ (domain_ade98f2ce3fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ade98f2ce3fb_2 p c fact other
example : check_ade98f2ce3fb_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_ade98f2ce3fb_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ade98f2ce3fb_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_d817394c7037_2 : Domain := ⟨"山西省", "太原市", "的文明行为促进工作", false⟩
def check_d817394c7037_2 := route domain_d817394c7037_2
theorem rule_d817394c7037_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d817394c7037_2 p c fact other = .included ↔ territory domain_d817394c7037_2 p c ∧
    fact domain_d817394c7037_2.subject = .yes ∧ (domain_d817394c7037_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d817394c7037_2 p c fact other
example : check_d817394c7037_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_d817394c7037_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d817394c7037_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文
第八条　一级保护区为重点保护区，其范围：
古交重点保护区：从西向东经罗家曲-古交-寨上-河口的汾河河谷。
西边山断裂带重点保护区：
北界：西铭-北寒-闫家沟。
西界：西铭-大虎峪-上冶峪-店头-马坊-南峪-李家楼-西梁泉。
东界：闫家沟往南沿铁路至罗城-北大寺-王郭-姚村-清源镇-水屯营。
南界：西梁泉-水屯营。
在一级保护区内，不得从事下列行为：
（一）采煤、开矿、开山采石；
（二）擅自打井、挖泉、截流、引水；
（三）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）排放、倾倒工业废水、生活污水；
（五）将已污染含水层与未污染含水层的地下水混合开采；
（六）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（七）法律、法规禁止从事的其他行为。
前款第六项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入泉域重点保护区，经专家充分论证采取严格保护措施后不会对泉域水资源造成污染和影响，由省人民政府水行政主管部门决定批准的除外。
分项禁止 · 「在一级保护区内，不得从事下列行为：」
-/
def check_5289593fbb88_8 := review .prohibition 7
theorem rule_5289593fbb88_8 (xs : List Item) :
    check_5289593fbb88_8 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5289593fbb88_8 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5289593fbb88_8 (List.replicate 7 .no) = .clear := by decide
example : check_5289593fbb88_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_5289593fbb88_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文
第十一条　在晋阳湖保护区内新建、改建、扩建工程，应当符合下列要求：
（一）符合国土空间规划、晋阳湖生态保护与修复规划、水资源保护、海绵城市建设等有关规定，并依法办理环境影响评价和行政许可等手续；
（二）建设项目的选址、布局、高度、体量、造型和色彩等应当与周围景观和环境相协调；
（三）按照环境和文物保护有关规定，采取有效措施保护周围自然生态环境和文物古迹；
（四）法律法规规定的其他要求。
在晋阳湖保护区内新建、改建、扩建工程，不得影响水工程安全和运行管理，不得损害河流、湖泊及湿地的生态环境。
分项义务 · 「在晋阳湖保护区内新建、改建、扩建工程，应当符合下列要求：」
-/
def check_d7d3b02e592c_11 := review .obligation 4
theorem rule_d7d3b02e592c_11 (xs : List Item) :
    check_d7d3b02e592c_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d7d3b02e592c_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d7d3b02e592c_11 (List.replicate 4 .yes) = .clear := by decide
example : check_d7d3b02e592c_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_d7d3b02e592c_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文
第二十二条　从事机动车排气污染治理的维修单位应当遵守下列规定：
（一）配备机动车排气污染维修技术人员和排气污染检验、维修设备；
（二）检验设备应当符合规定标准，并经法定计量检定机构周期检定合格；
（三）按照机动车排气污染防治要求和有关技术规范进行维修；
（四）建立完整的维修档案，对机动车号牌、维修项目及维修情况进行详细记录，并在出厂时向市交通运输、生态环境等部门传输相关信息；
（五）实行维修服务承诺和竣工出厂质量保证期制度；
（六）法律法规规定的其他事项。
分项义务 · 「从事机动车排气污染治理的维修单位应当遵守下列规定：」
-/
def check_6ba9e0822b7a_22 := review .obligation 6
theorem rule_6ba9e0822b7a_22 (xs : List Item) :
    check_6ba9e0822b7a_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6ba9e0822b7a_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6ba9e0822b7a_22 (List.replicate 6 .yes) = .clear := by decide
example : check_6ba9e0822b7a_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_6ba9e0822b7a_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文
第二十八条　非道路移动机械所有人或者使用人应当遵守下列规定：
（一）作业机械符合非道路移动机械大气污染物排放标准；
（二）定期对作业机械进行排放检验和维修养护；
（三）未安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施；
（四）接受相关管理部门的监督检查。
分项义务 · 「非道路移动机械所有人或者使用人应当遵守下列规定：」
-/
def check_6ba9e0822b7a_28 := review .obligation 4
theorem rule_6ba9e0822b7a_28 (xs : List Item) :
    check_6ba9e0822b7a_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ba9e0822b7a_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ba9e0822b7a_28 (List.replicate 4 .yes) = .clear := by decide
example : check_6ba9e0822b7a_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ba9e0822b7a_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第二条　本条例适用于本市行政区域内森林、林木、林地火灾的预防和扑救及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内森林、林木、林地火灾的预防和扑救及其相关活动。」
-/
def domain_79e935a19015_2 : Domain := ⟨"山西省", "太原市", "森林、林木、林地火灾的预防和扑救及其相关活动", false⟩
def check_79e935a19015_2 := route domain_79e935a19015_2
theorem rule_79e935a19015_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_79e935a19015_2 p c fact other = .included ↔ territory domain_79e935a19015_2 p c ∧
    fact domain_79e935a19015_2.subject = .yes ∧ (domain_79e935a19015_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_79e935a19015_2 p c fact other
example : check_79e935a19015_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_79e935a19015_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_79e935a19015_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第二条　本条例适用于本市行政区域内的法律援助活动。
地域和事项 · 「本条例适用于本市行政区域内的法律援助活动。」
-/
def domain_7b021c09fea8_2 : Domain := ⟨"山西省", "太原市", "的法律援助活动", false⟩
def check_7b021c09fea8_2 := route domain_7b021c09fea8_2
theorem rule_7b021c09fea8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b021c09fea8_2 p c fact other = .included ↔ territory domain_7b021c09fea8_2 p c ∧
    fact domain_7b021c09fea8_2.subject = .yes ∧ (domain_7b021c09fea8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b021c09fea8_2 p c fact other
example : check_7b021c09fea8_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_7b021c09fea8_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b021c09fea8_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第三十三条　法律援助人员应当履行下列义务：
（一）依法维护受援人的合法权益；
（二）保守国家秘密和有关的商业秘密，不得泄露受援人的隐私；
（三）遵守职业道德和执业纪律；
（四）法律、法规规定的其他义务。
法律援助人员不得收取受援人及其亲属钱物，牟取其他利益，无正当理由不得拒绝、延迟或者中止法律援助事项。
分项义务 · 「法律援助人员应当履行下列义务：」
-/
def check_7b021c09fea8_33 := review .obligation 4
theorem rule_7b021c09fea8_33 (xs : List Item) :
    check_7b021c09fea8_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b021c09fea8_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b021c09fea8_33 (List.replicate 4 .yes) = .clear := by decide
example : check_7b021c09fea8_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b021c09fea8_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第三十五条　受援人应当履行下列义务：
（一）如实陈述案件事实及相关情况；
（二）提供有关证明和证据材料；
（三）协助法律援助人员调查案件事实；
（四）法律、法规规定的其他义务。
分项义务 · 「受援人应当履行下列义务：」
-/
def check_7b021c09fea8_35 := review .obligation 4
theorem rule_7b021c09fea8_35 (xs : List Item) :
    check_7b021c09fea8_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b021c09fea8_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b021c09fea8_35 (List.replicate 4 .yes) = .clear := by decide
example : check_7b021c09fea8_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b021c09fea8_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第二条　本条例适用于本市行政区域内流动人口的服务管理活动。
地域和事项 · 「本条例适用于本市行政区域内流动人口的服务管理活动。」
-/
def domain_66864027d765_2 : Domain := ⟨"山西省", "太原市", "流动人口的服务管理活动", false⟩
def check_66864027d765_2 := route domain_66864027d765_2
theorem rule_66864027d765_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66864027d765_2 p c fact other = .included ↔ territory domain_66864027d765_2 p c ∧
    fact domain_66864027d765_2.subject = .yes ∧ (domain_66864027d765_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66864027d765_2 p c fact other
example : check_66864027d765_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_66864027d765_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66864027d765_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文
第二条　本市行政区域内海绵城市建设和管理，适用本条例。
本条例所称海绵城市，是指通过城市规划、建设的管控，从源头减排、过程控制、系统治理着手，综合采用渗、滞、蓄、净、用、排等技术措施，有效控制城市降雨径流，最大限度地减少城市开发建设行为对原有自然水文特征和生态环境造成的破坏,实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市建设和管理，适用本条例。」
-/
def domain_1364724a2e98_2 : Domain := ⟨"山西省", "太原市", "海绵城市建设和管理", false⟩
def check_1364724a2e98_2 := route domain_1364724a2e98_2
theorem rule_1364724a2e98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1364724a2e98_2 p c fact other = .included ↔ territory domain_1364724a2e98_2 p c ∧
    fact domain_1364724a2e98_2.subject = .yes ∧ (domain_1364724a2e98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1364724a2e98_2 p c fact other
example : check_1364724a2e98_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_1364724a2e98_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1364724a2e98_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第二条　本市行政区域内的物业管理及其监督活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
地域和事项 · 「本市行政区域内的物业管理及其监督活动，适用本条例。」
-/
def domain_a9475638fdb3_2 : Domain := ⟨"山西省", "太原市", "的物业管理及其监督活动", false⟩
def check_a9475638fdb3_2 := route domain_a9475638fdb3_2
theorem rule_a9475638fdb3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9475638fdb3_2 p c fact other = .included ↔ territory domain_a9475638fdb3_2 p c ∧
    fact domain_a9475638fdb3_2.subject = .yes ∧ (domain_a9475638fdb3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9475638fdb3_2 p c fact other
example : check_a9475638fdb3_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_a9475638fdb3_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9475638fdb3_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第二十一条　业主委员会委员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求物业服务企业减免物业服务费等有关费用；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）组织、煽动业主进行违法活动；
（六）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，经业主委员会会议决定中止其委员职务，提请业主大会会议决定终止其委员职务。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_a9475638fdb3_21 := review .prohibition 6
theorem rule_a9475638fdb3_21 (xs : List Item) :
    check_a9475638fdb3_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_a9475638fdb3_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_a9475638fdb3_21 (List.replicate 6 .no) = .clear := by decide
example : check_a9475638fdb3_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_a9475638fdb3_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第二十三条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，书面向业主大会报告工作，接受业主质询；
（三）代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同，协调处理物业管理活动中的相关问题；
（五）监督管理规约的实施；
（六）组织和监督维修资金的筹集和使用；
（七）其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_a9475638fdb3_23 := review .obligation 7
theorem rule_a9475638fdb3_23 (xs : List Item) :
    check_a9475638fdb3_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a9475638fdb3_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a9475638fdb3_23 (List.replicate 7 .yes) = .clear := by decide
example : check_a9475638fdb3_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_a9475638fdb3_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第四十条　物业管理区域内禁止下列行为：
（一）违反规定进行装饰、装修，损坏或者擅自改变房屋主体、承重结构和门窗位置；
（二）擅自在建（构）筑物上悬挂、张贴物品或者涂写、刻划；
（三）违法搭建建（构）筑物；
（四）侵占、破坏共用部位或者共用设施设备；
（五）违反安全标准存放易燃、易爆、剧毒、含有放射性物质等危险性物品；
（六）制造超过规定标准的噪音、振动；
（七）擅自在楼道、楼梯间等业主共有区域堆放物品；
（八）损坏或者擅自停用公共消防设施和器材，妨碍公共通道、安全出口、消防通道畅通；
（九）在建筑公共门厅、疏散走道、楼梯间、安全出口停放电动自行车，私拉电线为电动自行车、电动汽车充电，携带电动自行车及其蓄电池进入电梯轿厢；
（十）违反规定倾倒垃圾、污水或者抛掷杂物；
（十一）法律、法规、规章以及管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业应当及时进行劝阻、制止，并向相关部门和业主委员会报告。物业服务企业、业主委员会有权要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失；业主、物业使用人有权向相关部门投诉和举报，对侵害自己合法权益的行为和侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_a9475638fdb3_40 := review .prohibition 11
theorem rule_a9475638fdb3_40 (xs : List Item) :
    check_a9475638fdb3_40 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_a9475638fdb3_40 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_a9475638fdb3_40 (List.replicate 11 .no) = .clear := by decide
example : check_a9475638fdb3_40 (List.replicate 11 .unknown) = .pending := by decide
example : check_a9475638fdb3_40 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文
第二十九条　生活垃圾收集单位应当遵守下列规定：
（一）按照生活垃圾收集量、分类方法、作业时间等，配备收集设备以及符合要求的人员；
（二）按时分类收集生活垃圾至规定场所，不得混装混运、随意倾倒、丢弃、遗撒、堆放；
（三）收集车辆保持密闭、完好和整洁；
（四）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（五）建立管理台账，记录生活垃圾的来源、种类、数量、去向等，并定期向县（市、区）市容环境卫生管理机构报告；
（六）国家、省和本市有关生活垃圾分类管理的其他规定。
分项义务 · 「生活垃圾收集单位应当遵守下列规定：」
-/
def check_785c70d9d9af_29 := review .obligation 6
theorem rule_785c70d9d9af_29 (xs : List Item) :
    check_785c70d9d9af_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_785c70d9d9af_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_785c70d9d9af_29 (List.replicate 6 .yes) = .clear := by decide
example : check_785c70d9d9af_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_785c70d9d9af_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文
第三十一条　生活垃圾处置单位应当遵守下列规定：
（一）按照有关规定接收生活垃圾；
（二）按照相关标准对已分类的生活垃圾进行分类处置；
（三）按照规定配备处置设施设备，并保持处置设施设备正常运行；
（四）配备合格的管理人员和操作人员；
（五）按照规定处理处置过程中产生的废水、废气、废渣、粉尘等，定期进行水、大气、噪声、土壤等环境影响监测，防止周边环境污染；
（六）建立环境信息公开制度，定期向社会公开年度环境报告书、生活垃圾处置设施主要污染物排放数据、环境检测等信息。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_785c70d9d9af_31 := review .obligation 6
theorem rule_785c70d9d9af_31 (xs : List Item) :
    check_785c70d9d9af_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_785c70d9d9af_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_785c70d9d9af_31 (List.replicate 6 .yes) = .clear := by decide
example : check_785c70d9d9af_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_785c70d9d9af_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、道路通行及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、道路通行及其相关管理活动，适用本条例。」
-/
def domain_034014c7c57e_2 : Domain := ⟨"山西省", "太原市", "电动自行车的生产、销售、登记、道路通行及其相关管理活动", false⟩
def check_034014c7c57e_2 := route domain_034014c7c57e_2
theorem rule_034014c7c57e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_034014c7c57e_2 p c fact other = .included ↔ territory domain_034014c7c57e_2 p c ∧
    fact domain_034014c7c57e_2.subject = .yes ∧ (domain_034014c7c57e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_034014c7c57e_2 p c fact other
example : check_034014c7c57e_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_034014c7c57e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_034014c7c57e_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第十二条　任何单位和个人不得有下列行为：
（一）拼装电动自行车；
（二）在电动自行车上改装动力装置、改动电动自行车限速装置等更改技术参数；
（三）在电动自行车上搭篷、安装挂架、加装或者改装座位（儿童安全座椅除外）等改变电动自行车外形结构；
（四）在电动自行车上安装高分贝喇叭、音响等设备。
禁止销售拼装、加装、改装的电动自行车。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_034014c7c57e_12 := review .prohibition 4
theorem rule_034014c7c57e_12 (xs : List Item) :
    check_034014c7c57e_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_034014c7c57e_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_034014c7c57e_12 (List.replicate 4 .no) = .clear := by decide
example : check_034014c7c57e_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_034014c7c57e_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第十九条　有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：
（一）车辆灭失或者不再使用的；
（二）因质量问题退车的；
（三）其他需要注销的情形。
实行过渡期管理的电动自行车，过渡期限届满，临时号牌和临时行驶证由市公安机关交通管理部门予以注销。
列举情形之一 · 「有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：」
-/
def check_034014c7c57e_19 := review .alternative 3
theorem rule_034014c7c57e_19 (xs : List Item) :
    check_034014c7c57e_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_034014c7c57e_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_034014c7c57e_19 (List.replicate 3 .no) = .clear := by decide
example : check_034014c7c57e_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_034014c7c57e_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二条　本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及电梯安全监督管理等活动，适用本条例。
本条例所称电梯包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国家规定的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及电梯安全监督管理等活动，适用本条例。」
-/
def domain_efcbc5125ba5_2 : Domain := ⟨"山西省", "太原市", "电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、应急处置以及电梯安全监督管理等活动", false⟩
def check_efcbc5125ba5_2 := route domain_efcbc5125ba5_2
theorem rule_efcbc5125ba5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efcbc5125ba5_2 p c fact other = .included ↔ territory domain_efcbc5125ba5_2 p c ∧
    fact domain_efcbc5125ba5_2.subject = .yes ∧ (domain_efcbc5125ba5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efcbc5125ba5_2 p c fact other
example : check_efcbc5125ba5_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_efcbc5125ba5_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efcbc5125ba5_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十条　物业服务人作为住宅电梯使用单位的，除履行本条例第十九条规定的义务外，还应当遵守下列规定：
（一）在物业服务区域显著位置公示维护保养单位的名称、联系方式、应急处置措施等信息；
（二）在物业服务区域显著位置及时公开电梯更新、改造、重大修理、使用专项维修资金等重大事项相关信息；
（三）电梯发生故障影响正常使用，或者经检验、检测存在事故隐患的，及时告知所有权人，并采取有效措施立即整改。
物业服务人不再作为住宅电梯使用单位的，应当按照规定向所有权人或者新的物业服务人移交完整的电梯安全技术档案等相关资料，并配合做好承接查验和变更登记工作。
分项义务 · 「物业服务人作为住宅电梯使用单位的，除履行本条例第十九条规定的义务外，还应当遵守下列规定：」
-/
def check_efcbc5125ba5_20 := review .obligation 3
theorem rule_efcbc5125ba5_20 (xs : List Item) :
    check_efcbc5125ba5_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_efcbc5125ba5_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_efcbc5125ba5_20 (List.replicate 3 .yes) = .clear := by decide
example : check_efcbc5125ba5_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_efcbc5125ba5_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十四条　乘用电梯应当遵守安全使用规定，不得有下列行为：
（一）乘用明示处于非正常状态的电梯，违反安全警示乘用电梯；
（二）强行阻止电梯门关闭，采用非安全手段开启电梯层门、轿厢门；
（三）毁坏电梯通风、照明、专用操作按钮以及紧急报警装置等设施，涂改、污损、撕毁电梯使用标志、安全警示标志等；
（四）超过额定载荷使用电梯；
（五）携带易燃、易爆、腐蚀性强的危险物品等乘用电梯；
（六）携带电动自行车、电动摩托车及其电池进入电梯轿厢；
（七）危及电梯安全运行的其他行为。
发现乘用人有前款规定行为的，电梯使用单位工作人员、其他乘用人有权进行劝阻；对不听劝阻的，应当报告有关部门依法处理。
鼓励电梯使用单位安装阻止电动自行车、电动摩托车及其电池进入电梯的装置。
使用电梯运送装饰装修材料、建筑废弃物或者大件物品的，应当及时与电梯使用单位联系；电梯使用单位应当采取防护措施或者派员进行现场管理。
分项禁止 · 「乘用电梯应当遵守安全使用规定，不得有下列行为：」
-/
def check_efcbc5125ba5_24 := review .prohibition 7
theorem rule_efcbc5125ba5_24 (xs : List Item) :
    check_efcbc5125ba5_24 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_efcbc5125ba5_24 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_efcbc5125ba5_24 (List.replicate 7 .no) = .clear := by decide
example : check_efcbc5125ba5_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_efcbc5125ba5_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文
第二条　在本市行政区域内进行科技风险投资活动，适用本条例。
地域和事项 · 「在本市行政区域内进行科技风险投资活动，适用本条例。」
-/
def domain_4bca7d91571b_2 : Domain := ⟨"山西省", "太原市", "进行科技风险投资活动", false⟩
def check_4bca7d91571b_2 := route domain_4bca7d91571b_2
theorem rule_4bca7d91571b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4bca7d91571b_2 p c fact other = .included ↔ territory domain_4bca7d91571b_2 p c ∧
    fact domain_4bca7d91571b_2.subject = .yes ∧ (domain_4bca7d91571b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4bca7d91571b_2 p c fact other
example : check_4bca7d91571b_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_4bca7d91571b_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4bca7d91571b_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第六十二条　市人民政府规章有下列情形之一的，应当修改或者废止：
（一）超越权限的；
（二）违反上位法规定的；
（三）规章之间对同一事项的规定不一致，经裁决应当改变或者撤销市人民政府规章的规定的；
（四）规章的规定被认为不适当，应当予以改变或者撤销的；
（五）违背法定程序的。
依照前款规定，市人民政府对规章不予修改或者废止的，市人民代表大会常务委员会应当依法予以撤销。
列举情形之一 · 「市人民政府规章有下列情形之一的，应当修改或者废止：」
-/
def check_ed9f88aacf0d_62 := review .alternative 5
theorem rule_ed9f88aacf0d_62 (xs : List Item) :
    check_ed9f88aacf0d_62 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_ed9f88aacf0d_62 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_ed9f88aacf0d_62 (List.replicate 5 .no) = .clear := by decide
example : check_ed9f88aacf0d_62 (List.replicate 5 .unknown) = .pending := by decide
example : check_ed9f88aacf0d_62 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文
第九条　市、县（市、区）人民政府教育行政部门主管终身教育与学习型社会建设工作，并履行下列职责：
（一）组织编制终身教育与学习型社会建设规划，经本级人民政府批准后，组织实施；
（二）制定终身教育与学习型社会建设年度计划；
（三）组织对终身教育与学习型社会建设工作开展情况的检查、考核；
（四）负责对终身教育经费的管理和使用；
（五）承办终身教育与学习型社会建设促进委员会交办的其他工作。
政府其他部门按照各自职责，做好终身教育与学习型社会建设工作。
分项义务 · 「市、县（市、区）人民政府教育行政部门主管终身教育与学习型社会建设工作，并履行下列职责：」
-/
def check_13ee6d05dd8e_9 := review .obligation 5
theorem rule_13ee6d05dd8e_9 (xs : List Item) :
    check_13ee6d05dd8e_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13ee6d05dd8e_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13ee6d05dd8e_9 (List.replicate 5 .yes) = .clear := by decide
example : check_13ee6d05dd8e_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_13ee6d05dd8e_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文
第二条　本办法适用于本市行政区域内老年人的权益保障。
本办法所称老年人是指六十周岁以上的公民。
地域和事项 · 「本办法适用于本市行政区域内老年人的权益保障。」
-/
def domain_8a3ff8ccc4bd_2 : Domain := ⟨"山西省", "太原市", "老年人的权益保障", false⟩
def check_8a3ff8ccc4bd_2 := route domain_8a3ff8ccc4bd_2
theorem rule_8a3ff8ccc4bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8a3ff8ccc4bd_2 p c fact other = .included ↔ territory domain_8a3ff8ccc4bd_2 p c ∧
    fact domain_8a3ff8ccc4bd_2.subject = .yes ∧ (domain_8a3ff8ccc4bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8a3ff8ccc4bd_2 p c fact other
example : check_8a3ff8ccc4bd_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_8a3ff8ccc4bd_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8a3ff8ccc4bd_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第二条　本条例适用于本市行政区域内的艾滋病、性病防治工作。
地域和事项 · 「本条例适用于本市行政区域内的艾滋病、性病防治工作。」
-/
def domain_dad72953b103_2 : Domain := ⟨"山西省", "太原市", "的艾滋病、性病防治工作", false⟩
def check_dad72953b103_2 := route domain_dad72953b103_2
theorem rule_dad72953b103_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dad72953b103_2 p c fact other = .included ↔ territory domain_dad72953b103_2 p c ∧
    fact domain_dad72953b103_2.subject = .yes ∧ (domain_dad72953b103_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dad72953b103_2 p c fact other
example : check_dad72953b103_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_dad72953b103_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dad72953b103_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文
第四条　财政部门主管财政投资评审工作，履行下列职责：
（一）贯彻执行国家有关财政投资评审的政策、法规，制定财政投资评审规章制度，管理财政投资评审业务；
（二）根据财政年度预算安排，编制评审任务表，确定财政投资评审项目，提出具体要求；
（三）安排财政性资金项目的专项核查；
（四）审核确认批复评审机构的评审报告；
（五）受理评审投诉，组织协调处理评审争议。
分项义务 · 「财政部门主管财政投资评审工作，履行下列职责：」
-/
def check_e3a1147da111_4 := review .obligation 5
theorem rule_e3a1147da111_4 (xs : List Item) :
    check_e3a1147da111_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e3a1147da111_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e3a1147da111_4 (List.replicate 5 .yes) = .clear := by decide
example : check_e3a1147da111_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_e3a1147da111_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文
第二条　本市行政区域内从事雷电灾害防御活动，适用本条例。
地域和事项 · 「本市行政区域内从事雷电灾害防御活动，适用本条例。」
-/
def domain_16545f4b3045_2 : Domain := ⟨"山西省", "太原市", "从事雷电灾害防御活动", false⟩
def check_16545f4b3045_2 := route domain_16545f4b3045_2
theorem rule_16545f4b3045_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16545f4b3045_2 p c fact other = .included ↔ territory domain_16545f4b3045_2 p c ∧
    fact domain_16545f4b3045_2.subject = .yes ∧ (domain_16545f4b3045_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16545f4b3045_2 p c fact other
example : check_16545f4b3045_2 "山西省" "太原市" (fun _ => .yes) .no = .included := by decide
example : check_16545f4b3045_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16545f4b3045_2 "山西省" "太原市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
