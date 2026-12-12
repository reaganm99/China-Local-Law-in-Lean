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

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第十四条　铜仁古城保护对象实行保护责任单位制度，保护责任单位由古城保护机构根据相关规定和保护需要确定。保护责任单位履行下列职责：
（一）制定保护方案，并组织实施；
（二）配合古城保护机构收集、研究保护对象的有关历史资料、文献和实物，并接受其监督；
（三）法律、法规规定的其他职责。
分项义务 · 「保护责任单位履行下列职责：」
-/
def check_4e55d11009e5_14 := review .obligation 3
theorem rule_4e55d11009e5_14 (xs : List Item) :
    check_4e55d11009e5_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4e55d11009e5_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4e55d11009e5_14 (List.replicate 3 .yes) = .clear := by decide
example : check_4e55d11009e5_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_4e55d11009e5_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第十三条　任何单位和个人在中心城区燃放烟花爆竹应当遵守下列规定：
（一）不得在划定地点和范围外燃放升空类、礼花类、组合烟花类烟花爆竹；
（二）不得向行人、车辆、建（构）筑物、窨井投射或者抛掷烟花爆竹；
（三）不得在建筑物的屋顶、阳台、窗口、公共楼道等场所燃放或者抛掷烟花爆竹；
（四）未取得相应资质不得燃放专业燃放类烟花爆竹；
（五）不得以其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「任何单位和个人在中心城区燃放烟花爆竹应当遵守下列规定：」
-/
def check_f8ee2873cc6e_13 := review .obligation 5
theorem rule_f8ee2873cc6e_13 (xs : List Item) :
    check_f8ee2873cc6e_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8ee2873cc6e_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8ee2873cc6e_13 (List.replicate 5 .yes) = .clear := by decide
example : check_f8ee2873cc6e_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8ee2873cc6e_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文
第六条　乡镇人民政府、街道办事处负责传统村落保护发展的具体工作，履行下列职责：
（一）参与编制传统村落保护发展规划并组织实施；
（二）加强对传统村落内新建、改建、扩建建（构）筑物的管理，以及建筑风貌管控；
（三）指导村（居）民委员会做好传统村落保护发展工作；
（四）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处负责传统村落保护发展的具体工作，履行下列职责：」
-/
def check_04718a3f0212_6 := review .obligation 4
theorem rule_04718a3f0212_6 (xs : List Item) :
    check_04718a3f0212_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_04718a3f0212_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_04718a3f0212_6 (List.replicate 4 .yes) = .clear := by decide
example : check_04718a3f0212_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_04718a3f0212_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第四条　市住房和城乡建设主管部门负责物业管理活动的指导和监督管理工作，制定相关规定，公布物业服务清单、服务内容和标准；建立全市统一的物业管理信息系统；指导、监督物业服务行业协会工作。
县级住房和城乡建设主管部门负责物业管理活动的监督管理工作，履行下列职责：
（一）监督管理前期物业服务招标投标、物业承接查验、维修资金交存和使用；
（二）负责物业服务合同、物业承接查验资料备案审查工作；
（三）征集、核查和监管物业服务企业信用信息；
（四）负责物业服务质量评价；
（五）指导街道办事处、乡镇人民政府开展物业管理相关工作；
（六）受理物业服务投诉、举报；
（七）法律、法规规定的其他职责。
分项义务 · 「县级住房和城乡建设主管部门负责物业管理活动的监督管理工作，履行下列职责：」
-/
def check_adebd5adb14a_4 := review .obligation 7
theorem rule_adebd5adb14a_4 (xs : List Item) :
    check_adebd5adb14a_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_adebd5adb14a_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_adebd5adb14a_4 (List.replicate 7 .yes) = .clear := by decide
example : check_adebd5adb14a_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_adebd5adb14a_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第六条　街道办事处、乡镇人民政府应当将物业管理纳入社区（村）综合治理，明确专门人员负责物业管理工作，履行下列职责：
（一）建立社区（村）党组织领导下居（村）民委员会、业主委员会、物业服务人等共同参与的协调运行机制，推动具备条件的小区、物业服务企业成立党组织；
（二）指导和协助业主大会设立、业主委员会选举、物业管理委员会成立；
（三）指导和监督业主大会、业主委员会、物业管理委员会依法履行职责；
（四）指导和监督物业服务人依法履行合同、物业承接查验和退出交接等义务；
（五）建立物业纠纷多元化解机制，调解物业纠纷和处理相关投诉、举报；
（六）法律、法规规定的其他职责。
居（村）民委员会在街道办事处、乡镇人民政府指导下，配合做好物业管理相关工作。
分项义务 · 「街道办事处、乡镇人民政府应当将物业管理纳入社区（村）综合治理，明确专门人员负责物业管理工作，履行下列职责：」
-/
def check_adebd5adb14a_6 := review .obligation 6
theorem rule_adebd5adb14a_6 (xs : List Item) :
    check_adebd5adb14a_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_adebd5adb14a_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_adebd5adb14a_6 (List.replicate 6 .yes) = .clear := by decide
example : check_adebd5adb14a_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_adebd5adb14a_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第十六条　业主委员会成员不得有下列行为：
（一）弄虚作假，篡改、毁弃、拒绝或者拖延提供物业管理有关文件、资料；
（二）擅自使用业主委员会印章；
（三）未经业主大会或者业主代表会议授权，以业主委员会名义与物业服务人签订、修改或者解除物业服务合同；
（四）法律、法规以及管理规约规定的其他行为。
业主委员会成员有前款规定行为之一的，由业主委员会决定暂停履行职责并予以公示，提请业主大会或者业主代表会议终止其成员资格；业主委员会未提请的，由街道办事处、乡镇人民政府建议业主委员会提请业主大会或者业主代表会议终止其成员资格。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_adebd5adb14a_16 := review .prohibition 4
theorem rule_adebd5adb14a_16 (xs : List Item) :
    check_adebd5adb14a_16 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_adebd5adb14a_16 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_adebd5adb14a_16 (List.replicate 4 .no) = .clear := by decide
example : check_adebd5adb14a_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_adebd5adb14a_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第三十二条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋承重结构和主体结构；
（二）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（三）违法搭建建（构）筑物；
（四）从建筑物中向外抛掷物品；
（五）损坏或者擅自改建、移装公共设施设备；
（六）设置隔离桩、地锁、石墩、栅栏等障碍物堵塞消防通道；
（七）擅自改变防火分隔，影响消防安全和人员疏散；
（八）违规堆放易燃、易爆、剧毒、放射性物质；
（九）在建筑物内的公共通道、楼梯间、安全出口停放电动车辆或者为电动车辆充电；
（十）携犬出户未束犬链，在公共区域未及时清除犬只排泄物；
（十一）侵占绿地、损坏绿化设施；
（十二）法律、法规和管理规约规定的其他行为。
发生前款规定行为的，利害关系人有权投诉、举报，物业服务人、业主委员会或者物业管理委员会应当及时劝阻；劝阻无效的，应当向街道办事处、乡镇人民政府或者有关执法部门报告。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_adebd5adb14a_32 := review .prohibition 12
theorem rule_adebd5adb14a_32 (xs : List Item) :
    check_adebd5adb14a_32 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_adebd5adb14a_32 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_adebd5adb14a_32 (List.replicate 12 .no) = .clear := by decide
example : check_adebd5adb14a_32 (List.replicate 12 .unknown) = .pending := by decide
example : check_adebd5adb14a_32 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二条　本市行政区域内从事农村饮用水水源地保护、运行管理、供水用水等相关活动，适用本条例。
本条例所称农村饮用水，是指集镇供水管网覆盖范围之外，利用农村集中式供水工程为农村居民提供的生活饮用水。
地域和事项 · 「本市行政区域内从事农村饮用水水源地保护、运行管理、供水用水等相关活动，适用本条例。」
-/
def domain_d65ba0f938fb_2 : Domain := ⟨"贵州省", "铜仁市", "从事农村饮用水水源地保护、运行管理、供水用水等相关活动", false⟩
def check_d65ba0f938fb_2 := route domain_d65ba0f938fb_2
theorem rule_d65ba0f938fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d65ba0f938fb_2 p c fact other = .included ↔ territory domain_d65ba0f938fb_2 p c ∧
    fact domain_d65ba0f938fb_2.subject = .yes ∧ (domain_d65ba0f938fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d65ba0f938fb_2 p c fact other
example : check_d65ba0f938fb_2 "贵州省" "铜仁市" (fun _ => .yes) .no = .included := by decide
example : check_d65ba0f938fb_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d65ba0f938fb_2 "贵州省" "铜仁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第十八条　农村饮用水实行村民自主管理的，管理主体应当履行下列职责：
（一）定期对净化、消毒、供水等设施进行检查和维护，并保障其正常运行；
（二）定期清洗蓄水池、沉淀池，并保持其周围环境清洁；
（三）按照商定的水价计量收费；
（四）按照要求取样送检；
（五）组织管水人员参加业务培训；
（六）自觉接受有关部门和用水户监督。
分项义务 · 「农村饮用水实行村民自主管理的，管理主体应当履行下列职责：」
-/
def check_d65ba0f938fb_18 := review .obligation 6
theorem rule_d65ba0f938fb_18 (xs : List Item) :
    check_d65ba0f938fb_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d65ba0f938fb_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d65ba0f938fb_18 (List.replicate 6 .yes) = .clear := by decide
example : check_d65ba0f938fb_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_d65ba0f938fb_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第十九条　农村饮用水实行公司化经营管理的，管理主体除履行本条例第十八条规定以外，还应当履行下列职责：
（一）保证供水水质符合国家生活饮用水卫生标准；
（二）按照核定的水价计量收费；
（三）开展水质自检，并将检测情况报送相关单位；
（四）建立规范的运营管理制度；
（五）制定应急预案。
分项义务 · 「农村饮用水实行公司化经营管理的，管理主体除履行本条例第十八条规定以外，还应当履行下列职责：」
-/
def check_d65ba0f938fb_19 := review .obligation 5
theorem rule_d65ba0f938fb_19 (xs : List Item) :
    check_d65ba0f938fb_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d65ba0f938fb_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d65ba0f938fb_19 (List.replicate 5 .yes) = .clear := by decide
example : check_d65ba0f938fb_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_d65ba0f938fb_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十条　用水户应当遵守下列规定：
（一）按时缴纳水费；
（二）不得破坏供水设施；
（三）不得盗取饮用水；
（四）变更或者终止用水的，及时办理相关手续。
分项义务 · 「用水户应当遵守下列规定：」
-/
def check_d65ba0f938fb_20 := review .obligation 4
theorem rule_d65ba0f938fb_20 (xs : List Item) :
    check_d65ba0f938fb_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d65ba0f938fb_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d65ba0f938fb_20 (List.replicate 4 .yes) = .clear := by decide
example : check_d65ba0f938fb_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_d65ba0f938fb_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_3a95945bff37_2 : Domain := ⟨"贵州省", "铜仁市", "文明行为促进及其相关工作", false⟩
def check_3a95945bff37_2 := route domain_3a95945bff37_2
theorem rule_3a95945bff37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a95945bff37_2 p c fact other = .included ↔ territory domain_3a95945bff37_2 p c ∧
    fact domain_3a95945bff37_2.subject = .yes ∧ (domain_3a95945bff37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a95945bff37_2 p c fact other
example : check_3a95945bff37_2 "贵州省" "铜仁市" (fun _ => .yes) .no = .included := by decide
example : check_3a95945bff37_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a95945bff37_2 "贵州省" "铜仁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文
第五条　市、县级精神文明建设工作机构负责本行政区域内文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作规划、计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）监督、检查、通报文明行为促进工作落实情况；
（四）组织开展文明行为先进典型选树、宣传等活动；
（五）法律、法规和上级有关部门规定的其他职责。
分项义务 · 「市、县级精神文明建设工作机构负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_3a95945bff37_5 := review .obligation 5
theorem rule_3a95945bff37_5 (xs : List Item) :
    check_3a95945bff37_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3a95945bff37_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3a95945bff37_5 (List.replicate 5 .yes) = .clear := by decide
example : check_3a95945bff37_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_3a95945bff37_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第六条　梵净山世界自然遗产保护管理局、梵净山国家级自然保护区管理局（以下统称梵净山管理机构），具体负责梵净山保护、利用的统一管理工作，履行下列职责：
（一）宣传贯彻执行有关法律、法规和本条例；
（二）制定生态环境、自然资源、历史遗迹、人文景观等方面的保护管理制度；
（三）保护梵净山自然生态系统、地质遗迹等，组织开展与自然遗产保护有关的科研、科普、教育等活动；
（四）负责公共基础设施和有关建设事项的监督管理工作；
（五）会同县、乡级人民政府和相关主管部门建立梵净山管理执法协作机制、社区共管共建机制；
（六）法律、法规规定的其他职责。
梵净山管理机构根据保护管理需要设立的分支机构，负责所在区域的保护管理工作。
分项义务 · 「梵净山世界自然遗产保护管理局、梵净山国家级自然保护区管理局（以下统称梵净山管理机构），具体负责梵净山保护、利用的统一管理工作，履行下列职责：」
-/
def check_8ecb6571db9f_6 := review .obligation 6
theorem rule_8ecb6571db9f_6 (xs : List Item) :
    check_8ecb6571db9f_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8ecb6571db9f_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8ecb6571db9f_6 (List.replicate 6 .yes) = .clear := by decide
example : check_8ecb6571db9f_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_8ecb6571db9f_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文
第十五条　非物质文化遗产代表性项目保护单位应当履行下列职责：
（一）制定保护与传承方案，并组织实施；
（二）收集实物、整理资料、建立档案；
（三）开展项目的研究、宣传、展示等活动；
（四）定期向县级人民政府文化主管部门报告项目保护情况，并接受其监督。
鼓励非物质文化遗产相关行业组织申请成为代表性项目保护单位。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列职责：」
-/
def check_98f66b22d8a6_15 := review .obligation 4
theorem rule_98f66b22d8a6_15 (xs : List Item) :
    check_98f66b22d8a6_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_98f66b22d8a6_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_98f66b22d8a6_15 (List.replicate 4 .yes) = .clear := by decide
example : check_98f66b22d8a6_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_98f66b22d8a6_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文
第十八条　代表性传承人应当履行下列义务：
（一）收徒授艺，培养后继人才；
（二）保存相关实物和资料；
（三）参加公益性宣传、展示、展演等活动；
（四）配合有关部门进行非物质文化遗产调查；
（五）定期向县级人民政府文化主管部门报告代表性项目保护和传承情况，并接受其监督。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_98f66b22d8a6_18 := review .obligation 5
theorem rule_98f66b22d8a6_18 (xs : List Item) :
    check_98f66b22d8a6_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_98f66b22d8a6_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_98f66b22d8a6_18 (List.replicate 5 .yes) = .clear := by decide
example : check_98f66b22d8a6_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_98f66b22d8a6_18 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
