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

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文
第十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_238ce48a37bd_18 := reached 20240101
theorem rule_238ce48a37bd_18 (d : Nat) (h : check_238ce48a37bd_18 d) (later : Nat) (le : d ≤ later) :
    check_238ce48a37bd_18 later := reached_later h le
example : ¬ check_238ce48a37bd_18 20231231 ∧ check_238ce48a37bd_18 20240101 := by
  unfold check_238ce48a37bd_18 reached
  decide

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文
第四十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a084b2183d8e_40 := reached 20230501
theorem rule_a084b2183d8e_40 (d : Nat) (h : check_a084b2183d8e_40 d) (later : Nat) (le : d ≤ later) :
    check_a084b2183d8e_40 later := reached_later h le
example : ¬ check_a084b2183d8e_40 20230430 ∧ check_a084b2183d8e_40 20230501 := by
  unfold check_a084b2183d8e_40 reached
  decide

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文
第二十八条　任何组织和个人不得有下列行为：
（一）占用免费道路停车泊位从事车辆销售、租赁、维修、清洗等经营活动；
（二）占用免费道路停车泊位停放长期无人维护和使用、零部件残缺失去驾驶功能、经认定无主或者报废的机动车；
（三）在道路停车泊位或者其他公共区域未取得专属使用权的停车泊位上设置地桩、地锁、围栏以及其他障碍物阻碍车辆停放；
（四）占用道路停车泊位停放非机动车；
（五）擅自涂改道路停车泊位标志、标线；
（六）擅自拆除、移动、损毁机动车停车设施；
（七）擅自改变机动车停车设施用途；
（八）擅自占用道路和公共区域设置机动车停车设施；
（九）擅自在机动车停车设施停放易燃、易爆、有毒、有害、放射性等危险货物运输车辆；
（十）法律、法规禁止的其他行为。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_8f469c6285a3_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8f469c6285a3_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8f469c6285a3_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8f469c6285a3_28, and_assoc]
example : (check_8f469c6285a3_28 false false false false false false false false false false, check_8f469c6285a3_28 false false false false false false false false false true, check_8f469c6285a3_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文
第三十二条　在城市绿地范围内禁止下列行为：
（一）在树木上涂、写、刻、画，捆绑树身，悬挂物品或者张贴广告；
（二）损坏树木支架、座椅、园灯、园林小品等城市绿化配套设施；
（三）擅自截除树木主干、去除树冠；
（四）倾倒垃圾、污水、有害物质，堆放杂物和含有融雪剂的积雪，焚烧物品；
（五）种植蔬菜，采摘花草果实，挖根折枝，剥离树皮，踩踏草坪，放养家畜家禽；
（六）硬化行道树的树穴（树池）；
（七）其他破坏城市绿化及其设施的行为。
禁止行为 · 「在城市绿地范围内禁止下列行为：」
-/
def check_ef3f9f89286a_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ef3f9f89286a_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ef3f9f89286a_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ef3f9f89286a_32, and_assoc]
example : (check_ef3f9f89286a_32 false false false false false false false, check_ef3f9f89286a_32 false false false false false false true, check_ef3f9f89286a_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文
第三十四条　违反本条例第二十九条、第三十条规定，擅自砍伐、迁移城市树木的，由城市绿化行政主管部门责令停止违法行为，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ef3f9f89286a_34 := inBand 100000 500000
theorem rule_ef3f9f89286a_34 (fen : Nat) :
    check_ef3f9f89286a_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ef3f9f89286a_34 99999, check_ef3f9f89286a_34 100000, check_ef3f9f89286a_34 500000, check_ef3f9f89286a_34 500001) =
    (false, true, true, false) := by decide

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文
第二十九条　违反本条例规定，在机场、火车站、长途客运站、港口、码头等场所喊站揽客扰乱公共秩序的，由公安机关责令改正；拒不改正的，处警告或者50元以上200元以下罚款；情节严重的，处200元以上500元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_13543cb89a2a_29 := inBand 5000 20000
theorem rule_13543cb89a2a_29 (fen : Nat) :
    check_13543cb89a2a_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_13543cb89a2a_29 4999, check_13543cb89a2a_29 5000, check_13543cb89a2a_29 20000, check_13543cb89a2a_29 20001) =
    (false, true, true, false) := by decide

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文
第三十一条　违反本条例规定有下列行为之一的，由城市管理综合执法部门按照下列规定予以处罚：
在建筑物、构筑物、市政设施及地面等室外公共区域乱喷涂、乱刻画、乱张贴的，责令清除，并处每处200元以上500元以下罚款。
（二）犬只在公共场所便溺，饲养人未即时清除的，责令清除；拒不清除的，处100元罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_13543cb89a2a_31 := inBand 20000 50000
theorem rule_13543cb89a2a_31 (fen : Nat) :
    check_13543cb89a2a_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_13543cb89a2a_31 19999, check_13543cb89a2a_31 20000, check_13543cb89a2a_31 50000, check_13543cb89a2a_31 50001) =
    (false, true, true, false) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第十五条　街道办事处或者乡（镇）人民政府对符合召开首次业主大会会议条件的，应当在收到召开首次业主大会会议书面申请后60日内，组织成立首次业主大会会议筹备组。
日数余量 · 「60日内」
-/
def check_1e496df3e292_15 := remaining .day 60
theorem rule_1e496df3e292_15 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1e496df3e292_15 .day 59, check_1e496df3e292_15 .day 60, check_1e496df3e292_15 .day 61, check_1e496df3e292_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第十六条　首次业主大会会议筹备组应当自成立之日起90日内按照国家有关规定完成会议筹备工作，组织召开首次业主大会会议。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立。业主大会成立后，首次业主大会会议筹备组应当在5日内向业主委员会移交筹备期间的全部资料后解散。
日数余量 · 「自成立之日起90日内」
-/
def check_1e496df3e292_16 := remaining .day 90
theorem rule_1e496df3e292_16 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_1e496df3e292_16 .day 89, check_1e496df3e292_16 .day 90, check_1e496df3e292_16 .day 91, check_1e496df3e292_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第二十一条　业主委员会由5至15人的单数成员组成，每届任期一般不超过5年，成员可以连选连任。一个物业管理区域分期建设或者尚有部分物业未交付使用的，应当预留成员名额，待交付使用后陆续补充。业主委员会主任、副主任在业主委员会成员中推选产生。鼓励、支持中国共产党党员和各级人大代表、政协委员参加业主委员会。
业主委员会成员应当是物业管理区域内的业主，并具备下列条件：
（一）具有完全民事行为能力；
（二）遵守法律、法规，热心公益事业，责任心强，具有一定的组织能力和文化水平，具备必要的工作时间；
（三）未被列为失信被执行人；
（四）本人、配偶及其直系亲属未在为本物业管理区域服务的物业服务企业任职；
（五）未有本条例规定的物业使用和维护禁止性规定的行为；
（六）未索取、非法收受建设单位、物业服务企业利益；
（七）未有法律、法规规定的其他不宜担任业主委员会成员的情形。
业主委员会成员候选人应当书面承诺符合前款规定的条件，全面履行工作职责，不以权谋私。
业主委员会成员可以实行差额或者等额选举，具体选举办法由业主大会议事规则规定。实行差额选举的，未当选但得票数达到规定票数的候选人，可以当选候补成员，并按照得票多少的顺序在业主委员会成员出现空缺时依次递补。候补成员人数不得超过业主委员会成员总数的百分之五十；候补成员可以列席业主委员会会议，可以发表意见，但不享有表决权。
业主委员会应当在选举产生之日起5日内，在物业管理区域显著位置公示业主委员会成员、候补成员名单以及联系方式，公示期不少于7日。业主委员会应当自选举产生之日起30日内，向物业所在地街道办事处或者乡（镇）人民政府备案。
日数余量 · 「5日内」
-/
def check_1e496df3e292_21 := remaining .day 5
theorem rule_1e496df3e292_21 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1e496df3e292_21 .day 4, check_1e496df3e292_21 .day 5, check_1e496df3e292_21 .day 6, check_1e496df3e292_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第二十四条　业主委员会应当在任期届满之日起10日内，将其保管的有关凭证、档案、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会，并办理交接手续。新一届业主委员会未产生的，移交给居（村）民委员会代管。物业所在地的街道办事处或者乡（镇）人民政府应当进行指导和监督。
日数余量 · 「10日内」
-/
def check_1e496df3e292_24 := remaining .day 10
theorem rule_1e496df3e292_24 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1e496df3e292_24 .day 9, check_1e496df3e292_24 .day 10, check_1e496df3e292_24 .day 11, check_1e496df3e292_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第三十二条　物业承接现场查验前20日，建设单位应当按照规定向物业服务企业移交相关资料。
未能全部移交的，建设单位应当列出未移交资料的详细清单并书面承诺补交的具体时限。
物业服务企业应当对建设单位移交的共用设施设备出厂、安装、试验和运行的合格证明文件等资料进行清点和核查，对物业共用部位、共用设施设备进行现场检查和验收，对数量和质量不符合约定或者规定的，书面通知建设单位，建设单位应当及时整改并组织物业服务企业复验。
物业服务企业应当自新建物业交接后30日内向县（市）区物业管理行政主管部门依法办理备案，并于备案后15日内将备案情况在物业管理区域内显著位置进行公告，公告时间不少于7日。
物业服务企业应当将承接查验的有关文件、资料和记录及时归档，建立物业承接查验档案，并妥善保管。
日数余量 · 「30日内」
-/
def check_1e496df3e292_32 := remaining .day 30
theorem rule_1e496df3e292_32 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1e496df3e292_32 .day 29, check_1e496df3e292_32 .day 30, check_1e496df3e292_32 .day 31, check_1e496df3e292_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第四十条　前期物业服务合同或者物业服务合同终止的，原物业服务企业应当在合同终止之日起15日内退出物业管理区域，并配合新选聘的物业服务企业办理交接手续，并移交下列资料：
（一）建设单位按照物业承接查验规定移交给前期物业服务企业的资料；
（二）电梯、消防、监控等专业设施设备的技术手册、维护保养记录等相关资料；
（三）物业管理用房、业主共有区域和共用设施设备资料；
（四）物业管理服务期间配置的固定设施设备资料；
（五）物业服务企业建档保存的物业改造、维修和养护资料；
（六）利用共用部位、共用设施设备经营的账册和预收的物业服务费用、公共水电分摊费用交纳记录等资料；
（七）其他应当移交的资料。
日数余量 · 「15日内」
-/
def check_1e496df3e292_40 := remaining .day 15
theorem rule_1e496df3e292_40 (used : Nat) :
    (∃ r : Int, check_1e496df3e292_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1e496df3e292_40 .day 14, check_1e496df3e292_40 .day 15, check_1e496df3e292_40 .day 16, check_1e496df3e292_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第六十五条　违反本条例规定，建设单位有下列情形之一的，由县（市）区物业管理行政主管部门按照下列规定进行处罚：
（一）未履行承接查验义务的，责令限期改正，并处5万元以上10万元以下罚款；
（二）未移交物业服务相关资料的，责令限期改正，逾期不改正的，处1万元以上10万元以下罚款；
（三）擅自转让、抵押物业管理用房的，责令限期改正，并处5万元以上20万元以下罚款。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由县（市）区物业管理行政主管部门按照下列规定进行处罚：」
-/
def check_1e496df3e292_65 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1e496df3e292_65 (x1 x2 x3 : Bool) :
    check_1e496df3e292_65 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1e496df3e292_65, and_assoc]
example : (check_1e496df3e292_65 false false false, check_1e496df3e292_65 false false true, check_1e496df3e292_65 true false false) =
    (false, true, true) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第六十七条　违反本条例规定，物业服务企业有下列情形之一的，由县（市）区物业管理行政主管部门责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）未按照规定办理交接手续的或者拒不移交有关资料、财物、资产的，处1万元以上10万元以下罚款，并在二年以内不得参加物业服务招投标活动；
（二）未在物业管理区域内公示相关信息或者公示的相关信息失实的，处5千元以上2万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1e496df3e292_67 := inBand 1000000 10000000
theorem rule_1e496df3e292_67 (fen : Nat) :
    check_1e496df3e292_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1e496df3e292_67 999999, check_1e496df3e292_67 1000000, check_1e496df3e292_67 10000000, check_1e496df3e292_67 10000001) =
    (false, true, true, false) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第六十八条　违反本条例规定，物业服务企业有下列情形之一的，由有关部门责令限期改正，并按照下列规定进行处罚：
（一）通过中断供水、供电、供气、供热、通信、有线电视信号、使用电梯等方式损害业主合法权益，逾期不改正的，由县（市）区物业管理行政主管部门处5千元以上2万元以下罚款；
（二）违反法律、法规规定或者物业服务合同约定，停止物业服务活动的，由县（市）区物业管理行政主管部门处10万元以上20万元以下罚款，有违法所得的，没收违法所得，并在二年以内不得参加物业服务招投标活动；
（三）违反物业服务合同中关于物业服务价格的约定，重复收费、超标准收费、收取额外费用或者擅自增加收费项目、扩大收费范围的，由县（市）区市场监督行政主管部门按照法律、法规的规定处罚。
物业服务企业有前款规定情形之一的，由市物业管理行政主管部门录入物业服务企业信用档案。两次违反前款第二项规定的，除依法处罚外，该物业服务企业不得承接新的物业服务项目，其法定代表人和股东不得在新成立的物业服务企业担任法定代表人或者股东。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_1e496df3e292_68 := inBand 10000000 20000000
theorem rule_1e496df3e292_68 (fen : Nat) :
    check_1e496df3e292_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_1e496df3e292_68 9999999, check_1e496df3e292_68 10000000, check_1e496df3e292_68 20000000, check_1e496df3e292_68 20000001) =
    (false, true, true, false) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第六十九条　业主和物业使用人违反本条例第四十五条第一款第一项规定的，由市、县（市）城乡建设主管部门责令限期改正，逾期不改正的，处5万元以上10万元以下罚款。
违反本条例第四十五条第一款第二项规定的，由市、县（市）区城市管理行政主管部门责令限期改正，逾期不改正的，处5千元以上1万元以下罚款。
违反本条例第四十五条第一款第三项规定的，由市、县（市）城乡规划主管部门责令限期改正，逾期不改正的，处5千元以上1万元以下罚款。
违反本条例第四十五条第一款第四项至第五项规定的，由市、县（市）区物业管理行政主管部门责令限期改正，逾期不改正的，处5千元以上1万元以下罚款。
违反本条例第四十五条第一款第六项至第八项规定的，由县（市）区公安机关责令改正，逾期不改正的，处5千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_1e496df3e292_69 := inBand 5000000 10000000
theorem rule_1e496df3e292_69 (fen : Nat) :
    check_1e496df3e292_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1e496df3e292_69 4999999, check_1e496df3e292_69 5000000, check_1e496df3e292_69 10000000, check_1e496df3e292_69 10000001) =
    (false, true, true, false) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第十八条　经检验机构认定电梯存在严重事故隐患，不采取重大修理、改造或者更新难以消除隐患的，由使用管理单位提出申请，经业主委员会或者社区居民委员会证明核实，可以直接申请使用住宅专项维修资金,具体办法由市人民政府制定。
按照简易程序使用住宅专项维修资金的,使用管理单位应当在电梯重大修理、改造或者更新完成后30日内，将电梯修理、改造或者更新以及住宅专项维修资金使用情况向相关业主公示。
日数余量 · 「30日内」
-/
def check_f9bdb0fbea7b_18 := remaining .day 30
theorem rule_f9bdb0fbea7b_18 (used : Nat) :
    (∃ r : Int, check_f9bdb0fbea7b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9bdb0fbea7b_18 .day 29, check_f9bdb0fbea7b_18 .day 30, check_f9bdb0fbea7b_18 .day 31, check_f9bdb0fbea7b_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第二十九条　电梯制造、项目建设单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：
（一）电梯制造单位将报废的零部件用于电梯生产的，处3万元以上10万元以下罚款；
（二）项目建设单位新安装的载人电梯未配备内置一键式紧急报警装置的，责令限期改正；逾期未改正的，处5千元以上3万元以下罚款。
任一情形 · 「电梯制造、项目建设单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：」
-/
def check_f9bdb0fbea7b_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f9bdb0fbea7b_29 (x1 x2 : Bool) :
    check_f9bdb0fbea7b_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f9bdb0fbea7b_29]
example : (check_f9bdb0fbea7b_29 false false, check_f9bdb0fbea7b_29 false true, check_f9bdb0fbea7b_29 true false) =
    (false, true, true) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第三十条　电梯使用管理单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：
（一）使用未明确使用管理单位电梯的，责令停止使用；
（二）公众聚集场所使用的电梯监控数据保存少于30日的，责令限期改正；逾期未改正的，处5千元以上3万元以下罚款；
（三）委托未取得安装资质的单位进行电梯移装的，责令改正，处1万元以上5万元以下罚款；
（四）未采取必要措施消除拆除电梯的使用功能的，责令改正，处1万元以上5万元以下罚款；
（五）电梯轿厢装修的材料和工艺影响电梯安全运行或者装修结束后未经测试投入使用的，责令改正，处5千元以上3万元以下罚款；
（六）违反本条例规定安装电梯卡的，责令改正，处1万元以上5万元以下罚款。
任一情形 · 「电梯使用管理单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：」
-/
def check_f9bdb0fbea7b_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9bdb0fbea7b_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9bdb0fbea7b_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9bdb0fbea7b_30, and_assoc]
example : (check_f9bdb0fbea7b_30 false false false false false false, check_f9bdb0fbea7b_30 false false false false false true, check_f9bdb0fbea7b_30 true false false false false false) =
    (false, true, true) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第三十二条　电梯维护保养单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：
（一）更换的电梯零部件未具有产品质量合格证明的，责令限期改正；逾期未改正的，处5千元以上3万元以下罚款；
（二）拆除电梯安全保护装置、短接安全回路或者使用报废零部件用于维护保养业务的，责令改正，处1万元以上10万元以下罚款；
（三）采用更改软件程序、变动硬件设施等技术手段设置技术障碍、影响电梯正常运行的，责令改正，处5千元以上3万元以下罚款。
任一情形 · 「电梯维护保养单位违反本条例规定，有下列情形之一的，由市、县（市、区）特种设备安全监督管理部门按照下列规定予以处罚：」
-/
def check_f9bdb0fbea7b_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9bdb0fbea7b_32 (x1 x2 x3 : Bool) :
    check_f9bdb0fbea7b_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9bdb0fbea7b_32, and_assoc]
example : (check_f9bdb0fbea7b_32 false false false, check_f9bdb0fbea7b_32 false false true, check_f9bdb0fbea7b_32 true false false) =
    (false, true, true) := by decide

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文
第三十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_1215724c5a0a_35 := reached 20240301
theorem rule_1215724c5a0a_35 (d : Nat) (h : check_1215724c5a0a_35 d) (later : Nat) (le : d ≤ later) :
    check_1215724c5a0a_35 later := reached_later h le
example : ¬ check_1215724c5a0a_35 20240229 ∧ check_1215724c5a0a_35 20240301 := by
  unfold check_1215724c5a0a_35 reached
  decide

end LocalLaw.Supplement
