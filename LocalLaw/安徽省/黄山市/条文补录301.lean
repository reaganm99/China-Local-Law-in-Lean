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

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_8c9207a71c16_2 : Domain := ⟨"安徽省", "黄山市", "优化营商环境工作", false⟩
def check_8c9207a71c16_2 := route domain_8c9207a71c16_2
theorem rule_8c9207a71c16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c9207a71c16_2 p c fact other = .included ↔ territory domain_8c9207a71c16_2 p c ∧
    fact domain_8c9207a71c16_2.subject = .yes ∧ (domain_8c9207a71c16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c9207a71c16_2 p c fact other
example : check_8c9207a71c16_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_8c9207a71c16_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c9207a71c16_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第十八条　养犬人携带犬只外出应当遵守下列规定：
（一）为犬只束犬绳，犬绳长度不得超过1.5米，不得由无民事行为能力人牵引；
（二）即时清除犬只粪便；
（三）主动避让他人；
（四）乘坐电梯应当怀抱犬只、装入犬袋犬笼或者为犬只戴嘴套；
（五）不得乘坐公共汽车、轨道交通、营运客船等公共交通工具；
（六）不得进入机关、学校、幼儿园、医院、车站、机场、体育场馆、博物馆、图书馆、影剧院等公共场所；
（七）单位饲养的犬只，需要离开饲养场所的，应当装入犬笼。
其他场所的管理者可以决定其管理场所是否允许携带犬只进入。禁止进入的，应当设置明显的禁入标识。
携带犬只乘坐出租车、人力三轮车的，应当征得车辆驾驶员同意。
分项义务 · 「养犬人携带犬只外出应当遵守下列规定：」
-/
def check_1697c28ebab5_18 := review .obligation 7
theorem rule_1697c28ebab5_18 (xs : List Item) :
    check_1697c28ebab5_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1697c28ebab5_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1697c28ebab5_18 (List.replicate 7 .yes) = .clear := by decide
example : check_1697c28ebab5_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_1697c28ebab5_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二条　本条例适用于本市行政区域内农药经营、使用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内农药经营、使用及其监督管理活动。」
-/
def domain_d8cbff785e51_2 : Domain := ⟨"安徽省", "黄山市", "农药经营、使用及其监督管理活动", false⟩
def check_d8cbff785e51_2 := route domain_d8cbff785e51_2
theorem rule_d8cbff785e51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8cbff785e51_2 p c fact other = .included ↔ territory domain_d8cbff785e51_2 p c ∧
    fact domain_d8cbff785e51_2.subject = .yes ∧ (domain_d8cbff785e51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8cbff785e51_2 p c fact other
example : check_d8cbff785e51_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_d8cbff785e51_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8cbff785e51_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文
第二条　本条例适用于本市行政区域内制止餐饮浪费行为及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内制止餐饮浪费行为及其监督管理活动。」
-/
def domain_68630ddc37b0_2 : Domain := ⟨"安徽省", "黄山市", "制止餐饮浪费行为及其监督管理活动", false⟩
def check_68630ddc37b0_2 := route domain_68630ddc37b0_2
theorem rule_68630ddc37b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68630ddc37b0_2 p c fact other = .included ↔ territory domain_68630ddc37b0_2 p c ∧
    fact domain_68630ddc37b0_2.subject = .yes ∧ (domain_68630ddc37b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68630ddc37b0_2 p c fact other
example : check_68630ddc37b0_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_68630ddc37b0_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68630ddc37b0_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文
第十二条　在屯溪老街保护范围内从事建设活动，应当符合保护规划的要求。不得实施下列行为：
（一）新建损害传统风貌的建筑物、构筑物和其他设施；
（二）损毁保护规划确定保护的建筑物、构筑物和其他设施；
（三）进行改变原风貌的维修、装饰；
（四）损毁属于非物质文化遗产组成部分的实物和场所；
（五）其他破坏传统格局和历史风貌的行为。
分项禁止 · 「不得实施下列行为：」
-/
def check_0a4f9a15755d_12 := review .prohibition 5
theorem rule_0a4f9a15755d_12 (xs : List Item) :
    check_0a4f9a15755d_12 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_0a4f9a15755d_12 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_0a4f9a15755d_12 (List.replicate 5 .no) = .clear := by decide
example : check_0a4f9a15755d_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_0a4f9a15755d_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文
第十条　古建筑保护责任人应当履行下列义务：
（一）对古建筑进行日常维护、维修；
（二）落实古建筑防火、防虫、防盗等安全措施；
（三）接受文物、消防等有关部门的监管、指导和培训；
（四）其他依法或者依据约定应当履行的保护义务。
分项义务 · 「古建筑保护责任人应当履行下列义务：」
-/
def check_3fbcb742542d_10 := review .obligation 4
theorem rule_3fbcb742542d_10 (xs : List Item) :
    check_3fbcb742542d_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3fbcb742542d_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3fbcb742542d_10 (List.replicate 4 .yes) = .clear := by decide
example : check_3fbcb742542d_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_3fbcb742542d_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文
第二条　本条例适用于本市行政区域内徽州文书档案的收集、保护、利用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内徽州文书档案的收集、保护、利用及其监督管理活动。」
-/
def domain_29a86f92f04e_2 : Domain := ⟨"安徽省", "黄山市", "徽州文书档案的收集、保护、利用及其监督管理活动", false⟩
def check_29a86f92f04e_2 := route domain_29a86f92f04e_2
theorem rule_29a86f92f04e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29a86f92f04e_2 p c fact other = .included ↔ territory domain_29a86f92f04e_2 p c ∧
    fact domain_29a86f92f04e_2.subject = .yes ∧ (domain_29a86f92f04e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29a86f92f04e_2 p c fact other
example : check_29a86f92f04e_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_29a86f92f04e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29a86f92f04e_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_96bf4bd3dc1d_2 : Domain := ⟨"安徽省", "黄山市", "的文明行为促进工作", false⟩
def check_96bf4bd3dc1d_2 := route domain_96bf4bd3dc1d_2
theorem rule_96bf4bd3dc1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96bf4bd3dc1d_2 p c fact other = .included ↔ territory domain_96bf4bd3dc1d_2 p c ∧
    fact domain_96bf4bd3dc1d_2.subject = .yes ∧ (domain_96bf4bd3dc1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96bf4bd3dc1d_2 p c fact other
example : check_96bf4bd3dc1d_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_96bf4bd3dc1d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96bf4bd3dc1d_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第十五条　公民在公共场所不得有下列行为：
（一）随地吐痰、便溺，乱扔果皮、烟头、纸屑等废弃物，焚烧垃圾、冥纸，抛洒祭祀物品；
（二）违反规定倾倒污水、垃圾、粪便；
（三）在禁、限区域内违反规定燃放烟花爆竹；
（四）在人民政府依法划定的城区河道、湖泊等禁止和限制水体内洗涤、游泳、垂钓；
（五）组织集会、娱乐、广场舞、商业展销等活动时，不合理选择时间、控制音量，干扰他人正常生活、工作和学习。
在已竣工交付使用的住宅楼进行室内装修活动，不遵守限制作业时间，或者没有采取其他有效措施，以减轻、避免对周围居民造成环境噪声污染。
分项禁止 · 「公民在公共场所不得有下列行为：」
-/
def check_96bf4bd3dc1d_15 := review .prohibition 5
theorem rule_96bf4bd3dc1d_15 (xs : List Item) :
    check_96bf4bd3dc1d_15 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_96bf4bd3dc1d_15 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_96bf4bd3dc1d_15 (List.replicate 5 .no) = .clear := by decide
example : check_96bf4bd3dc1d_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_96bf4bd3dc1d_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文
第二条　本条例适用于本市行政区域内松材线虫病的预防、治理和松科植物及其制品的检疫等活动。
地域和事项 · 「本条例适用于本市行政区域内松材线虫病的预防、治理和松科植物及其制品的检疫等活动。」
-/
def domain_664bf67f0ee1_2 : Domain := ⟨"安徽省", "黄山市", "松材线虫病的预防、治理和松科植物及其制品的检疫等活动", false⟩
def check_664bf67f0ee1_2 := route domain_664bf67f0ee1_2
theorem rule_664bf67f0ee1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_664bf67f0ee1_2 p c fact other = .included ↔ territory domain_664bf67f0ee1_2 p c ∧
    fact domain_664bf67f0ee1_2.subject = .yes ∧ (domain_664bf67f0ee1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_664bf67f0ee1_2 p c fact other
example : check_664bf67f0ee1_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_664bf67f0ee1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_664bf67f0ee1_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文
第二条　本条例适用于本市行政区域内民宿促进、经营和监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内民宿促进、经营和监督管理等活动。」
-/
def domain_2b9aee0fd7bf_2 : Domain := ⟨"安徽省", "黄山市", "民宿促进、经营和监督管理等活动", false⟩
def check_2b9aee0fd7bf_2 := route domain_2b9aee0fd7bf_2
theorem rule_2b9aee0fd7bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b9aee0fd7bf_2 p c fact other = .included ↔ territory domain_2b9aee0fd7bf_2 p c ∧
    fact domain_2b9aee0fd7bf_2.subject = .yes ∧ (domain_2b9aee0fd7bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b9aee0fd7bf_2 p c fact other
example : check_2b9aee0fd7bf_2 "安徽省" "黄山市" (fun _ => .yes) .no = .included := by decide
example : check_2b9aee0fd7bf_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b9aee0fd7bf_2 "安徽省" "黄山市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
