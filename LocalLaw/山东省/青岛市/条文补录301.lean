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

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文
第二条　本市行政区域内产业工人队伍建设以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内产业工人队伍建设以及相关活动，适用本条例。」
-/
def domain_e801fdbc44eb_2 : Domain := ⟨"山东省", "青岛市", "产业工人队伍建设以及相关活动", false⟩
def check_e801fdbc44eb_2 := route domain_e801fdbc44eb_2
theorem rule_e801fdbc44eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e801fdbc44eb_2 p c fact other = .included ↔ territory domain_e801fdbc44eb_2 p c ∧
    fact domain_e801fdbc44eb_2.subject = .yes ∧ (domain_e801fdbc44eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e801fdbc44eb_2 p c fact other
example : check_e801fdbc44eb_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_e801fdbc44eb_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e801fdbc44eb_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文
第十二条　经营者进行价格活动，应当遵守下列规定：
（一）执行政府指导价、政府定价；
（二）执行政府的价格干预措施、紧急措施以及其他价格措施；
（三）执行法律、法规、规章规定的给予特殊群体的优惠价格；
（四）配合价格主管部门依法开展的价格（成本）调查、定价成本监审、价格监测，提供真实、准确、完整的相关资料；
（五）准确记录并分类核算实行政府指导价、政府定价的商品和服务的生产经营成本。
分项义务 · 「经营者进行价格活动，应当遵守下列规定：」
-/
def check_236e3f1c5b66_12 := review .obligation 5
theorem rule_236e3f1c5b66_12 (xs : List Item) :
    check_236e3f1c5b66_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_236e3f1c5b66_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_236e3f1c5b66_12 (List.replicate 5 .yes) = .clear := by decide
example : check_236e3f1c5b66_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_236e3f1c5b66_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第二十一条　价格监测报告应当包括下列内容：
（一）被监测商品和服务的价格、成本、市场供求变化及趋势预报；
（二）相关价格政策出台后的落实情况和市场反映；
（三）应对措施及政策建议；
（四）其他相关内容。
分项义务 · 「价格监测报告应当包括下列内容：」
-/
def check_daec50664faf_21 := review .obligation 4
theorem rule_daec50664faf_21 (xs : List Item) :
    check_daec50664faf_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_daec50664faf_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_daec50664faf_21 (List.replicate 4 .yes) = .clear := by decide
example : check_daec50664faf_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_daec50664faf_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第三十九条　禁止下列行为：
（一）擅自在室内供热设施上安装放水阀、排气阀，改动和增设散热器、供热管道等；
（二）擅自扩大用热、改变用热性质；
（三）擅自排放或者取用供热蒸汽和热水；
（四）其他危害供热设施正常运行的行为。
用户确需改动室内供热设施的，应当向供热单位提出申请，并按照供热单位提出的技术要求改动。
分项禁止 · 「禁止下列行为：」
-/
def check_9ebeece0cf03_39 := review .prohibition 4
theorem rule_9ebeece0cf03_39 (xs : List Item) :
    check_9ebeece0cf03_39 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_9ebeece0cf03_39 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_9ebeece0cf03_39 (List.replicate 4 .no) = .clear := by decide
example : check_9ebeece0cf03_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ebeece0cf03_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第二条　本条例适用于本市行政区域内停车场的规划、建设、使用和管理等活动。
本条例所称停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、道路停车泊位。
公共交通车辆停车场、道路客货运输车辆停车场的规划、建设、使用和管理，按照有关法律、法规的规定执行。
地域和事项 · 「本条例适用于本市行政区域内停车场的规划、建设、使用和管理等活动。」
-/
def domain_709e18a77cb9_2 : Domain := ⟨"山东省", "青岛市", "停车场的规划、建设、使用和管理等活动", false⟩
def check_709e18a77cb9_2 := route domain_709e18a77cb9_2
theorem rule_709e18a77cb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_709e18a77cb9_2 p c fact other = .included ↔ territory domain_709e18a77cb9_2 p c ∧
    fact domain_709e18a77cb9_2.subject = .yes ∧ (domain_709e18a77cb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_709e18a77cb9_2 p c fact other
example : check_709e18a77cb9_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_709e18a77cb9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_709e18a77cb9_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第四十二条　公共停车场、向社会开放的专用停车场的经营者或者管理者应当履行下列职责：
（一）在显著位置设置停车场标志和信息公示牌，明示泊位数量、服务时段等内容，提供经营服务的停车场还应当明示价格管理方式、收费标准、计费方式、监督电话等内容；
（二）维护和管理停车场标志标识和设施设备，保持正常使用；
（三）维护停车场内车辆停放、行驶秩序，协助疏导停车场出入口的交通；
（四）做好停车场内安全防范工作，发生火灾、盗窃及场内交通事故等情况，应当采取相应紧急措施并及时向有关部门报告；
（五）维护停车场内环境卫生，采取有效措施控制停车过程中噪声、扬尘对附近居民的影响；
（六）法律、法规规定的其他职责。
道路停车泊位的经营者或者管理者应当遵守前款第一项、第三项、第四项、第六项规定。
提供经营服务的停车场，应当按照规定或者约定收取机动车停放服务费，提供符合规定的收费票据，并执行车辆停放收费减免的有关政策规定。
分项义务 · 「公共停车场、向社会开放的专用停车场的经营者或者管理者应当履行下列职责：」
-/
def check_709e18a77cb9_42 := review .obligation 6
theorem rule_709e18a77cb9_42 (xs : List Item) :
    check_709e18a77cb9_42 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_709e18a77cb9_42 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_709e18a77cb9_42 (List.replicate 6 .yes) = .clear := by decide
example : check_709e18a77cb9_42 (List.replicate 6 .unknown) = .pending := by decide
example : check_709e18a77cb9_42 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第四十五条　道路停车泊位的使用者应当遵守下列规定：
（一）按照规定的车型、时段停放车辆；
（二）按照顺行方向或者标示方向停放车辆；
（三）按照规定支付机动车停放服务费；
（四）因交通管制、突发事件处置、应急抢险等需要车辆驶离的，服从相关要求；
（五）法律、法规规定的其他事项。
分项义务 · 「道路停车泊位的使用者应当遵守下列规定：」
-/
def check_709e18a77cb9_45 := review .obligation 5
theorem rule_709e18a77cb9_45 (xs : List Item) :
    check_709e18a77cb9_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_709e18a77cb9_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_709e18a77cb9_45 (List.replicate 5 .yes) = .clear := by decide
example : check_709e18a77cb9_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_709e18a77cb9_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文
第二条　本市行政区域内全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和监督管理，适用本条例。
地域和事项 · 「本市行政区域内全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和监督管理，适用本条例。」
-/
def domain_ee8c890a4a03_2 : Domain := ⟨"山东省", "青岛市", "全民健身场地设施的规划、建设、使用和管理，以及全民健身活动的开展、服务保障和监督管理", false⟩
def check_ee8c890a4a03_2 := route domain_ee8c890a4a03_2
theorem rule_ee8c890a4a03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee8c890a4a03_2 p c fact other = .included ↔ territory domain_ee8c890a4a03_2 p c ∧
    fact domain_ee8c890a4a03_2.subject = .yes ∧ (domain_ee8c890a4a03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee8c890a4a03_2 p c fact other
example : check_ee8c890a4a03_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_ee8c890a4a03_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee8c890a4a03_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文
第九条　携犬出户的，应当遵守下列规定：
（一）为犬只佩带犬牌；
（二）为犬只束牵引带，并主动避让老年人、残疾人、孕妇和儿童；
（三）乘坐电梯或者在人员密集场所的，应当为犬只戴嘴套，或者将犬只装入犬袋、犬笼，或者怀抱；
（四）即时清除犬粪。
分项义务 · 「携犬出户的，应当遵守下列规定：」
-/
def check_6c7afb5ef876_9 := review .obligation 4
theorem rule_6c7afb5ef876_9 (xs : List Item) :
    check_6c7afb5ef876_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6c7afb5ef876_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6c7afb5ef876_9 (List.replicate 4 .yes) = .clear := by decide
example : check_6c7afb5ef876_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_6c7afb5ef876_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第二条　在本市行政区域内实施劳动保障监察，适用本条例。
地域和事项 · 「在本市行政区域内实施劳动保障监察，适用本条例。」
-/
def domain_fd76a97fb452_2 : Domain := ⟨"山东省", "青岛市", "实施劳动保障监察", false⟩
def check_fd76a97fb452_2 := route domain_fd76a97fb452_2
theorem rule_fd76a97fb452_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd76a97fb452_2 p c fact other = .included ↔ territory domain_fd76a97fb452_2 p c ∧
    fact domain_fd76a97fb452_2.subject = .yes ∧ (domain_fd76a97fb452_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd76a97fb452_2 p c fact other
example : check_fd76a97fb452_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_fd76a97fb452_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd76a97fb452_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第六条　人力资源和社会保障行政部门实施劳动保障监察，履行下列职责：
（一）宣传劳动保障法律、法规和规章，督促用人单位贯彻执行；
（二）检查用人单位遵守劳动保障法律、法规和规章的情况；
（三）受理对违反劳动保障法律、法规和规章的行为的举报、投诉；
（四）依法纠正和查处违反劳动保障法律、法规和规章的行为。
分项义务 · 「人力资源和社会保障行政部门实施劳动保障监察，履行下列职责：」
-/
def check_fd76a97fb452_6 := review .obligation 4
theorem rule_fd76a97fb452_6 (xs : List Item) :
    check_fd76a97fb452_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fd76a97fb452_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fd76a97fb452_6 (List.replicate 4 .yes) = .clear := by decide
example : check_fd76a97fb452_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_fd76a97fb452_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第二十八条　人力资源和社会保障行政部门实施劳动保障监察，应当坚持合法合理、程序正当、过罚相当的原则，坚持教育与处罚相结合，并接受社会监督。
劳动保障监察人员进行调查、检查时，应当遵守下列规定：
（一）由两名以上监察人员共同进行；
（二）佩戴劳动保障监察标志、出示执法证件；
（三）告知被调查、检查单位监察的内容、要求和方式；
（四）按照要求制作笔录。
劳动保障监察人员实施劳动保障监察，不得索取、收受用人单位的财物或者谋取其他私利。
分项义务 · 「劳动保障监察人员进行调查、检查时，应当遵守下列规定：」
-/
def check_fd76a97fb452_28 := review .obligation 4
theorem rule_fd76a97fb452_28 (xs : List Item) :
    check_fd76a97fb452_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fd76a97fb452_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fd76a97fb452_28 (List.replicate 4 .yes) = .clear := by decide
example : check_fd76a97fb452_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_fd76a97fb452_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第二条　本条例适用于本市行政区域内历史建筑和传统风貌建筑的认定、保护、利用和管理等活动。
本条例所称历史建筑，是指经依法认定公布的具有一定保护价值，能够反映青岛历史风貌和地方特色，且未登记为不可移动文物的建筑物、构筑物。历史建筑分为省级历史建筑、市级历史建筑和县级历史建筑。
本条例所称传统风貌建筑，是指经依法认定公布的具有一定建成历史，对历史地段整体风貌特征的形成具有价值和意义，且未登记为不可移动文物、未认定为历史建筑的建筑物、构筑物。
地域和事项 · 「本条例适用于本市行政区域内历史建筑和传统风貌建筑的认定、保护、利用和管理等活动。」
-/
def domain_be1e75f810e4_2 : Domain := ⟨"山东省", "青岛市", "历史建筑和传统风貌建筑的认定、保护、利用和管理等活动", false⟩
def check_be1e75f810e4_2 := route domain_be1e75f810e4_2
theorem rule_be1e75f810e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be1e75f810e4_2 p c fact other = .included ↔ territory domain_be1e75f810e4_2 p c ∧
    fact domain_be1e75f810e4_2.subject = .yes ∧ (domain_be1e75f810e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be1e75f810e4_2 p c fact other
example : check_be1e75f810e4_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_be1e75f810e4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be1e75f810e4_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第十九条　市、区（市）保护主管部门应当按照规定组织编制每处历史建筑和传统风貌建筑的保护图则，用于指导历史建筑和传统风貌建筑保护工作。保护图则应当包括下列内容：
（一）建筑基本信息；
（二）建筑历史文化核心价值、建筑价值要素；
（三）划定的保护范围；
（四）保护要求、利用导引。
历史建筑应当划定建设控制地带，传统风貌建筑根据需要划定建设控制地带。建设控制地带应当纳入历史建筑和传统风貌建筑的保护图则。
分项义务 · 「保护图则应当包括下列内容：」
-/
def check_be1e75f810e4_19 := review .obligation 4
theorem rule_be1e75f810e4_19 (xs : List Item) :
    check_be1e75f810e4_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_be1e75f810e4_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_be1e75f810e4_19 (List.replicate 4 .yes) = .clear := by decide
example : check_be1e75f810e4_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_be1e75f810e4_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第三十八条　市、区（市）保护主管部门应当建立历史建筑和传统风貌建筑档案。档案应当包括下列内容：
（一）建筑艺术特征、历史特征、建设年代以及稀有程度；
（二）建筑的有关技术资料；
（三）建筑的使用现状和权属变化情况；
（四）建筑在修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；
（五）建筑的测绘信息记录和相关资料；
（六）其他应当记载的事项。
历史建筑和传统风貌建筑的所有权人、管理人、使用人应当配合历史建筑和传统风貌建筑的建档调查、测绘工作。
鼓励对历史建筑和传统风貌建筑开展数字化档案信息采集。
分项义务 · 「档案应当包括下列内容：」
-/
def check_be1e75f810e4_38 := review .obligation 6
theorem rule_be1e75f810e4_38 (xs : List Item) :
    check_be1e75f810e4_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be1e75f810e4_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be1e75f810e4_38 (List.replicate 6 .yes) = .clear := by decide
example : check_be1e75f810e4_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_be1e75f810e4_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文
第二条　本条例适用于本市行政区域内经济领域的品牌培育、提升以及相关的扶持、保障等活动。
本条例所称品牌，包括产品（服务）品牌、企业品牌、产业品牌、区域品牌等。
地域和事项 · 「本条例适用于本市行政区域内经济领域的品牌培育、提升以及相关的扶持、保障等活动。」
-/
def domain_c76aa3e69189_2 : Domain := ⟨"山东省", "青岛市", "经济领域的品牌培育、提升以及相关的扶持、保障等活动", false⟩
def check_c76aa3e69189_2 := route domain_c76aa3e69189_2
theorem rule_c76aa3e69189_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c76aa3e69189_2 p c fact other = .included ↔ territory domain_c76aa3e69189_2 p c ∧
    fact domain_c76aa3e69189_2.subject = .yes ∧ (domain_c76aa3e69189_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c76aa3e69189_2 p c fact other
example : check_c76aa3e69189_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_c76aa3e69189_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c76aa3e69189_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文
第二条　本市行政区域内商品流通市场的建设与管理活动，适用本条例。
本条例所称商品流通市场，是指用于商品流通活动的经营场所及其配套设施。
地域和事项 · 「本市行政区域内商品流通市场的建设与管理活动，适用本条例。」
-/
def domain_6334d38d8d0a_2 : Domain := ⟨"山东省", "青岛市", "商品流通市场的建设与管理活动", false⟩
def check_6334d38d8d0a_2 := route domain_6334d38d8d0a_2
theorem rule_6334d38d8d0a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6334d38d8d0a_2 p c fact other = .included ↔ territory domain_6334d38d8d0a_2 p c ∧
    fact domain_6334d38d8d0a_2.subject = .yes ∧ (domain_6334d38d8d0a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6334d38d8d0a_2 p c fact other
example : check_6334d38d8d0a_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_6334d38d8d0a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6334d38d8d0a_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第二条　在本市行政区域内国有土地上，因公共利益需要实施房屋征收与补偿，适用本条例。
地域和事项 · 「在本市行政区域内国有土地上，因公共利益需要实施房屋征收与补偿，适用本条例。」
-/
def domain_a5073362bb07_2 : Domain := ⟨"山东省", "青岛市", "国有土地上，因公共利益需要实施房屋征收与补偿", false⟩
def check_a5073362bb07_2 := route domain_a5073362bb07_2
theorem rule_a5073362bb07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5073362bb07_2 p c fact other = .included ↔ territory domain_a5073362bb07_2 p c ∧
    fact domain_a5073362bb07_2.subject = .yes ∧ (domain_a5073362bb07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5073362bb07_2 p c fact other
example : check_a5073362bb07_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_a5073362bb07_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5073362bb07_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第三条　本市行政区域内地名的命名、更名、撤销、使用和标志设置等管理活动，适用本条例。
地域和事项 · 「本市行政区域内地名的命名、更名、撤销、使用和标志设置等管理活动，适用本条例。」
-/
def domain_757790bf5f3e_3 : Domain := ⟨"山东省", "青岛市", "地名的命名、更名、撤销、使用和标志设置等管理活动", false⟩
def check_757790bf5f3e_3 := route domain_757790bf5f3e_3
theorem rule_757790bf5f3e_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_757790bf5f3e_3 p c fact other = .included ↔ territory domain_757790bf5f3e_3 p c ∧
    fact domain_757790bf5f3e_3.subject = .yes ∧ (domain_757790bf5f3e_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_757790bf5f3e_3 p c fact other
example : check_757790bf5f3e_3 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_757790bf5f3e_3 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_757790bf5f3e_3 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第五条　地名的命名和更名，应当遵循下列原则：
(一)有利于维护国家主权、民族尊严和人民团结，尊重当地群众愿望及有关方面的意见，反映本地历史人文和自然地理特征；
(二)符合城市总体规划和村镇规划；
(三)一般不以人名作地名，不用外国地名、人名作地名；
(四)派生地名与主地名统一；
(五)保持地名的稳定性；
(六)含义健康，用字规范。
分项义务 · 「地名的命名和更名，应当遵循下列原则：」
-/
def check_757790bf5f3e_5 := review .obligation 6
theorem rule_757790bf5f3e_5 (xs : List Item) :
    check_757790bf5f3e_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_757790bf5f3e_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_757790bf5f3e_5 (List.replicate 6 .yes) = .clear := by decide
example : check_757790bf5f3e_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_757790bf5f3e_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第二条　本条例适用于本市行政区域内城市公共汽车客运的规划、建设、经营及相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市公共汽车客运的规划、建设、经营及相关的管理活动。」
-/
def domain_aad1d9883f2f_2 : Domain := ⟨"山东省", "青岛市", "城市公共汽车客运的规划、建设、经营及相关的管理活动", false⟩
def check_aad1d9883f2f_2 := route domain_aad1d9883f2f_2
theorem rule_aad1d9883f2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aad1d9883f2f_2 p c fact other = .included ↔ territory domain_aad1d9883f2f_2 p c ∧
    fact domain_aad1d9883f2f_2.subject = .yes ∧ (domain_aad1d9883f2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aad1d9883f2f_2 p c fact other
example : check_aad1d9883f2f_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_aad1d9883f2f_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aad1d9883f2f_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文
第二条　本市行政区域内的城市管理综合行政执法以及相关监督管理活动，适用本条例。
本条例所称城市管理综合行政执法，是指综合行政执法部门依法集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚权以及相关行政强制权的行为。
地域和事项 · 「本市行政区域内的城市管理综合行政执法以及相关监督管理活动，适用本条例。」
-/
def domain_606dcbaa7d03_2 : Domain := ⟨"山东省", "青岛市", "的城市管理综合行政执法以及相关监督管理活动", false⟩
def check_606dcbaa7d03_2 := route domain_606dcbaa7d03_2
theorem rule_606dcbaa7d03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_606dcbaa7d03_2 p c fact other = .included ↔ territory domain_606dcbaa7d03_2 p c ∧
    fact domain_606dcbaa7d03_2.subject = .yes ∧ (domain_606dcbaa7d03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_606dcbaa7d03_2 p c fact other
example : check_606dcbaa7d03_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_606dcbaa7d03_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_606dcbaa7d03_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第十七条　生产经营单位的安全生产管理机构和安全生产管理人员应当履行下列职责：
（一）组织或者参与拟订本单位安全生产规章制度和操作规程；
（二）对本单位涉及安全生产的经营决策提出改进建议，并督促其他机构、人员履行安全生产职责；
（三）组织拟定本单位安全生产管理年度工作计划和目标，进行考核并提出奖惩意见；
（四）组织或者参与本单位安全生产宣传教育和培训，如实记录安全生产教育和培训情况；
（五）监督安全生产资金投入和技术措施的落实；
（六）监督劳动防护用品的采购、发放、使用和管理；
（七）组织开展危险源辨识和评估，督促落实重大危险源的安全管理；
（八）组织落实安全风险分级管控措施，检查本单位的安全生产状况，及时排查事故隐患，制止和纠正违章指挥、强令冒险作业、违反操作规程的行为，督促落实安全生产整改措施；
（九）对承包、承租单位安全生产资质、条件进行审核，督促检查承包、承租单位履行安全生产职责；
（十）组织或者参与本单位生产安全事故应急救援预案的制定、演练；
（十一）法律法规规定的其他职责。
分项义务 · 「生产经营单位的安全生产管理机构和安全生产管理人员应当履行下列职责：」
-/
def check_95956739203e_17 := review .obligation 11
theorem rule_95956739203e_17 (xs : List Item) :
    check_95956739203e_17 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_95956739203e_17 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_95956739203e_17 (List.replicate 11 .yes) = .clear := by decide
example : check_95956739203e_17 (List.replicate 11 .unknown) = .pending := by decide
example : check_95956739203e_17 (List.replicate 10 .no) = .wrongCount := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第三十二条　宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当遵守下列规定：
（一）不得违法改变经营场所建筑的主体和承重结构；
（二）在经营场所设置标志明显的安全出口和符合要求的疏散通道并确保畅通；
（三）按照国家和省有关规定在经营场所配备安全设施，安装必要的安全监控系统，并确保完好、有效；
（四）从业人员能够熟练使用安全设施，了解安全通道的位置以及本岗位的应急救援职责；
（五）经营场所实际容纳的人员超过核定人数或者设施的承载负荷时，应当及时采取控制人员进入和疏散等措施；
（六）其他安全生产规定。
分项义务 · 「宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当遵守下列规定：」
-/
def check_95956739203e_32 := review .obligation 6
theorem rule_95956739203e_32 (xs : List Item) :
    check_95956739203e_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_95956739203e_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_95956739203e_32 (List.replicate 6 .yes) = .clear := by decide
example : check_95956739203e_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_95956739203e_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第二条　本办法适用于本市行政区域内民办学校的设立、教育教学活动及管理、扶持和保障。
地域和事项 · 「本办法适用于本市行政区域内民办学校的设立、教育教学活动及管理、扶持和保障。」
-/
def domain_05729b110018_2 : Domain := ⟨"山东省", "青岛市", "民办学校的设立、教育教学活动及管理、扶持和保障", false⟩
def check_05729b110018_2 := route domain_05729b110018_2
theorem rule_05729b110018_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05729b110018_2 p c fact other = .included ↔ territory domain_05729b110018_2 p c ∧
    fact domain_05729b110018_2.subject = .yes ∧ (domain_05729b110018_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05729b110018_2 p c fact other
example : check_05729b110018_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_05729b110018_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05729b110018_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第十一条　申请巡游车经营许可的，应当符合下列条件：
（一）具有企业法人资格；
（二）持有巡游车车辆经营权；
（三）有与巡游车车辆经营权数量相匹配、符合规定条件的车辆和驾驶员；
（四）有与经营业务相适应的经营场所、设施设备；
（五）有健全的安全生产管理制度和服务质量保障措施；
（六）法律、法规规定的其他条件。
对符合前款规定条件的，由许可机关颁发巡游车经营许可证。
分项义务 · 「申请巡游车经营许可的，应当符合下列条件：」
-/
def check_ad6801cd932a_11 := review .obligation 6
theorem rule_ad6801cd932a_11 (xs : List Item) :
    check_ad6801cd932a_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ad6801cd932a_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ad6801cd932a_11 (List.replicate 6 .yes) = .clear := by decide
example : check_ad6801cd932a_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_ad6801cd932a_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第十四条　申请网约车经营许可的，应当符合下列条件：
（一）具有企业法人资格；
（二）具备开展网约车经营的互联网平台和与拟开展业务相适应的信息数据交互及处理能力，具备供交通运输、通信、公安、税务、网信等相关监管部门依法调取查询相关网络数据信息的条件，网络服务平台数据库接入网约车监管平台，服务器设置在中国内地，有符合规定的网络安全管理制度和安全保护技术措施；
（三）使用电子支付的，应当与银行或者非银行支付机构签订提供支付结算服务的协议；
（四）有健全的安全生产管理制度和服务质量保障措施；
（五）有与经营业务相适应的经营场所和管理人员；
（六）在本市行政区域内有相应服务机构以及服务能力；
（七）法律、法规规定的其他条件。
申请人应当提交前款第二项、第三项有关线上服务能力认定结果。其中，在本市注册的企业，可以由行政审批部门会同交通运输主管部门提请省级相关部门进行审核认定，获得相应认定结果。
对符合本条第一款规定条件的，由许可机关颁发网约车经营许可证。
分项义务 · 「申请网约车经营许可的，应当符合下列条件：」
-/
def check_ad6801cd932a_14 := review .obligation 7
theorem rule_ad6801cd932a_14 (xs : List Item) :
    check_ad6801cd932a_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ad6801cd932a_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ad6801cd932a_14 (List.replicate 7 .yes) = .clear := by decide
example : check_ad6801cd932a_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_ad6801cd932a_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第二十条　出租汽车驾驶员应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证且具有三年以上驾驶经历；
（二）无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（三）年龄不超过六十五周岁；
（四）具有本市户籍或者有效的居住证，或者在本市已经办理身份信息登记；
（五）按照规定经出租汽车驾驶员从业资格考试合格；
（六）法律、法规规定的其他条件。
对符合前款规定条件的申请人，由许可机关颁发出租汽车驾驶员从业资格证。出租汽车驾驶员丧失行为能力或者不再符合前款规定条件的，许可机关应当注销并收回驾驶员从业资格证。
许可机关、公安机关应当按照各自职责，开展驾驶员从业资格条件核查。
分项义务 · 「出租汽车驾驶员应当符合下列条件：」
-/
def check_ad6801cd932a_20 := review .obligation 6
theorem rule_ad6801cd932a_20 (xs : List Item) :
    check_ad6801cd932a_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ad6801cd932a_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ad6801cd932a_20 (List.replicate 6 .yes) = .clear := by decide
example : check_ad6801cd932a_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_ad6801cd932a_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第二十六条　出租汽车驾驶员不得有下列行为：
（一）途中甩客或者故意绕道行驶；
（二）未经乘客同意招揽他人同乘；
（三）离开车辆兜揽乘客；
（四）巡游车空车待租状态下，乘客告知目的地后，拒绝载客；
（五）巡游车空车待租状态下，在客流集散地或者路边停靠时，拒绝载客；
（六）巡游车暂停营运状态下，主动问询乘客去向后，拒绝载客；
（七）巡游车以自定营运目的地等方式挑选乘客；
（八）网约车巡游揽客或者进入巡游车专用通道（执行政府指令性运输任务除外）；
（九）网约车诱导乘客取消线上订单、进行线下交易；
（十）网约车使用巡游车顶灯、空车待租、暂停营运等营运标志。
分项禁止 · 「出租汽车驾驶员不得有下列行为：」
-/
def check_ad6801cd932a_26 := review .prohibition 10
theorem rule_ad6801cd932a_26 (xs : List Item) :
    check_ad6801cd932a_26 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_ad6801cd932a_26 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_ad6801cd932a_26 (List.replicate 10 .no) = .clear := by decide
example : check_ad6801cd932a_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_ad6801cd932a_26 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第三十四条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产生活、损害市容市貌的；
（四）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者市、区（市）人民政府禁止设置户外广告的区域设置的；
（五）法律、法规、规章以及规划禁止设置户外广告的其他情形。
建筑物屋顶不得设置大型户外广告。城市建成区范围内禁止设置大型立柱式广告和条幅广告。
列举情形之一 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_eabe4aa2086b_34 := review .alternative 5
theorem rule_eabe4aa2086b_34 (xs : List Item) :
    check_eabe4aa2086b_34 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_eabe4aa2086b_34 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_eabe4aa2086b_34 (List.replicate 5 .no) = .clear := by decide
example : check_eabe4aa2086b_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_eabe4aa2086b_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文
第二条　本条例适用于本市行政区域内的志愿服务活动。
地域和事项 · 「本条例适用于本市行政区域内的志愿服务活动。」
-/
def domain_7c01f934b1eb_2 : Domain := ⟨"山东省", "青岛市", "的志愿服务活动", false⟩
def check_7c01f934b1eb_2 := route domain_7c01f934b1eb_2
theorem rule_7c01f934b1eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c01f934b1eb_2 p c fact other = .included ↔ territory domain_7c01f934b1eb_2 p c ∧
    fact domain_7c01f934b1eb_2.subject = .yes ∧ (domain_7c01f934b1eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c01f934b1eb_2 p c fact other
example : check_7c01f934b1eb_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_7c01f934b1eb_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c01f934b1eb_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第二条　本市行政区域内合法建造、登记房屋在使用过程中的维护、装修、安全鉴定、危险治理等活动，适用本条例。
地域和事项 · 「本市行政区域内合法建造、登记房屋在使用过程中的维护、装修、安全鉴定、危险治理等活动，适用本条例。」
-/
def domain_967f3f687f43_2 : Domain := ⟨"山东省", "青岛市", "合法建造、登记房屋在使用过程中的维护、装修、安全鉴定、危险治理等活动", false⟩
def check_967f3f687f43_2 := route domain_967f3f687f43_2
theorem rule_967f3f687f43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_967f3f687f43_2 p c fact other = .included ↔ territory domain_967f3f687f43_2 p c ∧
    fact domain_967f3f687f43_2.subject = .yes ∧ (domain_967f3f687f43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_967f3f687f43_2 p c fact other
example : check_967f3f687f43_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_967f3f687f43_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_967f3f687f43_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第十条　进行房屋装修有下列情形之一的，房屋所有权人或者使用人应当在装修施工十日前，向所在区（市）房屋行政主管部门申报装修安全登记：
（一）在承重墙上开挖洞口或者扩大洞口的；
（二）在楼面、屋面结构层开凿洞口或者扩大洞口的（供热等公共配套设施建设除外）；
（三）其他可能影响房屋抗震功能和结构安全的行为。
房屋进行改建、扩建的，按照法律、法规规定的程序办理。
列举情形之一 · 「进行房屋装修有下列情形之一的，房屋所有权人或者使用人应当在装修施工十日前，向所在区（市）房屋行政主管部门申报装修安全登记：」
-/
def check_967f3f687f43_10 := review .alternative 3
theorem rule_967f3f687f43_10 (xs : List Item) :
    check_967f3f687f43_10 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_967f3f687f43_10 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_967f3f687f43_10 (List.replicate 3 .no) = .clear := by decide
example : check_967f3f687f43_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_967f3f687f43_10 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第十六条　房屋有下列情形之一的，房屋使用安全责任人应当委托鉴定单位进行安全鉴定：
（一）房屋达到设计使用年限需继续使用的；
（二）房屋基础、墙体或者其他承重结构出现下沉、倾斜、裂缝、变形等情形的；
（三）因自然灾害或者爆炸、火灾等事故可能造成房屋结构损伤的；
（四）房屋需改动建筑主体或者承重结构的；
（五）其他可能危及房屋结构安全的。
本条例所称鉴定单位是指具有相应资质等级的勘察、设计单位以及其他依法从事房屋安全鉴定的单位。市房屋行政主管部门应当将鉴定单位名录向社会公布。
列举情形之一 · 「房屋有下列情形之一的，房屋使用安全责任人应当委托鉴定单位进行安全鉴定：」
-/
def check_967f3f687f43_16 := review .alternative 5
theorem rule_967f3f687f43_16 (xs : List Item) :
    check_967f3f687f43_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_967f3f687f43_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_967f3f687f43_16 (List.replicate 5 .no) = .clear := by decide
example : check_967f3f687f43_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_967f3f687f43_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文
第八条　禁止吸烟场所的经营者或者管理者负责该场所的控制吸烟工作，并应当履行下列职责：
（一）建立禁止吸烟管理制度；
（二）在禁止吸烟场所的醒目位置设置符合市爱国卫生运动委员会规定和要求的禁止吸烟标识，禁止吸烟标识应当包含监督管理部门以及投诉举报电话；
（三）在禁止吸烟场所不得放置烟具和附有烟草广告的物品；
（四）对禁止吸烟场所内的吸烟者予以劝阻；不听劝阻的，要求其离开或者拒绝为其提供服务（法律、法规对提供服务另有规定的除外），或者向有关监督管理部门报告。
禁止吸烟场所内有承包单位、承租单位的，禁止吸烟场所的经营者或者管理者应当对承包单位、承租单位的控制吸烟工作统一管理。
鼓励相关经营者或者管理者采用烟雾报警、视频图像采集等技术手段，加强对禁止吸烟场所的管理。
分项义务 · 「禁止吸烟场所的经营者或者管理者负责该场所的控制吸烟工作，并应当履行下列职责：」
-/
def check_21266bedeb7d_8 := review .obligation 4
theorem rule_21266bedeb7d_8 (xs : List Item) :
    check_21266bedeb7d_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_21266bedeb7d_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_21266bedeb7d_8 (List.replicate 4 .yes) = .clear := by decide
example : check_21266bedeb7d_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_21266bedeb7d_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文
第十二条　督学有下列情形之一的，应当向教育督导机构申请回避：
（一）与被督导单位主要负责人存在近亲属关系的；
（二）配偶、父母或者子女、孙子女、外孙子女在被督导单位就业或者就读的；
（三）系被督导单位工作人员或者从被督导单位离职不满三年的；
（四）可能影响客观公正实施教育督导的其他情形。
被督导单位发现督学存在前款规定情形的，应当向教育督导机构提出回避申请。教育督导机构发现督学存在前款规定情形的，应当决定回避。
列举情形之一 · 「督学有下列情形之一的，应当向教育督导机构申请回避：」
-/
def check_b1ab4f580d0f_12 := review .alternative 4
theorem rule_b1ab4f580d0f_12 (xs : List Item) :
    check_b1ab4f580d0f_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b1ab4f580d0f_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b1ab4f580d0f_12 (List.replicate 4 .no) = .clear := by decide
example : check_b1ab4f580d0f_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_b1ab4f580d0f_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_4d9f38e8a458_2 : Domain := ⟨"山东省", "青岛市", "的文明行为促进活动", false⟩
def check_4d9f38e8a458_2 := route domain_4d9f38e8a458_2
theorem rule_4d9f38e8a458_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d9f38e8a458_2 p c fact other = .included ↔ territory domain_4d9f38e8a458_2 p c ∧
    fact domain_4d9f38e8a458_2.subject = .yes ∧ (domain_4d9f38e8a458_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d9f38e8a458_2 p c fact other
example : check_4d9f38e8a458_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_4d9f38e8a458_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d9f38e8a458_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文
第二条　本市行政区域内旅游的规划建设、产业发展、经营规范、服务保障以及监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内旅游的规划建设、产业发展、经营规范、服务保障以及监督管理等活动，适用本条例。」
-/
def domain_bf7935d78eee_2 : Domain := ⟨"山东省", "青岛市", "旅游的规划建设、产业发展、经营规范、服务保障以及监督管理等活动", false⟩
def check_bf7935d78eee_2 := route domain_bf7935d78eee_2
theorem rule_bf7935d78eee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf7935d78eee_2 p c fact other = .included ↔ territory domain_bf7935d78eee_2 p c ∧
    fact domain_bf7935d78eee_2.subject = .yes ∧ (domain_bf7935d78eee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf7935d78eee_2 p c fact other
example : check_bf7935d78eee_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_bf7935d78eee_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf7935d78eee_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文
第五十二条　海上旅游客运船舶、海上旅游运动船艇、休闲海钓船舶的经营者，应当遵守下列规定：
（一）在经营场所的醒目位置张贴安全注意事项、海上旅游活动须知；
（二）按照规定配备必要的安全和救援人员、设施设备；
（三）对海上旅游设施进行定期检测和维护；
（四）按照核定的载客定额载客；
（五）在规定的旅游码头、停靠站点、浮动设施或者下水点停靠和上下客；
（六）遇有恶劣天气、海水污染或者其他突发事件等情形的，遵守有关部门禁限航要求；
（七）不得以虚假宣传、欺诈方式揽客，不得擅自取消、变更航线，不得诱导、欺骗、强迫或者变相强迫旅游者中途加价消费；
（八）法律法规的其他相关规定。
分项义务 · 「海上旅游客运船舶、海上旅游运动船艇、休闲海钓船舶的经营者，应当遵守下列规定：」
-/
def check_bf7935d78eee_52 := review .obligation 8
theorem rule_bf7935d78eee_52 (xs : List Item) :
    check_bf7935d78eee_52 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bf7935d78eee_52 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bf7935d78eee_52 (List.replicate 8 .yes) = .clear := by decide
example : check_bf7935d78eee_52 (List.replicate 8 .unknown) = .pending := by decide
example : check_bf7935d78eee_52 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文
第十一条　市、区（市）人民政府应当组织制定森林火灾应急预案，并每年组织演练。
森林火灾应急预案应当包括下列内容：
（一）森林火灾应急组织指挥机构及其职责；
（二）森林火灾的预警、监测、信息报告和处理；
（三）森林火灾的应急响应机制和措施；
（四）资金、物资和技术等保障措施；
（五）灾后处置。
分项义务 · 「森林火灾应急预案应当包括下列内容：」
-/
def check_2dab0be2905e_11 := review .obligation 5
theorem rule_2dab0be2905e_11 (xs : List Item) :
    check_2dab0be2905e_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2dab0be2905e_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2dab0be2905e_11 (List.replicate 5 .yes) = .clear := by decide
example : check_2dab0be2905e_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_2dab0be2905e_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文
第十七条　森林经营管理者应当履行下列义务：
（一）按照规定配置森林防火设施、设备，定期进行检验、维修，并适时更新；
（二）进行森林防火检查，消除森林火灾隐患，扑救森林火灾；
（三）建立健全扑火安全教育和培训制度；
（四）对进入管理区域的单位和个人进行森林防火宣传。
经区（市）人民政府或者其授权的林业、园林行政主管部门批准，森林经营管理者可以在进入一级森林火险区的主要路口设置森林防火检查站。森林防火检查站可以对进入一级森林火险区的车辆、人员进行防火检查，并留置火种和易燃易爆物品。有关人员应当配合。
分项义务 · 「森林经营管理者应当履行下列义务：」
-/
def check_2dab0be2905e_17 := review .obligation 4
theorem rule_2dab0be2905e_17 (xs : List Item) :
    check_2dab0be2905e_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2dab0be2905e_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2dab0be2905e_17 (List.replicate 4 .yes) = .clear := by decide
example : check_2dab0be2905e_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_2dab0be2905e_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文
第三条　本市行政区域内新建（含改建、扩建）民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内新建（含改建、扩建）民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理工作，适用本条例。」
-/
def domain_f571ba7bf12b_3 : Domain := ⟨"山东省", "青岛市", "新建（含改建、扩建）民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理工作", false⟩
def check_f571ba7bf12b_3 := route domain_f571ba7bf12b_3
theorem rule_f571ba7bf12b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f571ba7bf12b_3 p c fact other = .included ↔ territory domain_f571ba7bf12b_3 p c ∧
    fact domain_f571ba7bf12b_3.subject = .yes ∧ (domain_f571ba7bf12b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f571ba7bf12b_3 p c fact other
example : check_f571ba7bf12b_3 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_f571ba7bf12b_3 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f571ba7bf12b_3 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文
第二十三条　在河道管理范围内，禁止下列行为：
（一）建设房屋（因河道管理、水文监测、供水等需要建设房屋除外）、围堤、阻水渠道、阻水道路；
（二）种植阻碍行洪的高秆农作物、芦苇、杞柳、荻柴和树木（护堤护岸林除外）、设置行洪障碍物；
（三）设置拦河渔具、圈养禽畜；
（四）开挖窖井、垦堤种植；
（五）倾倒、堆放、填埋矿渣、石渣、泥土、煤灰、垃圾；
（六）围垦湖泊、河流；
（七）法律、法规规定的其他禁止行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_a4849ce809c9_23 := review .prohibition 7
theorem rule_a4849ce809c9_23 (xs : List Item) :
    check_a4849ce809c9_23 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a4849ce809c9_23 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a4849ce809c9_23 (List.replicate 7 .no) = .clear := by decide
example : check_a4849ce809c9_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_a4849ce809c9_23 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第二条　本条例适用于本市行政区域内海洋牧场的规划建设、经营管理、生态保护和监督管理等相关活动。
本条例所称海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流等措施，构建或者修复海洋生物繁殖、生长、索饵、栖息或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。
本条例所称人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，在特定海域中人工投放的构筑物或者设施。
地域和事项 · 「本条例适用于本市行政区域内海洋牧场的规划建设、经营管理、生态保护和监督管理等相关活动。」
-/
def domain_639bd327ba7c_2 : Domain := ⟨"山东省", "青岛市", "海洋牧场的规划建设、经营管理、生态保护和监督管理等相关活动", false⟩
def check_639bd327ba7c_2 := route domain_639bd327ba7c_2
theorem rule_639bd327ba7c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_639bd327ba7c_2 p c fact other = .included ↔ territory domain_639bd327ba7c_2 p c ∧
    fact domain_639bd327ba7c_2.subject = .yes ∧ (domain_639bd327ba7c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_639bd327ba7c_2 p c fact other
example : check_639bd327ba7c_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_639bd327ba7c_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_639bd327ba7c_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第二十条　海洋牧场平台运营中，应当遵守下列规定：
（一）配备符合标准的船舶自动识别终端，正确显示号灯、号型；
（二）保持进出通道畅通，配备与其规模相适应的救生、消防、通信、定位、视频监控以及防漏电、防雷击等安全设施，且保持完好状态；
（三）建立日常维护保养、安全生产培训等制度，制定岗位安全操作规程，完善安全运营档案，定期排查安全隐患；
（四）在显著位置悬挂或者张贴安全须知、警示标牌，设置并适时开启夜间和大风、大雾、大浪等恶劣气象条件警示信号；
（五）配备垃圾分类回收设备设施，及时清理打捞平台周边垃圾；
（六）法律、法规规定的其他要求。
分项义务 · 「海洋牧场平台运营中，应当遵守下列规定：」
-/
def check_639bd327ba7c_20 := review .obligation 6
theorem rule_639bd327ba7c_20 (xs : List Item) :
    check_639bd327ba7c_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_639bd327ba7c_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_639bd327ba7c_20 (List.replicate 6 .yes) = .clear := by decide
example : check_639bd327ba7c_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_639bd327ba7c_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第二十一条　利用海洋牧场平台从事休闲经营活动，除遵守本条例第二十条规定外，还应当遵守下列规定：
（一）配备掌握救生、消防、通信、避碰等专业技能的人员，且符合最低安全配员要求；
（二）保持人员值守瞭望；
（三）建立临时登乘人员登离台账；
（四）实际承载人数不得超过船舶检验机构核定人数；
（五）法律、法规规定的其他要求。
分项义务 · 「利用海洋牧场平台从事休闲经营活动，除遵守本条例第二十条规定外，还应当遵守下列规定：」
-/
def check_639bd327ba7c_21 := review .obligation 5
theorem rule_639bd327ba7c_21 (xs : List Item) :
    check_639bd327ba7c_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_639bd327ba7c_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_639bd327ba7c_21 (List.replicate 5 .yes) = .clear := by decide
example : check_639bd327ba7c_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_639bd327ba7c_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第二十三条　海洋牧场平台临时登乘人员应当遵守下列规定：
（一）遵守安全管理制度和安全操作规程，服从平台管理人员管理，接受必要的安全检查；
（二）全程穿着符合标准的救生衣；
（三）不得携带易燃、易爆等危险物品；
（四）不得向海洋中丢弃垃圾或者倾倒污水；
（五）其他保护海洋环境、保障安全的规定。
分项义务 · 「海洋牧场平台临时登乘人员应当遵守下列规定：」
-/
def check_639bd327ba7c_23 := review .obligation 5
theorem rule_639bd327ba7c_23 (xs : List Item) :
    check_639bd327ba7c_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_639bd327ba7c_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_639bd327ba7c_23 (List.replicate 5 .yes) = .clear := by decide
example : check_639bd327ba7c_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_639bd327ba7c_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第十九条　燃气经营者不得实施下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批停业、歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）向地下室、半地下室、高层建筑等场所供应瓶装燃气；
（十一）为无危险货物运输资质的车辆装载瓶装燃气。
分项禁止 · 「燃气经营者不得实施下列行为：」
-/
def check_802428894222_19 := review .prohibition 11
theorem rule_802428894222_19 (xs : List Item) :
    check_802428894222_19 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_802428894222_19 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_802428894222_19 (List.replicate 11 .no) = .clear := by decide
example : check_802428894222_19 (List.replicate 11 .unknown) = .pending := by decide
example : check_802428894222_19 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第三十一条　燃气用户以及相关单位和个人不得实施下列行为：
（一）擅自操作公用燃气设施，盗用燃气；
（二）将燃气管道作为负重支架或者接地引线；
（三）从事危及户内燃气设施安全的装饰、装修活动；
（四）安装、使用不符合气源要求的燃气燃烧器具；
（五）擅自拆卸、安装、改装燃气计量装置和燃气设施；
（六）加热、摔、砸气瓶或者倒卧使用气瓶；
（七）擅自处置气瓶残液；
（八）在不具备安全条件的场所使用、储存燃气；
（九）转供燃气或者擅自改变管道燃气用途；
（十）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户以及相关单位和个人不得实施下列行为：」
-/
def check_802428894222_31 := review .prohibition 10
theorem rule_802428894222_31 (xs : List Item) :
    check_802428894222_31 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_802428894222_31 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_802428894222_31 (List.replicate 10 .no) = .clear := by decide
example : check_802428894222_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_802428894222_31 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第二条　本市行政区域内的物业管理以及相关监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过自行管理或者委托物业服务人的形式，对物业管理区域内的建筑物及其配套设施设备和相关场地进行维修、养护，管理、维护环境卫生和相关秩序的活动。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理以及相关监督管理活动，适用本条例。」
-/
def domain_8eaa158c8689_2 : Domain := ⟨"山东省", "青岛市", "的物业管理以及相关监督管理活动", false⟩
def check_8eaa158c8689_2 := route domain_8eaa158c8689_2
theorem rule_8eaa158c8689_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8eaa158c8689_2 p c fact other = .included ↔ territory domain_8eaa158c8689_2 p c ∧
    fact domain_8eaa158c8689_2.subject = .yes ∧ (domain_8eaa158c8689_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8eaa158c8689_2 p c fact other
example : check_8eaa158c8689_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_8eaa158c8689_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8eaa158c8689_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第十八条　业主在物业管理活动中，应当履行下列义务：
（一）遵守管理规约、业主大会议事规则；
（二）遵守物业管理区域物业使用、公共秩序和环境卫生维护以及突发事件应对等方面的制度；
（三）执行业主大会、业主委员会依法作出的决定；
（四）按时交纳物业费、房屋专项维修资金等费用；
（五）配合物业服务人实施物业管理；
（六）履行房屋安全使用责任；
（七）法律、法规规定的其他义务。
分项义务 · 「业主在物业管理活动中，应当履行下列义务：」
-/
def check_8eaa158c8689_18 := review .obligation 7
theorem rule_8eaa158c8689_18 (xs : List Item) :
    check_8eaa158c8689_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8eaa158c8689_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8eaa158c8689_18 (List.replicate 7 .yes) = .clear := by decide
example : check_8eaa158c8689_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_8eaa158c8689_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十二条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，向业主大会报告工作；
（二）执行业主大会的决定；
（三）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，督促业主支付物业费，监督和协助物业服务人履行物业服务合同；
（五）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（六）组织和监督房屋专项维修资金的筹集和使用；
（七）负责共有部分经营收益等共有资金的日常管理和使用；
（八）制作和保管会议记录、共有部分档案、会计凭证和账簿、财务报表等有关文件；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）拟订需要提交业主大会决定事项的方案；
（十一）法律、法规规定或者业主大会授予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_8eaa158c8689_32 := review .obligation 11
theorem rule_8eaa158c8689_32 (xs : List Item) :
    check_8eaa158c8689_32 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_8eaa158c8689_32 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_8eaa158c8689_32 (List.replicate 11 .yes) = .clear := by decide
example : check_8eaa158c8689_32 (List.replicate 11 .unknown) = .pending := by decide
example : check_8eaa158c8689_32 (List.replicate 10 .no) = .wrongCount := by decide

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文
第十四条　生猪实行定点屠宰，集中检疫制度。
生猪定点屠宰厂应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间以及生猪屠宰设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的肉品品质检验人员；
（五）有符合国家规定要求的检验设备、消毒设施以及符合环境保护要求的污染防治设施；
（六）有病害生猪及生猪产品无害化处理设施；
（七）依法取得动物防疫条件合格证。
生猪定点屠宰厂由市人民政府根据设置规划，组织畜牧兽医主管部门、环境保护主管部门以及其他有关部门，依照规定的条件进行审查，经征求省畜牧兽医主管部门的意见确定，并颁发生猪定点屠宰证书和生猪定点屠宰标志牌。
市人民政府应当将其确定的生猪定点屠宰厂名单及时向社会公布，并按照规定报省人民政府备案。
分项义务 · 「生猪定点屠宰厂应当具备下列条件：」
-/
def check_9e90c60df0fb_14 := review .obligation 7
theorem rule_9e90c60df0fb_14 (xs : List Item) :
    check_9e90c60df0fb_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9e90c60df0fb_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9e90c60df0fb_14 (List.replicate 7 .yes) = .clear := by decide
example : check_9e90c60df0fb_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_9e90c60df0fb_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文
第二条　在本市行政区域内的有关部门、单位协助税务机关实施税收征收，适用本条例。
地域和事项 · 「在本市行政区域内的有关部门、单位协助税务机关实施税收征收，适用本条例。」
-/
def domain_d320533aa587_2 : Domain := ⟨"山东省", "青岛市", "的有关部门、单位协助税务机关实施税收征收", false⟩
def check_d320533aa587_2 := route domain_d320533aa587_2
theorem rule_d320533aa587_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d320533aa587_2 p c fact other = .included ↔ territory domain_d320533aa587_2 p c ∧
    fact domain_d320533aa587_2.subject = .yes ∧ (domain_d320533aa587_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d320533aa587_2 p c fact other
example : check_d320533aa587_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_d320533aa587_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d320533aa587_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文
第二条　本条例适用于本市行政区域内的突发事件应对活动，包括突发事件的预防与应急准备、监测与预警、应急处置与事后恢复重建等。
地域和事项 · 「本条例适用于本市行政区域内的突发事件应对活动，包括突发事件的预防与应急准备、监测与预警、应急处置与事后恢复重建等。」
-/
def domain_4cd48f082797_2 : Domain := ⟨"山东省", "青岛市", "的突发事件应对活动，包括突发事件的预防与应急准备、监测与预警、应急处置与事后恢复重建等", false⟩
def check_4cd48f082797_2 := route domain_4cd48f082797_2
theorem rule_4cd48f082797_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4cd48f082797_2 p c fact other = .included ↔ territory domain_4cd48f082797_2 p c ∧
    fact domain_4cd48f082797_2.subject = .yes ∧ (domain_4cd48f082797_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4cd48f082797_2 p c fact other
example : check_4cd48f082797_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_4cd48f082797_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4cd48f082797_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文
第二条　本条例适用于本市行政区域内的红十字会工作以及其他相关活动。
地域和事项 · 「本条例适用于本市行政区域内的红十字会工作以及其他相关活动。」
-/
def domain_f178e0000861_2 : Domain := ⟨"山东省", "青岛市", "的红十字会工作以及其他相关活动", false⟩
def check_f178e0000861_2 := route domain_f178e0000861_2
theorem rule_f178e0000861_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f178e0000861_2 p c fact other = .included ↔ territory domain_f178e0000861_2 p c ∧
    fact domain_f178e0000861_2.subject = .yes ∧ (domain_f178e0000861_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f178e0000861_2 p c fact other
example : check_f178e0000861_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_f178e0000861_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f178e0000861_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文
第十一条　市、区（市）红十字会履行下列职责：
（一）开展救援、备灾救灾工作，建立红十字应急救援体系，建设救灾物资储备库，发展红十字救援队伍，参与自然灾害、事故灾难、公共卫生事件等突发事件的应急救援和灾后重建工作；
（二）开展应急救护培训，宣传、普及应急救护、防灾避险和卫生健康知识，提高群众自救互救能力；
（三）开展红十字人道救助工作，建立红十字人道救助体系，广泛动员社会力量，对突发事件中的伤病人员和其他受害者提供人道救助；
（四）参与、推动无偿献血的宣传动员、志愿服务和奖励激励工作；参与、推动遗体和人体器官（角膜）捐献的宣传动员、意愿登记、捐献见证、缅怀纪念、人道关怀等工作，加强人体器官（角膜）捐献组织网络、协调员队伍建设和管理；参与开展造血干细胞捐献的宣传动员、报名登记、捐献服务、奖励激励、人道关怀等工作；
（五）发展红十字志愿服务组织和志愿者，组织、指导红十字志愿服务组织和志愿者开展应急救援、应急救护、人道救助、养老服务等具有红十字特色的志愿服务活动；
（六）组织开展红十字青少年工作；
（七）宣传红十字运动基本知识和有关法律、法规；
（八）在上级红十字会的指导下，参加国际人道主义救援工作，参与同其他国家和地区红十字会和红新月会的合作，开展与上海合作组织成员国以及周边国家红十字会和红新月会的交流与合作；
（九）协助人民政府开展与其职责相关的其他人道主义服务活动。
分项义务 · 「市、区（市）红十字会履行下列职责：」
-/
def check_f178e0000861_11 := review .obligation 9
theorem rule_f178e0000861_11 (xs : List Item) :
    check_f178e0000861_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f178e0000861_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f178e0000861_11 (List.replicate 9 .yes) = .clear := by decide
example : check_f178e0000861_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_f178e0000861_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文
第二条　本市行政区域内职业教育及其相关活动，适用本条例。
本条例所称的职业学校包括高等职业学校、技师学院、中等职业学校（含普通中专、职业中专、成人中专，下同）和技工学校。
地域和事项 · 「本市行政区域内职业教育及其相关活动，适用本条例。」
-/
def domain_7b4a8b7eb0a5_2 : Domain := ⟨"山东省", "青岛市", "职业教育及其相关活动", false⟩
def check_7b4a8b7eb0a5_2 := route domain_7b4a8b7eb0a5_2
theorem rule_7b4a8b7eb0a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b4a8b7eb0a5_2 p c fact other = .included ↔ territory domain_7b4a8b7eb0a5_2 p c ∧
    fact domain_7b4a8b7eb0a5_2.subject = .yes ∧ (domain_7b4a8b7eb0a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b4a8b7eb0a5_2 p c fact other
example : check_7b4a8b7eb0a5_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_7b4a8b7eb0a5_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b4a8b7eb0a5_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第二十条　在胶州湾海域内，禁止下列行为：
（一）围海、填海；
（二）采挖砂石（因清淤和航道、河道疏浚需要除外）；
（三）从事筑池、网箱、浮筏等设施养殖；
（四）建设人工鱼礁。
分项禁止 · 「在胶州湾海域内，禁止下列行为：」
-/
def check_d42550b1628a_20 := review .prohibition 4
theorem rule_d42550b1628a_20 (xs : List Item) :
    check_d42550b1628a_20 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d42550b1628a_20 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d42550b1628a_20 (List.replicate 4 .no) = .clear := by decide
example : check_d42550b1628a_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_d42550b1628a_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第三十二条　在胶州湾保护范围内以及入胶州湾河流的河道管理范围两侧五百米内，禁止下列行为：
（一）新建或者扩建化学制浆造纸、化工、印染、电镀、电解、酿造、炼油、制革、有色金属冶炼、水泥、岸边冲滩拆船以及其他严重污染海洋环境的工业生产项目；
（二）新建或者扩建畜禽规模化养殖场；
（三）新建固体废物填埋场。
对不符合前款规定的已有项目，市和区（市）人民政府、经济功能区管理机构应当按照规划要求，逐步进行调整、搬迁。
分项禁止 · 「在胶州湾保护范围内以及入胶州湾河流的河道管理范围两侧五百米内，禁止下列行为：」
-/
def check_d42550b1628a_32 := review .prohibition 3
theorem rule_d42550b1628a_32 (xs : List Item) :
    check_d42550b1628a_32 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d42550b1628a_32 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d42550b1628a_32 (List.replicate 3 .no) = .clear := by decide
example : check_d42550b1628a_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_d42550b1628a_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第二十二条　城市、镇规划区内的违法建设，无法采取改正措施消除对规划实施的影响，又不能拆除的，由查处机关没收实物或者违法收入。
有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响又不能拆除的违法建设：
（一）拆除将影响合法建（构）筑物主体结构安全，或者影响相邻建筑安全，且无法采取结构安全措施的；
（二）受拆除技术条件和地理环境限制无法实施拆除的；
（三）拆除将对公共利益造成重大损害或者将严重损害无过错利害关系人合法权益的；
（四）法律、法规规定的其他无法拆除的情形。
前款规定的不能拆除的情形，查处机关应当委托第三方鉴定机构进行安全性鉴定或者组织专家进行论证。违法建（构）筑物不能拆除的认定情况，应当在违法建设现场或者查处机关网站向社会公示。
列举情形之一 · 「有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响又不能拆除的违法建设：」
-/
def check_c24146af72c0_22 := review .alternative 4
theorem rule_c24146af72c0_22 (xs : List Item) :
    check_c24146af72c0_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c24146af72c0_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c24146af72c0_22 (List.replicate 4 .no) = .clear := by decide
example : check_c24146af72c0_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_c24146af72c0_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文
第二十一条　有下列情形之一的，人民警察应予制止：
(一)举行集会、游行、示威未依法申请或申请未获许可的；
(二)未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行集会、游行、示威的；
(三)违反本规定第十二条、第十六条、第十八条、第十九条和第二十条规定的；
(四)在行进中出现危害公共安全或者严重破坏社会秩序情况的。
有前款所列情形之一，不听制止的，人民警察现场负责人有权命令解散。对拒不解散的，或者有其他违法犯罪行为的人，人民警察现场负责人有权依据国家有关规定决定采取必要手段强行驱散，并对拒不服从的人员强行带离现场或立即予以拘留。
列举情形之一 · 「有下列情形之一的，人民警察应予制止：」
-/
def check_17611a428358_21 := review .alternative 4
theorem rule_17611a428358_21 (xs : List Item) :
    check_17611a428358_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_17611a428358_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_17611a428358_21 (List.replicate 4 .no) = .clear := by decide
example : check_17611a428358_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_17611a428358_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文
第二十三条　在市人民代表大会会议期间，市人民代表大会财政经济委员会根据各代表团的审查意见，对预算草案及其报告、预算执行情况的报告进行审查，向大会主席团提出审查结果报告。每届市人民代表大会第一次会议期间，由大会计划预算审查委员会进行审查并提出审查结果报告。
审查结果报告应当包括下列内容：
（一）对上一年预算执行和落实市人民代表大会预算决议的情况，贯彻落实国家重大方针政策和决策部署情况作出评价；
（二）对本年度预算草案是否符合预算法的规定，是否贯彻落实国家重大方针政策和决策部署，是否可行作出评价；
（三）对市人民代表大会批准预算草案及其报告、预算执行情况的报告提出建议；
（四）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_b6efe121ab1a_23 := review .obligation 4
theorem rule_b6efe121ab1a_23 (xs : List Item) :
    check_b6efe121ab1a_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b6efe121ab1a_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b6efe121ab1a_23 (List.replicate 4 .yes) = .clear := by decide
example : check_b6efe121ab1a_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_b6efe121ab1a_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文
第四十四条　市人民代表大会财政经济委员会向市人民代表大会常务委员会提出关于市级决算草案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对本级决算的总体评价，是否批准市级决算的建议；
（二）预算执行中存在的主要问题；
（三）做好决算工作的意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_b6efe121ab1a_44 := review .obligation 3
theorem rule_b6efe121ab1a_44 (xs : List Item) :
    check_b6efe121ab1a_44 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b6efe121ab1a_44 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b6efe121ab1a_44 (List.replicate 3 .yes) = .clear := by decide
example : check_b6efe121ab1a_44 (List.replicate 3 .unknown) = .pending := by decide
example : check_b6efe121ab1a_44 (List.replicate 2 .no) = .wrongCount := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护以及相关管理活动。
本条例所称饮用水水源，是指通过公共供水系统，向城乡居民提供生活饮用水的地表水水源和地下水水源，包括集中式饮用水水源和分散式饮用水水源。
集中式饮用水水源，是指供水人口在一千人以上的在用、备用和规划水源。分散式饮用水水源，是指供水人口不足一千人的在用、备用和规划水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护以及相关管理活动。」
-/
def domain_018cd44129b4_2 : Domain := ⟨"山东省", "青岛市", "饮用水水源的保护以及相关管理活动", false⟩
def check_018cd44129b4_2 := route domain_018cd44129b4_2
theorem rule_018cd44129b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_018cd44129b4_2 p c fact other = .included ↔ territory domain_018cd44129b4_2 p c ∧
    fact domain_018cd44129b4_2.subject = .yes ∧ (domain_018cd44129b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_018cd44129b4_2 p c fact other
example : check_018cd44129b4_2 "山东省" "青岛市" (fun _ => .yes) .no = .included := by decide
example : check_018cd44129b4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_018cd44129b4_2 "山东省" "青岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
