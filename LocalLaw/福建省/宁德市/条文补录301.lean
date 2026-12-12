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

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文
第二条　本市行政区域内城市规划区停车场的规划、建设、使用和管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市规划区停车场的规划、建设、使用和管理活动，适用本条例。」
-/
def domain_9fa9361329b2_2 : Domain := ⟨"福建省", "宁德市", "城市规划区停车场的规划、建设、使用和管理活动", false⟩
def check_9fa9361329b2_2 := route domain_9fa9361329b2_2
theorem rule_9fa9361329b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fa9361329b2_2 p c fact other = .included ↔ territory domain_9fa9361329b2_2 p c ∧
    fact domain_9fa9361329b2_2.subject = .yes ∧ (domain_9fa9361329b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fa9361329b2_2 p c fact other
example : check_9fa9361329b2_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_9fa9361329b2_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fa9361329b2_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文
第二十一条　机动车停放者应当遵守下列规定：
（一）遵守停车场的管理制度，服从工作人员的指挥，在划定的车位内按照标示有序停放车辆；
（二）不得在消防通道、人行通道、停车场出入口停放车辆，不得影响消防设施的使用；
（三）在收费停车场停放车辆的，按照规定支付停车服务费；
（四）法律、法规规定的其他义务。
分项义务 · 「机动车停放者应当遵守下列规定：」
-/
def check_9fa9361329b2_21 := review .obligation 4
theorem rule_9fa9361329b2_21 (xs : List Item) :
    check_9fa9361329b2_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9fa9361329b2_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9fa9361329b2_21 (List.replicate 4 .yes) = .clear := by decide
example : check_9fa9361329b2_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_9fa9361329b2_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第二条　本条例适用于本市行政区域内的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域。」
-/
def domain_1afae8ff2aa6_2 : Domain := ⟨"福建省", "宁德市", "的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域", false⟩
def check_1afae8ff2aa6_2 := route domain_1afae8ff2aa6_2
theorem rule_1afae8ff2aa6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1afae8ff2aa6_2 p c fact other = .included ↔ territory domain_1afae8ff2aa6_2 p c ∧
    fact domain_1afae8ff2aa6_2.subject = .yes ∧ (domain_1afae8ff2aa6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1afae8ff2aa6_2 p c fact other
example : check_1afae8ff2aa6_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_1afae8ff2aa6_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1afae8ff2aa6_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第十条　市容和环境卫生责任人应当遵守下列规定：
（一）保持责任区内市容整洁，不得违反规定实施搭建、堆放、设摊、停车、张贴、涂写、刻画、吊挂等行为；
（二）保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水等现象；
（三）按照规定设置环境卫生设施，保持整洁、完好；
（四）法律、法规规定的其他市容和环境卫生责任。
市容和环境卫生责任人对责任区内他人违反市容和环境卫生管理规定的行为，应当劝阻、制止；劝阻、制止无效的，应当向城市管理主管部门报告。
分项义务 · 「市容和环境卫生责任人应当遵守下列规定：」
-/
def check_1afae8ff2aa6_10 := review .obligation 4
theorem rule_1afae8ff2aa6_10 (xs : List Item) :
    check_1afae8ff2aa6_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1afae8ff2aa6_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1afae8ff2aa6_10 (List.replicate 4 .yes) = .clear := by decide
example : check_1afae8ff2aa6_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_1afae8ff2aa6_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第十二条　建（构）筑物的容貌应当符合下列规定：
（一）建（构）筑物外形保持完好、整洁，未经批准，不得擅自改变原建（构）筑物外立面；
（二）新建、扩建、改建的建（构）筑物的造型、装饰等应当与所在区域环境相协调，阳台、护栏、防盗窗（门）、空调外机等设施宜统一规范设置；
（三）主要街道的临街建（构）筑物的阳台、窗外和屋顶，不得堆放、吊挂有碍市容的物品；
（四）主要街道和重点区域建（构）筑物的外立面出现破残、污损，所有者、管理者或者使用者应当及时清洗和整修。
主要街道和重点区域的范围，由所在地的县（市、区）人民政府确定并公布。
分项义务 · 「建（构）筑物的容貌应当符合下列规定：」
-/
def check_1afae8ff2aa6_12 := review .obligation 4
theorem rule_1afae8ff2aa6_12 (xs : List Item) :
    check_1afae8ff2aa6_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1afae8ff2aa6_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1afae8ff2aa6_12 (List.replicate 4 .yes) = .clear := by decide
example : check_1afae8ff2aa6_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_1afae8ff2aa6_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第二条　本市行政区域内公办和民办幼儿园的规划建设，适用本条例。
地域和事项 · 「本市行政区域内公办和民办幼儿园的规划建设，适用本条例。」
-/
def domain_aa29410bbfca_2 : Domain := ⟨"福建省", "宁德市", "公办和民办幼儿园的规划建设", false⟩
def check_aa29410bbfca_2 := route domain_aa29410bbfca_2
theorem rule_aa29410bbfca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa29410bbfca_2 p c fact other = .included ↔ territory domain_aa29410bbfca_2 p c ∧
    fact domain_aa29410bbfca_2.subject = .yes ∧ (domain_aa29410bbfca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa29410bbfca_2 p c fact other
example : check_aa29410bbfca_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_aa29410bbfca_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa29410bbfca_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第八条　规划设置幼儿园，应当符合下列标准：
（一）乡（镇）人民政府、街道办事处所在地规划设置不少于一所独立公办幼儿园；
（二）每五千规划人口区域规划设置不少于一所九个班规模的独立幼儿园。
分项义务 · 「规划设置幼儿园，应当符合下列标准：」
-/
def check_aa29410bbfca_8 := review .obligation 2
theorem rule_aa29410bbfca_8 (xs : List Item) :
    check_aa29410bbfca_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_aa29410bbfca_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_aa29410bbfca_8 (List.replicate 2 .yes) = .clear := by decide
example : check_aa29410bbfca_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_aa29410bbfca_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二条　本市行政区域内的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域内的户外广告和招牌设置及管理活动，适用本条例。
地域和事项 · 「本市行政区域内的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域内的户外广告和招牌设置及管理活动，适用本条例。」
-/
def domain_8469af3207e6_2 : Domain := ⟨"福建省", "宁德市", "的城市建成区以及县（市、区）人民政府确定实行城市化管理的其他区域内的户外广告和招牌设置及管理活动", false⟩
def check_8469af3207e6_2 := route domain_8469af3207e6_2
theorem rule_8469af3207e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8469af3207e6_2 p c fact other = .included ↔ territory domain_8469af3207e6_2 p c ∧
    fact domain_8469af3207e6_2.subject = .yes ∧ (domain_8469af3207e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8469af3207e6_2 p c fact other
example : check_8469af3207e6_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_8469af3207e6_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8469af3207e6_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二条　本市行政区域内电动自行车生产、销售、登记、通行、停放、充换电及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车生产、销售、登记、通行、停放、充换电及其相关管理活动，适用本条例。」
-/
def domain_1663955cf742_2 : Domain := ⟨"福建省", "宁德市", "电动自行车生产、销售、登记、通行、停放、充换电及其相关管理活动", false⟩
def check_1663955cf742_2 := route domain_1663955cf742_2
theorem rule_1663955cf742_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1663955cf742_2 p c fact other = .included ↔ territory domain_1663955cf742_2 p c ∧
    fact domain_1663955cf742_2.subject = .yes ∧ (domain_1663955cf742_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1663955cf742_2 p c fact other
example : check_1663955cf742_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_1663955cf742_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1663955cf742_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第十六条　驾驶电动自行车上道路行驶应当遵守下列规定：
（一）驾驶人以及乘坐人员规范佩戴安全头盔；
（二）按要求悬挂号牌并保持号牌清晰、完整，不得故意遮挡、污损；
（三）遵守交通信号灯、交通标志、交通标线，服从交通指挥；
（四）在非机动车道内行驶;在没有非机动车道的道路上，应当靠车行道的右侧行驶;不得逆向行驶；
（五）不得饮酒或者醉酒驾驶；
（六）不得以手持方式使用通讯工具或者单手扶持行驶；
（七）不得使用伪造、变造或者其他电动自行车的号牌；
（八）不得驾驶拼装、加装、改装的电动自行车；
（九）法律法规规定的其他道路通行管理规定。
不符合强制性国家标准的电动自行车，不得上道路行驶。
分项义务 · 「驾驶电动自行车上道路行驶应当遵守下列规定：」
-/
def check_1663955cf742_16 := review .obligation 9
theorem rule_1663955cf742_16 (xs : List Item) :
    check_1663955cf742_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1663955cf742_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1663955cf742_16 (List.replicate 9 .yes) = .clear := by decide
example : check_1663955cf742_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_1663955cf742_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文
第二条　本市行政区域内畲族文化的保护、传承和发展，适用本条例。
地域和事项 · 「本市行政区域内畲族文化的保护、传承和发展，适用本条例。」
-/
def domain_d8a11a7b0d59_2 : Domain := ⟨"福建省", "宁德市", "畲族文化的保护、传承和发展", false⟩
def check_d8a11a7b0d59_2 := route domain_d8a11a7b0d59_2
theorem rule_d8a11a7b0d59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8a11a7b0d59_2 p c fact other = .included ↔ territory domain_d8a11a7b0d59_2 p c ∧
    fact domain_d8a11a7b0d59_2.subject = .yes ∧ (domain_d8a11a7b0d59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8a11a7b0d59_2 p c fact other
example : check_d8a11a7b0d59_2 "福建省" "宁德市" (fun _ => .yes) .no = .included := by decide
example : check_d8a11a7b0d59_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8a11a7b0d59_2 "福建省" "宁德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文
第十四条　不可移动红色文化遗存保护责任人应当履行下列责任：
（一）进行日常保养、维护，保持遗存整洁；
（二）落实防火、防盗、防自然损害等安全措施，发现危害遗存安全险情时，立即采取抢救措施并向当地人民政府及有关部门报告；
（三）不得损毁或者擅自改建、拆除遗存所依存的建筑物、构筑物以及其他设施；
（四）配合有关部门对遗存进行日常检查、宣传教育、保护利用；
（五）法律、法规规定的其他保护管理责任。
分项义务 · 「不可移动红色文化遗存保护责任人应当履行下列责任：」
-/
def check_1ba834c66766_14 := review .obligation 5
theorem rule_1ba834c66766_14 (xs : List Item) :
    check_1ba834c66766_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1ba834c66766_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1ba834c66766_14 (List.replicate 5 .yes) = .clear := by decide
example : check_1ba834c66766_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_1ba834c66766_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文
第十六条　在不可移动红色文化遗存保护范围内不得从事下列行为：
（一）生产、存储或者经营易燃、易爆、腐蚀性等危害遗存安全的物品；
（二）在遗存上刻划、涂污、题字或者张贴广告等；
（三）擅自移动、拆除遗存保护标志及其他保护设施；
（四）建设影响遗存安全及其环境的项目；
（五）安装影响遗存安全的设施设备；
（六）开展与遗存环境氛围不相协调的经营或者娱乐活动；
（七）其他破坏遗存环境和危害遗存安全的行为。
分项禁止 · 「在不可移动红色文化遗存保护范围内不得从事下列行为：」
-/
def check_1ba834c66766_16 := review .prohibition 7
theorem rule_1ba834c66766_16 (xs : List Item) :
    check_1ba834c66766_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_1ba834c66766_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_1ba834c66766_16 (List.replicate 7 .no) = .clear := by decide
example : check_1ba834c66766_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_1ba834c66766_16 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
