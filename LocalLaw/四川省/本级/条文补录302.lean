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

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第四十七条　对濒临消失、活态传承困难的项目，县级以上地方人民政府文化主管部门应当会同有关部门制定抢救保护方案，予以重点抢救性保护。抢救性保护应当采取下列措施：
（一）采用文字、图片、录音、录像等方式进行记录、整理、保存、建档；
（二）征集、保存相关资料实物；
（三）保护相关场所及遗迹；
（四）采取特殊措施培养传承人；
（五）其他抢救性保护措施。
分项义务 · 「抢救性保护应当采取下列措施：」
-/
def check_250e377c926c_47 := review .obligation 5
theorem rule_250e377c926c_47 (xs : List Item) :
    check_250e377c926c_47 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_250e377c926c_47 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_250e377c926c_47 (List.replicate 5 .yes) = .clear := by decide
example : check_250e377c926c_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_250e377c926c_47 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文
第二十条　非税收入执收单位履行下列职责：
（一）向社会公示属于本单位征收的非税收入项目以及征收的依据、范围、标准、对象、期限、程序和财政票据样式等有关事项；
（二）按照规定征收和解缴非税收入；
（三）记录、汇总、核对征收情况，并定期报送同级财政部门；
（四）宣传非税收入征收管理的法律、法规、规章及相关规定；
（五）执行非税收入征收管理的其他规定。
分项义务 · 「非税收入执收单位履行下列职责：」
-/
def check_9285a0a8458d_20 := review .obligation 5
theorem rule_9285a0a8458d_20 (xs : List Item) :
    check_9285a0a8458d_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9285a0a8458d_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9285a0a8458d_20 (List.replicate 5 .yes) = .clear := by decide
example : check_9285a0a8458d_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_9285a0a8458d_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第十五条　省、设区的市、自治州（简称"省、市、州"）人民政府财政部门和县级人民政府应当在本级人民代表大会会议举行三十日前，将预算草案的初步方案提交本级人民代表大会有关专门委员会和县级人民代表大会常务委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构征求意见。
预算草案初步方案应当包括下列内容：
（一）上一年预算执行情况和本年预算草案报告；
（二）一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算的收支预算表及收支平衡表；
（三）部门预算草案及预算绩效目标；
（四）财政专项资金预算安排计划表及预算绩效目标；
（五）上级转移支付和对下级转移支付计划表；
（六）重点支出、重大投资项目资金安排表及项目情况说明；
（七）上一年政府债务的规模、结构以及偿还情况，本年度政府债务偿还计划表；
（八）其他相关说明材料。
分项义务 · 「预算草案初步方案应当包括下列内容：」
-/
def check_d224da2c6165_15 := review .obligation 8
theorem rule_d224da2c6165_15 (xs : List Item) :
    check_d224da2c6165_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d224da2c6165_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d224da2c6165_15 (List.replicate 8 .yes) = .clear := by decide
example : check_d224da2c6165_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_d224da2c6165_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第二十三条　预算执行情况报告应当包括下列内容：
（一）预算收支完成情况；
（二）财政政策执行情况；
（三）重点支出和重大投资项目预算执行情况；
（四）政府债务管理情况；
（五）落实本级人民代表大会批准预算的决议情况；
（六）预算执行和管理中存在的主要问题；
（七）下一步拟采取的主要措施；
（八）其他与预算执行相关的情况。
分项义务 · 「预算执行情况报告应当包括下列内容：」
-/
def check_d224da2c6165_23 := review .obligation 8
theorem rule_d224da2c6165_23 (xs : List Item) :
    check_d224da2c6165_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d224da2c6165_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d224da2c6165_23 (List.replicate 8 .yes) = .clear := by decide
example : check_d224da2c6165_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_d224da2c6165_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第三十七条　决算草案及其报告，应当真实、准确、完整反映预算执行结果。
决算草案应当与预算相对应，按照本级人民代表大会批准的预算所列科目编制，按照预算数、调整预算数以及决算数分别列出，并与上年决算数作出比较，数额变化较大的科目应当作出说明。
决算报告应当包括下列内容：
（一）贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况；
（二）重大收支政策落实情况；
（三）收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因；
（四）政府债务规模、结构、使用、偿还及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因，政府债券资金使用绩效总体情况；
（五）重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况；
（六）财政管理与改革的推进情况；
（七）其他需要报告的事项。
分项义务 · 「决算报告应当包括下列内容：」
-/
def check_d224da2c6165_37 := review .obligation 7
theorem rule_d224da2c6165_37 (xs : List Item) :
    check_d224da2c6165_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d224da2c6165_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d224da2c6165_37 (List.replicate 7 .yes) = .clear := by decide
example : check_d224da2c6165_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_d224da2c6165_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文
第十三条　风景名胜区总体规划的编制，应当体现人与自然和谐相处、区域协调发展和经济社会全面进步的要求，坚持保护优先、开发服从保护的原则，突出风景名胜资源的自然特性、文化内涵和地方特色。
风景名胜区总体规划应当包括下列内容：
（一）风景资源评价；
（二）生态资源保护措施、重大建设项目布局、开发利用强度；
（三）风景名胜区的功能结构和空间布局；
（四）禁止开发和限制开发的范围；
（五）风景名胜区的游客容量；
（六）有关专项规划。
风景名胜区应当自设立之日起2年内编制完成总体规划。总体规划的规划期一般为20年。
组织编制风景名胜区总体规划，应当在规划编制过程中依法进行生态环境影响评价，编写该规划有关生态环境影响的篇章或者说明。
分项义务 · 「风景名胜区总体规划应当包括下列内容：」
-/
def check_176ca4b79cef_13 := review .obligation 6
theorem rule_176ca4b79cef_13 (xs : List Item) :
    check_176ca4b79cef_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_176ca4b79cef_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_176ca4b79cef_13 (List.replicate 6 .yes) = .clear := by decide
example : check_176ca4b79cef_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_176ca4b79cef_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第六条　县级以上地方人民政府设立食品安全委员会，履行下列职责：
（一）贯彻落实国家关于食品安全工作的重大方针政策，分析食品安全形势，研究制定食品安全规划和措施，部署食品安全工作；
（二）统筹协调指导本行政区域食品安全工作，督促本级人民政府有关部门和下级人民政府履行食品安全工作职责，落实食品安全属地管理责任；
（三）提出食品安全监督管理的重大政策措施，并督促落实；
（四）组织食品安全事故处置及责任调查处理；
（五）本级人民政府规定的其他职责。
县级以上地方人民政府食品安全委员会可以成立专家委员会，为有关决策、评估和执法提供专家意见。
分项义务 · 「县级以上地方人民政府设立食品安全委员会，履行下列职责：」
-/
def check_d040942681ff_6 := review .obligation 5
theorem rule_d040942681ff_6 (xs : List Item) :
    check_d040942681ff_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d040942681ff_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d040942681ff_6 (List.replicate 5 .yes) = .clear := by decide
example : check_d040942681ff_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_d040942681ff_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第二十八条　食品配送服务者配送食品应当遵守下列规定：
（一）配送食品的包、箱等容器、设备应当安全、无害，符合保证食品安全所需的温度等特殊要求，并定期清洁、消毒；
（二）配送食品时应当采取防尘、防水、防虫等措施；
（三）法律、法规、规章规定的其他要求。
分项义务 · 「食品配送服务者配送食品应当遵守下列规定：」
-/
def check_d040942681ff_28 := review .obligation 3
theorem rule_d040942681ff_28 (xs : List Item) :
    check_d040942681ff_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d040942681ff_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d040942681ff_28 (List.replicate 3 .yes) = .clear := by decide
example : check_d040942681ff_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_d040942681ff_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第三十三条　食用农产品集中交易市场开办者应当遵守下列规定：
（一）按照集中交易市场管理相关技术规范，对经营区域进行合理布局、划分；
（二）建立健全食品安全管理制度，配备与其经营规模相适应的专职或者兼职食品安全管理人员、专业技术人员；
（三）建立食用农产品检查制度，对销售者的销售环境和条件以及食用农产品质量安全状况进行检查；
（四）批发市场开办者与入场销售者签订食用农产品质量安全协议，明确双方食用农产品质量安全权利义务；
（五）建立入场销售者档案，如实记录销售者名称或者姓名、社会信用代码或者身份证号码、联系方式、住所，以及食用农产品主要品种、产地等信息，档案保存期限不得少于销售者停止销售后六个月；
（六）查验入场销售者的身份证明，食用农产品承诺达标合格证或者其他合格证明，并留存其复印件或者电子文档；
（七）发现食品安全违法行为或者存在食品安全突发事件潜在风险的，应当及时制止，并向所在地县级人民政府市场监督管理部门报告；
（八）建立食用农产品质量安全信息公示制度，在市场显著位置设置信息公示栏，公示食品安全管理制度、食品安全管理人员和专业技术人员、食用农产品检验检测结果、监督检查结果、风险分级结果、不合格食用农产品处理情况和投诉举报电话等信息；
（九）协助、配合市场监督管理、农业农村等部门开展食用农产品抽样检验，处理涉及本市场内食用农产品质量安全问题的投诉和违法行为；
（十）法律、法规和规章规定的其他义务。
分项义务 · 「食用农产品集中交易市场开办者应当遵守下列规定：」
-/
def check_d040942681ff_33 := review .obligation 10
theorem rule_d040942681ff_33 (xs : List Item) :
    check_d040942681ff_33 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d040942681ff_33 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d040942681ff_33 (List.replicate 10 .yes) = .clear := by decide
example : check_d040942681ff_33 (List.replicate 10 .unknown) = .pending := by decide
example : check_d040942681ff_33 (List.replicate 9 .no) = .wrongCount := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第三十四条　食用农产品销售者对其销售的食用农产品质量安全负责，除应当履行食用农产品相关法律法规规定的义务外，还应当遵守下列规定：
（一）保持食用农产品存放环境安全、无毒、无害、清洁，不得将食用农产品与有毒、有害物品混放，不得在食用农产品包装、清洗、保鲜、贮存、运输等过程中添加可能危害人体健康的物质；
（二）按照规定查验食用农产品承诺达标合格证或者其他合格证明，不符合要求的，不得采购和销售；
（三）配合市场监督管理、农业农村等部门开展食用农产品抽样检验、溯源调查处理等工作。
鼓励食用农产品销售企业配备相应的检验设备和检验人员或者委托检验机构，对所销售的食用农产品进行抽样检验或者快速检测。
鼓励食用农产品销售企业与农产品生产企业、农民专业合作社等生产经营主体签订食用农产品质量安全合作协议。
分项义务 · 「食用农产品销售者对其销售的食用农产品质量安全负责，除应当履行食用农产品相关法律法规规定的义务外，还应当遵守下列规定：」
-/
def check_d040942681ff_34 := review .obligation 3
theorem rule_d040942681ff_34 (xs : List Item) :
    check_d040942681ff_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d040942681ff_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d040942681ff_34 (List.replicate 3 .yes) = .clear := by decide
example : check_d040942681ff_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_d040942681ff_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第六十六条　入网餐饮服务提供者配送食品应当遵守下列规定：
（一）盛放食品的容器、餐具、饮具和直接接触食品的包装材料应当符合食品安全标准和相关要求；
（二）使用封签或者一次性封口包装袋等方式对配送的食品进行封装；
（三）在容器、包装或者随附单据上，标注制作时间、保质期或者食用时间提示、经营者名称和联系方式等信息；
（四）提供具有保鲜、保温、冷藏或者冷冻等特殊要求食品的，应当采取保证食品安全的措施；
（五）法律、法规、规章规定的其他要求。
餐饮配送服务人员在接收时发现需配送的食品未按照规定封装或者封签、封口损坏的，有权拒绝配送。消费者在接收时发现配送的食品未按照规定封装或者封签、封口损坏的，有权拒绝签收。
鼓励高等院校、医院、写字楼等网络订餐较集中的场所为设置餐饮配送无接触存取设施提供便利。餐饮配送无接触存取设施应当定期清洁、消毒、维护。
分项义务 · 「入网餐饮服务提供者配送食品应当遵守下列规定：」
-/
def check_d040942681ff_66 := review .obligation 5
theorem rule_d040942681ff_66 (xs : List Item) :
    check_d040942681ff_66 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d040942681ff_66 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d040942681ff_66 (List.replicate 5 .yes) = .clear := by decide
example : check_d040942681ff_66 (List.replicate 5 .unknown) = .pending := by decide
example : check_d040942681ff_66 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第十八条　地表水饮用水水源二级保护区内，除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由县级以上地方人民政府责令拆除或者关闭；
（二）禁止从事经营性取土和采石（砂）等活动；
（三）禁止围水造田；
（四）禁止使用农药；禁止丢弃农药、农药包装物或者清洗施药器械；限制使用化肥；
（五）禁止修建坟墓；
（六）禁止丢弃及掩埋动物尸体；
（七）禁止从事网箱养殖、施肥养鱼和超标准养殖等污染饮用水水体的活动；
（八）从事旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体；
（九）道路、桥梁、码头及其他可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
分项义务 · 「地表水饮用水水源二级保护区内，除遵守本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_9a7ad601dfb4_18 := review .obligation 9
theorem rule_9a7ad601dfb4_18 (xs : List Item) :
    check_9a7ad601dfb4_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9a7ad601dfb4_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9a7ad601dfb4_18 (List.replicate 9 .yes) = .clear := by decide
example : check_9a7ad601dfb4_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_9a7ad601dfb4_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第十九条　地表水饮用水水源一级保护区内，除遵守本条例第十七条和第十八条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；已建成的与供水设施和保护水源无关的建设项目，由县级以上地方人民政府责令拆除或者关闭；
（二）禁止使用化肥；
（三）禁止设置畜禽养殖场；
（四）禁止与保护水源无关的船舶停靠、装卸；
（五）禁止在水体清洗机动车辆；
（六）禁止从事旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
分项义务 · 「地表水饮用水水源一级保护区内，除遵守本条例第十七条和第十八条规定外，还应当遵守下列规定：」
-/
def check_9a7ad601dfb4_19 := review .obligation 6
theorem rule_9a7ad601dfb4_19 (xs : List Item) :
    check_9a7ad601dfb4_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9a7ad601dfb4_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9a7ad601dfb4_19 (List.replicate 6 .yes) = .clear := by decide
example : check_9a7ad601dfb4_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_9a7ad601dfb4_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第四十六条　在高速公路上行驶，应当遵守下列规定：
（一）不得穿越中央隔离带；
（二）不得在车道上下人员或者装卸货物；
（三）从匝道驶入行车道时，应当在加速车道内提高车速并开启左转向灯，不得妨碍行车道内车辆的通行；
（四）从应急车道驶入行车道时，应当在应急车道内提高车速并开启左转向灯，不得妨碍行车道内车辆的通行；
（五）遇前方交通阻塞时，应当在行车道内等候或者依次通行，开启危险报警闪光灯，不得驶入应急车道或者路肩。
分项义务 · 「在高速公路上行驶，应当遵守下列规定：」
-/
def check_e5669cdbddaf_46 := review .obligation 5
theorem rule_e5669cdbddaf_46 (xs : List Item) :
    check_e5669cdbddaf_46 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e5669cdbddaf_46 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e5669cdbddaf_46 (List.replicate 5 .yes) = .clear := by decide
example : check_e5669cdbddaf_46 (List.replicate 5 .unknown) = .pending := by decide
example : check_e5669cdbddaf_46 (List.replicate 4 .no) = .wrongCount := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第四十八条　车辆通过隧道时应当遵守下列规定：
（一）进入隧道前注意观察交通信号，并开启灯光装置；
（二）在隧道内依次通行，不得随意穿插、变道行驶；
（三）除车辆发生故障不能继续行驶外，隧道内严禁停车。
高速公路隧道入口前方的限速标志应当按二十公里/小时速度级差设置。
隧道群、特长隧道出口适当位置应当按照规定设置限速标志。
分项义务 · 「车辆通过隧道时应当遵守下列规定：」
-/
def check_e5669cdbddaf_48 := review .obligation 3
theorem rule_e5669cdbddaf_48 (xs : List Item) :
    check_e5669cdbddaf_48 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e5669cdbddaf_48 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e5669cdbddaf_48 (List.replicate 3 .yes) = .clear := by decide
example : check_e5669cdbddaf_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_e5669cdbddaf_48 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
