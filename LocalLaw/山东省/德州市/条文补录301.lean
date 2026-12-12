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

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文
第二条　本条例适用于本市行政区域内生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动。」
-/
def domain_5258097beab7_2 : Domain := ⟨"山东省", "德州市", "生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动", false⟩
def check_5258097beab7_2 := route domain_5258097beab7_2
theorem rule_5258097beab7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5258097beab7_2 p c fact other = .included ↔ territory domain_5258097beab7_2 p c ∧
    fact domain_5258097beab7_2.subject = .yes ∧ (domain_5258097beab7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5258097beab7_2 p c fact other
example : check_5258097beab7_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_5258097beab7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5258097beab7_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文
第十条　管理责任人应当接受所在地生活垃圾分类管理主管部门指导，履行下列职责：
（一）建立生活垃圾分类日常管理制度，开展生活垃圾分类知识宣传，引导、指导、督促生活垃圾分类投放行为；
（二）根据生活垃圾分类容器设置和使用指南设置生活垃圾分类收集容器，并及时清洁、维护；
（三）在显著位置公布生活垃圾分类投放规范、收运时间、处理去向以及责任人信息、监督电话等；
（四）发现投放人不按照分类标准投放或者混合已分类投放的生活垃圾等行为的，应当进行劝告、制止，并要求其进行分类投放；拒不改正的，向所在地生活垃圾分类管理主管部门报告；
（五）将已分类投放的生活垃圾交给符合要求的收集、运输单位。
分项义务 · 「管理责任人应当接受所在地生活垃圾分类管理主管部门指导，履行下列职责：」
-/
def check_5258097beab7_10 := review .obligation 5
theorem rule_5258097beab7_10 (xs : List Item) :
    check_5258097beab7_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5258097beab7_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5258097beab7_10 (List.replicate 5 .yes) = .clear := by decide
example : check_5258097beab7_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_5258097beab7_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文
第十二条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的作业人员和运输车辆，运输车辆应当专车专用，保持功能完好、外观整洁，标注规范、清晰的生活垃圾分类标识；
（二）按照规定时间、地点接收符合分类要求的生活垃圾，分类收集、运输至符合规定的生活垃圾转运站或者处理场所，不得将已分类投放的生活垃圾混合收集、混合运输；
（三）密闭运输生活垃圾，防止异味扩散、滴漏、扬尘等二次污染，沿途不得丢弃、遗撒生活垃圾；
（四）及时清理作业场地，复位收集容器，保持生活垃圾收集、转运设施和周边环境卫生整洁；
（五）建立生活垃圾收集、运输管理台账，记录所收集、运输生活垃圾的时间、来源、种类、数量、去向等情况，并定期向所在地生活垃圾分类管理主管部门报送相关信息。
生活垃圾收集、运输单位发现生活垃圾不符合分类要求的，应当要求管理责任人改正；拒不改正的，应当及时向所在地生活垃圾分类管理主管部门报告。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_5258097beab7_12 := review .obligation 5
theorem rule_5258097beab7_12 (xs : List Item) :
    check_5258097beab7_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5258097beab7_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5258097beab7_12 (List.replicate 5 .yes) = .clear := by decide
example : check_5258097beab7_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_5258097beab7_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文
第十四条　生活垃圾处理单位应当遵守下列规定：
（一）配备符合要求的工作人员以及设施、设备，确保设施、设备正常运行；
（二）按照国家、省有关规定、标准接收、处理生活垃圾；
（三）按照规定及时处理处置过程中产生的污水、废气、废渣等，焚烧处理设施产生的飞灰按照有关危险废物的规定进行无害化处理；
（四）按照有关规定安装使用监测设备，并与所在地生态环境主管部门监测设备联网，实时监测污染物的排放情况，实时公开污染物排放数据；
（五）建立生活垃圾处理台账，记录生活垃圾的来源、数量、处理时间以及处理衍生物的种类、数量、流向等情况，并定期向所在地生活垃圾分类管理主管部门报送相关信息。
鼓励生活垃圾处理单位采用高于国家标准或者行业标准的先进技术处理生活垃圾。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_5258097beab7_14 := review .obligation 5
theorem rule_5258097beab7_14 (xs : List Item) :
    check_5258097beab7_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5258097beab7_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5258097beab7_14 (List.replicate 5 .yes) = .clear := by decide
example : check_5258097beab7_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_5258097beab7_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文
第二条　本市行政区域内与优化营商环境相关的活动，适用本条例。
地域和事项 · 「本市行政区域内与优化营商环境相关的活动，适用本条例。」
-/
def domain_8c5dca763ec2_2 : Domain := ⟨"山东省", "德州市", "与优化营商环境相关的活动", false⟩
def check_8c5dca763ec2_2 := route domain_8c5dca763ec2_2
theorem rule_8c5dca763ec2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c5dca763ec2_2 p c fact other = .included ↔ territory domain_8c5dca763ec2_2 p c ∧
    fact domain_8c5dca763ec2_2.subject = .yes ∧ (domain_8c5dca763ec2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c5dca763ec2_2 p c fact other
example : check_8c5dca763ec2_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_8c5dca763ec2_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c5dca763ec2_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第二条　本条例适用于本市行政区域内从事供热规划、建设、经营、管理、服务和用热等相关活动。
本条例所称供热，是指供热企业依靠稳定热源，通过管网为热用户提供采暖用热的集中供热行为。
地域和事项 · 「本条例适用于本市行政区域内从事供热规划、建设、经营、管理、服务和用热等相关活动。」
-/
def domain_43aa2e61ea56_2 : Domain := ⟨"山东省", "德州市", "从事供热规划、建设、经营、管理、服务和用热等相关活动", false⟩
def check_43aa2e61ea56_2 := route domain_43aa2e61ea56_2
theorem rule_43aa2e61ea56_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43aa2e61ea56_2 p c fact other = .included ↔ territory domain_43aa2e61ea56_2 p c ∧
    fact domain_43aa2e61ea56_2.subject = .yes ∧ (domain_43aa2e61ea56_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43aa2e61ea56_2 p c fact other
example : check_43aa2e61ea56_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_43aa2e61ea56_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43aa2e61ea56_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第二条　本市行政区域内全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和融合发展，适用本条例。
地域和事项 · 「本市行政区域内全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和融合发展，适用本条例。」
-/
def domain_01a8c92a13f5_2 : Domain := ⟨"山东省", "德州市", "全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和融合发展", false⟩
def check_01a8c92a13f5_2 := route domain_01a8c92a13f5_2
theorem rule_01a8c92a13f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01a8c92a13f5_2 p c fact other = .included ↔ territory domain_01a8c92a13f5_2 p c ∧
    fact domain_01a8c92a13f5_2.subject = .yes ∧ (domain_01a8c92a13f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01a8c92a13f5_2 p c fact other
example : check_01a8c92a13f5_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_01a8c92a13f5_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01a8c92a13f5_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第十一条　全民健身场地设施建设应当符合下列要求：
（一）市、县（市、区）建有公共体育场、体育馆、游泳馆、全民健身中心、体育公园、球类场地、健身广场等体育场地；
（二）乡镇、街道建有室外全民健身场地设施和多功能健身场馆，包括球类场地、健身步道、健身路径等。
鼓励公共体育场地设施与公共文化设施、养老服务设施统筹建设，实现共建共享。
分项义务 · 「全民健身场地设施建设应当符合下列要求：」
-/
def check_01a8c92a13f5_11 := review .obligation 2
theorem rule_01a8c92a13f5_11 (xs : List Item) :
    check_01a8c92a13f5_11 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_01a8c92a13f5_11 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_01a8c92a13f5_11 (List.replicate 2 .yes) = .clear := by decide
example : check_01a8c92a13f5_11 (List.replicate 2 .unknown) = .pending := by decide
example : check_01a8c92a13f5_11 (List.replicate 1 .no) = .wrongCount := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第十八条　全民健身场地设施管理维护责任单位应当履行下列职责：
（一）建立健全设施使用、维修、安全和卫生管理制度，明确管理和维护责任人；
（二）按照国家标准配备安全防护人员和相关设备；
（三）在设施所在场地显著位置公示开放时间、收费标准、管理维护责任单位信息和联系方式；
（四）标明设施和设备使用方法、注意事项及安全提示；
（五）使用符合国家标准的设施，并定期检查、维护，保证设施的安全完好和正常使用；
（六）设施损坏时在显著位置设置警示标志，并及时组织维修或者拆除；
（七）按照用途管理全民健身场地设施，防止挪作他用；
（八）法律、法规规定的其他职责。
分项义务 · 「全民健身场地设施管理维护责任单位应当履行下列职责：」
-/
def check_01a8c92a13f5_18 := review .obligation 8
theorem rule_01a8c92a13f5_18 (xs : List Item) :
    check_01a8c92a13f5_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_01a8c92a13f5_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_01a8c92a13f5_18 (List.replicate 8 .yes) = .clear := by decide
example : check_01a8c92a13f5_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_01a8c92a13f5_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第二十二条　养犬人饲养犬只应当遵守下列规定：
（一）不得干扰他人正常工作和生活；
（二）不得侵占楼道、通道、绿地等公共区域；
（三）不得放任、驱使犬只恐吓、伤害他人；
（四）不得影响公共环境卫生；
（五）不得虐待、遗弃犬只；
（六）不得组织、参与斗犬活动；
（七）不得伪造、变造、买卖养犬有关证件；
（八）法律、法规的其他规定。
分项义务 · 「养犬人饲养犬只应当遵守下列规定：」
-/
def check_8d0b85326c95_22 := review .obligation 8
theorem rule_8d0b85326c95_22 (xs : List Item) :
    check_8d0b85326c95_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8d0b85326c95_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8d0b85326c95_22 (List.replicate 8 .yes) = .clear := by decide
example : check_8d0b85326c95_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_8d0b85326c95_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第二十三条　重点管理区内个人饲养犬只的，不得放任犬只自行出户，携犬出户应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）为犬只束犬绳（链），犬绳（链）长度不超过一点五米，由完全民事行为能力人牵领；
（三）主动避让他人，尤其是注意避让老年人、残疾人、孕妇和儿童；
（四）携犬乘坐电梯或者上下楼梯应当采取相应防护措施，避免犬只伤人；
（五）即时清除犬粪；
（六）法律、法规的其他规定。
分项义务 · 「重点管理区内个人饲养犬只的，不得放任犬只自行出户，携犬出户应当遵守下列规定：」
-/
def check_8d0b85326c95_23 := review .obligation 6
theorem rule_8d0b85326c95_23 (xs : List Item) :
    check_8d0b85326c95_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8d0b85326c95_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8d0b85326c95_23 (List.replicate 6 .yes) = .clear := by decide
example : check_8d0b85326c95_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d0b85326c95_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第二十九条　从事犬只诊疗、经营活动的，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得携带犬只外出；
（二）因犬吠、气味等干扰他人正常生活、污染环境的，应当及时采取有效措施予以处理；
（三）建立病死犬只处理台账和记录，并至少保存两年；
（四）法律、法规的其他规定。
分项义务 · 「从事犬只诊疗、经营活动的，应当遵守下列规定：」
-/
def check_8d0b85326c95_29 := review .obligation 4
theorem rule_8d0b85326c95_29 (xs : List Item) :
    check_8d0b85326c95_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8d0b85326c95_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8d0b85326c95_29 (List.replicate 4 .yes) = .clear := by decide
example : check_8d0b85326c95_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d0b85326c95_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文
第二条　本条例适用于本市行政区域内的养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、医疗保健、康复护理、精神慰藉、文体娱乐、心理咨询、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内的养老服务及其监督管理工作。」
-/
def domain_ea2533851d58_2 : Domain := ⟨"山东省", "德州市", "的养老服务及其监督管理工作", false⟩
def check_ea2533851d58_2 := route domain_ea2533851d58_2
theorem rule_ea2533851d58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea2533851d58_2 p c fact other = .included ↔ territory domain_ea2533851d58_2 p c ∧
    fact domain_ea2533851d58_2.subject = .yes ∧ (domain_ea2533851d58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea2533851d58_2 p c fact other
example : check_ea2533851d58_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_ea2533851d58_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea2533851d58_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文
第二条　本条例适用于本市行政区域内反餐饮浪费以及相关宣传教育、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内反餐饮浪费以及相关宣传教育、监督管理等活动。」
-/
def domain_7762918f51a3_2 : Domain := ⟨"山东省", "德州市", "反餐饮浪费以及相关宣传教育、监督管理等活动", false⟩
def check_7762918f51a3_2 := route domain_7762918f51a3_2
theorem rule_7762918f51a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7762918f51a3_2 p c fact other = .included ↔ territory domain_7762918f51a3_2 p c ∧
    fact domain_7762918f51a3_2.subject = .yes ∧ (domain_7762918f51a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7762918f51a3_2 p c fact other
example : check_7762918f51a3_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_7762918f51a3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7762918f51a3_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文
第二条　本条例适用于本市行政区域内城乡供水规划、建设、经营、管理、服务和用水等相关活动。
地域和事项 · 「本条例适用于本市行政区域内城乡供水规划、建设、经营、管理、服务和用水等相关活动。」
-/
def domain_85f4f6db0340_2 : Domain := ⟨"山东省", "德州市", "城乡供水规划、建设、经营、管理、服务和用水等相关活动", false⟩
def check_85f4f6db0340_2 := route domain_85f4f6db0340_2
theorem rule_85f4f6db0340_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85f4f6db0340_2 p c fact other = .included ↔ territory domain_85f4f6db0340_2 p c ∧
    fact domain_85f4f6db0340_2.subject = .yes ∧ (domain_85f4f6db0340_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85f4f6db0340_2 p c fact other
example : check_85f4f6db0340_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_85f4f6db0340_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85f4f6db0340_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文
第二十六条　供水单位应当遵守下列规定：
（一）保障稳定、不间断供水；
（二）按照国家规定的水质、水压标准供水；
（三）按照国家规定安装水表等计量器具，定期进行检定、维修和更换；
（四）按照规定定期对城乡供水设施进行清洗、消毒及维护；
（五）建立经营服务信息公开制度，公开水质、水价等相关信息，接受公众监督；
（六）法律、法规的其他规定。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_85f4f6db0340_26 := review .obligation 6
theorem rule_85f4f6db0340_26 (xs : List Item) :
    check_85f4f6db0340_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_85f4f6db0340_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_85f4f6db0340_26 (List.replicate 6 .yes) = .clear := by decide
example : check_85f4f6db0340_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_85f4f6db0340_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文
第二条　本条例适用于本市行政区域内城市规划区、县城规划区的城市绿化规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市规划区、县城规划区的城市绿化规划、建设、保护和管理。」
-/
def domain_fc2b1d646032_2 : Domain := ⟨"山东省", "德州市", "城市规划区、县城规划区的城市绿化规划、建设、保护和管理", false⟩
def check_fc2b1d646032_2 := route domain_fc2b1d646032_2
theorem rule_fc2b1d646032_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc2b1d646032_2 p c fact other = .included ↔ territory domain_fc2b1d646032_2 p c ∧
    fact domain_fc2b1d646032_2.subject = .yes ∧ (domain_fc2b1d646032_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc2b1d646032_2 p c fact other
example : check_fc2b1d646032_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_fc2b1d646032_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc2b1d646032_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文
第二条　本市行政区域内大运河文化遗产的保护传承利用及其监督管理工作，适用本条例。
本条例所称大运河文化遗产，是指大运河夏津县白庄至德城区第三店村德州段遗存河道等相关水工遗存，各类伴生历史遗存、历史文化名镇名村、历史文化街区，相关联的环境景观等物质文化遗产以及与大运河相关的非物质文化遗产。
地域和事项 · 「本市行政区域内大运河文化遗产的保护传承利用及其监督管理工作，适用本条例。」
-/
def domain_c277aa3a10cc_2 : Domain := ⟨"山东省", "德州市", "大运河文化遗产的保护传承利用及其监督管理工作", false⟩
def check_c277aa3a10cc_2 := route domain_c277aa3a10cc_2
theorem rule_c277aa3a10cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c277aa3a10cc_2 p c fact other = .included ↔ territory domain_c277aa3a10cc_2 p c ∧
    fact domain_c277aa3a10cc_2.subject = .yes ∧ (domain_c277aa3a10cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c277aa3a10cc_2 p c fact other
example : check_c277aa3a10cc_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_c277aa3a10cc_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c277aa3a10cc_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文
第九条　引黄干渠管理范围内，禁止实施下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（三）采用设置拦水渔具等方式捕鱼；
（四）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（五）向水体排放油类、酸液、碱液或者剧毒废液、弃置动物尸体；
（六）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（七）布设临时机泵、虹吸管等设施非法取水；
（八）飙车、嬉水、游泳、野营、烧烤；
（九）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（十）其他影响引黄干渠安全的行为。
分项禁止 · 「引黄干渠管理范围内，禁止实施下列行为：」
-/
def check_84f50167c1c4_9 := review .prohibition 10
theorem rule_84f50167c1c4_9 (xs : List Item) :
    check_84f50167c1c4_9 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_84f50167c1c4_9 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_84f50167c1c4_9 (List.replicate 10 .no) = .clear := by decide
example : check_84f50167c1c4_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_84f50167c1c4_9 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文
第九条　从事扒鸡生产，应当遵守下列规定：
（一）原料鸡使用检验检疫合格的毛鸡或者白条鸡，来源可追溯；
（二）辅料符合食品安全相关标准和传统制作技艺要求；
（三）生产工艺流程符合扒鸡传统制作技艺要求；
（四）生产加工场所及其环境符合相应的食品安全和卫生要求；
（五）产品质量符合食品安全国家标准和所标识的产品标准；
（六）产品包装和标识符合国家标准；
（七）其他法律、法规和有关标准等要求。
分项义务 · 「从事扒鸡生产，应当遵守下列规定：」
-/
def check_5203a01d21d4_9 := review .obligation 7
theorem rule_5203a01d21d4_9 (xs : List Item) :
    check_5203a01d21d4_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5203a01d21d4_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5203a01d21d4_9 (List.replicate 7 .yes) = .clear := by decide
example : check_5203a01d21d4_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_5203a01d21d4_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染是指建设工程施工、建（构）筑物拆除、物料运输和堆存、采矿取土、道路保洁、绿化作业等活动以及裸露地面产生颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_0470e0d492b7_2 : Domain := ⟨"山东省", "德州市", "扬尘污染防治及其监督管理活动", false⟩
def check_0470e0d492b7_2 := route domain_0470e0d492b7_2
theorem rule_0470e0d492b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0470e0d492b7_2 p c fact other = .included ↔ territory domain_0470e0d492b7_2 p c ∧
    fact domain_0470e0d492b7_2.subject = .yes ∧ (domain_0470e0d492b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0470e0d492b7_2 p c fact other
example : check_0470e0d492b7_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_0470e0d492b7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0470e0d492b7_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第十二条　建设单位应当遵守下列规定：
（一）制定扬尘污染的评估和防治措施，并列入建设项目环境影响评价文件；
（二）按规定费率标准将扬尘污染防治费用列入工程造价，并在施工承包合同中予以明确，按时足额拨付；
（三）明确施工单位的扬尘污染防治责任，并列入招标文件和施工承包合同；
（四）按照施工承包合同约定，对施工单位落实扬尘污染防治责任情况进行监督。
分项义务 · 「建设单位应当遵守下列规定：」
-/
def check_0470e0d492b7_12 := review .obligation 4
theorem rule_0470e0d492b7_12 (xs : List Item) :
    check_0470e0d492b7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0470e0d492b7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0470e0d492b7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_0470e0d492b7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_0470e0d492b7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、提高社会文明水平的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_ca88c5c4a100_2 : Domain := ⟨"山东省", "德州市", "的文明行为促进工作", false⟩
def check_ca88c5c4a100_2 := route domain_ca88c5c4a100_2
theorem rule_ca88c5c4a100_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca88c5c4a100_2 p c fact other = .included ↔ territory domain_ca88c5c4a100_2 p c ∧
    fact domain_ca88c5c4a100_2.subject = .yes ∧ (domain_ca88c5c4a100_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca88c5c4a100_2 p c fact other
example : check_ca88c5c4a100_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_ca88c5c4a100_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca88c5c4a100_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文
第十九条　爱惜粮食，厉行节约，反对餐饮浪费，单位和个人应当遵守下列文明行为规范：
（一）培养节约用餐消费习惯，按需点餐，剩餐打包，践行"光盘行动"；
（二）提倡分餐制，使用公筷公勺；
（三）机关、学校等单位食堂应当建立健全节约用餐管理规范和监督检查制度，按需采购、按需供餐，减少浪费；
（四）宾馆、饭店等餐饮经营者应当科学合理设计菜单，提供小份菜、半份菜和打包服务，提示消费者合理点餐，适度消费；
（五）餐饮单位应当建立节约用餐提醒制度，在显著位置张贴或者摆放厉行节约、反对浪费的标识；
（六）应当遵守的其他反对餐饮浪费文明行为规范。
分项义务 · 「爱惜粮食，厉行节约，反对餐饮浪费，单位和个人应当遵守下列文明行为规范：」
-/
def check_ca88c5c4a100_19 := review .obligation 6
theorem rule_ca88c5c4a100_19 (xs : List Item) :
    check_ca88c5c4a100_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca88c5c4a100_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca88c5c4a100_19 (List.replicate 6 .yes) = .clear := by decide
example : check_ca88c5c4a100_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca88c5c4a100_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第二条　本市行政区域内文物保护、利用、管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内文物保护、利用、管理及其相关活动，适用本条例。」
-/
def domain_493a620375db_2 : Domain := ⟨"山东省", "德州市", "文物保护、利用、管理及其相关活动", false⟩
def check_493a620375db_2 := route domain_493a620375db_2
theorem rule_493a620375db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_493a620375db_2 p c fact other = .included ↔ territory domain_493a620375db_2 p c ∧
    fact domain_493a620375db_2.subject = .yes ∧ (domain_493a620375db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_493a620375db_2 p c fact other
example : check_493a620375db_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_493a620375db_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_493a620375db_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第十六条　不可移动文物保护管理责任人应当遵守下列规定：
（一）负责落实安全巡查、防火防盗等安全防范措施；
（二）不得擅自改变不可移动文物建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰，确需进行修缮、修复的，应当依法履行审批程序；
（三）不得损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法履行审批程序；
（四）不得擅自改变不可移动文物的用途，确需变更的，应当依法履行审批程序；
（五）发现危害不可移动文物安全的险情时，应当立即采取救护措施并向所在地文物行政部门报告；
（六）法律、法规规定的其他保护责任。
分项义务 · 「不可移动文物保护管理责任人应当遵守下列规定：」
-/
def check_493a620375db_16 := review .obligation 6
theorem rule_493a620375db_16 (xs : List Item) :
    check_493a620375db_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_493a620375db_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_493a620375db_16 (List.replicate 6 .yes) = .clear := by decide
example : check_493a620375db_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_493a620375db_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文
第二条　本条例适用于本市行政区域内烟花爆竹燃放、销售及其管理活动。
本条例所称烟花爆竹，是指用火药制成并能产生烟、光、声的烟花、鞭炮、礼花弹等物品。
地域和事项 · 「本条例适用于本市行政区域内烟花爆竹燃放、销售及其管理活动。」
-/
def domain_12ed4f91317e_2 : Domain := ⟨"山东省", "德州市", "烟花爆竹燃放、销售及其管理活动", false⟩
def check_12ed4f91317e_2 := route domain_12ed4f91317e_2
theorem rule_12ed4f91317e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12ed4f91317e_2 p c fact other = .included ↔ territory domain_12ed4f91317e_2 p c ∧
    fact domain_12ed4f91317e_2.subject = .yes ∧ (domain_12ed4f91317e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12ed4f91317e_2 p c fact other
example : check_12ed4f91317e_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_12ed4f91317e_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12ed4f91317e_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文
第二十条　瓶装燃气经营企业应当遵守下列规定：
（一）实名销售，建立完备的用户服务信息和销售台账；
（二）建立瓶装燃气信息管理系统，对气瓶充装、储存、运输、检验、报废等实施全过程跟踪追溯；
（三）按照有关规定将气瓶送法定机构进行检验；
（四）向用户提供统一配送服务，不得向燃气燃烧器具、气瓶及配件、用气环境等不符合安全用气条件的用户供气；
（五）配备与经营规模相适应的送气服务人员和车辆，对送气服务人员进行培训和管理，并承担相应责任；
（六）不得向用户供应气液双相瓶装燃气；
（七）法律、法规规定的其他要求。
分项义务 · 「瓶装燃气经营企业应当遵守下列规定：」
-/
def check_02cc5790fb53_20 := review .obligation 7
theorem rule_02cc5790fb53_20 (xs : List Item) :
    check_02cc5790fb53_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_02cc5790fb53_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_02cc5790fb53_20 (List.replicate 7 .yes) = .clear := by decide
example : check_02cc5790fb53_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_02cc5790fb53_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文
第二十六条　燃气用户应当遵守安全用气规则，履行安全使用义务，使用合格的燃气燃烧器具、气瓶和连接软管等燃气设施。
任何单位和个人不得实施下列行为：
（一）将燃气引入管、立管、水平干管设置在卫生间内；
（二）将燃气管道及附件、燃气燃烧器具设置在卧室、客房等人员居住和休息的房间；
（三）将燃气管道及附件、燃气燃烧器具设置在易燃或易爆品的仓库、有腐蚀性介质等场所；
（四）在同一房间内使用两种及以上类别的气源；
（五）用罐车直接向气瓶充装燃气；
（六）利用气瓶相互倒灌燃气；
（七）在地下室、半地下室、地下箱体及其他密闭地下空间内储存、使用瓶装燃气；
（八）在高层建筑、公共就餐区和其他不具备安全使用条件的场所储存、使用瓶装燃气；
（九）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_02cc5790fb53_26 := review .prohibition 9
theorem rule_02cc5790fb53_26 (xs : List Item) :
    check_02cc5790fb53_26 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_02cc5790fb53_26 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_02cc5790fb53_26 (List.replicate 9 .no) = .clear := by decide
example : check_02cc5790fb53_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_02cc5790fb53_26 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文
第二条　本市行政区域内促进粮食生产及其服务保障、监督管理等相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进粮食生产及其服务保障、监督管理等相关活动，适用本条例。」
-/
def domain_26e356267ebd_2 : Domain := ⟨"山东省", "德州市", "促进粮食生产及其服务保障、监督管理等相关活动", false⟩
def check_26e356267ebd_2 := route domain_26e356267ebd_2
theorem rule_26e356267ebd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26e356267ebd_2 p c fact other = .included ↔ territory domain_26e356267ebd_2 p c ∧
    fact domain_26e356267ebd_2.subject = .yes ∧ (domain_26e356267ebd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26e356267ebd_2 p c fact other
example : check_26e356267ebd_2 "山东省" "德州市" (fun _ => .yes) .no = .included := by decide
example : check_26e356267ebd_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26e356267ebd_2 "山东省" "德州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
