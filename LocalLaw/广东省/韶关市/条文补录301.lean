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

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文
第二条　本市行政区域内传统村落的保护和利用，适用本条例。
本条例所称传统村落，是指形成年代较早，拥有较丰富的物质形态和非物质形态文化遗产，保存比较完整，具有较高历史、文化、科学、艺术、社会、经济价值，能较完整体现传统风貌和地域文化特色，且列入中国传统村落名录、广东省传统村落名录的村落。
传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村、古树名木保护的，依照相关法律、法规的规定执行。
地域和事项 · 「本市行政区域内传统村落的保护和利用，适用本条例。」
-/
def domain_da5f5b2408cd_2 : Domain := ⟨"广东省", "韶关市", "传统村落的保护和利用", false⟩
def check_da5f5b2408cd_2 := route domain_da5f5b2408cd_2
theorem rule_da5f5b2408cd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da5f5b2408cd_2 p c fact other = .included ↔ territory domain_da5f5b2408cd_2 p c ∧
    fact domain_da5f5b2408cd_2.subject = .yes ∧ (domain_da5f5b2408cd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da5f5b2408cd_2 p c fact other
example : check_da5f5b2408cd_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_da5f5b2408cd_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da5f5b2408cd_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文
第二条　本市行政区域内的村庄规划、农村村民住房建设及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的村庄规划、农村村民住房建设及其监督管理等活动，适用本条例。」
-/
def domain_3b9c2e28eaf3_2 : Domain := ⟨"广东省", "韶关市", "的村庄规划、农村村民住房建设及其监督管理等活动", false⟩
def check_3b9c2e28eaf3_2 := route domain_3b9c2e28eaf3_2
theorem rule_3b9c2e28eaf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b9c2e28eaf3_2 p c fact other = .included ↔ territory domain_3b9c2e28eaf3_2 p c ∧
    fact domain_3b9c2e28eaf3_2.subject = .yes ∧ (domain_3b9c2e28eaf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b9c2e28eaf3_2 p c fact other
example : check_3b9c2e28eaf3_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_3b9c2e28eaf3_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b9c2e28eaf3_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第四条　县（市、区）人民政府应急管理部门负责监督管理本行政区域内的农村消防工作。
消防救援机构负责农村消防综合监督管理的实施和综合性消防救援、火灾预防、消防监督执法、火灾事故调查等工作，并履行下列工作职责：
（一）宣传消防安全法律法规，开展消防安全知识教育；
（二）组织指导农村社会消防能力建设，定期对消防安全责任人、管理人、志愿消防队员进行消防培训和业务指导；
（三）制定民宿、农家乐等场所的消防管理规范；
（四）依法对消防器材、消防设施维护使用情况进行监督检查；
（五）其它农村消防救援工作职责。
县（市、区）人民政府发展改革、工业和信息化、教育、公安、民政、财政、自然资源、住房和城乡建设、交通运输、农业农村、文化旅游、林业、市场监督等有关主管部门在各自职责范围内负责农村消防安全管理工作。
分项义务 · 「消防救援机构负责农村消防综合监督管理的实施和综合性消防救援、火灾预防、消防监督执法、火灾事故调查等工作，并履行下列工作职责：」
-/
def check_61f57272cf02_4 := review .obligation 5
theorem rule_61f57272cf02_4 (xs : List Item) :
    check_61f57272cf02_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61f57272cf02_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61f57272cf02_4 (List.replicate 5 .yes) = .clear := by decide
example : check_61f57272cf02_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_61f57272cf02_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第五条　镇（乡）人民政府负责本行政区域内的农村消防工作，建立农村消防工作网格，落实农村消防安全责任制，并履行下列工作职责：
（一）宣传贯彻执行消防法律法规，落实国家方针政策；
（二）保障消防安全工作经费；
（三）建立专职消防队、志愿消防队等消防组织；
（四）组织开展日常消防安全检查和火灾扑救应急演练；
（五）其他消防安全工作。
分项义务 · 「镇（乡）人民政府负责本行政区域内的农村消防工作，建立农村消防工作网格，落实农村消防安全责任制，并履行下列工作职责：」
-/
def check_61f57272cf02_5 := review .obligation 5
theorem rule_61f57272cf02_5 (xs : List Item) :
    check_61f57272cf02_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61f57272cf02_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61f57272cf02_5 (List.replicate 5 .yes) = .clear := by decide
example : check_61f57272cf02_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_61f57272cf02_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第六条　村（居）民委员会按照镇（乡）人民政府指导，履行下列工作职责：
（一）开展消防安全宣传教育；
（二）组织制定防火安全公约；
（三）开展群众性的初期火灾扑灭、逃生和应急疏散演练；
（四）协助做好消防安全网格化管理，排查整治火灾隐患；
（五）督促儿童、老年人、残疾人等人员的监护人或者责任人加强被监护对象用火用电安全监管。
有条件的村（居）民委员会建立志愿消防队和微型消防站。
分项义务 · 「村（居）民委员会按照镇（乡）人民政府指导，履行下列工作职责：」
-/
def check_61f57272cf02_6 := review .obligation 5
theorem rule_61f57272cf02_6 (xs : List Item) :
    check_61f57272cf02_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61f57272cf02_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61f57272cf02_6 (List.replicate 5 .yes) = .clear := by decide
example : check_61f57272cf02_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_61f57272cf02_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第七条　镇（乡）专职消防队应当按照国家标准配备消防人员和装备，并履行下列职责：
（一）制定灭火、疏散预案，开展消防灭火、逃生疏散演练；
（二）参与灭火救灾、应急救援；
（三）保管、检查、维护灭火器材和设施；
（四）开展防火安全检查和巡查；
（五）其他与消防、应急救援有关的工作。
分项义务 · 「镇（乡）专职消防队应当按照国家标准配备消防人员和装备，并履行下列职责：」
-/
def check_61f57272cf02_7 := review .obligation 5
theorem rule_61f57272cf02_7 (xs : List Item) :
    check_61f57272cf02_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61f57272cf02_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61f57272cf02_7 (List.replicate 5 .yes) = .clear := by decide
example : check_61f57272cf02_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_61f57272cf02_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第八条　村（居）民应当履行下列义务：
（一）遵守消防法律法规以及防火安全公约；
（二）爱护公共消防器材和设施；
（三）遵守电器安全使用规定，不安装和使用无合格标志的电器；
（四）看护好儿童、老年人、精神障碍患者等；
（五）掌握家庭初期火灾扑救和逃生自救等消防安全常识。
分项义务 · 「村（居）民应当履行下列义务：」
-/
def check_61f57272cf02_8 := review .obligation 5
theorem rule_61f57272cf02_8 (xs : List Item) :
    check_61f57272cf02_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61f57272cf02_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61f57272cf02_8 (List.replicate 5 .yes) = .clear := by decide
example : check_61f57272cf02_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_61f57272cf02_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第十七条　农村集市、农村学校、幼儿园、托育机构、养老院、医疗机构、公共娱乐场所等人员密集场所应当遵守下列规定：
（一）建立消防安全管理制度，落实消防安全责任；
（二）制定消防安全应急预案；
（三）配置符合要求的消防设备设施；
（四）保障疏散通道和安全出口畅通；
（五）开展防火巡查和自检自查，及时消除火灾隐患；
（六）对从业人员开展消防安全教育培训。
分项义务 · 「农村集市、农村学校、幼儿园、托育机构、养老院、医疗机构、公共娱乐场所等人员密集场所应当遵守下列规定：」
-/
def check_61f57272cf02_17 := review .obligation 6
theorem rule_61f57272cf02_17 (xs : List Item) :
    check_61f57272cf02_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_61f57272cf02_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_61f57272cf02_17 (List.replicate 6 .yes) = .clear := by decide
example : check_61f57272cf02_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_61f57272cf02_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第二十一条　市、县(市、区)人民政府生态环境主管部门应当制定农村集中式饮用水水源保护制度，并履行下列职责：
（一）建立农村饮用水水源水质监测网络，对农村饮用水水源水质实施日常监测和监督管理；
（二）编制农村集中式饮用水水源水质年报，并及时向同级人民政府报告；
（三）会同有关主管部门依法对饮用水水源水质污染事故及其他突发事件进行处理；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市、县(市、区)人民政府生态环境主管部门应当制定农村集中式饮用水水源保护制度，并履行下列职责：」
-/
def check_8221f45b0d5c_21 := review .obligation 4
theorem rule_8221f45b0d5c_21 (xs : List Item) :
    check_8221f45b0d5c_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8221f45b0d5c_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8221f45b0d5c_21 (List.replicate 4 .yes) = .clear := by decide
example : check_8221f45b0d5c_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_8221f45b0d5c_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第二十二条　市、县(市、区)人民政府水行政主管部门对农村饮用水水源管理应当履行下列职责：
（一）制定水资源利用规划，确定农村饮用水取水方案；
（二）调解农村饮用水水源利用纠纷；
（三）法律、法规规定的其他监督管理职责。
分项义务 · 「市、县(市、区)人民政府水行政主管部门对农村饮用水水源管理应当履行下列职责：」
-/
def check_8221f45b0d5c_22 := review .obligation 3
theorem rule_8221f45b0d5c_22 (xs : List Item) :
    check_8221f45b0d5c_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8221f45b0d5c_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8221f45b0d5c_22 (List.replicate 3 .yes) = .clear := by decide
example : check_8221f45b0d5c_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_8221f45b0d5c_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第二十三条　市、县(市、区)人民政府农业农村主管部门对农村饮用水水源保护应当履行下列职责：
（一）推广生态农业，指导农业生产者科学、合理地使用化肥、农药、农膜等，指导畜禽养殖废弃物综合利用，防止饮用水水源面源污染；
（二）监督管理渔业船舶和水产养殖管控，减少水体污染；
（三）法律、法规规定的其他监督管理职责。
分项义务 · 「市、县(市、区)人民政府农业农村主管部门对农村饮用水水源保护应当履行下列职责：」
-/
def check_8221f45b0d5c_23 := review .obligation 3
theorem rule_8221f45b0d5c_23 (xs : List Item) :
    check_8221f45b0d5c_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8221f45b0d5c_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8221f45b0d5c_23 (List.replicate 3 .yes) = .clear := by decide
example : check_8221f45b0d5c_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_8221f45b0d5c_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第二条　本条例适用于本市行政区域内城市绿地的规划、建设、管理和利用。
本条例所称城市绿地是指城镇开发边界范围内，由公园绿地、防护绿地、广场绿地、附属绿地、区域绿地等人工绿化植被和自然生态植被共同组成的绿色地域系统。
地域和事项 · 「本条例适用于本市行政区域内城市绿地的规划、建设、管理和利用。」
-/
def domain_381d4f5ef043_2 : Domain := ⟨"广东省", "韶关市", "城市绿地的规划、建设、管理和利用", false⟩
def check_381d4f5ef043_2 := route domain_381d4f5ef043_2
theorem rule_381d4f5ef043_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_381d4f5ef043_2 p c fact other = .included ↔ territory domain_381d4f5ef043_2 p c ∧
    fact domain_381d4f5ef043_2.subject = .yes ∧ (domain_381d4f5ef043_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_381d4f5ef043_2 p c fact other
example : check_381d4f5ef043_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_381d4f5ef043_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_381d4f5ef043_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第二条　本市行政区域内建筑垃圾的排放、运输、消纳、利用等活动，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本市行政区域内建筑垃圾的排放、运输、消纳、利用等活动，适用本条例。」
-/
def domain_48c968b262ab_2 : Domain := ⟨"广东省", "韶关市", "建筑垃圾的排放、运输、消纳、利用等活动", false⟩
def check_48c968b262ab_2 := route domain_48c968b262ab_2
theorem rule_48c968b262ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48c968b262ab_2 p c fact other = .included ↔ territory domain_48c968b262ab_2 p c ∧
    fact domain_48c968b262ab_2.subject = .yes ∧ (domain_48c968b262ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48c968b262ab_2 p c fact other
example : check_48c968b262ab_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_48c968b262ab_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48c968b262ab_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第二十条　建筑垃圾消纳场的管理应当符合下列规定：
（一）按标准砌筑围挡，对出入口道路进行硬化或铺装，并安装洒水、喷淋等设备设施；
（二）设置洗车槽、沉淀池、排水和消防等设施，配备车辆冲洗设备，确保驶离消纳场的车辆不带泥上路；
（三）出入口安装监控车辆出场冲洗效果及车辆车牌号码的视频设备；
（四）配置必要的铺展、碾压、除尘等建筑垃圾消纳机械设备并有效使用；
（五）制定消纳场应急管理方案，建立环境卫生、生态环境评估、安全评估等管理制度；
（六）设置明显的安全警示标志和管理制度公示牌；
（七）对建筑垃圾进行无害化处理，防治消纳过程中的污染；
（八）不得接纳工业垃圾、生活垃圾和危险废物。
分项义务 · 「建筑垃圾消纳场的管理应当符合下列规定：」
-/
def check_48c968b262ab_20 := review .obligation 8
theorem rule_48c968b262ab_20 (xs : List Item) :
    check_48c968b262ab_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_48c968b262ab_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_48c968b262ab_20 (List.replicate 8 .yes) = .clear := by decide
example : check_48c968b262ab_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_48c968b262ab_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文
第二条　本市行政区域内的文明行为促进及相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及相关工作，适用本条例。」
-/
def domain_f2c5ccbe066d_2 : Domain := ⟨"广东省", "韶关市", "的文明行为促进及相关工作", false⟩
def check_f2c5ccbe066d_2 := route domain_f2c5ccbe066d_2
theorem rule_f2c5ccbe066d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2c5ccbe066d_2 p c fact other = .included ↔ territory domain_f2c5ccbe066d_2 p c ∧
    fact domain_f2c5ccbe066d_2.subject = .yes ∧ (domain_f2c5ccbe066d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2c5ccbe066d_2 p c fact other
example : check_f2c5ccbe066d_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_f2c5ccbe066d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2c5ccbe066d_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十二条　从事瓶装燃气经营活动应当遵守下列规定：
（一）建立健全用户服务信息系统，推行实名制销售，建立用户档案，定期向燃气主管部门报送用户管理等信息；
（二）充气量的误差不得超过国家规定标准；
（三）存放气瓶的瓶组站、供应站与公共建筑、居民住宅建筑等的距离符合国家规定的安全要求；
（四）瓶组站、供应站耐火等级、防火设施符合消防技术规范标准；
（五）加强对燃气气瓶运输、配送车辆的安全管理和送气服务人员的培训，完善配送服务规范；
（六）法律、法规的其他规定。
分项义务 · 「从事瓶装燃气经营活动应当遵守下列规定：」
-/
def check_696130ab9e2d_22 := review .obligation 6
theorem rule_696130ab9e2d_22 (xs : List Item) :
    check_696130ab9e2d_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_696130ab9e2d_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_696130ab9e2d_22 (List.replicate 6 .yes) = .clear := by decide
example : check_696130ab9e2d_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_696130ab9e2d_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十五条　市、县（市、区）燃气主管部门应当履行下列监督管理职责：
（一）建立燃气管理信息平台，实现信息共享；
（二）定期开展燃气使用安全监督检查；
（三）设立燃气违法行为举报电话，并向社会公布；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市、县（市、区）燃气主管部门应当履行下列监督管理职责：」
-/
def check_696130ab9e2d_25 := review .obligation 4
theorem rule_696130ab9e2d_25 (xs : List Item) :
    check_696130ab9e2d_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_696130ab9e2d_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_696130ab9e2d_25 (List.replicate 4 .yes) = .clear := by decide
example : check_696130ab9e2d_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_696130ab9e2d_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第二十三条　进入"三山"保护范围内的公众应当遵守公共管理秩序，不得有下列行为：
（一）采挖花草、树根；
（二）毁损公共服务设施以及设备；
（三）随地吐痰、便溺，抛弃塑料品、金属品或者其它废弃物；
（四）在禁火区吸烟和使用明火，在非指定区域生火烧烤、焚烧香烛、燃放烟花爆竹；
（五）在树木、岩石、古迹、建筑物以及设施上刻画；
（六）法律、法规禁止的其他行为。
禁止携带除导盲犬、扶助犬等工作犬以外的宠物犬进入设有禁止动物进入标识的区域。
分项禁止 · 「进入"三山"保护范围内的公众应当遵守公共管理秩序，不得有下列行为：」
-/
def check_04b8ec46e703_23 := review .prohibition 6
theorem rule_04b8ec46e703_23 (xs : List Item) :
    check_04b8ec46e703_23 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_04b8ec46e703_23 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_04b8ec46e703_23 (List.replicate 6 .no) = .clear := by decide
example : check_04b8ec46e703_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_04b8ec46e703_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文
第二十五条　红色资源保护责任人应当履行下列职责：
（一）开展日常维护修缮、保养、巡查等工作；
（二）做好日常安全保障工作，发现重大安全隐患或者发生突发事件，及时向有关部门报告，并采取相应的保护措施；
（三）配合有关部门进行检查、宣传等工作；
（四）法律、法规规定的其他保护责任。
分项义务 · 「红色资源保护责任人应当履行下列职责：」
-/
def check_6ed8869a1378_25 := review .obligation 4
theorem rule_6ed8869a1378_25 (xs : List Item) :
    check_6ed8869a1378_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ed8869a1378_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ed8869a1378_25 (List.replicate 4 .yes) = .clear := by decide
example : check_6ed8869a1378_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ed8869a1378_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第二条　本条例适用于本市行政区域内森林防火区、农业生产生活区、城镇居住区的野外用火管理活动。
本条例所称森林防火区是指林地及距离林地边缘一百米范围内的区域。城镇居住区是指城市和乡镇的建成区居民生活区域。农业生产生活区是指城镇居住区和森林防火区之外的从事农业生产和居民生活的区域。
地域和事项 · 「本条例适用于本市行政区域内森林防火区、农业生产生活区、城镇居住区的野外用火管理活动。」
-/
def domain_3abda6679910_2 : Domain := ⟨"广东省", "韶关市", "森林防火区、农业生产生活区、城镇居住区的野外用火管理活动", false⟩
def check_3abda6679910_2 := route domain_3abda6679910_2
theorem rule_3abda6679910_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3abda6679910_2 p c fact other = .included ↔ territory domain_3abda6679910_2 p c ∧
    fact domain_3abda6679910_2.subject = .yes ∧ (domain_3abda6679910_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3abda6679910_2 p c fact other
example : check_3abda6679910_2 "广东省" "韶关市" (fun _ => .yes) .no = .included := by decide
example : check_3abda6679910_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3abda6679910_2 "广东省" "韶关市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
