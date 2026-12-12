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

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文
第二十八条　当事人要求进行医学技术鉴定的，应向母婴保健医学技术鉴定委员会提交书面申请和有关材料，并按规定交纳鉴定费用。
母婴保健医学技术鉴定委员会应在接到鉴定申请之日起三十日内作出医学技术鉴定结论。
日数余量 · 「三十日内」
-/
def check_e2026acef7d8_28 := remaining .day 30
theorem rule_e2026acef7d8_28 (used : Nat) :
    (∃ r : Int, check_e2026acef7d8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2026acef7d8_28 .day 29, check_e2026acef7d8_28 .day 30, check_e2026acef7d8_28 .day 31, check_e2026acef7d8_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文
第十九条　预备役人员拒绝、逃避参加军事训练的，由县级人民政府委托其兵役机关责令限期改正；逾期不改正的，强制其履行义务，并可以处一百元以上五百元以下罚款。
预备役人员拒绝、逃避执行应急任务的，由县级人民政府委托其兵役机关责令限期改正；逾期不改正的，强制其履行义务，并可以处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_94404d7f15c9_19 := inBand 10000 50000
theorem rule_94404d7f15c9_19 (fen : Nat) :
    check_94404d7f15c9_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_94404d7f15c9_19 9999, check_94404d7f15c9_19 10000, check_94404d7f15c9_19 50000, check_94404d7f15c9_19 50001) =
    (false, true, true, false) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第十二条　民用航空管理机构和机场管理机构应当对净空保护状况及时核查。
在机场净空保护区域内，经核查认定影响飞行安全的，由机场所在地县级以上人民政府或者其委托的相关部门依照国家有关规定处理；在净空保护区域外，对可能影响飞行安全的高大建筑物或者设施，应当按照国家有关规定设置飞行障碍灯和标志，并使其保持正常显示状态。
对可能影响导航设施、机场雷达、助航灯光正常使用的树木、竹子等高杆植物以及建筑物、构筑物，民航空管机构或者机场管理机构应当告知产权人或者管理人及时采取修剪、削高、依法砍伐等必要的安全处理措施，排除障碍；拒不排除的，书面报告机场所在地县级以上人民政府。机场所在地县级以上人民政府应当在接到报告后五个工作日内组织排除障碍。
工作日数余量 · 「五个工作日内」
-/
def check_4f52c375c26f_12 := remaining .workday 5
theorem rule_4f52c375c26f_12 (used : Nat) :
    (∃ r : Int, check_4f52c375c26f_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4f52c375c26f_12 .workday 4, check_4f52c375c26f_12 .workday 5, check_4f52c375c26f_12 .workday 6, check_4f52c375c26f_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第二十一条　水、电、气、暖、油、通信等机场范围内管线设施应当设置明显标识，任何单位和个人不得占压、损毁。
在机场范围内进行工程建设的，工程建设单位应当事先征求机场管理机构意见，制定机场管线保护方案。在工程竣工验收后十五日内，工程建设单位应当将其地下隐蔽或者架空工程的线路走向、埋深、转折点位置等管网综合平面图送机场管理机构备案。
机场管理机构应当向工程建设单位提供工程建设所在地相关管线分布情况。
日数余量 · 「十五日内」
-/
def check_4f52c375c26f_21 := remaining .day 15
theorem rule_4f52c375c26f_21 (used : Nat) :
    (∃ r : Int, check_4f52c375c26f_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f52c375c26f_21 .day 14, check_4f52c375c26f_21 .day 15, check_4f52c375c26f_21 .day 16, check_4f52c375c26f_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第二十二条　禁止下列危害或者可能危害民用航空安全的行为：
（一）无有效机场控制区通行证件进入机场控制区；
（二）随意穿越航空器跑道、滑行道、机坪；
（三）携带危害民用航空安全的危险品进入航站楼、乘坐航空器，或者在托运行李、货物中夹带危险品；
（四）拦截或者强行登、占航空器；
（五）冲击或者堵塞安检、值机、登机、应急、货运、消防等通道；
（六）攀（钻）越、损毁机场防护围栏以及其他安全防护设施；
（七）不听劝阻在航空器、机坪或者廊桥内滞留，影响航空器正常运行；
（八）故意提供虚假恐怖信息或者谎报险情，影响正常航空秩序；
（九）其他危害或者可能危害民用航空安全的行为。
禁止行为 · 「禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_4f52c375c26f_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_4f52c375c26f_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_4f52c375c26f_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_4f52c375c26f_22, and_assoc]
example : (check_4f52c375c26f_22 false false false false false false false false false, check_4f52c375c26f_22 false false false false false false false false true, check_4f52c375c26f_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第三十七条　机场范围内禁止下列行为：
（一）破坏标志、标识、公用照明等公共设施；
（二）放养牲畜、家禽；
（三）无照设摊经营、兜售物品；
（四）其他扰乱或者妨碍管理秩序的行为。
禁止行为 · 「机场范围内禁止下列行为：」
-/
def check_4f52c375c26f_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f52c375c26f_37 (x1 x2 x3 x4 : Bool) :
    check_4f52c375c26f_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f52c375c26f_37, and_assoc]
example : (check_4f52c375c26f_37 false false false false, check_4f52c375c26f_37 false false false true, check_4f52c375c26f_37 true false false false) =
    (false, true, true) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第四十一条　机场范围内禁止下列影响场容环境的行为：
（一）随地吐痰、乱扔杂物，随地便溺，乱倒垃圾、污水、粪便等污物；
（二）施工、运输、装卸和生产中产生大量粉尘、扬尘；
（三）车辆在行驶中泄漏、散落货物、垃圾，或者装卸货物后未做到场地整洁；
（四）擅自拆除、迁移、占用、损毁、封闭环境卫生设施或者擅自改变环境卫生设施使用性质；
（五）随意倾倒、抛洒、堆放建筑垃圾、工程渣土或者竣工后不及时清理和平整场地；
（六）在建筑物、构筑物、树木、雕塑以及其他设施上涂写、刻画或者擅自张贴；
（七）其他影响场容环境的行为。
禁止行为 · 「机场范围内禁止下列影响场容环境的行为：」
-/
def check_4f52c375c26f_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4f52c375c26f_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4f52c375c26f_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4f52c375c26f_41, and_assoc]
example : (check_4f52c375c26f_41 false false false false false false false, check_4f52c375c26f_41 false false false false false false true, check_4f52c375c26f_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第四十三条　机场范围内禁止下列违反道路桥梁管理规定的行为：
（一）在道路、桥涵设施管理范围内擅自堆放物品或者敷设、架设管线，装置其他设施；
（二）擅自占道作业、插竖标牌、拉线栽杆、停放车辆；
（三）侵占、拆毁或者损坏道路、桥梁分隔栏杆、花坛护栏、道路标牌等设施；
（四）挖砂、取土；
（五）其他违反法律、法规和规章有关道路桥梁管理规定的行为。
禁止行为 · 「机场范围内禁止下列违反道路桥梁管理规定的行为：」
-/
def check_4f52c375c26f_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f52c375c26f_43 (x1 x2 x3 x4 x5 : Bool) :
    check_4f52c375c26f_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f52c375c26f_43, and_assoc]
example : (check_4f52c375c26f_43 false false false false false, check_4f52c375c26f_43 false false false false true, check_4f52c375c26f_43 true false false false false) =
    (false, true, true) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第四十五条　违反本条例第二十三条规定的，由机场所在地县级以上人民政府有关部门责令停止违法行为，或者限期清理、处理，情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4f52c375c26f_45 := inBand 100000 1000000
theorem rule_4f52c375c26f_45 (fen : Nat) :
    check_4f52c375c26f_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4f52c375c26f_45 99999, check_4f52c375c26f_45 100000, check_4f52c375c26f_45 1000000, check_4f52c375c26f_45 1000001) =
    (false, true, true, false) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第四十七条　违反本条例第三十八条第（一）项规定的，由机场管理机构责令改正，拒不改正的，处一百元以上五百元以下罚款。违反第三十八条第（二）项、第（三）项、第（四）项、第（五）项规定的，由机场管理机构责令改正，拒不改正的，处一千元以上一万元以下罚款。
违反本条例第三十七条、第四十条、第四十一条、第四十二条、第四十三条规定的，由机场管理机构依照有关市场管理、绿化管理、场容和环境卫生管理、环境保护、建筑管理、道路运政管理、道路桥梁管理等法律、法规的规定处理或者实施行政处罚。
执法人员应当取得省人民政府颁发的执法身份证件。
罚没款全部上缴国库。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4f52c375c26f_47 := inBand 10000 50000
theorem rule_4f52c375c26f_47 (fen : Nat) :
    check_4f52c375c26f_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4f52c375c26f_47 9999, check_4f52c375c26f_47 10000, check_4f52c375c26f_47 50000, check_4f52c375c26f_47 50001) =
    (false, true, true, false) := by decide

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文
第三十九条　违反本条例规定，项目建设单位或者气候可行性论证机构有下列行为之一的，由县级以上气象主管机构按照权限责令改正；拒不改正的，处一万元以上五万元以下的罚款：
（一）应当进行气候可行性论证而未进行的；
（二）进行气候可行性论证，未使用符合国家气象技术标准的气象资料的；
（三）伪造或者擅自涂改气候可行性论证报告的；
（四）未按照规定对气候可行性论证报告进行评审的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_aa763e748043_39 := inBand 1000000 5000000
theorem rule_aa763e748043_39 (fen : Nat) :
    check_aa763e748043_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aa763e748043_39 999999, check_aa763e748043_39 1000000, check_aa763e748043_39 5000000, check_aa763e748043_39 5000001) =
    (false, true, true, false) := by decide

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文
第四十一条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_aa763e748043_41 := reached 20181001
theorem rule_aa763e748043_41 (d : Nat) (h : check_aa763e748043_41 d) (later : Nat) (le : d ≤ later) :
    check_aa763e748043_41 later := reached_later h le
example : ¬ check_aa763e748043_41 20180930 ∧ check_aa763e748043_41 20181001 := by
  unfold check_aa763e748043_41 reached
  decide

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文
第二十八条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_f6cfb5b52b2d_28 := reached 20221201
theorem rule_f6cfb5b52b2d_28 (d : Nat) (h : check_f6cfb5b52b2d_28 d) (later : Nat) (le : d ≤ later) :
    check_f6cfb5b52b2d_28 later := reached_later h le
example : ¬ check_f6cfb5b52b2d_28 20221130 ∧ check_f6cfb5b52b2d_28 20221201 := by
  unfold check_f6cfb5b52b2d_28 reached
  decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文
第三十七条　违反本条例第二十三条第二款擅自向社会发布灾害性天气预报、警报的，由气象主管机构给予警告，可以并处五千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c040931188e8_37 := inBand 500000 5000000
theorem rule_c040931188e8_37 (fen : Nat) :
    check_c040931188e8_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c040931188e8_37 499999, check_c040931188e8_37 500000, check_c040931188e8_37 5000000, check_c040931188e8_37 5000001) =
    (false, true, true, false) := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文
第二十九条　在水利工程管理范围内，禁止下列行为：
（一）擅自蓄水、提水、引水、放水、截流、堵塞渠道；
（二）倾倒、堆放垃圾、渣土、砂石料、秸秆、杂物或者掩埋污染水体的物体。
禁止行为 · 「在水利工程管理范围内，禁止下列行为：」
-/
def check_f39e607db339_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f39e607db339_29 (x1 x2 : Bool) :
    check_f39e607db339_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f39e607db339_29]
example : (check_f39e607db339_29 false false, check_f39e607db339_29 false true, check_f39e607db339_29 true false) =
    (false, true, true) := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文
第四十条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门按照下列规定处罚：
（一）在水利工程保护范围内，从事影响工程运行和危害工程安全的爆破、打井、采石、取土等活动的，责令停止违法行为，处一万元以上五万元以下罚款；
（二）侵占、破坏、损毁水利工程建筑物、构筑物及其附属设施的，责令恢复原状或者采取补救措施，处一万元以上五万元以下罚款；
（三）在水库大坝、堤防和渠道两侧堤坡从事种植农作物、放牧等危害水利工程安全活动的，责令改正，拒不改正的，处二百元以上一千元以下罚款；
（四）擅自移动、喷涂、覆盖、损坏水利工程的界桩、公告牌和警示标志的，处五百元以上二千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门按照下列规定处罚：」
-/
def check_f39e607db339_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f39e607db339_40 (x1 x2 x3 x4 : Bool) :
    check_f39e607db339_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f39e607db339_40, and_assoc]
example : (check_f39e607db339_40 false false false false, check_f39e607db339_40 false false false true, check_f39e607db339_40 true false false false) =
    (false, true, true) := by decide

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文
第二十四条　在水文测验河段的保护范围内禁止下列行为：
（一）修建危害水文监测环境的建筑物、构筑物；
（二）种植影响水文监测活动的林木或者高秆作物，堆放物料等；
（三）从事影响水文监测和危害监测设施安全的爆破、打井、采石、取土、挖沙、淘金等活动；
（四）其他影响水文监测的行为。
禁止行为 · 「在水文测验河段的保护范围内禁止下列行为：」
-/
def check_458597ad7836_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_458597ad7836_24 (x1 x2 x3 x4 : Bool) :
    check_458597ad7836_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_458597ad7836_24, and_assoc]
example : (check_458597ad7836_24 false false false false, check_458597ad7836_24 false false false true, check_458597ad7836_24 true false false false) =
    (false, true, true) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第十九条　建设项目有下列情形之一的，生态环境主管部门应当对生态环境影响报告书、生态环境影响报告表作出不予批准的决定：
（一）建设项目类型及其选址、布局、规模等不符合生态环境法律法规和相关法定规划；
（二）所在区域、流域水生态环境质量未达到国家或者省生态环境质量标准，且建设项目拟采取的措施不能满足水生态环境质量改善目标管理要求；
（三）建设项目采取的污染防治措施无法确保污染物排放达到国家和省排放标准，或者未采取必要措施预防和控制生态破坏；
（四）改建、扩建和技术改造项目，未针对项目原有水环境污染和生态破坏提出有效防治措施；
（五）建设项目的生态环境影响报告书、生态环境影响报告表的基础资料数据明显不实，内容存在重大缺陷、遗漏或者虚假，生态环境影响评价结论不正确或者不合理等严重质量问题。
任一情形 · 「建设项目有下列情形之一的，生态环境主管部门应当对生态环境影响报告书、生态环境影响报告表作出不予批准的决定：」
-/
def check_59572cad7cb7_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59572cad7cb7_19 (x1 x2 x3 x4 x5 : Bool) :
    check_59572cad7cb7_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59572cad7cb7_19, and_assoc]
example : (check_59572cad7cb7_19 false false false false false, check_59572cad7cb7_19 false false false false true, check_59572cad7cb7_19 true false false false false) =
    (false, true, true) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第七十五条　违反本条例规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关依法予以处罚。
未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_59572cad7cb7_75 := inBand 20000000 100000000
theorem rule_59572cad7cb7_75 (fen : Nat) :
    check_59572cad7cb7_75 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_59572cad7cb7_75 19999999, check_59572cad7cb7_75 20000000, check_59572cad7cb7_75 100000000, check_59572cad7cb7_75 100000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第七十六条　违反本条例第三十三条规定，城镇污水集中处理设施因维修而停运或者部分停运，未采取有效应急措施，事先向县级以上人民政府城镇排水主管部门报告或者未在规定的时限内恢复正常运行的，由县级以上人民政府城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_59572cad7cb7_76 := inBand 10000000 20000000
theorem rule_59572cad7cb7_76 (fen : Nat) :
    check_59572cad7cb7_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_59572cad7cb7_76 9999999, check_59572cad7cb7_76 10000000, check_59572cad7cb7_76 20000000, check_59572cad7cb7_76 20000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第七十七条　违反本条例第三十七条第一款规定，企业事业单位的实验室、检验室、化验室产生的废液直接排入城镇污水收集管网的，由生态环境主管部门责令停止违法行为，限期采取治理措施，处二万元以上二十万元以下罚款；拒不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_59572cad7cb7_77 := inBand 2000000 20000000
theorem rule_59572cad7cb7_77 (fen : Nat) :
    check_59572cad7cb7_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_59572cad7cb7_77 1999999, check_59572cad7cb7_77 2000000, check_59572cad7cb7_77 20000000, check_59572cad7cb7_77 20000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第七十九条　违反本条例第五十条第二款规定，损毁、涂改或者擅自移动饮用水水源保护区的地理界标和警示标志的，由生态环境主管部门责令恢复原状或者赔偿损失，并可处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_59572cad7cb7_79 := inBand 200000 2000000
theorem rule_59572cad7cb7_79 (fen : Nat) :
    check_59572cad7cb7_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_59572cad7cb7_79 199999, check_59572cad7cb7_79 200000, check_59572cad7cb7_79 2000000, check_59572cad7cb7_79 2000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第八十条　违反本条例第五十二条第三项、第五项规定的，由县级以上人民政府责令拆除或者关闭，由生态环境主管部门处十万元以上五十万元以下罚款。
违反第四项规定的，由生态环境主管部门责令停业，处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_59572cad7cb7_80 := inBand 10000000 50000000
theorem rule_59572cad7cb7_80 (fen : Nat) :
    check_59572cad7cb7_80 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_59572cad7cb7_80 9999999, check_59572cad7cb7_80 10000000, check_59572cad7cb7_80 50000000, check_59572cad7cb7_80 50000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第八十一条　违反本条例第六十三条规定，向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。责任方不明确的，由所在地人民政府组织清除。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_59572cad7cb7_81 := inBand 10000000 100000000
theorem rule_59572cad7cb7_81 (fen : Nat) :
    check_59572cad7cb7_81 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_59572cad7cb7_81 9999999, check_59572cad7cb7_81 10000000, check_59572cad7cb7_81 100000000, check_59572cad7cb7_81 100000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第八十二条　违反《中华人民共和国生态环境法典》以及本条例规定排放水污染物，受到罚款处罚，继续违法排放的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚；拒不改正的，由生态环境主管部门责令限制生产、停产整治；情节严重的，由县级以上人民政府责令停业或者关闭；对排放水污染物的企业事业单位和其他生产经营者的主要负责人处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_59572cad7cb7_82 := inBand 5000000 20000000
theorem rule_59572cad7cb7_82 (fen : Nat) :
    check_59572cad7cb7_82 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_59572cad7cb7_82 4999999, check_59572cad7cb7_82 5000000, check_59572cad7cb7_82 20000000, check_59572cad7cb7_82 20000001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第八十三条　各级人民政府、生态环境主管部门和其他负有水生态环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：
（一）未按要求完成重点水污染物排放总量削减和控制任务的；
（二）未按规定完成淘汰严重污染环境的落后生产技术、工艺、设备或者产品任务的；
（三）违反国家产业政策审批、核准项目的；
（四）违法审批生态环境影响报告书、生态环境影响报告表或者违法审批排污许可证的；
（五）未按规定实施行政处罚或者违法采取行政强制措施的；
（六）未按规定制定水污染事故应急预案，或者未按应急预案的要求采取措施的；
（七）接到对环境违法行为的举报后，不及时履行执法职责的；
（八）因监管不力造成城镇污水集中处理设施运营单位长期或者严重超标排放的；
（九）篡改、伪造或者指使篡改、伪造监测数据的；
（十）其他依法应当给予处分的行为。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有水生态环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：」
-/
def check_59572cad7cb7_83 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_59572cad7cb7_83 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_59572cad7cb7_83 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_59572cad7cb7_83, and_assoc]
example : (check_59572cad7cb7_83 false false false false false false false false false false, check_59572cad7cb7_83 false false false false false false false false false true, check_59572cad7cb7_83 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第二十四条　违反本条例第七条规定情形之一的，由交通运输综合执法机构责令限期改正，逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_980af972a570_24 := inBand 100000 500000
theorem rule_980af972a570_24 (fen : Nat) :
    check_980af972a570_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_980af972a570_24 99999, check_980af972a570_24 100000, check_980af972a570_24 500000, check_980af972a570_24 500001) =
    (false, true, true, false) := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第二十七条　违反本条例第十七条第二款规定，故意堵塞超限超载检测站点通行车道、强行通过超限超载检测站点或者以其他方式扰乱超限超载检测秩序的，由交通运输综合执法机构强制拖离或者扣留车辆，并处一万元以上三万元以下罚款；采取短途驳载、安装影响检测装置等方式逃避检测的，由交通运输综合执法机构责令改正，并处一万元罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_980af972a570_27 := inBand 1000000 3000000
theorem rule_980af972a570_27 (fen : Nat) :
    check_980af972a570_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_980af972a570_27 999999, check_980af972a570_27 1000000, check_980af972a570_27 3000000, check_980af972a570_27 3000001) =
    (false, true, true, false) := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第三十一条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_980af972a570_31 := reached 20180901
theorem rule_980af972a570_31 (d : Nat) (h : check_980af972a570_31 d) (later : Nat) (le : d ≤ later) :
    check_980af972a570_31 later := reached_later h le
example : ¬ check_980af972a570_31 20180831 ∧ check_980af972a570_31 20180901 := by
  unfold check_980af972a570_31 reached
  decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第十六条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）刑事案件未成年被害人主张相关权益；
（六）属于计划生育家庭特别扶助对象；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_72ee10df47e5_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_72ee10df47e5_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_72ee10df47e5_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_72ee10df47e5_16, and_assoc]
example : (check_72ee10df47e5_16 false false false false false false false, check_72ee10df47e5_16 false false false false false false true, check_72ee10df47e5_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第二十一条　被羁押的犯罪嫌疑人、被告人、服刑人员，以及强制隔离戒毒人员，可以通过办案机关或者监管场所提出法律援助申请，也可以由其法定代理人、近亲属代为提出。
办案机关或者监管场所应当在收到法律援助申请后二十四小时内转交法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助向法律援助机构提供有关证件、证明等材料。
因申请人原因无法通知其法定代理人、近亲属、委托的其他人员的，办案机关或者监管场所应当在转交法律援助申请材料时一并告知法律援助机构。
日数余量 · 「三日内」
-/
def check_72ee10df47e5_21 := remaining .day 3
theorem rule_72ee10df47e5_21 (used : Nat) :
    (∃ r : Int, check_72ee10df47e5_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_72ee10df47e5_21 .day 2, check_72ee10df47e5_21 .day 3, check_72ee10df47e5_21 .day 4, check_72ee10df47e5_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第二十四条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，并根据不同情形作出如下处理：
（一）对符合法律援助条件的，应当决定给予法律援助，并自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；
（二）对申请材料不齐全的，应当一次性告知申请人作出补充或者说明；申请人未按要求补充材料或者作出说明的，视为撤回申请；
（三）对不符合法律援助条件的，应当书面告知申请人，并说明理由。
申请人补充材料、作出说明所需的时间和法律援助机构请求异地法律援助机构协作核查的时间，不计入审查期限。
日数余量 · 「自收到法律援助申请之日起七日内」
-/
def check_72ee10df47e5_24 := remaining .day 7
theorem rule_72ee10df47e5_24 (used : Nat) :
    (∃ r : Int, check_72ee10df47e5_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_72ee10df47e5_24 .day 6, check_72ee10df47e5_24 .day 7, check_72ee10df47e5_24 .day 8, check_72ee10df47e5_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第二十九条　法律援助人员在法律援助过程中未依法履行职责，有下列情形之一的，受援人可以申请法律援助机构更换法律援助人员：
（一）无正当理由拒绝履行法律援助义务或者怠于履行法律援助义务；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助过程中知悉的国家秘密、商业秘密和当事人隐私；
（四）向受援人收取财物或者谋取其他不正当利益；
（五）与他人恶意串通侵害受援人合法权益；
（六）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（七）与办理的法律援助事项有利害关系；
（八）其他未依法履行职责的情形。
法律援助机构应当自受理更换申请之日起五日内决定是否更换法律援助人员，并通知受援人。法律援助人员发生变更的，法律援助机构应当及时将变更情况通知办案机关。
日数余量 · 「自受理更换申请之日起五日内」
-/
def check_72ee10df47e5_29 := remaining .day 5
theorem rule_72ee10df47e5_29 (used : Nat) :
    (∃ r : Int, check_72ee10df47e5_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_72ee10df47e5_29 .day 4, check_72ee10df47e5_29 .day 5, check_72ee10df47e5_29 .day 6, check_72ee10df47e5_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第三十一条　申请人、受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，可以在收到决定之日起三十日内向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，作出维持法律援助机构决定或者责令法律援助机构改正的决定。
申请人、受援人对司法行政部门维持法律援助机构决定不服的，可以依法申请行政复议或者提起行政诉讼。
日数余量 · 「三十日内」
-/
def check_72ee10df47e5_31 := remaining .day 30
theorem rule_72ee10df47e5_31 (used : Nat) :
    (∃ r : Int, check_72ee10df47e5_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_72ee10df47e5_31 .day 29, check_72ee10df47e5_31 .day 30, check_72ee10df47e5_31 .day 31, check_72ee10df47e5_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第四十二条　受援人以欺骗或者其他不正当手段获得法律援助的，由司法行政部门责令其支付已实施法律援助的费用，处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_72ee10df47e5_42 := inBand 30000 300000
theorem rule_72ee10df47e5_42 (fen : Nat) :
    check_72ee10df47e5_42 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_72ee10df47e5_42 29999, check_72ee10df47e5_42 30000, check_72ee10df47e5_42 300000, check_72ee10df47e5_42 300001) =
    (false, true, true, false) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文
第五十六条　违反本条例第八条规定，不执行本省规定的测绘技术规范和标准的，由县级以上人民政府测绘地理信息主管部门责令限期改正，给予警告；拒不改正的，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8d56befcd458_56 := inBand 1000000 5000000
theorem rule_8d56befcd458_56 (fen : Nat) :
    check_8d56befcd458_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8d56befcd458_56 999999, check_8d56befcd458_56 1000000, check_8d56befcd458_56 5000000, check_8d56befcd458_56 5000001) =
    (false, true, true, false) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文
第五十七条　违反本条例第三十七条第二款规定，擅自公布本省行政区域内重要地理信息数据的，由县级以上人民政府测绘地理信息主管部门责令限期改正，给予警告；拒不改正的，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8d56befcd458_57 := inBand 1000000 10000000
theorem rule_8d56befcd458_57 (fen : Nat) :
    check_8d56befcd458_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8d56befcd458_57 999999, check_8d56befcd458_57 1000000, check_8d56befcd458_57 10000000, check_8d56befcd458_57 10000001) =
    (false, true, true, false) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第十八条　供水、供电、供气、供热、有线电视、邮政、电信、公共交通运输、互联网等公用企业和依法具有独占地位的经营者，应当按照国家规定以及与消费者的约定提供商品和服务，并遵守下列规定：
（一）不得限定消费者向其指定的经营者购买商品或者接受服务；不得违背消费者意愿搭售商品或者提供有偿服务；
（二）不得擅自提高收费标准或者增加收费项目；未提供材料的，不得收取材料费；铺设管道、管线等公用设施的费用由经营者负担，法律、法规另有规定的除外；
（三）消费者要求暂停服务的，不得收取暂停手续费，但占用资源或者需要另外提供服务的除外；
（四）收取费用时出具项目收费清单；
（五）不得规定最低使用限额；
（六）不得因部分用户不按时交纳费用而停止向其他用户提供商品或者服务；
（七）对设备进行维护、检修影响公用服务正常运行，应当提前三日告知消费者，法律、法规另有规定的从其规定；
（八）采用格式条款订立合同的，应当将合同样本报行业主管部门备案；
（九）因消费者未及时支付费用等原因停止提供商品或者服务的，应当事先告知消费者，并给予消费者必要的准备时间；
（十）对消费者有关质量、计量等问题的投诉，应当自接到投诉之日起七日内查明原因，并告知消费者；非因消费者原因造成的计量增加的，不得要求消费者承担由此产生的费用。
日数余量 · 「自接到投诉之日起七日内」
-/
def check_c45a9b0f604d_18 := remaining .day 7
theorem rule_c45a9b0f604d_18 (used : Nat) :
    (∃ r : Int, check_c45a9b0f604d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c45a9b0f604d_18 .day 6, check_c45a9b0f604d_18 .day 7, check_c45a9b0f604d_18 .day 8, check_c45a9b0f604d_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第二十二条　非学历教育培训服务机构应当如实告知受教育者培养目标、教育项目、课程设置、师资状况、办学与教学地址、学习时限、收费项目和标准、发放证书的认可机构等情况。
有下列行为之一的，经营者应当退还有关费用，并依法承担相应赔偿责任：
（一）以虚假招生简章或者广告欺诈受教育者；
（二）擅自提高收费标准或者增加收费项目；
（三）达不到承诺的教育标准，或者不提供相应的教学设备和设施；
（四）以不正当理由使受教育者提前终止或者延迟学业；
（五）颁发的证书得不到有关机构认可；
（六）法律法规规定的其他侵害受教育者合法权益的行为。
任一情形 · 「有下列行为之一的，经营者应当退还有关费用，并依法承担相应赔偿责任：」
-/
def check_c45a9b0f604d_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c45a9b0f604d_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c45a9b0f604d_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c45a9b0f604d_22, and_assoc]
example : (check_c45a9b0f604d_22 false false false false false false, check_c45a9b0f604d_22 false false false false false true, check_c45a9b0f604d_22 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第三十六条　各级人民政府及其有关部门对消费者协会履行职能应当予以支持，并提供必要的工作条件。
对消费者协会提出的查询，有关行政部门应当在十五日内作出答复。
有关行政部门对商品和服务进行监督、检查时，可以邀请消费者协会参与。
消费者协会委托鉴定部门鉴定的，鉴定部门应当出具书面鉴定结论。
大众传播媒介对于消费者协会揭露、批评损害消费者合法权益的行为，应当予以支持。
日数余量 · 「十五日内」
-/
def check_c45a9b0f604d_36 := remaining .day 15
theorem rule_c45a9b0f604d_36 (used : Nat) :
    (∃ r : Int, check_c45a9b0f604d_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c45a9b0f604d_36 .day 14, check_c45a9b0f604d_36 .day 15, check_c45a9b0f604d_36 .day 16, check_c45a9b0f604d_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第四十条　消费者与经营者协商解决权益争议的，当时能解决的，应当即时解决。当时解决不了的，应当从消费者提出要求之日起七日内作出答复。
日数余量 · 「七日内」
-/
def check_c45a9b0f604d_40 := remaining .day 7
theorem rule_c45a9b0f604d_40 (used : Nat) :
    (∃ r : Int, check_c45a9b0f604d_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c45a9b0f604d_40 .day 6, check_c45a9b0f604d_40 .day 7, check_c45a9b0f604d_40 .day 8, check_c45a9b0f604d_40 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第四十二条　对消费者的投诉，消费者协会应当在受理之日起三十日内进行调查、调解。
被申诉人不同意调解或者调解不成的，消费者协会应当告知消费者其他解决争议的途径。
日数余量 · 「三十日内」
-/
def check_c45a9b0f604d_42 := remaining .day 30
theorem rule_c45a9b0f604d_42 (used : Nat) :
    (∃ r : Int, check_c45a9b0f604d_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c45a9b0f604d_42 .day 29, check_c45a9b0f604d_42 .day 30, check_c45a9b0f604d_42 .day 31, check_c45a9b0f604d_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第五十二条　经营者有下列情形之一的，依照《消费者权益保护法》的规定处罚：
（一）提供的服务不符合保障人身、财产安全要求的；
（二）强迫或者变相强迫消费者购买商品或者接受服务的；
（三）在提供商品或者服务时附加不合理条件的；
（四）对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求故意拖延或者无理拒绝的；
（五）假冒或者仿冒他人的企业名称和他人特有的营业标记以及使用出租者的名称或者标记的。
任一情形 · 「经营者有下列情形之一的，依照《消费者权益保护法》的规定处罚：」
-/
def check_c45a9b0f604d_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c45a9b0f604d_52 (x1 x2 x3 x4 x5 : Bool) :
    check_c45a9b0f604d_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c45a9b0f604d_52, and_assoc]
example : (check_c45a9b0f604d_52 false false false false false, check_c45a9b0f604d_52 false false false false true, check_c45a9b0f604d_52 true false false false false) =
    (false, true, true) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第五十三条　经营者有下列情形之一的，由质量技术监督部门或者工商行政管理部门按照各自的职权范围，依照《中华人民共和国产品质量法》的规定处罚：
（一）生产、销售的商品不符合保障人体健康和人身、财产安全要求的；
（二）在商品中掺杂、掺假，以假充真，以次充好，或者以不合格商品冒充合格商品的；
（三）生产国家明令淘汰的商品或者销售失效、变质商品的；
（四）伪造商品的产地，伪造或者冒用其他生产者名称、地址，伪造或者冒用认证标志、名优标志等质量标志的。
任一情形 · 「经营者有下列情形之一的，由质量技术监督部门或者工商行政管理部门按照各自的职权范围，依照《中华人民共和国产品质量法》的规定处罚：」
-/
def check_c45a9b0f604d_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c45a9b0f604d_53 (x1 x2 x3 x4 : Bool) :
    check_c45a9b0f604d_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c45a9b0f604d_53, and_assoc]
example : (check_c45a9b0f604d_53 false false false false, check_c45a9b0f604d_53 false false false true, check_c45a9b0f604d_53 true false false false) =
    (false, true, true) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第五十八条　消费者协会受理消费者投诉实施调查时，经营者无理拒绝的，由工商行政管理部门责令改正，处以警告；对拒不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_c45a9b0f604d_58 := inBand 10000 50000
theorem rule_c45a9b0f604d_58 (fen : Nat) :
    check_c45a9b0f604d_58 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c45a9b0f604d_58 9999, check_c45a9b0f604d_58 10000, check_c45a9b0f604d_58 50000, check_c45a9b0f604d_58 50001) =
    (false, true, true, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第二十三条　国务院公安部门规定的大型的人员密集场所和其他特殊建设工程，建设单位或者个人应当按照国家和本省有关规定将消防设计文件报公安机关消防机构审核。公安机关消防机构应当自受理之日起二十个工作日内作出同意或者不同意的决定，对作出不同意决定的，应当说明理由。公安机关消防机构依法对审核的结果负责。
已经通过消防设计审核的建设工程，其消防设计变更的，应当报公安机关消防机构重新审核。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_c61207ddad50_23 := remaining .workday 20
theorem rule_c61207ddad50_23 (used : Nat) :
    (∃ r : Int, check_c61207ddad50_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c61207ddad50_23 .workday 19, check_c61207ddad50_23 .workday 20, check_c61207ddad50_23 .workday 21, check_c61207ddad50_23 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第二十四条　除国务院公安部门规定的大型的人员密集场所和其他特殊建设工程外，按照国家工程建设消防技术标准需要进行消防设计的其他建设工程，建设单位或者个人应当在依法取得施工许可之日起七个工作日内将消防设计文件报公安机关消防机构备案。公安机关消防机构应当依法对建设工程消防设计进行抽查。
对被抽查的建设工程，公安机关消防机构应当自收到备案材料之日起二十个工作日内完成检查并公布结果，不合格的应当责令停止施工。
已将消防设计文件报公安机关消防机构备案的建设工程，其消防设计变更的，应当重新备案。
工作日数余量 · 「七个工作日内」
-/
def check_c61207ddad50_24 := remaining .workday 7
theorem rule_c61207ddad50_24 (used : Nat) :
    (∃ r : Int, check_c61207ddad50_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c61207ddad50_24 .workday 6, check_c61207ddad50_24 .workday 7, check_c61207ddad50_24 .workday 8, check_c61207ddad50_24 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第三十一条　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当向场所所在地的公安机关消防机构申请消防安全检查。
公安机关消防机构应当自受理申请之日起十个工作日内，对该场所进行消防安全检查；自检查之日起三个工作日内作出是否合格的决定，对作出不合格决定的，应当说明理由。
经公安机关消防机构消防安全检查合格后投入使用、营业的公众聚集场所，需要扩建、改建的，建设单位或者使用单位应当重新申请消防安全检查。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c61207ddad50_31 := remaining .workday 10
theorem rule_c61207ddad50_31 (used : Nat) :
    (∃ r : Int, check_c61207ddad50_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c61207ddad50_31 .workday 9, check_c61207ddad50_31 .workday 10, check_c61207ddad50_31 .workday 11, check_c61207ddad50_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第六十一条　公安机关消防机构在接到危害消防安全行为的投诉后，应当及时处理，并在二十日内将处理结果告知投诉人。
日数余量 · 「二十日内」
-/
def check_c61207ddad50_61 := remaining .day 20
theorem rule_c61207ddad50_61 (used : Nat) :
    (∃ r : Int, check_c61207ddad50_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c61207ddad50_61 .day 19, check_c61207ddad50_61 .day 20, check_c61207ddad50_61 .day 21, check_c61207ddad50_61 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第六十七条　公安机关消防机构及其工作人员应当依法履行职责，不得有下列行为：
（一）对不符合消防安全要求的消防设计文件、建设工程、场所准予审核合格、消防验收合格、消防安全检查合格的；
（二）无故拖延消防设计审核、消防验收、消防安全检查，不在法定期限内履行审批职责的；
（三）发现火灾隐患不及时通知有关单位或者个人整改的；
（四）利用职务为用户、建设单位指定或者变相指定消防产品的销售单位、品牌、消防设施施工单位或者消防技术服务机构的；
（五）将消防车以及消防器材、装备和设施用于与消防和应急救援无关的事项的；
（六）对举报、投诉或者发现的消防违法行为未调查处理导致发生火灾事故的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
禁止行为 · 「公安机关消防机构及其工作人员应当依法履行职责，不得有下列行为：」
-/
def check_c61207ddad50_67 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c61207ddad50_67 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c61207ddad50_67 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c61207ddad50_67, and_assoc]
example : (check_c61207ddad50_67 false false false false false false false, check_c61207ddad50_67 false false false false false false true, check_c61207ddad50_67 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第七十条　人民政府及其有关部门违反本条例规定，未履行消防安全职责严重影响消防安全工作，或者未及时组织整改重大火灾隐患的，由上级人民政府予以通报，并责令限期改正；致使本地发生重特大火灾的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
单位违反本条例第十三条第（一）（三）（五）（六）（七）项和第十四条规定，未履行消防安全职责的，由公安机关消防机构责令限期改正；逾期不改正的，对单位处以二千元以上五千元以下罚款。对其直接负责的主管人员和其他直接责任人员依法给予处分或者给予警告处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c61207ddad50_70 := inBand 200000 500000
theorem rule_c61207ddad50_70 (fen : Nat) :
    check_c61207ddad50_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c61207ddad50_70 199999, check_c61207ddad50_70 200000, check_c61207ddad50_70 500000, check_c61207ddad50_70 500001) =
    (false, true, true, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第七十二条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处三千元以上三万元以下罚款：
（一）建设工程的外墙装饰、装修及广告牌设置不符合消防安全要求，影响建筑防火防烟性能和灭火救援行动的；
（二）人员密集场所的安全出口、疏散通道使用影响疏散的镜面材料的；
（三）建筑物施工时高度超过二十四米，施工单位没有随施工进度保证消防水源的；
（四）在具有火灾危险的车间、商场、集贸市场、仓库和公共娱乐场所内设置员工宿舍的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_c61207ddad50_72 := inBand 300000 3000000
theorem rule_c61207ddad50_72 (fen : Nat) :
    check_c61207ddad50_72 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_c61207ddad50_72 299999, check_c61207ddad50_72 300000, check_c61207ddad50_72 3000000, check_c61207ddad50_72 3000001) =
    (false, true, true, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第七十三条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处一千元以上一万元以下罚款：
（一）安装、维修消防设施、器材，违反消防技术标准和管理规定的；
（二）搭建临时建筑物、构筑物或者改变建筑物用途，不符合消防安全要求的；
（三）确定为消防安全重点单位的公共娱乐场所和宾馆，未按照规定配置辅助人员逃生装备的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c61207ddad50_73 := inBand 100000 1000000
theorem rule_c61207ddad50_73 (fen : Nat) :
    check_c61207ddad50_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c61207ddad50_73 99999, check_c61207ddad50_73 100000, check_c61207ddad50_73 1000000, check_c61207ddad50_73 1000001) =
    (false, true, true, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第七十四条　违反本条例规定引起火灾事故或者导致火灾损失扩大的，由公安机关消防机构处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c61207ddad50_74 := inBand 1000000 10000000
theorem rule_c61207ddad50_74 (fen : Nat) :
    check_c61207ddad50_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c61207ddad50_74 999999, check_c61207ddad50_74 1000000, check_c61207ddad50_74 10000000, check_c61207ddad50_74 10000001) =
    (false, true, true, false) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第十五条　司法机关、行政执法机关随案移送涉案财物时，应当办理交接手续，由移送人、接收人当面查点清楚，双方在交接单据上签名，并加盖单位印章。移送单位应当在涉案财物交接完成后五日内，书面通知当事人和利害关系人。
涉案财物移送人、接收人均不得少于两人。
日数余量 · 「五日内」
-/
def check_7a7a9e3bc31f_15 := remaining .day 5
theorem rule_7a7a9e3bc31f_15 (used : Nat) :
    (∃ r : Int, check_7a7a9e3bc31f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7a7a9e3bc31f_15 .day 4, check_7a7a9e3bc31f_15 .day 5, check_7a7a9e3bc31f_15 .day 6, check_7a7a9e3bc31f_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第二十六条　价格认定机构应当在受理价格认定事项之日起七个工作日内，向提出机关出具价格认定结论书。法律、行政法规另有规定或者双方另有约定的，从其规定或者约定。
价格认定结论书应当包括下列内容：
（一）价格认定事项描述；
（二）价格认定依据；
（三）价格认定方法和过程；
（四）价格认定结论；
（五）其他需要说明的内容。
工作日数余量 · 「七个工作日内」
-/
def check_7a7a9e3bc31f_26 := remaining .workday 7
theorem rule_7a7a9e3bc31f_26 (used : Nat) :
    (∃ r : Int, check_7a7a9e3bc31f_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7a7a9e3bc31f_26 .workday 6, check_7a7a9e3bc31f_26 .workday 7, check_7a7a9e3bc31f_26 .workday 8, check_7a7a9e3bc31f_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第四十六条　在价格认定过程中，对拒不配合调查、不如实提供有关价格认定资料的单位和个人，由县级以上人民政府价格主管部门责令改正；拒不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7a7a9e3bc31f_46 := inBand 1000000 5000000
theorem rule_7a7a9e3bc31f_46 (fen : Nat) :
    check_7a7a9e3bc31f_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7a7a9e3bc31f_46 999999, check_7a7a9e3bc31f_46 1000000, check_7a7a9e3bc31f_46 5000000, check_7a7a9e3bc31f_46 5000001) =
    (false, true, true, false) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文
第三十四条　沿黄河区域人民政府应当加强湿地保护，禁止下列行为：
（一）将黄河湿地保护区域规划为城市建设用地、商业用地、基本农田；
（二）在黄河湿地保护区域内建设居民点、厂房、仓库、餐饮娱乐等设施；
（三）其他非防洪防汛和湿地保护的建设活动。
禁止行为 · 「沿黄河区域人民政府应当加强湿地保护，禁止下列行为：」
-/
def check_759913f3cad4_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_759913f3cad4_34 (x1 x2 x3 : Bool) :
    check_759913f3cad4_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_759913f3cad4_34, and_assoc]
example : (check_759913f3cad4_34 false false false, check_759913f3cad4_34 false false true, check_759913f3cad4_34 true false false) =
    (false, true, true) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文
第三十八条　违反本条例第二十二条规定，损毁、涂改、擅自移动湿地保护标志的，由县级以上人民政府湿地主管部门按照管理权限，责令停止违法行为、限期恢复原状，并处以五百元以上二千元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_759913f3cad4_38 := inBand 50000 200000
theorem rule_759913f3cad4_38 (fen : Nat) :
    check_759913f3cad4_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_759913f3cad4_38 49999, check_759913f3cad4_38 50000, check_759913f3cad4_38 200000, check_759913f3cad4_38 200001) =
    (false, true, true, false) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文
第四十条　违反本条例第二十六条规定，在湿地内从事科研、旅游等活动不符合湿地保护规划，造成湿地面积减少、破坏湿地生态功能的，由有关湿地管理部门责令改正，并处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_759913f3cad4_40 := inBand 200000 2000000
theorem rule_759913f3cad4_40 (fen : Nat) :
    check_759913f3cad4_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_759913f3cad4_40 199999, check_759913f3cad4_40 200000, check_759913f3cad4_40 2000000, check_759913f3cad4_40 2000001) =
    (false, true, true, false) := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第十三条　烟叶产区人民政府与当地烟草专卖行政主管部门应当维护烟叶种植收购秩序。
任何单位或者个人不得有下列行为：
（一）扰乱烟叶种植收购现场作业秩序；
（二）故意损坏烟叶种植收购设施、设备和用具；
（三）擅自跨越规定区域转运烟叶、转卖烟叶；
（四）截留、挪用烟叶扶持款物；
（五）扰乱烟叶种植收购秩序的其他行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_c80d7d012819_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c80d7d012819_13 (x1 x2 x3 x4 x5 : Bool) :
    check_c80d7d012819_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c80d7d012819_13, and_assoc]
example : (check_c80d7d012819_13 false false false false false, check_c80d7d012819_13 false false false false true, check_c80d7d012819_13 true false false false false) =
    (false, true, true) := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第三十五条　违反本条例第十三条第二款规定，扰乱烟叶种植收购秩序的，由烟草专卖行政主管部门处一千元以上一万元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c80d7d012819_35 := inBand 100000 1000000
theorem rule_c80d7d012819_35 (fen : Nat) :
    check_c80d7d012819_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c80d7d012819_35 99999, check_c80d7d012819_35 100000, check_c80d7d012819_35 1000000, check_c80d7d012819_35 1000001) =
    (false, true, true, false) := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文
第三十六条　煤矿企业、煤炭经营企业应当依法经营，不得有下列行为：
（一）采取掺杂掺假、以次充好、数量短缺等欺诈手段；
（二）其他违反法律、法规的行为。
禁止行为 · 「煤矿企业、煤炭经营企业应当依法经营，不得有下列行为：」
-/
def check_8ea8d7d183af_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8ea8d7d183af_36 (x1 x2 : Bool) :
    check_8ea8d7d183af_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8ea8d7d183af_36]
example : (check_8ea8d7d183af_36 false false, check_8ea8d7d183af_36 false true, check_8ea8d7d183af_36 true false) =
    (false, true, true) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第十九条　申请燃气经营许可证的企业应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「申请燃气经营许可证的企业应当具备下列条件：」
-/
def check_1132a22bf4fd_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1132a22bf4fd_19 (x1 x2 x3 x4 x5 : Bool) :
    check_1132a22bf4fd_19 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1132a22bf4fd_19, and_assoc]
example : (check_1132a22bf4fd_19 true true true true true, check_1132a22bf4fd_19 true true true true false, check_1132a22bf4fd_19 false true true true true) =
    (true, false, false) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第二十三条　燃气经营企业不得有下列行为：
（一）拒绝向燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）滥用特许经营权强迫燃气用户接受不合理的服务条件或者收取不合理费用，以及其他损害燃气用户合法权益的行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_1132a22bf4fd_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1132a22bf4fd_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1132a22bf4fd_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1132a22bf4fd_23, and_assoc]
example : (check_1132a22bf4fd_23 false false false false false false false false false false, check_1132a22bf4fd_23 false false false false false false false false false true, check_1132a22bf4fd_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第二十八条　瓶装燃气经营企业除应当遵守本条例第二十三条的规定外，还不得有下列行为：
（一）使用非法制造、报废、改装的气瓶或者未经检验、检验不合格、无气瓶信息标识的气瓶充装燃气；
（二）充装不符合充装介质要求的燃气；
（三）未取得气瓶充装许可证向气瓶充装燃气；
（四）向不具备安全使用条件的燃气用户供应瓶装燃气；
（五）法律、法规禁止的其他行为。
禁止行为 · 「瓶装燃气经营企业除应当遵守本条例第二十三条的规定外，还不得有下列行为：」
-/
def check_1132a22bf4fd_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1132a22bf4fd_28 (x1 x2 x3 x4 x5 : Bool) :
    check_1132a22bf4fd_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1132a22bf4fd_28, and_assoc]
example : (check_1132a22bf4fd_28 false false false false false, check_1132a22bf4fd_28 false false false false true, check_1132a22bf4fd_28 true false false false false) =
    (false, true, true) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第二十九条　燃气汽车加气站除应当遵守本条例第二十三条的规定外，还不得有下列行为：
（一）向无车用气瓶使用登记证，或者使用登记信息与车用气瓶、汽车信息不一致的车用气瓶加气；
（二）向超期未检验、检验不合格等不符合安全条件的车用气瓶加气；
（三）未取得移动式压力容器和气瓶充装许可，向移动式压力容器和气瓶充装燃气；
（四）法律、法规禁止的其他行为。
禁止行为 · 「燃气汽车加气站除应当遵守本条例第二十三条的规定外，还不得有下列行为：」
-/
def check_1132a22bf4fd_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1132a22bf4fd_29 (x1 x2 x3 x4 : Bool) :
    check_1132a22bf4fd_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1132a22bf4fd_29, and_assoc]
example : (check_1132a22bf4fd_29 false false false false, check_1132a22bf4fd_29 false false false true, check_1132a22bf4fd_29 true false false false) =
    (false, true, true) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第三十四条　燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起三个工作日内予以答复。
燃气用户有权就供气质量、收费价格、服务质量等事项向县级以上人民政府燃气管理、价格主管、市场监管部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理，并将处理情况告知投诉人。
工作日数余量 · 「自收到查询申请之日起三个工作日内」
-/
def check_1132a22bf4fd_34 := remaining .workday 3
theorem rule_1132a22bf4fd_34 (used : Nat) :
    (∃ r : Int, check_1132a22bf4fd_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1132a22bf4fd_34 .workday 2, check_1132a22bf4fd_34 .workday 3, check_1132a22bf4fd_34 .workday 4, check_1132a22bf4fd_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第五十五条　违反本条例第三十五条第一款第八项、第九项、第十项规定的，由县级以上人民政府燃气管理部门责令限期改正；逾期不改正的，对单位处一万元以上十万元以下罚款，对个人处一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1132a22bf4fd_55 := inBand 1000000 10000000
theorem rule_1132a22bf4fd_55 (fen : Nat) :
    check_1132a22bf4fd_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1132a22bf4fd_55 999999, check_1132a22bf4fd_55 1000000, check_1132a22bf4fd_55 10000000, check_1132a22bf4fd_55 10000001) =
    (false, true, true, false) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第五十六条　违反本条例第四十五条规定，建设工程施工范围内有地下燃气管线等重要燃气设施，建设单位未会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，或者建设单位、施工单位未采取相应的安全保护措施的，由县级以上人民政府燃气管理部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1132a22bf4fd_56 := inBand 1000000 10000000
theorem rule_1132a22bf4fd_56 (fen : Nat) :
    check_1132a22bf4fd_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1132a22bf4fd_56 999999, check_1132a22bf4fd_56 1000000, check_1132a22bf4fd_56 10000000, check_1132a22bf4fd_56 10000001) =
    (false, true, true, false) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第五十九条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_1132a22bf4fd_59 := reached 20250401
theorem rule_1132a22bf4fd_59 (d : Nat) (h : check_1132a22bf4fd_59 d) (later : Nat) (le : d ≤ later) :
    check_1132a22bf4fd_59 later := reached_later h le
example : ¬ check_1132a22bf4fd_59 20250331 ∧ check_1132a22bf4fd_59 20250401 := by
  unfold check_1132a22bf4fd_59 reached
  decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文
第二十三条　曾被授予爱国卫生荣誉称号的单位和个人，有下列情形之一的，由授予荣誉称号的机关或者上一级机关取消其爱国卫生荣誉称号：
（一）弄虚作假取得爱国卫生荣誉称号的；
（二）卫生质量下降已不符合爱国卫生荣誉称号标准的。
任一情形 · 「曾被授予爱国卫生荣誉称号的单位和个人，有下列情形之一的，由授予荣誉称号的机关或者上一级机关取消其爱国卫生荣誉称号：」
-/
def check_7c426a115fcb_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7c426a115fcb_23 (x1 x2 : Bool) :
    check_7c426a115fcb_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7c426a115fcb_23]
example : (check_7c426a115fcb_23 false false, check_7c426a115fcb_23 false true, check_7c426a115fcb_23 true false) =
    (false, true, true) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第二十二条　符合成立业主大会条件的，建设单位或者十人以上业主联名可以申请成立首次业主大会筹备组。街道办事处、乡镇人民政府应当在收到申请后三十日内组织成立首次业主大会筹备组，并自筹备组成立之日起六十日内组织召开首次业主大会会议。
首次业主大会筹备组由街道办事处、乡镇人民政府和业主、社区居（村）民委员会、建设单位的代表组成，其中业主代表人数比例不低于二分之一；业主代表的产生方式由街道办事处、乡镇人民政府征求业主意见后确定。筹备组组长由街道办事处或者乡镇人民政府的代表担任。
单位小区首次业主大会会议的筹备工作，由其所在单位发起，物业管理行政主管部门、街道办事处、社区居民委员会应当配合。
新建小区首次业主大会会议的筹备经费，由建设单位承担；单位小区首次业主大会会议的筹备经费，由所在单位承担；老旧小区、公租房小区首次业主大会会议的筹备经费，由县级人民政府承担。
日数余量 · 「三十日内」
-/
def check_f97e84ca3def_22 := remaining .day 30
theorem rule_f97e84ca3def_22 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f97e84ca3def_22 .day 29, check_f97e84ca3def_22 .day 30, check_f97e84ca3def_22 .day 31, check_f97e84ca3def_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第二十九条　业主委员会由业主大会会议依法选举产生，对其负责，受其监督，其成员应当符合下列条件：
（一）遵守国家有关法律、法规、业主公约或者管理规约、业主大会议事规则，积极履行业主义务；
（二）具有完全民事行为能力；
（三）热心公益事业，责任心强，公道正派，诚实守信，廉洁自律；
（四）具有一定的组织能力和履职时间；
对业主委员会成员，应当根据工作情况给予适当补贴。
全部条件 · 「业主委员会由业主大会会议依法选举产生，对其负责，受其监督，其成员应当符合下列条件：」
-/
def check_f97e84ca3def_29 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f97e84ca3def_29 (x1 x2 x3 x4 : Bool) :
    check_f97e84ca3def_29 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f97e84ca3def_29, and_assoc]
example : (check_f97e84ca3def_29 true true true true, check_f97e84ca3def_29 true true true false, check_f97e84ca3def_29 false true true true) =
    (true, false, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十条　业主委员会由主任、副主任及委员组成，每届任期不超过五年，可以连选连任。具体人数、任期由业主大会议事规则确定。街道办事处、乡镇人民政府应当对业主委员会成员候选人任职条件、提名进行审查。
符合条件的社区居民委员会成员可以兼任业主委员会成员。
业主委员会会议应当有过半数组成人员出席，作出的决定必须经全体组成人员半数以上同意。业主委员会作出决定后，应当自作出决定之日起三日内在物业管理区域内显著位置公告，并报社区居（村）民委员会。
日数余量 · 「自作出决定之日起三日内」
-/
def check_f97e84ca3def_30 := remaining .day 3
theorem rule_f97e84ca3def_30 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f97e84ca3def_30 .day 2, check_f97e84ca3def_30 .day 3, check_f97e84ca3def_30 .day 4, check_f97e84ca3def_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十三条　业主委员会组成人员有下列情形之一的，经业主委员会三分之一以上组成人员或者百分之二十以上的业主提议，由业主大会决定是否罢免其业主委员会组成人员职务：
（一）不履行业主委员会组成人员职责和业主义务的；
（二）利用职务谋取私利的；
（三）利用职务侵害他人合法权益的；
（四）应当罢免的其他情形。
任一情形 · 「业主委员会组成人员有下列情形之一的，经业主委员会三分之一以上组成人员或者百分之二十以上的业主提议，由业主大会决定是否罢免其业主委员会组成人员职务：」
-/
def check_f97e84ca3def_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f97e84ca3def_33 (x1 x2 x3 x4 : Bool) :
    check_f97e84ca3def_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f97e84ca3def_33, and_assoc]
example : (check_f97e84ca3def_33 false false false false, check_f97e84ca3def_33 false false false true, check_f97e84ca3def_33 true false false false) =
    (false, true, true) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十四条　业主委员会组成人员有下列情形之一的，其职务自行终止：
（一）不再具备业主身份的；
（二）丧失履行职责能力的；
（三）以书面形式向业主大会或者业主委员会提出辞职的；
（四）任职期间被追究刑事责任的；
法律、法规、业主公约或者管理规约规定的其他情形。
任一情形 · 「业主委员会组成人员有下列情形之一的，其职务自行终止：」
-/
def check_f97e84ca3def_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f97e84ca3def_34 (x1 x2 x3 x4 : Bool) :
    check_f97e84ca3def_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f97e84ca3def_34, and_assoc]
example : (check_f97e84ca3def_34 false false false false, check_f97e84ca3def_34 false false false true, check_f97e84ca3def_34 true false false false) =
    (false, true, true) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十五条　业主委员会任期届满前，应当组织召开业主大会会议，进行换届选举，并书面报告街道办事处、乡镇人民政府。逾期未换届选举的，街道办事处、乡镇人民政府应当组织召开业主大会会议进行换届选举。
业主委员会应当自换届之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物，移交给新一届业主委员会。拒不移交的，街道办事处、乡镇人民政府应当督促移交。必要时，公安机关依法协助。
业主委员会组成人员职务在任期内终止的，应当自终止之日起三日内将其保管的前款所列物品和财物移交给业主委员会。
日数余量 · 「自换届之日起十日内」
-/
def check_f97e84ca3def_35 := remaining .day 10
theorem rule_f97e84ca3def_35 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f97e84ca3def_35 .day 9, check_f97e84ca3def_35 .day 10, check_f97e84ca3def_35 .day 11, check_f97e84ca3def_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十八条　物业管理委员会应当由业主代表和街道办事处、乡镇人民政府、社区居（村）民委员会的代表组成。
物业管理委员会由七至十一人单数组成。其中业主代表不得少于二分之一，由街道办事处、乡镇人民政府在业主自荐或者推荐的基础上确定。物业管理委员会主任由街道办事处、乡镇人民政府或者社区居（村）民委员会的代表担任。
街道办事处、乡镇人民政府应当自物业管理委员会成立之日起十个工作日内将成员名单在物业管理区域内显著位置公布。
物业管理委员会具体工作办法，由省物业管理行政主管部门制定。
工作日数余量 · 「自物业管理委员会成立之日起十个工作日内」
-/
def check_f97e84ca3def_38 := remaining .workday 10
theorem rule_f97e84ca3def_38 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f97e84ca3def_38 .workday 9, check_f97e84ca3def_38 .workday 10, check_f97e84ca3def_38 .workday 11, check_f97e84ca3def_38 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第五十条　物业服务企业应当自物业交接后三十日内，向物业所在地县（市、区）人民政府物业管理行政主管部门办理备案手续。
承接查验资料属于全体业主所有，物业服务企业应当建立档案，妥善保管，业主有权免费查询。
物业服务合同终止的，原物业服务企业应当及时将物业承接查验档案向业主委员会移交完毕。
日数余量 · 「三十日内」
-/
def check_f97e84ca3def_50 := remaining .day 30
theorem rule_f97e84ca3def_50 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f97e84ca3def_50 .day 29, check_f97e84ca3def_50 .day 30, check_f97e84ca3def_50 .day 31, check_f97e84ca3def_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第五十三条　业主大会选聘物业服务企业的，业主委员会应当与物业服务企业签订物业服务合同。鼓励业主大会采用招投标方式选聘物业服务企业。
物业服务合同应当对物业服务事项、服务标准、服务费用、收费方式、双方的权利义务、物业管理用房、专项维修资金的使用、合同期限、违约责任等内容进行约定。
物业服务企业应当自物业服务合同签订之日起十五日内，将服务合同报送物业所在地县（市、区）人民政府物业管理行政主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_f97e84ca3def_53 := remaining .day 15
theorem rule_f97e84ca3def_53 (used : Nat) :
    (∃ r : Int, check_f97e84ca3def_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f97e84ca3def_53 .day 14, check_f97e84ca3def_53 .day 15, check_f97e84ca3def_53 .day 16, check_f97e84ca3def_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十三条　违反本条例第十五条规定，专业经营单位拒不接收或者拒不履行承担运行、维修和更新责任的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期不改正的，处三十万元以上一百万元以下罚款。
罚款区间 · 「三十万元以上一百万元以下罚款」
-/
def check_f97e84ca3def_83 := inBand 30000000 100000000
theorem rule_f97e84ca3def_83 (fen : Nat) :
    check_f97e84ca3def_83 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 70000000 :=
  offset_iff 30000000 100000000 fen (by decide)
example : (check_f97e84ca3def_83 29999999, check_f97e84ca3def_83 30000000, check_f97e84ca3def_83 100000000, check_f97e84ca3def_83 100000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十四条　违反本条例第二十一条、第二十二条第四款规定，未及时报送文件资料、建设单位不提供筹备费用的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_f97e84ca3def_84 := inBand 5000000 15000000
theorem rule_f97e84ca3def_84 (fen : Nat) :
    check_f97e84ca3def_84 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_f97e84ca3def_84 4999999, check_f97e84ca3def_84 5000000, check_f97e84ca3def_84 15000000, check_f97e84ca3def_84 15000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十五条　违反本条例第四十二条第一款规定，物业服务企业擅自利用或者擅自允许他人利用物业共用部位、共用设备设施进行广告、宣传和经营等活动，擅自设置或者擅自允许他人设置营业摊点的，由县级以上人民政府物业管理行政主管部门责令限期改正，给予警告，处五万元以上二十万元以下罚款。
违反本条例第四十二条第二款规定，物业服务企业泄露业主信息或者对业主进行骚扰、恐吓、打击报复或者采取暴力行为的，由公安机关按照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_f97e84ca3def_85 := inBand 5000000 20000000
theorem rule_f97e84ca3def_85 (fen : Nat) :
    check_f97e84ca3def_85 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f97e84ca3def_85 4999999, check_f97e84ca3def_85 5000000, check_f97e84ca3def_85 20000000, check_f97e84ca3def_85 20000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十六条　违反本条例第四十三条规定，物业服务企业未在物业管理区域显著位置公示有关信息的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f97e84ca3def_86 := inBand 1000000 3000000
theorem rule_f97e84ca3def_86 (fen : Nat) :
    check_f97e84ca3def_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f97e84ca3def_86 999999, check_f97e84ca3def_86 1000000, check_f97e84ca3def_86 3000000, check_f97e84ca3def_86 3000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十七条　违反本条例第五十六条第一款规定，物业服务企业未按照规定办理移交手续的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期不改正的，处二十万元罚款；物业服务企业未按照约定时间提前撤出物业管理区域的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
违反本条例第五十六条第二款规定，原物业服务企业未在规定时间内退出物业管理区域的，县级以上人民政府物业管理行政主管部门自规定时间届满次日起对其处以每日一万元罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f97e84ca3def_87 := inBand 5000000 10000000
theorem rule_f97e84ca3def_87 (fen : Nat) :
    check_f97e84ca3def_87 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f97e84ca3def_87 4999999, check_f97e84ca3def_87 5000000, check_f97e84ca3def_87 10000000, check_f97e84ca3def_87 10000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十八条　违反本条例第六十条第一款第一项规定，损坏房屋承重结构、主体结构的，由县级以上人民政府住房城乡建设行政主管部门责令限期改正，处五万元以上十万元以下罚款；造成他人损失，应当依法赔偿。
违反本条例第六十条第一款第二项规定，侵占、损坏共用部位、共用设施设备的，由县级以上人民政府物业管理行政主管部门或者其他依法行使监督管理权的部门，责令限期改正，恢复原状，并对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万以下罚款。
违反本条例第六十条第一款第四项规定，违法搭建建筑物、构筑物、障碍物的，由县级以上人民政府城市管理执法部门责令限期拆除，视情节轻重，可以处二千元以上二万元以下罚款；逾期未拆除的，人民政府城市管理执法部门可以申请所在地县级以上人民政府组织强制拆除。
违反本条例第六十条第一款其他禁止行为规定的，由依法行使监督管理权的部门依照相关法律法规给予行政处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f97e84ca3def_88 := inBand 5000000 10000000
theorem rule_f97e84ca3def_88 (fen : Nat) :
    check_f97e84ca3def_88 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f97e84ca3def_88 4999999, check_f97e84ca3def_88 5000000, check_f97e84ca3def_88 10000000, check_f97e84ca3def_88 10000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第八十九条　违反本条例第六十一条第一款规定，在物业管理区域内饲养烈性犬和大型犬的，由公安机关或者具有城市管理行政执法权的部门没收犬只，并处五千元以上一万元以下罚款。
违反本条例第六十一条第二款规定，携犬出户未束犬链牵引的，由具有城市管理行政执法权的部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f97e84ca3def_89 := inBand 500000 1000000
theorem rule_f97e84ca3def_89 (fen : Nat) :
    check_f97e84ca3def_89 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f97e84ca3def_89 499999, check_f97e84ca3def_89 500000, check_f97e84ca3def_89 1000000, check_f97e84ca3def_89 1000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第九十条　违反本条例第六十二条规定，物业服务企业发现电梯存在性能故障或者其他安全隐患，未立即采取措施，致使乘客滞留电梯轿厢，情节严重的，由县级以上人民政府特种设备安全监督管理部门处五千元以上一万元以下罚款。电梯维护保养单位接到通知后，未及时抢修导致电梯事故的，由县级以上人民政府特种设备安全监督管理部门处五万元以上二十万元以下罚款。电梯达到安全技术规范规定的报废条件，物业服务企业未及时公示并报告业主，未积极协调办理报废事宜的，由县级以上人民政府特种设备安全监督管理部门责令立即改正，并处一万元以上五万元以下罚款。因电梯事故给他人造成人身、财产损害的，应当承担相应的法律责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f97e84ca3def_90 := inBand 500000 1000000
theorem rule_f97e84ca3def_90 (fen : Nat) :
    check_f97e84ca3def_90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f97e84ca3def_90 499999, check_f97e84ca3def_90 500000, check_f97e84ca3def_90 1000000, check_f97e84ca3def_90 1000001) =
    (false, true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第九十三条　县级以上人民政府发展改革、公安、财政、环保、城乡规划、城乡建设、城市管理、工商、人防、质监等有关行政主管部门工作人员有下列情形之一的，依法给予行政处分：
（一）未按照本条例规定履行监督检查、审核查验职责的；
（二）发现违法行为或者接到投诉、举报后不及时处理的；
（三）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「县级以上人民政府发展改革、公安、财政、环保、城乡规划、城乡建设、城市管理、工商、人防、质监等有关行政主管部门工作人员有下列情形之一的，依法给予行政处分：」
-/
def check_f97e84ca3def_93 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f97e84ca3def_93 (x1 x2 x3 : Bool) :
    check_f97e84ca3def_93 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f97e84ca3def_93, and_assoc]
example : (check_f97e84ca3def_93 false false false, check_f97e84ca3def_93 false false true, check_f97e84ca3def_93 true false false) =
    (false, true, true) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第三十八条　电信业务经营者对电信用户提出的投诉，应当在五个工作日内作出处理并答复用户。电信业务经营者五个工作日内未处理并答复的，或者用户对处理结果、答复不满意的，可以向电信管理机构提出申诉，申诉受理机构应当在收到申诉后十五日内将处理情况告知申诉人；情况复杂的，经单位负责人批准，可以依法延长时限。
日数余量 · 「十五日内」
-/
def check_c2668f00ea28_38 := remaining .day 15
theorem rule_c2668f00ea28_38 (used : Nat) :
    (∃ r : Int, check_c2668f00ea28_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c2668f00ea28_38 .day 14, check_c2668f00ea28_38 .day 15, check_c2668f00ea28_38 .day 16, check_c2668f00ea28_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第三十九条　电信业务经营者和互联网信息服务提供者不得有下列行为：
（一）未经用户同意提供超出约定范围的电信服务；
（二）无正当理由拒绝、拖延、推诿和中止对用户的服务；
（三）对服务内容作出虚假或者引人误解的宣传；
（四）欺骗、误导或者强迫用户使用自己提供的服务；
（五）伪造、修改用户使用电信业务的相关记录及计费数据；
（六）未明示并经用户同意，以电信业务经营者的名义擅自向用户代收、代扣第三方服务费用。
禁止行为 · 「电信业务经营者和互联网信息服务提供者不得有下列行为：」
-/
def check_c2668f00ea28_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c2668f00ea28_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c2668f00ea28_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c2668f00ea28_39, and_assoc]
example : (check_c2668f00ea28_39 false false false false false false, check_c2668f00ea28_39 false false false false false true, check_c2668f00ea28_39 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第四十九条　在电信基础设施安全保护区内禁止下列行为：
（一）擅自新建、改建、扩建建筑物或者构筑物；
（二）擅自挖沙、取土、堆土、采石、钻探、打桩、挖沟；
（三）倾倒垃圾、矿渣或者腐蚀性化学物品，修建粪池、牲畜圈、沼气池等；
（四）烧荒、爆破、堆放易燃易爆物品；
（五）法律、行政法规禁止的其他行为。
禁止行为 · 「在电信基础设施安全保护区内禁止下列行为：」
-/
def check_c2668f00ea28_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c2668f00ea28_49 (x1 x2 x3 x4 x5 : Bool) :
    check_c2668f00ea28_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c2668f00ea28_49, and_assoc]
example : (check_c2668f00ea28_49 false false false false false, check_c2668f00ea28_49 false false false false true, check_c2668f00ea28_49 true false false false false) =
    (false, true, true) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十条　禁止下列危害电信基础设施安全的行为：
（一）侵占、盗窃、损毁电信基础设施；
（二）干扰或者中断电信基础设施正常运行；
（三）接入电信供电系统取电或者中断电信设施电力供应；
（四）擅自攀爬通信铁塔、杆路、基站、拉线或者进入地下电信管道、通道；
（五）其他危害电信基础设施安全的行为。
禁止行为 · 「禁止下列危害电信基础设施安全的行为：」
-/
def check_c2668f00ea28_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c2668f00ea28_50 (x1 x2 x3 x4 x5 : Bool) :
    check_c2668f00ea28_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c2668f00ea28_50, and_assoc]
example : (check_c2668f00ea28_50 false false false false false, check_c2668f00ea28_50 false false false false true, check_c2668f00ea28_50 true false false false false) =
    (false, true, true) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十五条　违反本条例第十九条第一款规定，电磁辐射强度超过国家规定标准的，由县级以上生态环境部门责令改正；拒不改正的，处一万元以上五万元以下罚款；需要拆除的责令限期拆除，拒不执行的予以强制拆除。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c2668f00ea28_55 := inBand 1000000 5000000
theorem rule_c2668f00ea28_55 (fen : Nat) :
    check_c2668f00ea28_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c2668f00ea28_55 999999, check_c2668f00ea28_55 1000000, check_c2668f00ea28_55 5000000, check_c2668f00ea28_55 5000001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十六条　违反本条例第二十二条第二款规定，电信业务经营者向未依法获得电信业务许可或者办理备案的单位和个人提供用于经营电信业务的电信资源、公共网络基础设施，或者提供公共数据传送、接入服务的，由省电信管理机构责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c2668f00ea28_56 := inBand 2000000 10000000
theorem rule_c2668f00ea28_56 (fen : Nat) :
    check_c2668f00ea28_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c2668f00ea28_56 1999999, check_c2668f00ea28_56 2000000, check_c2668f00ea28_56 10000000, check_c2668f00ea28_56 10000001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十七条　违反本条例第二十八条第二款规定，由省电信管理机构责令改正；拒不改正的，对民用建筑开发者或者所有者、电信业务经营者分别处二十万元以上一百万元以下罚款。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def check_c2668f00ea28_57 := inBand 20000000 100000000
theorem rule_c2668f00ea28_57 (fen : Nat) :
    check_c2668f00ea28_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_c2668f00ea28_57 19999999, check_c2668f00ea28_57 20000000, check_c2668f00ea28_57 100000000, check_c2668f00ea28_57 100000001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十八条　违反本条例第三十九条规定，由省电信管理机构责令改正，并向电信用户赔偿损失；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c2668f00ea28_58 := inBand 2000000 10000000
theorem rule_c2668f00ea28_58 (fen : Nat) :
    check_c2668f00ea28_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c2668f00ea28_58 1999999, check_c2668f00ea28_58 2000000, check_c2668f00ea28_58 10000000, check_c2668f00ea28_58 10000001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第五十九条　违反本条例第四十八条第二款规定，破坏或者擅自涂改、挪动警示标识的，由省电信管理机构处二千元以上五千元以下罚款；造成损坏的，依法予以赔偿。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c2668f00ea28_59 := inBand 200000 500000
theorem rule_c2668f00ea28_59 (fen : Nat) :
    check_c2668f00ea28_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c2668f00ea28_59 199999, check_c2668f00ea28_59 200000, check_c2668f00ea28_59 500000, check_c2668f00ea28_59 500001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第六十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_c2668f00ea28_63 := reached 20210101
theorem rule_c2668f00ea28_63 (d : Nat) (h : check_c2668f00ea28_63 d) (later : Nat) (le : d ≤ later) :
    check_c2668f00ea28_63 later := reached_later h le
example : ¬ check_c2668f00ea28_63 20201231 ∧ check_c2668f00ea28_63 20210101 := by
  unfold check_c2668f00ea28_63 reached
  decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文
第五十四条　违反本条例规定，无种畜禽生产经营许可证或者违反种畜禽生产经营许可证规定生产经营，或者伪造、变造、转让、租借种畜禽生产经营许可证的，由县级以上人民政府农业农村主管部门责令停止违法行为，收缴伪造、变造的种畜禽生产经营许可证，没收种畜禽、商品代仔畜、雏禽和违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，并处三千元以上三万元以下罚款。违反种畜禽生产经营许可证的规定生产经营或者转让、租借种畜禽生产经营许可证，情节严重的，并处吊销种畜禽生产经营许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f4d2cdaac189_54 := inBand 300000 3000000
theorem rule_f4d2cdaac189_54 (fen : Nat) :
    check_f4d2cdaac189_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f4d2cdaac189_54 299999, check_f4d2cdaac189_54 300000, check_f4d2cdaac189_54 3000000, check_f4d2cdaac189_54 3000001) =
    (false, true, true, false) := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文
第五十三条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_2b4ffb3c0643_53 := reached 20220701
theorem rule_2b4ffb3c0643_53 (d : Nat) (h : check_2b4ffb3c0643_53 d) (later : Nat) (le : d ≤ later) :
    check_2b4ffb3c0643_53 later := reached_later h le
example : ¬ check_2b4ffb3c0643_53 20220630 ∧ check_2b4ffb3c0643_53 20220701 := by
  unfold check_2b4ffb3c0643_53 reached
  decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第四十二条　据以认定信用主体失信状态的具体行为被有关国家机关撤销的，原社会信用信息提供单位应当撤销并及时向社会信用信息归集单位和使用单位共享更新信息，相关单位应当在收到更新信息之日起一个工作日内撤销该失信信息。
工作日数余量 · 「一个工作日内」
-/
def check_d26d6050f7b1_42 := remaining .workday 1
theorem rule_d26d6050f7b1_42 (used : Nat) :
    (∃ r : Int, check_d26d6050f7b1_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_d26d6050f7b1_42 .workday 0, check_d26d6050f7b1_42 .workday 1, check_d26d6050f7b1_42 .workday 2, check_d26d6050f7b1_42 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第六十七条　违反本条例规定，信用服务机构、金融机构、行业协会商会、其他企业事业单位及其工作人员，有下列行为之一的,由县级以上社会信用工作主管部门或者法律、行政法规规定的部门责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上三十万元以下罚款；对个人并处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违法采集、归集社会信用信息；
（二）违法获取或者出售社会信用信息；
（三）篡改、虚构、泄露社会信用信息；
（四）未按照规定对异议信息进行核查和处理；
（五）未经许可或者授权查询个人隐私、商业秘密等信息；
（六）拒绝、阻碍社会信用工作主管部门检查、调查或者不如实提供有关文件、资料；
（七）侵害信用主体合法权益的其他行为。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d26d6050f7b1_67 := inBand 5000000 10000000
theorem rule_d26d6050f7b1_67 (fen : Nat) :
    check_d26d6050f7b1_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d26d6050f7b1_67 4999999, check_d26d6050f7b1_67 5000000, check_d26d6050f7b1_67 10000000, check_d26d6050f7b1_67 10000001) =
    (false, true, true, false) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第六十八条　信用主体违背信用承诺取得行政许可的，由行政许可机关处一百万元以上二百万元以下罚款。
信用主体违背信用承诺获取非法收益的，由县级以上社会信用工作主管部门没收非法收益，并处非法收益三至五倍的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百万元以上二百万元以下罚款」
-/
def check_d26d6050f7b1_68 := inBand 100000000 200000000
theorem rule_d26d6050f7b1_68 (fen : Nat) :
    check_d26d6050f7b1_68 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (check_d26d6050f7b1_68 99999999, check_d26d6050f7b1_68 100000000, check_d26d6050f7b1_68 200000000, check_d26d6050f7b1_68 200000001) =
    (false, true, true, false) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第七十条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_d26d6050f7b1_70 := reached 20200501
theorem rule_d26d6050f7b1_70 (d : Nat) (h : check_d26d6050f7b1_70 d) (later : Nat) (le : d ≤ later) :
    check_d26d6050f7b1_70 later := reached_later h le
example : ¬ check_d26d6050f7b1_70 20200430 ∧ check_d26d6050f7b1_70 20200501 := by
  unfold check_d26d6050f7b1_70 reached
  decide

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文
第七十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_414b8e932f98_75 := reached 20251201
theorem rule_414b8e932f98_75 (d : Nat) (h : check_414b8e932f98_75 d) (later : Nat) (le : d ≤ later) :
    check_414b8e932f98_75 later := reached_later h le
example : ¬ check_414b8e932f98_75 20251130 ∧ check_414b8e932f98_75 20251201 := by
  unfold check_414b8e932f98_75 reached
  decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文
第九条　有下列情形之一的，应当从重处罚：
（一）组织、胁迫、诱骗、教唆他人赌博的；
（二）多次赌博的；
（三）赌博数额巨大的；
（四）经批评教育仍不改正或经处罚后再次赌博的；
（五）在公共场所赌博的；
（六）国家工作人员赌博的。
任一情形 · 「有下列情形之一的，应当从重处罚：」
-/
def check_0c0869e07a9b_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0c0869e07a9b_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c0869e07a9b_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0c0869e07a9b_9, and_assoc]
example : (check_0c0869e07a9b_9 false false false false false false, check_0c0869e07a9b_9 false false false false false true, check_0c0869e07a9b_9 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文
第十条　有下列情形之一的，可以从轻、减轻或者不予处罚，不予处罚的，应当给予批评教育：
（一）初次参加赌博，且个人参赌数额较小的；
（二）被胁迫、诱骗、教唆参加赌博的；
（三）主动坦白交代赌博行为，确有悔改表现的；
（四）检举揭发他人赌博违法犯罪活动，有立功表现的。
任一情形 · 「有下列情形之一的，可以从轻、减轻或者不予处罚，不予处罚的，应当给予批评教育：」
-/
def check_0c0869e07a9b_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c0869e07a9b_10 (x1 x2 x3 x4 : Bool) :
    check_0c0869e07a9b_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c0869e07a9b_10, and_assoc]
example : (check_0c0869e07a9b_10 false false false false, check_0c0869e07a9b_10 false false false true, check_0c0869e07a9b_10 true false false false) =
    (false, true, true) := by decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文
第八条　符合法定生育条件妊娠十四周以上的妇女，不得人工终止妊娠，有下列情形之一的除外：
(一)胎儿患严重遗传性疾病的；
(二)胎儿有严重缺陷的；
(三)患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的；
(四)离异、丧偶要求终止妊娠的。
有前款第(一)、(二)、(三)项情形之一的，应当提供具有开展产前诊断资格的医疗保健机构出具的医学诊断结果；有第(四)项情形的，应当提供离婚、配偶死亡证明。
有本条第一款第(三)项情形需要紧急人工终止妊娠的，实施终止妊娠手术的医疗保健机构可以根据诊断结果及时实施手术，并在手术后三日内向其所在地县级卫生健康行政部门报告。
日数余量 · 「三日内」
-/
def check_009fc2d4fca4_8 := remaining .day 3
theorem rule_009fc2d4fca4_8 (used : Nat) :
    (∃ r : Int, check_009fc2d4fca4_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_009fc2d4fca4_8 .day 2, check_009fc2d4fca4_8 .day 3, check_009fc2d4fca4_8 .day 4, check_009fc2d4fca4_8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文
第十六条　违反本条例规定，购置具有鉴定胎儿性别功能设备的，由县级以上卫生健康行政部门依据职权责令改正，可以并处五百元以上一千元以下罚款。
违反本条例规定，为他人进行非医学需要胎儿性别鉴定或者选择性别人工终止妊娠的，由县级以上卫生健康行政部门依据职权责令改正，给予警告，没收违法所得和器械；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下罚款；情节严重的，由原发证机构吊销执业证书；构成犯罪的依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_009fc2d4fca4_16 := inBand 50000 100000
theorem rule_009fc2d4fca4_16 (fen : Nat) :
    check_009fc2d4fca4_16 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_009fc2d4fca4_16 49999, check_009fc2d4fca4_16 50000, check_009fc2d4fca4_16 100000, check_009fc2d4fca4_16 100001) =
    (false, true, true, false) := by decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文
第十八条　违反本条例规定，组织、介绍妊娠十四周以上的妇女非法进行胎儿性别鉴定或者施行选择性别人工终止妊娠手术的，由县级以上卫生健康行政部门处以五千元以上一万元以下罚款，有违法所得的，没收违法所得；行为人属国家工作人员的，由监察机关或者其所在单位给予处分。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_009fc2d4fca4_18 := inBand 500000 1000000
theorem rule_009fc2d4fca4_18 (fen : Nat) :
    check_009fc2d4fca4_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_009fc2d4fca4_18 499999, check_009fc2d4fca4_18 500000, check_009fc2d4fca4_18 1000000, check_009fc2d4fca4_18 1000001) =
    (false, true, true, false) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第二十三条　禁止吸食、注射毒品后驾驶机动车、船舶、轨道交通工具、航空器等运载工具。
已经取得前款所述运载工具驾驶证照的人员，有下列情形之一的，其驾驶证照由原发证机关依法处理：
（一）吸食或者注射毒品后驾驶运载工具被查获的；
（二）正在执行社区戒毒、社区康复或者强制隔离戒毒措施的；
（三）长期服用依赖性精神药品成瘾尚未戒除的。
任一情形 · 「已经取得前款所述运载工具驾驶证照的人员，有下列情形之一的，其驾驶证照由原发证机关依法处理：」
-/
def check_cfdbd5f9f651_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cfdbd5f9f651_23 (x1 x2 x3 : Bool) :
    check_cfdbd5f9f651_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cfdbd5f9f651_23, and_assoc]
example : (check_cfdbd5f9f651_23 false false false, check_cfdbd5f9f651_23 false false true, check_cfdbd5f9f651_23 true false false) =
    (false, true, true) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第四十六条　违反本条例第十六条规定，娱乐场所和旅馆、洗浴、酒吧、会所、茶馆、互联网上网服务等场所的经营者、管理者有下列行为之一的，由公安机关责令改正，给予警告；拒不改正的，处二千元以上一万元以下的罚款：
（一）未在显著位置张贴或者摆放禁毒宣传品的；
（二）未对本场所从业人员进行禁毒宣传教育培训的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_cfdbd5f9f651_46 := inBand 200000 1000000
theorem rule_cfdbd5f9f651_46 (fen : Nat) :
    check_cfdbd5f9f651_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cfdbd5f9f651_46 199999, check_cfdbd5f9f651_46 200000, check_cfdbd5f9f651_46 1000000, check_cfdbd5f9f651_46 1000001) =
    (false, true, true, false) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第四十七条　违反本条例第二十条、第二十二条规定，有下列行为之一未向公安机关报告的，由公安机关给予警告或者通报批评；情节严重的，处一万元以上五万元以下罚款：
（一）邮政、快递、物流企业发现邮寄、夹带疑似毒品或者非法寄递麻醉药品、精神药品和易制毒化学品的；
（二）物业服务企业发现管理区域的房屋内有涉毒行为的；
（三）汽车租赁企业发现承租人有涉毒行为的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cfdbd5f9f651_47 := inBand 1000000 5000000
theorem rule_cfdbd5f9f651_47 (fen : Nat) :
    check_cfdbd5f9f651_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cfdbd5f9f651_47 999999, check_cfdbd5f9f651_47 1000000, check_cfdbd5f9f651_47 5000000, check_cfdbd5f9f651_47 5000001) =
    (false, true, true, false) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第四十八条　违反本条例第二十一条规定，娱乐场所和旅馆、洗浴、酒吧、会所、茶馆、互联网上网服务等场所及其从业人员，为进入本场所人员实施毒品违法犯罪行为提供条件，尚不构成犯罪的，由公安机关没收违法所得和非法财物，责令停业三个月至六个月；情节严重的，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款，对娱乐场所由原发证机关依法吊销娱乐经营许可证；构成犯罪的，依法追究刑事责任。
前款所列场所发现本场所内有涉毒行为，未按照规定报告的，由公安机关依据法定职权责令改正，给予警告；情节严重的，责令停业一个月至三个月。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_cfdbd5f9f651_48 := inBand 1000000 2000000
theorem rule_cfdbd5f9f651_48 (fen : Nat) :
    check_cfdbd5f9f651_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_cfdbd5f9f651_48 999999, check_cfdbd5f9f651_48 1000000, check_cfdbd5f9f651_48 2000000, check_cfdbd5f9f651_48 2000001) =
    (false, true, true, false) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第五十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_cfdbd5f9f651_52 := reached 20220101
theorem rule_cfdbd5f9f651_52 (d : Nat) (h : check_cfdbd5f9f651_52 d) (later : Nat) (le : d ≤ later) :
    check_cfdbd5f9f651_52 later := reached_later h le
example : ¬ check_cfdbd5f9f651_52 20211231 ∧ check_cfdbd5f9f651_52 20220101 := by
  unfold check_cfdbd5f9f651_52 reached
  decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文
第四十八条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_beedab703199_48 := reached 20220901
theorem rule_beedab703199_48 (d : Nat) (h : check_beedab703199_48 d) (later : Nat) (le : d ≤ later) :
    check_beedab703199_48 later := reached_later h le
example : ¬ check_beedab703199_48 20220831 ∧ check_beedab703199_48 20220901 := by
  unfold check_beedab703199_48 reached
  decide

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文
第六十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_0ff8642d12ef_65 := reached 20251201
theorem rule_0ff8642d12ef_65 (d : Nat) (h : check_0ff8642d12ef_65 d) (later : Nat) (le : d ≤ later) :
    check_0ff8642d12ef_65 later := reached_later h le
example : ¬ check_0ff8642d12ef_65 20251130 ∧ check_0ff8642d12ef_65 20251201 := by
  unfold check_0ff8642d12ef_65 reached
  decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第二十三条　有下列情形之一的，统计调查对象有权拒绝统计调查：
（一）统计调查项目及其统计调查制度未经批准或者虽经批准但未依法公布的；
（二）统计调查表未标明法定标志或者法定标志不完整的；
（三）统计调查表超过有效期限的；
（四）现场调查时，统计人员未出示统计机构或者有关部门颁发的工作证件的。
任一情形 · 「有下列情形之一的，统计调查对象有权拒绝统计调查：」
-/
def check_13b32714f667_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13b32714f667_23 (x1 x2 x3 x4 : Bool) :
    check_13b32714f667_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13b32714f667_23, and_assoc]
example : (check_13b32714f667_23 false false false false, check_13b32714f667_23 false false false true, check_13b32714f667_23 true false false false) =
    (false, true, true) := by decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第二十七条　县级以上人民政府统计机构应当根据行政部门登记、管理信息以及相关资料，对符合国家统计调查制度要求，需纳入统计调查但拒绝纳入的统计调查对象发出统计义务告知书。
统计调查对象应当在收到告知书之日起三十日内主动向所在辖区人民政府统计机构申报纳入统计调查。
日数余量 · 「三十日内」
-/
def check_13b32714f667_27 := remaining .day 30
theorem rule_13b32714f667_27 (used : Nat) :
    (∃ r : Int, check_13b32714f667_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_13b32714f667_27 .day 29, check_13b32714f667_27 .day 30, check_13b32714f667_27 .day 31, check_13b32714f667_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第四十五条　违反本条例第二十七条规定，国家机关、企业事业单位和其他组织等统计调查对象未按规定申报纳入统计调查的，由县级以上人民政府统计机构责令改正；拒不改正的，予以通报，其负有责任的领导人员和直接责任人员属于公职人员的，由任免机关或者监察机关依法给予处分，对企业事业单位和其他组织给予警告，可以并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_13b32714f667_45 := inBand 100000 1000000
theorem rule_13b32714f667_45 (fen : Nat) :
    check_13b32714f667_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_13b32714f667_45 99999, check_13b32714f667_45 100000, check_13b32714f667_45 1000000, check_13b32714f667_45 1000001) =
    (false, true, true, false) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文
第三十七条　违反本条例第十四条规定，设计单位未按照绿色建筑等级和标准进行设计，或者选用不符合绿色建筑标准要求的材料、构件、设备的，由县级以上人民政府住房城乡建设主管部门责令改正，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_9e22f5844bb1_37 := inBand 10000000 30000000
theorem rule_9e22f5844bb1_37 (fen : Nat) :
    check_9e22f5844bb1_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9e22f5844bb1_37 9999999, check_9e22f5844bb1_37 10000000, check_9e22f5844bb1_37 30000000, check_9e22f5844bb1_37 30000001) =
    (false, true, true, false) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文
第四十条　违反本条例第十七条规定，监理单位未按照施工图设计文件和绿色建筑标准要求实施监理的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_9e22f5844bb1_40 := inBand 10000000 30000000
theorem rule_9e22f5844bb1_40 (fen : Nat) :
    check_9e22f5844bb1_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9e22f5844bb1_40 9999999, check_9e22f5844bb1_40 10000000, check_9e22f5844bb1_40 30000000, check_9e22f5844bb1_40 30000001) =
    (false, true, true, false) := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文
第四十六条　省、设区的市网信部门应当建立健全网络安全投诉、举报制度，建立投诉举报平台，公开投诉举报电话，接受社会各界对危害网络安全行为的投诉举报。对属于本部门职权范围内的，应当在三十日内办结并答复；情况复杂的，经单位负责人同意可以延长三十日。对不属于本部门职权范围内的投诉举报，应当在三日内转有关部门办理。有关部门应当在上述时间内办结并答复投诉人、举报人，并向网信部门反馈办理结果。
网信部门及其他有关部门应当为投诉人、举报人保密,保护投诉人、举报人的合法权益。
日数余量 · 「三十日内」
-/
def check_01a0511e2fc0_46 := remaining .day 30
theorem rule_01a0511e2fc0_46 (used : Nat) :
    (∃ r : Int, check_01a0511e2fc0_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01a0511e2fc0_46 .day 29, check_01a0511e2fc0_46 .day 30, check_01a0511e2fc0_46 .day 31, check_01a0511e2fc0_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文
第五十条　违反本条例第二十九条第一款规定，利用网络收集、使用个人信息未依法履行告知义务，未依法取得本人或者监护人同意的，由县级以上网信部门责令改正，给予警告，没收违法所得，对违法收集、使用个人信息的应用程序，责令暂停提供服务；拒不改正的，责令终止提供服务，并处十万元以上一百万元以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
有前款规定的违法行为，情节严重或者造成严重后果的，由省网信部门责令改正，没收违法所得，并处一百万元以上五千万元以下或者上一年度营业额百分之五以下罚款；对直接负责的主管人员和其他直接责任人员处十万元以上一百万元以下罚款，并可以禁止其在五年内担任相关企业的董事、监事、高级管理人员和个人信息保护负责人。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01a0511e2fc0_50 := inBand 1000000 10000000
theorem rule_01a0511e2fc0_50 (fen : Nat) :
    check_01a0511e2fc0_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01a0511e2fc0_50 999999, check_01a0511e2fc0_50 1000000, check_01a0511e2fc0_50 10000000, check_01a0511e2fc0_50 10000001) =
    (false, true, true, false) := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文
第五十一条　违反本条例第三十条第一项至三项规定的，由县级以上网信部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
违反本条例第三十条第四项规定，发生个人信息泄露、篡改、丢失事件，未立即采取补救措施的，由县级以上网信部门责令改正，并处十万元以上一百万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；情节严重或者造成严重后果的，按照本条例第五十条第二款规定执行。未通知当事人并向设区的市级以上行业主管部门和网信、公安部门报告的，由县级以上网信部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_01a0511e2fc0_51 := inBand 10000000 100000000
theorem rule_01a0511e2fc0_51 (fen : Nat) :
    check_01a0511e2fc0_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_01a0511e2fc0_51 9999999, check_01a0511e2fc0_51 10000000, check_01a0511e2fc0_51 100000000, check_01a0511e2fc0_51 100000001) =
    (false, true, true, false) := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文
第五十三条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_01a0511e2fc0_53 := reached 20230601
theorem rule_01a0511e2fc0_53 (d : Nat) (h : check_01a0511e2fc0_53 d) (later : Nat) (le : d ≤ later) :
    check_01a0511e2fc0_53 later := reached_later h le
example : ¬ check_01a0511e2fc0_53 20230531 ∧ check_01a0511e2fc0_53 20230601 := by
  unfold check_01a0511e2fc0_53 reached
  decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文
第四十三条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_04015588d653_43 := reached 20180101
theorem rule_04015588d653_43 (d : Nat) (h : check_04015588d653_43 d) (later : Nat) (le : d ≤ later) :
    check_04015588d653_43 later := reached_later h le
example : ¬ check_04015588d653_43 20171231 ∧ check_04015588d653_43 20180101 := by
  unfold check_04015588d653_43 reached
  decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文
第二十七条　当事人对省辖市职业病诊断组的诊断有异议的，可在接到诊断书之日起30日内向省职业病诊断鉴定委员会申请鉴定；对省职业病诊断鉴定委员会作出的鉴定结论仍有异议的，还可向国家职业病诊断鉴定委员会申请重新鉴定。
日数余量 · 「30日内」
-/
def check_4b98b7353f48_27 := remaining .day 30
theorem rule_4b98b7353f48_27 (used : Nat) :
    (∃ r : Int, check_4b98b7353f48_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b98b7353f48_27 .day 29, check_4b98b7353f48_27 .day 30, check_4b98b7353f48_27 .day 31, check_4b98b7353f48_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第十九条　计划用水单位确需增加用水计划指标的，应当按照本条例第十八条规定的程序办理。
增加用水计划指标应当符合下列条件：
（一）生产经营发展需要；
（二）有相应的节水措施；
（三）水的重复利用率、用水定额达到规定的行业标准。
全部条件 · 「增加用水计划指标应当符合下列条件：」
-/
def check_4e4c26197269_19 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_4e4c26197269_19 (x1 x2 x3 : Bool) :
    check_4e4c26197269_19 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_4e4c26197269_19, and_assoc]
example : (check_4e4c26197269_19 true true true, check_4e4c26197269_19 true true false, check_4e4c26197269_19 false true true) =
    (true, false, false) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第二十条　有下列情形之一的，由下达用水计划指标的水行政主管部门提出核减方案，报同级人民政府批准，可以核减计划用水单位的用水计划指标：
（一）由于不可抗力使水资源不能满足本地区正常供水的；
（二）因停产、减产、转产或者生产工艺变化使用水量发生较大变化等确需核减用水量的。
任一情形 · 「有下列情形之一的，由下达用水计划指标的水行政主管部门提出核减方案，报同级人民政府批准，可以核减计划用水单位的用水计划指标：」
-/
def check_4e4c26197269_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4e4c26197269_20 (x1 x2 : Bool) :
    check_4e4c26197269_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4e4c26197269_20]
example : (check_4e4c26197269_20 false false, check_4e4c26197269_20 false true, check_4e4c26197269_20 true false) =
    (false, true, true) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第五十条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款：
（一）计划用水单位未按照规定做好用水记录和统计台账的；
（二）供水单位实行免费供水和包费制用水的；
（三）洗车、洗浴、高尔夫球场、人工滑雪场等特种行业用水的单位和个人，未按规定采用低耗水或者循环用水等节水技术、工艺和设备的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款：」
-/
def check_4e4c26197269_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4e4c26197269_50 (x1 x2 x3 : Bool) :
    check_4e4c26197269_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4e4c26197269_50, and_assoc]
example : (check_4e4c26197269_50 false false false, check_4e4c26197269_50 false false true, check_4e4c26197269_50 true false false) =
    (false, true, true) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第五十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款：
（一）以水为主要原料生产饮料、矿泉水、纯净水未采取节水措施或者未将生产后的尾水回收利用的；
（二）有条件使用再生水而不优先使用的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款：」
-/
def check_4e4c26197269_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4e4c26197269_52 (x1 x2 : Bool) :
    check_4e4c26197269_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4e4c26197269_52]
example : (check_4e4c26197269_52 false false, check_4e4c26197269_52 false true, check_4e4c26197269_52 true false) =
    (false, true, true) := by decide

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文
第十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b24ce65ddeb5_18 := reached 20250501
theorem rule_b24ce65ddeb5_18 (d : Nat) (h : check_b24ce65ddeb5_18 d) (later : Nat) (le : d ≤ later) :
    check_b24ce65ddeb5_18 later := reached_later h le
example : ¬ check_b24ce65ddeb5_18 20250430 ∧ check_b24ce65ddeb5_18 20250501 := by
  unfold check_b24ce65ddeb5_18 reached
  decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文
第八条　有下列情形之一的，应当确认为见义勇为：
（一）制止正在实施危害国家安全、公共安全或者扰乱公共秩序等违法犯罪行为的；
（二）制止正在实施侵害国家、集体财产或者他人人身、财产安全等违法犯罪行为的；
（三）主动抓获或者协助有关国家机关追捕犯罪嫌疑人、罪犯，并做出重要贡献的；
（四）在救人、抢险、救灾活动中表现突出的；
（五）其他应当确认为见义勇为的。
任一情形 · 「有下列情形之一的，应当确认为见义勇为：」
-/
def check_2ddc3bb664dd_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2ddc3bb664dd_8 (x1 x2 x3 x4 x5 : Bool) :
    check_2ddc3bb664dd_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2ddc3bb664dd_8, and_assoc]
example : (check_2ddc3bb664dd_8 false false false false false, check_2ddc3bb664dd_8 false false false false true, check_2ddc3bb664dd_8 true false false false false) =
    (false, true, true) := by decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文
第十三条　对拟确认为见义勇为的，评定委员会应当将见义勇为人员名单和主要事迹进行公示，公示期为七日。公示期届满无异议或者经审查异议不成立的，予以确认，并颁发见义勇为证书。
因保护见义勇为人员及其近亲属安全或者其他情况需要保密的，可以不予公示。
对不确认为见义勇为的，评定委员会应当作出不予确认的书面决定，并通知举荐人、申报人。举荐人、申报人对不予确认的书面决定有异议的，可以自收到书面决定之日起十五日内，向上一级评定委员会申请复核。上一级评定委员会应当自收到复核
申请之日起三十日内作出复核决定。
对依照前款规定作出的不予确认的复核决定仍有异议的，评定委员会不予受理。
日数余量 · 「自收到书面决定之日起十五日内」
-/
def check_2ddc3bb664dd_13 := remaining .day 15
theorem rule_2ddc3bb664dd_13 (used : Nat) :
    (∃ r : Int, check_2ddc3bb664dd_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2ddc3bb664dd_13 .day 14, check_2ddc3bb664dd_13 .day 15, check_2ddc3bb664dd_13 .day 16, check_2ddc3bb664dd_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第十二条　应聘人员有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚的；
（二）曾被开除公职的；
（三）法律法规规定不适合从事辅警工作的其他情形。
任一情形 · 「应聘人员有下列情形之一的，不得招聘为辅警：」
-/
def check_7a31d4aad759_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7a31d4aad759_12 (x1 x2 x3 : Bool) :
    check_7a31d4aad759_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7a31d4aad759_12, and_assoc]
example : (check_7a31d4aad759_12 false false false, check_7a31d4aad759_12 false false true, check_7a31d4aad759_12 true false false) =
    (false, true, true) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第三十九条　本条例自２０２１年１月１日起施行。
施行日 · 「本条例自２０２１年１月１日起施行。」
-/
def check_7a31d4aad759_39 := reached 20210101
theorem rule_7a31d4aad759_39 (d : Nat) (h : check_7a31d4aad759_39 d) (later : Nat) (le : d ≤ later) :
    check_7a31d4aad759_39 later := reached_later h le
example : ¬ check_7a31d4aad759_39 20201231 ∧ check_7a31d4aad759_39 20210101 := by
  unfold check_7a31d4aad759_39 reached
  decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第十四条　使用计量器具涉及公共利益和他人利益的，不得有下列行为：
（一）使用无检定合格印、证标记，超过检定周期的或者经检定不合格的计量器具；
（二）使用国家明令淘汰或者已失去应有准确度的计量器具；
（三）破坏计量器具准确度；
（四）弄虚作假、伪造数据；
（五）伪造或者破坏计量检定印、证标记。
禁止行为 · 「使用计量器具涉及公共利益和他人利益的，不得有下列行为：」
-/
def check_12406aee531a_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12406aee531a_14 (x1 x2 x3 x4 x5 : Bool) :
    check_12406aee531a_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12406aee531a_14, and_assoc]
example : (check_12406aee531a_14 false false false false false, check_12406aee531a_14 false false false false true, check_12406aee531a_14 true false false false false) =
    (false, true, true) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第二十四条　计量检定机构应当在计量行政主管部门授权的项目及范围内按照计量检定规程进行检定。涉及被检定单位的商业秘密的，应当为其保密。
计量检定机构接到受检计量器具后，应当在二十日内完成计量检定、校准工作，确实需要延长的，由双方协商确定。
日数余量 · 「二十日内」
-/
def check_12406aee531a_24 := remaining .day 20
theorem rule_12406aee531a_24 (used : Nat) :
    (∃ r : Int, check_12406aee531a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_12406aee531a_24 .day 19, check_12406aee531a_24 .day 20, check_12406aee531a_24 .day 21, check_12406aee531a_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第二十八条　在本省内设置的计量中介服务机构应当具备下列条件：
（一）具有独立承担民事责任能力；
（二）具有经考核合格的、足够数量的专业技术人员；
（三）具有与开展业务相适应的技术设施和工作场所；
（四）具有完善的质量管理体系。
全部条件 · 「在本省内设置的计量中介服务机构应当具备下列条件：」
-/
def check_12406aee531a_28 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_12406aee531a_28 (x1 x2 x3 x4 : Bool) :
    check_12406aee531a_28 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_12406aee531a_28, and_assoc]
example : (check_12406aee531a_28 true true true true, check_12406aee531a_28 true true true false, check_12406aee531a_28 false true true true) =
    (true, false, false) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第三十五条　计量行政主管部门在进行计量监督检查时，有权采取下列措施：
（一）询问有关当事人和证人，调查与被监督计量行为有关的活动；
（二）进入生产、经营场地和产(商)品存放地检查、按规定抽取样品；
（三）查阅、复制与被监督计量行为有关的票据、帐册、合同、凭证、文件、业务函件等资料；
（四）使用检测等技术手段取得所需的证据材料；
（五）县级以上质量技术监督部门，有权对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准的计量器具或者有其他严重质量问题的计量器具，依法予以查封或者扣押；
（六）在证据可能灭失或者以后难以取得的情况下，经质量技术监督部门负责人批准，可以先行登记保存，并应当在七日内及时作出处理，在此期间，当事人或者有关人员不得销毁或者转移证据。
日数余量 · 「七日内」
-/
def check_12406aee531a_35 := remaining .day 7
theorem rule_12406aee531a_35 (used : Nat) :
    (∃ r : Int, check_12406aee531a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_12406aee531a_35 .day 6, check_12406aee531a_35 .day 7, check_12406aee531a_35 .day 8, check_12406aee531a_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第四十条　违反本条例规定的下列行为，按照下列规定处理：
（一）属于强制检定管理的计量器具，未按照有关规定实施强制检定的，责令改正，没收违法所得，并处以每台（件）二百元以上五百元以下的罚款；
（二）未取得计量授权证书或超出授权的项目范围开展计量检定、校准的，责令停业，没收所收取的费用，并处以所收取费用一倍以上三倍以下的罚款；
（三）未取得计量认证合格证书的产品质量检验机构使用计量认证标记及编号为社会提供数据的，责令改正，没收所收取的费用，并处以所收取费用一倍以上三倍以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_12406aee531a_40 := inBand 20000 50000
theorem rule_12406aee531a_40 (fen : Nat) :
    check_12406aee531a_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_12406aee531a_40 19999, check_12406aee531a_40 20000, check_12406aee531a_40 50000, check_12406aee531a_40 50001) =
    (false, true, true, false) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第四十一条　当事人擅自处理、转移被封存、登记保存的计量器具或物品的，责令改正，处以五百元以上五千元以下罚款。其中，属于正在使用的计量器具的，视为不合格计量器具，还应依照计量法律、法规的有关规定处罚；其他计量器具或物品确认属于违法物品的，依照有关法律、法规的规定处理。
拒绝、阻碍依法进行的计量监督检查的，责令改正，给予警告，拒不改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_12406aee531a_41 := inBand 50000 500000
theorem rule_12406aee531a_41 (fen : Nat) :
    check_12406aee531a_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_12406aee531a_41 49999, check_12406aee531a_41 50000, check_12406aee531a_41 500000, check_12406aee531a_41 500001) =
    (false, true, true, false) := by decide

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文
第四十一条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_53b46cfad359_41 := reached 20260801
theorem rule_53b46cfad359_41 (d : Nat) (h : check_53b46cfad359_41 d) (later : Nat) (le : d ≤ later) :
    check_53b46cfad359_41 later := reached_later h le
example : ¬ check_53b46cfad359_41 20260731 ∧ check_53b46cfad359_41 20260801 := by
  unfold check_53b46cfad359_41 reached
  decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第四十七条　公安机关交通管理部门应当将道路交通安全技术监控设施记录的道路交通违法行为，及时告知机动车所有人或者驾驶人。
机动车未处理的道路交通违法行为记录累积达五次时，公安机关交通管理部门及其交通警察应当在十五日内书面告知机动车所有人或者驾驶人。
日数余量 · 「十五日内」
-/
def check_3964195a0ce9_47 := remaining .day 15
theorem rule_3964195a0ce9_47 (used : Nat) :
    (∃ r : Int, check_3964195a0ce9_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3964195a0ce9_47 .day 14, check_3964195a0ce9_47 .day 15, check_3964195a0ce9_47 .day 16, check_3964195a0ce9_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十条　行人、乘车人违反道路交通安全法律、法规关于道路通行规定的，处警告或者五元以上十元以下罚款。有下列第（一）项至第（四）项规定情形之一的，处二十元罚款；有下列第（五）项、第（六）项规定情形之一的，处五十元罚款：
（一）乘车人向车外抛撒物品的；
（二）乘车人影响驾驶人安全驾驶的；
（三）在车辆行驶过程中将身体部位伸出车外或者跳车的；
（四）乘坐摩托车未按规定戴安全头盔的；
（五）跨越、倚坐道路隔离设施或在车行道内兜售、发送物品的；
（六）违反规定进入高速公路、城市快速路或者其他封闭的机动车专用道的。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_3964195a0ce9_50 := inBand 500 1000
theorem rule_3964195a0ce9_50 (fen : Nat) :
    check_3964195a0ce9_50 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_3964195a0ce9_50 499, check_3964195a0ce9_50 500, check_3964195a0ce9_50 1000, check_3964195a0ce9_50 1001) =
    (false, true, true, false) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十三条　驾驶机动车有下列情形之一的，处一百元罚款：
（一）违反分道行驶规定的；
（二）未按照交通标志、标线指示或者交通警察指挥行驶的；
（三）违反倒车规定的；
（四）违反牵引挂车规定的；
（五）违反依次交替通行规定的；
（六）违反试车规定的；
（七）违反灯光使用规定的；
（八）违反故障机动车牵引规定的；
（九）向道路上抛撒物品的。
任一情形 · 「驾驶机动车有下列情形之一的，处一百元罚款：」
-/
def check_3964195a0ce9_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3964195a0ce9_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3964195a0ce9_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3964195a0ce9_53, and_assoc]
example : (check_3964195a0ce9_53 false false false false false false false false false, check_3964195a0ce9_53 false false false false false false false false true, check_3964195a0ce9_53 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十四条　机动车载人、载物有下列情形之一的，处一百元罚款：
（一）非公路客运车辆载人超过核定人数未达到百分之二十的；
（二）驾驶摩托车违反规定载人的；
（三）驾驶拖拉机违反规定载人的；
（四）运载超限的不可解体物品，未按照规定行驶的。
任一情形 · 「机动车载人、载物有下列情形之一的，处一百元罚款：」
-/
def check_3964195a0ce9_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3964195a0ce9_54 (x1 x2 x3 x4 : Bool) :
    check_3964195a0ce9_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3964195a0ce9_54, and_assoc]
example : (check_3964195a0ce9_54 false false false false, check_3964195a0ce9_54 false false false true, check_3964195a0ce9_54 true false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十五条　驾驶机动车有下列情形之一的，处一百五十元罚款：
（一）驾驶安全设施不齐全的车辆上道路行驶的；
（二）驾驶机件不符合机动车国家安全技术标准的机动车上道路行驶的；
（三）服用国家管制的精神药品或者麻醉药品后驾驶机动车的；
（四）患有妨碍安全驾驶机动车的疾病驾驶机动车的；
（五）使用他人机动车驾驶证的。
任一情形 · 「驾驶机动车有下列情形之一的，处一百五十元罚款：」
-/
def check_3964195a0ce9_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3964195a0ce9_55 (x1 x2 x3 x4 x5 : Bool) :
    check_3964195a0ce9_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3964195a0ce9_55, and_assoc]
example : (check_3964195a0ce9_55 false false false false false, check_3964195a0ce9_55 false false false false true, check_3964195a0ce9_55 true false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十六条　驾驶机动车有下列情形之一的，处二百元罚款：
（一）未悬挂机动车号牌或者未取得机动车临时通行牌证、未按照临时通行牌证载明的有效期限行驶的；
（二）未按照规定安装号牌的；
（三）故意遮挡或者污损机动车号牌的；
（四）改变车身颜色、更换发动机、更换车身或者车架，未在规定的时间内办理变更登记的；
（五）货运机动车及其挂车的车身或者车厢后未喷涂放大的牌号或者放大的牌号不清晰的；
（六）大、中型客运机动车未按照规定喷涂核定人数或者经营单位名称的；
（七）驾驶未按照规定期限进行安全技术检验的机动车的；
（八）安装、使用影响道路交通安全技术监控设施正常使用的装置或者材料的。
任一情形 · 「驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_3964195a0ce9_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3964195a0ce9_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3964195a0ce9_56 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3964195a0ce9_56, and_assoc]
example : (check_3964195a0ce9_56 false false false false false false false false, check_3964195a0ce9_56 false false false false false false false true, check_3964195a0ce9_56 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十八条　驾驶机动车有下列情形之一的，处二百元罚款：
（一）拨打接听手持电话、观看电视的；
（二）下陡坡时故意熄火或者空档滑行的；
（三）连续驾驶营运车辆超过四个小时，未停车休息或者停车休息时间少于二十分钟的；
（四）在高速公路和同方向划有二条以上机动车道的道路上行驶，长时间占用超车道的；
（五）警车、消防车、救护车、工程救险车违反规定使用警报器、标志灯具的；
（六）违反规定停放车辆，影响其他车辆、行人通行的；
（七）城市公共汽车违反规定停靠的。
任一情形 · 「驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_3964195a0ce9_58 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3964195a0ce9_58 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3964195a0ce9_58 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3964195a0ce9_58, and_assoc]
example : (check_3964195a0ce9_58 false false false false false false false, check_3964195a0ce9_58 false false false false false false true, check_3964195a0ce9_58 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十九条　遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处二百元罚款：
（一）违反规定进入路口的；
（二）违反规定在人行横道或者网状线区域内停车等候的；
（三）借道超车的；
（四）占用对面车道的；
（五）穿插等候车辆的；
（六）进入非机动车道、人行道行驶的。
任一情形 · 「遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处二百元罚款：」
-/
def check_3964195a0ce9_59 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3964195a0ce9_59 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3964195a0ce9_59 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3964195a0ce9_59, and_assoc]
example : (check_3964195a0ce9_59 false false false false false false, check_3964195a0ce9_59 false false false false false true, check_3964195a0ce9_59 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第六十条　驾驶机动车发生故障或者事故，有下列情形之一的，处二百元罚款：
（一）未按照规定开启危险报警闪光灯的；
（二）未按照规定设置警告标志的；
（三）夜间未开启示廓灯和后位灯的；
（四）发生交通事故后，未按照规定撤离现场，造成交通堵塞的；
（五）机动车发生故障后尚能移动，未移至不妨碍交通地点的。
任一情形 · 「驾驶机动车发生故障或者事故，有下列情形之一的，处二百元罚款：」
-/
def check_3964195a0ce9_60 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3964195a0ce9_60 (x1 x2 x3 x4 x5 : Bool) :
    check_3964195a0ce9_60 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3964195a0ce9_60, and_assoc]
example : (check_3964195a0ce9_60 false false false false false, check_3964195a0ce9_60 false false false false true, check_3964195a0ce9_60 true false false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第六十一条　上道路学习驾驶或者实习期间驾驶机动车，有下列情形之一的，处二百元罚款：
（一）未按照指定路线、时间学习驾驶或者教练车乘坐无关人员的；
（二）在实习期间内驾驶禁止驾驶的机动车的。
任一情形 · 「上道路学习驾驶或者实习期间驾驶机动车，有下列情形之一的，处二百元罚款：」
-/
def check_3964195a0ce9_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3964195a0ce9_61 (x1 x2 : Bool) :
    check_3964195a0ce9_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3964195a0ce9_61]
example : (check_3964195a0ce9_61 false false, check_3964195a0ce9_61 false true, check_3964195a0ce9_61 true false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第六十三条　机动车在道路上行驶超过规定时速百分之五十的，处二百元以上二千元以下罚款；机动车在高速公路上行驶，超过规定时速百分之五十的，处一千元以上二千元以下罚款。
在高速公路上停车上下乘客、装卸货物的，对驾驶员处五百元以上二千元以下罚款。
在高速公路上发生事故，不及时报警致使交通堵塞的，对机动车驾驶人处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3964195a0ce9_63 := inBand 20000 200000
theorem rule_3964195a0ce9_63 (fen : Nat) :
    check_3964195a0ce9_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3964195a0ce9_63 19999, check_3964195a0ce9_63 20000, check_3964195a0ce9_63 200000, check_3964195a0ce9_63 200001) =
    (false, true, true, false) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第六十六条　有下列情形之一的，按以下规定处罚：
（一）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶营运汽车的，处一千元以上一千五百元以下罚款；
（二）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶非营运汽车的，处五百元以上一千元以下罚款；
（三）将营运汽车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，处一千元以上一千五百元以下罚款；
（四）将非营运汽车交给未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，处五百元以上一千元以下罚款。
任一情形 · 「有下列情形之一的，按以下规定处罚：」
-/
def check_3964195a0ce9_66 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3964195a0ce9_66 (x1 x2 x3 x4 : Bool) :
    check_3964195a0ce9_66 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3964195a0ce9_66, and_assoc]
example : (check_3964195a0ce9_66 false false false false, check_3964195a0ce9_66 false false false true, check_3964195a0ce9_66 true false false false) =
    (false, true, true) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第六十八条　单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员，给予行政处分：
（一）未依法履行交通安全管理职责，连续发生重特大交通事故的；
（二）发生重特大道路交通事故后，不按规定到现场救援，或者因处置不当、导致事故后果扩大的；
（三）重大建设项目立项未按照规定进行交通安全影响评价，或者不按评价意见实施，致使交通安全通行受到重大影响的；
（四）对公安机关交通管理部门提出的消除交通事故隐患的意见和建议不及时整改，致使发生重特大交通事故的；
（五）其他不按规定履行职责或者失职、渎职的。
任一情形 · 「单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员，给予行政处分：」
-/
def check_3964195a0ce9_68 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3964195a0ce9_68 (x1 x2 x3 x4 x5 : Bool) :
    check_3964195a0ce9_68 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3964195a0ce9_68, and_assoc]
example : (check_3964195a0ce9_68 false false false false false, check_3964195a0ce9_68 false false false false true, check_3964195a0ce9_68 true false false false false) =
    (false, true, true) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第六十条　违反本条例第十八条第一款、第四十九条第四款规定，开展定制客运服务的班车客运经营者未依托依法设立的电子商务平台开展线上售票或者未随车配备便携式安全检查设备的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_aaf8dcfed04b_60 := inBand 100000 300000
theorem rule_aaf8dcfed04b_60 (fen : Nat) :
    check_aaf8dcfed04b_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_aaf8dcfed04b_60 99999, check_aaf8dcfed04b_60 100000, check_aaf8dcfed04b_60 300000, check_aaf8dcfed04b_60 300001) =
    (false, true, true, false) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第六十一条　违反本条例第十八条第四款、第二十五条第三款、第三十五条第四款、第四十一条第六项、第四十二条第一款规定，未将相关信息上传至省综合交通运输管理服务平台的，由县级以上人民政府交通运输主管部门责令改正；拒不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_aaf8dcfed04b_61 := inBand 300000 1000000
theorem rule_aaf8dcfed04b_61 (fen : Nat) :
    check_aaf8dcfed04b_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_aaf8dcfed04b_61 299999, check_aaf8dcfed04b_61 300000, check_aaf8dcfed04b_61 1000000, check_aaf8dcfed04b_61 1000001) =
    (false, true, true, false) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第六十二条　违反本条例第十九条第一款规定，包车客运经营者伪造包车合同骗取包车客运标志牌的，由县级以上人民政府交通运输主管部门责令改正，处三千元以上一万元以下罚款；情节严重的，吊销相应的经营许可。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_aaf8dcfed04b_62 := inBand 300000 1000000
theorem rule_aaf8dcfed04b_62 (fen : Nat) :
    check_aaf8dcfed04b_62 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_aaf8dcfed04b_62 299999, check_aaf8dcfed04b_62 300000, check_aaf8dcfed04b_62 1000000, check_aaf8dcfed04b_62 1000001) =
    (false, true, true, false) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第六十五条　违反本条例第四十八条第三款规定，道路运输经营者遮挡、破坏、移除、关闭装置或者人为干扰、屏蔽装置信号的，由县级以上人民政府交通运输主管部门责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aaf8dcfed04b_65 := inBand 50000 100000
theorem rule_aaf8dcfed04b_65 (fen : Nat) :
    check_aaf8dcfed04b_65 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aaf8dcfed04b_65 49999, check_aaf8dcfed04b_65 50000, check_aaf8dcfed04b_65 100000, check_aaf8dcfed04b_65 100001) =
    (false, true, true, false) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第十九条　邮政企业及其从业人员不得有下列行为：
（一）冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查、非法扣留他人邮件；
（二）无正当理由拒绝、拖延、中断邮政业务；
（三）转让、出租、出借邮政专用品或者邮政专用标志；
（四）利用带有邮政专用标志的车辆从事邮件运递以外的经营性活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_4bce119aadf3_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4bce119aadf3_19 (x1 x2 x3 x4 x5 : Bool) :
    check_4bce119aadf3_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4bce119aadf3_19, and_assoc]
example : (check_4bce119aadf3_19 false false false false false, check_4bce119aadf3_19 false false false false true, check_4bce119aadf3_19 true false false false false) =
    (false, true, true) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第二十九条　经营快递业务的企业及其从业人员不得有下列行为：
（一）相互串通操纵市场价格，损害其他快递企业或者用户的合法权益；
（二）冒用他人名称、商标标识或者企业标识，扰乱市场经营秩序；
（三）冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查、非法扣留快件；
（四）抛扔、踩踏快件；
（五）无正当理由以低于成本的价格提供快递服务，扰乱市场秩序；
（六）违法虚构快递服务信息或者明知他人从事非法活动仍配合提供快递服务；
（七）法律、法规禁止的其他行为。
禁止行为 · 「经营快递业务的企业及其从业人员不得有下列行为：」
-/
def check_4bce119aadf3_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4bce119aadf3_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4bce119aadf3_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4bce119aadf3_29, and_assoc]
example : (check_4bce119aadf3_29 false false false false false false false, check_4bce119aadf3_29 false false false false false false true, check_4bce119aadf3_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第五十二条　经营快递业务的企业有下列情形之一的，由邮政管理部门责令改正，予以警告或者通报批评；拒不改正的，处二千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款：
（一）未经用户同意代为确认收到快件的；
（二）未经用户同意擅自将快递投递到智能快件箱、快递服务站等快递末端服务设施的；
（三）抛扔、踩踏快件造成快件损毁的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_4bce119aadf3_52 := inBand 200000 1000000
theorem rule_4bce119aadf3_52 (fen : Nat) :
    check_4bce119aadf3_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4bce119aadf3_52 199999, check_4bce119aadf3_52 200000, check_4bce119aadf3_52 1000000, check_4bce119aadf3_52 1000001) =
    (false, true, true, false) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第五十三条　违反本条例第二十三条第二款规定，经营快递业务的企业委托未依法取得快递业务经营许可的企业或者个人经营快递业务的，由邮政管理部门责令改正，处五千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4bce119aadf3_53 := inBand 500000 1000000
theorem rule_4bce119aadf3_53 (fen : Nat) :
    check_4bce119aadf3_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4bce119aadf3_53 499999, check_4bce119aadf3_53 500000, check_4bce119aadf3_53 1000000, check_4bce119aadf3_53 1000001) =
    (false, true, true, false) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第五十四条　违反本条例第三十二条规定，邮政企业、快递企业未按照规定将寄件人名单报邮政管理部门备案的，由邮政管理部门责令改正；拒不改正的，处五千元以上一万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下的罚款；情节严重的，处一万元以上三万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_4bce119aadf3_54 := inBand 100000 500000
theorem rule_4bce119aadf3_54 (fen : Nat) :
    check_4bce119aadf3_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4bce119aadf3_54 99999, check_4bce119aadf3_54 100000, check_4bce119aadf3_54 500000, check_4bce119aadf3_54 500001) =
    (false, true, true, false) := by decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文
第二十条　违反本条例规定，破坏、毁损野生植物的，责令改正；拒不改正的，由野生植物主管部门处一千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，破坏野生植物保护设施和保护标志的，由野生植物主管部门责令修复。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_172c9066cf00_20 := inBand 100000 500000
theorem rule_172c9066cf00_20 (fen : Nat) :
    check_172c9066cf00_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_172c9066cf00_20 99999, check_172c9066cf00_20 100000, check_172c9066cf00_20 500000, check_172c9066cf00_20 500001) =
    (false, true, true, false) := by decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文
第二十一条　违反本条例规定，建设项目占用野生植物原生地的，由野生植物主管部门责令停止违法行为；情节严重的，处五千元以上三万元以下罚款；情节特别严重的，处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_172c9066cf00_21 := inBand 500000 3000000
theorem rule_172c9066cf00_21 (fen : Nat) :
    check_172c9066cf00_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_172c9066cf00_21 499999, check_172c9066cf00_21 500000, check_172c9066cf00_21 3000000, check_172c9066cf00_21 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
