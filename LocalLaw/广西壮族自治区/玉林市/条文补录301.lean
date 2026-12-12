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

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第二条　本市行政区域内传统村落的规划、保护和利用，以及市级传统村落的申报、认定，适用本条例。
地域和事项 · 「本市行政区域内传统村落的规划、保护和利用，以及市级传统村落的申报、认定，适用本条例。」
-/
def domain_654e8fc2e62e_2 : Domain := ⟨"广西壮族自治区", "玉林市", "传统村落的规划、保护和利用，以及市级传统村落的申报、认定", false⟩
def check_654e8fc2e62e_2 := route domain_654e8fc2e62e_2
theorem rule_654e8fc2e62e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_654e8fc2e62e_2 p c fact other = .included ↔ territory domain_654e8fc2e62e_2 p c ∧
    fact domain_654e8fc2e62e_2.subject = .yes ∧ (domain_654e8fc2e62e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_654e8fc2e62e_2 p c fact other
example : check_654e8fc2e62e_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_654e8fc2e62e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_654e8fc2e62e_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第十六条　传统村落保护发展规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）核心保护区、建设控制地带、风貌协调区的划定；
（三）保护措施、开发强度和建设控制要求；
（四）传统格局和历史风貌保护要求；
（五）民俗传统文化保护与传承措施；
（六）保护发展定位与发展规划；
（七）人居环境改善目标和措施；
（八）保护发展规划实施方案。
分项义务 · 「传统村落保护发展规划应当包括下列内容：」
-/
def check_654e8fc2e62e_16 := review .obligation 8
theorem rule_654e8fc2e62e_16 (xs : List Item) :
    check_654e8fc2e62e_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_654e8fc2e62e_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_654e8fc2e62e_16 (List.replicate 8 .yes) = .clear := by decide
example : check_654e8fc2e62e_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_654e8fc2e62e_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第二十三条　传统村落核心保护区的保护应当遵守下列规定：
（一）保持传统格局、历史风貌、文化和自然景观的整体衔接；
（二）文物、历史建筑应当完整保留；
（三）重点保护历史建筑及其街巷整体空间，包括古民居、宗祠、巷道、围（城）墙、门楼、古戏台、古庙宇、古井、古树名木等；
（四）修缮、装饰历史建筑，设置标识、广告牌等应当符合传统村落保护发展规划的要求，保持建筑形式、体量、风格、色彩以及构造装饰与传统村落整体风格协调一致。修缮、装饰历史建筑应当经县（市、区）人民政府住房和城乡建设主管部门会同文化主管部门批准。
在传统村落核心保护区内不得擅自进行新建、改建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
分项义务 · 「传统村落核心保护区的保护应当遵守下列规定：」
-/
def check_654e8fc2e62e_23 := review .obligation 4
theorem rule_654e8fc2e62e_23 (xs : List Item) :
    check_654e8fc2e62e_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_654e8fc2e62e_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_654e8fc2e62e_23 (List.replicate 4 .yes) = .clear := by decide
example : check_654e8fc2e62e_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_654e8fc2e62e_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第二十四条　传统村落建设控制地带的保护应当遵守下列规定：
（一）经批准新建的建筑应当与核心保护区的风貌保持协调；
（二）现有与核心保护区风貌不相协调的建筑，可以进行改造；
（三）各种建筑的修缮、改造、扩建和整体装饰应当符合保护发展规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与传统村落整体风格协调一致。
分项义务 · 「传统村落建设控制地带的保护应当遵守下列规定：」
-/
def check_654e8fc2e62e_24 := review .obligation 3
theorem rule_654e8fc2e62e_24 (xs : List Item) :
    check_654e8fc2e62e_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_654e8fc2e62e_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_654e8fc2e62e_24 (List.replicate 3 .yes) = .clear := by decide
example : check_654e8fc2e62e_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_654e8fc2e62e_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第二十五条　传统村落风貌协调区的保护应当遵守下列规定：
（一）新建、翻建、改建、扩建房屋的，应当符合传统村落保护发展规划的总体要求；
（二）新建、翻建、改建、扩建的建（构）筑物的外观、高度和形式等应当符合整体风貌要求，保持传统村落核心保护区轮廓线和视线走廊不受影响；
（三）做好环境整治，为核心保护区和建设控制地带提供良好的保护屏障和景观背景。
分项义务 · 「传统村落风貌协调区的保护应当遵守下列规定：」
-/
def check_654e8fc2e62e_25 := review .obligation 3
theorem rule_654e8fc2e62e_25 (xs : List Item) :
    check_654e8fc2e62e_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_654e8fc2e62e_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_654e8fc2e62e_25 (List.replicate 3 .yes) = .clear := by decide
example : check_654e8fc2e62e_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_654e8fc2e62e_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第五条　市、县（市）人民政府有关主管部门在北流河流域生态环境保护工作中履行下列职责：
（一）生态环境主管部门对北流河流域生态环境保护实施统一监督管理；
（二）水行政主管部门负责北流河流域水资源的合理利用，水资源、水域和水利工程的管理保护等；
（三）农业农村主管部门负责北流河流域畜禽、水产养殖业的监督管理，指导畜禽、水产产业生态化养殖以及农业种植业清洁生产；
（四）林业主管部门负责北流河流域林地保护利用的监督管理；
（五）住房城乡建设主管部门、城市管理监督主管部门负责北流河流域城镇生活污水、垃圾处理设施建设及其运营监督管理。
发展改革、自然资源、工业和信息化、公安、财政、交通运输、文广体旅、卫生健康、应急管理、市场监督管理等部门在各自职责范围内，做好北流河流域生态环境保护工作。
分项义务 · 「市、县（市）人民政府有关主管部门在北流河流域生态环境保护工作中履行下列职责：」
-/
def check_2494185dbe1c_5 := review .obligation 5
theorem rule_2494185dbe1c_5 (xs : List Item) :
    check_2494185dbe1c_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2494185dbe1c_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2494185dbe1c_5 (List.replicate 5 .yes) = .clear := by decide
example : check_2494185dbe1c_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_2494185dbe1c_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第二条　本条例适用于本市行政区域内城市建成区以及其他实行城市化管理的区域的市容和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及其他实行城市化管理的区域的市容和环境卫生管理活动。」
-/
def domain_cd9587d1fa35_2 : Domain := ⟨"广西壮族自治区", "玉林市", "城市建成区以及其他实行城市化管理的区域的市容和环境卫生管理活动", false⟩
def check_cd9587d1fa35_2 := route domain_cd9587d1fa35_2
theorem rule_cd9587d1fa35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd9587d1fa35_2 p c fact other = .included ↔ territory domain_cd9587d1fa35_2 p c ∧
    fact domain_cd9587d1fa35_2.subject = .yes ∧ (domain_cd9587d1fa35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd9587d1fa35_2 p c fact other
example : check_cd9587d1fa35_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_cd9587d1fa35_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd9587d1fa35_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第二十三条　城市道路及其附属设施应当符合下列规定：
（一）道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离墩、交通指示牌、防护墙等设施保持整洁、完好。
城市道路及其附属设施脏污、缺损的，所有权人或者管理人应当及时清理和修复。
任何单位和个人未经批准不得占用、挖掘城市道路。新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因建设工程施工确需挖掘的，报县级以上人民政府批准。
分项义务 · 「城市道路及其附属设施应当符合下列规定：」
-/
def check_cd9587d1fa35_23 := review .obligation 2
theorem rule_cd9587d1fa35_23 (xs : List Item) :
    check_cd9587d1fa35_23 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cd9587d1fa35_23 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cd9587d1fa35_23 (List.replicate 2 .yes) = .clear := by decide
example : check_cd9587d1fa35_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_cd9587d1fa35_23 (List.replicate 1 .no) = .wrongCount := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第三十条　河道、湖泊等城市公共水域的容貌应当符合下列要求：
（一）水面漂浮的垃圾、杂物及时清理，保持水面清洁；
（二）驳岸、护栏、涵闸、泵站、亲水平台等设施外观与周围环境相协调，无存积污物、垃圾；
（三）城区河道两侧驳岸的排水口设置在隐蔽处或者采取措施遮挡，保持驳岸立面整洁。
分项义务 · 「河道、湖泊等城市公共水域的容貌应当符合下列要求：」
-/
def check_cd9587d1fa35_30 := review .obligation 3
theorem rule_cd9587d1fa35_30 (xs : List Item) :
    check_cd9587d1fa35_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cd9587d1fa35_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cd9587d1fa35_30 (List.replicate 3 .yes) = .clear := by decide
example : check_cd9587d1fa35_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_cd9587d1fa35_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第四十条　商品交易市场的所有权人或者管理人应当履行下列义务：
（一）市场内商品按照市场管理要求划行归市、分类摆放；
（二）配备必要的密闭式垃圾收集容器；
（三）制止乱扔垃圾、乱排污水，保持市场干净整洁；
（四）监督商品加工、处置在指定位置进行；
（五）规范市场车辆停放，确保市场道路畅通；
（六）清除市场内的乱张贴、乱涂写、乱刻画、乱悬挂、乱堆放、乱搭盖；
（七）制止跨门槛、超摊位、占用公共通道经营。
分项义务 · 「商品交易市场的所有权人或者管理人应当履行下列义务：」
-/
def check_cd9587d1fa35_40 := review .obligation 7
theorem rule_cd9587d1fa35_40 (xs : List Item) :
    check_cd9587d1fa35_40 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cd9587d1fa35_40 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cd9587d1fa35_40 (List.replicate 7 .yes) = .clear := by decide
example : check_cd9587d1fa35_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_cd9587d1fa35_40 (List.replicate 6 .no) = .wrongCount := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第四十一条　商品交易市场内的经营人应当履行下列义务：
（一）在指定地点有序停放车辆；
（二）配备垃圾收集容器，不乱扔垃圾、乱排污水，保持摊位和经营场所的整洁；
（三）在指定位置进行商品加工、处置；
（四）不跨门槛、超摊位、占用公共通道经营。
分项义务 · 「商品交易市场内的经营人应当履行下列义务：」
-/
def check_cd9587d1fa35_41 := review .obligation 4
theorem rule_cd9587d1fa35_41 (xs : List Item) :
    check_cd9587d1fa35_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd9587d1fa35_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd9587d1fa35_41 (List.replicate 4 .yes) = .clear := by decide
example : check_cd9587d1fa35_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd9587d1fa35_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第二十一条　任何单位和个人不得擅自砍伐城市树木，但法律、法规另有规定的除外。
树木有下列情形之一，确需砍伐的，应当向市城市绿化行政主管部门申请，依照相关规定执行：
（一）已经死亡的；
（二）已经达到更新期的；
（三）发生检疫性病虫害或者其他严重病虫害的；
（四）对人身安全、居住安全、交通、电力、通信、防洪排涝以及其他公共设施的安全构成威胁的；
（五）因城市建设需要无法保留且无移植价值的；
（六）法律、法规规定的其他情形。
列举情形之一 · 「树木有下列情形之一，确需砍伐的，应当向市城市绿化行政主管部门申请，依照相关规定执行：」
-/
def check_0b0dd09056fd_21 := review .alternative 6
theorem rule_0b0dd09056fd_21 (xs : List Item) :
    check_0b0dd09056fd_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0b0dd09056fd_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0b0dd09056fd_21 (List.replicate 6 .no) = .clear := by decide
example : check_0b0dd09056fd_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_0b0dd09056fd_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文
第二条　本条例适用于本市行政区域内有关文化和旅游融合发展的规划建设、开发培育、服务保障、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内有关文化和旅游融合发展的规划建设、开发培育、服务保障、监督管理等活动。」
-/
def domain_7fd1e2458ee1_2 : Domain := ⟨"广西壮族自治区", "玉林市", "有关文化和旅游融合发展的规划建设、开发培育、服务保障、监督管理等活动", false⟩
def check_7fd1e2458ee1_2 := route domain_7fd1e2458ee1_2
theorem rule_7fd1e2458ee1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fd1e2458ee1_2 p c fact other = .included ↔ territory domain_7fd1e2458ee1_2 p c ∧
    fact domain_7fd1e2458ee1_2.subject = .yes ∧ (domain_7fd1e2458ee1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fd1e2458ee1_2 p c fact other
example : check_7fd1e2458ee1_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_7fd1e2458ee1_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fd1e2458ee1_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文
第二条　本市行政区域内的秸秆露天禁烧和综合利用管理等相关活动，适用本条例。
本条例所称秸秆，是指水稻、玉米、香蕉、甘蔗、豆类、薯类等农作物在采收后的剩余物。
地域和事项 · 「本市行政区域内的秸秆露天禁烧和综合利用管理等相关活动，适用本条例。」
-/
def domain_3d3bfb6d609e_2 : Domain := ⟨"广西壮族自治区", "玉林市", "的秸秆露天禁烧和综合利用管理等相关活动", false⟩
def check_3d3bfb6d609e_2 := route domain_3d3bfb6d609e_2
theorem rule_3d3bfb6d609e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d3bfb6d609e_2 p c fact other = .included ↔ territory domain_3d3bfb6d609e_2 p c ∧
    fact domain_3d3bfb6d609e_2.subject = .yes ∧ (domain_3d3bfb6d609e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d3bfb6d609e_2 p c fact other
example : check_3d3bfb6d609e_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_3d3bfb6d609e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d3bfb6d609e_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文
第二条　本市行政区域内县（市、区）、镇（街道）和适用、参照《中华人民共和国公务员法》管理的单位以及人员的绩效管理，适用本条例。
本条例所称绩效管理，是指根据本行政区域的发展目标和部门职能职责设定绩效目标，实施日常管理，对目标任务完成情况和实绩实效实施考核评价的活动。
地域和事项 · 「本市行政区域内县（市、区）、镇（街道）和适用、参照《中华人民共和国公务员法》管理的单位以及人员的绩效管理，适用本条例。」
-/
def domain_9e157b928472_2 : Domain := ⟨"广西壮族自治区", "玉林市", "县（市、区）、镇（街道）和适用、参照《中华人民共和国公务员法》管理的单位以及人员的绩效管理", false⟩
def check_9e157b928472_2 := route domain_9e157b928472_2
theorem rule_9e157b928472_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e157b928472_2 p c fact other = .included ↔ territory domain_9e157b928472_2 p c ∧
    fact domain_9e157b928472_2.subject = .yes ∧ (domain_9e157b928472_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e157b928472_2 p c fact other
example : check_9e157b928472_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_9e157b928472_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e157b928472_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第六条　苏烟水库管理机构负责苏烟水库的日常管理工作，履行下列职责：
（一）宣传贯彻饮用水水源保护有关法律法规；
（二）开展日常巡查，维护防护设施，发现问题及时处理或者向有关部门报告；
（三）水库工程设施的安全管理和水库运行调度等工作；
（四）打捞和处置垃圾、树枝杂草、水浮莲、藻类等漂浮物；
（五）协助有关部门依法保护饮用水水源；
（六）其他应当由苏烟水库管理机构履行与饮用水水源保护有关的职责。
分项义务 · 「苏烟水库管理机构负责苏烟水库的日常管理工作，履行下列职责：」
-/
def check_f9cf6eaa915d_6 := review .obligation 6
theorem rule_f9cf6eaa915d_6 (xs : List Item) :
    check_f9cf6eaa915d_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f9cf6eaa915d_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f9cf6eaa915d_6 (List.replicate 6 .yes) = .clear := by decide
example : check_f9cf6eaa915d_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_f9cf6eaa915d_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文
第二条　本市行政区域内烟花爆竹的销售、燃放及监督管理等相关活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放及监督管理等相关活动，适用本条例。」
-/
def domain_5d82162787d4_2 : Domain := ⟨"广西壮族自治区", "玉林市", "烟花爆竹的销售、燃放及监督管理等相关活动", false⟩
def check_5d82162787d4_2 := route domain_5d82162787d4_2
theorem rule_5d82162787d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d82162787d4_2 p c fact other = .included ↔ territory domain_5d82162787d4_2 p c ∧
    fact domain_5d82162787d4_2.subject = .yes ∧ (domain_5d82162787d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d82162787d4_2 p c fact other
example : check_5d82162787d4_2 "广西壮族自治区" "玉林市" (fun _ => .yes) .no = .included := by decide
example : check_5d82162787d4_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d82162787d4_2 "广西壮族自治区" "玉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文
第十一条　在禁止燃放区域、地点以外燃放烟花爆竹的，应当遵守下列规定：
（一）不得向行人、车辆、建筑物、构筑物、窨井等投掷烟花爆竹；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得在房屋公共走廊、楼道、屋顶、阳台、窗户燃放烟花爆竹；
（四）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「在禁止燃放区域、地点以外燃放烟花爆竹的，应当遵守下列规定：」
-/
def check_5d82162787d4_11 := review .obligation 4
theorem rule_5d82162787d4_11 (xs : List Item) :
    check_5d82162787d4_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5d82162787d4_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5d82162787d4_11 (List.replicate 4 .yes) = .clear := by decide
example : check_5d82162787d4_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d82162787d4_11 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
