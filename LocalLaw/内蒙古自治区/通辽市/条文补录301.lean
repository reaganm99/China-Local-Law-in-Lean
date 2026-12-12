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

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第二条　本条例适用于本市行政区域内的城市供水、用水及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城市供水、用水及相关管理活动。」
-/
def domain_4b196dc35cd1_2 : Domain := ⟨"内蒙古自治区", "通辽市", "的城市供水、用水及相关管理活动", false⟩
def check_4b196dc35cd1_2 := route domain_4b196dc35cd1_2
theorem rule_4b196dc35cd1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b196dc35cd1_2 p c fact other = .included ↔ territory domain_4b196dc35cd1_2 p c ∧
    fact domain_4b196dc35cd1_2.subject = .yes ∧ (domain_4b196dc35cd1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b196dc35cd1_2 p c fact other
example : check_4b196dc35cd1_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_4b196dc35cd1_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b196dc35cd1_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第十条　责任人应当履行下列责任：
（一）保持市容整洁，无擅自改变建（构）筑物外立面及搭建、张贴、涂写、刻画、吊挂、堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）按照规范设置环境卫生设施，并保持整洁、完好；
（四）按照规定的责任区域、标准和时限清除冰雪，并运送到指定地点。
分项义务 · 「责任人应当履行下列责任：」
-/
def check_a49dbf7bc2f6_10 := review .obligation 4
theorem rule_a49dbf7bc2f6_10 (xs : List Item) :
    check_a49dbf7bc2f6_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a49dbf7bc2f6_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a49dbf7bc2f6_10 (List.replicate 4 .yes) = .clear := by decide
example : check_a49dbf7bc2f6_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_a49dbf7bc2f6_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文
第二条　本条例适用于本市行政区域内城市排水的规划、建设、管理、运行、维护等活动。
地域和事项 · 「本条例适用于本市行政区域内城市排水的规划、建设、管理、运行、维护等活动。」
-/
def domain_b81ffa0b4bf9_2 : Domain := ⟨"内蒙古自治区", "通辽市", "城市排水的规划、建设、管理、运行、维护等活动", false⟩
def check_b81ffa0b4bf9_2 := route domain_b81ffa0b4bf9_2
theorem rule_b81ffa0b4bf9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b81ffa0b4bf9_2 p c fact other = .included ↔ territory domain_b81ffa0b4bf9_2 p c ∧
    fact domain_b81ffa0b4bf9_2.subject = .yes ∧ (domain_b81ffa0b4bf9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b81ffa0b4bf9_2 p c fact other
example : check_b81ffa0b4bf9_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_b81ffa0b4bf9_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b81ffa0b4bf9_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文
第十八条　排水户申请领取排水许可证应当具备下列条件：
（一）排放口的设置符合城市排水专项规划的要求；
（二）按照国家有关规定建设相应的沉淀池、隔油池、格栅井、残渣过滤池、毛发收集池或者化粪池等预处理设施和水质、水量检测设施；
（三）排放的污水符合国家或者地方规定的有关排放标准；
（四）法律、法规规定的其他条件。
符合前款规定条件的，由属地排水主管部门按照国家有关标准进行现场核查，核查通过后，核发排水许可证。
分项义务 · 「排水户申请领取排水许可证应当具备下列条件：」
-/
def check_b81ffa0b4bf9_18 := review .obligation 4
theorem rule_b81ffa0b4bf9_18 (xs : List Item) :
    check_b81ffa0b4bf9_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b81ffa0b4bf9_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b81ffa0b4bf9_18 (List.replicate 4 .yes) = .clear := by decide
example : check_b81ffa0b4bf9_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_b81ffa0b4bf9_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文
第二十八条　排水设施运行维护单位应当履行下列职责：
（一）建立巡查、检修等制度，按照国家规定提供排水设施地理信息，对排水设施进行全面检查、维护、清疏，保证设施的完好和正常运行；
（二）发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，及时采取警示、围蔽、疏通、维修、导流等处理措施，尽快恢复设施正常运行，并及时清洁地面；
（三）对清理排水管网以及泵站等产生的污泥，应当根据其特性和相关规定进行无害化处理处置；
（四）对破坏排水设施的行为，应当予以制止；不能制止的，及时向排水主管部门报告；
（五）法律、法规规定的其他职责。
分项义务 · 「排水设施运行维护单位应当履行下列职责：」
-/
def check_b81ffa0b4bf9_28 := review .obligation 5
theorem rule_b81ffa0b4bf9_28 (xs : List Item) :
    check_b81ffa0b4bf9_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b81ffa0b4bf9_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b81ffa0b4bf9_28 (List.replicate 5 .yes) = .clear := by decide
example : check_b81ffa0b4bf9_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_b81ffa0b4bf9_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第二条　本条例适用于本市行政区域内城市行道树的规划、建设、保护和管理等活动。
本条例所称行道树，是指种植在城市道路两侧及分车绿带，给车辆和行人遮荫并构成街景的乔木。
行道树相关设施，是指支撑架、灌溉设施、树池石、病虫害防治设施、标识标牌等。
地域和事项 · 「本条例适用于本市行政区域内城市行道树的规划、建设、保护和管理等活动。」
-/
def domain_d6cce980cd24_2 : Domain := ⟨"内蒙古自治区", "通辽市", "城市行道树的规划、建设、保护和管理等活动", false⟩
def check_d6cce980cd24_2 := route domain_d6cce980cd24_2
theorem rule_d6cce980cd24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6cce980cd24_2 p c fact other = .included ↔ territory domain_d6cce980cd24_2 p c ∧
    fact domain_d6cce980cd24_2.subject = .yes ∧ (domain_d6cce980cd24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6cce980cd24_2 p c fact other
example : check_d6cce980cd24_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_d6cce980cd24_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6cce980cd24_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_85a8039595e2_2 : Domain := ⟨"内蒙古自治区", "通辽市", "的大气污染防治及其监督管理活动", false⟩
def check_85a8039595e2_2 := route domain_85a8039595e2_2
theorem rule_85a8039595e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85a8039595e2_2 p c fact other = .included ↔ territory domain_85a8039595e2_2 p c ∧
    fact domain_85a8039595e2_2.subject = .yes ∧ (domain_85a8039595e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85a8039595e2_2 p c fact other
example : check_85a8039595e2_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_85a8039595e2_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85a8039595e2_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第六条　市、旗县级人民政府对本行政区域内的大气环境质量负责。并履行下列职责：
（一）将大气污染防治工作纳入国民经济和社会发展规划；
（二）将大气污染防治经费纳入财政预算，对煤改气、煤改电和其他清洁取暖项目建设给予财政补贴；
（三）每年向本级人民代表大会或者常务委员会报告大气污染防治执行情况，对发生的重大大气污染事件应当及时向本级人民代表大会常务委员会报告，依法接受监督；
（四）制定重污染天气应对预案，向上一级人民政府生态环境主管部门备案，并向社会公布，依据重污染天气预警等级，启动应对预案；
（五）严格控制新建、改建、扩建在生产经营活动中产生恶臭的工业类建设项目；
（六）清理整治辖区内排放大气污染物的散乱污企业；
（七）指导科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品；
（八）鼓励和支持采用先进适用技术，对秸秆、落叶等进行肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用；
（九）引进、支持和培养大气污染防治专业人才，鼓励开展大气污染防治科学技术研究，发展环境保护产业；
（十）实施公共交通优先发展计划，引导公民低碳出行，支持、推广应用节能环保型和新能源机动车船、非道路移动机械；
（十一）根据大气污染防治需要，建立健全协作机制，推行跨区域大气污染联防联控，加强联合监测、联合执法、交叉执法；
（十二）法律、法规规定的其他职责。
分项义务 · 「并履行下列职责：」
-/
def check_85a8039595e2_6 := review .obligation 12
theorem rule_85a8039595e2_6 (xs : List Item) :
    check_85a8039595e2_6 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_85a8039595e2_6 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_85a8039595e2_6 (List.replicate 12 .yes) = .clear := by decide
example : check_85a8039595e2_6 (List.replicate 12 .unknown) = .pending := by decide
example : check_85a8039595e2_6 (List.replicate 11 .no) = .wrongCount := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第七条　市人民政府生态环境主管部门对大气污染防治实施统一监督管理。并履行下列职责：
（一）按照自治区人民政府下达的重点大气污染物排放总量控制指标和环境空气质量约束性目标，编制重点大气污染物排放总量削减计划和环境空气质量限期达标规划，报市人民政府批准后组织实施，并向社会公开；
（二）会同有关部门依法确定向大气排放污染物的重点排污单位，并每年向社会公布；
（三）会同气象主管机构建立大气环境信息与气象信息共享、大气环境质量预测预报会商机制，联合发布预报预警信息；
（四）负责规模以上畜禽养殖场、养殖小区的污染防治工作，与其他主管部门之间实现信息共享；
（五）负责拆除供热管网覆盖区域分散供热燃煤锅炉；
（六）负责实行城市化管理的区域外，在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体物质，在禁止焚烧的区域和时段露天焚烧秸秆、杂草、落叶、树枝等产生烟尘污染物质的监督管理；
（七）向社会公布举报、投诉方式，依法处理举报、投诉事项；
（八）法律、法规规定的其他职责。
分项义务 · 「并履行下列职责：」
-/
def check_85a8039595e2_7 := review .obligation 8
theorem rule_85a8039595e2_7 (xs : List Item) :
    check_85a8039595e2_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_85a8039595e2_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_85a8039595e2_7 (List.replicate 8 .yes) = .clear := by decide
example : check_85a8039595e2_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_85a8039595e2_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第八条　市、旗县级人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。并履行下列职责：
（一）发展改革部门负责煤炭消费总量控制，规划煤炭市场，合理布局城市集中供热，推广清洁能源，组织实施清洁生产，发展循环经济，制定和完善大气环境保护等相关政策；
（二）工业和信息化部门负责组织推动工业企业技术改造和升级、淘汰落后产能，组织实施生产经营企业清洁能源替代改造，对企业料堆场扬尘实施监督管理；
（三）供热管理部门负责调整集中供热资源，老旧小区集中供热改造，提高实行城市化管理的区域集中供热和清洁能源供热率；
（四）自然资源部门负责矿山开采和加工的扬尘防治，加强石材加工场所的监督管理；
（五）住房城乡建设、公用事业、城市管理、交通运输、水务等部门依照职责负责工程施工扬尘、土壤扬尘、道路扬尘、料堆场扬尘监督管理；
（六）城市管理行政执法部门负责实行城市化管理的区域内餐饮服务业油烟污染、露天焚烧、露天烧烤的监督管理，与交通运输部门联合对道路扬尘实施监督管理；
（七）公安、交通运输、商务、市场监督管理等部门根据各自职责负责机动车以及非道路移动机械、油气回收治理、油品质量等监督管理；
（八）市场监督管理部门负责煤炭经营场所监督管理，依法取缔无照经营煤炭经营场所和高污染燃料禁燃区内煤炭经营场所；
（九）应急管理和公安等部门负责存储、销售、燃放烟花爆竹监督管理；
（十）农牧部门负责秸秆综合利用监督管理；
（十一）农牧、林业草原、生态环境等部门负责农业生产、畜禽养殖造成的大气污染等监督管理；
（十二）未规定监督管理主管部门的大气污染防治工作，由市、旗县级人民政府依法指定。
分项义务 · 「并履行下列职责：」
-/
def check_85a8039595e2_8 := review .obligation 12
theorem rule_85a8039595e2_8 (xs : List Item) :
    check_85a8039595e2_8 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_85a8039595e2_8 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_85a8039595e2_8 (List.replicate 12 .yes) = .clear := by decide
example : check_85a8039595e2_8 (List.replicate 12 .unknown) = .pending := by decide
example : check_85a8039595e2_8 (List.replicate 11 .no) = .wrongCount := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第十四条　重点排污和使用额定蒸发量或者额定功率达到国家、自治区规定以上燃煤锅炉的单位，应当履行下列义务：
（一）安装污染物排放自动监测设施，与生态环境主管部门联网，按照生态环境主管部门的要求运行管理；
（二）自动监测设施发生故障期间，应当开展人工监测；
（三）按照规定向社会公开监测数据；
（四）法律、法规规定的其他义务。
分项义务 · 「重点排污和使用额定蒸发量或者额定功率达到国家、自治区规定以上燃煤锅炉的单位，应当履行下列义务：」
-/
def check_85a8039595e2_14 := review .obligation 4
theorem rule_85a8039595e2_14 (xs : List Item) :
    check_85a8039595e2_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_85a8039595e2_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_85a8039595e2_14 (List.replicate 4 .yes) = .clear := by decide
example : check_85a8039595e2_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_85a8039595e2_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文
第二条　本条例适用于本市行政区域内政务服务便民热线的诉求办理和管理活动。
地域和事项 · 「本条例适用于本市行政区域内政务服务便民热线的诉求办理和管理活动。」
-/
def domain_fab52d7cb7af_2 : Domain := ⟨"内蒙古自治区", "通辽市", "政务服务便民热线的诉求办理和管理活动", false⟩
def check_fab52d7cb7af_2 := route domain_fab52d7cb7af_2
theorem rule_fab52d7cb7af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fab52d7cb7af_2 p c fact other = .included ↔ territory domain_fab52d7cb7af_2 p c ∧
    fact domain_fab52d7cb7af_2.subject = .yes ∧ (domain_fab52d7cb7af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fab52d7cb7af_2 p c fact other
example : check_fab52d7cb7af_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_fab52d7cb7af_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fab52d7cb7af_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文
第十八条　承办单位办理诉求应当遵守下列规定：
（一）及时联系诉求人，了解诉求具体情况，听取诉求人意见建议；
（二）按照热线工作机构规定的时限及时办理诉求；
（三）诉求办理完成后向诉求人反馈办理结果，征求诉求人对办理结果是否满意的意见，并向热线工作机构反馈办理情况；
（四）确需延长办理时限的，向热线工作机构说明理由和依据申请延期，并向诉求人说明理由、办理进度和办理期限；
（五）对受客观因素制约暂时无法解决的，向诉求人做好解释工作；
（六）因诉求人拒不配合或者无法与诉求人取得联系导致诉求无法办理的，提供证明材料经热线工作机构审核后终止办理。
分项义务 · 「承办单位办理诉求应当遵守下列规定：」
-/
def check_fab52d7cb7af_18 := review .obligation 6
theorem rule_fab52d7cb7af_18 (xs : List Item) :
    check_fab52d7cb7af_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fab52d7cb7af_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fab52d7cb7af_18 (List.replicate 6 .yes) = .clear := by decide
example : check_fab52d7cb7af_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_fab52d7cb7af_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文
第七条　开办者应当遵守下列规定：
（一）组织经营者在规定时间、起止区间内入市、撤市；
（二）建立并执行道路交通、食品安全、环境卫生、经营秩序、应急管理、争议处理、污染防治、治安、消防等管理制度，在早夜市起止点公示管理制度和监督方式等内容；
（三）早夜市周边应当具备公共厕所、垃圾收集、消防、照明、排污等设施，条件具备前应当设置临时设施；
（四）设立服务点，设置法定、合格的免费复检计量器具，配备灭火器材、分类垃圾桶、便民用品等设备设施；
（五）早夜市摊位收费的，公示收费标准，设免收摊位费公益区，符合国家规定的就业援助对象可以申请公益区摊位；
（六）法律、法规、规章的其他规定。
分项义务 · 「开办者应当遵守下列规定：」
-/
def check_ca1e47de9c90_7 := review .obligation 6
theorem rule_ca1e47de9c90_7 (xs : List Item) :
    check_ca1e47de9c90_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca1e47de9c90_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca1e47de9c90_7 (List.replicate 6 .yes) = .clear := by decide
example : check_ca1e47de9c90_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca1e47de9c90_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文
第八条　经营者应当遵守下列规定：
（一）按照规定的时段、位置经营；
（二）食品经营者应当遵守《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》的各项管理规定；
（三）使用法定、合格的计量器具；
（四）保持摊位及周围卫生清洁；
（五）使用符合国家标准要求的燃气气瓶、燃烧器具及配套设施；
（六）产生的声音昼间不超过60分贝，夜间不超过50分贝；
（七）法律、法规、规章的其他规定。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_ca1e47de9c90_8 := review .obligation 7
theorem rule_ca1e47de9c90_8 (xs : List Item) :
    check_ca1e47de9c90_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ca1e47de9c90_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ca1e47de9c90_8 (List.replicate 7 .yes) = .clear := by decide
example : check_ca1e47de9c90_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_ca1e47de9c90_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文
第二条　本市行政区域内应对极端天气，适用本条例。
本条例所称的极端天气，是指根据市、旗县级气象主管机构发布的，达到橙色预警信号的暴雨、暴雪、大风、寒潮、干旱，或者达到红色预警信号的冰雹、高温、沙尘暴等特殊天气。
地域和事项 · 「本市行政区域内应对极端天气，适用本条例。」
-/
def domain_aaaf00b61ab1_2 : Domain := ⟨"内蒙古自治区", "通辽市", "应对极端天气", false⟩
def check_aaaf00b61ab1_2 := route domain_aaaf00b61ab1_2
theorem rule_aaaf00b61ab1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aaaf00b61ab1_2 p c fact other = .included ↔ territory domain_aaaf00b61ab1_2 p c ∧
    fact domain_aaaf00b61ab1_2.subject = .yes ∧ (domain_aaaf00b61ab1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aaaf00b61ab1_2 p c fact other
example : check_aaaf00b61ab1_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_aaaf00b61ab1_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aaaf00b61ab1_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文
第八条　从事校外托管服务应当符合下列要求：
（一）依法进行市场主体登记或者民办非企业单位登记；
（二）服务场所、设施符合建筑、消防、卫生、食品经营、食品安全、燃气使用安全法律、法规、规章和本条例规定的相关条件；
（三）有与开办规模相适应的工作人员；
（四）在服务场所显著位置公布监督举报电话；
（五）法律、法规和规章规定的其他条件。
分项义务 · 「从事校外托管服务应当符合下列要求：」
-/
def check_de3ca5baed3b_8 := review .obligation 5
theorem rule_de3ca5baed3b_8 (xs : List Item) :
    check_de3ca5baed3b_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_de3ca5baed3b_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_de3ca5baed3b_8 (List.replicate 5 .yes) = .clear := by decide
example : check_de3ca5baed3b_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_de3ca5baed3b_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文
第十六条　校外托管机构及其工作人员不得实施下列行为：
（一）违规开展学科类培训活动；
（二）采取强迫或者诱导等方式向托管学生推销商品或者服务；
（三）传教或者宣扬含有淫秽、色情、暴力、邪教、迷信、赌博等危害学生身心健康、违背公序良俗内容的信息；
（四）对托管学生实施体罚、变相体罚或者其他侮辱人格尊严的行为；
（五）放任、唆使或者利用托管学生实施违法犯罪活动；
（六）法律、法规和规章规定不得实施的其他行为。
分项禁止 · 「校外托管机构及其工作人员不得实施下列行为：」
-/
def check_de3ca5baed3b_16 := review .prohibition 6
theorem rule_de3ca5baed3b_16 (xs : List Item) :
    check_de3ca5baed3b_16 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_de3ca5baed3b_16 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_de3ca5baed3b_16 (List.replicate 6 .no) = .clear := by decide
example : check_de3ca5baed3b_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_de3ca5baed3b_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文
第二条　本市行政区域内的移风易俗及其相关工作，适用本条例。
本条例所称移风易俗，是指根据法律法规、国家和自治区有关政策，摒弃高价彩礼、薄养厚葬、人情攀比、铺张浪费等陈规陋习，维护公序良俗，推行婚事新办、丧事简办、文明祭扫、余事内办、孝老爱亲等社会风尚，提升新时代社会文明程度的活动。
地域和事项 · 「本市行政区域内的移风易俗及其相关工作，适用本条例。」
-/
def domain_bb92fda25d60_2 : Domain := ⟨"内蒙古自治区", "通辽市", "的移风易俗及其相关工作", false⟩
def check_bb92fda25d60_2 := route domain_bb92fda25d60_2
theorem rule_bb92fda25d60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb92fda25d60_2 p c fact other = .included ↔ territory domain_bb92fda25d60_2 p c ∧
    fact domain_bb92fda25d60_2.subject = .yes ∧ (domain_bb92fda25d60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb92fda25d60_2 p c fact other
example : check_bb92fda25d60_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_bb92fda25d60_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb92fda25d60_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文
第二条　在本市行政区域内从事肉牛种源的保护利用、品种选育、生产经营等活动及其监督管理，适用本条例。
本条例所称肉牛种源，是指种牛及其卵子、精液、胚胎、基因物质等遗传材料。
地域和事项 · 「在本市行政区域内从事肉牛种源的保护利用、品种选育、生产经营等活动及其监督管理，适用本条例。」
-/
def domain_0c2dd2b2e6f6_2 : Domain := ⟨"内蒙古自治区", "通辽市", "从事肉牛种源的保护利用、品种选育、生产经营等活动及其监督管理", false⟩
def check_0c2dd2b2e6f6_2 := route domain_0c2dd2b2e6f6_2
theorem rule_0c2dd2b2e6f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c2dd2b2e6f6_2 p c fact other = .included ↔ territory domain_0c2dd2b2e6f6_2 p c ∧
    fact domain_0c2dd2b2e6f6_2.subject = .yes ∧ (domain_0c2dd2b2e6f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c2dd2b2e6f6_2 p c fact other
example : check_0c2dd2b2e6f6_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_0c2dd2b2e6f6_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c2dd2b2e6f6_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文
第五条　市、旗县级人民政府组织领导蒙医正骨保护工作，并履行下列职责：
（一）加强对蒙医正骨保护工作的组织和领导，将蒙医正骨保护和发展专项规划纳入本级国民经济和社会发展规划；
（二）设立蒙医正骨保护经费和专项资金，纳入本级财政预算，并监督保护经费和专项资金使用情况；
（三）批准、公布本级蒙医正骨非物质文化遗产代表性项目名录；
（四）扶持蒙医正骨非物质文化遗产代表性传承人开展传承活动；
（五）培养、引进蒙医正骨学科带头人和中青年骨干等蒙医正骨人才，并给予政策支持；
（六）组织有关部门加强蒙医正骨保护工作队伍建设；
（七）组织有关部门拟定、出台、向上申报与蒙医正骨密切相关的器材、药物、制剂、药酒等加工、贮存、使用技术规范和标准；
（八）修缮具有历史价值的蒙医正骨活动场所、设施；
（九）扶持、发展与蒙医正骨相关的器材、药物、制剂、药酒等研发、生产、销售骨干企业；
（十）组织有关部门宣传蒙医正骨诊疗技术和传统文化；
（十一）法律法规规定的其他职责。
分项义务 · 「市、旗县级人民政府组织领导蒙医正骨保护工作，并履行下列职责：」
-/
def check_79a6c54cd685_5 := review .obligation 11
theorem rule_79a6c54cd685_5 (xs : List Item) :
    check_79a6c54cd685_5 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_79a6c54cd685_5 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_79a6c54cd685_5 (List.replicate 11 .yes) = .clear := by decide
example : check_79a6c54cd685_5 (List.replicate 11 .unknown) = .pending := by decide
example : check_79a6c54cd685_5 (List.replicate 10 .no) = .wrongCount := by decide

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文
第六条　市、旗县级人民政府卫生健康主管部门负责蒙医正骨保护中的医药工作，并履行下列职责：
（一）组织协调有关部门制定蒙医正骨保护和发展专项规划，报本级人民政府批准后组织实施；
（二）会同同级文化主管部门开展本行政区域内的蒙医正骨保护工作；
（三）宣传、实施中医药法规和政策，推广蒙医正骨诊疗技术；
（四）建立蒙医正骨诊疗技术和从业人员数据库，公示并定期更新依法可以公开的信息；
（五）组织师承或者确有专长人员参加执业资格考核或者考试；
（六）开展蒙医正骨诊疗技术人员培训；
（七）组织制定蒙医正骨诊疗技术规范；
（八）组织协调有关部门依法设立蒙医正骨行业协会；
（九）会同医疗保障等部门按照国家和自治区有关规定将蒙医正骨药品、诊疗项目、医疗服务等纳入医疗保险目录；
（十）配合有关部门制定合理的、分档次的蒙医正骨医疗收费标准并定期予以修订；
（十一）依法查处利用蒙医正骨从事违法活动的行为；
（十二）法律法规规定的其他蒙医正骨保护职责。
分项义务 · 「市、旗县级人民政府卫生健康主管部门负责蒙医正骨保护中的医药工作，并履行下列职责：」
-/
def check_79a6c54cd685_6 := review .obligation 12
theorem rule_79a6c54cd685_6 (xs : List Item) :
    check_79a6c54cd685_6 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_79a6c54cd685_6 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_79a6c54cd685_6 (List.replicate 12 .yes) = .clear := by decide
example : check_79a6c54cd685_6 (List.replicate 12 .unknown) = .pending := by decide
example : check_79a6c54cd685_6 (List.replicate 11 .no) = .wrongCount := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文
第二条　本市行政区域内，蒙古族音乐类非物质文化遗产的调查、保存、传承、传播、利用等保护活动及相关管理工作，适用本条例。
地域和事项 · 「本市行政区域内，蒙古族音乐类非物质文化遗产的调查、保存、传承、传播、利用等保护活动及相关管理工作，适用本条例。」
-/
def domain_66e3dd7090ab_2 : Domain := ⟨"内蒙古自治区", "通辽市", "，蒙古族音乐类非物质文化遗产的调查、保存、传承、传播、利用等保护活动及相关管理工作", false⟩
def check_66e3dd7090ab_2 := route domain_66e3dd7090ab_2
theorem rule_66e3dd7090ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66e3dd7090ab_2 p c fact other = .included ↔ territory domain_66e3dd7090ab_2 p c ∧
    fact domain_66e3dd7090ab_2.subject = .yes ∧ (domain_66e3dd7090ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66e3dd7090ab_2 p c fact other
example : check_66e3dd7090ab_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_66e3dd7090ab_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66e3dd7090ab_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文
第五条　市、旗县级人民政府应当履行下列职责：
（一）建立和完善非物质文化遗产保护机构；
（二）制定优惠政策，鼓励、支持公民、法人和其他组织参与蒙古族音乐类非物质文化遗产调查、保存、传承、传播、利用等保护活动；
（三）保护基于蒙古族音乐类非物质文化遗产所拥有的权益；
（四）落实保护经费和专项资金；
（五）表彰、奖励做出显著贡献的组织和个人；
（六）依法履行的其他职责。
分项义务 · 「市、旗县级人民政府应当履行下列职责：」
-/
def check_66e3dd7090ab_5 := review .obligation 6
theorem rule_66e3dd7090ab_5 (xs : List Item) :
    check_66e3dd7090ab_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_66e3dd7090ab_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_66e3dd7090ab_5 (List.replicate 6 .yes) = .clear := by decide
example : check_66e3dd7090ab_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_66e3dd7090ab_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文
第六条　市、旗县级文化和旅游主管部门应当履行下列职责：
（一）宣传、实施非物质文化遗产法律、法规和政策；
（二）制定项目保护规划，并组织实施；
（三）组织开展蒙古族音乐类非物质文化遗产调查、保存、传承、传播、利用活动并建立档案；
（四）组织开展蒙古族音乐类非物质文化遗产研究；
（五）组织评审、推荐蒙古族音乐类非物质文化遗产代表性项目，认定保护单位和代表性传承人；
（六）制定保护经费和专项资金使用管理办法，并监督实施；
（七）评估、检查本级蒙古族音乐类非物质文化遗产代表性项目保存、传承和传播等情况；
（八）加大代表性传承人培养力度，组织代表性传承人参加展览、展示、表演、研讨、交流和培训等活动；
（九）制定并实施学徒登记制度；
（十）依法查处违反本条例的行为；
（十一）依法履行的其他职责。
分项义务 · 「市、旗县级文化和旅游主管部门应当履行下列职责：」
-/
def check_66e3dd7090ab_6 := review .obligation 11
theorem rule_66e3dd7090ab_6 (xs : List Item) :
    check_66e3dd7090ab_6 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_66e3dd7090ab_6 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_66e3dd7090ab_6 (List.replicate 11 .yes) = .clear := by decide
example : check_66e3dd7090ab_6 (List.replicate 11 .unknown) = .pending := by decide
example : check_66e3dd7090ab_6 (List.replicate 10 .no) = .wrongCount := by decide

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文
第二条　本条例适用于本市行政区域内饮用水水源的确定、保护和监督管理。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的确定、保护和监督管理。」
-/
def domain_93acefba464f_2 : Domain := ⟨"内蒙古自治区", "通辽市", "饮用水水源的确定、保护和监督管理", false⟩
def check_93acefba464f_2 := route domain_93acefba464f_2
theorem rule_93acefba464f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93acefba464f_2 p c fact other = .included ↔ territory domain_93acefba464f_2 p c ∧
    fact domain_93acefba464f_2.subject = .yes ∧ (domain_93acefba464f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93acefba464f_2 p c fact other
example : check_93acefba464f_2 "内蒙古自治区" "通辽市" (fun _ => .yes) .no = .included := by decide
example : check_93acefba464f_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93acefba464f_2 "内蒙古自治区" "通辽市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文
第五条　市、旗县级人民政府负责本行政区域内的饮用水水源保护工作，并履行下列职责：
（一）将饮用水水源保护纳入国民经济和社会发展相关规划；
（二）将饮用水水源保护经费纳入本级财政预算；
（三）因地制宜推进集中式供水，减少分散式供水，建立饮用水水源保护投入和多元化生态保护补偿机制；
（四）在饮用水水源一级保护区的陆域边界设置防护网，实行封闭管理；
（五）在饮用水水源二级保护区、准保护区的边界设置界桩、界碑或者警示标志；
（六）在饮用水水源准保护区采取生态保护措施，防止污染物排入水体；
（七）组织开展饮用水水源保护区、补给区及周边区域污染风险调查评估，落实防范措施；
（八）统筹应急备用水源建设，合理布局农村饮用水水源；
（九）每季度公开饮用水水源水质信息，接受社会监督；
（十）依法划定特殊水体饮用水水源保护区，实施专项保护；
（十一）法律、法规规定的其他职责。
分项义务 · 「市、旗县级人民政府负责本行政区域内的饮用水水源保护工作，并履行下列职责：」
-/
def check_93acefba464f_5 := review .obligation 11
theorem rule_93acefba464f_5 (xs : List Item) :
    check_93acefba464f_5 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_93acefba464f_5 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_93acefba464f_5 (List.replicate 11 .yes) = .clear := by decide
example : check_93acefba464f_5 (List.replicate 11 .unknown) = .pending := by decide
example : check_93acefba464f_5 (List.replicate 10 .no) = .wrongCount := by decide

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文
第七条　市人民政府生态环境主管部门负责本行政区域内饮用水水源保护相关环境管理工作，对饮用水水源污染防治实施统一监督管理，并履行下列职责：
（一）制定饮用水水源保护专项规划；
（二）定期监测饮用水水源水质状况，公布水质监测信息；
（三）开展建设项目对饮用水水源环境影响评价工作；
（四）开展饮用水水源保护区内污染源监督检查，及时调查处理可能影响饮用水水源水质的污染物排放行为；
（五）定期评估饮用水水源环境状况，并将评估结果报告本级人民政府；
（六）监督指导饮用水供水单位开展饮用水水源保护规范化建设工作；
（七）法律、法规规定的其他监督管理职责。
分项义务 · 「市人民政府生态环境主管部门负责本行政区域内饮用水水源保护相关环境管理工作，对饮用水水源污染防治实施统一监督管理，并履行下列职责：」
-/
def check_93acefba464f_7 := review .obligation 7
theorem rule_93acefba464f_7 (xs : List Item) :
    check_93acefba464f_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_93acefba464f_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_93acefba464f_7 (List.replicate 7 .yes) = .clear := by decide
example : check_93acefba464f_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_93acefba464f_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文
第八条　市、旗县级人民政府水行政主管部门按照职责对饮用水水资源实施统一监督管理，并履行下列职责：
（一）制定并实施饮用水水源建设专项规划；
（二）组织开展饮用水水源安全保障达标建设评估工作；
（三）实行取水许可制度；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市、旗县级人民政府水行政主管部门按照职责对饮用水水资源实施统一监督管理，并履行下列职责：」
-/
def check_93acefba464f_8 := review .obligation 4
theorem rule_93acefba464f_8 (xs : List Item) :
    check_93acefba464f_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_93acefba464f_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_93acefba464f_8 (List.replicate 4 .yes) = .clear := by decide
example : check_93acefba464f_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_93acefba464f_8 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
