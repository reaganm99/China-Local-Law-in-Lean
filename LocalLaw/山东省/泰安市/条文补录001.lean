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

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第四十七条　违反本条例第十六条第一款规定，未取得供热经营许可证从事供热经营活动的，由供热行政主管部门或者综合行政执法部门责令停止违法行为，没收违法所得，处五万元以上五十万元以下的罚款。供热企业不按照供热经营许可证的规定从事供热经营活动的，由供热行政主管部门或者综合行政执法部门责令限期改正，没收违法所得，处三万元以上二十万元以下的罚款；情节严重的，吊销供热经营许可证。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_baf467034e26_47 := inBand 5000000 50000000
theorem rule_baf467034e26_47 (fen : Nat) :
    check_baf467034e26_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_baf467034e26_47 4999999, check_baf467034e26_47 5000000, check_baf467034e26_47 50000000, check_baf467034e26_47 50000001) =
    (false, true, true, false) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第四十八条　违反本条例第二十七条规定，用户有妨碍供热设施正常运行行为的，由供热行政主管部门或者综合行政执法部门责令限期改正，逾期不改正的，对单位用户可以处一万元以上五万元以下的罚款，对个人用户可以处二百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_baf467034e26_48 := inBand 1000000 5000000
theorem rule_baf467034e26_48 (fen : Nat) :
    check_baf467034e26_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_baf467034e26_48 999999, check_baf467034e26_48 1000000, check_baf467034e26_48 5000000, check_baf467034e26_48 5000001) =
    (false, true, true, false) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第四十九条　违反本条例第三十一条第二款和第三十二条第一款规定，供热企业擅自中断、停止供热或者擅自停业的，由供热行政主管部门或者综合行政执法部门给予警告，责令限期改正，并处十万元以上五十万元以下的罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_baf467034e26_49 := inBand 10000000 50000000
theorem rule_baf467034e26_49 (fen : Nat) :
    check_baf467034e26_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_baf467034e26_49 9999999, check_baf467034e26_49 10000000, check_baf467034e26_49 50000000, check_baf467034e26_49 50000001) =
    (false, true, true, false) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第五十条　违反本条例第四十五条规定，危害供热设施安全的，由供热行政主管部门或者综合行政执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下的罚款，对个人处五千元以下的罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_baf467034e26_50 := inBand 3000000 10000000
theorem rule_baf467034e26_50 (fen : Nat) :
    check_baf467034e26_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_baf467034e26_50 2999999, check_baf467034e26_50 3000000, check_baf467034e26_50 10000000, check_baf467034e26_50 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第五十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_baf467034e26_53 := reached 20210101
theorem rule_baf467034e26_53 (d : Nat) (h : check_baf467034e26_53 d) (later : Nat) (le : d ≤ later) :
    check_baf467034e26_53 later := reached_later h le
example : ¬ check_baf467034e26_53 20201231 ∧ check_baf467034e26_53 20210101 := by
  unfold check_baf467034e26_53 reached
  decide

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文
第四十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7604100afbcc_40 := reached 20230101
theorem rule_7604100afbcc_40 (d : Nat) (h : check_7604100afbcc_40 d) (later : Nat) (le : d ≤ later) :
    check_7604100afbcc_40 later := reached_later h le
example : ¬ check_7604100afbcc_40 20221231 ∧ check_7604100afbcc_40 20230101 := by
  unfold check_7604100afbcc_40 reached
  decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第十四条　在重点管理区内，养犬实行登记制度。未经登记，任何单位和个人不得饲养犬龄超过四个月的犬只。
养犬人应当自取得犬只免疫证后十五日内，携犬到公安机关指定的地点办理养犬初始登记，领取养犬登记证、犬牌，并签订依法文明养犬承诺书。登记有效期为一年。养犬人应当在登记有效期满前三十日内持养犬登记证、犬只免疫证，携犬到公安机关指定的地点办理年度登记。
公安机关、农业农村部门可以按照合理布局、方便居民的原则，在社区服务中心、动物诊疗机构等单位实施养犬登记、犬只免疫等工作，并逐步实现犬只免疫与养犬登记在同一场所办理。
日数余量 · 「十五日内」
-/
def check_c99f1a381330_14 := remaining .day 15
theorem rule_c99f1a381330_14 (used : Nat) :
    (∃ r : Int, check_c99f1a381330_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c99f1a381330_14 .day 14, check_c99f1a381330_14 .day 15, check_c99f1a381330_14 .day 16, check_c99f1a381330_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第十六条　损毁、遗失养犬登记证、犬牌、电子标识、犬只免疫证的，应当在三十日内补办或者补植。
禁止伪造、变造、买卖养犬登记证、犬牌、电子标识、犬只免疫证。
禁止买卖或者使用伪造、变造的养犬登记证、犬牌、电子标识、犬只免疫证。
日数余量 · 「三十日内」
-/
def check_c99f1a381330_16 := remaining .day 30
theorem rule_c99f1a381330_16 (used : Nat) :
    (∃ r : Int, check_c99f1a381330_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c99f1a381330_16 .day 29, check_c99f1a381330_16 .day 30, check_c99f1a381330_16 .day 31, check_c99f1a381330_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第十七条　养犬人变动住（居）所、改变联系方式的，出售、赠予犬只或者登记的犬只死亡、失踪、迁出本市的，养犬人应当在相关事项发生之日起三十日内办理变更、注销手续。
犬只被没收的，公安机关应当及时注销养犬登记。
日数余量 · 「三十日内」
-/
def check_c99f1a381330_17 := remaining .day 30
theorem rule_c99f1a381330_17 (used : Nat) :
    (∃ r : Int, check_c99f1a381330_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c99f1a381330_17 .day 29, check_c99f1a381330_17 .day 30, check_c99f1a381330_17 .day 31, check_c99f1a381330_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第三十三条　犬只收容留检场所应当对收容救助的犬只采取必要的防疫措施，并登记造册。
犬只收容留检场所和民间犬只救助机构应当对收容救助犬只进行查验，核查养犬人的身份信息，已登记的犬只，应当及时通知养犬人。养犬人应当自接到通知后十日内领回犬只。
犬只收容留检场所和民间犬只救助机构应当建立犬只领养制度，对逾期不认领的或者无法通知养犬人的走失犬只以及流浪犬、养犬人送交的犬只、依法没收的犬只，经检疫合格的，允许符合本条例规定条件的单位和个人领养。
日数余量 · 「十日内」
-/
def check_c99f1a381330_33 := remaining .day 10
theorem rule_c99f1a381330_33 (used : Nat) :
    (∃ r : Int, check_c99f1a381330_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c99f1a381330_33 .day 9, check_c99f1a381330_33 .day 10, check_c99f1a381330_33 .day 11, check_c99f1a381330_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第三十五条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定予以处罚，并可以进行通报批评：
（一）违反本条例第十一条第一款、第十二条第一款规定，在重点管理区内，饲养多于规定数量的犬只或者饲养、销售大型犬、烈性犬的，责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款，并没收犬只；
（二）违反本条例第十二条第二款规定，在一般管理区内，饲养烈性犬未拴养、圈养或者未按照规定携犬外出的，批评教育，并责令改正；拒不改正的，处二百元以上一千元以下的罚款；
（三）违反本条例第十四条规定，在重点管理区内未办理养犬初始登记、年度登记的，责令限期改正；逾期不改正的，对个人处二百元以上一千元以下的罚款，对单位处一千元以上二千元以下的罚款，并可以没收犬只；违反本条例第十六条第一款规定，养犬登记证、犬牌损毁、遗失未及时补办的，责令限期改正；逾期不改正的，处二百元的罚款；
（四）违反本条例第二十条第（七）项规定，虐待、遗弃犬只的，处二百元以上五百元以下的罚款；
（五）违反本条例第二十一条第（一）项规定，在重点管理区内，携犬出户未为犬只佩戴犬牌的，批评教育，并责令改正；拒不改正的，处五十元的罚款；
（六）违反本条例第二十二条第一款、第二十四条第一款规定，在禁止饲养或者携犬进入的单位和场所饲养犬只、携犬进入的，或者携犬进入临时禁入区域的，批评教育，并责令改正；拒不改正的，处五十元以上五百元以下的罚款；
（七）违反本条例第二十条第（三）、（四）项、第三十一条第一款第（二）项规定，未采取有效措施制止犬吠，干扰他人正常生活或者放任、驱使犬只恐吓、伤害他人，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定予以处罚。
本条规定的通报批评、五百元以下罚款的行政处罚可以由公安派出所决定。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_c99f1a381330_35 := inBand 200000 500000
theorem rule_c99f1a381330_35 (fen : Nat) :
    check_c99f1a381330_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c99f1a381330_35 199999, check_c99f1a381330_35 200000, check_c99f1a381330_35 500000, check_c99f1a381330_35 500001) =
    (false, true, true, false) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第三十六条　违反本条例规定，有下列行为之一的，由城市管理（综合行政执法）部门批评教育，并责令改正；拒不改正的，按照下列规定予以处罚，并可以进行通报批评：
（一）违反本条例第二十条第（一）项规定，侵占楼顶、楼道、绿地等公共区域养犬的，处二百元以上五百元以下的罚款；
（二）违反本条例第二十一条第（三）、（六）、（八）项规定，携犬出户未按照规定牵领、未即时清除犬粪或者携带、放任犬只进入饮用水水源保护区以及景区、公园、游园内的水域等水体内的，处五十元以上二百元以下的罚款。
（三）违反本条例第三十一条第二款规定，占用桥梁、公园、广场等公共场所从事犬只经营活动的，处五百元以上二千元以下的罚款。占用道路从事犬只经营活动的，依照有关法律、法规关于占道经营的规定予以处罚。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_c99f1a381330_36 := inBand 20000 50000
theorem rule_c99f1a381330_36 (fen : Nat) :
    check_c99f1a381330_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c99f1a381330_36 19999, check_c99f1a381330_36 20000, check_c99f1a381330_36 50000, check_c99f1a381330_36 50001) =
    (false, true, true, false) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第四十条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_c99f1a381330_40 := reached 20221101
theorem rule_c99f1a381330_40 (d : Nat) (h : check_c99f1a381330_40 d) (later : Nat) (le : d ≤ later) :
    check_c99f1a381330_40 later := reached_later h le
example : ¬ check_c99f1a381330_40 20221031 ∧ check_c99f1a381330_40 20221101 := by
  unfold check_c99f1a381330_40 reached
  decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文
第五十九条　地方性法规须报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。公布后十日内，其文本以及草案的说明、审议结果的报告等，应当及时在《泰安市人民代表大会常务委员会公报》、泰安市人民代表大会网站以及地方主流媒体上刊载。
在《泰安市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
日数余量 · 「十日内」
-/
def check_deea71102baa_59 := remaining .day 10
theorem rule_deea71102baa_59 (used : Nat) :
    (∃ r : Int, check_deea71102baa_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_deea71102baa_59 .day 9, check_deea71102baa_59 .day 10, check_deea71102baa_59 .day 11, check_deea71102baa_59 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第三十二条　禁止下列损坏城市绿地及绿化服务设施的行为：
（一）在绿地内挖坑、采石、取土、搭棚建房；
（二）在绿地内倾倒垃圾、污（热）水，堆放物料、沙石、废弃物等；
（三）在绿地内穿行和停放车辆；
（四）在绿地内放养家禽、家畜及宠物，种植蔬菜及其他农作物等；
（五）在公园、游园内水域游泳、滑冰、垂钓、捕鱼、洗涮衣物等；
（六）攀折花木、采摘花果、刻划树皮、践踏草坪、乱拴乱挂，在树上刻字钉钉、架设电线；
（七）损坏栏杆、花坛、座椅、园灯等绿化服务设施；
（八）其他损坏城市绿地及绿化服务设施的行为。
禁止行为 · 「禁止下列损坏城市绿地及绿化服务设施的行为：」
-/
def check_b2c5ca888163_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b2c5ca888163_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b2c5ca888163_32 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b2c5ca888163_32, and_assoc]
example : (check_b2c5ca888163_32 false false false false false false false false, check_b2c5ca888163_32 false false false false false false false true, check_b2c5ca888163_32 true false false false false false false false) =
    (false, true, true) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第三十八条　违反本条例规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由城市管理行政主管部门或综合行政执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b2c5ca888163_38 := inBand 1000000 10000000
theorem rule_b2c5ca888163_38 (fen : Nat) :
    check_b2c5ca888163_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b2c5ca888163_38 999999, check_b2c5ca888163_38 1000000, check_b2c5ca888163_38 10000000, check_b2c5ca888163_38 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第三十九条　违反本条例规定，未经批准擅自占用城市绿地的，责令限期退还、恢复原状，并可由城市管理行政主管部门或综合行政执法部门处一万元以上十万元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b2c5ca888163_39 := inBand 1000000 10000000
theorem rule_b2c5ca888163_39 (fen : Nat) :
    check_b2c5ca888163_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b2c5ca888163_39 999999, check_b2c5ca888163_39 1000000, check_b2c5ca888163_39 10000000, check_b2c5ca888163_39 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第四十条　违反本条例规定，有下列行为之一的，责令停止侵害，并可由城市管理行政主管部门或综合行政执法部门处罚款；造成损失的，应当承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）损坏树木花草的，处损失费一至三倍的罚款；
（二）擅自砍伐树木的，处损失费三至五倍的罚款；
（三）损坏绿化服务设施的，处损失费一至三倍的罚款；
（四）在绿地内种植蔬菜及其他农作物的，在公园、游园内水域中游泳、滑冰、垂钓、捕鱼、洗涮衣物的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_b2c5ca888163_40 := inBand 5000 50000
theorem rule_b2c5ca888163_40 (fen : Nat) :
    check_b2c5ca888163_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b2c5ca888163_40 4999, check_b2c5ca888163_40 5000, check_b2c5ca888163_40 50000, check_b2c5ca888163_40 50001) =
    (false, true, true, false) := by decide

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文
第十五条　在大汶口文化遗址保护范围内，禁止下列行为：
（一）擅自进行与遗址保护无关的建设工程或者爆破、钻探、挖掘等作业；
（二）种植危害遗址安全的植物；
（三）擅自设置户外广告设施；
（四）存放易燃、易爆、有毒、有腐蚀性等危害文物安全的物品；
（五）建窑、挖沙、采石、开矿、毁林、排污；
（六）取土、深翻土地；
（七）其他危害、破坏遗址的行为。
禁止行为 · 「在大汶口文化遗址保护范围内，禁止下列行为：」
-/
def check_99aad82d84eb_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_99aad82d84eb_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_99aad82d84eb_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_99aad82d84eb_15, and_assoc]
example : (check_99aad82d84eb_15 false false false false false false false, check_99aad82d84eb_15 false false false false false false true, check_99aad82d84eb_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文
第三十二条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_99aad82d84eb_32 := reached 20250601
theorem rule_99aad82d84eb_32 (d : Nat) (h : check_99aad82d84eb_32 d) (later : Nat) (le : d ≤ later) :
    check_99aad82d84eb_32 later := reached_later h le
example : ¬ check_99aad82d84eb_32 20250531 ∧ check_99aad82d84eb_32 20250601 := by
  unfold check_99aad82d84eb_32 reached
  decide

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文
第二十条　禁止下列破坏大运河文化遗产的行为：
（一）损毁、改建、添建不可移动文物；
（二）擅自修缮、迁移、拆除不可移动文物；
（三）在大运河文化遗产保护规划划定的保护范围和建设控制地带内挖沙、取土、乱搭乱建、向河道倾倒垃圾或者排放污水；
（四）以歪曲、贬损或者其他不当方式使用非物质文化遗产；
（五）法律法规规定的其他破坏大运河文化遗产的行为。
禁止行为 · 「禁止下列破坏大运河文化遗产的行为：」
-/
def check_ac8b46ac042b_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ac8b46ac042b_20 (x1 x2 x3 x4 x5 : Bool) :
    check_ac8b46ac042b_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ac8b46ac042b_20, and_assoc]
example : (check_ac8b46ac042b_20 false false false false false, check_ac8b46ac042b_20 false false false false true, check_ac8b46ac042b_20 true false false false false) =
    (false, true, true) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文
第四十四条　违反本条例规定，擅自改变依法规划建设、配置的养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_640fdb30557a_44 := inBand 5000000 10000000
theorem rule_640fdb30557a_44 (fen : Nat) :
    check_640fdb30557a_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_640fdb30557a_44 4999999, check_640fdb30557a_44 5000000, check_640fdb30557a_44 10000000, check_640fdb30557a_44 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文
第四十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_640fdb30557a_49 := reached 20250101
theorem rule_640fdb30557a_49 (d : Nat) (h : check_640fdb30557a_49 d) (later : Nat) (le : d ≤ later) :
    check_640fdb30557a_49 later := reached_later h le
example : ¬ check_640fdb30557a_49 20241231 ∧ check_640fdb30557a_49 20250101 := by
  unfold check_640fdb30557a_49 reached
  decide

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文
第十七条　志愿者可以参与志愿服务组织开展的志愿服务活动，也可以自行依法开展志愿服务活动。
开展志愿服务活动应当尊重志愿者和志愿服务对象的意愿及人格尊严，任何组织或者个人不得有下列行为：
（一）泄露志愿者或志愿服务对象的个人信息，损害志愿者、志愿服务对象的合法权益；
（二）向志愿服务对象收取或者变相收取报酬；
（三）强行指派志愿者、志愿服务组织提供服务；
（四）以志愿服务名义进行非法、营利以及与志愿服务无关的活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「开展志愿服务活动应当尊重志愿者和志愿服务对象的意愿及人格尊严，任何组织或者个人不得有下列行为：」
-/
def check_bac16612ad55_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bac16612ad55_17 (x1 x2 x3 x4 x5 : Bool) :
    check_bac16612ad55_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bac16612ad55_17, and_assoc]
example : (check_bac16612ad55_17 false false false false false, check_bac16612ad55_17 false false false false true, check_bac16612ad55_17 true false false false false) =
    (false, true, true) := by decide

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文
第三十四条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_bac16612ad55_34 := reached 20220301
theorem rule_bac16612ad55_34 (d : Nat) (h : check_bac16612ad55_34 d) (later : Nat) (le : d ≤ later) :
    check_bac16612ad55_34 later := reached_later h le
example : ¬ check_bac16612ad55_34 20220228 ∧ check_bac16612ad55_34 20220301 := by
  unfold check_bac16612ad55_34 reached
  decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第十一条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）在国家机关、文化教育场所、文物保护单位、历史建筑、风景名胜区等的建筑控制地带的；
（四）利用行道树或者侵占损毁绿地的；
（五）在建（构）筑物（含裙楼）顶部以及其他可能危及建（构）筑物和设施安全的位置的；
（六）利用危房或者违法建筑的；
（七）在公路用地及公路两侧建筑控制区内的；
（八）妨碍生产或者人民生活，损害市容市貌的；
（九）法律、法规或者市、县（市、区）人民政府禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_95b86cd61084_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_95b86cd61084_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_95b86cd61084_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_95b86cd61084_11, and_assoc]
example : (check_95b86cd61084_11 false false false false false false false false false, check_95b86cd61084_11 false false false false false false false false true, check_95b86cd61084_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第十六条　许可部门应当对申报材料进行审核，必要时可以组织现场勘验。
对申请设置大型户外广告设施的，自受理之日起七个工作日内作出是否给予行政许可的决定；对申请设置临时大型户外广告设施的，自受理之日起三个工作日内作出是否给予行政许可的决定。对不符合设置条件的，应当作出不予许可的决定，并书面说明理由。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_95b86cd61084_16 := remaining .workday 7
theorem rule_95b86cd61084_16 (used : Nat) :
    (∃ r : Int, check_95b86cd61084_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_95b86cd61084_16 .workday 6, check_95b86cd61084_16 .workday 7, check_95b86cd61084_16 .workday 8, check_95b86cd61084_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第二十一条　大型户外广告设施许可有效期最长不得超过三年；临时大型户外广告设施许可期限应当与批准的活动期限相一致，最长不得超过三十日。
大型户外广告设施有效期届满申请延续的，应当在有效期届满三十日前向原受理部门提出申请。受理部门应当在受理之日起七个工作日内作出是否准予延续的决定；逾期未作出决定的，视为准予延续。
大型户外广告设施设置许可被撤销、期限届满未延续或者延续申请未获得批准的，设置人应当在许可被撤销或者期限届满后十日内自行拆除。
临时大型户外广告设施应当在设置期限届满后两日内自行拆除。
工作日数余量 · 「七个工作日内」
-/
def check_95b86cd61084_21 := remaining .workday 7
theorem rule_95b86cd61084_21 (used : Nat) :
    (∃ r : Int, check_95b86cd61084_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_95b86cd61084_21 .workday 6, check_95b86cd61084_21 .workday 7, check_95b86cd61084_21 .workday 8, check_95b86cd61084_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第三十二条　违反本条例第十四条、第十五条规定，未经许可擅自设置大型户外广告设施或临时大型户外广告设施的，由城市管理行政主管部门或综合行政执法部门责令限期清理、拆除或者采取其他补救措施，并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_95b86cd61084_32 := inBand 500000 5000000
theorem rule_95b86cd61084_32 (fen : Nat) :
    check_95b86cd61084_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_95b86cd61084_32 499999, check_95b86cd61084_32 500000, check_95b86cd61084_32 5000000, check_95b86cd61084_32 5000001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第三十四条　违反本条例第十八条规定，设置非大型户外广告设施和招牌不符合专项规划、实施方案、技术规范的，由城市管理行政主管部门或综合行政执法部门责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_95b86cd61084_34 := inBand 50000 500000
theorem rule_95b86cd61084_34 (fen : Nat) :
    check_95b86cd61084_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_95b86cd61084_34 49999, check_95b86cd61084_34 50000, check_95b86cd61084_34 500000, check_95b86cd61084_34 500001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第三十五条　违反本条例第十九条规定，在建（构）筑物、公共设施、桥梁、路面、线杆、树木、楼道等处张贴、涂写、刻画广告的，由所在地城市管理行政主管部门或综合行政执法部门责令停止违法行为，限期清理或者采取其他补救措施；逾期未清理或者未采取其他补救措施的，处警告，并处一百元以上一千元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由所在地公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_95b86cd61084_35 := inBand 10000 100000
theorem rule_95b86cd61084_35 (fen : Nat) :
    check_95b86cd61084_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_95b86cd61084_35 9999, check_95b86cd61084_35 10000, check_95b86cd61084_35 100000, check_95b86cd61084_35 100001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第三十六条　违反本条例第二十一条第三款规定，大型户外广告设施设置有效期届满后未按规定拆除的，由城市管理行政主管部门责令限期清理或拆除；逾期未清理或未拆除的，处二千元以上二万元以下的罚款。
违反本条例第二十一条第四款规定，临时大型户外广告设施设置有效期届满后未按规定拆除的，由城市管理行政主管部门责令限期清理或拆除；逾期未清理或未拆除的，处五百元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_95b86cd61084_36 := inBand 200000 2000000
theorem rule_95b86cd61084_36 (fen : Nat) :
    check_95b86cd61084_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_95b86cd61084_36 199999, check_95b86cd61084_36 200000, check_95b86cd61084_36 2000000, check_95b86cd61084_36 2000001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第三十七条　违反本条例规定第二十三条、第二十四条规定，户外广告设施和招牌存在安全隐患或出现破损、倾斜、残缺、污损、褪色、灯光显示不全等情形的，设置人未按要求进行维护或修复、更新的，由城市管理行政主管部门或综合行政执法部门责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_95b86cd61084_37 := inBand 50000 500000
theorem rule_95b86cd61084_37 (fen : Nat) :
    check_95b86cd61084_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_95b86cd61084_37 49999, check_95b86cd61084_37 50000, check_95b86cd61084_37 500000, check_95b86cd61084_37 500001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第四十一条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_95b86cd61084_41 := reached 20200101
theorem rule_95b86cd61084_41 (d : Nat) (h : check_95b86cd61084_41 d) (later : Nat) (le : d ≤ later) :
    check_95b86cd61084_41 later := reached_later h le
example : ¬ check_95b86cd61084_41 20191231 ∧ check_95b86cd61084_41 20200101 := by
  unfold check_95b86cd61084_41 reached
  decide

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文
第三十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_54774c10cd03_38 := reached 20230901
theorem rule_54774c10cd03_38 (d : Nat) (h : check_54774c10cd03_38 d) (later : Nat) (le : d ≤ later) :
    check_54774c10cd03_38 later := reached_later h le
example : ¬ check_54774c10cd03_38 20230831 ∧ check_54774c10cd03_38 20230901 := by
  unfold check_54774c10cd03_38 reached
  decide

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文
第三十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_64e73dee8304_36 := reached 20240101
theorem rule_64e73dee8304_36 (d : Nat) (h : check_64e73dee8304_36 d) (later : Nat) (le : d ≤ later) :
    check_64e73dee8304_36 later := reached_later h le
example : ¬ check_64e73dee8304_36 20231231 ∧ check_64e73dee8304_36 20240101 := by
  unfold check_64e73dee8304_36 reached
  decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文
第二十九条　违反本条例第二十四条第三款规定，大汶河水工程未将生态用水调度纳入日常运行调度规程的，由有关主管部门按照职责分工，责令改正，给予警告，并处一万元以上十万元以下的罚款；情节严重的，并处十万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f8bb4b746ed3_29 := inBand 1000000 10000000
theorem rule_f8bb4b746ed3_29 (fen : Nat) :
    check_f8bb4b746ed3_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f8bb4b746ed3_29 999999, check_f8bb4b746ed3_29 1000000, check_f8bb4b746ed3_29 10000000, check_f8bb4b746ed3_29 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文
第三十一条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_f8bb4b746ed3_31 := reached 20230401
theorem rule_f8bb4b746ed3_31 (d : Nat) (h : check_f8bb4b746ed3_31 d) (later : Nat) (le : d ≤ later) :
    check_f8bb4b746ed3_31 later := reached_later h le
example : ¬ check_f8bb4b746ed3_31 20230331 ∧ check_f8bb4b746ed3_31 20230401 := by
  unfold check_f8bb4b746ed3_31 reached
  decide

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文
第二十七条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_cc68abffa4dd_27 := reached 20260501
theorem rule_cc68abffa4dd_27 (d : Nat) (h : check_cc68abffa4dd_27 d) (later : Nat) (le : d ≤ later) :
    check_cc68abffa4dd_27 later := reached_later h le
example : ¬ check_cc68abffa4dd_27 20260430 ∧ check_cc68abffa4dd_27 20260501 := by
  unfold check_cc68abffa4dd_27 reached
  decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文
第十八条　违反本条例第十一条规定，在禁止燃放烟花爆竹的区域、场所内生产、经营烟花爆竹的，由安全生产监督管理部门责令停止非法生产、经营活动，处两万元以上十万元以下罚款，并没收非法生产、经营的烟花爆竹和违法所得；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_c8210db2d647_18 := inBand 2000000 10000000
theorem rule_c8210db2d647_18 (fen : Nat) :
    check_c8210db2d647_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c8210db2d647_18 1999999, check_c8210db2d647_18 2000000, check_c8210db2d647_18 10000000, check_c8210db2d647_18 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文
第二十三条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_c8210db2d647_23 := reached 20190101
theorem rule_c8210db2d647_23 (d : Nat) (h : check_c8210db2d647_23 d) (later : Nat) (le : d ≤ later) :
    check_c8210db2d647_23 later := reached_later h le
example : ¬ check_c8210db2d647_23 20181231 ∧ check_c8210db2d647_23 20190101 := by
  unfold check_c8210db2d647_23 reached
  decide

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文
第二十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_9d554cd35a04_28 := reached 20211001
theorem rule_9d554cd35a04_28 (d : Nat) (h : check_9d554cd35a04_28 d) (later : Nat) (le : d ≤ later) :
    check_9d554cd35a04_28 later := reached_later h le
example : ¬ check_9d554cd35a04_28 20210930 ∧ check_9d554cd35a04_28 20211001 := by
  unfold check_9d554cd35a04_28 reached
  decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第三十六条　违反本条例第十三条规定，未履行修复治理责任的，由泰山景区管委会责令限期修复治理。逾期不修复治理或修复治理不符合要求的，由泰山景区管委会组织修复治理，费用由责任人承担，并处一万元以上十万元以下罚款；对引发地质灾害不予修复治理的，处十万元以上五十万元以下罚款。给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5d28ef99fd9b_36 := inBand 1000000 10000000
theorem rule_5d28ef99fd9b_36 (fen : Nat) :
    check_5d28ef99fd9b_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5d28ef99fd9b_36 999999, check_5d28ef99fd9b_36 1000000, check_5d28ef99fd9b_36 10000000, check_5d28ef99fd9b_36 10000001) =
    (false, true, true, false) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第三十七条　违反本条例第十七条第二款、第三款规定，调运松类植物及其制品或者未经检疫的动植物及其制品进入泰山景区的，由泰山景区管委会责令停止违法行为或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_5d28ef99fd9b_37 := inBand 100000 1000000
theorem rule_5d28ef99fd9b_37 (fen : Nat) :
    check_5d28ef99fd9b_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_5d28ef99fd9b_37 99999, check_5d28ef99fd9b_37 100000, check_5d28ef99fd9b_37 1000000, check_5d28ef99fd9b_37 1000001) =
    (false, true, true, false) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第三十八条　违反本条例第十九条第一款规定，携带火种进入泰山景区二级、三级保护区和外围监控地带的，由泰山景区管委会责令停止违法行为，并处五十元以上三百元以下的罚款；携带火种进入泰山景区一级保护区（核心景区）的，由泰山景区管委会责令停止违法行为，并处三百元以上三千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_5d28ef99fd9b_38 := inBand 5000 30000
theorem rule_5d28ef99fd9b_38 (fen : Nat) :
    check_5d28ef99fd9b_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_5d28ef99fd9b_38 4999, check_5d28ef99fd9b_38 5000, check_5d28ef99fd9b_38 30000, check_5d28ef99fd9b_38 30001) =
    (false, true, true, false) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第四十五条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_5d28ef99fd9b_45 := reached 20180501
theorem rule_5d28ef99fd9b_45 (d : Nat) (h : check_5d28ef99fd9b_45 d) (later : Nat) (le : d ≤ later) :
    check_5d28ef99fd9b_45 later := reached_later h le
example : ¬ check_5d28ef99fd9b_45 20180430 ∧ check_5d28ef99fd9b_45 20180501 := by
  unfold check_5d28ef99fd9b_45 reached
  decide

end LocalLaw.Supplement
