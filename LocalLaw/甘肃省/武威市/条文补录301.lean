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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；
（五）坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（六）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（八）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_2655412843ea_3 := review .obligation 8
theorem rule_2655412843ea_3 (xs : List Item) :
    check_2655412843ea_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2655412843ea_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2655412843ea_3 (List.replicate 8 .yes) = .clear := by decide
example : check_2655412843ea_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_2655412843ea_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第十七条　起草的法规草案说明应当包括下列事项：
（一）立法的必要性、可行性；
（二）法规案的起草、论证和征求意见情况；
（三）解决的具体问题和补充细化上位法的内容；
（四）涉及合法性问题的相关意见；
（五）对涉及两个以上部门行政管理权限或者有分歧意见的其他重大问题的协调处理情况；
（六）法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况；
（七）应当向市人民代表大会或者常务委员会说明的其他重要问题。
分项义务 · 「起草的法规草案说明应当包括下列事项：」
-/
def check_2655412843ea_17 := review .obligation 7
theorem rule_2655412843ea_17 (xs : List Item) :
    check_2655412843ea_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2655412843ea_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2655412843ea_17 (List.replicate 7 .yes) = .clear := by decide
example : check_2655412843ea_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_2655412843ea_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第二十三条　绿化责任人应当履行下列职责：
（一）按照国家相关标准和技术规范实施浇灌、施肥、修剪、有害生物防治、绿化设施日常维护，并做好绿化废弃物处置；
（二）发现损害城市绿化行为的，及时劝阻、制止、报告城市绿化行政主管部门或者其他相关部门和单位；
（三）植物死亡的，及时予以补植；
（四）发现树木妨碍交通，危害建筑物、相关设施和人身安全的，及时采取措施消除安全隐患；
（五）在危险区域设置警示标识；
（六）建立养护管理档案；
（七）其他法定和约定的有关职责。
分项义务 · 「绿化责任人应当履行下列职责：」
-/
def check_4ab6886f219c_23 := review .obligation 7
theorem rule_4ab6886f219c_23 (xs : List Item) :
    check_4ab6886f219c_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4ab6886f219c_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4ab6886f219c_23 (List.replicate 7 .yes) = .clear := by decide
example : check_4ab6886f219c_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_4ab6886f219c_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第五十二条　鼓励餐饮服务项目使用清洁能源，排放油烟的餐饮服务项目应当遵守下列规定：
（一）按照规范设置餐饮业专用烟道，专用烟道排放口的高度和位置不得影响周围生活、工作环境；
（二）安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染；
（三）严禁封堵、改变专用烟道或者向城市地下管网排放油烟；
（四）法律、法规规定的其他要求。
分项义务 · 「鼓励餐饮服务项目使用清洁能源，排放油烟的餐饮服务项目应当遵守下列规定：」
-/
def check_ded606e038a1_52 := review .obligation 4
theorem rule_ded606e038a1_52 (xs : List Item) :
    check_ded606e038a1_52 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ded606e038a1_52 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ded606e038a1_52 (List.replicate 4 .yes) = .clear := by decide
example : check_ded606e038a1_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_ded606e038a1_52 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_1b3c8297760d_2 : Domain := ⟨"甘肃省", "武威市", "的文明行为促进工作", false⟩
def check_1b3c8297760d_2 := route domain_1b3c8297760d_2
theorem rule_1b3c8297760d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b3c8297760d_2 p c fact other = .included ↔ territory domain_1b3c8297760d_2 p c ∧
    fact domain_1b3c8297760d_2.subject = .yes ∧ (domain_1b3c8297760d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b3c8297760d_2 p c fact other
example : check_1b3c8297760d_2 "甘肃省" "武威市" (fun _ => .yes) .no = .included := by decide
example : check_1b3c8297760d_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b3c8297760d_2 "甘肃省" "武威市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文
第七条　市中心血站履行下列职责：
（一）按照省人民政府卫生健康主管部门的要求，在规定范围内开展献血者的招募、血液的采集与制备、临床用血供应以及医疗用血的业务指导等工作；
（二）承担供血区域范围内血液储存的质量控制；
（三）向社会公布采供血量、血液库存量、临床用血费用报销政策等信息；
（四）法律、法规规定的其他职责。
分项义务 · 「市中心血站履行下列职责：」
-/
def check_cffd34ff9a46_7 := review .obligation 4
theorem rule_cffd34ff9a46_7 (xs : List Item) :
    check_cffd34ff9a46_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cffd34ff9a46_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cffd34ff9a46_7 (List.replicate 4 .yes) = .clear := by decide
example : check_cffd34ff9a46_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_cffd34ff9a46_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文
第十二条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）保持制动器、喇叭、灯光以及夜间反光装置等安全设备性能符合安全技术标准；
（二）在规定位置悬挂号牌并保持清晰、完整，不得故意遮挡、污损号牌；
（三）驾驶人以及乘坐人员规范佩戴符合相关质量标准的安全头盔；
（四）行经人行横道时，减速行驶，遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路的，避让行人；
（五）进入环形路口时，按照交通信号指示方向行驶，并让已在路口内的车辆先行；
（六）在夜间或者遇有雨、雾、沙尘等低能见度情况行驶时，开启照明灯光，减速慢行；
（七）不得追逐竞驶、曲折竞驶、逆向行驶、在机动车辆之间穿插通行；
（八）不得有使用电子设备、接听手持电话等分散注意力、妨碍安全驾驶的行为；
（九）不得醉酒驾驶；
（十）法律、法规规定的其他通行规定。
驾驶电动摩托车和低速电动车上道路行驶，应当遵守有关法律、法规关于机动车通行的规定。
违反本条第一款第二项规定，驾驶未悬挂号牌的电动自行车上道路行驶的，或者故意遮挡、污损号牌的，由公安机关交通管理部门责令改正，并处五十元罚款。
违反本条第一款第三项规定，未按照规定佩戴安全头盔的，由公安机关交通管理部门责令改正；拒不改正的，处三十元罚款。
分项义务 · 「驾驶电动自行车上道路行驶，应当遵守下列规定：」
-/
def check_c4522fdc9e03_12 := review .obligation 10
theorem rule_c4522fdc9e03_12 (xs : List Item) :
    check_c4522fdc9e03_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c4522fdc9e03_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c4522fdc9e03_12 (List.replicate 10 .yes) = .clear := by decide
example : check_c4522fdc9e03_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_c4522fdc9e03_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文
第二条　在本市行政区域内从事土地沙化预防，沙化土地治理、利用及监督管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事土地沙化预防，沙化土地治理、利用及监督管理活动，适用本条例。」
-/
def domain_39c0eee88c4c_2 : Domain := ⟨"甘肃省", "武威市", "从事土地沙化预防，沙化土地治理、利用及监督管理活动", false⟩
def check_39c0eee88c4c_2 := route domain_39c0eee88c4c_2
theorem rule_39c0eee88c4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39c0eee88c4c_2 p c fact other = .included ↔ territory domain_39c0eee88c4c_2 p c ∧
    fact domain_39c0eee88c4c_2.subject = .yes ∧ (domain_39c0eee88c4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39c0eee88c4c_2 p c fact other
example : check_39c0eee88c4c_2 "甘肃省" "武威市" (fun _ => .yes) .no = .included := by decide
example : check_39c0eee88c4c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39c0eee88c4c_2 "甘肃省" "武威市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
