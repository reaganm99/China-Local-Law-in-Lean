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

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十三条　驾驶机动车有下列情形之一的，处100元罚款：
（一）在没有划分中心线和机动车、非机动车分道线的道路上，未按照规定行驶的；
（二）违反分道行驶规定的；
（三）未按照交通标志、标线指示或者交通警察指挥行驶的；
（四）违反限制通行规定的；
（五）未按照规定与前车保持安全距离的；
（六）违反倒车规定的；
（七）违反牵引挂车规定的；
（八）违反交替通行规定的；
（九）违反试车规定的；
（十）违反灯光使用规定的；
（十一）违反危险报警闪光灯使用规定的；
（十二）违反故障机动车牵引规定的；
（十三）向道路上抛撒物品的；
（十四）违反规定使用喇叭的；
（十五）机动车发生故障，未按照规定报警的。
列举情形之一 · 「驾驶机动车有下列情形之一的，处100元罚款：」
-/
def check_b63be49b9f98_93 := review .alternative 15
theorem rule_b63be49b9f98_93 (xs : List Item) :
    check_b63be49b9f98_93 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_b63be49b9f98_93 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_b63be49b9f98_93 (List.replicate 15 .no) = .clear := by decide
example : check_b63be49b9f98_93 (List.replicate 15 .unknown) = .pending := by decide
example : check_b63be49b9f98_93 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文
第三条　本条例适用于本市行政区域内实验动物及相关产品的生产、使用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内实验动物及相关产品的生产、使用及其监督管理活动。」
-/
def domain_114fb6490470_3 : Domain := ⟨"北京市", "", "实验动物及相关产品的生产、使用及其监督管理活动", false⟩
def check_114fb6490470_3 := route domain_114fb6490470_3
theorem rule_114fb6490470_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_114fb6490470_3 p c fact other = .included ↔ territory domain_114fb6490470_3 p c ∧
    fact domain_114fb6490470_3.subject = .yes ∧ (domain_114fb6490470_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_114fb6490470_3 p c fact other
example : check_114fb6490470_3 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_114fb6490470_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_114fb6490470_3 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第十九条　小食杂店从事食品经营活动，应当遵守下列规定：
（一）食品销售、贮存场所与生活场所有效分隔，保持环境卫生整洁，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）与销售的食品品种、数量相适应的经营设备或者设施，以及废弃物密闭收集设备，能够正常使用；
（三）销售散装食品所配备的洗手、干手设备，销售直接入口的散装食品所配备的防腐、防尘、防蝇、防鼠、防虫设备，以及销售散装熟食的独立操作间内专用清洗消毒设备和给排水设施，能够正常使用；
（四）生食与熟食经营区域分开，生鲜畜禽、水产品与其他食品经营区域分开；
（五）不得从事食品现场制售活动。
分项义务 · 「小食杂店从事食品经营活动，应当遵守下列规定：」
-/
def check_02061cc0a627_19 := review .obligation 5
theorem rule_02061cc0a627_19 (xs : List Item) :
    check_02061cc0a627_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_02061cc0a627_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_02061cc0a627_19 (List.replicate 5 .yes) = .clear := by decide
example : check_02061cc0a627_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_02061cc0a627_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文
第二十条　市和区城市管理部门应当履行下列职责：
（一）编制本行政区域内的市容环境卫生工作计划；
（二）制定环境卫生专业作业标准和规范；
（三）组织落实市容环境卫生工作；
（四）组织市容环境卫生的监督检查工作。
分项义务 · 「市和区城市管理部门应当履行下列职责：」
-/
def check_eece1816ecf7_20 := review .obligation 4
theorem rule_eece1816ecf7_20 (xs : List Item) :
    check_eece1816ecf7_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eece1816ecf7_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eece1816ecf7_20 (List.replicate 4 .yes) = .clear := by decide
example : check_eece1816ecf7_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_eece1816ecf7_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文
第二条　本市行政区域内民用建筑与工业建筑的规划建设、运行维护、改造拆除活动和相关产业的绿色发展及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内民用建筑与工业建筑的规划建设、运行维护、改造拆除活动和相关产业的绿色发展及其监督管理，适用本条例。」
-/
def domain_869b4067cc8c_2 : Domain := ⟨"北京市", "", "民用建筑与工业建筑的规划建设、运行维护、改造拆除活动和相关产业的绿色发展及其监督管理", false⟩
def check_869b4067cc8c_2 := route domain_869b4067cc8c_2
theorem rule_869b4067cc8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_869b4067cc8c_2 p c fact other = .included ↔ territory domain_869b4067cc8c_2 p c ∧
    fact domain_869b4067cc8c_2.subject = .yes ∧ (domain_869b4067cc8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_869b4067cc8c_2 p c fact other
example : check_869b4067cc8c_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_869b4067cc8c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_869b4067cc8c_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文
第二十五条　公共建筑的运行、维护管理应当符合下列要求：
（一）管理制度完备，明确专人负责；
（二）按照国家规定实行室内温度控制；
（三）供暖、通风、空调、照明、用水等设备设施及其自动监控系统，建筑能耗水耗计量系统运行正常；
（四）国家和本市规定的其他要求。
分项义务 · 「公共建筑的运行、维护管理应当符合下列要求：」
-/
def check_869b4067cc8c_25 := review .obligation 4
theorem rule_869b4067cc8c_25 (xs : List Item) :
    check_869b4067cc8c_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_869b4067cc8c_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_869b4067cc8c_25 (List.replicate 4 .yes) = .clear := by decide
example : check_869b4067cc8c_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_869b4067cc8c_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文
第十五条　志愿者应当履行下列义务：
（一）履行志愿服务协议约定的义务，服从管理，接受必要的培训，完成志愿服务工作；
（二）因故不能完成志愿服务工作的，应当及时告知志愿服务组织或者志愿服务对象；
（三）合理、适当使用志愿服务标志；
（四）保守在志愿服务中获悉的国家秘密、个人隐私、商业秘密或者依法受保护的其他信息；
（五）尊重志愿服务对象的人格尊严；
（六）依法应当履行的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_1c2eccfbe339_15 := review .obligation 6
theorem rule_1c2eccfbe339_15 (xs : List Item) :
    check_1c2eccfbe339_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1c2eccfbe339_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1c2eccfbe339_15 (List.replicate 6 .yes) = .clear := by decide
example : check_1c2eccfbe339_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c2eccfbe339_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第二条　本条例适用于本市行政区域内户外广告设施、牌匾标识和标语宣传品的设置以及相关管理活动。
本条例所称户外广告设施，是指利用建筑物、构筑物、户外场地、城市轨道交通设施地面部分和公共交通工具等载体设置的灯箱、霓虹灯、电子显示装置以及其他向城市道路、公路、铁路、广场等城市户外公共空间发布广告的设施。
本条例所称牌匾标识，是指机关、部队、企业事业单位、其他组织和个体工商户，在其办公、经营场所或者机动车、非机动车车身等设置的，向城市道路、公路、铁路、广场等城市户外公共空间展示其名称、字号（商号）、标识等内容的牌匾、匾额、标识。
本条例所称标语宣传品，是指在公共场所临时设置的，以文字为主要展示手段，不以营利为目的，向城市道路、公路、铁路、广场等城市户外公共空间进行非商业宣传的横幅、道旗、展板等。
地域和事项 · 「本条例适用于本市行政区域内户外广告设施、牌匾标识和标语宣传品的设置以及相关管理活动。」
-/
def domain_a7be32fafc73_2 : Domain := ⟨"北京市", "", "户外广告设施、牌匾标识和标语宣传品的设置以及相关管理活动", false⟩
def check_a7be32fafc73_2 := route domain_a7be32fafc73_2
theorem rule_a7be32fafc73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7be32fafc73_2 p c fact other = .included ↔ territory domain_a7be32fafc73_2 p c ∧
    fact domain_a7be32fafc73_2.subject = .yes ∧ (domain_a7be32fafc73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7be32fafc73_2 p c fact other
example : check_a7be32fafc73_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_a7be32fafc73_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7be32fafc73_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第二十四条　设置户外广告设施，应当遵守下列规定：
（一）不得影响交通安全设施、市政公共设施、交通管理设施、消防安全标志、无障碍设施的使用；
（二）不得妨碍机场、火车站、城市轨道交通场站、公共汽电车场站等交通场站的安全运行；
（三）不得影响道路交通安全；
（四）不得超出建筑物顶部；
（五）不得妨碍他人生产生活；
（六）不得破坏城市景观或者建筑物、构筑物外观；
（七）不得损毁绿地或者影响植物生长；
（八）不得影响户外广告设施载体安全；
（九）不得违反规划利用户外台阶、楼梯扶手、栏杆、建筑物窗户；
（十）不得违反规划确定的亮度控制要求；
（十一）法律、法规、规章对户外广告设施设置的其他规定。
分项义务 · 「设置户外广告设施，应当遵守下列规定：」
-/
def check_a7be32fafc73_24 := review .obligation 11
theorem rule_a7be32fafc73_24 (xs : List Item) :
    check_a7be32fafc73_24 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_a7be32fafc73_24 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_a7be32fafc73_24 (List.replicate 11 .yes) = .clear := by decide
example : check_a7be32fafc73_24 (List.replicate 11 .unknown) = .pending := by decide
example : check_a7be32fafc73_24 (List.replicate 10 .no) = .wrongCount := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第三十九条　在公共场所设置标语宣传品，应当遵守下列规定：
（一）不得采用在建筑物、构筑物等处刻画、涂写、喷涂等影响城市容貌的方式；
（二）不得影响道路交通安全；
（三）不得影响设置载体安全；
（四）不得妨碍他人生产生活；
（五）法律、法规、规章对标语宣传品设置的其他规定。
分项义务 · 「在公共场所设置标语宣传品，应当遵守下列规定：」
-/
def check_a7be32fafc73_39 := review .obligation 5
theorem rule_a7be32fafc73_39 (xs : List Item) :
    check_a7be32fafc73_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a7be32fafc73_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a7be32fafc73_39 (List.replicate 5 .yes) = .clear := by decide
example : check_a7be32fafc73_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_a7be32fafc73_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文
第十一条　依法必须进行招标的项目中，全部使用国有资金投资或者国有资金投资占控股或者主导地位的，以及国务院发展改革部门确定的国家重点项目和市人民政府确定的地方重点项目，应当依法公开招标。其中有下列情形之一的，经批准，可以邀请招标：
（一）技术复杂或者有特殊要求，只有少数潜在投标人可供选择的；
（二）受资源和环境条件限制，只有少数潜在投标人可供选择的；
（三）其他不适宜公开招标的。
有前款规定情形之一，招标人拟邀请招标的，应当经项目审批部门批准；其中国务院发展改革部门确定的国家重点项目和市人民政府确定的地方重点项目，应当经国务院发展改革部门或者市人民政府批准。
列举情形之一 · 「其中有下列情形之一的，经批准，可以邀请招标：」
-/
def check_2acedd4bc502_11 := review .alternative 3
theorem rule_2acedd4bc502_11 (xs : List Item) :
    check_2acedd4bc502_11 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2acedd4bc502_11 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2acedd4bc502_11 (List.replicate 3 .no) = .clear := by decide
example : check_2acedd4bc502_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_2acedd4bc502_11 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文
第二十八条　有下列情形之一的，不得担任相关项目的评标委员会成员：
（一）投标人或者投标人的主要负责人的近亲属；
（二）与投标人有利害关系的；
（三）与投标人有其他关系，可能影响公正评审的。
评标委员会成员有前款规定情形之一的，应当主动提出回避。
招标人发现评标委员会成员有本条第一款规定情形之一的，应当予以更换。
列举情形之一 · 「有下列情形之一的，不得担任相关项目的评标委员会成员：」
-/
def check_2acedd4bc502_28 := review .alternative 3
theorem rule_2acedd4bc502_28 (xs : List Item) :
    check_2acedd4bc502_28 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2acedd4bc502_28 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2acedd4bc502_28 (List.replicate 3 .no) = .clear := by decide
example : check_2acedd4bc502_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_2acedd4bc502_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利和自由，体现社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_f169fc7964b5_2 : Domain := ⟨"北京市", "", "的文明行为促进及其相关工作", false⟩
def check_f169fc7964b5_2 := route domain_f169fc7964b5_2
theorem rule_f169fc7964b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f169fc7964b5_2 p c fact other = .included ↔ territory domain_f169fc7964b5_2 p c ∧
    fact domain_f169fc7964b5_2.subject = .yes ∧ (domain_f169fc7964b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f169fc7964b5_2 p c fact other
example : check_f169fc7964b5_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_f169fc7964b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f169fc7964b5_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第十六条　在维护公共卫生方面，应当遵守下列文明行为规范：
（一）维护公共场所干净、整洁；
（二）爱护和合理使用环境卫生设施；
（三）保持公共厕所卫生，文明如厕；
（四）参与垃圾减量，减少垃圾生成；
（五）不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
（六）在非禁止吸烟场所吸烟时合理避开他人；
（七）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（八）患有传染病时，配合相关检验、隔离治疗等措施，如实提供有关情况；
（九）不非法食用、买卖野生动物及其制品；
（十）其他维护公共卫生的文明行为规范。
分项义务 · 「在维护公共卫生方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_16 := review .obligation 10
theorem rule_f169fc7964b5_16 (xs : List Item) :
    check_f169fc7964b5_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f169fc7964b5_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f169fc7964b5_16 (List.replicate 10 .yes) = .clear := by decide
example : check_f169fc7964b5_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_f169fc7964b5_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第十七条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）言行举止得体，不大声喧哗；
（二）着装整洁，不在公共场所赤膊；
（三）等候服务依次排队，有序礼让；
（四）乘坐电梯先下后上，上下楼梯靠右侧通行；
（五）娱乐、健身时合理使用场地、设施、设备，避免干扰他人；
（六）在公共场所和公共交通工具内控制手机及其他电子设备音量；
（七）不在地铁、轻轨等城市轨道交通的列车内进食；
（八）其他维护公共场所秩序的文明行为规范。
分项义务 · 「在维护公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_17 := review .obligation 8
theorem rule_f169fc7964b5_17 (xs : List Item) :
    check_f169fc7964b5_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f169fc7964b5_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f169fc7964b5_17 (List.replicate 8 .yes) = .clear := by decide
example : check_f169fc7964b5_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_f169fc7964b5_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第十八条　在维护交通安全秩序方面，应当遵守下列文明行为规范：
（一）按照道路标志、标线、交通信号灯指示通行；
（二）在出入口和拥堵缓行路段互相礼让、有序通行；
（三）乘坐公共交通工具遵守乘车秩序，维护驾驶人安全驾驶，主动为有需要的乘客让座；
（四）爱护互联网租赁自行车，规范有序使用和停放；
（五）驾驶车辆低速通过积水路段，防止积水溅起妨碍他人；
（六）车辆上下乘客时规范停靠，不妨碍他人通行；
（七）停放车辆不占用无障碍停车位、盲道等无障碍设施；
（八）机动车驾驶人及乘车人下车时，用远离车门一侧的手开门，转头观察车辆侧方和后方通行状况，避免妨碍他人通行；
（九）其他维护交通安全秩序的文明行为规范。
分项义务 · 「在维护交通安全秩序方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_18 := review .obligation 9
theorem rule_f169fc7964b5_18 (xs : List Item) :
    check_f169fc7964b5_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f169fc7964b5_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f169fc7964b5_18 (List.replicate 9 .yes) = .clear := by decide
example : check_f169fc7964b5_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_f169fc7964b5_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第十九条　在维护社区和谐方面，应当遵守下列文明行为规范：
（一）不占用公用设施、公共区域；
（二）饲养宠物采取必要的安全、卫生措施，不遗弃宠物；
（三）控制家庭室内活动噪声，避免干扰他人正常生活；
（四）规范有序停放车辆，在指定位置充电；
（五）不在阳台外、窗外、屋顶等空间悬挂或者堆放物品；
（六）其他维护社区和谐的文明行为规范。
分项义务 · 「在维护社区和谐方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_19 := review .obligation 6
theorem rule_f169fc7964b5_19 (xs : List Item) :
    check_f169fc7964b5_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f169fc7964b5_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f169fc7964b5_19 (List.replicate 6 .yes) = .clear := by decide
example : check_f169fc7964b5_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_f169fc7964b5_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第二十条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯；
（二）遵守景区景点秩序，服从管理；
（三）爱护文物古迹；
（四）爱护景区景点公共设施、花草树木，维护景区环境；
（五）其他文明旅游的行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_20 := review .obligation 5
theorem rule_f169fc7964b5_20 (xs : List Item) :
    check_f169fc7964b5_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f169fc7964b5_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f169fc7964b5_20 (List.replicate 5 .yes) = .clear := by decide
example : check_f169fc7964b5_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_f169fc7964b5_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第二十一条　在文明观赏方面，应当遵守下列文明行为规范：
（一）在美术馆、纪念馆、博物馆、科普场馆、体育馆、剧场等文化体育场馆遵守观赏礼仪，服从现场管理；
（二）观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威；
（三）爱护场馆设施、展品，遵守关于拍照、录音、录像的规定；
（四）离开时随身带走垃圾；
（五）其他文明观赏的行为规范。
分项义务 · 「在文明观赏方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_21 := review .obligation 5
theorem rule_f169fc7964b5_21 (xs : List Item) :
    check_f169fc7964b5_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f169fc7964b5_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f169fc7964b5_21 (List.replicate 5 .yes) = .clear := by decide
example : check_f169fc7964b5_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_f169fc7964b5_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第二十二条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）文明互动，理性表达；
（二）尊重他人权利，拒绝网络暴力；
（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（四）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_22 := review .obligation 4
theorem rule_f169fc7964b5_22 (xs : List Item) :
    check_f169fc7964b5_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f169fc7964b5_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f169fc7964b5_22 (List.replicate 4 .yes) = .clear := by decide
example : check_f169fc7964b5_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_f169fc7964b5_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第二十三条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）遵守各项诊疗服务制度；
（二）尊重和配合医护人员工作；
（三）通过合法途径解决医疗纠纷；
（四）其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_f169fc7964b5_23 := review .obligation 4
theorem rule_f169fc7964b5_23 (xs : List Item) :
    check_f169fc7964b5_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f169fc7964b5_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f169fc7964b5_23 (List.replicate 4 .yes) = .clear := by decide
example : check_f169fc7964b5_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_f169fc7964b5_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第二条　保护未成年人是全社会的共同责任，应当坚持最有利于未成年人的原则。
处理涉及未成年人事项，应当符合下列要求：
（一）给予未成年人特殊、优先保护；
（二）尊重未成年人人格尊严；
（三）保护未成年人隐私权和个人信息；
（四）适应未成年人身心健康发展的规律和特点；
（五）听取未成年人的意见；
（六）保护与教育相结合。
分项义务 · 「处理涉及未成年人事项，应当符合下列要求：」
-/
def check_1885527c062b_2 := review .obligation 6
theorem rule_1885527c062b_2 (xs : List Item) :
    check_1885527c062b_2 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1885527c062b_2 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1885527c062b_2 (List.replicate 6 .yes) = .clear := by decide
example : check_1885527c062b_2 (List.replicate 6 .unknown) = .pending := by decide
example : check_1885527c062b_2 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。」
-/
def domain_bb673a918136_2 : Domain := ⟨"北京市", "", "机动车和非道路移动机械排放大气污染物的防治", false⟩
def check_bb673a918136_2 := route domain_bb673a918136_2
theorem rule_bb673a918136_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb673a918136_2 p c fact other = .included ↔ territory domain_bb673a918136_2 p c ∧
    fact domain_bb673a918136_2.subject = .yes ∧ (domain_bb673a918136_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb673a918136_2 p c fact other
example : check_bb673a918136_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_bb673a918136_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb673a918136_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文
第二条　本条例适用于本市行政区域内气象灾害的预防、预报预警、应急处置和隐患治理等活动。
本条例所称气象灾害，是指暴雨、暴雪、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻和大雾等造成人身财产、社会功能、生态环境等损害的事件。
地域和事项 · 「本条例适用于本市行政区域内气象灾害的预防、预报预警、应急处置和隐患治理等活动。」
-/
def domain_3672cad15814_2 : Domain := ⟨"北京市", "", "气象灾害的预防、预报预警、应急处置和隐患治理等活动", false⟩
def check_3672cad15814_2 := route domain_3672cad15814_2
theorem rule_3672cad15814_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3672cad15814_2 p c fact other = .included ↔ territory domain_3672cad15814_2 p c ∧
    fact domain_3672cad15814_2.subject = .yes ∧ (domain_3672cad15814_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3672cad15814_2 p c fact other
example : check_3672cad15814_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_3672cad15814_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3672cad15814_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文
第二条　本条例适用于本市行政区域内的水土保持活动。
地域和事项 · 「本条例适用于本市行政区域内的水土保持活动。」
-/
def domain_59c897e1fced_2 : Domain := ⟨"北京市", "", "的水土保持活动", false⟩
def check_59c897e1fced_2 := route domain_59c897e1fced_2
theorem rule_59c897e1fced_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59c897e1fced_2 p c fact other = .included ↔ territory domain_59c897e1fced_2 p c ∧
    fact domain_59c897e1fced_2.subject = .yes ∧ (domain_59c897e1fced_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59c897e1fced_2 p c fact other
example : check_59c897e1fced_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_59c897e1fced_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59c897e1fced_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文
第二十条　在生态清洁小流域范围内禁止从事下列行为：
（一）在沟道内私搭乱建、堆放物品；
（二）随意取土、挖砂、倾倒垃圾、排放污水；
（三）破坏水土保持设施或者干扰其正常运行；
（四）其他影响水土保持设施正常功能的行为。
生态清洁小流域范围由市水行政部门组织划定并向社会公布。
分项禁止 · 「在生态清洁小流域范围内禁止从事下列行为：」
-/
def check_59c897e1fced_20 := review .prohibition 4
theorem rule_59c897e1fced_20 (xs : List Item) :
    check_59c897e1fced_20 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_59c897e1fced_20 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_59c897e1fced_20 (List.replicate 4 .no) = .clear := by decide
example : check_59c897e1fced_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_59c897e1fced_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文
第二条　本条例适用于本市行政区域内地表水体和地下水体的污染防治，以及与水污染防治相关的水资源管理和再生水利用等相关活动。
地域和事项 · 「本条例适用于本市行政区域内地表水体和地下水体的污染防治，以及与水污染防治相关的水资源管理和再生水利用等相关活动。」
-/
def domain_c07088b7d566_2 : Domain := ⟨"北京市", "", "地表水体和地下水体的污染防治，以及与水污染防治相关的水资源管理和再生水利用等相关活动", false⟩
def check_c07088b7d566_2 := route domain_c07088b7d566_2
theorem rule_c07088b7d566_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c07088b7d566_2 p c fact other = .included ↔ territory domain_c07088b7d566_2 p c ∧
    fact domain_c07088b7d566_2.subject = .yes ∧ (domain_c07088b7d566_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c07088b7d566_2 p c fact other
example : check_c07088b7d566_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_c07088b7d566_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c07088b7d566_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文
第六十条　地表饮用水水源保护区内禁止下列行为：
（一）装载有毒污染物的车辆驶入；
（二）从事网箱养殖；
（三）从事水上旅游、游泳或者其他可能污染水源的活动。
地表饮用水水源准保护区内禁止从事网箱养殖。
分项禁止 · 「地表饮用水水源保护区内禁止下列行为：」
-/
def check_c07088b7d566_60 := review .prohibition 3
theorem rule_c07088b7d566_60 (xs : List Item) :
    check_c07088b7d566_60 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c07088b7d566_60 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c07088b7d566_60 (List.replicate 3 .no) = .clear := by decide
example : check_c07088b7d566_60 (List.replicate 3 .unknown) = .pending := by decide
example : check_c07088b7d566_60 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文
第六十一条　地下饮用水水源保护区内禁止下列行为：
（一）堆放和贮存易溶、含有毒污染物的废弃物；
（二）堆放垃圾、粪便及其他可能污染地下饮用水水源的固体废弃物；
（三）新建贮存液体化学原料、油类或者其他含有毒污染物物质的地下工程设施。
在地下饮用水水源准保护区内禁止堆放和贮存易溶、含有毒污染物的废弃物。
分项禁止 · 「地下饮用水水源保护区内禁止下列行为：」
-/
def check_c07088b7d566_61 := review .prohibition 3
theorem rule_c07088b7d566_61 (xs : List Item) :
    check_c07088b7d566_61 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c07088b7d566_61 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c07088b7d566_61 (List.replicate 3 .no) = .clear := by decide
example : check_c07088b7d566_61 (List.replicate 3 .unknown) = .pending := by decide
example : check_c07088b7d566_61 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、水库、塘坝、人工水道工程设施及其水体（以下统称河湖）的保护和管理。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、水库、塘坝、人工水道工程设施及其水体（以下统称河湖）的保护和管理。」
-/
def domain_67ba9cb96090_2 : Domain := ⟨"北京市", "", "的河流、湖泊、水库、塘坝、人工水道工程设施及其水体（以下统称河湖）的保护和管理", false⟩
def check_67ba9cb96090_2 := route domain_67ba9cb96090_2
theorem rule_67ba9cb96090_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67ba9cb96090_2 p c fact other = .included ↔ territory domain_67ba9cb96090_2 p c ∧
    fact domain_67ba9cb96090_2.subject = .yes ∧ (domain_67ba9cb96090_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67ba9cb96090_2 p c fact other
example : check_67ba9cb96090_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_67ba9cb96090_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67ba9cb96090_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第十八条　申请法律援助应当以书面形式提出，并填写申请表。以书面形式提出确有困难的，可以口头申请，由法律援助机构工作人员或者代为转交申请的有关机构工作人员作出书面记录。
申请法律援助应当提供下列材料：
（一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（二）经济困难证明；
（三）与申请法律援助事项有关的案件材料。
经济困难证明由申请人住所地街道办事处、乡镇人民政府出具。经济困难证明应当包括申请人家庭人口状况、就业状况、家庭人均收入等信息。
分项义务 · 「申请法律援助应当提供下列材料：」
-/
def check_6e07009da71d_18 := review .obligation 3
theorem rule_6e07009da71d_18 (xs : List Item) :
    check_6e07009da71d_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6e07009da71d_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6e07009da71d_18 (List.replicate 3 .yes) = .clear := by decide
example : check_6e07009da71d_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_6e07009da71d_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第三十一条　法律援助人员应当恪守职业道德和执业纪律，依法实施法律援助，维护受援人的合法权益，并不得实施下列行为：
（一）无正当理由拒绝、拖延或者终止实施法律援助；
（二）向受援人收取财物或者牟取其他不正当利益；
（三）不及时向受援人通报法律援助进展情况；
（四）泄露当事人的隐私。
分项禁止 · 「法律援助人员应当恪守职业道德和执业纪律，依法实施法律援助，维护受援人的合法权益，并不得实施下列行为：」
-/
def check_6e07009da71d_31 := review .prohibition 4
theorem rule_6e07009da71d_31 (xs : List Item) :
    check_6e07009da71d_31 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6e07009da71d_31 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6e07009da71d_31 (List.replicate 4 .no) = .clear := by decide
example : check_6e07009da71d_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_6e07009da71d_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第四十一条　编制本市各种地图的，必须符合下列要求：
（一）取得相应的测绘资质资格，并在确定的范围内编制地图；
（二）使用本市行政区域界线基础地理底图，作为基础底图；
（三）正确反映各要素的地理位置、形态、名称及相互关系；
（四）具备符合地图上使用目的的有关数据和专业内容。
分项义务 · 「编制本市各种地图的，必须符合下列要求：」
-/
def check_c48ba73bd3a9_41 := review .obligation 4
theorem rule_c48ba73bd3a9_41 (xs : List Item) :
    check_c48ba73bd3a9_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c48ba73bd3a9_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c48ba73bd3a9_41 (List.replicate 4 .yes) = .clear := by decide
example : check_c48ba73bd3a9_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_c48ba73bd3a9_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第四十五条　任何单位和个人不得实施下列行为：
（一）埋压、圈占、损坏、挪用消防设施和器材；
（二）超负荷用电，安装不合规格的保险丝、保险片；
（三）擅自拆改、安装燃气设施和用具；
（四）利用住宅生产、经营、储存易燃易爆危险品，在阳台堆放易燃易爆危险品；
（五）在依法设置禁火标志的场所及其他具有火灾、爆炸危险的场所吸烟、使用明火；
（六）在公共通道、楼梯、安全出口等部位堆物、堆料或者搭设棚屋；
（七）占用消防车通道。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_e9ae54ac125c_45 := review .prohibition 7
theorem rule_e9ae54ac125c_45 (xs : List Item) :
    check_e9ae54ac125c_45 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_e9ae54ac125c_45 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_e9ae54ac125c_45 (List.replicate 7 .no) = .clear := by decide
example : check_e9ae54ac125c_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_e9ae54ac125c_45 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文
第二十四条　列入名录的湿地的管理机构或者责任单位应当履行下列职责：
（一）贯彻执行有关湿地保护的法律、法规、规章和政策；
（二）制定并实施湿地保护管理工作制度；
（三）开展有关湿地资源调查并建立档案，组织湿地生态监测，及时分析监测结果，适时调整保护措施；
（四）组织实施湿地保护、恢复等建设工程；
（五）及时清理废弃的建筑物、构筑物等设施；
（六）制止破坏湿地的行为，并协助有关部门进行调查处理；
（七）组织开展生态展示、科普教育、生态旅游等活动；
（八）开展其他湿地保护活动。
分项义务 · 「列入名录的湿地的管理机构或者责任单位应当履行下列职责：」
-/
def check_89753a224609_24 := review .obligation 8
theorem rule_89753a224609_24 (xs : List Item) :
    check_89753a224609_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_89753a224609_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_89753a224609_24 (List.replicate 8 .yes) = .clear := by decide
example : check_89753a224609_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_89753a224609_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文
第十九条　单位和个人燃放烟花爆竹的，应当从具有许可证的销售网点购买，燃放时应当按照燃放说明正确、安全地燃放，并应当遵守下列规定：
（一）不得向人群、车辆、建筑物抛掷点燃的烟花爆竹；
（二）不得在建筑物内、屋顶、阳台燃放或者向外抛掷烟花爆竹；
（三）不得妨碍行人、车辆安全通行；
（四）不得采用其他危害国家、集体和他人人身、财产安全的方式燃放烟花爆竹；
（五）不得存放超过一箱或者重量超过30公斤的烟花爆竹。
十四周岁以下未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
分项义务 · 「单位和个人燃放烟花爆竹的，应当从具有许可证的销售网点购买，燃放时应当按照燃放说明正确、安全地燃放，并应当遵守下列规定：」
-/
def check_5f1c931419f0_19 := review .obligation 5
theorem rule_5f1c931419f0_19 (xs : List Item) :
    check_5f1c931419f0_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5f1c931419f0_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5f1c931419f0_19 (List.replicate 5 .yes) = .clear := by decide
example : check_5f1c931419f0_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f1c931419f0_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第二条　本条例适用于本市行政区域内燃气的规划、供应和使用，燃气设施的建设以及其他相关活动。
地域和事项 · 「本条例适用于本市行政区域内燃气的规划、供应和使用，燃气设施的建设以及其他相关活动。」
-/
def domain_5f15951357a5_2 : Domain := ⟨"北京市", "", "燃气的规划、供应和使用，燃气设施的建设以及其他相关活动", false⟩
def check_5f15951357a5_2 := route domain_5f15951357a5_2
theorem rule_5f15951357a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f15951357a5_2 p c fact other = .included ↔ territory domain_5f15951357a5_2 p c ∧
    fact domain_5f15951357a5_2.subject = .yes ∧ (domain_5f15951357a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f15951357a5_2 p c fact other
example : check_5f15951357a5_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_5f15951357a5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f15951357a5_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第二十六条　燃气供应企业销售瓶装燃气，应当遵守下列规定：
（一）向用户提供的气瓶、气质及气量应当符合国家和本市的规定；
（二）负责气瓶的维护、保养，按照规定涂敷气瓶颜色标志，并按照国家和本市有关规定，定期将气瓶送检验机构进行检验；
（三）只能充装、存放自有产权和供用气合同范围内的气瓶，气瓶应当经检验合格，且未超过报废期限；
（四）按照有关标准和规范充装、存放、运送气瓶，如实记录气瓶进出站时间；
（五）充装瓶装液化石油气的，应当从取得特许经营权的气源供应企业采购气源；
（六）销售的瓶装液化石油气来源于燃气发展规划确定的服务区域内的瓶装液化石油气充装企业。
燃气供应企业销售瓶装燃气，应当按照国家和本市有关规定，运用二维码等数据载体，逐步建立气瓶质量安全追溯信息平台。
分项义务 · 「燃气供应企业销售瓶装燃气，应当遵守下列规定：」
-/
def check_5f15951357a5_26 := review .obligation 6
theorem rule_5f15951357a5_26 (xs : List Item) :
    check_5f15951357a5_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f15951357a5_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f15951357a5_26 (List.replicate 6 .yes) = .clear := by decide
example : check_5f15951357a5_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f15951357a5_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第三十条　禁止在燃气使用中有下列行为：
（一）向未取得本市燃气经营许可证的单位或者个人购买燃气；
（二）向签订供用气合同以外的单位或者个人购买燃气；
（三）利用气瓶倒装燃气；
（四）摔、砸、滚动、倒置气瓶；
（五）加热气瓶、倾倒瓶内残液或者拆修瓶阀等附件；
（六）实施影响燃气计量表正常使用的行为；
（七）在安装燃气计量表、阀门等燃气设施的房间内堆放易燃易爆物品、居住和办公，在燃气设施的专用房间内使用明火；
（八）发现燃气设施或者用气设备异常、燃气泄漏、意外停气时，在现场使用明火、开关电器或者拨打电话；
（九）将燃气管道作为负重支架或者电器设备的接地导线；
（十）无正当理由拒绝入户安全检查，或者拒不整改用气安全隐患；
（十一）安装、使用国家和本市已明令淘汰或者已超出使用年限的用气设备；
（十二）其他危害公共安全和公共利益的燃气使用行为。
餐饮经营者使用瓶装液化石油气的，除遵守前款规定外，不得违反国家和本市有关餐饮经营者瓶装液化石油气安全使用条件中的强制性要求。
分项禁止 · 「禁止在燃气使用中有下列行为：」
-/
def check_5f15951357a5_30 := review .prohibition 12
theorem rule_5f15951357a5_30 (xs : List Item) :
    check_5f15951357a5_30 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_5f15951357a5_30 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_5f15951357a5_30 (List.replicate 12 .no) = .clear := by decide
example : check_5f15951357a5_30 (List.replicate 12 .unknown) = .pending := by decide
example : check_5f15951357a5_30 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第二十八条　业主应当履行下列义务：
（一）遵守临时管理规约、管理规约和业主大会议事规则；
（二）遵守物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
（三）执行业主大会的决定和业主大会授权业主委员会或者物业管理委员会作出的决定；
（四）配合物业服务人实施物业管理；
（五）按照国家和本市有关规定交纳专项维修资金；
（六）按时足额交纳物业费；
（七）履行房屋安全使用责任；
（八）按照规定分类投放生活垃圾；
（九）法律法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_f6387d871123_28 := review .obligation 9
theorem rule_f6387d871123_28 (xs : List Item) :
    check_f6387d871123_28 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f6387d871123_28 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f6387d871123_28 (List.replicate 9 .yes) = .clear := by decide
example : check_f6387d871123_28 (List.replicate 9 .unknown) = .pending := by decide
example : check_f6387d871123_28 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第四十四条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）拟定共有部分、共有资金使用与管理办法；
（四）监督专项维修资金的使用以及组织专项维修资金的补建、再次筹集；
（五）及时了解业主、物业使用人的意见和建议，督促业主交纳物业费，监督物业服务人履行物业服务合同；
（六）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况，每半年公示业主委员会委员、候补委员交纳物业费、停车费情况；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）在物业管理区域内配合行政执法机关开展执法工作；
（十一）配合、支持居民委员会、村民委员会依法履行职责，并接受其指导和监督；
（十二）业主大会赋予的其他职责。
业主委员会不得擅自决定本条例第三十四条第一款规定事项；业主大会不得授权业主委员会决定本条例第三十四条第一款规定事项。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_f6387d871123_44 := review .obligation 12
theorem rule_f6387d871123_44 (xs : List Item) :
    check_f6387d871123_44 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_f6387d871123_44 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_f6387d871123_44 (List.replicate 12 .yes) = .clear := by decide
example : check_f6387d871123_44 (List.replicate 12 .unknown) = .pending := by decide
example : check_f6387d871123_44 (List.replicate 11 .no) = .wrongCount := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第四十六条　业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：
（一）不再是本物业管理区域内业主；
（二）以书面形式向业主委员会提出辞职；
（三）因健康等原因无法履行职责且未提出辞职。
业主委员会委员一年内累计缺席业主委员会会议总次数一半以上，或者不再符合本条例第三十九条规定的委员条件的，业主委员会应当提请业主大会罢免其委员资格；业主委员会未提请的，街道办事处、乡镇人民政府可以责令业主委员会提请业主大会罢免有关委员资格。在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
列举情形之一 · 「业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：」
-/
def check_f6387d871123_46 := review .alternative 3
theorem rule_f6387d871123_46 (xs : List Item) :
    check_f6387d871123_46 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f6387d871123_46 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f6387d871123_46 (List.replicate 3 .no) = .clear := by decide
example : check_f6387d871123_46 (List.replicate 3 .unknown) = .pending := by decide
example : check_f6387d871123_46 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第五十三条　有下列情形之一的，可以组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
列举情形之一 · 「有下列情形之一的，可以组建物业管理委员会：」
-/
def check_f6387d871123_53 := review .alternative 3
theorem rule_f6387d871123_53 (xs : List Item) :
    check_f6387d871123_53 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f6387d871123_53 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f6387d871123_53 (List.replicate 3 .no) = .clear := by decide
example : check_f6387d871123_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_f6387d871123_53 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文
第二条　在本市行政区域内开展献血、采供血、临床用血及相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内开展献血、采供血、临床用血及相关管理活动，适用本条例。」
-/
def domain_04091771d681_2 : Domain := ⟨"北京市", "", "开展献血、采供血、临床用血及相关管理活动", false⟩
def check_04091771d681_2 := route domain_04091771d681_2
theorem rule_04091771d681_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04091771d681_2 p c fact other = .included ↔ territory domain_04091771d681_2 p c ∧
    fact domain_04091771d681_2.subject = .yes ∧ (domain_04091771d681_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04091771d681_2 p c fact other
example : check_04091771d681_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_04091771d681_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04091771d681_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文
第三十六条　生活垃圾分类管理责任人应当遵守下列规定：
（一）建立生活垃圾分类日常管理制度；
（二）在责任范围内开展生活垃圾分类知识宣传，指定专人负责指导、监督单位和个人进行生活垃圾分类；
（三）根据生活垃圾产生量和分类方法，按照相关规定设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器完好和整洁美观，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（四）明确不同种类生活垃圾的投放时间、地点，分类收集、贮存生活垃圾；
（五）将生活垃圾交由有资质的单位收集运输，并签订生活垃圾收集运输服务合同，合同示范文本由市城市管理部门会同相关部门制定并公布；
（六）及时制止翻拣、混合已分类的生活垃圾的行为；
（七）国家和本市的其他规定。
生活垃圾分类管理责任人发现投放人不按照分类标准投放的，有权要求其改正；投放人拒不改正的，生活垃圾分类管理责任人应当向城市管理综合执法部门报告。
市住房和城乡建设部门应当督促物业服务企业依法履行生活垃圾分类管理责任人义务。
分项义务 · 「生活垃圾分类管理责任人应当遵守下列规定：」
-/
def check_1cbc7a1b3f49_36 := review .obligation 7
theorem rule_1cbc7a1b3f49_36 (xs : List Item) :
    check_1cbc7a1b3f49_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1cbc7a1b3f49_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1cbc7a1b3f49_36 (List.replicate 7 .yes) = .clear := by decide
example : check_1cbc7a1b3f49_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_1cbc7a1b3f49_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文
第四十五条　收集、运输生活垃圾的单位应当遵守下列规定：
（一）按时、分类收集、运输不同种类的生活垃圾，根据生活垃圾收集量、分类方法、作业时间等因素，配备、使用符合标准的收集工具、运输车辆以及符合要求的人员；
（二）将生活垃圾分类运输至集中收集设施或者符合规定的转运、处理设施，不得混装混运，不得随意倾倒、丢弃、遗撒、堆放；
（三）建立生活垃圾管理台帐，记录生活垃圾来源、种类、数量、去向等情况，并向区城市管理部门报告；
（四）国家和本市的其他规定。
生活垃圾收集、运输单位发现生活垃圾分类管理责任人所交运的生活垃圾不符合分类标准的，有权要求其改正；生活垃圾分类管理责任人拒不改正的，生活垃圾收集、运输单位应当向城市管理综合执法部门报告。
分项义务 · 「收集、运输生活垃圾的单位应当遵守下列规定：」
-/
def check_1cbc7a1b3f49_45 := review .obligation 4
theorem rule_1cbc7a1b3f49_45 (xs : List Item) :
    check_1cbc7a1b3f49_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1cbc7a1b3f49_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1cbc7a1b3f49_45 (List.replicate 4 .yes) = .clear := by decide
example : check_1cbc7a1b3f49_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_1cbc7a1b3f49_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文
第五十二条　生活垃圾集中转运、处理设施的运行管理单位应当遵守下列规定：
（一）按照有关规定和技术标准处理生活垃圾；
（二）按照规定处置生活垃圾处理过程中产生的污水、废气、废渣、粉尘等，保证生活垃圾集中转运、处理设施的排放达到国家和本市有关标准；
（三）设置化验室或者委托专业化验机构，对生活垃圾、渗沥液等处理过程中常规参数进行检测，并建立检测档案；
（四）按照要求建设在线监管系统，对生活垃圾处理设施相关指标进行检测，并将数据传送至生活垃圾管理信息系统；
（五）建立生活垃圾处理台账，并按照要求向相关管理部门报送数据、报表以及相关情况；
（六）按照要求公开设施污染控制监测指标和处理设施运行数据；
（七）配套建设相应的参观、宣传设施，在规定的公众开放日接待社会公众参观、访问；
（八）国家和本市的其他规定。
生活垃圾集中转运、处理设施的运行管理单位接收生活垃圾时发现不符合分类标准的，有权要求生活垃圾收集、运输单位改正；拒不改正的，应当向城市管理综合执法部门报告。
分项义务 · 「生活垃圾集中转运、处理设施的运行管理单位应当遵守下列规定：」
-/
def check_1cbc7a1b3f49_52 := review .obligation 8
theorem rule_1cbc7a1b3f49_52 (xs : List Item) :
    check_1cbc7a1b3f49_52 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1cbc7a1b3f49_52 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1cbc7a1b3f49_52 (List.replicate 8 .yes) = .clear := by decide
example : check_1cbc7a1b3f49_52 (List.replicate 8 .unknown) = .pending := by decide
example : check_1cbc7a1b3f49_52 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文
第二条　本市行政区域内知识产权保护及相关活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权保护及相关活动，适用本条例。」
-/
def domain_37cf4ece56e5_2 : Domain := ⟨"北京市", "", "知识产权保护及相关活动", false⟩
def check_37cf4ece56e5_2 := route domain_37cf4ece56e5_2
theorem rule_37cf4ece56e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37cf4ece56e5_2 p c fact other = .included ↔ territory domain_37cf4ece56e5_2 p c ∧
    fact domain_37cf4ece56e5_2.subject = .yes ∧ (domain_37cf4ece56e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37cf4ece56e5_2 p c fact other
example : check_37cf4ece56e5_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_37cf4ece56e5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37cf4ece56e5_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文
第二条　本市行政区域内的禁毒工作，适用本条例。
地域和事项 · 「本市行政区域内的禁毒工作，适用本条例。」
-/
def domain_ea0d759128f0_2 : Domain := ⟨"北京市", "", "的禁毒工作", false⟩
def check_ea0d759128f0_2 := route domain_ea0d759128f0_2
theorem rule_ea0d759128f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea0d759128f0_2 p c fact other = .included ↔ territory domain_ea0d759128f0_2 p c ∧
    fact domain_ea0d759128f0_2.subject = .yes ∧ (domain_ea0d759128f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea0d759128f0_2 p c fact other
example : check_ea0d759128f0_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_ea0d759128f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea0d759128f0_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文
第三条　本条例适用于本市行政区域内的国家机关、社会团体、企业、事业单位、其他组织以及公民的科普活动。
地域和事项 · 「本条例适用于本市行政区域内的国家机关、社会团体、企业、事业单位、其他组织以及公民的科普活动。」
-/
def domain_d02355c26278_3 : Domain := ⟨"北京市", "", "的国家机关、社会团体、企业、事业单位、其他组织以及公民的科普活动", false⟩
def check_d02355c26278_3 := route domain_d02355c26278_3
theorem rule_d02355c26278_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d02355c26278_3 p c fact other = .included ↔ territory domain_d02355c26278_3 p c ∧
    fact domain_d02355c26278_3.subject = .yes ∧ (domain_d02355c26278_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d02355c26278_3 p c fact other
example : check_d02355c26278_3 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_d02355c26278_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d02355c26278_3 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文
第二十七条　科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）按照本条例的规定，面向公众开展科普工作，传播科学技术知识、科学方法和科学思想；
（三）抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争；
（四）加强现代科学知识的学习，提高自身业务水平。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_d02355c26278_27 := review .obligation 4
theorem rule_d02355c26278_27 (xs : List Item) :
    check_d02355c26278_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d02355c26278_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d02355c26278_27 (List.replicate 4 .yes) = .clear := by decide
example : check_d02355c26278_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_d02355c26278_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文
第二条　本市行政区域内突发公共卫生事件的预防与应急准备、监测预警、应急处置、应急保障和秩序恢复等活动，适用本条例。
本条例所称突发公共卫生事件，是指突然发生，造成或者可能造成社会公众健康严重损害的重大传染病疫情、群体性不明原因疾病、重大食物和职业中毒以及其他严重影响公众健康的事件。
突发公共卫生事件分为特别重大、重大、较大和一般四级。
地域和事项 · 「本市行政区域内突发公共卫生事件的预防与应急准备、监测预警、应急处置、应急保障和秩序恢复等活动，适用本条例。」
-/
def domain_d0d3c410d074_2 : Domain := ⟨"北京市", "", "突发公共卫生事件的预防与应急准备、监测预警、应急处置、应急保障和秩序恢复等活动", false⟩
def check_d0d3c410d074_2 := route domain_d0d3c410d074_2
theorem rule_d0d3c410d074_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0d3c410d074_2 p c fact other = .included ↔ territory domain_d0d3c410d074_2 p c ∧
    fact domain_d0d3c410d074_2.subject = .yes ∧ (domain_d0d3c410d074_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0d3c410d074_2 p c fact other
example : check_d0d3c410d074_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_d0d3c410d074_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0d3c410d074_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文
第三十九条　突发公共卫生事件的威胁和危害得到控制或者消除后，市、区人民政府应当采取下列措施：
（一）适时宣布终止应急响应，解除应急措施，恢复社会正常秩序；
（二）返还征用的财产，并对被征用单位和个人依法予以补偿；
（三）及时调查、分析突发公共卫生事件发生的原因、过程，对监测预警、信息报送、应急决策与处置等情况进行全面、客观评估，组织善后学习，必要时组织复盘演练，制定改进措施，完善相关应急预案。
分项义务 · 「突发公共卫生事件的威胁和危害得到控制或者消除后，市、区人民政府应当采取下列措施：」
-/
def check_d0d3c410d074_39 := review .obligation 3
theorem rule_d0d3c410d074_39 (xs : List Item) :
    check_d0d3c410d074_39 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d0d3c410d074_39 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d0d3c410d074_39 (List.replicate 3 .yes) = .clear := by decide
example : check_d0d3c410d074_39 (List.replicate 3 .unknown) = .pending := by decide
example : check_d0d3c410d074_39 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文
第二条　本条例适用于本市行政区域内的精神健康促进和精神疾病的预防、诊断、治疗、康复等精神卫生服务以及相关的行政管理活动。
地域和事项 · 「本条例适用于本市行政区域内的精神健康促进和精神疾病的预防、诊断、治疗、康复等精神卫生服务以及相关的行政管理活动。」
-/
def domain_20a816d10e6c_2 : Domain := ⟨"北京市", "", "的精神健康促进和精神疾病的预防、诊断、治疗、康复等精神卫生服务以及相关的行政管理活动", false⟩
def check_20a816d10e6c_2 := route domain_20a816d10e6c_2
theorem rule_20a816d10e6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20a816d10e6c_2 p c fact other = .included ↔ territory domain_20a816d10e6c_2 p c ∧
    fact domain_20a816d10e6c_2.subject = .yes ∧ (domain_20a816d10e6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20a816d10e6c_2 p c fact other
example : check_20a816d10e6c_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_20a816d10e6c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20a816d10e6c_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文
第三十三条　精神疾病患者的监护人或者近亲属应当履行下列职责：
（一）妥善看管、照顾精神疾病患者，防止其伤害自身、危害他人或者社会；
（二）根据医嘱，督促精神疾病患者接受治疗，为需要住院治疗的患者办理住院手续；
（三）为经诊断可以出院的精神疾病患者办理出院手续；
（四）帮助精神疾病患者接受康复治疗或者职业技能培训；
（五）法律、法规规定的其他职责。
分项义务 · 「精神疾病患者的监护人或者近亲属应当履行下列职责：」
-/
def check_20a816d10e6c_33 := review .obligation 5
theorem rule_20a816d10e6c_33 (xs : List Item) :
    check_20a816d10e6c_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_20a816d10e6c_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_20a816d10e6c_33 (List.replicate 5 .yes) = .clear := by decide
example : check_20a816d10e6c_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_20a816d10e6c_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文
第二条　在本市行政区域内开展自动驾驶汽车技术创新，基础设施规划建设，道路测试、示范应用、道路应用试点等活动，适用本条例。
本条例所称自动驾驶汽车，是指可以由自动驾驶系统操作在道路上安全行驶的汽车，包括按照国家标准具备有条件自动驾驶、高度自动驾驶、完全自动驾驶功能的汽车。
地域和事项 · 「在本市行政区域内开展自动驾驶汽车技术创新，基础设施规划建设，道路测试、示范应用、道路应用试点等活动，适用本条例。」
-/
def domain_ef82b6b0f7fb_2 : Domain := ⟨"北京市", "", "开展自动驾驶汽车技术创新，基础设施规划建设，道路测试、示范应用、道路应用试点等活动", false⟩
def check_ef82b6b0f7fb_2 := route domain_ef82b6b0f7fb_2
theorem rule_ef82b6b0f7fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef82b6b0f7fb_2 p c fact other = .included ↔ territory domain_ef82b6b0f7fb_2 p c ∧
    fact domain_ef82b6b0f7fb_2.subject = .yes ∧ (domain_ef82b6b0f7fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef82b6b0f7fb_2 p c fact other
example : check_ef82b6b0f7fb_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_ef82b6b0f7fb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef82b6b0f7fb_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文
第三十四条　市经济和信息化部门会同市交通、公安机关交通管理等部门每年对自动驾驶汽车创新应用活动情况进行评估，形成年度报告报送市人民政府，并向社会公布。年度报告应当包括下列内容：
（一）自动驾驶汽车创新应用措施落实情况；
（二）可以通行区域、道路与自动驾驶汽车技术、产业发展适应性；
（三）对道路通行效率、公众出行方式、汽车产业和科技发展的影响；
（四）其他需要报告的内容。
前款规定年度报告的结论可以作为调整自动驾驶汽车通行的区域、道路范围和完善相关政策措施的依据。
分项义务 · 「年度报告应当包括下列内容：」
-/
def check_ef82b6b0f7fb_34 := review .obligation 4
theorem rule_ef82b6b0f7fb_34 (xs : List Item) :
    check_ef82b6b0f7fb_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ef82b6b0f7fb_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ef82b6b0f7fb_34 (List.replicate 4 .yes) = .clear := by decide
example : check_ef82b6b0f7fb_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_ef82b6b0f7fb_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文
第三十七条　开展道路应用试点活动应当按照规定配备安全员、平台安全监控人员。安全员、平台安全监控人员应当掌握、遵守道路交通安全法律法规，并履行下列职责：
（一）按照操作规范监测、保障自动驾驶汽车安全运行；
（二）掌握车辆运行时的交通环境，根据平台安全监测、自动驾驶汽车系统提示和道路交通突发情况，及时发出预警、接管车辆控制权；
（三）发生交通事故时，配合公安机关交通管理部门做好事故责任认定、处理等工作；
（四）其他应当履行的安全职责。
道路应用试点主体应当建立健全安全员和平台安全监控人员的招录、培训、考核及管理制度。
分项义务 · 「安全员、平台安全监控人员应当掌握、遵守道路交通安全法律法规，并履行下列职责：」
-/
def check_ef82b6b0f7fb_37 := review .obligation 4
theorem rule_ef82b6b0f7fb_37 (xs : List Item) :
    check_ef82b6b0f7fb_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ef82b6b0f7fb_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ef82b6b0f7fb_37 (List.replicate 4 .yes) = .clear := by decide
example : check_ef82b6b0f7fb_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_ef82b6b0f7fb_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第二条　本市行政区域内取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动，适用本条例。
本条例所称节水，是指统筹生产、生活、生态用水，采取工程、管理、技术、经济等措施，控制用水总量，提高用水效率，扩大非常规水源利用，降低水资源消耗和损失，节约集约利用水资源的活动。
地域和事项 · 「本市行政区域内取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动，适用本条例。」
-/
def domain_a06122e15e49_2 : Domain := ⟨"北京市", "", "取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动", false⟩
def check_a06122e15e49_2 := route domain_a06122e15e49_2
theorem rule_a06122e15e49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a06122e15e49_2 p c fact other = .included ↔ territory domain_a06122e15e49_2 p c ∧
    fact domain_a06122e15e49_2.subject = .yes ∧ (domain_a06122e15e49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a06122e15e49_2 p c fact other
example : check_a06122e15e49_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_a06122e15e49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a06122e15e49_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第三十条　非居民用水户应当遵守下列规定：
（一）明确负责节水工作的机构或者人员；
（二）建立健全节水管理制度，开展节水宣传教育和培训，建设节水型单位；
（三）创造条件利用雨水、再生水等非常规水源；
（四）开展内部用水情况统计，实行两类以上不同用途用水分类装表计量和分级装表计量，加强水计量设施运行维护，建立用水台账；
（五）改造或者更换国家明令淘汰的落后的、耗水量高的技术、工艺、设备和产品；
（六）加强取用水设施设备的运行维护，保障节水设施正常运行，防止发生跑冒滴漏等情况。
分项义务 · 「非居民用水户应当遵守下列规定：」
-/
def check_a06122e15e49_30 := review .obligation 6
theorem rule_a06122e15e49_30 (xs : List Item) :
    check_a06122e15e49_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a06122e15e49_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a06122e15e49_30 (List.replicate 6 .yes) = .clear := by decide
example : check_a06122e15e49_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_a06122e15e49_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文
第十条　街道办事处应当依法履行下列职责：
（一）组织实施辖区与居民生活密切相关的公共服务工作，落实卫生健康、养老助残、社会救助、住房保障、就业创业、文化教育、体育事业和法律服务等领域的相关法律法规和政策；
（二）组织实施辖区环境保护、秩序治理、街区更新、物业管理监督、应急管理等城市管理工作，营造辖区良好发展环境；
（三）组织实施辖区平安建设工作，预防、排查、化解矛盾纠纷，维护社会和谐稳定；
（四）组织动员辖区单位和各类社会组织参与基层治理工作，统筹辖区资源，实现共建共治共享；
（五）推进社区发展建设，指导居民委员会工作，支持和促进居民依法自治，完善社区服务功能，提升社区治理水平；
（六）做好国防教育和兵役等工作；
（七）法律、法规、规章及市、区人民政府作出的决定、命令规定的其他职责。
本市建立街道办事处职责清单制度，依据法律、法规的规定确定街道办事处具体职责。街道办事处职责清单由市人民政府向社会公布。区人民政府可以结合本区实际细化职责清单。
未经市、区人民政府批准，街道办事处不承担市、区人民政府工作部门下达的其他职责。
分项义务 · 「街道办事处应当依法履行下列职责：」
-/
def check_bb64a57ec8c1_10 := review .obligation 7
theorem rule_bb64a57ec8c1_10 (xs : List Item) :
    check_bb64a57ec8c1_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bb64a57ec8c1_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bb64a57ec8c1_10 (List.replicate 7 .yes) = .clear := by decide
example : check_bb64a57ec8c1_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_bb64a57ec8c1_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文
第十三条　道路运输经营者应当遵守下列规定：
（一）按照许可的范围或者事项从事经营活动，接受道路运输管理机构和有关行政管理部门的监督检查；
（二）制定并执行服务标准和规程、收费管理、安全行车等规章制度；
（三）对从业人员加强法制教育、职业道德教育和专业技能培训；
（四）按照规定维护和检测运输车辆，确保车辆符合国家和本市规定的技术标准、排放标准和燃料消耗限值；
（五）运营中携带车辆营运证件、驾驶员资格证件以及其他规定的证件；
（六）按照国家和本市有关价格管理的规定，明码标价，合理收取费用；
（七）使用由税务部门监制的道路运输专用发票，不得伪造、涂改、倒卖、转借和转让专用发票；
（八）对服务对象提出的服务质量问题及时调查处理；
（九）按照规定向道路运输管理机构报送统计报表和信息。
分项义务 · 「道路运输经营者应当遵守下列规定：」
-/
def check_80728dd05c7f_13 := review .obligation 9
theorem rule_80728dd05c7f_13 (xs : List Item) :
    check_80728dd05c7f_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_80728dd05c7f_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_80728dd05c7f_13 (List.replicate 9 .yes) = .clear := by decide
example : check_80728dd05c7f_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_80728dd05c7f_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文
第十八条　客运经营者应当遵守下列规定：
（一）保持车辆性能良好，服务设施齐全，不得擅自改装车辆；
（二）为旅客提供良好的乘车环境，保持车辆清洁、卫生；
（三）不得强迫旅客乘车，不得甩客或者转由他人运送；
（四）在车辆指定位置喷涂经营者名称或者标识，悬挂标志牌，放置服务监督卡片并张贴票价表；
（五）按照规定执行本市的班线客运统一售票制度，不得擅自在客运场站外组织客源；
（六）班线客运在许可的线路、场站内，按照核准的经营范围、班次和时间运营，不得站外上客或者沿途揽客；
（七）包车客运按照约定的起始地、目的地和线路运输，不得承运包车合同之外的旅客，不得变相从事班线客运；
（八）跨省市客运的运营线路一端应当在车籍所在地，但执行道路运输管理机构下达的紧急包车任务的除外。
分项义务 · 「客运经营者应当遵守下列规定：」
-/
def check_80728dd05c7f_18 := review .obligation 8
theorem rule_80728dd05c7f_18 (xs : List Item) :
    check_80728dd05c7f_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_80728dd05c7f_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_80728dd05c7f_18 (List.replicate 8 .yes) = .clear := by decide
example : check_80728dd05c7f_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_80728dd05c7f_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文
第十五条　野生动物收容救护机构或者受托机构开展野生动物收容救护工作，应当遵守下列规定：
（一）建立收容救护档案，记录种类、数量、措施和状况等信息；
（二）执行国家和本市收容救护技术规范；
（三）提供适合生息繁衍的必要空间和卫生健康条件；
（四）不得虐待收容救护的野生动物；
（五）不得以收容救护为名从事买卖野生动物及其制品等法律法规规定的禁止行为；
（六）按照国家和本市有关规定处置收容救护的野生动物；
（七）定期向野生动物主管部门报告收容救护情况。
分项义务 · 「野生动物收容救护机构或者受托机构开展野生动物收容救护工作，应当遵守下列规定：」
-/
def check_57c160480a31_15 := review .obligation 7
theorem rule_57c160480a31_15 (xs : List Item) :
    check_57c160480a31_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_57c160480a31_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_57c160480a31_15 (List.replicate 7 .yes) = .clear := by decide
example : check_57c160480a31_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_57c160480a31_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文
第二十四条　从事人工繁育野生动物活动的单位，应当遵守下列规定：
（一）建立人工繁育野生动物档案，记载人工繁育的物种名称、数量、来源、繁殖、免疫和检疫等情况；
（二）建立溯源机制，记录物种系谱；
（三）有利于物种保护及其科学研究，使用人工繁育子代种源，不得破坏野外种群资源，因物种保护、科学研究等特殊情况确需使用野外种源的，应当提供合法来源证明；
（四）根据野生动物习性确保其具有必要的活动空间、卫生健康和生息繁衍条件；
（五）提供与繁育目的、种类、发展规模相适应的场所、设施、技术；
（六）按照有关动物防疫法律法规的规定，做好动物疫病的预防、控制、疫情报告和病死动物无害化处理等工作；
（七）执行相关野生动物人工繁育技术规范；
（八）不得虐待野生动物；
（九）定期向野生动物主管部门报告人工繁育情况，按月公示人工繁育野生动物的流向信息，并接受监督检查。
分项义务 · 「从事人工繁育野生动物活动的单位，应当遵守下列规定：」
-/
def check_57c160480a31_24 := review .obligation 9
theorem rule_57c160480a31_24 (xs : List Item) :
    check_57c160480a31_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_57c160480a31_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_57c160480a31_24 (List.replicate 9 .yes) = .clear := by decide
example : check_57c160480a31_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_57c160480a31_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文
第二条　本市行政区域内长城和相关文化遗产、长城赋存环境的保护利用活动，适用本条例。
本条例所称长城，包括长城的墙体、城堡、关隘、烽火台、敌楼、挡马墙等。
受保护的长城点段由文物部门认定并公布。
地域和事项 · 「本市行政区域内长城和相关文化遗产、长城赋存环境的保护利用活动，适用本条例。」
-/
def domain_d89de885c8e2_2 : Domain := ⟨"北京市", "", "长城和相关文化遗产、长城赋存环境的保护利用活动", false⟩
def check_d89de885c8e2_2 := route domain_d89de885c8e2_2
theorem rule_d89de885c8e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d89de885c8e2_2 p c fact other = .included ↔ territory domain_d89de885c8e2_2 p c ∧
    fact domain_d89de885c8e2_2.subject = .yes ∧ (domain_d89de885c8e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d89de885c8e2_2 p c fact other
example : check_d89de885c8e2_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_d89de885c8e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d89de885c8e2_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第二条　本市行政区域内的企业、实行企业化管理的事业单位和民办非企业单位（以下统称用人单位）与本单位职工进行集体协商，签订和履行集体合同，适用本条例。
地域和事项 · 「本市行政区域内的企业、实行企业化管理的事业单位和民办非企业单位（以下统称用人单位）与本单位职工进行集体协商，签订和履行集体合同，适用本条例。」
-/
def domain_6c4a53bd9021_2 : Domain := ⟨"北京市", "", "的企业、实行企业化管理的事业单位和民办非企业单位（以下统称用人单位）与本单位职工进行集体协商，签订和履行集体合同", false⟩
def check_6c4a53bd9021_2 := route domain_6c4a53bd9021_2
theorem rule_6c4a53bd9021_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c4a53bd9021_2 p c fact other = .included ↔ territory domain_6c4a53bd9021_2 p c ∧
    fact domain_6c4a53bd9021_2.subject = .yes ∧ (domain_6c4a53bd9021_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c4a53bd9021_2 p c fact other
example : check_6c4a53bd9021_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_6c4a53bd9021_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c4a53bd9021_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第十三条　协商代表应当履行下列职责：
（一）参加集体协商，真实反映本方意愿，维护合法利益；
（二）接受本方人员质询，及时向本方人员公布协商情况并征求意见；
（三）提供与集体协商有关的情况和资料；
（四）参加集体协商争议的处理；
（五）及时向本方全体人员公布生效的集体合同；
（六）监督集体合同的履行；
（七）法律、法规和规章规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_6c4a53bd9021_13 := review .obligation 7
theorem rule_6c4a53bd9021_13 (xs : List Item) :
    check_6c4a53bd9021_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6c4a53bd9021_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6c4a53bd9021_13 (List.replicate 7 .yes) = .clear := by decide
example : check_6c4a53bd9021_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_6c4a53bd9021_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第二条　本市行政区域内非机动车的生产、销售、登记、通行、停放、充电换电以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内非机动车的生产、销售、登记、通行、停放、充电换电以及相关管理活动，适用本条例。」
-/
def domain_3b6d4c5db074_2 : Domain := ⟨"北京市", "", "非机动车的生产、销售、登记、通行、停放、充电换电以及相关管理活动", false⟩
def check_3b6d4c5db074_2 := route domain_3b6d4c5db074_2
theorem rule_3b6d4c5db074_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b6d4c5db074_2 p c fact other = .included ↔ territory domain_3b6d4c5db074_2 p c ∧
    fact domain_3b6d4c5db074_2.subject = .yes ∧ (domain_3b6d4c5db074_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b6d4c5db074_2 p c fact other
example : check_3b6d4c5db074_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_3b6d4c5db074_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b6d4c5db074_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第二十三条　驾驶已登记并领取牌证的非机动车上道路行驶，应当遵守下列规定：
（一）按照规定悬挂号牌，保持号牌清晰、完整，不得遮挡、污损、破坏；
（二）不得使用伪造、变造的行驶证、号牌，不得使用其他车辆的行驶证、号牌。
禁止伪造、变造、买卖非机动车行驶证、号牌。
分项义务 · 「驾驶已登记并领取牌证的非机动车上道路行驶，应当遵守下列规定：」
-/
def check_3b6d4c5db074_23 := review .obligation 2
theorem rule_3b6d4c5db074_23 (xs : List Item) :
    check_3b6d4c5db074_23 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_3b6d4c5db074_23 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_3b6d4c5db074_23 (List.replicate 2 .yes) = .clear := by decide
example : check_3b6d4c5db074_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_3b6d4c5db074_23 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第三十八条　本市对互联网租赁自行车（含互联网租赁电动自行车，下同）实施总量调控。
市交通部门根据城市空间承载能力、停放资源、市民出行需求等建立互联网租赁自行车总量调控管理机制，履行下列职责：
（一）制定行业发展政策、规范和标准；
（二）建立行业监管和服务平台，实行电子标签管理制度，对经营活动实行动态管理；
（三）建立质量检测、经营者信用等级评定和监督管理信息公示制度，以及行业服务质量信用考核机制；
（四）设置、协调允许停放区域、禁止停放区域，对禁止停放区域实行目录管理；
（五）对在履行职责中知悉的个人信息、隐私和商业秘密严格保密。
分项义务 · 「市交通部门根据城市空间承载能力、停放资源、市民出行需求等建立互联网租赁自行车总量调控管理机制，履行下列职责：」
-/
def check_3b6d4c5db074_38 := review .obligation 5
theorem rule_3b6d4c5db074_38 (xs : List Item) :
    check_3b6d4c5db074_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b6d4c5db074_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b6d4c5db074_38 (List.replicate 5 .yes) = .clear := by decide
example : check_3b6d4c5db074_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b6d4c5db074_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十条　市邮政管理、商务等行业主管部门应当加强对利用非机动车开展快递、外卖等服务活动的快递经营者、电子商务平台经营者和其他相关经营者的监管，履行下列职责：
（一）制定行业安全管理制度和规范；
（二）指导经营者依法落实安全管理主体责任，完善服务安全管理制度，合理制定并优化算法规则，对从业人员进行安全教育；
（三）会同公安机关交通管理、消防救援等部门根据行业发展特点和发展需求制定行业车辆管理办法，明确车辆性能以及登记、检测、日常管理等具体要求；
（四）会同公安机关交通管理等部门对相关经营者履行安全管理责任的情况进行检查，向经营者通报从业人员道路交通安全违法、事故情况；
（五）对在履行职责中知悉的个人信息、隐私和商业秘密严格保密。
利用非机动车开展有关服务活动的行业主管部门不明确的，由市人民政府指定。
分项义务 · 「市邮政管理、商务等行业主管部门应当加强对利用非机动车开展快递、外卖等服务活动的快递经营者、电子商务平台经营者和其他相关经营者的监管，履行下列职责：」
-/
def check_3b6d4c5db074_40 := review .obligation 5
theorem rule_3b6d4c5db074_40 (xs : List Item) :
    check_3b6d4c5db074_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b6d4c5db074_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b6d4c5db074_40 (List.replicate 5 .yes) = .clear := by decide
example : check_3b6d4c5db074_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b6d4c5db074_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十一条　利用非机动车开展快递、外卖等服务活动的快递经营者、电子商务平台经营者和其他相关经营者，应当遵守下列规定：
（一）将非机动车安全管理纳入内部安全管理制度，制定文明交通行为守则，明确安全责任人；
（二）建立健全从业人员、非机动车管理制度以及信息档案，规范非机动车的使用、保养、维修、检查，保持车辆及其电池、充电器等产品符合国家标准；
（三）明示从业人员的交通、消防等安全责任，定期对驾驶人开展相关法律法规教育、培训和考核，保证驾驶人具备必要的安全知识；
（四）结合政府有关部门通报的从业人员道路交通安全违法、事故情况，完善奖励惩戒机制；
（五）使用电动自行车的，监督从业人员使用专用号牌车辆，规范停车，安全充电，保持车辆安全性能良好，及时处理道路交通安全违法行为；
（六）按照国家有关规定参加保险；
（七）如实记录并向邮政管理、商务、公安机关交通管理、消防救援等有关部门提供非机动车行驶的相关数据，协助核实确定违法行为；
（八）法律法规规定的其他交通安全管理义务。
平台经营者应当依法履行算法备案手续，制定算法规则时应当遵守法律法规和道路交通规则，充分考虑交通安全，合理确定配送时间、路线等标准和要求，定期开展算法审核、评估、验证，动态优化算法规则，保障从业人员依法、安全、文明驾驶。
鼓励利用非机动车开展快递、外卖等服务活动的经营者，通过为从业人员购买第三者责任险、驾驶人员人身意外伤害险等方式提高偿付能力；为从业人员统一配发车辆。
分项义务 · 「利用非机动车开展快递、外卖等服务活动的快递经营者、电子商务平台经营者和其他相关经营者，应当遵守下列规定：」
-/
def check_3b6d4c5db074_41 := review .obligation 8
theorem rule_3b6d4c5db074_41 (xs : List Item) :
    check_3b6d4c5db074_41 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3b6d4c5db074_41 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3b6d4c5db074_41 (List.replicate 8 .yes) = .clear := by decide
example : check_3b6d4c5db074_41 (List.replicate 8 .unknown) = .pending := by decide
example : check_3b6d4c5db074_41 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文
第二十七条　市、区文化和旅游主管部门对代表性项目可以认定项目保护单位。
项目保护单位应当具备下列条件：
（一）拥有该项目相对完整的资料或者代表性传承人；
（二）具备制定和实施该代表性项目保护计划的能力；
（三）具备开展传承、展示活动的场所和条件。
本市鼓励具备前款规定的条件、愿意承担某项代表性项目保护职责的企业事业单位和社会组织，申请成为项目保护单位。
市、区文化和旅游主管部门参照本条例代表性项目评审的有关规定认定项目保护单位并予以公布。
分项义务 · 「项目保护单位应当具备下列条件：」
-/
def check_b5d83e6244aa_27 := review .obligation 3
theorem rule_b5d83e6244aa_27 (xs : List Item) :
    check_b5d83e6244aa_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b5d83e6244aa_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b5d83e6244aa_27 (List.replicate 3 .yes) = .clear := by decide
example : check_b5d83e6244aa_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_b5d83e6244aa_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文
第二十八条　项目保护单位应当履行下列职责：
（一）制定并实施该代表性项目保护计划；
（二）收集、整理代表性项目的资料、实物并建档；
（三）保护代表性项目的资料、实物、建筑物、构筑物和场所；
（四）开展代表性项目的研究、宣传、展示、交流等活动；
（五）为代表性项目的传承及相关活动提供必要条件；
（六）向市、区文化和旅游主管部门报告项目保护情况。
项目保护单位开展非物质文化遗产保护工作，市、区文化和旅游主管部门应当通过补助、奖励等方式予以资金支持。
分项义务 · 「项目保护单位应当履行下列职责：」
-/
def check_b5d83e6244aa_28 := review .obligation 6
theorem rule_b5d83e6244aa_28 (xs : List Item) :
    check_b5d83e6244aa_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5d83e6244aa_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5d83e6244aa_28 (List.replicate 6 .yes) = .clear := by decide
example : check_b5d83e6244aa_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5d83e6244aa_28 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
