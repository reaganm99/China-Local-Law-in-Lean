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

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第六十三条　有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会明确要求进行清理的；
（二）法律、行政法规、省地方性法规制定、修改或者废止后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
列举情形之一 · 「有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：」
-/
def check_66e50e816a9c_63 := review .alternative 5
theorem rule_66e50e816a9c_63 (xs : List Item) :
    check_66e50e816a9c_63 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_66e50e816a9c_63 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_66e50e816a9c_63 (List.replicate 5 .no) = .clear := by decide
example : check_66e50e816a9c_63 (List.replicate 5 .unknown) = .pending := by decide
example : check_66e50e816a9c_63 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府（含开发区管委会、高新区管委会，下同）划定并公布的实行城市化管理区域的市容和环境卫生管理。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府（含开发区管委会、高新区管委会，下同）划定并公布的实行城市化管理区域的市容和环境卫生管理。」
-/
def domain_4ca2e7861668_2 : Domain := ⟨"辽宁省", "锦州市", "城市建成区以及市、县（市、区）人民政府（含开发区管委会、高新区管委会，下同）划定并公布的实行城市化管理区域的市容和环境卫生管理", false⟩
def check_4ca2e7861668_2 := route domain_4ca2e7861668_2
theorem rule_4ca2e7861668_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ca2e7861668_2 p c fact other = .included ↔ territory domain_4ca2e7861668_2 p c ∧
    fact domain_4ca2e7861668_2.subject = .yes ∧ (domain_4ca2e7861668_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ca2e7861668_2 p c fact other
example : check_4ca2e7861668_2 "辽宁省" "锦州市" (fun _ => .yes) .no = .included := by decide
example : check_4ca2e7861668_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ca2e7861668_2 "辽宁省" "锦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_83f7e081f7a3_2 : Domain := ⟨"辽宁省", "锦州市", "的文明行为促进工作", false⟩
def check_83f7e081f7a3_2 := route domain_83f7e081f7a3_2
theorem rule_83f7e081f7a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83f7e081f7a3_2 p c fact other = .included ↔ territory domain_83f7e081f7a3_2 p c ∧
    fact domain_83f7e081f7a3_2.subject = .yes ∧ (domain_83f7e081f7a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83f7e081f7a3_2 p c fact other
example : check_83f7e081f7a3_2 "辽宁省" "锦州市" (fun _ => .yes) .no = .included := by decide
example : check_83f7e081f7a3_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83f7e081f7a3_2 "辽宁省" "锦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文
第九条　管理责任人应当建立生活垃圾分类投放日常管理制度，并履行下列职责：
（一）开展生活垃圾分类知识宣传，在责任区内显著位置公示管理制度、投放指南等，指导生活垃圾投放人准确分类投放；
（二）设置生活垃圾分类收集容器并保持生活垃圾分类收集容器完好和整洁，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（三）监督责任区内生活垃圾分类投放行为，及时劝阻、制止翻拣、混合已分类投放的生活垃圾的行为，对不符合分类投放要求的行为予以劝阻，不听劝阻的，应当向有关部门报告；
（四）将已分类投放的生活垃圾交由具备条件的收运单位收集、运输，并与收运单位合理确定收运时间、地点、收集次数等；
（五）建立生活垃圾分类投放管理台账，记录责任区内产生的生活垃圾类别、数量、去向等情况；
（六）法律、法规规定的其他职责。
分项义务 · 「管理责任人应当建立生活垃圾分类投放日常管理制度，并履行下列职责：」
-/
def check_ca5b42bc3595_9 := review .obligation 6
theorem rule_ca5b42bc3595_9 (xs : List Item) :
    check_ca5b42bc3595_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca5b42bc3595_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca5b42bc3595_9 (List.replicate 6 .yes) = .clear := by decide
example : check_ca5b42bc3595_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca5b42bc3595_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文
第十一条　生活垃圾的分类收集、运输，应当遵守下列规定：
（一）配备符合要求的专用运输车辆以及人员，运输车辆有明显的垃圾分类标识；
（二）按照规定的时间、地点接收符合分类要求的生活垃圾，并按照规定运输至指定场所，不得将已分类投放的生活垃圾混合收集、运输；
（三）收集、运输过程中防止滴漏、扬尘等，不得沿途丢弃、遗撒生活垃圾；
（四）建立管理台账，记录生活垃圾来源、种类、数量、去向等；
（五）法律、法规的其他有关规定。
分项义务 · 「生活垃圾的分类收集、运输，应当遵守下列规定：」
-/
def check_ca5b42bc3595_11 := review .obligation 5
theorem rule_ca5b42bc3595_11 (xs : List Item) :
    check_ca5b42bc3595_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ca5b42bc3595_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ca5b42bc3595_11 (List.replicate 5 .yes) = .clear := by decide
example : check_ca5b42bc3595_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_ca5b42bc3595_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、通行以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、通行以及相关管理活动，适用本条例。」
-/
def domain_ffa451c7b02c_2 : Domain := ⟨"辽宁省", "锦州市", "电动自行车的生产、销售、登记、通行以及相关管理活动", false⟩
def check_ffa451c7b02c_2 := route domain_ffa451c7b02c_2
theorem rule_ffa451c7b02c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffa451c7b02c_2 p c fact other = .included ↔ territory domain_ffa451c7b02c_2 p c ∧
    fact domain_ffa451c7b02c_2.subject = .yes ∧ (domain_ffa451c7b02c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffa451c7b02c_2 p c fact other
example : check_ffa451c7b02c_2 "辽宁省" "锦州市" (fun _ => .yes) .no = .included := by decide
example : check_ffa451c7b02c_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffa451c7b02c_2 "辽宁省" "锦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文
第十二条　在道路上驾驶电动自行车应当遵守下列规定：
（一）服从交通警察的指挥；
（二）驾驶人、乘车人规范佩戴安全头盔；
（三）按照交通信号、交通标志指示通行；
（四）在非机动车道内行驶；在没有非机动车道的道路上，应当靠车行道的右侧行驶；
（五）在路段上横过机动车道时，下车推行；
（六）在有人行横道或者过街设施的路段横过道路时，从人行横道或者过街设施通过；
（七）不得醉酒驾驶；
（八）不得逆向行驶；
（九）不得以手持方式使用电话；
（十）不得牵引、攀扶车辆或者被其他车辆牵引；
（十一）不得双手离把；
（十二）不得扶身并行、互相追逐或者曲折竞驶；
（十三）载物高度从地面起不得超过1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米；
（十四）遵守交通管制规定；
（十五）其他道路通行管理的规定。
分项义务 · 「在道路上驾驶电动自行车应当遵守下列规定：」
-/
def check_ffa451c7b02c_12 := review .obligation 15
theorem rule_ffa451c7b02c_12 (xs : List Item) :
    check_ffa451c7b02c_12 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_ffa451c7b02c_12 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_ffa451c7b02c_12 (List.replicate 15 .yes) = .clear := by decide
example : check_ffa451c7b02c_12 (List.replicate 15 .unknown) = .pending := by decide
example : check_ffa451c7b02c_12 (List.replicate 14 .no) = .wrongCount := by decide

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文
第二条　本市行政区域内红色资源的保护与传承及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内红色资源的保护与传承及其相关活动，适用本条例。」
-/
def domain_5de7790272c4_2 : Domain := ⟨"辽宁省", "锦州市", "红色资源的保护与传承及其相关活动", false⟩
def check_5de7790272c4_2 := route domain_5de7790272c4_2
theorem rule_5de7790272c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5de7790272c4_2 p c fact other = .included ↔ territory domain_5de7790272c4_2 p c ∧
    fact domain_5de7790272c4_2.subject = .yes ∧ (domain_5de7790272c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5de7790272c4_2 p c fact other
example : check_5de7790272c4_2 "辽宁省" "锦州市" (fun _ => .yes) .no = .included := by decide
example : check_5de7790272c4_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5de7790272c4_2 "辽宁省" "锦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文
第七条　对城镇规划区内未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，无法采取改正措施消除对规划实施的影响，又不能拆除的，查处机关应当依法予以处罚。
有下列情形之一的，属于无法采取改正措施消除对规划实施的影响又不能拆除的违法建设：
（一）拆除将影响合法建（构）筑物主体结构安全，且无法采取结构安全措施的；
（二）现有拆除技术条件或者地理环境无法实施拆除的；
（三）实施拆除可能损害无过错利害关系人合法权益或者将对公共利益造成重大损害的；
（四）法律、法规规定的其他无法拆除的情形。
前款第一项规定不能拆除的情形，由查处机关根据所委托的具有相应建设工程设计或者建设工程质量检测资质单位的鉴定意见作出认定；第二项、第三项规定不能拆除的情形，由查处机关组织有关部门和专家认定。情况重大、复杂的，鉴定结论及专家认定结论作出后，报本级人民政府决定。
列举情形之一 · 「有下列情形之一的，属于无法采取改正措施消除对规划实施的影响又不能拆除的违法建设：」
-/
def check_51c1307cb046_7 := review .alternative 4
theorem rule_51c1307cb046_7 (xs : List Item) :
    check_51c1307cb046_7 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_51c1307cb046_7 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_51c1307cb046_7 (List.replicate 4 .no) = .clear := by decide
example : check_51c1307cb046_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_51c1307cb046_7 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
