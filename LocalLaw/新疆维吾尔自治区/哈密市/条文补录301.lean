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

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第十九条　个人办理养犬登记应当提交下列材料：
（一）居民身份证明；
（二）房产证明或者房屋租赁证明；
（三）犬只的狂犬病免疫证明。
分项义务 · 「个人办理养犬登记应当提交下列材料：」
-/
def check_057c25c95265_19 := review .obligation 3
theorem rule_057c25c95265_19 (xs : List Item) :
    check_057c25c95265_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_057c25c95265_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_057c25c95265_19 (List.replicate 3 .yes) = .clear := by decide
example : check_057c25c95265_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_057c25c95265_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第二十条　单位办理养犬登记应当提交下列材料：
（一）单位主体资格证明、法定代表人的身份证明；
（二）养犬管理制度；
（三）单位饲养犬只的场所证明；
（四）犬只的狂犬病免疫证明。
分项义务 · 「单位办理养犬登记应当提交下列材料：」
-/
def check_057c25c95265_20 := review .obligation 4
theorem rule_057c25c95265_20 (xs : List Item) :
    check_057c25c95265_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_057c25c95265_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_057c25c95265_20 (List.replicate 4 .yes) = .clear := by decide
example : check_057c25c95265_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_057c25c95265_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文
第二条　本市行政区域内历史文化遗产的保护、利用及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内历史文化遗产的保护、利用及其管理活动，适用本条例。」
-/
def domain_982e49a788dd_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "历史文化遗产的保护、利用及其管理活动", false⟩
def check_982e49a788dd_2 := route domain_982e49a788dd_2
theorem rule_982e49a788dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_982e49a788dd_2 p c fact other = .included ↔ territory domain_982e49a788dd_2 p c ∧
    fact domain_982e49a788dd_2.subject = .yes ∧ (domain_982e49a788dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_982e49a788dd_2 p c fact other
example : check_982e49a788dd_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_982e49a788dd_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_982e49a788dd_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第二条　在本市行政区域内从事城市供热规划、建设、经营、管理、服务和用热等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事城市供热规划、建设、经营、管理、服务和用热等活动，适用本条例。」
-/
def domain_6b3f4aedbbce_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "从事城市供热规划、建设、经营、管理、服务和用热等活动", false⟩
def check_6b3f4aedbbce_2 := route domain_6b3f4aedbbce_2
theorem rule_6b3f4aedbbce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b3f4aedbbce_2 p c fact other = .included ↔ territory domain_6b3f4aedbbce_2 p c ∧
    fact domain_6b3f4aedbbce_2.subject = .yes ∧ (domain_6b3f4aedbbce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b3f4aedbbce_2 p c fact other
example : check_6b3f4aedbbce_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_6b3f4aedbbce_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b3f4aedbbce_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第三十三条　在供热设施安全保护范围内， 不得实施下列行为：
（一）违反城市供热专项规划修建建筑物、构筑物及其他设施；
（二）堆放易燃易爆物品，或者倾倒、排放腐蚀性液体、气体；
（三）开沟挖渠、挖坑取土、钻孔或者种植深根植物；
（四）违反国家和自治区有关技术标准、规范进行勘察、施工等建设活动；
（五）其他影响供热设施安全的行为。
分项禁止 · 「在供热设施安全保护范围内，不得实施下列行为：」
-/
def check_6b3f4aedbbce_33 := review .prohibition 5
theorem rule_6b3f4aedbbce_33 (xs : List Item) :
    check_6b3f4aedbbce_33 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6b3f4aedbbce_33 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6b3f4aedbbce_33 (List.replicate 5 .no) = .clear := by decide
example : check_6b3f4aedbbce_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b3f4aedbbce_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文
第二条　本条例适用于本市行政区域内的城市更新活动及其监督管理。
本条例所称城市更新，是指对具体的区域实施城市空间形态和功能可持续改善的建设和管理活动，具体包括：
（一）既有建筑安全隐患整治；
（二）既有建筑改造利用；
（三）城镇老旧小区改造；
（四）完整居住社区建设；
（五）城中村改造；
（六）老旧街区、老旧厂区更新改造；
（七）城市功能完善；
（八）城市基础设施建设改造；
（九）城市基础设施生命线安全工程建设；
（十）城市道路交通优化；
（十一）城市生态环境修复；
（十二）城市历史文化保护传承；
（十三）城市数字化、智慧化提升；
（十四）国家、自治区和本市确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新活动及其监督管理。」
-/
def domain_cf8fad24ff9a_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "的城市更新活动及其监督管理", false⟩
def check_cf8fad24ff9a_2 := route domain_cf8fad24ff9a_2
theorem rule_cf8fad24ff9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf8fad24ff9a_2 p c fact other = .included ↔ territory domain_cf8fad24ff9a_2 p c ∧
    fact domain_cf8fad24ff9a_2.subject = .yes ∧ (domain_cf8fad24ff9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf8fad24ff9a_2 p c fact other
example : check_cf8fad24ff9a_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_cf8fad24ff9a_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf8fad24ff9a_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文
第二条　本条例适用于本市行政区域内的居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内的居家养老服务及其监督管理工作。」
-/
def domain_794d13e6434f_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "的居家养老服务及其监督管理工作", false⟩
def check_794d13e6434f_2 := route domain_794d13e6434f_2
theorem rule_794d13e6434f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_794d13e6434f_2 p c fact other = .included ↔ territory domain_794d13e6434f_2 p c ∧
    fact domain_794d13e6434f_2.subject = .yes ∧ (domain_794d13e6434f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_794d13e6434f_2 p c fact other
example : check_794d13e6434f_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_794d13e6434f_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_794d13e6434f_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文
第六条　市、区（县）人民政府领导本行政区域内的居家养老服务工作，履行下列职责：
（一）将居家养老服务工作纳入本区域国民经济和社会发展规划；
（二）完善与居家养老相关的社会保障制度；
（三）将居家养老事业经费列入财政预算，建立与老年人口自然增长和经济社会发展水平相适应的财政保障机制；
（四）制定并落实政府购买服务、经费补贴等扶持政策，培育居家养老服务承接主体；
（五）统筹协调居家养老服务工作，明确各相关部门的职责、任务，完善工作机制，加强监督检查和绩效考核；
（六）其他应当依法履行的职责。
分项义务 · 「市、区（县）人民政府领导本行政区域内的居家养老服务工作，履行下列职责：」
-/
def check_794d13e6434f_6 := review .obligation 6
theorem rule_794d13e6434f_6 (xs : List Item) :
    check_794d13e6434f_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_794d13e6434f_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_794d13e6434f_6 (List.replicate 6 .yes) = .clear := by decide
example : check_794d13e6434f_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_794d13e6434f_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文
第十三条　公民应当爱护公共环境，不得实施下列行为：
（一）在住宅小区公共区域随意堆放物品；
（二）占用消防通道、盲道停车；
（三）在公共绿地随意采摘花木、踩踏草坪或者损毁绿化设施；
（四）随地便溺、吐痰，乱扔果皮、纸屑、烟蒂等废弃物；
（五）在建（构）筑物、市政公用设施和树木上涂写、刻画或者违法张贴、悬挂商业性广告；
（六）乱倒垃圾、粪便，焚烧树叶或者垃圾等产生烟尘污染的物质；
（七）在医院、图书馆、博物馆、影剧院等需要保持安静的公共场所喧哗；
（八）在禁止吸烟区域吸烟；
（九）违反规定燃放烟花爆竹。
分项禁止 · 「公民应当爱护公共环境，不得实施下列行为：」
-/
def check_6dfdd79723ff_13 := review .prohibition 9
theorem rule_6dfdd79723ff_13 (xs : List Item) :
    check_6dfdd79723ff_13 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_6dfdd79723ff_13 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_6dfdd79723ff_13 (List.replicate 9 .no) = .clear := by decide
example : check_6dfdd79723ff_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_6dfdd79723ff_13 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第二条　本市行政区域内水资源节约保护、开发利用及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内水资源节约保护、开发利用及其相关管理活动，适用本条例。」
-/
def domain_e74a124d20f1_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "水资源节约保护、开发利用及其相关管理活动", false⟩
def check_e74a124d20f1_2 := route domain_e74a124d20f1_2
theorem rule_e74a124d20f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e74a124d20f1_2 p c fact other = .included ↔ territory domain_e74a124d20f1_2 p c ∧
    fact domain_e74a124d20f1_2.subject = .yes ∧ (domain_e74a124d20f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e74a124d20f1_2 p c fact other
example : check_e74a124d20f1_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_e74a124d20f1_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e74a124d20f1_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第十九条　在地下水严重超采区，水行政部门应当采取下列措施：
（一）国有开发土地用水逐步核减用水指标，不能满足农业灌溉用水需要的，实行自然退地；
（二）改变机电井原有用途用于农业灌溉的，予以关停。
分项义务 · 「在地下水严重超采区，水行政部门应当采取下列措施：」
-/
def check_e74a124d20f1_19 := review .obligation 2
theorem rule_e74a124d20f1_19 (xs : List Item) :
    check_e74a124d20f1_19 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e74a124d20f1_19 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e74a124d20f1_19 (List.replicate 2 .yes) = .clear := by decide
example : check_e74a124d20f1_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_e74a124d20f1_19 (List.replicate 1 .no) = .wrongCount := by decide

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文
第二条　本市行政区域内的经营主体政务服务工作，适用本条例。
地域和事项 · 「本市行政区域内的经营主体政务服务工作，适用本条例。」
-/
def domain_b0f68332bc60_2 : Domain := ⟨"新疆维吾尔自治区", "哈密市", "的经营主体政务服务工作", false⟩
def check_b0f68332bc60_2 := route domain_b0f68332bc60_2
theorem rule_b0f68332bc60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0f68332bc60_2 p c fact other = .included ↔ territory domain_b0f68332bc60_2 p c ∧
    fact domain_b0f68332bc60_2.subject = .yes ∧ (domain_b0f68332bc60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0f68332bc60_2 p c fact other
example : check_b0f68332bc60_2 "新疆维吾尔自治区" "哈密市" (fun _ => .yes) .no = .included := by decide
example : check_b0f68332bc60_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0f68332bc60_2 "新疆维吾尔自治区" "哈密市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
