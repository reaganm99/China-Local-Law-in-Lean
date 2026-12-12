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

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文
第十六条　申请列入立法项目库的立法项目，提出项目的单位应当提交立项申请报告，立项申请报告应当包括下列内容：
（一）法规名称；
（二）立法的必要性、可行性和主要依据；
（三）需要解决的主要问题和拟采取的立法对策等。
申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请常务委员会审议的时间。
分项义务 · 「申请列入立法项目库的立法项目，提出项目的单位应当提交立项申请报告，立项申请报告应当包括下列内容：」
-/
def check_a86f31bf00d7_16 := review .obligation 3
theorem rule_a86f31bf00d7_16 (xs : List Item) :
    check_a86f31bf00d7_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a86f31bf00d7_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a86f31bf00d7_16 (List.replicate 3 .yes) = .clear := by decide
example : check_a86f31bf00d7_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_a86f31bf00d7_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第十一条　餐具、饮具集中消毒服务单位生产过程应当符合下列要求：
（一）保持生产环境和设备整洁卫生，设备的消毒工艺符合国家有关规定，洗涤剂、消毒剂、包装材料及其存放容器应当符合国家有关标准，生产用水应当符合生活饮用水国家卫生标准；
（二）配备回收公共餐具饮具和盛装消毒后公共餐具饮具的专用容器、工具以及回收、配送公共餐具饮具的密闭式专用运输工具，使用后及时清洗、定期消毒；
（三）生产用水流动冲洗，同一环节最终冲淋用水不得反复循环使用；
（四）浸泡、清洗、消毒公共餐具饮具过程中不得使用化学消毒剂，洗涤剂、浸泡液当天使用并及时更换；
（五）消毒后的公共餐具饮具独立包装、密封完好，包装上标注餐具饮具集中消毒服务单位名称、地址、联系方式、消毒方法、消毒日期和批号以及使用期限等内容；
（六）已消毒与未消毒的公共餐具饮具以及消毒后待检、检验合格和不合格的公共餐具饮具分开存放，并设置易于识别的明显标志；
（七）出厂公共餐具饮具周转箱严格按程序进行清洗、化学浸泡消毒，消毒后清水冲洗去除消毒剂残留，干燥备用；
（八）法律法规和行政规范关于餐具、饮具集中消毒服务单位生产过程的其他要求。
分项义务 · 「餐具、饮具集中消毒服务单位生产过程应当符合下列要求：」
-/
def check_b074ccfd5f01_11 := review .obligation 8
theorem rule_b074ccfd5f01_11 (xs : List Item) :
    check_b074ccfd5f01_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b074ccfd5f01_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b074ccfd5f01_11 (List.replicate 8 .yes) = .clear := by decide
example : check_b074ccfd5f01_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_b074ccfd5f01_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第十七条　餐饮服务企业、取得食品经营许可的个体工商户对公共餐具饮具自行清洗消毒，应当遵守下列规定：
（一）按照规定在室内设置公共餐具、饮具清洗消毒专用区域，配备相应的清洗、消毒、保洁设施设备，各类设施设备应当明显标识、标明用途；
（二）配备专用清洗水池，采用化学消毒方法的设置专用消毒水池，采用物理消毒方法的设备符合国家有关规定；
（三）具有熟悉消毒方法、消毒药配比和消毒效果评判知识的专职或者兼职人员；
（四）定期检查、维护、保养清洗消毒保洁设施设备，确保设施设备正常运行；
（五）按照餐饮服务食品安全操作规范清洗消毒公共餐具饮具，用水符合生活饮用水国家卫生标准，使用的洗涤剂、消毒剂符合食品安全国家标准；
（六）消毒后的公共餐具、饮具定位存放于专用的密闭保洁设施内，并定期清洁保洁设施，防止被污染。
分项义务 · 「餐饮服务企业、取得食品经营许可的个体工商户对公共餐具饮具自行清洗消毒，应当遵守下列规定：」
-/
def check_b074ccfd5f01_17 := review .obligation 6
theorem rule_b074ccfd5f01_17 (xs : List Item) :
    check_b074ccfd5f01_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b074ccfd5f01_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b074ccfd5f01_17 (List.replicate 6 .yes) = .clear := by decide
example : check_b074ccfd5f01_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_b074ccfd5f01_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文
第二十一条　餐饮服务提供者应当检查经清洗消毒后待使用的公共餐具饮具。有下列情形之一的，不得使用：
（一）餐具饮具表面有附着物的；
（二）餐具饮具表面有油脂、泡沫、异味的；
（三）餐具饮具包装破损或者标注内容不符合有关规定的；
（四）超过餐具饮具包装标识使用期限的；
（五）其他影响公共餐具饮具卫生安全的。
餐饮服务提供者对未使用的集中消毒餐具饮具，应当设置专间（区）存放，使用前不得拆损包装，保证公共餐具、饮具不受污染。
列举情形之一 · 「有下列情形之一的，不得使用：」
-/
def check_b074ccfd5f01_21 := review .alternative 5
theorem rule_b074ccfd5f01_21 (xs : List Item) :
    check_b074ccfd5f01_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b074ccfd5f01_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b074ccfd5f01_21 (List.replicate 5 .no) = .clear := by decide
example : check_b074ccfd5f01_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_b074ccfd5f01_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文
第十一条　城市建（构）筑物容貌应当符合下列要求：
（一）城市建（构）筑物的体量、造型、色彩和风格应当与周围景观相协调；
（二）城市建（构）筑物不得违章搭建；
（三）城市建（构）筑物临街门窗、阳台、平台、屋顶、外走廊等区域不得违章堆放、吊挂有碍市容的物品，保持整洁、美观。
分项义务 · 「城市建（构）筑物容貌应当符合下列要求：」
-/
def check_74345f4028a3_11 := review .obligation 3
theorem rule_74345f4028a3_11 (xs : List Item) :
    check_74345f4028a3_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_74345f4028a3_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_74345f4028a3_11 (List.replicate 3 .yes) = .clear := by decide
example : check_74345f4028a3_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_74345f4028a3_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文
第十四条　城市道路及公共设施的容貌应当符合下列要求：
（一）道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离设施、交通指示牌、防护墙、声屏障和照明、排水等设施整洁、完好、有效；
（三）道路及其他公共区域设置的检查井、水箅子、窨井盖、箱盖等齐全、完好、正位；
（四）岗亭、报刊亭、电话亭、候车亭、邮政信箱、配电箱、通信交换箱等公用设施完好、整洁。
城市道路以及公共设施污浊、腐蚀、破损、缺失、移位的，设置单位应当及时清洁、修复、拆除或者更换。
分项义务 · 「城市道路及公共设施的容貌应当符合下列要求：」
-/
def check_74345f4028a3_14 := review .obligation 4
theorem rule_74345f4028a3_14 (xs : List Item) :
    check_74345f4028a3_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_74345f4028a3_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_74345f4028a3_14 (List.replicate 4 .yes) = .clear := by decide
example : check_74345f4028a3_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_74345f4028a3_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文
第二条　本条例适用于本市行政区域内的文明行为促进及相关工作。
本条例所称文明行为，是指符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及相关工作。」
-/
def domain_f7999c9f8478_2 : Domain := ⟨"四川省", "广安市", "的文明行为促进及相关工作", false⟩
def check_f7999c9f8478_2 := route domain_f7999c9f8478_2
theorem rule_f7999c9f8478_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7999c9f8478_2 p c fact other = .included ↔ territory domain_f7999c9f8478_2 p c ∧
    fact domain_f7999c9f8478_2.subject = .yes ∧ (domain_f7999c9f8478_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7999c9f8478_2 p c fact other
example : check_f7999c9f8478_2 "四川省" "广安市" (fun _ => .yes) .no = .included := by decide
example : check_f7999c9f8478_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7999c9f8478_2 "四川省" "广安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文
第十九条　海绵城市设施运行维护责任人应当履行下列职责：
（一）按照设计要求、竣工资料、运行状况等建立海绵城市设施维护管理制度和操作规程；
（二）配备相应的人员开展日常巡查、维护；
（三）对损坏或者无法发挥正常功能的海绵城市设施及时予以修复；
（四）易发生内涝的路段、存在安全隐患的海绵城市设施区域，设置设施标识及安全警示标识；
（五）暴雨等特殊天气来临前后对设施和警示标识进行专门巡查，及时进行针对性维护；
（六）法律、法规规定的其他职责。
分项义务 · 「海绵城市设施运行维护责任人应当履行下列职责：」
-/
def check_5e4999fb96d6_19 := review .obligation 6
theorem rule_5e4999fb96d6_19 (xs : List Item) :
    check_5e4999fb96d6_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5e4999fb96d6_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5e4999fb96d6_19 (List.replicate 6 .yes) = .clear := by decide
example : check_5e4999fb96d6_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_5e4999fb96d6_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文
第六条　市、县级人民政府有关部门依法履行下列职责：
（一）自然资源规划主管部门负责西溪河岸线土地资源、矿产资源的保护、利用、修复和管理工作，负责地质灾害防治等工作，依法查处违法用地、违法采矿等行为；
（二）住房城乡建设主管部门负责岸线污（雨）水管网和城镇规划区内排涝设施、园林景观建设维护管理等工作；
（三）生态环境主管部门负责西溪河岸线大气、水、土壤污染防治监督管理、生态修复和环境监管执法等工作；
（四）水行政主管部门负责西溪河疏浚清淤、防洪安全、河势控制、水资源保护、水土保持、岸线绿化等工作，依法查处违法采砂等行为；
（五）农业农村主管部门负责畜禽养殖废弃物排放管理及废弃物综合利用的指导和服务，防治面源污染；
（六）林业主管部门负责西溪河岸线林地、湿地、陆生野生动物和野生植物的保护管理等工作；
（七）城管执法部门负责依法查处西溪河岸线城区段违法建（构）筑物和破坏市容环境卫生、城市园林绿地等行为；
（八）县级人民政府指定的部门负责依法查处西溪河岸线非城区段违法建（构）筑物和破坏环境卫生、园林绿地等行为。
发展改革、经济信息化、公安、财政、交通运输、文化旅游等相关部门，在各自职责范围内做好西溪河岸线保护工作。
分项义务 · 「市、县级人民政府有关部门依法履行下列职责：」
-/
def check_35c5acb87b53_6 := review .obligation 8
theorem rule_35c5acb87b53_6 (xs : List Item) :
    check_35c5acb87b53_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_35c5acb87b53_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_35c5acb87b53_6 (List.replicate 8 .yes) = .clear := by decide
example : check_35c5acb87b53_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_35c5acb87b53_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文
第三条　在本市行政区域内从事饮用水水源地保护、集中式饮用水生产和输送以及安全监督管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事饮用水水源地保护、集中式饮用水生产和输送以及安全监督管理等活动，适用本条例。」
-/
def domain_6d672fd32cbf_3 : Domain := ⟨"四川省", "广安市", "从事饮用水水源地保护、集中式饮用水生产和输送以及安全监督管理等活动", false⟩
def check_6d672fd32cbf_3 := route domain_6d672fd32cbf_3
theorem rule_6d672fd32cbf_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d672fd32cbf_3 p c fact other = .included ↔ territory domain_6d672fd32cbf_3 p c ∧
    fact domain_6d672fd32cbf_3.subject = .yes ∧ (domain_6d672fd32cbf_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d672fd32cbf_3 p c fact other
example : check_6d672fd32cbf_3 "四川省" "广安市" (fun _ => .yes) .no = .included := by decide
example : check_6d672fd32cbf_3 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d672fd32cbf_3 "四川省" "广安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文
第十一条　邓小平故里历史文化遗存保护规划，应当包括下列内容：
（一）保护对象、保护原则和保护内容，包括保护范围和建设控制地带界线、相应的保护控制措施；
（二）经评估认定的历史文化价值、特点，问题排查、分析及解决办法；
（三）保护范围内建（构）筑物和环境要素的分类保护整治要求、历史建筑编号、保护利用的内容和要求；
（四）传承和弘扬中华优秀传统文化的内容和规划措施；
（五）改善交通等基础设施、公共服务设施、居住环境的规划方案；
（六）运用现代科学技术手段保护、管理和传承、利用的措施；
（七）规划实施保障措施；
（八）其他应当纳入保护规划的内容。
邓小平故里历史文化遗存保护规划，应当与国土空间规划、专项规划相衔接。
分项义务 · 「邓小平故里历史文化遗存保护规划，应当包括下列内容：」
-/
def check_23d23624f703_11 := review .obligation 8
theorem rule_23d23624f703_11 (xs : List Item) :
    check_23d23624f703_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_23d23624f703_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_23d23624f703_11 (List.replicate 8 .yes) = .clear := by decide
example : check_23d23624f703_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_23d23624f703_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文
第四十六条　邓小平故里历史文化遗存保护范围内的经营者，应当依法文明经营，不得从事下列行为：
（一）欺诈、误导消费者；
（二）在游人集散地等公共场所采取拉客、揽客方式兜售商品或者提供服务；
（三）擅自搭棚、设摊、设点、占道或者扩大经营面积；
（四）拦截、追撵机动车揽客或者兜售商品；
（五）使用高噪音设施设备招揽顾客、举行活动；
（六）其他侵犯消费者权益或者扰乱经营秩序、交通秩序的行为。
市、县级人民政府有关职能部门，应当对邓小平故里历史文化遗存保护范围内经营的商品、服务价格进行监督管理，保护消费者合法权益。
分项禁止 · 「邓小平故里历史文化遗存保护范围内的经营者，应当依法文明经营，不得从事下列行为：」
-/
def check_23d23624f703_46 := review .prohibition 6
theorem rule_23d23624f703_46 (xs : List Item) :
    check_23d23624f703_46 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_23d23624f703_46 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_23d23624f703_46 (List.replicate 6 .no) = .clear := by decide
example : check_23d23624f703_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_23d23624f703_46 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
