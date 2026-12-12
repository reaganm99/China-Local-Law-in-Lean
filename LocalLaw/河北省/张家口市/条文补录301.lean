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

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第二条　本市行政区域内从事地下水开发、利用、保护、节约和管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内从事地下水开发、利用、保护、节约和管理及其相关活动，适用本条例。」
-/
def domain_cbef9b900c60_2 : Domain := ⟨"河北省", "张家口市", "从事地下水开发、利用、保护、节约和管理及其相关活动", false⟩
def check_cbef9b900c60_2 := route domain_cbef9b900c60_2
theorem rule_cbef9b900c60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbef9b900c60_2 p c fact other = .included ↔ territory domain_cbef9b900c60_2 p c ∧
    fact domain_cbef9b900c60_2.subject = .yes ∧ (domain_cbef9b900c60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbef9b900c60_2 p c fact other
example : check_cbef9b900c60_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_cbef9b900c60_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbef9b900c60_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第二条　本条例适用于本市行政区域内城市和县人民政府所在地的镇规划区内绿化的规划、建设、保护与监督管理。
地域和事项 · 「本条例适用于本市行政区域内城市和县人民政府所在地的镇规划区内绿化的规划、建设、保护与监督管理。」
-/
def domain_61063d1d4b35_2 : Domain := ⟨"河北省", "张家口市", "城市和县人民政府所在地的镇规划区内绿化的规划、建设、保护与监督管理", false⟩
def check_61063d1d4b35_2 := route domain_61063d1d4b35_2
theorem rule_61063d1d4b35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61063d1d4b35_2 p c fact other = .included ↔ territory domain_61063d1d4b35_2 p c ∧
    fact domain_61063d1d4b35_2.subject = .yes ∧ (domain_61063d1d4b35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61063d1d4b35_2 p c fact other
example : check_61063d1d4b35_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_61063d1d4b35_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61063d1d4b35_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第二十五条　建材市场、宾馆、饭店、商场、娱乐场所、游乐场所、旅游景区等人员密集场所经营单位，应当遵守下列规定：
（一）按照国家和省有关规定在经营场所配备安全设施，安装必要的安全监控系统，并确保完好、有效；
（二）在经营场所设置标志明显的安全出口和符合要求的疏散通道并确保畅通；
（三）每月组织一次对各个商户的安全生产检查并加强日常的安全生产巡查，将检查、巡查情况如实记入台账，并及时解决发现的问题；
（四）客运索道、魔毯、大型游乐设施应当设置安全隔离区、安全须知和明显的警示标识，配备专职人员负责现场的安全管理工作，并在索道站房及乘客候乘点设置符合安全要求的防雷击和防风雨设施；
（五）定期对电梯、锅炉、客运索道、魔毯、大型游乐设施、配电等重要设施设备进行监测、检验；
（六）从业人员能够熟练使用安全设施，了解安全通道的位置以及本岗位的应急救援职责；
（七）经营场所实际容纳的人员不得超过核定人数或者设施的承载负荷；
（八）不得违法改变经营场所建筑的主体和承重结构；
（九）采用标语牌、宣传栏、广播等方式加强安全生产宣传；
（十）其他安全生产规定。
分项义务 · 「建材市场、宾馆、饭店、商场、娱乐场所、游乐场所、旅游景区等人员密集场所经营单位，应当遵守下列规定：」
-/
def check_6bddf5aebdfd_25 := review .obligation 10
theorem rule_6bddf5aebdfd_25 (xs : List Item) :
    check_6bddf5aebdfd_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6bddf5aebdfd_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6bddf5aebdfd_25 (List.replicate 10 .yes) = .clear := by decide
example : check_6bddf5aebdfd_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_6bddf5aebdfd_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，彰显优秀传统文化，维护公序良俗，尊重他人合法权利和自由，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_29ecb65061d1_2 : Domain := ⟨"河北省", "张家口市", "的文明行为促进及其相关工作", false⟩
def check_29ecb65061d1_2 := route domain_29ecb65061d1_2
theorem rule_29ecb65061d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29ecb65061d1_2 p c fact other = .included ↔ territory domain_29ecb65061d1_2 p c ∧
    fact domain_29ecb65061d1_2.subject = .yes ∧ (domain_29ecb65061d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29ecb65061d1_2 p c fact other
example : check_29ecb65061d1_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_29ecb65061d1_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29ecb65061d1_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文
第二条　本市行政区域内的无障碍设施建设管理，适用本条例。
本条例所称无障碍设施是指保障残疾人、老年人、孕妇、儿童等社会成员通行安全和使用便利，在建设工程中配套建设的服务设施。
地域和事项 · 「本市行政区域内的无障碍设施建设管理，适用本条例。」
-/
def domain_6d97ed1f1c34_2 : Domain := ⟨"河北省", "张家口市", "的无障碍设施建设管理", false⟩
def check_6d97ed1f1c34_2 := route domain_6d97ed1f1c34_2
theorem rule_6d97ed1f1c34_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d97ed1f1c34_2 p c fact other = .included ↔ territory domain_6d97ed1f1c34_2 p c ∧
    fact domain_6d97ed1f1c34_2.subject = .yes ∧ (domain_6d97ed1f1c34_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d97ed1f1c34_2 p c fact other
example : check_6d97ed1f1c34_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_6d97ed1f1c34_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d97ed1f1c34_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第二十二条　停车场经营者应当遵守下列规定：
（一）在停车场出入口的显著位置设置统一的停车场标志、停车场信息公示牌，公示经营管理者名称、营业执照、停车服务内容、收费性质及标准和监督电话等；
（二）确保停车标志、标线清晰完整，照明、排水、通风、消防、信息管理系统等设施正常运行；
（三）工作人员佩戴统一服务标识，负责指挥车辆有序进出和停放；
（四）按照核定或者约定的标准收费，使用税务部门监制的发票；
（五）维护场内车辆停放秩序，协助疏导停车场出入口的交通；
（六）国家及本省有关停车场管理服务的其他规定。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_7ffe1730425c_22 := review .obligation 6
theorem rule_7ffe1730425c_22 (xs : List Item) :
    check_7ffe1730425c_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7ffe1730425c_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7ffe1730425c_22 (List.replicate 6 .yes) = .clear := by decide
example : check_7ffe1730425c_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_7ffe1730425c_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文
第二条　本市行政区域内从事气候资源保护和开发利用活动，适用本条例。
本条例所称气候资源，是指气象要素中可被开发利用的太阳能、风能、热量、降水、云水和大气成分等资源。
地域和事项 · 「本市行政区域内从事气候资源保护和开发利用活动，适用本条例。」
-/
def domain_cdee6ecf3ff7_2 : Domain := ⟨"河北省", "张家口市", "从事气候资源保护和开发利用活动", false⟩
def check_cdee6ecf3ff7_2 := route domain_cdee6ecf3ff7_2
theorem rule_cdee6ecf3ff7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cdee6ecf3ff7_2 p c fact other = .included ↔ territory domain_cdee6ecf3ff7_2 p c ∧
    fact domain_cdee6ecf3ff7_2.subject = .yes ∧ (domain_cdee6ecf3ff7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cdee6ecf3ff7_2 p c fact other
example : check_cdee6ecf3ff7_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_cdee6ecf3ff7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cdee6ecf3ff7_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文
第二条　本市行政区域内河道和水库工程设施及其水体的治理、保护、管理和利用等活动，适用本条例。
地域和事项 · 「本市行政区域内河道和水库工程设施及其水体的治理、保护、管理和利用等活动，适用本条例。」
-/
def domain_2d43a677dec4_2 : Domain := ⟨"河北省", "张家口市", "河道和水库工程设施及其水体的治理、保护、管理和利用等活动", false⟩
def check_2d43a677dec4_2 := route domain_2d43a677dec4_2
theorem rule_2d43a677dec4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d43a677dec4_2 p c fact other = .included ↔ territory domain_2d43a677dec4_2 p c ∧
    fact domain_2d43a677dec4_2.subject = .yes ∧ (domain_2d43a677dec4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d43a677dec4_2 p c fact other
example : check_2d43a677dec4_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_2d43a677dec4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d43a677dec4_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十三条　单位和个人燃放烟花爆竹的，应当从具有许可证的销售网点购买，燃放时应当按照燃放说明正确、安全地燃放，并应当遵守下列规定：
（一）不得在建筑物或构筑物内、屋顶、阳台燃放或向外抛掷烟花爆竹；
（二）不得向人群、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井等投掷燃放；
（三）不得妨碍行人、车辆安全通行；
（四）不得采用其他危害公共安全或者人身、财产安全的方式燃放烟花爆竹。
未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
分项义务 · 「单位和个人燃放烟花爆竹的，应当从具有许可证的销售网点购买，燃放时应当按照燃放说明正确、安全地燃放，并应当遵守下列规定：」
-/
def check_cadff61806c5_23 := review .obligation 4
theorem rule_cadff61806c5_23 (xs : List Item) :
    check_cadff61806c5_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cadff61806c5_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cadff61806c5_23 (List.replicate 4 .yes) = .clear := by decide
example : check_cadff61806c5_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_cadff61806c5_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第五条　市、县级住房和城乡建设主管部门按照属地管理原则，负责辖区内物业监督管理工作，履行下列职责：
（一）研究制定物业管理相关政策和物业服务行业规范；
（二）监督管理物业服务企业和从业人员的日常工作；
（三）接受物业服务合同备案和物业承接查验备案；
（四）监督管理维修资金的提取、使用等有关事宜；
（五）协调处理物业管理矛盾纠纷；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县级住房和城乡建设主管部门按照属地管理原则，负责辖区内物业监督管理工作，履行下列职责：」
-/
def check_499e39475d2a_5 := review .obligation 6
theorem rule_499e39475d2a_5 (xs : List Item) :
    check_499e39475d2a_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_499e39475d2a_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_499e39475d2a_5 (List.replicate 6 .yes) = .clear := by decide
example : check_499e39475d2a_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_499e39475d2a_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文
第二条　在本市行政区域内从事牧业及其管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事牧业及其管理活动，适用本条例。」
-/
def domain_c0ec61b188f2_2 : Domain := ⟨"河北省", "张家口市", "从事牧业及其管理活动", false⟩
def check_c0ec61b188f2_2 := route domain_c0ec61b188f2_2
theorem rule_c0ec61b188f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0ec61b188f2_2 p c fact other = .included ↔ territory domain_c0ec61b188f2_2 p c ∧
    fact domain_c0ec61b188f2_2.subject = .yes ∧ (domain_c0ec61b188f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0ec61b188f2_2 p c fact other
example : check_c0ec61b188f2_2 "河北省" "张家口市" (fun _ => .yes) .no = .included := by decide
example : check_c0ec61b188f2_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0ec61b188f2_2 "河北省" "张家口市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
