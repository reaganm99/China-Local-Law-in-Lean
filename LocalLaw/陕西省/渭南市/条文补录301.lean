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

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第二条　本市行政区域内传统村落的保护、传承和利用等活动，适用本条例。
本条例所称传统村落，是指形成较早，拥有较丰富的传统文化资源，保存比较完整，具有较高历史、文化、科学、艺术、社会、经济价值的村落。
地域和事项 · 「本市行政区域内传统村落的保护、传承和利用等活动，适用本条例。」
-/
def domain_6bd8705c5241_2 : Domain := ⟨"陕西省", "渭南市", "传统村落的保护、传承和利用等活动", false⟩
def check_6bd8705c5241_2 := route domain_6bd8705c5241_2
theorem rule_6bd8705c5241_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bd8705c5241_2 p c fact other = .included ↔ territory domain_6bd8705c5241_2 p c ∧
    fact domain_6bd8705c5241_2.subject = .yes ∧ (domain_6bd8705c5241_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bd8705c5241_2 p c fact other
example : check_6bd8705c5241_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_6bd8705c5241_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bd8705c5241_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第五条　传统村落所在地的镇人民政府或者街道办事处为传统村落保护责任人，应当履行下列职责：
（一）参与传统村落保护规划的编制与实施；
（二）完善传统村落基础设施和公共服务设施；
（三）维护传统村落传统风貌，合理利用村落资源，改善人居环境；
（四）指导村居民委员会做好传统村落保护工作；
（五）做好传统村落消防安全工作；
（六）配合传统村落普查工作，为申报、认定提供基础信息；
（七）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地的镇人民政府或者街道办事处为传统村落保护责任人，应当履行下列职责：」
-/
def check_6bd8705c5241_5 := review .obligation 7
theorem rule_6bd8705c5241_5 (xs : List Item) :
    check_6bd8705c5241_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6bd8705c5241_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6bd8705c5241_5 (List.replicate 7 .yes) = .clear := by decide
example : check_6bd8705c5241_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_6bd8705c5241_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第十五条　传统村落保护规划不得擅自修改。有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：
（一）新发现重要历史文化遗存，或者历史文化遗存与环境发生重大变化，经评估确需修改的；
（二）因行政区划调整确需修改的；
（三）涉及公共利益的重大工程建设确需修改的；
（四）因生态环境保护、消防安全管理确需修改的；
（五）依法应当修改的其他情形。
修改后的保护规划，应当按照原审批程序报送审批和备案。
列举情形之一 · 「有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：」
-/
def check_6bd8705c5241_15 := review .alternative 5
theorem rule_6bd8705c5241_15 (xs : List Item) :
    check_6bd8705c5241_15 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6bd8705c5241_15 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6bd8705c5241_15 (List.replicate 5 .no) = .clear := by decide
example : check_6bd8705c5241_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_6bd8705c5241_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文
第二条　本市行政区域内的全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。
本条例所称全民健身活动是指以增进全体公民身心健康为目的的各种群众性体育健身活动。本条例所称全民健身设施包括公共体育设施和其他向公众开放的用于全民健身的设施。
地域和事项 · 「本市行政区域内的全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_c77e3f17aa62_2 : Domain := ⟨"陕西省", "渭南市", "的全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_c77e3f17aa62_2 := route domain_c77e3f17aa62_2
theorem rule_c77e3f17aa62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c77e3f17aa62_2 p c fact other = .included ↔ territory domain_c77e3f17aa62_2 p c ∧
    fact domain_c77e3f17aa62_2.subject = .yes ∧ (domain_c77e3f17aa62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c77e3f17aa62_2 p c fact other
example : check_c77e3f17aa62_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_c77e3f17aa62_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c77e3f17aa62_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文
第九条　全民健身设施的建设，应当符合下列要求：
（一）市级应当建有公共体育场、体育馆、游泳馆、市级全民健身活动中心、国民体质监测中心、体育公园等全民健身设施；
（二）县级应当建有公共体育场、体育馆、游泳馆、全民健身活动中心、国民体质监测站、体育公园、健身步道等全民健身设施；
（三）镇级应当建有带看台的灯光篮球场或者社区全民健身活动中心，多功能运动场地、小型室内健身房或室内多功能活动室、健身器材等全民健身设施。
全民健身设施可以与基层综合文化服务中心、社区养老服务设施、妇女儿童驿站、公园等公共设施相结合。
分项义务 · 「全民健身设施的建设，应当符合下列要求：」
-/
def check_c77e3f17aa62_9 := review .obligation 3
theorem rule_c77e3f17aa62_9 (xs : List Item) :
    check_c77e3f17aa62_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c77e3f17aa62_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c77e3f17aa62_9 (List.replicate 3 .yes) = .clear := by decide
example : check_c77e3f17aa62_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_c77e3f17aa62_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文
第十三条　管理单位应当履行下列职责：
（一）建立健全安全管理和服务制度；
（二）使用符合国家安全标准的设施、设备；
（三）在醒目位置标明设施、设备的使用方法、注意事项以及安全警示标志、公共信息图形符号；
（四）定期检查、维护，保证设施、设备完好和正常安全使用；
（五）其他依法应当履行的职责。
分项义务 · 「管理单位应当履行下列职责：」
-/
def check_c77e3f17aa62_13 := review .obligation 5
theorem rule_c77e3f17aa62_13 (xs : List Item) :
    check_c77e3f17aa62_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c77e3f17aa62_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c77e3f17aa62_13 (List.replicate 5 .yes) = .clear := by decide
example : check_c77e3f17aa62_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_c77e3f17aa62_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第五条　市人民政府设立北部山区生态环境保护机构，负责北部山区生态环境保护的统筹规划、综合协调和监督检查工作，协调解决北部山区生态环境保护重大问题，履行下列职责：
（一）组织编制北部山区生态环境保护总体规划；
（二）审查涉及北部山区生态环境保护的市级有关专项规划；
（三）指导县（市）的北部山区生态环境保护工作，督促市级有关部门开展北部山区生态环境保护工作；
（四）调研北部山区生态环境状况，提出保护政策的建议；
（五）建立北部山区生态环境保护综合监管信息系统，发布生态环境相关信息；
（六）组织开展北部山区生态环境保护的监督检查和专项整治；
（七）市人民政府规定的其他职责。
县（市）设立北部山区生态环境保护机构，负责北部山区生态环境保护工作。
分项义务 · 「市人民政府设立北部山区生态环境保护机构，负责北部山区生态环境保护的统筹规划、综合协调和监督检查工作，协调解决北部山区生态环境保护重大问题，履行下列职责：」
-/
def check_0373655375c3_5 := review .obligation 7
theorem rule_0373655375c3_5 (xs : List Item) :
    check_0373655375c3_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0373655375c3_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0373655375c3_5 (List.replicate 7 .yes) = .clear := by decide
example : check_0373655375c3_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_0373655375c3_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府确定实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府确定实行城市化管理的区域。」
-/
def domain_b8fd2ca845e3_2 : Domain := ⟨"陕西省", "渭南市", "城市建成区以及市、县（市、区）人民政府确定实行城市化管理的区域", false⟩
def check_b8fd2ca845e3_2 := route domain_b8fd2ca845e3_2
theorem rule_b8fd2ca845e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8fd2ca845e3_2 p c fact other = .included ↔ territory domain_b8fd2ca845e3_2 p c ∧
    fact domain_b8fd2ca845e3_2.subject = .yes ∧ (domain_b8fd2ca845e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8fd2ca845e3_2 p c fact other
example : check_b8fd2ca845e3_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_b8fd2ca845e3_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8fd2ca845e3_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第三条　本条例适用于本市行政区域内二次供水设施的规划、建设、运行以及水质管理活动。
地域和事项 · 「本条例适用于本市行政区域内二次供水设施的规划、建设、运行以及水质管理活动。」
-/
def domain_ce0b0a05f96d_3 : Domain := ⟨"陕西省", "渭南市", "二次供水设施的规划、建设、运行以及水质管理活动", false⟩
def check_ce0b0a05f96d_3 := route domain_ce0b0a05f96d_3
theorem rule_ce0b0a05f96d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce0b0a05f96d_3 p c fact other = .included ↔ territory domain_ce0b0a05f96d_3 p c ∧
    fact domain_ce0b0a05f96d_3.subject = .yes ∧ (domain_ce0b0a05f96d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce0b0a05f96d_3 p c fact other
example : check_ce0b0a05f96d_3 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_ce0b0a05f96d_3 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce0b0a05f96d_3 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_baec4ad0fda2_2 : Domain := ⟨"陕西省", "渭南市", "的大气污染防治及其监督管理活动", false⟩
def check_baec4ad0fda2_2 := route domain_baec4ad0fda2_2
theorem rule_baec4ad0fda2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baec4ad0fda2_2 p c fact other = .included ↔ territory domain_baec4ad0fda2_2 p c ∧
    fact domain_baec4ad0fda2_2.subject = .yes ∧ (domain_baec4ad0fda2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baec4ad0fda2_2 p c fact other
example : check_baec4ad0fda2_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_baec4ad0fda2_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baec4ad0fda2_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文
第十条　施工单位应当遵守下列规定：
（一）制定施工扬尘污染防治实施方案，依法及时向主管部门备案；
（二）保证扬尘污染防治设施正常运行，不得擅自拆除或者闲置；
（三）落实扬尘污染防治措施，控制扬尘污染源；
（四）合理使用扬尘污染防治费用，保证专款专用；
（五）在施工现场出入口设立扬尘污染防治监管公示牌，公示扬尘污染防治措施、相关责任人、监督管理部门等信息；
（六）大、中型工地应设专职人员负责扬尘控制措施的实施和监督。各工地应有专人负责逸散性材料、垃圾、渣土、裸地等密闭、覆盖、洒水作业以及车辆清洗作业等，并记录扬尘控制措施的实施情况。
分项义务 · 「施工单位应当遵守下列规定：」
-/
def check_f964e7431002_10 := review .obligation 6
theorem rule_f964e7431002_10 (xs : List Item) :
    check_f964e7431002_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f964e7431002_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f964e7431002_10 (List.replicate 6 .yes) = .clear := by decide
example : check_f964e7431002_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_f964e7431002_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文
第二条　本条例适用于本市行政区域内潼关肉夹馍产业的规划布局、生产经营、品牌建设、传承创新、扶持保障等活动。
本条例所称潼关肉夹馍，是指创始和传承于潼关县，以面粉、猪肉为主要原料，经特定规程和工艺制作的潼关千层饼和潼关卤肉组合而成的地方特色小吃。
地域和事项 · 「本条例适用于本市行政区域内潼关肉夹馍产业的规划布局、生产经营、品牌建设、传承创新、扶持保障等活动。」
-/
def domain_8836b28851b8_2 : Domain := ⟨"陕西省", "渭南市", "潼关肉夹馍产业的规划布局、生产经营、品牌建设、传承创新、扶持保障等活动", false⟩
def check_8836b28851b8_2 := route domain_8836b28851b8_2
theorem rule_8836b28851b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8836b28851b8_2 p c fact other = .included ↔ territory domain_8836b28851b8_2 p c ∧
    fact domain_8836b28851b8_2.subject = .yes ∧ (domain_8836b28851b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8836b28851b8_2 p c fact other
example : check_8836b28851b8_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_8836b28851b8_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8836b28851b8_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文
第十八条　潼关肉夹馍的经营应当符合国家规定和食品安全标准，经营者应当遵守下列规定：
（一）食品原料、食品相关产品符合国家规定和食品安全标准；
（二）用水符合国家规定的生活饮用水卫生标准；
（三）接触食品的包装材料应当无毒、无害、清洁并符合食品安全标准；
（四）生产、销售、贮存、运输和装卸食品的容器、工具、设备，应当安全、无害并保持清洁，不得将食品与有毒、有害物品一同存放、运输；
（五）食品添加剂应当专区（柜）存放，有符合标准的称量工具；
（六）按照国家标准和规定使用食品添加剂，食品摊贩在现场制售过程中不得使用食品添加剂；
（七）生产经营的食品不得掺杂使假，以次充好，以假充真；
（八）《中华人民共和国食品安全法》第三十三条的禁止性规定；
（九）法律、法规规定的其他要求。
分项义务 · 「潼关肉夹馍的经营应当符合国家规定和食品安全标准，经营者应当遵守下列规定：」
-/
def check_8836b28851b8_18 := review .obligation 9
theorem rule_8836b28851b8_18 (xs : List Item) :
    check_8836b28851b8_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8836b28851b8_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8836b28851b8_18 (List.replicate 9 .yes) = .clear := by decide
example : check_8836b28851b8_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_8836b28851b8_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第五条　韩城市人民政府负责韩城古城保护、利用和监督管理等工作。
韩城市人民政府设立韩城古城保护管理机构，具体负责古城保护管理工作，主要履行下列职责：
（一）贯彻执行有关法律、法规、规章以及其他规范性文件；
（二）落实联席会议作出的决议决定；
（三）组织实施古城保护规划；
（四）制定并实施古城保护和管理相关措施，会同有关单位做好古城内不可移动文物、历史建筑保护修缮工作；
（五）监督古城保护规划的贯彻实施情况，负责韩城古城的保护、宣传和推介等工作；
（六）负责古城保护范围内水、电、路、气、热、通信及绿化、亮化、美化、环境卫生等公用服务保障工作；
（七）其他古城保护、规划、利用和管理的工作。
分项义务 · 「韩城市人民政府设立韩城古城保护管理机构，具体负责古城保护管理工作，主要履行下列职责：」
-/
def check_8710586137b1_5 := review .obligation 7
theorem rule_8710586137b1_5 (xs : List Item) :
    check_8710586137b1_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8710586137b1_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8710586137b1_5 (List.replicate 7 .yes) = .clear := by decide
example : check_8710586137b1_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_8710586137b1_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。
本条例所称饮用水水源地，是指用于或者规划用于城乡居民生活饮用的取水水域和密切相关的陆域，按照《陕西省饮用水水源保护条例》分为集中式饮用水水源地和分散式饮用水水源地。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。」
-/
def domain_a51a1a7c7a97_2 : Domain := ⟨"陕西省", "渭南市", "饮用水水源地的保护及其监督管理活动", false⟩
def check_a51a1a7c7a97_2 := route domain_a51a1a7c7a97_2
theorem rule_a51a1a7c7a97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a51a1a7c7a97_2 p c fact other = .included ↔ territory domain_a51a1a7c7a97_2 p c ∧
    fact domain_a51a1a7c7a97_2.subject = .yes ∧ (domain_a51a1a7c7a97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a51a1a7c7a97_2 p c fact other
example : check_a51a1a7c7a97_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_a51a1a7c7a97_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a51a1a7c7a97_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文
第二条　本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。
本条例所称魏长城，是指位于今大荔县、合阳县、澄城县、韩城市、华阴市等区域内战国时期魏国修筑的长城遗存，包括墙体、敌台、烽火台、壕沟、山险、河险以及相关设施。
魏长城保护范围和建设控制地带，按照省人民政府公布的范围执行。
地域和事项 · 「本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。」
-/
def domain_96824477e22c_2 : Domain := ⟨"陕西省", "渭南市", "魏长城的保护、管理、传承、利用等活动", false⟩
def check_96824477e22c_2 := route domain_96824477e22c_2
theorem rule_96824477e22c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96824477e22c_2 p c fact other = .included ↔ territory domain_96824477e22c_2 p c ∧
    fact domain_96824477e22c_2.subject = .yes ∧ (domain_96824477e22c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96824477e22c_2 p c fact other
example : check_96824477e22c_2 "陕西省" "渭南市" (fun _ => .yes) .no = .included := by decide
example : check_96824477e22c_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96824477e22c_2 "陕西省" "渭南市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
