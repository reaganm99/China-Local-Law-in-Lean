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

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文
第二条　本市行政区域内住宅小区的消防安全管理，适用本规定。
本规定所称住宅小区，是指符合国土空间规划，建设达到一定规模，基础设施配套比较齐全，已建成并投入使用的相对封闭、独立的住宅群体或者住宅区域。
地域和事项 · 「本市行政区域内住宅小区的消防安全管理，适用本规定。」
-/
def domain_7ea45063f623_2 : Domain := ⟨"河北省", "邢台市", "住宅小区的消防安全管理", false⟩
def check_7ea45063f623_2 := route domain_7ea45063f623_2
theorem rule_7ea45063f623_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ea45063f623_2 p c fact other = .included ↔ territory domain_7ea45063f623_2 p c ∧
    fact domain_7ea45063f623_2.subject = .yes ∧ (domain_7ea45063f623_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ea45063f623_2 p c fact other
example : check_7ea45063f623_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_7ea45063f623_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ea45063f623_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十三条　从事犬只销售、展览、寄养、美容、训练等经营服务活动的，应当遵守下列规定：
（一）做好经营场所消毒工作；
（二）按照规定建立和保存犬只经营台账，确保证票齐全；
（三）按照相关法律法规做好动物防疫工作，销售的犬只应当具有动物检疫合格证明，并按照规定接种犬类狂犬病疫苗；
（四）采取有效措施防止犬只扰民、破坏环境卫生，如实记录犬只的品种、数量和流向，并接受有关管理部门的监督检查。
犬出生满三个月但未接受狂犬病免疫接种的犬只，禁止销售。
分项义务 · 「从事犬只销售、展览、寄养、美容、训练等经营服务活动的，应当遵守下列规定：」
-/
def check_b4d157941a6c_33 := review .obligation 4
theorem rule_b4d157941a6c_33 (xs : List Item) :
    check_b4d157941a6c_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b4d157941a6c_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b4d157941a6c_33 (List.replicate 4 .yes) = .clear := by decide
example : check_b4d157941a6c_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_b4d157941a6c_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文
第十七条　经依法批准的历史文化名城、名镇、名村、街区保护规划，不得擅自修改。有下列情形之一，确需修改保护规划的，保护规划的编制机关应当向原审批机关提出专题报告，经同意后方可编制修改方案：
（一）保护规划所依据的法律、法规修改或者废止，影响原规划实施的；
（二）新发现地下遗址等重要历史文化遗存，确需修改的；
（三）因自然灾害或者重大事故等，致使原保护范围内的历史文化遗存与环境发生重大变化的；
（四）因行政区划调整，确需修改的；
（五）因国家重大工程建设，确需修改的；
（六）依法应当修改保护规划的其他情形。
修改后的保护规划，应当按法定程序重新报送审批和公布。
列举情形之一 · 「有下列情形之一，确需修改保护规划的，保护规划的编制机关应当向原审批机关提出专题报告，经同意后方可编制修改方案：」
-/
def check_30d470be526d_17 := review .alternative 6
theorem rule_30d470be526d_17 (xs : List Item) :
    check_30d470be526d_17 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_30d470be526d_17 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_30d470be526d_17 (List.replicate 6 .no) = .clear := by decide
example : check_30d470be526d_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_30d470be526d_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文
第二条　本市行政区域内古树名木的保护管理，适用本规定。
地域和事项 · 「本市行政区域内古树名木的保护管理，适用本规定。」
-/
def domain_5a1d8e80f35b_2 : Domain := ⟨"河北省", "邢台市", "古树名木的保护管理", false⟩
def check_5a1d8e80f35b_2 := route domain_5a1d8e80f35b_2
theorem rule_5a1d8e80f35b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a1d8e80f35b_2 p c fact other = .included ↔ territory domain_5a1d8e80f35b_2 p c ∧
    fact domain_5a1d8e80f35b_2.subject = .yes ∧ (domain_5a1d8e80f35b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a1d8e80f35b_2 p c fact other
example : check_5a1d8e80f35b_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_5a1d8e80f35b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a1d8e80f35b_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第十五条　向市人民代表大会及其常务委员会提出法规案，应当同时提出法规草案文本及其说明、制定依据对照表和必要的参阅资料。修改法规的，还应当提交修改前后的对照文本。
法规草案的说明应当包括下列事项：
（一）制定或者修改法规的必要性、可行性和主要内容；
（二）起草过程中通过召开座谈会等形式征求意见情况；
（三）起草过程中对重大分歧意见的协调处理情况。
分项义务 · 「法规草案的说明应当包括下列事项：」
-/
def check_fa1053320658_15 := review .obligation 3
theorem rule_fa1053320658_15 (xs : List Item) :
    check_fa1053320658_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa1053320658_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa1053320658_15 (List.replicate 3 .yes) = .clear := by decide
example : check_fa1053320658_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa1053320658_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第二条　本条例适用于本市行政区域内城乡生活垃圾的分类投放、清扫收集、运输与处置及相关管理活动。
本条例所称生活垃圾，是指在日常生活或者为日常生活提供服务的活动中产生的固体废物以及法律法规规定视为生活垃圾的废弃物。
地域和事项 · 「本条例适用于本市行政区域内城乡生活垃圾的分类投放、清扫收集、运输与处置及相关管理活动。」
-/
def domain_46c7c08395e7_2 : Domain := ⟨"河北省", "邢台市", "城乡生活垃圾的分类投放、清扫收集、运输与处置及相关管理活动", false⟩
def check_46c7c08395e7_2 := route domain_46c7c08395e7_2
theorem rule_46c7c08395e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46c7c08395e7_2 p c fact other = .included ↔ territory domain_46c7c08395e7_2 p c ∧
    fact domain_46c7c08395e7_2.subject = .yes ∧ (domain_46c7c08395e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46c7c08395e7_2 p c fact other
example : check_46c7c08395e7_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_46c7c08395e7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46c7c08395e7_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第二条　本条例适用于本市行政区域内城市供热用热及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供热用热及相关管理活动。」
-/
def domain_80c65d310abd_2 : Domain := ⟨"河北省", "邢台市", "城市供热用热及相关管理活动", false⟩
def check_80c65d310abd_2 := route domain_80c65d310abd_2
theorem rule_80c65d310abd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80c65d310abd_2 p c fact other = .included ↔ territory domain_80c65d310abd_2 p c ∧
    fact domain_80c65d310abd_2.subject = .yes ∧ (domain_80c65d310abd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80c65d310abd_2 p c fact other
example : check_80c65d310abd_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_80c65d310abd_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80c65d310abd_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第二十条　供热单位向热用户提供供热服务时，应当遵守下列规定：
（一）供热前应进行供热系统充水、试压、排气、试运行等工作，并提前在供热范围内进行公告；
（二）在供热期间向热用户提供安全、稳定、连续、保质保量供热；
（三）不能因部分热用户欠缴热费，停止向相邻热用户供热或者降低供热标准，以及擅自停止供热；
（四）建立供热设施巡检制度，对管理范围内的供热设施进行经常性检查，发现隐患应及时消除，发现热用户设施存在隐患的，应书面告知并及时帮助消除；
（五）建立热用户室温检测制度，定期对热用户室温进行检测，测温记录由双方签字认可；
（六）应当建立供热服务承诺制度，向社会公开服务内容、服务标准和办事程序，公开收费标准和投诉电话，在供热期间实行二十四小时服务；发现问题或者接到投诉，应当及时处理。
分项义务 · 「供热单位向热用户提供供热服务时，应当遵守下列规定：」
-/
def check_80c65d310abd_20 := review .obligation 6
theorem rule_80c65d310abd_20 (xs : List Item) :
    check_80c65d310abd_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80c65d310abd_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80c65d310abd_20 (List.replicate 6 .yes) = .clear := by decide
example : check_80c65d310abd_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_80c65d310abd_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第二十一条　热用户不得有下列行为：
（一）擅自接通管网、增加供热管线、扩大用热面积、改变房屋结构影响供热效果；
（二）擅自在供热设备上安装放水或换热装置；
（三）擅自安装、调节、移动、拆除、启闭、破坏供热控制装置、计量器具或铅封等；
（四）未经供热单位同意，擅自改动供热管道、增设散热器或者改变用热性质；
（五）私自锁闭楼道、管道井等公共区域，阻碍供热单位对供热设施的正常检查、维护和管理；
6.  擅自在供热管道上安装管道泵等改变供热运行方式；
7.  毁坏阀门、仪表、井盖等装置，造成供热运行故障，影响他人正常供热的；
8.  其他有损供热设施或影响供热的行为。
热用户违反前款规定或者损害供热设施，给其他用户或供热单位造成损失的，应当依法承担赔偿责任。
分项禁止 · 「热用户不得有下列行为：」
-/
def check_80c65d310abd_21 := review .prohibition 5
theorem rule_80c65d310abd_21 (xs : List Item) :
    check_80c65d310abd_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_80c65d310abd_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_80c65d310abd_21 (List.replicate 5 .no) = .clear := by decide
example : check_80c65d310abd_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_80c65d310abd_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第二条　本条例适用于本市行政区域内城镇供水用水及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城镇供水用水及相关管理活动。」
-/
def domain_70730fdfe497_2 : Domain := ⟨"河北省", "邢台市", "城镇供水用水及相关管理活动", false⟩
def check_70730fdfe497_2 := route domain_70730fdfe497_2
theorem rule_70730fdfe497_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70730fdfe497_2 p c fact other = .included ↔ territory domain_70730fdfe497_2 p c ∧
    fact domain_70730fdfe497_2.subject = .yes ∧ (domain_70730fdfe497_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70730fdfe497_2 p c fact other
example : check_70730fdfe497_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_70730fdfe497_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70730fdfe497_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第二十九条　供水单位应当遵守下列规定：
（一）保障稳定、不间断供水；
（二）按照规定设置供水管网水压测试点，并保证供水管网压力符合国家标准；
（三）按时准确抄表，提供安全、便捷、高效的水费结算服务；
（四）安装的结算水表符合国家计量规定，并定期检定、维修和更换；
（五）建立经营服务信息公开制度，公开水质、水价等相关信息，接受公众监督；
（六）设立用户服务中心，全面负责供水经营与服务等各方面的业务受理；公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容，向用户提供一站式服务，不予受理的业务应当明确告知不受理原因；设置供水24小时服务热线，接受用户咨询、求助及投诉；
（七）健全安全生产责任制度，依法设置安全生产机构或配备安全生产管理人员；
（八）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_70730fdfe497_29 := review .obligation 8
theorem rule_70730fdfe497_29 (xs : List Item) :
    check_70730fdfe497_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_70730fdfe497_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_70730fdfe497_29 (List.replicate 8 .yes) = .clear := by decide
example : check_70730fdfe497_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_70730fdfe497_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文
第二条　本条例适用于本市行政区域内家庭教育的实施、指导、支持、服务等活动。
本条例所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本条例适用于本市行政区域内家庭教育的实施、指导、支持、服务等活动。」
-/
def domain_bae0cf870a55_2 : Domain := ⟨"河北省", "邢台市", "家庭教育的实施、指导、支持、服务等活动", false⟩
def check_bae0cf870a55_2 := route domain_bae0cf870a55_2
theorem rule_bae0cf870a55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bae0cf870a55_2 p c fact other = .included ↔ territory domain_bae0cf870a55_2 p c ∧
    fact domain_bae0cf870a55_2.subject = .yes ∧ (domain_bae0cf870a55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bae0cf870a55_2 p c fact other
example : check_bae0cf870a55_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_bae0cf870a55_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bae0cf870a55_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文
第八条　公安机关、人民检察院、人民法院和司法行政部门应当参与、配合和支持家庭教育指导服务体系建设，依法履行下列工作职责：
（一）开展“法治进校园”活动，运用法治副校长、以案释法、模拟法庭等方式开展法治教育和法治实践活动；
（二）在流动人口集中、城乡结合部、农村留守儿童集中等重点地区，依托社区（村）家长学校、学校家长学校及其他家庭教育指导服务站点，开展法治宣传、公益讲座、以案释法、警示教育等预防性家庭教育指导工作；
（三）在办理涉未成年人案件过程中，根据情况和需要依法开展家庭教育指导工作；
（四）其他应当依法履行的家庭教育工作职责。
分项义务 · 「公安机关、人民检察院、人民法院和司法行政部门应当参与、配合和支持家庭教育指导服务体系建设，依法履行下列工作职责：」
-/
def check_bae0cf870a55_8 := review .obligation 4
theorem rule_bae0cf870a55_8 (xs : List Item) :
    check_bae0cf870a55_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bae0cf870a55_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bae0cf870a55_8 (List.replicate 4 .yes) = .clear := by decide
example : check_bae0cf870a55_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_bae0cf870a55_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二条　本条例适用于本市行政区域内的工业企业大气污染防治。
地域和事项 · 「本条例适用于本市行政区域内的工业企业大气污染防治。」
-/
def domain_f05aa59b9a07_2 : Domain := ⟨"河北省", "邢台市", "的工业企业大气污染防治", false⟩
def check_f05aa59b9a07_2 := route domain_f05aa59b9a07_2
theorem rule_f05aa59b9a07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f05aa59b9a07_2 p c fact other = .included ↔ territory domain_f05aa59b9a07_2 p c ∧
    fact domain_f05aa59b9a07_2.subject = .yes ∧ (domain_f05aa59b9a07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f05aa59b9a07_2 p c fact other
example : check_f05aa59b9a07_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_f05aa59b9a07_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f05aa59b9a07_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文
第三条　本市行政区域内的政务服务工作，适用本条例。
地域和事项 · 「本市行政区域内的政务服务工作，适用本条例。」
-/
def domain_f181d0377f91_3 : Domain := ⟨"河北省", "邢台市", "的政务服务工作", false⟩
def check_f181d0377f91_3 := route domain_f181d0377f91_3
theorem rule_f181d0377f91_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f181d0377f91_3 p c fact other = .included ↔ territory domain_f181d0377f91_3 p c ∧
    fact domain_f181d0377f91_3.subject = .yes ∧ (domain_f181d0377f91_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f181d0377f91_3 p c fact other
example : check_f181d0377f91_3 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_f181d0377f91_3 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f181d0377f91_3 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文
第二条　本市行政区域内的文明行为促进工作及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法、法律和法规规定，符合社会主义道德要求，体现社会主义核心价值观，践行《邢台市民文明公约》，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关工作，适用本条例。」
-/
def domain_21bfd8a7fbb4_2 : Domain := ⟨"河北省", "邢台市", "的文明行为促进工作及其相关工作", false⟩
def check_21bfd8a7fbb4_2 := route domain_21bfd8a7fbb4_2
theorem rule_21bfd8a7fbb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21bfd8a7fbb4_2 p c fact other = .included ↔ territory domain_21bfd8a7fbb4_2 p c ∧
    fact domain_21bfd8a7fbb4_2.subject = .yes ∧ (domain_21bfd8a7fbb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21bfd8a7fbb4_2 p c fact other
example : check_21bfd8a7fbb4_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_21bfd8a7fbb4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21bfd8a7fbb4_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第八条　河道采砂规划应当包括下列内容：
（一）禁采区和可采区；
（二）禁采期和可采期；
（三）采砂控制量和开采深度；
（四）采砂方式和采砂设备的控制规模；
（五）砂石筛分场的布局及控制数量；
（六）弃料处理和现场清理要求；
（七）采砂结束后形成的河道断面规定；
（八）其他应当包括的内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_f451e0e16617_8 := review .obligation 8
theorem rule_f451e0e16617_8 (xs : List Item) :
    check_f451e0e16617_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f451e0e16617_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f451e0e16617_8 (List.replicate 8 .yes) = .clear := by decide
example : check_f451e0e16617_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_f451e0e16617_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第二条　本市行政区域内促进社会信用体系建设，以及信用信息的管理和应用，信用主体权益保障、信用服务行业发展等相关活动，适用本条例。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内促进社会信用体系建设，以及信用信息的管理和应用，信用主体权益保障、信用服务行业发展等相关活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_14e16e130e0d_2 : Domain := ⟨"河北省", "邢台市", "促进社会信用体系建设，以及信用信息的管理和应用，信用主体权益保障、信用服务行业发展等相关活动", true⟩
def check_14e16e130e0d_2 := route domain_14e16e130e0d_2
theorem rule_14e16e130e0d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14e16e130e0d_2 p c fact other = .included ↔ territory domain_14e16e130e0d_2 p c ∧
    fact domain_14e16e130e0d_2.subject = .yes ∧ (domain_14e16e130e0d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14e16e130e0d_2 p c fact other
example : check_14e16e130e0d_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_14e16e130e0d_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14e16e130e0d_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_14e16e130e0d_2 "河北省" "邢台市" (fun _ => .yes) .yes = .refer := by decide
example : check_14e16e130e0d_2 "河北省" "邢台市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第三十三条　从事信用信息归集采集、传输存储、共享应用等工作的相关单位或部门及其工作人员不得实施下列行为：
（一）超越权限或者违反程序查询信用信息；
（二）篡改、虚构、隐匿、毁损或者违规删除信用信息以及查询日志；
（三）泄露、窃取信用信息；
（四）违反规定获取、使用或者出售信用信息；
（五）法律、法规禁止的其他行为。
分项禁止 · 「从事信用信息归集采集、传输存储、共享应用等工作的相关单位或部门及其工作人员不得实施下列行为：」
-/
def check_14e16e130e0d_33 := review .prohibition 5
theorem rule_14e16e130e0d_33 (xs : List Item) :
    check_14e16e130e0d_33 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_14e16e130e0d_33 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_14e16e130e0d_33 (List.replicate 5 .no) = .clear := by decide
example : check_14e16e130e0d_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_14e16e130e0d_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文
第二条　本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本规定。」
-/
def domain_2e91f1077eee_2 : Domain := ⟨"河北省", "邢台市", "禁止燃放烟花爆竹及相关监督管理活动", false⟩
def check_2e91f1077eee_2 := route domain_2e91f1077eee_2
theorem rule_2e91f1077eee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2e91f1077eee_2 p c fact other = .included ↔ territory domain_2e91f1077eee_2 p c ∧
    fact domain_2e91f1077eee_2.subject = .yes ∧ (domain_2e91f1077eee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2e91f1077eee_2 p c fact other
example : check_2e91f1077eee_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_2e91f1077eee_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2e91f1077eee_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文
第二条　本市行政区域内邢窑文化的保护、传承和利用等活动，适用本条例。
地域和事项 · 「本市行政区域内邢窑文化的保护、传承和利用等活动，适用本条例。」
-/
def domain_fe77a4f81f68_2 : Domain := ⟨"河北省", "邢台市", "邢窑文化的保护、传承和利用等活动", false⟩
def check_fe77a4f81f68_2 := route domain_fe77a4f81f68_2
theorem rule_fe77a4f81f68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe77a4f81f68_2 p c fact other = .included ↔ territory domain_fe77a4f81f68_2 p c ∧
    fact domain_fe77a4f81f68_2.subject = .yes ∧ (domain_fe77a4f81f68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe77a4f81f68_2 p c fact other
example : check_fe77a4f81f68_2 "河北省" "邢台市" (fun _ => .yes) .no = .included := by decide
example : check_fe77a4f81f68_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe77a4f81f68_2 "河北省" "邢台市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
