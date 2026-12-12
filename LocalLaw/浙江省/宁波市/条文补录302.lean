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

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文
第二条　本条例适用于本市行政区域内科技创新及其相关服务和管理活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新及其相关服务和管理活动。」
-/
def domain_934c12544aa9_2 : Domain := ⟨"浙江省", "宁波市", "科技创新及其相关服务和管理活动", false⟩
def check_934c12544aa9_2 := route domain_934c12544aa9_2
theorem rule_934c12544aa9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_934c12544aa9_2 p c fact other = .included ↔ territory domain_934c12544aa9_2 p c ∧
    fact domain_934c12544aa9_2.subject = .yes ∧ (domain_934c12544aa9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_934c12544aa9_2 p c fact other
example : check_934c12544aa9_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_934c12544aa9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_934c12544aa9_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文
第二条　本市行政区域内烟花爆竹的经营、燃放等安全管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的经营、燃放等安全管理活动，适用本规定。」
-/
def domain_e866cfd8a3b3_2 : Domain := ⟨"浙江省", "宁波市", "烟花爆竹的经营、燃放等安全管理活动", false⟩
def check_e866cfd8a3b3_2 := route domain_e866cfd8a3b3_2
theorem rule_e866cfd8a3b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e866cfd8a3b3_2 p c fact other = .included ↔ territory domain_e866cfd8a3b3_2 p c ∧
    fact domain_e866cfd8a3b3_2.subject = .yes ∧ (domain_e866cfd8a3b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e866cfd8a3b3_2 p c fact other
example : check_e866cfd8a3b3_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_e866cfd8a3b3_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e866cfd8a3b3_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文
第十一条　燃放烟花爆竹应当遵守下列规定：
（一）不得将点燃的烟花爆竹向行人、车辆、建筑物、构筑物投射；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
十四周岁以下的未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
分项义务 · 「燃放烟花爆竹应当遵守下列规定：」
-/
def check_e866cfd8a3b3_11 := review .obligation 3
theorem rule_e866cfd8a3b3_11 (xs : List Item) :
    check_e866cfd8a3b3_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e866cfd8a3b3_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e866cfd8a3b3_11 (List.replicate 3 .yes) = .clear := by decide
example : check_e866cfd8a3b3_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_e866cfd8a3b3_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文
第二条　本条例适用于本市行政区域内职业技能培训及其相关管理活动。
本条例所称职业技能培训，是指对劳动者开展的从事某种职业或者实现职业发展所需的职业道德、技术业务知识和实际操作能力等方面的培训，包括就业前培训、在职培训、再就业培训、创业培训等。
地域和事项 · 「本条例适用于本市行政区域内职业技能培训及其相关管理活动。」
-/
def domain_f6abd23a9fe9_2 : Domain := ⟨"浙江省", "宁波市", "职业技能培训及其相关管理活动", false⟩
def check_f6abd23a9fe9_2 := route domain_f6abd23a9fe9_2
theorem rule_f6abd23a9fe9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6abd23a9fe9_2 p c fact other = .included ↔ territory domain_f6abd23a9fe9_2 p c ∧
    fact domain_f6abd23a9fe9_2.subject = .yes ∧ (domain_f6abd23a9fe9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6abd23a9fe9_2 p c fact other
example : check_f6abd23a9fe9_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_f6abd23a9fe9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6abd23a9fe9_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文
第三条　本条例适用于本市行政区域内的职业教育校企合作及其扶持和保障。
地域和事项 · 「本条例适用于本市行政区域内的职业教育校企合作及其扶持和保障。」
-/
def domain_e16403980e23_3 : Domain := ⟨"浙江省", "宁波市", "的职业教育校企合作及其扶持和保障", false⟩
def check_e16403980e23_3 := route domain_e16403980e23_3
theorem rule_e16403980e23_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e16403980e23_3 p c fact other = .included ↔ territory domain_e16403980e23_3 p c ∧
    fact domain_e16403980e23_3.subject = .yes ∧ (domain_e16403980e23_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_e16403980e23_3 p c fact other
example : check_e16403980e23_3 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_e16403980e23_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e16403980e23_3 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第二条　本条例适用于本市行政区域内节约能源(以下简称节能)及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内节约能源(以下简称节能)及其相关的管理活动。」
-/
def domain_1787aa1f89ec_2 : Domain := ⟨"浙江省", "宁波市", "节约能源(以下简称节能)及其相关的管理活动", false⟩
def check_1787aa1f89ec_2 := route domain_1787aa1f89ec_2
theorem rule_1787aa1f89ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1787aa1f89ec_2 p c fact other = .included ↔ territory domain_1787aa1f89ec_2 p c ∧
    fact domain_1787aa1f89ec_2.subject = .yes ∧ (domain_1787aa1f89ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1787aa1f89ec_2 p c fact other
example : check_1787aa1f89ec_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_1787aa1f89ec_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1787aa1f89ec_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第二十一条　节能行政主管部门和相关部门在监督管理中发现重点用能单位有下列情形之一的，应当开展现场调查，委托节能服务机构实施用能设备能源效率检测，责令实施能源审计，并提出书面整改要求，限期整改：
（一）无正当理由，未实现上年度节能目标的；
（二）能源计量数据、统计数据有明显错误的；
（三）能源利用效率低于同行业平均水平的；
（四）节能管理制度不健全、节能措施不落实、能源利用效率低的其他情形。
节能行政主管部门应当对重点用能单位实行一定周期循环的电平衡测试和热效率测试制度。
列举情形之一 · 「节能行政主管部门和相关部门在监督管理中发现重点用能单位有下列情形之一的，应当开展现场调查，委托节能服务机构实施用能设备能源效率检测，责令实施能源审计，并提出书面整改要求，限期整改：」
-/
def check_1787aa1f89ec_21 := review .alternative 4
theorem rule_1787aa1f89ec_21 (xs : List Item) :
    check_1787aa1f89ec_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1787aa1f89ec_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1787aa1f89ec_21 (List.replicate 4 .no) = .clear := by decide
example : check_1787aa1f89ec_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_1787aa1f89ec_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第二条　本条例适用于本市行政区域内菜市场规划、建设、经营及其相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内菜市场规划、建设、经营及其相关监督管理活动。」
-/
def domain_e4bc445c2a98_2 : Domain := ⟨"浙江省", "宁波市", "菜市场规划、建设、经营及其相关监督管理活动", false⟩
def check_e4bc445c2a98_2 := route domain_e4bc445c2a98_2
theorem rule_e4bc445c2a98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4bc445c2a98_2 p c fact other = .included ↔ territory domain_e4bc445c2a98_2 p c ∧
    fact domain_e4bc445c2a98_2.subject = .yes ∧ (domain_e4bc445c2a98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4bc445c2a98_2 p c fact other
example : check_e4bc445c2a98_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_e4bc445c2a98_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4bc445c2a98_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第十八条　场内经营者应当履行下列义务：
（一）在商位显著位置公示营业执照及相关许可证，自产自销农民应当公示承诺书和农产品相关生产信息；
（二）向举办者提供合格证明、产地证明或者购货凭证，配合举办者按照规定开展食用农产品检测等；
（三）销售直接入口食品、熟食制品的经营人员规范使用防尘、防蝇、防鼠、防虫设施设备，穿戴符合有关规定的工作衣、帽、口罩，并持有有效健康证；
（四）使用合格的计量器具，不得使用设置作弊装置或者作弊功能的计量器具，不得破坏计量检定封签（印）或者防作弊装置；
（五）实行明码标价、诚信经营，不得有价格欺诈、囤积居奇、缺斤少两等行为，水产等食品捆扎物的重量、材料等按照国家、省、市有关标准执行；
（六）销售物品陈列整齐有序，不得有违规占道、扩摊、搭建或者流动经营等行为；
（七）安全用电，电器产品的安装及线路、管路的敷设符合消防技术标准和管理规定；
（八）遵守生活垃圾分类管理规定，及时清理商位内的积水、废弃物和易引发病媒生物孳生的其他污染物；
（九）法律、法规规定的其他义务。
分项义务 · 「场内经营者应当履行下列义务：」
-/
def check_e4bc445c2a98_18 := review .obligation 9
theorem rule_e4bc445c2a98_18 (xs : List Item) :
    check_e4bc445c2a98_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e4bc445c2a98_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e4bc445c2a98_18 (List.replicate 9 .yes) = .clear := by decide
example : check_e4bc445c2a98_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_e4bc445c2a98_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文
第三条　本条例适用于本市行政区域内的遗体捐献及其管理活动。
地域和事项 · 「本条例适用于本市行政区域内的遗体捐献及其管理活动。」
-/
def domain_9b3b24247644_3 : Domain := ⟨"浙江省", "宁波市", "的遗体捐献及其管理活动", false⟩
def check_9b3b24247644_3 := route domain_9b3b24247644_3
theorem rule_9b3b24247644_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b3b24247644_3 p c fact other = .included ↔ territory domain_9b3b24247644_3 p c ∧
    fact domain_9b3b24247644_3.subject = .yes ∧ (domain_9b3b24247644_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b3b24247644_3 p c fact other
example : check_9b3b24247644_3 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_9b3b24247644_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b3b24247644_3 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第二条　本市行政区域内院前医疗急救服务及其保障监督等，适用本条例。
本条例所称院前医疗急救服务，是指由承担院前医疗急救服务工作的机构按照统一指挥调度，将急危重症患者送达医疗卫生机构救治前开展的以现场抢救、转运途中紧急救治和监护为主的医疗服务活动。
本条例所称承担院前医疗急救服务工作的机构，包括急救中心、其他由卫生健康主管部门确定的承担院前医疗急救服务工作的医院和基层医疗卫生机构（以下简称其他院前医疗急救服务机构）。
地域和事项 · 「本市行政区域内院前医疗急救服务及其保障监督等，适用本条例。」
-/
def domain_459dbc8a5f25_2 : Domain := ⟨"浙江省", "宁波市", "院前医疗急救服务及其保障监督等", false⟩
def check_459dbc8a5f25_2 := route domain_459dbc8a5f25_2
theorem rule_459dbc8a5f25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_459dbc8a5f25_2 p c fact other = .included ↔ territory domain_459dbc8a5f25_2 p c ∧
    fact domain_459dbc8a5f25_2.subject = .yes ∧ (domain_459dbc8a5f25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_459dbc8a5f25_2 p c fact other
example : check_459dbc8a5f25_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_459dbc8a5f25_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_459dbc8a5f25_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第二条　本市行政区域内非机动车的生产、销售、登记、通行、停放以及其他相关管理活动，适用本条例。
本条例所称的非机动车，是指以人力或者畜力驱动，上道路行驶的交通工具，以及虽有动力装置驱动但设计最高时速、空车质量、外形尺寸符合有关国家标准的电动自行车、残疾人机动轮椅车等交通工具。
地域和事项 · 「本市行政区域内非机动车的生产、销售、登记、通行、停放以及其他相关管理活动，适用本条例。」
-/
def domain_019cb12078a6_2 : Domain := ⟨"浙江省", "宁波市", "非机动车的生产、销售、登记、通行、停放以及其他相关管理活动", false⟩
def check_019cb12078a6_2 := route domain_019cb12078a6_2
theorem rule_019cb12078a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_019cb12078a6_2 p c fact other = .included ↔ territory domain_019cb12078a6_2 p c ∧
    fact domain_019cb12078a6_2.subject = .yes ∧ (domain_019cb12078a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_019cb12078a6_2 p c fact other
example : check_019cb12078a6_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_019cb12078a6_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_019cb12078a6_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十四条　具有下列情形之一的，由公安机关交通管理部门依法处理：
（一）违反本条例第十一条第二款规定，驾驶拼装、改装的电动自行车、残疾人机动轮椅车上道路行驶的，责令恢复原状，处五十元罚款，并收缴拼装、改装装置；
（二）违反本条例第十二条第一款、第十六条规定，驾驶未经注册登记或者未悬挂号牌的电动自行车、残疾人机动轮椅车、人力三轮车的，处五十元罚款、依法扣留车辆。
公安机关交通管理部门依法对前款违法行为进行查处时,发现相关车辆不符合国家标准的,应当将有关违法生产、销售、维修的经营性信息告知市场监督管理部门。市场监督管理部门应当及时依法查处。
列举情形之一 · 「具有下列情形之一的，由公安机关交通管理部门依法处理：」
-/
def check_019cb12078a6_34 := review .alternative 2
theorem rule_019cb12078a6_34 (xs : List Item) :
    check_019cb12078a6_34 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_019cb12078a6_34 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_019cb12078a6_34 (List.replicate 2 .no) = .clear := by decide
example : check_019cb12078a6_34 (List.replicate 2 .unknown) = .pending := by decide
example : check_019cb12078a6_34 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护以及相关管理活动。」
-/
def domain_518174251823_2 : Domain := ⟨"浙江省", "宁波市", "非物质文化遗产的保护以及相关管理活动", false⟩
def check_518174251823_2 := route domain_518174251823_2
theorem rule_518174251823_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_518174251823_2 p c fact other = .included ↔ territory domain_518174251823_2 p c ∧
    fact domain_518174251823_2.subject = .yes ∧ (domain_518174251823_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_518174251823_2 p c fact other
example : check_518174251823_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_518174251823_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_518174251823_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
