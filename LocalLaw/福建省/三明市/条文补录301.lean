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

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文
第六条　市万寿岩遗址保护管理机构按照规定负责遗址的具体保护、管理、研究和利用工作，应当履行下列职责：
（一）负责万寿岩遗址保护规划的具体实施；
（二）保护遗址安全和环境风貌，防火防盗、治理水患、加固危岩，防范水蚀风化等灾害发生；
（三）监测、维护古人类生产生活区域的文物本体；
（四）展示出土文物和有关资料，开展学术研究和科普宣传教育，建立遗址信息数据库，向社会提供遗址信息展示服务；
（五）巡视检查遗址，及时发现、制止破坏遗址及其环境风貌的行为；
（六）配合遗址的考古发掘，会同有关部门对遗址内考古发掘活动进行监督；
（七）其他与遗址保护有关的工作。
分项义务 · 「市万寿岩遗址保护管理机构按照规定负责遗址的具体保护、管理、研究和利用工作，应当履行下列职责：」
-/
def check_c289e5bf08d1_6 := review .obligation 7
theorem rule_c289e5bf08d1_6 (xs : List Item) :
    check_c289e5bf08d1_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c289e5bf08d1_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c289e5bf08d1_6 (List.replicate 7 .yes) = .clear := by decide
example : check_c289e5bf08d1_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_c289e5bf08d1_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第十四条　在重点保护区内禁止下列行为：
（一）房地产开发；
（二）新建、改建、扩建与山体保护规划不相符的其他建（构）筑物；
（三）挖砂、取土、采石、挖土洗砂；
（四）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾；
（五）毁林开垦和其他毁坏林木、林地的行为；
（六）烧荒、烧秸秆、野炊等野外用火；
（七）法律法规规定的其他破坏山体的行为。
在一般保护区内，不得从事前款第三项至第七项规定的行为；从事房地产开发和新建、改建、扩建其他建（构）筑物的，应当依照法律法规的规定，报有关主管部门批准。
分项禁止 · 「在重点保护区内禁止下列行为：」
-/
def check_ff7e433215ed_14 := review .prohibition 7
theorem rule_ff7e433215ed_14 (xs : List Item) :
    check_ff7e433215ed_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_ff7e433215ed_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_ff7e433215ed_14 (List.replicate 7 .no) = .clear := by decide
example : check_ff7e433215ed_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff7e433215ed_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第十六条　在二级保护区内除第十五条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）建设畜禽养殖场、养殖小区；
（三）设置排污口；
（四）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（五）堆放、存贮可能造成水体污染的固体废弃物或者其他污染物；
（六）直接排放竹笋加工产生的废水；
（七）法律、法规禁止的其他行为。
在二级保护区内已建成的排放污染物的建设项目，由市、水库水源保护区域所在的县级人民政府责令拆除或者关闭。
分项禁止 · 「在二级保护区内除第十五条禁止的行为外，还禁止下列行为：」
-/
def check_c728bf1fa98c_16 := review .prohibition 7
theorem rule_c728bf1fa98c_16 (xs : List Item) :
    check_c728bf1fa98c_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c728bf1fa98c_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c728bf1fa98c_16 (List.replicate 7 .no) = .clear := by decide
example : check_c728bf1fa98c_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_c728bf1fa98c_16 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第十七条　在一级保护区内除第十五条、第十六条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）网箱养殖、投饵类水产养殖；
（三）旅游、游泳、垂钓；
（四）放养畜禽；
（五）新增果茶林；
（六）法律、法规禁止的其他行为。
在一级保护区内已建成的与供水设施和保护水源无关的建设项目，由市、三元区人民政府责令拆除或者关闭。
分项禁止 · 「在一级保护区内除第十五条、第十六条禁止的行为外，还禁止下列行为：」
-/
def check_c728bf1fa98c_17 := review .prohibition 6
theorem rule_c728bf1fa98c_17 (xs : List Item) :
    check_c728bf1fa98c_17 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c728bf1fa98c_17 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c728bf1fa98c_17 (List.replicate 6 .no) = .clear := by decide
example : check_c728bf1fa98c_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_c728bf1fa98c_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第二十九条　市人民政府水库水源保护管理机构对水库水源进行统一保护管理，履行下列职责：
（一）对水库水源进行日常巡查，发现水质异常和违法行为及时处理或者报告相关部门处理；
（二）对水库水源保护设施进行管护；
（三）执行水库合理水位；
（四）开展水库水环境综合整治以及生态修复；
（五）配合开展水库水源保护执法；
（六）行使法律法规授予的其他职权。
分项义务 · 「市人民政府水库水源保护管理机构对水库水源进行统一保护管理，履行下列职责：」
-/
def check_c728bf1fa98c_29 := review .obligation 6
theorem rule_c728bf1fa98c_29 (xs : List Item) :
    check_c728bf1fa98c_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c728bf1fa98c_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c728bf1fa98c_29 (List.replicate 6 .yes) = .clear := by decide
example : check_c728bf1fa98c_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_c728bf1fa98c_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文
第二条　本市行政区域内的公共文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的公共文明行为促进工作，适用本条例。」
-/
def domain_1ad5a704dfeb_2 : Domain := ⟨"福建省", "三明市", "的公共文明行为促进工作", false⟩
def check_1ad5a704dfeb_2 := route domain_1ad5a704dfeb_2
theorem rule_1ad5a704dfeb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ad5a704dfeb_2 p c fact other = .included ↔ territory domain_1ad5a704dfeb_2 p c ∧
    fact domain_1ad5a704dfeb_2.subject = .yes ∧ (domain_1ad5a704dfeb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ad5a704dfeb_2 p c fact other
example : check_1ad5a704dfeb_2 "福建省" "三明市" (fun _ => .yes) .no = .included := by decide
example : check_1ad5a704dfeb_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ad5a704dfeb_2 "福建省" "三明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十六条　携带犬只出户，应当遵守下列规定：
（一）不得由无民事行为能力人或者限制民事行为能力人单独牵引犬只；
（二）为犬只佩戴犬牌；
（三）采取为犬只束犬绳（链）并为大型犬佩戴嘴套等安全防范措施，犬绳（链）长度不超过一点五米；
（四）主动避让他人；
（五）即时清除犬只粪便；
（六）进入公共楼道、电梯等狭小空间应当近身约束犬只、为犬只佩戴嘴套或者将犬只装入犬袋（笼），并错开高峰时间；
（七）携带犬只乘坐出租（网约）车的，应当征得驾驶员和同车乘客同意；
（八）法律法规的其他有关规定。
因免疫、诊疗需要，携带禁养犬进入本条例施行区域的，应当将犬只装入犬袋（笼）。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_09e3fa417a65_16 := review .obligation 8
theorem rule_09e3fa417a65_16 (xs : List Item) :
    check_09e3fa417a65_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_09e3fa417a65_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_09e3fa417a65_16 (List.replicate 8 .yes) = .clear := by decide
example : check_09e3fa417a65_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_09e3fa417a65_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第二条　本条例适用于本市行政区域内的城市建成区，以及县（市、区）人民政府确定实行城市化管理的其他区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区，以及县（市、区）人民政府确定实行城市化管理的其他区域。」
-/
def domain_54cd20e80166_2 : Domain := ⟨"福建省", "三明市", "的城市建成区，以及县（市、区）人民政府确定实行城市化管理的其他区域", false⟩
def check_54cd20e80166_2 := route domain_54cd20e80166_2
theorem rule_54cd20e80166_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54cd20e80166_2 p c fact other = .included ↔ territory domain_54cd20e80166_2 p c ∧
    fact domain_54cd20e80166_2.subject = .yes ∧ (domain_54cd20e80166_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54cd20e80166_2 p c fact other
example : check_54cd20e80166_2 "福建省" "三明市" (fun _ => .yes) .no = .included := by decide
example : check_54cd20e80166_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54cd20e80166_2 "福建省" "三明市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第十四条　市容和环境卫生责任人应当遵守下列规定：
（一）保持责任区内市容整洁，不得违反规定实施搭建、堆放、设摊、停车、张贴、涂写、刻画、吊挂等行为；
（二）保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水等现象；
（三）按照规定设置环境卫生设施，保持整洁、完好；
（四）法律、法规规定的其他市容和环境卫生责任。
市容和环境卫生责任人对责任区内他人违反市容和环境卫生管理规定的行为，应当劝阻、制止；劝阻、制止无效的，应当向城市管理行政执法部门反映。
分项义务 · 「市容和环境卫生责任人应当遵守下列规定：」
-/
def check_54cd20e80166_14 := review .obligation 4
theorem rule_54cd20e80166_14 (xs : List Item) :
    check_54cd20e80166_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_54cd20e80166_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_54cd20e80166_14 (List.replicate 4 .yes) = .clear := by decide
example : check_54cd20e80166_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_54cd20e80166_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第十五条　建筑物、构筑物的容貌应当符合下列规定：
（一）新建、扩建、改建的建筑物、构筑物符合规划设计要求，造型、装饰等与周围环境协调；
（二）建筑物、构筑物的外立面保持完好、整洁、美观；
（三）建筑物的屋顶和公共楼道保持整洁，不得堆放杂物；
（四）主要街道两侧和重点区域建筑物的阳台外、窗外不得堆放、吊挂物品；
（五）主要街道两侧和重点区域建筑物的外立面安装的窗栏、防护网、遮阳（雨）篷等设施符合城市容貌标准，并保持安全、整洁、完好。
建筑物、构筑物的外立面出现污损影响市容的，管理者应当及时整修、清洁。
分项义务 · 「建筑物、构筑物的容貌应当符合下列规定：」
-/
def check_54cd20e80166_15 := review .obligation 5
theorem rule_54cd20e80166_15 (xs : List Item) :
    check_54cd20e80166_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_54cd20e80166_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_54cd20e80166_15 (List.replicate 5 .yes) = .clear := by decide
example : check_54cd20e80166_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_54cd20e80166_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第十九条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路路面保持平整、完好，人行步道砖保持无破损、无松动，路缘石、无障碍设施保持完好；
（二）立交桥、人行天桥、地下通道保持整洁、完好；
（三）道路和桥梁上设置的隔离墩、防护栏、防护墙、隔音板和照明、排水等设施保持整洁、完好、有效；
道路及其附属设施出现污损、移位、空缺的，所有者或者管理者应当及时清洁、修复、更换、补齐。
分项义务 · 「城市道路及其附属设施的容貌应当符合下列规定：」
-/
def check_54cd20e80166_19 := review .obligation 3
theorem rule_54cd20e80166_19 (xs : List Item) :
    check_54cd20e80166_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_54cd20e80166_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_54cd20e80166_19 (List.replicate 3 .yes) = .clear := by decide
example : check_54cd20e80166_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_54cd20e80166_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第二十三条　主要街道两侧和重点区域的商铺经营者应当遵守下列规定：
（一）保持门店外立面美观、整洁，牌匾、标识、灯箱等规范、整洁；
（二）店内设置垃圾收集容器，并按规定的时间、方式投放垃圾；
（三）不得向店外清扫、倾倒垃圾、污水、油污等废弃物；
（四）不得超出门、窗进行店外经营、作业或者展示商品；
（五）不得在店外堆放、吊挂、晾晒物品；
（六）不得在人行道上设置隔离墩、车位锁等障碍物；
（七）不得设置道路路缘接坡。
分项义务 · 「主要街道两侧和重点区域的商铺经营者应当遵守下列规定：」
-/
def check_54cd20e80166_23 := review .obligation 7
theorem rule_54cd20e80166_23 (xs : List Item) :
    check_54cd20e80166_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_54cd20e80166_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_54cd20e80166_23 (List.replicate 7 .yes) = .clear := by decide
example : check_54cd20e80166_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_54cd20e80166_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第五条　建立完善名城保护工作协调机制，统筹解决名城保护工作中的重大问题，具体工作由县名城保护管理机构负责，履行下列职责：
（一）牵头组织编制名城保护利用专项规划，并研究制定实施方案；
（二）会同有关部门编制名城保护专项资金计划；
（三）组织开展名城日常保护、巡查，并配合开展名城保护执法；
（四）组织开展名城文化品牌创建、文化交流和研究，参与编制利用名城资源的旅游规划；
（五）指导街肆景观设计方案、保护与活化利用工程建设方案等；
（六）收集、整理名城的各类档案资料，建立名城档案数据库，实施数字化管理；
（七）县人民政府赋予的其他职责。
县名城保护管理机构应当建立专家咨询机制，为保护中的重大事项提供评审、论证、咨询等服务。
分项义务 · 「建立完善名城保护工作协调机制，统筹解决名城保护工作中的重大问题，具体工作由县名城保护管理机构负责，履行下列职责：」
-/
def check_f75aaeb10db0_5 := review .obligation 7
theorem rule_f75aaeb10db0_5 (xs : List Item) :
    check_f75aaeb10db0_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f75aaeb10db0_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f75aaeb10db0_5 (List.replicate 7 .yes) = .clear := by decide
example : check_f75aaeb10db0_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_f75aaeb10db0_5 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
