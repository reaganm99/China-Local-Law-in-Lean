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

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文
第二十六条　任何单位和个人不得实施下列行为：
（一）擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋；
（二）在公共设施上乱张贴、乱涂写、乱刻画、乱悬挂物件；
（三）在公共场所、乡村道路、农田草场倾倒渣土、垃圾，排放污水，堆放杂物，丢弃农药、化肥包装袋和农业废弃物、畜禽尸体；
（四）在公共场所、乡村道路打场晒粮，堆放粪便、秸秆、建筑材料等；
（五）向沟渠、河流、池塘、水库、湖泊等水体直接排放生活污水、粪便；
（六）在乡村饮用水源保护区修建畜禽养殖场、养殖小区；
（七）沿街乱放牲畜；
（八）露天焚烧农作物秸秆和田间杂草；
（九）其他影响乡村环境卫生的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_e4f296a0cd49_26 := review .prohibition 9
theorem rule_e4f296a0cd49_26 (xs : List Item) :
    check_e4f296a0cd49_26 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_e4f296a0cd49_26 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_e4f296a0cd49_26 (List.replicate 9 .no) = .clear := by decide
example : check_e4f296a0cd49_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_e4f296a0cd49_26 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文
第一条　本规定适用于本市行政区域内城镇居民住宅小区电动车停放充电消防安全管理工作。
地域和事项 · 「本规定适用于本市行政区域内城镇居民住宅小区电动车停放充电消防安全管理工作。」
-/
def domain_0e5ddd85cdab_1 : Domain := ⟨"新疆维吾尔自治区", "吐鲁番市", "城镇居民住宅小区电动车停放充电消防安全管理工作", false⟩
def check_0e5ddd85cdab_1 := route domain_0e5ddd85cdab_1
theorem rule_0e5ddd85cdab_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e5ddd85cdab_1 p c fact other = .included ↔ territory domain_0e5ddd85cdab_1 p c ∧
    fact domain_0e5ddd85cdab_1.subject = .yes ∧ (domain_0e5ddd85cdab_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e5ddd85cdab_1 p c fact other
example : check_0e5ddd85cdab_1 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .yes) .no = .included := by decide
example : check_0e5ddd85cdab_1 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e5ddd85cdab_1 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文
第七条　城镇居民住宅小区电动车集中充电设施经营者应当履行下列职责：
（一）设置电动车集中充电场所和充电设施应当符合有关标准和规范；
（二）配置符合要求的消防设施、可视监控设备等；
（三）落实消防安全管理主体责任，制定消防安全制度，加强日常检查、巡查；
（四）负责充电设施的维护检修，及时消除设施故障和火灾隐患，保证充电设施处于正常运行状态；
（五）设置醒目的消防安全警示标志，引导电动车规范充电；
（六）其他依法应当履行的消防安全职责。
分项义务 · 「城镇居民住宅小区电动车集中充电设施经营者应当履行下列职责：」
-/
def check_0e5ddd85cdab_7 := review .obligation 6
theorem rule_0e5ddd85cdab_7 (xs : List Item) :
    check_0e5ddd85cdab_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0e5ddd85cdab_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0e5ddd85cdab_7 (List.replicate 6 .yes) = .clear := by decide
example : check_0e5ddd85cdab_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_0e5ddd85cdab_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文
第二条　本规定适用于本市行政区域内婚丧事宜移风易俗工作。
地域和事项 · 「本规定适用于本市行政区域内婚丧事宜移风易俗工作。」
-/
def domain_80b63f73ca76_2 : Domain := ⟨"新疆维吾尔自治区", "吐鲁番市", "婚丧事宜移风易俗工作", false⟩
def check_80b63f73ca76_2 := route domain_80b63f73ca76_2
theorem rule_80b63f73ca76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80b63f73ca76_2 p c fact other = .included ↔ territory domain_80b63f73ca76_2 p c ∧
    fact domain_80b63f73ca76_2.subject = .yes ∧ (domain_80b63f73ca76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80b63f73ca76_2 p c fact other
example : check_80b63f73ca76_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .yes) .no = .included := by decide
example : check_80b63f73ca76_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80b63f73ca76_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_830dcdfbbb1d_2 : Domain := ⟨"新疆维吾尔自治区", "吐鲁番市", "文明行为促进工作", false⟩
def check_830dcdfbbb1d_2 := route domain_830dcdfbbb1d_2
theorem rule_830dcdfbbb1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_830dcdfbbb1d_2 p c fact other = .included ↔ territory domain_830dcdfbbb1d_2 p c ∧
    fact domain_830dcdfbbb1d_2.subject = .yes ∧ (domain_830dcdfbbb1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_830dcdfbbb1d_2 p c fact other
example : check_830dcdfbbb1d_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .yes) .no = .included := by decide
example : check_830dcdfbbb1d_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_830dcdfbbb1d_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第二条　在本市行政区域内从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动，适用本条例。」
-/
def domain_c22d4a6dd07b_2 : Domain := ⟨"新疆维吾尔自治区", "吐鲁番市", "从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动", false⟩
def check_c22d4a6dd07b_2 := route domain_c22d4a6dd07b_2
theorem rule_c22d4a6dd07b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c22d4a6dd07b_2 p c fact other = .included ↔ territory domain_c22d4a6dd07b_2 p c ∧
    fact domain_c22d4a6dd07b_2.subject = .yes ∧ (domain_c22d4a6dd07b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c22d4a6dd07b_2 p c fact other
example : check_c22d4a6dd07b_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .yes) .no = .included := by decide
example : check_c22d4a6dd07b_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c22d4a6dd07b_2 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第三条　在本市行政区域内从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动，适用本条例。」
-/
def domain_c22d4a6dd07b_3 : Domain := ⟨"新疆维吾尔自治区", "吐鲁番市", "从事葡萄种植，葡萄干加工、经营，提供相关服务及其管理等活动", false⟩
def check_c22d4a6dd07b_3 := route domain_c22d4a6dd07b_3
theorem rule_c22d4a6dd07b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c22d4a6dd07b_3 p c fact other = .included ↔ territory domain_c22d4a6dd07b_3 p c ∧
    fact domain_c22d4a6dd07b_3.subject = .yes ∧ (domain_c22d4a6dd07b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_c22d4a6dd07b_3 p c fact other
example : check_c22d4a6dd07b_3 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .yes) .no = .included := by decide
example : check_c22d4a6dd07b_3 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c22d4a6dd07b_3 "新疆维吾尔自治区" "吐鲁番市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第二十条　葡萄干集中交易市场经营管理者应当遵守下列规定：
（一）在地面铺垫隔层或者采取其他措施，避免葡萄干受到污染，并明确葡萄干经营者质量安全管理责任；
（二）登记并留存入场经营者的社会信用代码或者身份信息、葡萄干产地证明或者购货凭证、合格证明文件，对无法提供产地证明或者购货凭证、合格证明文件的，应当进行检验或者检测，检验检测合格的，方可进入市场；
（三）建立入场经营者档案，档案保存期限不少于经营者停止销售后6个月；
（四）定期对市场经营环境和条件进行检查；
（五）法律、法规规定应当遵守的其他规定。
分项义务 · 「葡萄干集中交易市场经营管理者应当遵守下列规定：」
-/
def check_c22d4a6dd07b_20 := review .obligation 5
theorem rule_c22d4a6dd07b_20 (xs : List Item) :
    check_c22d4a6dd07b_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c22d4a6dd07b_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c22d4a6dd07b_20 (List.replicate 5 .yes) = .clear := by decide
example : check_c22d4a6dd07b_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_c22d4a6dd07b_20 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
