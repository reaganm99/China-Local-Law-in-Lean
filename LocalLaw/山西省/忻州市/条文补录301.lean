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

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文
第二条　本条例适用于本市行政区域内乡村人居环境治理及其有关管理活动。
地域和事项 · 「本条例适用于本市行政区域内乡村人居环境治理及其有关管理活动。」
-/
def domain_e42f7b6b9aee_2 : Domain := ⟨"山西省", "忻州市", "乡村人居环境治理及其有关管理活动", false⟩
def check_e42f7b6b9aee_2 := route domain_e42f7b6b9aee_2
theorem rule_e42f7b6b9aee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e42f7b6b9aee_2 p c fact other = .included ↔ territory domain_e42f7b6b9aee_2 p c ∧
    fact domain_e42f7b6b9aee_2.subject = .yes ∧ (domain_e42f7b6b9aee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e42f7b6b9aee_2 p c fact other
example : check_e42f7b6b9aee_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_e42f7b6b9aee_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e42f7b6b9aee_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文
第十七条　五台山风景名胜区内禁止下列行为：
（一）开山、采石、开矿、挖沙、取土、开荒、修坟立碑等破坏景观植被、地形、地貌等活动；
（二）修建存储爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）以围、填、堵、截等方式破坏自然水系；
（四）采伐、毁坏古树名木；
（五）在景物、设施上刻划、涂污或者乱扔垃圾等；
（六）攀折林木，毁坏绿地；
（七）擅自捕猎野生动物；
（八）倾倒建筑垃圾和工程渣土；
（九）生产、经营、运输、携带、燃放烟花爆竹；
（十）露天焚烧垃圾、秸秆、落叶；
（十一）在非指定区域吸烟、烧香、燃烛；
（十二）损毁园林建筑、雕塑、界桩等；
（十三）占道经营、强行揽客、欺骗和敲诈游客等；
（十四）法律、法规禁止的其他活动。
分项禁止 · 「五台山风景名胜区内禁止下列行为：」
-/
def check_0862ef7bf1b2_17 := review .prohibition 14
theorem rule_0862ef7bf1b2_17 (xs : List Item) :
    check_0862ef7bf1b2_17 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_0862ef7bf1b2_17 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_0862ef7bf1b2_17 (List.replicate 14 .no) = .clear := by decide
example : check_0862ef7bf1b2_17 (List.replicate 14 .unknown) = .pending := by decide
example : check_0862ef7bf1b2_17 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文
第二条　本市行政区域内从事亚高山草甸的规划、保护、利用和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内从事亚高山草甸的规划、保护、利用和管理等活动，适用本条例。」
-/
def domain_a749ce24d6e2_2 : Domain := ⟨"山西省", "忻州市", "从事亚高山草甸的规划、保护、利用和管理等活动", false⟩
def check_a749ce24d6e2_2 := route domain_a749ce24d6e2_2
theorem rule_a749ce24d6e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a749ce24d6e2_2 p c fact other = .included ↔ territory domain_a749ce24d6e2_2 p c ∧
    fact domain_a749ce24d6e2_2.subject = .yes ∧ (domain_a749ce24d6e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a749ce24d6e2_2 p c fact other
example : check_a749ce24d6e2_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_a749ce24d6e2_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a749ce24d6e2_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文
第二条　本市行政区域内地热水资源的开发、利用和保护等活动，适用本条例。
地域和事项 · 「本市行政区域内地热水资源的开发、利用和保护等活动，适用本条例。」
-/
def domain_dd9d1d476297_2 : Domain := ⟨"山西省", "忻州市", "地热水资源的开发、利用和保护等活动", false⟩
def check_dd9d1d476297_2 := route domain_dd9d1d476297_2
theorem rule_dd9d1d476297_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd9d1d476297_2 p c fact other = .included ↔ territory domain_dd9d1d476297_2 p c ∧
    fact domain_dd9d1d476297_2.subject = .yes ∧ (domain_dd9d1d476297_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd9d1d476297_2 p c fact other
example : check_dd9d1d476297_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_dd9d1d476297_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd9d1d476297_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第二条　本市行政区域内的家政服务以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内的家政服务以及相关活动，适用本条例。」
-/
def domain_bbe16b5affee_2 : Domain := ⟨"山西省", "忻州市", "的家政服务以及相关活动", false⟩
def check_bbe16b5affee_2 := route domain_bbe16b5affee_2
theorem rule_bbe16b5affee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbe16b5affee_2 p c fact other = .included ↔ territory domain_bbe16b5affee_2 p c ∧
    fact domain_bbe16b5affee_2.subject = .yes ∧ (domain_bbe16b5affee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbe16b5affee_2 p c fact other
example : check_bbe16b5affee_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_bbe16b5affee_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbe16b5affee_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第八条　家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，应当履行下列义务：
（一）查验其有效身份证明、健康证明、体检结论、家政服务评价、服务纠纷及其处理情况；
（二）了解其从业经历、服务技能、家庭住址；
（三）如实向家政服务消费者、家政服务人员告知家政服务相关信息；
（四）接受并协调解决家政服务消费者、家政服务人员的投诉；
（五）开展服务技能培训和安全教育；
（六）法律、法规规定的其他义务。
分项义务 · 「家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，应当履行下列义务：」
-/
def check_bbe16b5affee_8 := review .obligation 6
theorem rule_bbe16b5affee_8 (xs : List Item) :
    check_bbe16b5affee_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bbe16b5affee_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bbe16b5affee_8 (List.replicate 6 .yes) = .clear := by decide
example : check_bbe16b5affee_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_bbe16b5affee_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十二条　家政服务人员应当履行下列义务：
（一）遵守国家法律、法规，尊重社会公德，依法遵守家政服务机构规章制度；
（二）如实向家政服务机构提供本人身份、学历、健康、技能等资格证明材料，提供真实有效的住址和联系方式；
（三）按照合同约定提供家政服务，并遵守家政服务职业道德；
（四）按照规定或者约定定时参加体检；
（五）完成规定的技能培训和安全教育；
（六）树立安全意识，保证自身和家政服务消费者的安全；
（七）主动向家政服务机构、消费者公开个人身份信息、健康状况、从业经历和服务技能等相关信息；
（八）法律、法规规定的其他义务。
分项义务 · 「家政服务人员应当履行下列义务：」
-/
def check_bbe16b5affee_12 := review .obligation 8
theorem rule_bbe16b5affee_12 (xs : List Item) :
    check_bbe16b5affee_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bbe16b5affee_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bbe16b5affee_12 (List.replicate 8 .yes) = .clear := by decide
example : check_bbe16b5affee_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_bbe16b5affee_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十七条　家政服务消费者聘请家政服务人员时，应当履行下列义务：
（一）持有本人身份证明并如实登记；
（二）告知家政服务机构、人员自己是否患有传染病、精神障碍或者其他严重疾病等可能影响家政服务人员身心健康的疾病；
（三）应当尊重家政服务人员人格尊严，按照约定支付相关费用；
（四）法律、法规规定的其他义务。
分项义务 · 「家政服务消费者聘请家政服务人员时，应当履行下列义务：」
-/
def check_bbe16b5affee_17 := review .obligation 4
theorem rule_bbe16b5affee_17 (xs : List Item) :
    check_bbe16b5affee_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bbe16b5affee_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bbe16b5affee_17 (List.replicate 4 .yes) = .clear := by decide
example : check_bbe16b5affee_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_bbe16b5affee_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第三十三条　严格管理电子显示屏广告设施和镂空发光字体招牌设置。其中电子显示屏广告设施设置除遵守本条例第三十二条规定外，还应当遵守下列规定：
（一）不得在道路交叉口视距三角形五十米范围内以及朝向道路来车方向设置；
（二）不得播放声音；
（三）设置在商业街区的，夜间亮度不得超过一千坎德拉／平方米；设置在其他区域的，夜间亮度不得超过四百坎德拉／平方米。
分项义务 · 「其中电子显示屏广告设施设置除遵守本条例第三十二条规定外，还应当遵守下列规定：」
-/
def check_67704c2485db_33 := review .obligation 3
theorem rule_67704c2485db_33 (xs : List Item) :
    check_67704c2485db_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_67704c2485db_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_67704c2485db_33 (List.replicate 3 .yes) = .clear := by decide
example : check_67704c2485db_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_67704c2485db_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文
第二条　本条例适用于本市行政区域内杂粮产业规划编制、生态保护、产业发展、产业支持、产业保障等活动。
地域和事项 · 「本条例适用于本市行政区域内杂粮产业规划编制、生态保护、产业发展、产业支持、产业保障等活动。」
-/
def domain_b000d7eace51_2 : Domain := ⟨"山西省", "忻州市", "杂粮产业规划编制、生态保护、产业发展、产业支持、产业保障等活动", false⟩
def check_b000d7eace51_2 := route domain_b000d7eace51_2
theorem rule_b000d7eace51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b000d7eace51_2 p c fact other = .included ↔ territory domain_b000d7eace51_2 p c ∧
    fact domain_b000d7eace51_2.subject = .yes ∧ (domain_b000d7eace51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b000d7eace51_2 p c fact other
example : check_b000d7eace51_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_b000d7eace51_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b000d7eace51_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文
第二条　在本市行政区域内从事法兰产业发展促进的相关活动，适用本条例。
本条例所称法兰产业，是指与法兰生产相关的研发、制造、应用服务和产业链配套等相关产业。
地域和事项 · 「在本市行政区域内从事法兰产业发展促进的相关活动，适用本条例。」
-/
def domain_30a8bf37de5d_2 : Domain := ⟨"山西省", "忻州市", "从事法兰产业发展促进的相关活动", false⟩
def check_30a8bf37de5d_2 := route domain_30a8bf37de5d_2
theorem rule_30a8bf37de5d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30a8bf37de5d_2 p c fact other = .included ↔ territory domain_30a8bf37de5d_2 p c ∧
    fact domain_30a8bf37de5d_2.subject = .yes ∧ (domain_30a8bf37de5d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30a8bf37de5d_2 p c fact other
example : check_30a8bf37de5d_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_30a8bf37de5d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30a8bf37de5d_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文
第二条　本市行政区域内从事温泉康养产业的规划、开发、经营以及监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内从事温泉康养产业的规划、开发、经营以及监督管理等活动，适用本条例。」
-/
def domain_f3026c79a05e_2 : Domain := ⟨"山西省", "忻州市", "从事温泉康养产业的规划、开发、经营以及监督管理等活动", false⟩
def check_f3026c79a05e_2 := route domain_f3026c79a05e_2
theorem rule_f3026c79a05e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3026c79a05e_2 p c fact other = .included ↔ territory domain_f3026c79a05e_2 p c ∧
    fact domain_f3026c79a05e_2.subject = .yes ∧ (domain_f3026c79a05e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3026c79a05e_2 p c fact other
example : check_f3026c79a05e_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_f3026c79a05e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3026c79a05e_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第二条　本市行政区域内电动车的生产、销售、维修、登记、通行管理和消防安全及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内电动车的生产、销售、维修、登记、通行管理和消防安全及其相关活动，适用本条例。」
-/
def domain_b9a31a5a3abc_2 : Domain := ⟨"山西省", "忻州市", "电动车的生产、销售、维修、登记、通行管理和消防安全及其相关活动", false⟩
def check_b9a31a5a3abc_2 := route domain_b9a31a5a3abc_2
theorem rule_b9a31a5a3abc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9a31a5a3abc_2 p c fact other = .included ↔ territory domain_b9a31a5a3abc_2 p c ∧
    fact domain_b9a31a5a3abc_2.subject = .yes ∧ (domain_b9a31a5a3abc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9a31a5a3abc_2 p c fact other
example : check_b9a31a5a3abc_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_b9a31a5a3abc_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9a31a5a3abc_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第三十六条　电动车停放、充电应当确保消防安全，不得有下列行为：
（一）占用建筑物公共门厅、楼梯间、疏散通道、安全出口、消防通道等影响消防安全的区域停放或者充电；
（二）违反安全用电要求私拉电线和插座充电；
（三）在没有防火墙的群租屋和人员密集场所内充电；
（四）圈占、遮挡消火栓或者占用防火间距停放或者充电；
（五）在非集中充电的室内场所充电；
（六）使用老化、破损的蓄电池、充电器、插座充电；
（七）其他违反消防安全规定的行为。
禁止携带电动车或者其蓄电池进入电梯轿厢。
分项禁止 · 「电动车停放、充电应当确保消防安全，不得有下列行为：」
-/
def check_b9a31a5a3abc_36 := review .prohibition 7
theorem rule_b9a31a5a3abc_36 (xs : List Item) :
    check_b9a31a5a3abc_36 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b9a31a5a3abc_36 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b9a31a5a3abc_36 (List.replicate 7 .no) = .clear := by decide
example : check_b9a31a5a3abc_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_b9a31a5a3abc_36 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文
第二条　本市行政区域内食品小作坊、小经营店和小摊点的服务促进活动，适用本条例。
本条例所称食品小作坊，是指有固定生产经营场所，从业人员较少，生产规模小，工艺技术简单，生产加工传统、特色食品的食品生产经营者。
食品小经营店，是指有固定经营店铺，经营面积小，从业人员少，以小食杂店、小餐饮等形式或者现场制售方式经营食品的食品生产经营者。
食品小摊点，是指无固定店铺，在划定区域摆摊设点即时制售食品的食品生产经营者。
地域和事项 · 「本市行政区域内食品小作坊、小经营店和小摊点的服务促进活动，适用本条例。」
-/
def domain_c120e6d173dc_2 : Domain := ⟨"山西省", "忻州市", "食品小作坊、小经营店和小摊点的服务促进活动", false⟩
def check_c120e6d173dc_2 := route domain_c120e6d173dc_2
theorem rule_c120e6d173dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c120e6d173dc_2 p c fact other = .included ↔ territory domain_c120e6d173dc_2 p c ∧
    fact domain_c120e6d173dc_2.subject = .yes ∧ (domain_c120e6d173dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c120e6d173dc_2 p c fact other
example : check_c120e6d173dc_2 "山西省" "忻州市" (fun _ => .yes) .no = .included := by decide
example : check_c120e6d173dc_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c120e6d173dc_2 "山西省" "忻州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文
第十七条　食品小作坊、小经营店和小摊点从事生产经营活动，应当遵守下列规定：
（一）从业人员应当每年进行健康检查，取得有效健康证明后方可上岗；
（二）从业人员保持个人卫生，制作、销售直接入口食品时，穿戴清洁的衣、帽；
（三）用水符合国家规定的生活饮用水卫生标准；
（四）购进和使用的食品原料、食品添加剂、食品相关产品、洗涤剂、消毒剂等符合食品安全要求；
（五）按照国家标准和规定使用食品添加剂；
（六）生产经营的食品不得掺杂使假，以次充好，以假充真；
（七）不得超出登记证（卡）载明的生产经营范围从事生产经营活动；
（八）法律、法规规定的其他要求。
分项义务 · 「食品小作坊、小经营店和小摊点从事生产经营活动，应当遵守下列规定：」
-/
def check_c120e6d173dc_17 := review .obligation 8
theorem rule_c120e6d173dc_17 (xs : List Item) :
    check_c120e6d173dc_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c120e6d173dc_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c120e6d173dc_17 (List.replicate 8 .yes) = .clear := by decide
example : check_c120e6d173dc_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_c120e6d173dc_17 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
