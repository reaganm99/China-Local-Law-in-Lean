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

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文
第二条　本规定适用于本市行政区域内的优化营商环境工作。
地域和事项 · 「本规定适用于本市行政区域内的优化营商环境工作。」
-/
def domain_cb71a0211777_2 : Domain := ⟨"江西省", "鹰潭市", "的优化营商环境工作", false⟩
def check_cb71a0211777_2 := route domain_cb71a0211777_2
theorem rule_cb71a0211777_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb71a0211777_2 p c fact other = .included ↔ territory domain_cb71a0211777_2 p c ∧
    fact domain_cb71a0211777_2.subject = .yes ∧ (domain_cb71a0211777_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb71a0211777_2 p c fact other
example : check_cb71a0211777_2 "江西省" "鹰潭市" (fun _ => .yes) .no = .included := by decide
example : check_cb71a0211777_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb71a0211777_2 "江西省" "鹰潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第二条　本市行政区域内的文明行为促进活动及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规的规定，符合社会主义道德要求，践行社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动及其相关工作，适用本条例。」
-/
def domain_5847a1d72e0f_2 : Domain := ⟨"江西省", "鹰潭市", "的文明行为促进活动及其相关工作", false⟩
def check_5847a1d72e0f_2 := route domain_5847a1d72e0f_2
theorem rule_5847a1d72e0f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5847a1d72e0f_2 p c fact other = .included ↔ territory domain_5847a1d72e0f_2 p c ∧
    fact domain_5847a1d72e0f_2.subject = .yes ∧ (domain_5847a1d72e0f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5847a1d72e0f_2 p c fact other
example : check_5847a1d72e0f_2 "江西省" "鹰潭市" (fun _ => .yes) .no = .included := by decide
example : check_5847a1d72e0f_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5847a1d72e0f_2 "江西省" "鹰潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第九条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）衣着整洁，举止得体，用语文明，不大声喧哗，不躺卧公共座椅；
（二）等候服务时遵守秩序，不逾越等候线；
（三）在公园、广场等公共场所开展娱乐、宣传、健身等活动时，合理使用场地、设施、设备，避免干扰他人；
（四）在办公或者居民住宅区域，不产生影响他人正常工作和休息的噪声；
（五）遇到突发事件时，服从现场指挥，配合应急处置；
（六）维护公共场所秩序的其他文明行为规范。
分项义务 · 「在维护公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_9 := review .obligation 6
theorem rule_5847a1d72e0f_9 (xs : List Item) :
    check_5847a1d72e0f_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_9 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第十条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
（一）维护公共场所干净、整洁，分类投放垃圾，不在城镇街道、绿地等公共区域晾晒衣物；
（二）爱护和合理使用环境卫生设施，文明如厕，保持公共厕所卫生；
（三）在非禁止吸烟场所吸烟时合理避开他人，不乱扔烟头，不乱弹烟灰；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（五）饲养宠物采取必要的安全、卫生措施，不携带宠物（导盲犬除外）进入室内公共场所和公共交通工具；
（六）维护公共环境卫生的其他文明行为规范。
分项义务 · 「在维护公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_10 := review .obligation 6
theorem rule_5847a1d72e0f_10 (xs : List Item) :
    check_5847a1d72e0f_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_10 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第十一条　在维护邻里和睦方面，应当遵守下列文明行为规范：
（一）遵守村规民约、居民公约，做文明公民、文明业主；
（二）合理使用公共区域，不占用公共空间、公共绿地，不损坏公共设施；
（三）不得悬挂、摆放危害公共安全的物品；
（四）合理安排室内装修施工时间，控制家庭室内活动噪声，避免干扰他人正常生活；
（五）规范有序停放车辆，不乱拉电线给电动车辆充电；
（六）维护邻里和睦的其他文明行为规范。
分项义务 · 「在维护邻里和睦方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_11 := review .obligation 6
theorem rule_5847a1d72e0f_11 (xs : List Item) :
    check_5847a1d72e0f_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_11 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第十二条　在维护交通安全秩序方面，应当遵守下列文明行为规范：
（一）乘坐公共交通工具遵守乘车秩序，维护驾驶人安全驾驶，主动为老弱病残孕、怀抱婴幼儿等需要帮助的乘客让座；
（二）驾驶车辆低速通过积水路段，防止积水溅起妨碍他人，电动自行车驾乘人员佩戴安全头盔；
（三）车辆上下乘客时规范停靠，不妨碍他人通行；
（四）行人在人行道内行走，不随意横穿道路、跨越道路隔离设施；
（五）在出入口和拥堵缓行路段互相礼让，有序通行；
（六）维护交通安全秩序的其他文明行为规范。
分项义务 · 「在维护交通安全秩序方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_12 := review .obligation 6
theorem rule_5847a1d72e0f_12 (xs : List Item) :
    check_5847a1d72e0f_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_12 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第十三条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）文明互动，理性表达，弘扬正能量；
（二）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（三）尊重他人权利，拒绝网络暴力；
（四）不发布或者传播具有低俗、淫秽、暴力等内容的信息；
（五）尊重他人知识产权；
（六）维护网络文明的其他文明行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_13 := review .obligation 6
theorem rule_5847a1d72e0f_13 (xs : List Item) :
    check_5847a1d72e0f_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_13 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文
第十四条　在健康环保生活方面，应当遵守下列文明行为规范：
（一）低碳生活，节约资源，使用环保产品；
（二）绿色出行，优先使用非机动车或者公共交通工具出行；
（三）节约粮食，杜绝食品浪费，文明用餐，使用公筷公勺；
（四）节俭办婚事喜事，抵制高价彩礼，不攀比铺张；
（五）丧事简办，绿色殡葬，文明祭扫；
（六）健康环保生活的其他文明行为规范。
分项义务 · 「在健康环保生活方面，应当遵守下列文明行为规范：」
-/
def check_5847a1d72e0f_14 := review .obligation 6
theorem rule_5847a1d72e0f_14 (xs : List Item) :
    check_5847a1d72e0f_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5847a1d72e0f_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5847a1d72e0f_14 (List.replicate 6 .yes) = .clear := by decide
example : check_5847a1d72e0f_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_5847a1d72e0f_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文
第二条　本市行政区域内海绵城市的规划、建设、运行维护和管理等相关活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划、建设、运行维护和管理等相关活动，适用本条例。」
-/
def domain_d0f5bd8db979_2 : Domain := ⟨"江西省", "鹰潭市", "海绵城市的规划、建设、运行维护和管理等相关活动", false⟩
def check_d0f5bd8db979_2 := route domain_d0f5bd8db979_2
theorem rule_d0f5bd8db979_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0f5bd8db979_2 p c fact other = .included ↔ territory domain_d0f5bd8db979_2 p c ∧
    fact domain_d0f5bd8db979_2.subject = .yes ∧ (domain_d0f5bd8db979_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0f5bd8db979_2 p c fact other
example : check_d0f5bd8db979_2 "江西省" "鹰潭市" (fun _ => .yes) .no = .included := by decide
example : check_d0f5bd8db979_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0f5bd8db979_2 "江西省" "鹰潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第二条　本市行政区域内烟花爆竹的销售、燃放管理，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放管理，适用本条例。」
-/
def domain_da7cffb11d15_2 : Domain := ⟨"江西省", "鹰潭市", "烟花爆竹的销售、燃放管理", false⟩
def check_da7cffb11d15_2 := route domain_da7cffb11d15_2
theorem rule_da7cffb11d15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da7cffb11d15_2 p c fact other = .included ↔ territory domain_da7cffb11d15_2 p c ∧
    fact domain_da7cffb11d15_2.subject = .yes ∧ (domain_da7cffb11d15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da7cffb11d15_2 p c fact other
example : check_da7cffb11d15_2 "江西省" "鹰潭市" (fun _ => .yes) .no = .included := by decide
example : check_da7cffb11d15_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da7cffb11d15_2 "江西省" "鹰潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第九条　在禁止燃放烟花爆竹的区域、地点外燃放烟花爆竹，应当遵守下列规定：
（一）不得将点燃的烟花爆竹向人员、车辆、建（构）筑物、窨井等投射、抛掷；
（二）不得妨碍行人、车辆安全通行；
（三）不得在建筑物公共走廊、楼梯、屋顶等燃放烟花爆竹；
（四）不得以其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他成年人陪同。
分项义务 · 「在禁止燃放烟花爆竹的区域、地点外燃放烟花爆竹，应当遵守下列规定：」
-/
def check_da7cffb11d15_9 := review .obligation 4
theorem rule_da7cffb11d15_9 (xs : List Item) :
    check_da7cffb11d15_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_da7cffb11d15_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_da7cffb11d15_9 (List.replicate 4 .yes) = .clear := by decide
example : check_da7cffb11d15_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_da7cffb11d15_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文
第二条　在本市行政区域内从事耕地污染防治等活动，适用本办法。
地域和事项 · 「在本市行政区域内从事耕地污染防治等活动，适用本办法。」
-/
def domain_b9c1d544fdb0_2 : Domain := ⟨"江西省", "鹰潭市", "从事耕地污染防治等活动", false⟩
def check_b9c1d544fdb0_2 := route domain_b9c1d544fdb0_2
theorem rule_b9c1d544fdb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9c1d544fdb0_2 p c fact other = .included ↔ territory domain_b9c1d544fdb0_2 p c ∧
    fact domain_b9c1d544fdb0_2.subject = .yes ∧ (domain_b9c1d544fdb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9c1d544fdb0_2 p c fact other
example : check_b9c1d544fdb0_2 "江西省" "鹰潭市" (fun _ => .yes) .no = .included := by decide
example : check_b9c1d544fdb0_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9c1d544fdb0_2 "江西省" "鹰潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
