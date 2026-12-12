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

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_f5e52353b555_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "优化营商环境工作", false⟩
def check_f5e52353b555_2 := route domain_f5e52353b555_2
theorem rule_f5e52353b555_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5e52353b555_2 p c fact other = .included ↔ territory domain_f5e52353b555_2 p c ∧
    fact domain_f5e52353b555_2.subject = .yes ∧ (domain_f5e52353b555_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5e52353b555_2 p c fact other
example : check_f5e52353b555_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_f5e52353b555_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5e52353b555_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文
第二条　本市行政区域内促进小米产业发展工作及相关活动，适用本条例。
本条例所称小米，包括谷子及其初级加工品。
地域和事项 · 「本市行政区域内促进小米产业发展工作及相关活动，适用本条例。」
-/
def domain_d2e50ce4c58f_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "促进小米产业发展工作及相关活动", false⟩
def check_d2e50ce4c58f_2 := route domain_d2e50ce4c58f_2
theorem rule_d2e50ce4c58f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2e50ce4c58f_2 p c fact other = .included ↔ territory domain_d2e50ce4c58f_2 p c ∧
    fact domain_d2e50ce4c58f_2.subject = .yes ∧ (domain_d2e50ce4c58f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2e50ce4c58f_2 p c fact other
example : check_d2e50ce4c58f_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_d2e50ce4c58f_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2e50ce4c58f_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文
第二十一条　任何单位和个人不得实施下列行为：
（一）未在指定的地点分类投放垃圾；
（二）随意堆放、抛撒、倾倒、填埋或者焚烧垃圾；
（三）在运输过程中丢弃、扬撒、遗漏垃圾；
（四）损坏、侵占垃圾收集、运输设施和场所，或者擅自关闭、闲置、拆除垃圾处置设施和场所；
（五）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_8447f03c27c9_21 := review .prohibition 5
theorem rule_8447f03c27c9_21 (xs : List Item) :
    check_8447f03c27c9_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_8447f03c27c9_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_8447f03c27c9_21 (List.replicate 5 .no) = .clear := by decide
example : check_8447f03c27c9_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_8447f03c27c9_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文
第二十五条　任何单位和个人不得实施下列行为：
（一）向公共场所、村庄街道、河道倾倒生活污水；
（二）通过渗井、渗坑等处理生活污水；
（三）损毁生活污水管网、处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_8447f03c27c9_25 := review .prohibition 4
theorem rule_8447f03c27c9_25 (xs : List Item) :
    check_8447f03c27c9_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8447f03c27c9_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8447f03c27c9_25 (List.replicate 4 .no) = .clear := by decide
example : check_8447f03c27c9_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_8447f03c27c9_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文
第三十三条　任何单位和个人不得实施下列行为：
（一）在村庄道路两侧堆放秸秆、畜禽粪便；
（二）随意丢弃、掩埋、焚烧病死畜禽；
（三）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_8447f03c27c9_33 := review .prohibition 3
theorem rule_8447f03c27c9_33 (xs : List Item) :
    check_8447f03c27c9_33 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_8447f03c27c9_33 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_8447f03c27c9_33 (List.replicate 3 .no) = .clear := by decide
example : check_8447f03c27c9_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_8447f03c27c9_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文
第二条　在本市行政区域内从事地下水保护、开发、利用、节约和管理及其相关活动，适用本条例。
本条例所称地下水，是指赋存于地表以下含水层中的水。
地域和事项 · 「在本市行政区域内从事地下水保护、开发、利用、节约和管理及其相关活动，适用本条例。」
-/
def domain_793c0398bb33_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "从事地下水保护、开发、利用、节约和管理及其相关活动", false⟩
def check_793c0398bb33_2 := route domain_793c0398bb33_2
theorem rule_793c0398bb33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_793c0398bb33_2 p c fact other = .included ↔ territory domain_793c0398bb33_2 p c ∧
    fact domain_793c0398bb33_2.subject = .yes ∧ (domain_793c0398bb33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_793c0398bb33_2 p c fact other
example : check_793c0398bb33_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_793c0398bb33_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_793c0398bb33_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第二条　本市行政区域内的供热规划、设计、建设、经营和用热及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内的供热规划、设计、建设、经营和用热及其管理活动，适用本条例。」
-/
def domain_8cfeb20a30c7_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "的供热规划、设计、建设、经营和用热及其管理活动", false⟩
def check_8cfeb20a30c7_2 := route domain_8cfeb20a30c7_2
theorem rule_8cfeb20a30c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8cfeb20a30c7_2 p c fact other = .included ↔ territory domain_8cfeb20a30c7_2 p c ∧
    fact domain_8cfeb20a30c7_2.subject = .yes ∧ (domain_8cfeb20a30c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8cfeb20a30c7_2 p c fact other
example : check_8cfeb20a30c7_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_8cfeb20a30c7_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8cfeb20a30c7_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第二十一条　供热企业不得实施下列行为：
（一）擅自推迟供热或者提前停热；
（二）拒不执行市、旗县区人民政府作出的提前或者延长供热的决定；
（三）正常供热条件下，间歇供热、低温运行，导致热用户室内温度不达标；
（四）其他未按照规定保障供热的行为。
分项禁止 · 「供热企业不得实施下列行为：」
-/
def check_8cfeb20a30c7_21 := review .prohibition 4
theorem rule_8cfeb20a30c7_21 (xs : List Item) :
    check_8cfeb20a30c7_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8cfeb20a30c7_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8cfeb20a30c7_21 (List.replicate 4 .no) = .clear := by decide
example : check_8cfeb20a30c7_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_8cfeb20a30c7_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第二十七条　热用户不得实施下列行为：
（一）擅自接入供热管网；
（二）擅自扩大用热面积或者改变用热性质；
（三）擅自改变室内供热系统；
（四）擅自在供热系统中加设循环泵；
（五）在供热设施上取用供热循环用水；
（六）将供热管道与生活用水管道相连通；
（七）其他影响供热设施正常运行的行为。
分项禁止 · 「热用户不得实施下列行为：」
-/
def check_8cfeb20a30c7_27 := review .prohibition 7
theorem rule_8cfeb20a30c7_27 (xs : List Item) :
    check_8cfeb20a30c7_27 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_8cfeb20a30c7_27 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_8cfeb20a30c7_27 (List.replicate 7 .no) = .clear := by decide
example : check_8cfeb20a30c7_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_8cfeb20a30c7_27 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文
第二条　本条例适用于本市行政区域内的扬尘污染防治工作。
地域和事项 · 「本条例适用于本市行政区域内的扬尘污染防治工作。」
-/
def domain_ae57c8ed8677_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "的扬尘污染防治工作", false⟩
def check_ae57c8ed8677_2 := route domain_ae57c8ed8677_2
theorem rule_ae57c8ed8677_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae57c8ed8677_2 p c fact other = .included ↔ territory domain_ae57c8ed8677_2 p c ∧
    fact domain_ae57c8ed8677_2.subject = .yes ∧ (domain_ae57c8ed8677_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae57c8ed8677_2 p c fact other
example : check_ae57c8ed8677_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_ae57c8ed8677_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae57c8ed8677_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，践行社会主义核心价值观，维护公序良俗，引领社会风尚，促进社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_ca1911cce052_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "的文明行为促进及其相关工作", false⟩
def check_ca1911cce052_2 := route domain_ca1911cce052_2
theorem rule_ca1911cce052_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca1911cce052_2 p c fact other = .included ↔ territory domain_ca1911cce052_2 p c ∧
    fact domain_ca1911cce052_2.subject = .yes ∧ (domain_ca1911cce052_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca1911cce052_2 p c fact other
example : check_ca1911cce052_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_ca1911cce052_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca1911cce052_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文
第二条　本市行政区域内的旅游活动、旅游经营服务和旅游市场管理，适用本条例。
地域和事项 · 「本市行政区域内的旅游活动、旅游经营服务和旅游市场管理，适用本条例。」
-/
def domain_d778c271d5ab_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "的旅游活动、旅游经营服务和旅游市场管理", false⟩
def check_d778c271d5ab_2 := route domain_d778c271d5ab_2
theorem rule_d778c271d5ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d778c271d5ab_2 p c fact other = .included ↔ territory domain_d778c271d5ab_2 p c ∧
    fact domain_d778c271d5ab_2.subject = .yes ∧ (domain_d778c271d5ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d778c271d5ab_2 p c fact other
example : check_d778c271d5ab_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_d778c271d5ab_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d778c271d5ab_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第二条　本市行政区域内电动车的生产、销售、租赁、维修、登记、道路通行、停放、充电及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动车的生产、销售、租赁、维修、登记、道路通行、停放、充电及其相关管理活动，适用本条例。」
-/
def domain_0519e3739ad1_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "电动车的生产、销售、租赁、维修、登记、道路通行、停放、充电及其相关管理活动", false⟩
def check_0519e3739ad1_2 := route domain_0519e3739ad1_2
theorem rule_0519e3739ad1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0519e3739ad1_2 p c fact other = .included ↔ territory domain_0519e3739ad1_2 p c ∧
    fact domain_0519e3739ad1_2.subject = .yes ∧ (domain_0519e3739ad1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0519e3739ad1_2 p c fact other
example : check_0519e3739ad1_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_0519e3739ad1_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0519e3739ad1_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第十八条　电动车载人载物应当遵守下列规定：
（一）十六周岁以上的未成年人驾驶电动自行车的不得载人，成年人驾驶电动自行车、电动摩托车和低速电动车的载人数不得超过车辆核定的载人数；
（二）电动车载物不得超过核定载质量，长、宽、高不得违反装载要求，不得遗撒、飘散载运物。
分项义务 · 「电动车载人载物应当遵守下列规定：」
-/
def check_0519e3739ad1_18 := review .obligation 2
theorem rule_0519e3739ad1_18 (xs : List Item) :
    check_0519e3739ad1_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_0519e3739ad1_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_0519e3739ad1_18 (List.replicate 2 .yes) = .clear := by decide
example : check_0519e3739ad1_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_0519e3739ad1_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第十九条　驾驶纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车上道路行驶，应当遵守有关法律、法规关于机动车通行的规定。
驾驶电动自行车、未纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车上道路行驶，应当遵守下列规定：
（一）在规定位置悬挂号牌并保持清晰、完整，不得故意遮挡、污损号牌，不得套用、挪用其他电动车号牌；
（二）电动自行车、没有驾驶室的电动摩托车和低速电动车驾驶人及乘坐人员应当按照规定佩戴安全头盔；
（三）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
（四）遵守通行路段、通行时间的管理规定；
（五）电动自行车在非机动车道行驶时，最高时速不得超过十五公里；
（六）转弯时应当减速慢行，礼让直行车辆和行人，有转向灯的，提前开启转向灯；行经人行横道时应当避让行人；
（七）驾驶电动自行车、电动二轮摩托车横过机动车道，应当下车推行；
（八）不得追逐竞驶、逆向行驶、斜穿道路；
（九）不得吸烟、饮食、使用手持电话或者其他电子通讯设备；
（十）不得牵引或者搭载动物，不得拖拽、牵挂载人载物装置；
（十一）醉酒后不得驾驶电动自行车；
（十二）饮酒或者醉酒后不得驾驶电动摩托车、低速电动车；
（十三）法律、法规规定的其他通行规定。
禁止驾驶拼装和影响安全驾驶的加装、改装电动车上道路行驶。
分项义务 · 「驾驶电动自行车、未纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车上道路行驶，应当遵守下列规定：」
-/
def check_0519e3739ad1_19 := review .obligation 13
theorem rule_0519e3739ad1_19 (xs : List Item) :
    check_0519e3739ad1_19 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0519e3739ad1_19 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0519e3739ad1_19 (List.replicate 13 .yes) = .clear := by decide
example : check_0519e3739ad1_19 (List.replicate 13 .unknown) = .pending := by decide
example : check_0519e3739ad1_19 (List.replicate 12 .no) = .wrongCount := by decide

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文
第二条　本市行政区域内的禁牧休牧和草畜平衡管理工作，适用本条例。
地域和事项 · 「本市行政区域内的禁牧休牧和草畜平衡管理工作，适用本条例。」
-/
def domain_eb9d6bd10dd5_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "的禁牧休牧和草畜平衡管理工作", false⟩
def check_eb9d6bd10dd5_2 := route domain_eb9d6bd10dd5_2
theorem rule_eb9d6bd10dd5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb9d6bd10dd5_2 p c fact other = .included ↔ territory domain_eb9d6bd10dd5_2 p c ∧
    fact domain_eb9d6bd10dd5_2.subject = .yes ∧ (domain_eb9d6bd10dd5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb9d6bd10dd5_2 p c fact other
example : check_eb9d6bd10dd5_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_eb9d6bd10dd5_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb9d6bd10dd5_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文
第二条　本市行政区域内森林草原防火期内森林草原防火区的森林、草原、林地、草地、耕地及其边缘的火灾预防，适用本条例。
地域和事项 · 「本市行政区域内森林草原防火期内森林草原防火区的森林、草原、林地、草地、耕地及其边缘的火灾预防，适用本条例。」
-/
def domain_467676a4929c_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "森林草原防火期内森林草原防火区的森林、草原、林地、草地、耕地及其边缘的火灾预防", false⟩
def check_467676a4929c_2 := route domain_467676a4929c_2
theorem rule_467676a4929c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_467676a4929c_2 p c fact other = .included ↔ territory domain_467676a4929c_2 p c ∧
    fact domain_467676a4929c_2.subject = .yes ∧ (domain_467676a4929c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_467676a4929c_2 p c fact other
example : check_467676a4929c_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_467676a4929c_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_467676a4929c_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文
第二条　本市行政区域内长城的保护、管理、研究和利用等活动，适用本条例。
本条例所称长城是指战国燕长城、秦长城、汉长城、金界壕等经过国务院、自治区文物主管部门认定公布的具备长城认定编码的长城点段，包括墙体、壕堑、界壕、单体建筑、关堡和相关设施等各类遗存。
长城保护范围和建设控制地带，按照自治区人民政府公布的范围执行。
地域和事项 · 「本市行政区域内长城的保护、管理、研究和利用等活动，适用本条例。」
-/
def domain_f87695877851_2 : Domain := ⟨"内蒙古自治区", "赤峰市", "长城的保护、管理、研究和利用等活动", false⟩
def check_f87695877851_2 := route domain_f87695877851_2
theorem rule_f87695877851_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f87695877851_2 p c fact other = .included ↔ territory domain_f87695877851_2 p c ∧
    fact domain_f87695877851_2.subject = .yes ∧ (domain_f87695877851_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f87695877851_2 p c fact other
example : check_f87695877851_2 "内蒙古自治区" "赤峰市" (fun _ => .yes) .no = .included := by decide
example : check_f87695877851_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f87695877851_2 "内蒙古自治区" "赤峰市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
