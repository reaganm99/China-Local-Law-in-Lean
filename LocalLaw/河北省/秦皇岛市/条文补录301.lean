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

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第二条　本市行政区域内停车场的规划、建设、经营、使用以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内停车场的规划、建设、经营、使用以及相关管理活动，适用本条例。」
-/
def domain_3a606ca755fe_2 : Domain := ⟨"河北省", "秦皇岛市", "停车场的规划、建设、经营、使用以及相关管理活动", false⟩
def check_3a606ca755fe_2 := route domain_3a606ca755fe_2
theorem rule_3a606ca755fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a606ca755fe_2 p c fact other = .included ↔ territory domain_3a606ca755fe_2 p c ∧
    fact domain_3a606ca755fe_2.subject = .yes ∧ (domain_3a606ca755fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a606ca755fe_2 p c fact other
example : check_3a606ca755fe_2 "河北省" "秦皇岛市" (fun _ => .yes) .no = .included := by decide
example : check_3a606ca755fe_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a606ca755fe_2 "河北省" "秦皇岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第二十七条　机动车驾驶人在停车场停车时应当履行下列义务：
（一）遵守停车场管理制度；
（二）服从工作人员的指挥，在划定的车位内按照标示停放车辆；
（三）按照价格主管部门核定的标准缴纳停车费；
（四）法律、法规规定应当履行的其他义务。
分项义务 · 「机动车驾驶人在停车场停车时应当履行下列义务：」
-/
def check_3a606ca755fe_27 := review .obligation 4
theorem rule_3a606ca755fe_27 (xs : List Item) :
    check_3a606ca755fe_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3a606ca755fe_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3a606ca755fe_27 (List.replicate 4 .yes) = .clear := by decide
example : check_3a606ca755fe_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_3a606ca755fe_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第十九条　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提供地方性法规草案文本及其说明、条文制定依据和必要的参阅资料。
地方性法规草案的说明应当包括下列事项：
（一）制定该地方性法规的必要性、可行性和主要内容；
（二）起草过程中通过召开座谈会等形式征求意见情况；
（三）起草过程中对重大分歧意见的协调处理情况。
拟设定行政许可、行政强制措施、行政处罚的，还应当包括设定的必要性、可能产生的影响以及论证、听证等情况。
修改地方性法规的，还应当提交修改前后的对照文本。
分项义务 · 「地方性法规草案的说明应当包括下列事项：」
-/
def check_cc8a510eee99_19 := review .obligation 3
theorem rule_cc8a510eee99_19 (xs : List Item) :
    check_cc8a510eee99_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cc8a510eee99_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cc8a510eee99_19 (List.replicate 3 .yes) = .clear := by decide
example : check_cc8a510eee99_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_cc8a510eee99_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第二条　本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护和保护，向城镇排水设施排水，城镇污水处理和内涝防治，适用本条例。
地域和事项 · 「本市行政区域内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护和保护，向城镇排水设施排水，城镇污水处理和内涝防治，适用本条例。」
-/
def domain_fad214dbd945_2 : Domain := ⟨"河北省", "秦皇岛市", "城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护和保护，向城镇排水设施排水，城镇污水处理和内涝防治", false⟩
def check_fad214dbd945_2 := route domain_fad214dbd945_2
theorem rule_fad214dbd945_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fad214dbd945_2 p c fact other = .included ↔ territory domain_fad214dbd945_2 p c ∧
    fact domain_fad214dbd945_2.subject = .yes ∧ (domain_fad214dbd945_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fad214dbd945_2 p c fact other
example : check_fad214dbd945_2 "河北省" "秦皇岛市" (fun _ => .yes) .no = .included := by decide
example : check_fad214dbd945_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fad214dbd945_2 "河北省" "秦皇岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第三十二条　再生水水质应当符合再生水利用相关水质标准。再生水利用设施应当设置明显标志，取水口应当采取防护措施并标示“非饮用水”，再生水管网预留接口应当设置严禁与供水管网连接的安全标志。
任何单位和个人不得从事下列行为：
（一）将再生水与供水管网连接；
（二）擅自改动、操作公共再生水利用设施；
（三）擅自改变再生水用水性质和用途，或者擅自向其他单位和个人转供再生水；
（四）未经再生水运营单位同意，在公共再生水管网上直接取水，或者绕过计量装置直接取水。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_fad214dbd945_32 := review .prohibition 4
theorem rule_fad214dbd945_32 (xs : List Item) :
    check_fad214dbd945_32 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_fad214dbd945_32 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_fad214dbd945_32 (List.replicate 4 .no) = .clear := by decide
example : check_fad214dbd945_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_fad214dbd945_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第三十六条　公共排水与污水处理设施维护运营单位应当履行下列义务：
（一）按照有关标准和规范制定维修计划，对城镇排水与污水处理设施进行日常检查、维修和养护，并建立周期性普查制度，及时消除运行隐患，保证设施完好且正常运行，保证外排水质达标；
（二）不得擅自停止设施运行或者减少进水量；
（三）每年汛期前后进行全面检修，确保设施安全运行；
（四）定期清疏，保持排水管道畅通；
（五）排水设施发生管道堵塞、污水外溢、泵站故障、管道断裂的，应当及时采取应急措施消除危害，并尽快恢复设施正常运行；
（六）对本单位城镇排水与污水处理运行操作人员进行专业技能和安全生产教育培训；
（七）依法应当履行的其他义务。
分项义务 · 「公共排水与污水处理设施维护运营单位应当履行下列义务：」
-/
def check_fad214dbd945_36 := review .obligation 7
theorem rule_fad214dbd945_36 (xs : List Item) :
    check_fad214dbd945_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fad214dbd945_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fad214dbd945_36 (List.replicate 7 .yes) = .clear := by decide
example : check_fad214dbd945_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_fad214dbd945_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
本条例所称文明行为，是指遵守宪法、法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，彰显时代精神，传承优秀传统文化，引领社会风尚，维护公序良俗，推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_c340d8a07de7_2 : Domain := ⟨"河北省", "秦皇岛市", "的文明行为促进及其相关工作", false⟩
def check_c340d8a07de7_2 := route domain_c340d8a07de7_2
theorem rule_c340d8a07de7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c340d8a07de7_2 p c fact other = .included ↔ territory domain_c340d8a07de7_2 p c ∧
    fact domain_c340d8a07de7_2.subject = .yes ∧ (domain_c340d8a07de7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c340d8a07de7_2 p c fact other
example : check_c340d8a07de7_2 "河北省" "秦皇岛市" (fun _ => .yes) .no = .included := by decide
example : check_c340d8a07de7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c340d8a07de7_2 "河北省" "秦皇岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第四条　市、县（区）精神文明建设委员会统筹推进本行政区域内的文明行为促进工作。市、县（区）精神文明建设委员会办公室负责本行政区域内文明行为促进工作的具体实施，履行下列工作职责：
（一）制定并组织实施文明行为促进工作规划、计划，指导协调相关部门、单位开展文明行为促进工作；
（二）组织开展社会主义核心价值观、文明行为规范等宣传和工作经验交流活动；
（三）建立健全文明行为促进工作目标责任制和考核评价制度，组织实施文明行为促进工作考核评价，监督检查文明行为促进工作落实情况；
（四）推进不文明行为重点治理；
（五）建立健全文明行为评估体系，定期组织开展文明指数测评；
（六）办理涉及文明行为促进工作的意见和建议；
（七）其他文明行为促进工作职责。
分项义务 · 「市、县（区）精神文明建设委员会办公室负责本行政区域内文明行为促进工作的具体实施，履行下列工作职责：」
-/
def check_c340d8a07de7_4 := review .obligation 7
theorem rule_c340d8a07de7_4 (xs : List Item) :
    check_c340d8a07de7_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c340d8a07de7_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c340d8a07de7_4 (List.replicate 7 .yes) = .clear := by decide
example : check_c340d8a07de7_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_c340d8a07de7_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五条　市、县（区）旅游主管部门应当履行下列职责：
（一）指导、促进旅游市场有序发展，统筹协调旅游市场综合监督管理工作，组织落实旅游市场监督管理相关政策措施和行业标准；
（二）推进旅游市场诚信体系建设，组织旅游市场服务培训和质量评估，受理、转办旅游服务投诉案件，提高旅游服务质量；
（三）依法查处旅游市场违法行为；
（四）法律、法规规定的其他职责。
景区主管部门以及市和县（区）公安、市场监管、交通运输、发展改革、行政审批、海洋渔业、城管执法等有关部门应当按照各自职责，做好旅游市场监督管理工作。
分项义务 · 「市、县（区）旅游主管部门应当履行下列职责：」
-/
def check_c815a808ddc9_5 := review .obligation 4
theorem rule_c815a808ddc9_5 (xs : List Item) :
    check_c815a808ddc9_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c815a808ddc9_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c815a808ddc9_5 (List.replicate 4 .yes) = .clear := by decide
example : check_c815a808ddc9_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_c815a808ddc9_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第二条　本条例适用于本市行政区域内海水浴场的设立、管理和使用。
本条例所称海水浴场，是指依托海岸带适宜的海域、沙滩等自然条件设立的，向公众开放，以游泳功能为主的公共休闲场所。
地域和事项 · 「本条例适用于本市行政区域内海水浴场的设立、管理和使用。」
-/
def domain_89e5066661fc_2 : Domain := ⟨"河北省", "秦皇岛市", "海水浴场的设立、管理和使用", false⟩
def check_89e5066661fc_2 := route domain_89e5066661fc_2
theorem rule_89e5066661fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89e5066661fc_2 p c fact other = .included ↔ territory domain_89e5066661fc_2 p c ∧
    fact domain_89e5066661fc_2.subject = .yes ∧ (domain_89e5066661fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89e5066661fc_2 p c fact other
example : check_89e5066661fc_2 "河北省" "秦皇岛市" (fun _ => .yes) .no = .included := by decide
example : check_89e5066661fc_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89e5066661fc_2 "河北省" "秦皇岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第二十八条　在海水浴场内，游客应当服从海水浴场经营管理单位的统一管理，在指定的区域内活动，自觉遵守海水浴场安全管理规定和公序良俗。任何组织和个人不得有下列行为：
（一）破坏、损坏或者非法占用海水浴场附属设施设备；
（二）擅自取土、采石、挖砂；
（三）从事养殖、捕捞、垂钓活动；
（四）驾驶、停靠非海水浴场内使用的机动车；
（五）违反低空慢速小型飞行器管控规定；
（六）随意张贴、发放广告；
（七）携带炊具烹饪、烧烤食物；
（八）焚烧垃圾，燃点篝火或者其他物品；
（九）随地便溺，乱扔果皮、烟蒂、包装物以及其他废弃物；
（十）在划定的帐篷区外搭建帐篷或者私自搭建帐篷过夜；
（十一）超出指定的区域游泳或者潜水；
（十二）使用不符合安全标准的游泳装备；
（十三）使用自带的水上、水下航行装置；
（十四）携带宠物进入海水浴场；
（十五）其他影响海水浴场秩序、游客安全和生态环境的行为。
分项禁止 · 「任何组织和个人不得有下列行为：」
-/
def check_89e5066661fc_28 := review .prohibition 15
theorem rule_89e5066661fc_28 (xs : List Item) :
    check_89e5066661fc_28 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_89e5066661fc_28 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_89e5066661fc_28 (List.replicate 15 .no) = .clear := by decide
example : check_89e5066661fc_28 (List.replicate 15 .unknown) = .pending := by decide
example : check_89e5066661fc_28 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
本条例所称爱国卫生工作是指由政府组织、全民参与的，旨在改善城乡环境卫生，倡导健康文明生活方式，预防控制危害健康因素，提高城乡居民文明卫生素质的社会性、群众性卫生活动。包括深入开展环境卫生治理和卫生创建、推动健康城市和健康村镇建设、切实保障饮用水安全、加强城乡厕所的建设与管理、科学预防控制病媒生物、落实吸烟控制措施和加强爱国卫生宣传、健康教育、健康促进等工作。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_56ab34e53f30_2 : Domain := ⟨"河北省", "秦皇岛市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_56ab34e53f30_2 := route domain_56ab34e53f30_2
theorem rule_56ab34e53f30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56ab34e53f30_2 p c fact other = .included ↔ territory domain_56ab34e53f30_2 p c ∧
    fact domain_56ab34e53f30_2.subject = .yes ∧ (domain_56ab34e53f30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56ab34e53f30_2 p c fact other
example : check_56ab34e53f30_2 "河北省" "秦皇岛市" (fun _ => .yes) .no = .included := by decide
example : check_56ab34e53f30_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56ab34e53f30_2 "河北省" "秦皇岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第十六条　城市建成区环境卫生应当符合下列要求：
（一）城市主次干道和街巷路面平整，无乱设摊点现象；
（二）环境干净整洁，环境卫生设施齐全、规范，厕所符合卫生要求，生活垃圾日产日清、分类收集处理；
（三）道路两侧和其他公共场所、住宅小区内无乱停乱放、乱排乱倒、乱贴乱画、乱扯乱挂、乱搭乱建等现象；
（四）城市河道、湖泊等水面清洁，岸坡整洁，无垃圾杂物；
（五）建筑工地符合国家卫生标准和环保标准，待建工地管理到位，围挡规范；
（六）国家、省规定的其他城市环境卫生要求。
分项义务 · 「城市建成区环境卫生应当符合下列要求：」
-/
def check_56ab34e53f30_16 := review .obligation 6
theorem rule_56ab34e53f30_16 (xs : List Item) :
    check_56ab34e53f30_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56ab34e53f30_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56ab34e53f30_16 (List.replicate 6 .yes) = .clear := by decide
example : check_56ab34e53f30_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_56ab34e53f30_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第十八条　旅游景区、特色旅游小镇卫生管理应当符合下列要求：
（一）环境整洁，无污水、污物，无乱建、乱堆、乱放现象，建筑物以及各种设施设备无剥落、无污垢，空气清新无异味；
（二）公共厕所布局合理，数量能满足需要，标识醒目美观，有专人管理，具备水冲、盥洗、通风设备，内部清洁卫生；
（三）垃圾箱布局合理，标识明显，造型与环境相协调，分类设置，垃圾清扫及时，日产日清；
（四）食品卫生符合国家规定，餐饮服务配备消毒设施，不使用对环境造成污染的一次性餐具；
（五）国家、省规定的其他旅游景区卫生要求。
分项义务 · 「旅游景区、特色旅游小镇卫生管理应当符合下列要求：」
-/
def check_56ab34e53f30_18 := review .obligation 5
theorem rule_56ab34e53f30_18 (xs : List Item) :
    check_56ab34e53f30_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_56ab34e53f30_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_56ab34e53f30_18 (List.replicate 5 .yes) = .clear := by decide
example : check_56ab34e53f30_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_56ab34e53f30_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第五十六条　物业使用中禁止下列行为：
（一）擅自变动房屋建筑主体和承重结构；
（二）违法搭建建筑物、构筑物，擅自改变住宅外立面、在非承重外墙上开门窗；
（三）未经有利害关系的业主一致同意或者违反法律、法规，擅自将住宅、车库改变为经营性用房，从事快递点、超市、网吧、饭店等各类经营活动；
（四）侵占或者损坏物业共用部位、共用设施设备，擅自移动共用设施设备或者擅自改变共用设施设备用途；
（五）擅自拆改供暖、燃气等管道和设施；
（六）侵占或者破坏绿地、活动场所等共有区域，损毁树木、健身设施等共有财产；
（七）以停放车辆等方式阻塞主要道路或者出入口，扰乱物业管理区域公共秩序；
（八）损坏或者擅自停用公共消防设施和器材，妨碍消防通道、安全出口畅通；
（九）违规养犬；
（十）法律、法规、规章以及管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业应当及时进行劝阻、制止，并向有关部门和业主委员会报告。业主大会或者业主委员会有权要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失。
分项禁止 · 「物业使用中禁止下列行为：」
-/
def check_a896823fe225_56 := review .prohibition 10
theorem rule_a896823fe225_56 (xs : List Item) :
    check_a896823fe225_56 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a896823fe225_56 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a896823fe225_56 (List.replicate 10 .no) = .clear := by decide
example : check_a896823fe225_56 (List.replicate 10 .unknown) = .pending := by decide
example : check_a896823fe225_56 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十五条　市住建主管部门履行下列职责：
（一）研究制定物业管理相关政策和物业服务行业规范；
（二）指导和监督县（区）住建主管部门物业管理工作，对物业服务企业及其项目负责人行为进行监督管理；
（三）参与市政府对各县（区）物业管理工作的目标责任考核；
（四）负责物业管理项目考核、物业服务企业信用信息评价和物业服务等级评定；
（五）负责对住宅专项维修资金进行管理和监督；
（六）负责对物业管理招标投标活动进行监督管理；
（七）负责调处重大物业管理矛盾纠纷；
（八）负责及时处理居民有关保修期内房屋工程质量方面的投诉，督促建设单位履行保修义务，查处损坏和擅自改变房屋承重结构、主体结构等违法行为；
（九）依法承担的其他职责。
分项义务 · 「市住建主管部门履行下列职责：」
-/
def check_a896823fe225_65 := review .obligation 9
theorem rule_a896823fe225_65 (xs : List Item) :
    check_a896823fe225_65 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a896823fe225_65 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a896823fe225_65 (List.replicate 9 .yes) = .clear := by decide
example : check_a896823fe225_65 (List.replicate 9 .unknown) = .pending := by decide
example : check_a896823fe225_65 (List.replicate 8 .no) = .wrongCount := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十六条　县（区）住建主管部门履行下列职责：
（一）负责对物业管理委员会的日常工作进行业务指导，对物业服务企业进行日常指导和监督，指导辖区内街道办事处、乡（镇）人民政府履行物业管理监管职责；
（二）负责物业管理区域划分和物业承接查验备案；
（三）负责物业服务合同备案和物业服务招标投标监督及备案；
（四）开展物业服务企业及其项目负责人的信用信息征集、核查和监管；
（五）负责新建住宅小区物业服务用房验收审批；
（六）负责本县的住宅专项维修资金的使用管理；
（七）负责调处物业管理矛盾纠纷；
（八）负责及时处理居民有关保修期内房屋工程质量方面的投诉，督促建设单位履行保修义务，查处损坏和擅自改变房屋承重结构、主体结构等违法行为；
（九）依法承担的其他职责。
分项义务 · 「县（区）住建主管部门履行下列职责：」
-/
def check_a896823fe225_66 := review .obligation 9
theorem rule_a896823fe225_66 (xs : List Item) :
    check_a896823fe225_66 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a896823fe225_66 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a896823fe225_66 (List.replicate 9 .yes) = .clear := by decide
example : check_a896823fe225_66 (List.replicate 9 .unknown) = .pending := by decide
example : check_a896823fe225_66 (List.replicate 8 .no) = .wrongCount := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十七条　街道办事处、乡（镇）人民政府履行下列职责：
（一）指导和监督业主大会成立和业主委员会选举、备案；
（二）指导和监督业主大会和业主委员会的日常工作；
（三）组织业主表决，聘请专业服务企业或者其他管理人为老旧住宅小区提供准物业服务；
（四）协助县（区）住建主管部门做好物业服务企业日常监管、物业管理区域划分、物业承接查验备案、物业项目交接、物业服务企业及其项目负责人信用信息采集等工作；
（五）协调解决应急维修等重大物业管理问题和调处物业管理矛盾纠纷；
（六）协调居（村）民委员会、业主委员会和物业服务企业相互之间的关系；
（七）依法行使行政执法权；
（八）依法承担的其他职责。
居（村）民委员会应当配合街道办事处、乡（镇）人民政府履行前款规定职责。
分项义务 · 「街道办事处、乡（镇）人民政府履行下列职责：」
-/
def check_a896823fe225_67 := review .obligation 8
theorem rule_a896823fe225_67 (xs : List Item) :
    check_a896823fe225_67 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a896823fe225_67 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a896823fe225_67 (List.replicate 8 .yes) = .clear := by decide
example : check_a896823fe225_67 (List.replicate 8 .unknown) = .pending := by decide
example : check_a896823fe225_67 (List.replicate 7 .no) = .wrongCount := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文
第十一条　任何单位和个人不得从事下列危害电力线路设施的行为：
（一）在架空电力线路导线两侧各300米的区域内施放风筝、孔明灯、气球等空中漂浮物体；
（二）擅自移动、损毁电力线路上的电气设备，或者在柱上变压器下堆放物品；
（三）擅自在杆塔上安装照明灯具、广告牌等设施；
（四）挖掘接地极，破坏、堵塞、占压接地极检测井、渗水井、注水系统等设施。
分项禁止 · 「任何单位和个人不得从事下列危害电力线路设施的行为：」
-/
def check_c52397c7c526_11 := review .prohibition 4
theorem rule_c52397c7c526_11 (xs : List Item) :
    check_c52397c7c526_11 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c52397c7c526_11 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c52397c7c526_11 (List.replicate 4 .no) = .clear := by decide
example : check_c52397c7c526_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_c52397c7c526_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文
第十六条　任何单位和个人在电力线路保护区外进行施工作业，可能危及架空电力线路、杆塔、拉线安全的，应当遵守下列规定：
（一）为电力设施维护、检修、事故抢修以及其他应急情况预留通行道路；
（二）保证杆塔、拉线基础的稳定，对于可能导致杆塔、拉线基础不稳定的，应当修筑符合技术标准或者安全要求的防护加固设施；
（三）不得损害电力设施接地装置或者改变其埋设深度。
分项义务 · 「任何单位和个人在电力线路保护区外进行施工作业，可能危及架空电力线路、杆塔、拉线安全的，应当遵守下列规定：」
-/
def check_c52397c7c526_16 := review .obligation 3
theorem rule_c52397c7c526_16 (xs : List Item) :
    check_c52397c7c526_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c52397c7c526_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c52397c7c526_16 (List.replicate 3 .yes) = .clear := by decide
example : check_c52397c7c526_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_c52397c7c526_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第十二条　任何单位和个人不得实施下列行为：
（一）以餐厨废弃物为原料生产、加工食用油或者其他食品；
（二）随意倾倒、抛撒、堆放或者焚烧餐厨废弃物；
（三）非法掏捞、交易餐厨废弃物；
（四）法律法规规定的其他情形。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_20ee58507ca0_12 := review .prohibition 4
theorem rule_20ee58507ca0_12 (xs : List Item) :
    check_20ee58507ca0_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_20ee58507ca0_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_20ee58507ca0_12 (List.replicate 4 .no) = .clear := by decide
example : check_20ee58507ca0_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_20ee58507ca0_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第十六条　餐厨废弃物处置企业应当遵守下列规定：
（一）配备符合有关规定和技术标准的餐厨废弃物处置设施设备，并保证设施设备运行良好；
（二）按照规定的时间和要求接收餐厨废弃物；
（三）按照有关规定和技术标准处置餐厨废弃物，不得转交其他单位和个人处置；
（四）生产的资源化利用产品符合相关质量标准要求，并将产品去向记入台账；
（五）处置过程中产生的污水、废气、废渣等污染物应当符合环保标准，防止二次污染；
（六）法律法规规定的其他情形。
分项义务 · 「餐厨废弃物处置企业应当遵守下列规定：」
-/
def check_20ee58507ca0_16 := review .obligation 6
theorem rule_20ee58507ca0_16 (xs : List Item) :
    check_20ee58507ca0_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_20ee58507ca0_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_20ee58507ca0_16 (List.replicate 6 .yes) = .clear := by decide
example : check_20ee58507ca0_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_20ee58507ca0_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第五条　生态环境主管部门对饮用水水源地污染防治实施统一监督管理，履行下列职责：
（一）会同相关部门编制饮用水水源保护区或者保护范围划定和调整方案，依法报批后监督实施；
（二）开展饮用水水源地环境状况评估，监测饮用水水源水环境质量；
（三）监督检查污染物排放情况，查处污染饮用水水源的行为；
（四）会同其他具有饮用水水源地污染防治职责的部门开展专项检查和联合执法；
（五）法律、法规及本条例规定的其他相关监督管理职责。
分项义务 · 「生态环境主管部门对饮用水水源地污染防治实施统一监督管理，履行下列职责：」
-/
def check_52659eff2075_5 := review .obligation 5
theorem rule_52659eff2075_5 (xs : List Item) :
    check_52659eff2075_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_52659eff2075_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_52659eff2075_5 (List.replicate 5 .yes) = .clear := by decide
example : check_52659eff2075_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_52659eff2075_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第六条　水行政主管部门对饮用水水资源实施统一监督管理，履行下列职责：
（一）组织编制并实施水资源保护规划，加强饮用水水源地水土保持工作；
（二）拟定饮用水水源地名录方案；
（三）合理配置水资源，枯水季节或者重大旱情等造成水量不能满足取水要求的，应当优先保证饮用水取水；
（四）负责协调、组织河流、湖泊、水库运行管理单位做好饮用水水源地管理工作；
（五）法律、法规及本条例规定的其他相关监督管理职责。
分项义务 · 「水行政主管部门对饮用水水资源实施统一监督管理，履行下列职责：」
-/
def check_52659eff2075_6 := review .obligation 5
theorem rule_52659eff2075_6 (xs : List Item) :
    check_52659eff2075_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_52659eff2075_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_52659eff2075_6 (List.replicate 5 .yes) = .clear := by decide
example : check_52659eff2075_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_52659eff2075_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第七条　交通运输主管部门对饮用水水源地交通运输实施统一监督管理，履行下列职责：
（一）在饮用水水源保护区内的县乡公路、省道、国道等设置交通警示标志牌，防范敏感点事故；
（二）监督建设单位或者管理单位在穿越饮用水水源保护区的交通道路设置减速装置、防撞护栏、事故导流槽、应急池等设施，并加强管理，定期巡查，发现问题及时处置；
（三）负责饮用水水源保护区内危险化学品的运输管理；
（四）法律、法规及本条例规定的其他相关监督管理职责。
分项义务 · 「交通运输主管部门对饮用水水源地交通运输实施统一监督管理，履行下列职责：」
-/
def check_52659eff2075_7 := review .obligation 4
theorem rule_52659eff2075_7 (xs : List Item) :
    check_52659eff2075_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_52659eff2075_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_52659eff2075_7 (List.replicate 4 .yes) = .clear := by decide
example : check_52659eff2075_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_52659eff2075_7 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
