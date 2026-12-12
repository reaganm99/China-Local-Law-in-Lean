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

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_51c0390a6eaf_2 : Domain := ⟨"山东省", "济宁市", "的优化营商环境工作", false⟩
def check_51c0390a6eaf_2 := route domain_51c0390a6eaf_2
theorem rule_51c0390a6eaf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51c0390a6eaf_2 p c fact other = .included ↔ territory domain_51c0390a6eaf_2 p c ∧
    fact domain_51c0390a6eaf_2.subject = .yes ∧ (domain_51c0390a6eaf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51c0390a6eaf_2 p c fact other
example : check_51c0390a6eaf_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_51c0390a6eaf_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51c0390a6eaf_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第三十七条　从事犬只诊疗和经营活动的，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得将犬只带出经营场所；
（二）按照本条例的规定对诊疗与经营的犬只进行狂犬病免疫接种；
（三）对干扰他人正常工作和生活的犬吠，应当采取有效措施即时制止；
（四）建立病死犬只处理台账和记录，并至少保存两年。
分项义务 · 「从事犬只诊疗和经营活动的，应当遵守下列规定：」
-/
def check_1d38b14489e8_37 := review .obligation 4
theorem rule_1d38b14489e8_37 (xs : List Item) :
    check_1d38b14489e8_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1d38b14489e8_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1d38b14489e8_37 (List.replicate 4 .yes) = .clear := by decide
example : check_1d38b14489e8_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_1d38b14489e8_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第十九条　有下列情形之一的，可以对古树名木进行迁移，实行异地保护：
（一）原生长环境不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）古树名木的生长可能对公众生命、财产安全造成危害，无法采取防护措施消除隐患的；
（三）因国家和省重点建设项目建设，确实无法避让的；
（四）法律、法规规定的其他情形。
迁移古树名木应当制定迁移方案，必须经古树名木主管部门审查同意，并报同级或者上级人民政府批准。
列举情形之一 · 「有下列情形之一的，可以对古树名木进行迁移，实行异地保护：」
-/
def check_e692d64eda79_19 := review .alternative 4
theorem rule_e692d64eda79_19 (xs : List Item) :
    check_e692d64eda79_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e692d64eda79_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e692d64eda79_19 (List.replicate 4 .no) = .clear := by decide
example : check_e692d64eda79_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_e692d64eda79_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第二十七条　城市绿地养护管理责任人应当按照城市绿化养护技术规范，实施绿地养护管理工作，履行下列职责：
（一）实施浇灌、施肥、修剪、病虫害防治、绿化设施日常维护、绿地环境卫生管理等，并做好绿化废弃物的处置；
（二）树木花草受损、死亡、缺株或者绿化设施损坏的，应当适时补植、修复或者采取其他补救措施；
（三）建立安全检查制度，避免树木妨碍交通、危害人身安全；
（四）加强巡查，发现损害城市绿地行为的，及时劝阻、制止并报告城市绿化行政主管部门或者其他相关部门；
（五）发现绿地危险性植物病、虫、杂草或者外来物种，应当立即向城市绿化行政主管部门报告。
分项义务 · 「城市绿地养护管理责任人应当按照城市绿化养护技术规范，实施绿地养护管理工作，履行下列职责：」
-/
def check_ff61b9dc1ac9_27 := review .obligation 5
theorem rule_ff61b9dc1ac9_27 (xs : List Item) :
    check_ff61b9dc1ac9_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ff61b9dc1ac9_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ff61b9dc1ac9_27 (List.replicate 5 .yes) = .clear := by decide
example : check_ff61b9dc1ac9_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_ff61b9dc1ac9_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_66b0fbec1776_2 : Domain := ⟨"山东省", "济宁市", "大气污染防治及其监督管理活动", false⟩
def check_66b0fbec1776_2 := route domain_66b0fbec1776_2
theorem rule_66b0fbec1776_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66b0fbec1776_2 p c fact other = .included ↔ territory domain_66b0fbec1776_2 p c ∧
    fact domain_66b0fbec1776_2.subject = .yes ∧ (domain_66b0fbec1776_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66b0fbec1776_2 p c fact other
example : check_66b0fbec1776_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_66b0fbec1776_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66b0fbec1776_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文
第二条　本市行政区域内大运河岸线的保护、开发、利用、管理等活动，适用本条例。
本条例所称大运河岸线，是指京杭运河（含南四湖段）及其连通河道辖区内的水域和陆域。具体范围由市大运河岸线保护利用规划划定。
地域和事项 · 「本市行政区域内大运河岸线的保护、开发、利用、管理等活动，适用本条例。」
-/
def domain_461c8651c8b6_2 : Domain := ⟨"山东省", "济宁市", "大运河岸线的保护、开发、利用、管理等活动", false⟩
def check_461c8651c8b6_2 := route domain_461c8651c8b6_2
theorem rule_461c8651c8b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_461c8651c8b6_2 p c fact other = .included ↔ territory domain_461c8651c8b6_2 p c ∧
    fact domain_461c8651c8b6_2.subject = .yes ∧ (domain_461c8651c8b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_461c8651c8b6_2 p c fact other
example : check_461c8651c8b6_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_461c8651c8b6_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_461c8651c8b6_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文
第五条　在大运河岸线的保护管理中，有关部门依法履行下列职责：
（一）交通运输主管部门负责港口岸线的规划、保护和管理，推进港口岸线资源整合，依法查处违法使用港口岸线等行为；
（二）自然资源和规划主管部门负责岸线开发、利用所需建设用地的登记与管理，依法查处违法用地等行为；
（三）城乡水务主管部门负责对水域岸线空间管控、河势稳定、水资源保护、水土保持等实施监督管理，依法查处非法采砂等行为；
（四）生态环境主管部门负责岸线建设项目环境影响评价审批，对环境污染防治实施监督管理；
（五）农业农村主管部门负责保护和合理开发利用渔业资源，监督管理渔业捕捞生产，依法查处违法水产养殖、畜禽养殖、非法捕捞水生生物等行为；
（六）工业和信息化主管部门负责指导工业企业绿色低碳技术改造，统筹推进绿色低碳制造体系建设；
（七）文化和旅游主管部门负责历史文化和旅游资源的保护、传承、利用；
（八）城市管理主管部门按照职责依法查处违法建设行为，推进生活垃圾无害化处理、资源化利用。
发展改革、公安、财政、住房城乡建设、能源、行政审批服务等部门和市南四湖流域管理办公室，在各自职责范围内做好大运河岸线保护管理相关工作。
分项义务 · 「在大运河岸线的保护管理中，有关部门依法履行下列职责：」
-/
def check_461c8651c8b6_5 := review .obligation 8
theorem rule_461c8651c8b6_5 (xs : List Item) :
    check_461c8651c8b6_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_461c8651c8b6_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_461c8651c8b6_5 (List.replicate 8 .yes) = .clear := by decide
example : check_461c8651c8b6_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_461c8651c8b6_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文
第二条　本市行政区域内大运河文化遗产的保护、传承和利用，适用本条例。
本条例所称大运河文化遗产，是指会通河南旺枢纽段、小汶河、会通河微山段等大运河济宁段遗存河道，邢通斗门遗址、徐建口斗门遗址、十里闸、利建闸等相关水工遗存，各类伴生历史遗存，相关的历史文化名城、名镇、名村和历史文化街区，相关联的环境景观等物质文化遗产以及与大运河相关的非物质文化遗产。
地域和事项 · 「本市行政区域内大运河文化遗产的保护、传承和利用，适用本条例。」
-/
def domain_1f90e138c4ab_2 : Domain := ⟨"山东省", "济宁市", "大运河文化遗产的保护、传承和利用", false⟩
def check_1f90e138c4ab_2 := route domain_1f90e138c4ab_2
theorem rule_1f90e138c4ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f90e138c4ab_2 p c fact other = .included ↔ territory domain_1f90e138c4ab_2 p c ∧
    fact domain_1f90e138c4ab_2.subject = .yes ∧ (domain_1f90e138c4ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f90e138c4ab_2 p c fact other
example : check_1f90e138c4ab_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_1f90e138c4ab_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f90e138c4ab_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文
第五条　申请出租汽车驾驶员从业资格证，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证且具有三年以上驾驶经历；
（二）无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（三）年龄不超过六十五周岁，身体健康，无职业禁忌症；
（四）按照规定经出租汽车驾驶员从业资格考试合格；
（五）法律、法规规定的其他条件。
对符合第一款规定条件的申请人，由许可机关核发出租汽车驾驶员从业资格证。
客运出租汽车驾驶员不再符合第一款规定条件的，许可机关应当依法注销并收回出租汽车驾驶员从业资格证。
分项义务 · 「申请出租汽车驾驶员从业资格证，应当符合下列条件：」
-/
def check_f02bc510ed2c_5 := review .obligation 5
theorem rule_f02bc510ed2c_5 (xs : List Item) :
    check_f02bc510ed2c_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f02bc510ed2c_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f02bc510ed2c_5 (List.replicate 5 .yes) = .clear := by decide
example : check_f02bc510ed2c_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_f02bc510ed2c_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_cc49fe915bac_2 : Domain := ⟨"山东省", "济宁市", "的文明行为促进工作", false⟩
def check_cc49fe915bac_2 := route domain_cc49fe915bac_2
theorem rule_cc49fe915bac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc49fe915bac_2 p c fact other = .included ↔ territory domain_cc49fe915bac_2 p c ∧
    fact domain_cc49fe915bac_2.subject = .yes ∧ (domain_cc49fe915bac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc49fe915bac_2 p c fact other
example : check_cc49fe915bac_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_cc49fe915bac_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc49fe915bac_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文
第二条　本市行政区域内文物的保护、研究、利用及其保障与监督等活动，适用本条例。
本条例所称文物，包括不可移动文物和可移动文物。
地域和事项 · 「本市行政区域内文物的保护、研究、利用及其保障与监督等活动，适用本条例。」
-/
def domain_7ab21dc29727_2 : Domain := ⟨"山东省", "济宁市", "文物的保护、研究、利用及其保障与监督等活动", false⟩
def check_7ab21dc29727_2 := route domain_7ab21dc29727_2
theorem rule_7ab21dc29727_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ab21dc29727_2 p c fact other = .included ↔ territory domain_7ab21dc29727_2 p c ∧
    fact domain_7ab21dc29727_2.subject = .yes ∧ (domain_7ab21dc29727_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ab21dc29727_2 p c fact other
example : check_7ab21dc29727_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_7ab21dc29727_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ab21dc29727_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文
第二条　本条例适用于本市行政区域内河流、湖泊、运河、湿地、水库、坑塘、沟渠等地表水体和地下水体的水环境保护。
地域和事项 · 「本条例适用于本市行政区域内河流、湖泊、运河、湿地、水库、坑塘、沟渠等地表水体和地下水体的水环境保护。」
-/
def domain_037a28b8c8f0_2 : Domain := ⟨"山东省", "济宁市", "河流、湖泊、运河、湿地、水库、坑塘、沟渠等地表水体和地下水体的水环境保护", false⟩
def check_037a28b8c8f0_2 := route domain_037a28b8c8f0_2
theorem rule_037a28b8c8f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_037a28b8c8f0_2 p c fact other = .included ↔ territory domain_037a28b8c8f0_2 p c ∧
    fact domain_037a28b8c8f0_2.subject = .yes ∧ (domain_037a28b8c8f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_037a28b8c8f0_2 p c fact other
example : check_037a28b8c8f0_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_037a28b8c8f0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_037a28b8c8f0_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第四条　市、县（市、区）人民政府应当履行下列职责：
（一）将消防工作纳入国民经济和社会发展规划、年度工作计划，研究制定加强消防工作的政策和措施；
（二）将消防规划纳入国土空间规划，明确公共消防设施建设、管理、监督检查职责，协调解决公共消防设施管理中的重大问题；
（三）将消防事业经费纳入本级财政预算，保障公共消防设施、消防队伍、灭火和应急救援装备、消防训练设施、消防宣传教育等需要；
（四）建立常态化火灾隐患排查整治机制，组织实施重大火灾隐患和区域性火灾隐患整治工作，落实重大火灾隐患挂牌督办制度；
（五）组织开展经常性消防宣传教育，提高社会消防安全意识；
（六）按照国家和省有关规定对在消防工作中有突出贡献的单位和个人给予表彰和奖励；
（七）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府应当履行下列职责：」
-/
def check_63a70e1be7d2_4 := review .obligation 7
theorem rule_63a70e1be7d2_4 (xs : List Item) :
    check_63a70e1be7d2_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_63a70e1be7d2_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_63a70e1be7d2_4 (List.replicate 7 .yes) = .clear := by decide
example : check_63a70e1be7d2_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_63a70e1be7d2_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第七条　市、县（市、区）人民政府消防救援机构履行下列职责：
（一）承担城乡综合性消防救援工作，负责指挥调度相关灾害事故救援行动，承担重要会议、大型活动消防安全保卫工作；
（二）承担火灾预防、消防监督执法以及火灾事故调查处理相关工作，依法行使消防安全综合监管职能，推动落实消防安全责任制；
（三）负责推进智慧消防建设，提升火灾预防、扑救和应急救援水平；
（四）负责消防安全宣传教育培训，组织指导社会消防力量建设；
（五）依法对投入使用、营业前的公众聚集场所实施消防安全检查，对投入使用的消防产品开展监督检查；
（六）法律、法规规定的其他职责。
公安派出所按照法律、法规的规定负责消防安全工作。
分项义务 · 「市、县（市、区）人民政府消防救援机构履行下列职责：」
-/
def check_63a70e1be7d2_7 := review .obligation 6
theorem rule_63a70e1be7d2_7 (xs : List Item) :
    check_63a70e1be7d2_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_63a70e1be7d2_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_63a70e1be7d2_7 (List.replicate 6 .yes) = .clear := by decide
example : check_63a70e1be7d2_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_63a70e1be7d2_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第八条　市、县（市、区）人民政府有关部门应当履行下列职责：
（一）依法督促本行业、本系统相关单位落实消防安全责任制，建立消防安全管理制度，确定专职或者兼职消防安全管理人员，保障消防工作经费；
（二）根据本行业、本系统业务工作特点，在行业安全生产政策、规划计划、行业系统培训和应急预案中纳入消防安全内容；
（三）定期分析本行业、本系统消防安全形势，组织开展消防安全检查，消除火灾隐患，解决消防安全突出问题；
（四）把消防宣传培训和应急疏散演练列入年度工作计划，开展全员消防培训，每年组织应急演练；
（五）对本行业、本系统单位消防安全责任制落实情况进行监督检查；
（六）推动本行业、本系统消防安全标准化、数字化建设；
（七）法律、法规规定的其他职责。
对于消防安全监督管理职责不明的新兴行业、新兴领域，由市、县（市、区）人民政府确定监督管理部门。
分项义务 · 「市、县（市、区）人民政府有关部门应当履行下列职责：」
-/
def check_63a70e1be7d2_8 := review .obligation 7
theorem rule_63a70e1be7d2_8 (xs : List Item) :
    check_63a70e1be7d2_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_63a70e1be7d2_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_63a70e1be7d2_8 (List.replicate 7 .yes) = .clear := by decide
example : check_63a70e1be7d2_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_63a70e1be7d2_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第二十一条　综合楼、商住楼和居民住宅区的物业服务人应当在管理范围内履行下列职责：
（一）物业服务人承接物业项目，应当查验共用消防设施的完好状况，做好查验、交接记录，并将查验结果书面告知业主委员会，未成立业主委员会的应当告知全体业主；
（二）制定消防安全制度，落实消防安全责任制，明确各岗位消防安全责任人；
（三）开展防火巡查、检查，消除火灾隐患，保障疏散通道、安全出口、消防车通道畅通，保障消防车作业场地不被占用；
（四）对管理区域内的共用消防设施、器材及消防安全标志进行维护管理，确保完好有效；
（五）加强消防宣传教育，组织员工参加消防安全培训，组织业主开展灭火和应急疏散演练；
（六）加强对管道井、电缆井等管井的日常巡查，发现隐患及时督促整改；
（七）劝阻、制止影响消防安全的行为，对劝阻、制止无效以及拒不整改火灾隐患的，及时报告消防救援机构和公安派出所。
未委托物业服务人对住宅小区物业进行管理的，乡镇人民政府、街道办事处应当确定消防管理主体。
分项义务 · 「综合楼、商住楼和居民住宅区的物业服务人应当在管理范围内履行下列职责：」
-/
def check_63a70e1be7d2_21 := review .obligation 7
theorem rule_63a70e1be7d2_21 (xs : List Item) :
    check_63a70e1be7d2_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_63a70e1be7d2_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_63a70e1be7d2_21 (List.replicate 7 .yes) = .clear := by decide
example : check_63a70e1be7d2_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_63a70e1be7d2_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文
第二条　本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。」
-/
def domain_868d250f2187_2 : Domain := ⟨"山东省", "济宁市", "从事湿地保护、利用、修复及相关管理活动", false⟩
def check_868d250f2187_2 := route domain_868d250f2187_2
theorem rule_868d250f2187_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_868d250f2187_2 p c fact other = .included ↔ territory domain_868d250f2187_2 p c ∧
    fact domain_868d250f2187_2.subject = .yes ∧ (domain_868d250f2187_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_868d250f2187_2 p c fact other
example : check_868d250f2187_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_868d250f2187_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_868d250f2187_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文
第二十七条　湿地管护责任单位应当履行下列职责：
（一）协助有关部门实施湿地资源调查、监测工作；
（二）制定并实施与湿地保护有关的管理制度和应急预案；
（三）依法进行湿地合理利用，配合开展湿地生态修复工作；
（四）开展湿地保护宣传教育和科学知识普及工作；
（五）组织巡护管理，劝阻、报告破坏湿地的行为，配合湿地保护执法工作；
（六）其他与湿地保护、利用、修复等相关的职责。
分项义务 · 「湿地管护责任单位应当履行下列职责：」
-/
def check_868d250f2187_27 := review .obligation 6
theorem rule_868d250f2187_27 (xs : List Item) :
    check_868d250f2187_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_868d250f2187_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_868d250f2187_27 (List.replicate 6 .yes) = .clear := by decide
example : check_868d250f2187_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_868d250f2187_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文
第二条　本市行政区域内烟花爆竹的燃放、经营及其管理等活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的燃放、经营及其管理等活动，适用本条例。」
-/
def domain_99903a929475_2 : Domain := ⟨"山东省", "济宁市", "烟花爆竹的燃放、经营及其管理等活动", false⟩
def check_99903a929475_2 := route domain_99903a929475_2
theorem rule_99903a929475_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99903a929475_2 p c fact other = .included ↔ territory domain_99903a929475_2 p c ∧
    fact domain_99903a929475_2.subject = .yes ∧ (domain_99903a929475_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99903a929475_2 p c fact other
example : check_99903a929475_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_99903a929475_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99903a929475_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二条　本市行政区域内的物业管理、物业服务及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的物业管理、物业服务及其监督管理活动，适用本条例。」
-/
def domain_c8b7975faa86_2 : Domain := ⟨"山东省", "济宁市", "的物业管理、物业服务及其监督管理活动", false⟩
def check_c8b7975faa86_2 := route domain_c8b7975faa86_2
theorem rule_c8b7975faa86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8b7975faa86_2 p c fact other = .included ↔ territory domain_c8b7975faa86_2 p c ∧
    fact domain_c8b7975faa86_2.subject = .yes ∧ (domain_c8b7975faa86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8b7975faa86_2 p c fact other
example : check_c8b7975faa86_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_c8b7975faa86_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8b7975faa86_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十条　业主大会会议分为定期会议和临时会议，按照业主大会议事规则的规定召开，由业主委员会负责召集。定期会议每年至少召开一次。
有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会不履行召集义务的，经业主申请，由街道办事处、乡镇人民政府负责组织业主召开业主大会会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_c8b7975faa86_20 := review .alternative 3
theorem rule_c8b7975faa86_20 (xs : List Item) :
    check_c8b7975faa86_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c8b7975faa86_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c8b7975faa86_20 (List.replicate 3 .no) = .clear := by decide
example : check_c8b7975faa86_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_c8b7975faa86_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十九条　物业服务人提供物业服务应当遵守下列规定：
（一）提供的物业服务符合相关标准、规范；
（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（三）定期听取业主的意见和建议，及时答复业主提出的询问，接受业主监督，改进和完善服务；
（四）定期向业主大会、业主委员会报告履行物业服务合同、维修资金使用等情况；
（五）对业主违反（临时）管理规约的行为进行劝阻和制止，并及时报告业主委员会；
（六）指导、督促业主和物业使用人进行生活垃圾分类；
（七）对违反有关治安、环保、消防、房屋使用安全、市容环卫等法律、法规的行为及时采取合理措施劝阻和制止，劝阻、制止无效的，及时报告相关主管部门并协助处理；
（八）配合街道办事处、乡镇人民政府、行政执法机关和社区居民委员会做好物业服务相关工作。
分项义务 · 「物业服务人提供物业服务应当遵守下列规定：」
-/
def check_c8b7975faa86_39 := review .obligation 8
theorem rule_c8b7975faa86_39 (xs : List Item) :
    check_c8b7975faa86_39 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c8b7975faa86_39 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c8b7975faa86_39 (List.replicate 8 .yes) = .clear := by decide
example : check_c8b7975faa86_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_c8b7975faa86_39 (List.replicate 7 .no) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第四十九条　业主、物业使用人、物业服务人不得有下列行为：
（一）损坏、擅自拆改建（构）筑物承重结构、主体结构；
（二）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、餐厅、书房、厨房的上方；
（三）擅自拆改供气、供热、供水、排水设施；
（四）违反规定饲养动物；
（五）制造超过规定标准的噪声；
（六）高空抛物；
（七）堆放易燃、易爆、剧毒、放射性物品，排放有毒、有害物质；
（八）违法搭建建（构）筑物、障碍物或者挖掘地下空间、私开门窗；
（九）破坏或者擅自改变建（构）筑物外立面造型；
（十）侵占绿地，毁坏绿化植物、绿化设施或者擅自伐移树木；
（十一）擅自改变房屋用途；
（十二）使用地锁、石墩、栅栏、板凳等障碍物或者堆放杂物占用公共道路、公共停车泊位，违反规定停放机动车辆或者在共用走廊、门厅、楼梯间、楼道、安全出口等位置停放非机动车辆；
（十三）占用楼道、楼顶、道路等业主共有部分放置杂物；
（十四）私设充电桩、私拉电线电缆，携带电动车或者其蓄电池进入楼房；
（十五）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高操作场地，损坏消防设施及器材；
（十六）法律、法规以及（临时）管理规约禁止的其他行为。
物业服务人、业主委员会发现有前款规定行为的，应当予以劝阻、制止，并报告有关部门。
分项禁止 · 「业主、物业使用人、物业服务人不得有下列行为：」
-/
def check_c8b7975faa86_49 := review .prohibition 16
theorem rule_c8b7975faa86_49 (xs : List Item) :
    check_c8b7975faa86_49 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_c8b7975faa86_49 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_c8b7975faa86_49 (List.replicate 16 .no) = .clear := by decide
example : check_c8b7975faa86_49 (List.replicate 16 .unknown) = .pending := by decide
example : check_c8b7975faa86_49 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十条　市物业主管部门履行下列监督管理职责：
（一）制定物业管理相关政策措施并监督实施；
（二）制定（临时）管理规约、业主大会议事规则、物业服务合同、承接查验协议等示范文本和相关物业服务标准；
（三）建立物业服务企业信用监管制度，建立健全物业服务企业信用信息、业主电子共同决策等信息系统；
（四）指导物业公共部分及公用设施交付管理；
（五）对住宅专项维修资金进行管理和监督；
（六）指导和监督物业行业协会制定和实施自律性规范；
（七）指导和监督县（市、区）物业主管部门开展辖区内物业管理的监督管理工作；
（八）组织、指导物业管理培训与宣传工作；
（九）法律、法规规定的其他监督管理职责。
分项义务 · 「市物业主管部门履行下列监督管理职责：」
-/
def check_c8b7975faa86_60 := review .obligation 9
theorem rule_c8b7975faa86_60 (xs : List Item) :
    check_c8b7975faa86_60 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c8b7975faa86_60 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c8b7975faa86_60 (List.replicate 9 .yes) = .clear := by decide
example : check_c8b7975faa86_60 (List.replicate 9 .unknown) = .pending := by decide
example : check_c8b7975faa86_60 (List.replicate 8 .no) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十一条　县（市、区）物业主管部门履行下列监督管理职责：
（一）制定并组织实施本辖区内物业管理相关政策和措施；
（二）负责本辖区专项维修资金的管理和使用；
（三）负责物业服务区域划分、物业承接查验、物业招投标、物业服务合同、业主委员会的备案工作；
（四）组织、指导物业管理培训与宣传工作；
（五）指导和监督街道办事处、乡镇人民政府开展物业管理相关工作；
（六）负责物业服务企业信用信息的收集、审核，依法将其不良信息和守信信息记入其信用档案并接受查询；
（七）法律、法规规定的其他监督管理职责。
分项义务 · 「县（市、区）物业主管部门履行下列监督管理职责：」
-/
def check_c8b7975faa86_61 := review .obligation 7
theorem rule_c8b7975faa86_61 (xs : List Item) :
    check_c8b7975faa86_61 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c8b7975faa86_61 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c8b7975faa86_61 (List.replicate 7 .yes) = .clear := by decide
example : check_c8b7975faa86_61 (List.replicate 7 .unknown) = .pending := by decide
example : check_c8b7975faa86_61 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十二条　市、县（市、区）主管部门或者机构履行下列监督管理职责：
（一）发展改革部门会同物业主管部门制定实行政府指导价的物业服务收费基准价格、浮动幅度和物业服务收费管理相关政策，负责将物业主管部门认定的物业管理领域信用信息纳入公共信用信息平台；
（二）公安机关负责指导物业服务区域内治安防范工作，对监控安防等开展监督检查，依法查处违法养犬行为；
（三）民政部门负责指导、拟定城乡基层群众自治建设和社区治理政策，指导城乡社区治理体系和治理能力建设，指导新建开发小区在房屋交付前明确所属的街道、乡镇和社区；
（四）司法行政部门负责指导物业纠纷人民调解工作；
（五）财政、审计部门负责住宅专项维修资金管理和使用的监督检查，财政部门负责落实老旧小区物业服务补助资金；
（六）自然资源和规划部门负责指导新建物业服务区域内物业管理与服务用房等的核提工作，负责物业服务区域内不动产确权登记工作；
（七）生态环境部门负责物业服务区域及其周边生态环境污染防治的监督管理和生态环境监测工作；
（八）住房城乡建设部门负责对物业服务区域内的建设工程质量、装饰装修活动以及供气、供热等设施设备及其运行维护实施监督管理；
（九）城市管理部门负责对违法搭建建（构）筑物、不按规定实施生活垃圾分类管理、建筑施工噪声污染、毁绿等违法行为进行查处；
（十）城乡水务部门负责对供水、排水、污水处理设施设备及其运行维护实施监督管理，组织实施住宅二次供水设施改造移交工作；
（十一）卫生健康部门负责物业服务区域内的公共卫生工作；
（十二）应急管理部门负责物业服务区域内应急处置等工作；
（十三）市场监督管理部门负责对物业服务区域内特种设备安全运营进行监督管理，对物业服务收费中的违法违规行为进行查处；
（十四）通信主管部门负责指导协调通信运营商对物业服务区域内通讯设施设备的维护、维修、完善工作；
（十五）公安派出所负责对住宅区的消防安全工作进行日常消防监督检查，消防救援机构依法开展消防监督检查。
法律、法规和本条例对政府各有关部门应当承担的物业服务监督管理职责有规定的，依照其规定；没有规定的，由市、县（市、区）人民政府确定。
分项义务 · 「市、县（市、区）主管部门或者机构履行下列监督管理职责：」
-/
def check_c8b7975faa86_62 := review .obligation 15
theorem rule_c8b7975faa86_62 (xs : List Item) :
    check_c8b7975faa86_62 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_c8b7975faa86_62 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_c8b7975faa86_62 (List.replicate 15 .yes) = .clear := by decide
example : check_c8b7975faa86_62 (List.replicate 15 .unknown) = .pending := by decide
example : check_c8b7975faa86_62 (List.replicate 14 .no) = .wrongCount := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十三条　街道办事处、乡镇人民政府履行下列监督管理职责：
（一）贯彻落实物业管理方面的法律、法规，促进辖区内物业管理活动规范、有序开展；
（二）协助县（市、区）物业主管部门依照规定划定、调整物业服务区域；
（三）指导、监督业主大会会议、业主委员会换届选举工作，监督业主大会、业主委员会依法履行职责；
（四）组织成立物业管理委员会，并监督其依法履行职责；
（五）监督物业的查验、移交，指导、监督物业服务人开展物业服务，做好物业服务人的服务质量评价工作；
（六）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府履行下列监督管理职责：」
-/
def check_c8b7975faa86_63 := review .obligation 6
theorem rule_c8b7975faa86_63 (xs : List Item) :
    check_c8b7975faa86_63 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8b7975faa86_63 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8b7975faa86_63 (List.replicate 6 .yes) = .clear := by decide
example : check_c8b7975faa86_63 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8b7975faa86_63 (List.replicate 5 .no) = .wrongCount := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十四条　电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：
（一）乘用明示处于停用状态的电梯；
（二）超过电梯额定载重量使用电梯；
（三）倚靠电梯门或者扶梯扶手，在电梯轿厢内打闹、蹦跳、吸烟以及在运行的自动扶梯、自动人行道上攀爬、逆行，或在出入口滞留；
（四）强行开启或者阻挡关闭电梯门；
（五）拆除、损坏电梯的零部件、紧急报警装置、附属设施、安全注意事项或者电梯安全相关的标志、标识；
（六）未采取安全防护、防洒漏措施运送装修材料以及家具、电器等易造成电梯损坏的物品；
（七）在电梯轿厢内遗撒垃圾、便溺、焚烧物品；
（八）携带犬只乘坐乘客电梯时不遵守养犬管理规定；
（九）非紧急状态下使用紧急停止装置；
（十）其他影响电梯安全使用的行为。
监护人应当履行对被监护人安全、文明使用电梯的监护义务。
发现乘用人违反本条第一款规定行为的，其他乘用人有权进行劝阻，电梯使用单位有权予以制止。
分项禁止 · 「电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：」
-/
def check_a42c22527636_14 := review .prohibition 10
theorem rule_a42c22527636_14 (xs : List Item) :
    check_a42c22527636_14 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a42c22527636_14 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a42c22527636_14 (List.replicate 10 .no) = .clear := by decide
example : check_a42c22527636_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_a42c22527636_14 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十六条　电梯维护保养单位应当履行下列义务：
（一）设立24小时维护保养值班电话并保持畅通；
（二）接到电梯困人故障或者事故报告后，维护保养人员应当按规定及时赶到现场实施救援；
（三）真实、完整记录每台电梯的维护保养和故障处置情况，维护保养记录保存期限不少于四年；
（四）更换的电梯零部件应当具有产品质量合格证明，安全保护装置还应当具有型式试验证书；
（五）不得设置技术障碍影响电梯正常运行；
（六）对维护保养人员进行安全教育和技能培训，安全教育和技能培训记录保存期限不少于四年；
（七）法律法规、安全技术规范及相关标准规定的其他义务。
分项义务 · 「电梯维护保养单位应当履行下列义务：」
-/
def check_a42c22527636_16 := review .obligation 7
theorem rule_a42c22527636_16 (xs : List Item) :
    check_a42c22527636_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a42c22527636_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a42c22527636_16 (List.replicate 7 .yes) = .clear := by decide
example : check_a42c22527636_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_a42c22527636_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文
第二条　本市行政区域内节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水及其监督管理活动，适用本条例。」
-/
def domain_3cd031aac6db_2 : Domain := ⟨"山东省", "济宁市", "节约用水及其监督管理活动", false⟩
def check_3cd031aac6db_2 := route domain_3cd031aac6db_2
theorem rule_3cd031aac6db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3cd031aac6db_2 p c fact other = .included ↔ territory domain_3cd031aac6db_2 p c ∧
    fact domain_3cd031aac6db_2.subject = .yes ∧ (domain_3cd031aac6db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3cd031aac6db_2 p c fact other
example : check_3cd031aac6db_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_3cd031aac6db_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3cd031aac6db_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文
第二条　本条例适用于本市行政区域内鱼台大米的生产经营、保护、管理以及相关活动。
本条例所称鱼台大米，是指在鱼台大米地理标志产品保护范围内，使用经过审定的、适宜鱼台县种植的优质水稻品种，以特定的栽培技术生产的稻谷为原料，经特定工艺加工而成，并符合鱼台大米标准的大米。
地域和事项 · 「本条例适用于本市行政区域内鱼台大米的生产经营、保护、管理以及相关活动。」
-/
def domain_5592ea641fa4_2 : Domain := ⟨"山东省", "济宁市", "鱼台大米的生产经营、保护、管理以及相关活动", false⟩
def check_5592ea641fa4_2 := route domain_5592ea641fa4_2
theorem rule_5592ea641fa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5592ea641fa4_2 p c fact other = .included ↔ territory domain_5592ea641fa4_2 p c ∧
    fact domain_5592ea641fa4_2.subject = .yes ∧ (domain_5592ea641fa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5592ea641fa4_2 p c fact other
example : check_5592ea641fa4_2 "山东省" "济宁市" (fun _ => .yes) .no = .included := by decide
example : check_5592ea641fa4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5592ea641fa4_2 "山东省" "济宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
