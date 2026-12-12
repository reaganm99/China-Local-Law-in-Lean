import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文
第四十八条　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
常务委员会有关工作机构应当在地方性法规表决通过后三十日内将报请批准的书面报告、地方性法规文本及其说明和有关资料，报送自治区人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_a8ecf7dec67f_48 := remaining .day 30
theorem rule_a8ecf7dec67f_48 (used : Nat) :
    (∃ r : Int, check_a8ecf7dec67f_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a8ecf7dec67f_48 .day 29, check_a8ecf7dec67f_48 .day 30, check_a8ecf7dec67f_48 .day 31, check_a8ecf7dec67f_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文
第十四条　任何单位和个人在住宅小区公共休闲场地内不得有下列行为：
（一）擅自搭接公共电源，改装、拆卸、挪移、损毁用电设施；
（二）擅自开启配电箱、调整漏电保护器或者开关参数，破坏供电企业封签；
（三）私拉乱接电线；
（四）在用电设施周边堆放易燃易爆、腐蚀性物品，堵塞检修通道；
（五）攀爬配电箱、电线杆等电气设施，在电气设施上悬挂杂物、晾晒衣物；
（六）在儿童活动区、临水区域等重点部位违规使用非防水、无漏电保护的电器设备；
（七）阻挠、妨碍用电设施巡检、维保、抢修、改造和应急处置工作；
（八）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「任何单位和个人在住宅小区公共休闲场地内不得有下列行为：」
-/
def check_e446fce4b36b_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e446fce4b36b_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e446fce4b36b_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e446fce4b36b_14, and_assoc]
example : (check_e446fce4b36b_14 false false false false false false false false, check_e446fce4b36b_14 false false false false false false false true, check_e446fce4b36b_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文
第十七条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_e446fce4b36b_17 := reached 20260901
theorem rule_e446fce4b36b_17 (d : Nat) (h : check_e446fce4b36b_17 d) (later : Nat) (le : d ≤ later) :
    check_e446fce4b36b_17 later := reached_later h le
example : ¬ check_e446fce4b36b_17 20260831 ∧ check_e446fce4b36b_17 20260901 := by
  unfold check_e446fce4b36b_17 reached
  decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第八条　城市供水设施和二次供水设施建设工程的设计方案及其变更，应当征求城市供水单位的意见。城市供水单位应当在收到征求意见之日起七日内就与设计方案有关的技术问题出具书面意见。
城市供水设施和二次供水设施建设、改造项目的隐蔽工程，在隐蔽前应当经建设单位、监理单位和城市供水单位等检查合格。
日数余量 · 「七日内」
-/
def check_4b196dc35cd1_8 := remaining .day 7
theorem rule_4b196dc35cd1_8 (used : Nat) :
    (∃ r : Int, check_4b196dc35cd1_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4b196dc35cd1_8 .day 6, check_4b196dc35cd1_8 .day 7, check_4b196dc35cd1_8 .day 8, check_4b196dc35cd1_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第十八条　城市供水单位应当建立线上线下等多种服务渠道，便利用户缴费、报装申请、查询水价水费等相关事项。
用户反映的供水设施故障问题，城市供水单位应当在接到反映之时起四小时内派人维修；用户反映的水质、水压、水费和服务质量问题，城市供水单位应当在接到反映之日起二个工作日内答复和处理。
工作日数余量 · 「二个工作日内」
-/
def check_4b196dc35cd1_18 := remaining .workday 2
theorem rule_4b196dc35cd1_18 (used : Nat) :
    (∃ r : Int, check_4b196dc35cd1_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_4b196dc35cd1_18 .workday 1, check_4b196dc35cd1_18 .workday 2, check_4b196dc35cd1_18 .workday 3, check_4b196dc35cd1_18 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第二十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_4b196dc35cd1_28 := reached 20240101
theorem rule_4b196dc35cd1_28 (d : Nat) (h : check_4b196dc35cd1_28 d) (later : Nat) (le : d ≤ later) :
    check_4b196dc35cd1_28 later := reached_later h le
example : ¬ check_4b196dc35cd1_28 20231231 ∧ check_4b196dc35cd1_28 20240101 := by
  unfold check_4b196dc35cd1_28 reached
  decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第三十六条　任何组织和个人应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺，在禁烟场所吸烟，乱扔果皮、纸屑、烟蒂等废弃物；
（二）从高空、建（构）筑物、运输工具向外随意抛掷物品；
（三）将废弃物、污废水、油污倒入排水管网、绿化带或者路面等非指定地点；
（四）在城市道路及其两侧等公共场所屠宰动物；
（五）在公（游）园或者公共绿地等公共场所放牧牲畜；
（六）在露天场所焚烧垃圾；
（七）餐饮服务业经营者不安装或者不正常使用油烟净化设施，超出标准排放油烟；
（八）法律、法规规定的其他影响城市环境卫生的行为。
禁止行为 · 「任何组织和个人应当维护城市环境卫生，禁止下列行为：」
-/
def check_a49dbf7bc2f6_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a49dbf7bc2f6_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a49dbf7bc2f6_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a49dbf7bc2f6_36, and_assoc]
example : (check_a49dbf7bc2f6_36 false false false false false false false false, check_a49dbf7bc2f6_36 false false false false false false false true, check_a49dbf7bc2f6_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第四十七条　违反本条例规定，有第一项规定行为的，处50元以下罚款；有第二项规定行为的，责令停止违法行为，限期改正，逾期不改正的，给予警告，并处50元以上200元以下罚款：
（一）携带犬只在禁止的时段进入广场、公园等人员密集的开放式公共场所；
（二）占用桥梁、人行天桥、地下通道、广场、绿地等公共场所，从事设摊经营、兜售物品、劳务交易、派发广告、维修和清洗机动车辆等活动。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_a49dbf7bc2f6_47 := inBand 5000 20000
theorem rule_a49dbf7bc2f6_47 (fen : Nat) :
    check_a49dbf7bc2f6_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a49dbf7bc2f6_47 4999, check_a49dbf7bc2f6_47 5000, check_a49dbf7bc2f6_47 20000, check_a49dbf7bc2f6_47 20001) =
    (false, true, true, false) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第四十九条　违反本条例规定，有下列行为之一的，责令停止违法行为，限期改正、清理拆除或者采取其他补救措施；逾期不改正、不清理、不拆除或者不采取其他补救措施的，依法清理拆除，处以罚款：
（一）在城市道路及其两侧等公共露天场所屠宰动物；
（二）在公（游）园或者公共绿地等场所放牧牲畜；
（三）责任人未履行市容和环境卫生管理责任，致使临街建（构）筑物外立面破残的，有暴露垃圾、冰雪、粪便、污水和引发病媒生物孳生的其他污染源，或者环境卫生设施缺损。
有第一、二项规定行为的，处500元以上1000元以下罚款；有第三项规定行为的，对单位处500元以上1000元以下罚款，对个人处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_a49dbf7bc2f6_49 := inBand 5000 20000
theorem rule_a49dbf7bc2f6_49 (fen : Nat) :
    check_a49dbf7bc2f6_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a49dbf7bc2f6_49 4999, check_a49dbf7bc2f6_49 5000, check_a49dbf7bc2f6_49 20000, check_a49dbf7bc2f6_49 20001) =
    (false, true, true, false) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第五十条　违反本条例规定，有下列行为之一的，责令限期改正、改造或者拆除；逾期不改正、不改造或者不拆除的，依法清理拆除，处以罚款：
（一）依法举办的展览、促销、文化、体育、庆典、公益及商业等活动，未设置临时环境卫生设施，未及时清除活动产生的垃圾等废弃物，活动结束后未及时拆除临时设施、清理现场或者对活动产生的场地、设施破损没有进行修复；
（二）在城市道路两侧、广场、绿地和公园等违反规定设置排油烟口或者排水口；
（三）责任人未定期清掏化粪池，造成堵塞、外溢；
（四）将屠宰垃圾混入生活垃圾。
有第一至三项规定行为的，处1000元以上3000元以下罚款；有第四项规定行为的，对单位处1000元以上3000元以下罚款，对个人处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_a49dbf7bc2f6_50 := inBand 5000 20000
theorem rule_a49dbf7bc2f6_50 (fen : Nat) :
    check_a49dbf7bc2f6_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a49dbf7bc2f6_50 4999, check_a49dbf7bc2f6_50 5000, check_a49dbf7bc2f6_50 20000, check_a49dbf7bc2f6_50 20001) =
    (false, true, true, false) := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文
第三十九条　违反本条例规定，城市排水设施建设工程竣工验收后，建设单位未按要求将竣工验收报告、竣工测量图及相关资料报排水主管部门备案的，由排水主管部门责令限期改正，逾期不改的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b81ffa0b4bf9_39 := inBand 1000000 5000000
theorem rule_b81ffa0b4bf9_39 (fen : Nat) :
    check_b81ffa0b4bf9_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b81ffa0b4bf9_39 999999, check_b81ffa0b4bf9_39 1000000, check_b81ffa0b4bf9_39 5000000, check_b81ffa0b4bf9_39 5000001) =
    (false, true, true, false) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第十五条　因抢险救灾或者处置突发事件确需移植、砍伐行道树的，可以先行移植、砍伐，并及时告知城市绿化主管部门和行道树管护单位。在险情排除后五个工作日内，应当补办相关审批手续。
因抢险救灾或者处置突发事件等紧急情况移植、砍伐行道树，造成公民、法人和其他组织财产损失的，应当按照国家有关规定给予补偿。
工作日数余量 · 「五个工作日内」
-/
def check_d6cce980cd24_15 := remaining .workday 5
theorem rule_d6cce980cd24_15 (used : Nat) :
    (∃ r : Int, check_d6cce980cd24_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d6cce980cd24_15 .workday 4, check_d6cce980cd24_15 .workday 5, check_d6cce980cd24_15 .workday 6, check_d6cce980cd24_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第十六条　禁止下列行为：
（一）从国家检疫性病虫害疫区引进树种或者未经驯化引进树种；
（二）以剪枝、折枝、剥皮、挖根等方式损坏行道树，擅自采摘花果；
（三）未经批准在行道树上设置广告牌、标语牌、悬挂条幅或者牵拉绳索、架设电线等以树承重；
（四）在行道树周围取土、用火、填埋物品、堆放杂物；
（五）擅自在行道树周围搭建建筑物或者构筑物；
（六）在行道树旁、树穴内倾倒、排放垃圾、渣土、水泥、沥青、污水、污油、含有融雪剂的残雪等影响行道树生长的物质；
（七）未按照有关技术规范和标准截除树木主干、去除树冠；
（八）其他破坏行道树及相关设施的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_d6cce980cd24_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d6cce980cd24_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d6cce980cd24_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d6cce980cd24_16, and_assoc]
example : (check_d6cce980cd24_16 false false false false false false false false, check_d6cce980cd24_16 false false false false false false false true, check_d6cce980cd24_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第二十条　违反本条例第十六条第三项规定，未经批准在行道树上牵拉绳索、架设电线等以树承重的，责令限期改正、清理或者拆除；逾期不改正、不清理或者不拆除的，依法清理拆除，处200元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_d6cce980cd24_20 := inBand 20000 100000
theorem rule_d6cce980cd24_20 (fen : Nat) :
    check_d6cce980cd24_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d6cce980cd24_20 19999, check_d6cce980cd24_20 20000, check_d6cce980cd24_20 100000, check_d6cce980cd24_20 100001) =
    (false, true, true, false) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第二十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_d6cce980cd24_22 := reached 20260501
theorem rule_d6cce980cd24_22 (d : Nat) (h : check_d6cce980cd24_22 d) (later : Nat) (le : d ≤ later) :
    check_d6cce980cd24_22 later := reached_later h le
example : ¬ check_d6cce980cd24_22 20260430 ∧ check_d6cce980cd24_22 20260501 := by
  unfold check_d6cce980cd24_22 reached
  decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第二十四条　违反本条例第十六条第二款规定，在实行城市化管理的区域外，混凝土搅拌站、水泥厂、石灰窑、石料场、砖瓦厂、粉磨站、粮食烘干点以及煤场等企业事业单位和其他生产经营者未遵守扬尘污染防治相关规定，有下列行为之一的，由生态环境等部门按照职责分工责令改正，处1万元以上10万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未对易产生扬尘的物料进行密闭；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染；
（三）装卸物料未采用密闭或者喷淋等方式控制扬尘排放；
（四）场（厂）区未绿化或者堆场地面、场（厂）区道路未硬化；
（五）未设置车辆冲洗设施或者未按照规定冲洗车辆；
（六）未在密闭的环境下生产或者在不能密闭的环境下生产未采取吸尘、喷淋等措施。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_85a8039595e2_24 := inBand 1000000 10000000
theorem rule_85a8039595e2_24 (fen : Nat) :
    check_85a8039595e2_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_85a8039595e2_24 999999, check_85a8039595e2_24 1000000, check_85a8039595e2_24 10000000, check_85a8039595e2_24 10000001) =
    (false, true, true, false) := by decide

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文
第十九条　承办单位有下列情形之一的，市、旗县级热线工作机构应当进行分级督办：
（一）属于职责范围但拒不接收诉求工单的；
（二）无正当理由超出办理时限未办结的；
（三）依法应当解决的诉求未解决的；
（四）知识库维护更新不及时或者更新内容不符合要求的；
（五）其他需要督办的情形。
任一情形 · 「承办单位有下列情形之一的，市、旗县级热线工作机构应当进行分级督办：」
-/
def check_fab52d7cb7af_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fab52d7cb7af_19 (x1 x2 x3 x4 x5 : Bool) :
    check_fab52d7cb7af_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fab52d7cb7af_19, and_assoc]
example : (check_fab52d7cb7af_19 false false false false false, check_fab52d7cb7af_19 false false false false true, check_fab52d7cb7af_19 true false false false false) =
    (false, true, true) := by decide

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文
第二十五条　诉求人有下列行为之一的，由热线工作机构或者承办单位进行劝阻、教育和批评，并告知法律后果：
（一）歪曲、捏造事实，诽谤、诬告陷害他人或者损害他人合法权益的；
（二）利用热线谋取非法或者不正当利益的；
（三）无正当理由反复使用或者故意长时间占用热线，干扰热线正常运行的；
（四）骚扰、侮辱、威胁热线工作机构或者承办单位的工作人员以及其他参与诉求办理的工作人员的；
（五）其他扰乱热线工作秩序的行为。
任一情形 · 「诉求人有下列行为之一的，由热线工作机构或者承办单位进行劝阻、教育和批评，并告知法律后果：」
-/
def check_fab52d7cb7af_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fab52d7cb7af_25 (x1 x2 x3 x4 x5 : Bool) :
    check_fab52d7cb7af_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fab52d7cb7af_25, and_assoc]
example : (check_fab52d7cb7af_25 false false false false false, check_fab52d7cb7af_25 false false false false true, check_fab52d7cb7af_25 true false false false false) =
    (false, true, true) := by decide

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文
第二十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_fab52d7cb7af_26 := reached 20240901
theorem rule_fab52d7cb7af_26 (d : Nat) (h : check_fab52d7cb7af_26 d) (later : Nat) (le : d ≤ later) :
    check_fab52d7cb7af_26 later := reached_later h le
example : ¬ check_fab52d7cb7af_26 20240831 ∧ check_fab52d7cb7af_26 20240901 := by
  unfold check_fab52d7cb7af_26 reached
  decide

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文
第九条　禁止下列行为：
（一）在主干道两侧及机关、部队、学校、幼儿园、医院和噪声敏感的建筑物周边新开办早夜市；
（二）提前入市、推迟撤市、擅自改变早夜市起止点或者在早夜市起止区间外经营；
（三）缺斤少两、掺杂、掺假、以假充真、以次充好或者以不合格产品冒充合格产品；
（四）强买强卖商品，强迫他人提供服务或者强迫他人接受服务；
（五）经销非法、盗版、违禁出版物；
（六）赌博、测字、算命；
（七）无证行医、经营药品；
（八）现场宰杀活畜活禽或者从事交易法律、法规和规章规定保护的野生动植物及其制品的活动；
（九）经营法律、法规明令禁止经营的食品；
（十）乱扔垃圾、乱倒污水；
（十一）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「禁止下列行为：」
-/
def check_ca1e47de9c90_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ca1e47de9c90_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ca1e47de9c90_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ca1e47de9c90_9, and_assoc]
example : (check_ca1e47de9c90_9 false false false false false false false false false false false, check_ca1e47de9c90_9 false false false false false false false false false false true, check_ca1e47de9c90_9 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文
第十二条　本条例自2025年12月31日起施行。
施行日 · 「本条例自2025年12月31日起施行。」
-/
def check_ca1e47de9c90_12 := reached 20251231
theorem rule_ca1e47de9c90_12 (d : Nat) (h : check_ca1e47de9c90_12 d) (later : Nat) (le : d ≤ later) :
    check_ca1e47de9c90_12 later := reached_later h le
example : ¬ check_ca1e47de9c90_12 20251230 ∧ check_ca1e47de9c90_12 20251231 := by
  unfold check_ca1e47de9c90_12 reached
  decide

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文
第二十条　重点防控单位有下列行为之一的，由市、旗县级人民政府有关行业主管部门责令限期改正：
（一）未制定或者未按照要求制定应急预案的；
（二）未按照要求开展应急演练的；
（三）拒绝开放在重点防控单位设立的应急避难场所的。
任一情形 · 「重点防控单位有下列行为之一的，由市、旗县级人民政府有关行业主管部门责令限期改正：」
-/
def check_aaaf00b61ab1_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aaaf00b61ab1_20 (x1 x2 x3 : Bool) :
    check_aaaf00b61ab1_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aaaf00b61ab1_20, and_assoc]
example : (check_aaaf00b61ab1_20 false false false, check_aaaf00b61ab1_20 false false true, check_aaaf00b61ab1_20 true false false) =
    (false, true, true) := by decide

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文
第二十六条　本条例自2025年10月31日起施行。
施行日 · 「本条例自2025年10月31日起施行。」
-/
def check_de3ca5baed3b_26 := reached 20251031
theorem rule_de3ca5baed3b_26 (d : Nat) (h : check_de3ca5baed3b_26 d) (later : Nat) (le : d ≤ later) :
    check_de3ca5baed3b_26 later := reached_later h le
example : ¬ check_de3ca5baed3b_26 20251030 ∧ check_de3ca5baed3b_26 20251031 := by
  unfold check_de3ca5baed3b_26 reached
  decide

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文
第十八条　在沙化土地范围内禁止下列行为：
（一）将草地、林地或者荒地开垦为耕地的；
（二）非法采土、采砂或者采石的；
（三）非法围封、圈占的；
（四）在地下水禁采区内取用地下水的，或者限采区内新增取用地下水的；
（五）倾倒固体废物、排放污水的；
（六）滥伐盗伐林木的；
（七）砍挖灌木、药材及其他固沙植物的；
（八）超过核定的适宜载畜量放牧的，或者在禁牧区、休牧期放牧的；
（九）在封禁保护区范围内破坏植被的；
（十）在封禁保护区范围内安置移民的；
（十一）未经批准，在封禁保护区范围内进行修建铁路、公路等建设活动的；
（十二）其他破坏沙化土地治理的行为。
禁止行为 · 「在沙化土地范围内禁止下列行为：」
-/
def check_9fc27101db85_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_9fc27101db85_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_9fc27101db85_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_9fc27101db85_18, and_assoc]
example : (check_9fc27101db85_18 false false false false false false false false false false false false, check_9fc27101db85_18 false false false false false false false false false false false true, check_9fc27101db85_18 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文
第二十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_bb92fda25d60_27 := reached 20231001
theorem rule_bb92fda25d60_27 (d : Nat) (h : check_bb92fda25d60_27 d) (later : Nat) (le : d ≤ later) :
    check_bb92fda25d60_27 later := reached_later h le
example : ¬ check_bb92fda25d60_27 20230930 ∧ check_bb92fda25d60_27 20231001 := by
  unfold check_bb92fda25d60_27 reached
  decide

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文
第十三条　违反本条例规定，有下列行为之一的，由保护区管理机构责令停止违法行为，并按照下列规定进行处罚：
（一）建造坟墓的，责令限期迁移，并处以1000元以上2000元以下罚款；
（二）未经批准堵截保护区水系与外围水系通道的，处以5000元以上1万元以下罚款；
（三）在保护区核心区、缓冲区割草，或者在保护区实验区不按照保护区管理机构的规定割草的，没收违法所得，并处以1000元以上3000元以下罚款；
（四）破坏鸟类以及其他野生动物繁殖区及其栖息地的，处以恢复原状所需费用的一倍以上三倍以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由保护区管理机构责令停止违法行为，并按照下列规定进行处罚：」
-/
def check_8b0ce4593f62_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8b0ce4593f62_13 (x1 x2 x3 x4 : Bool) :
    check_8b0ce4593f62_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8b0ce4593f62_13, and_assoc]
example : (check_8b0ce4593f62_13 false false false false, check_8b0ce4593f62_13 false false false true, check_8b0ce4593f62_13 true false false false) =
    (false, true, true) := by decide

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文
第十四条　违反本条例规定，有下列行为之一的，由保护区管理机构责令改正，情节较轻的，处以100元以上500元以下罚款；情节严重的，处以500元以上3000元以下罚款；情节特别严重的，处以3000元以上5000元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自移动或者破坏保护区界标、警示牌、说明牌等设施的；
（二）未经批准进入保护区或者在保护区内不服从管理机构管理的；
（三）经批准在保护区的缓冲区内从事科学研究、教学实习和标本采集的单位和个人，不向保护区管理机构提交活动成果副本的。
对未经批准进行科学研究、教学实习、调查观测、采集标本活动的，或者不向保护区管理机构提交活动成果副本的，没收所得的资料和实物。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_8b0ce4593f62_14 := inBand 10000 50000
theorem rule_8b0ce4593f62_14 (fen : Nat) :
    check_8b0ce4593f62_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8b0ce4593f62_14 9999, check_8b0ce4593f62_14 10000, check_8b0ce4593f62_14 50000, check_8b0ce4593f62_14 50001) =
    (false, true, true, false) := by decide

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文
第十五条　任何单位和个人不得有下列行为：
（一）未取得种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定进行生产经营活动；
（二）伪造、变造、转让、租借种畜禽生产经营许可证；
（三）以其他牛品种冒充所销售的种牛品种；
（四）以低代别肉牛种源冒充高代别肉牛种源销售；
（五）以不符合种用标准的牛或者其遗传材料冒充种牛或者其遗传材料销售；
（六）销售依法应当检验、检疫而未经检验、检疫或者经检验、检疫不合格的肉牛种源；
（七）销售未经批准进口的肉牛种源；
（八）销售未附具种畜禽合格证明、系谱档案或者检疫证明的肉牛种源；
（九）销售、推广未经审定或者鉴定的肉牛品种及其遗传材料；
（十）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_0c2dd2b2e6f6_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0c2dd2b2e6f6_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0c2dd2b2e6f6_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0c2dd2b2e6f6_15, and_assoc]
example : (check_0c2dd2b2e6f6_15 false false false false false false false false false false, check_0c2dd2b2e6f6_15 false false false false false false false false false true, check_0c2dd2b2e6f6_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文
第九条　申报和认定市本级蒙医正骨非物质文化遗产代表性传承人，应当符合下列条件：
（一）取得执业资格；
（二）从事蒙医正骨临床工作或者以师承方式学习蒙医正骨诊疗技术达到规定年限；
（三）传承谱系连续三代以上；
（四）法律法规规定的其他条件。
全部条件 · 「申报和认定市本级蒙医正骨非物质文化遗产代表性传承人，应当符合下列条件：」
-/
def check_79a6c54cd685_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_79a6c54cd685_9 (x1 x2 x3 x4 : Bool) :
    check_79a6c54cd685_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_79a6c54cd685_9, and_assoc]
example : (check_79a6c54cd685_9 true true true true, check_79a6c54cd685_9 true true true false, check_79a6c54cd685_9 false true true true) =
    (true, false, false) := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文
第十九条　违反本条例第十四条规定，未取得蒙古族音乐类非物质文化遗产代表性项目保护单位、代表性传承人资格，以保护单位、代表性传承人的名义开展传承、传播活动的，或者蒙古族音乐类非物质文化遗产代表性项目保护单位、代表性传承人以与其资格不相符的名义开展传承、传播活动的，市、旗县级文化和旅游主管部门责令其限期改正；逾期不改正的，给予警告，并可以对单位处以1000元以上5000元以下罚款，对个人处以500元以上2000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_66e3dd7090ab_19 := inBand 100000 500000
theorem rule_66e3dd7090ab_19 (fen : Nat) :
    check_66e3dd7090ab_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_66e3dd7090ab_19 99999, check_66e3dd7090ab_19 100000, check_66e3dd7090ab_19 500000, check_66e3dd7090ab_19 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
