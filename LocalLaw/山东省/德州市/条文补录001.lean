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

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文
第四十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_44f21b9e8bee_41 := reached 20260101
theorem rule_44f21b9e8bee_41 (d : Nat) (h : check_44f21b9e8bee_41 d) (later : Nat) (le : d ≤ later) :
    check_44f21b9e8bee_41 later := reached_later h le
example : ¬ check_44f21b9e8bee_41 20251231 ∧ check_44f21b9e8bee_41 20260101 := by
  unfold check_44f21b9e8bee_41 reached
  decide

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文
第四十九条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_8c5dca763ec2_49 := reached 20220101
theorem rule_8c5dca763ec2_49 (d : Nat) (h : check_8c5dca763ec2_49 d) (later : Nat) (le : d ≤ later) :
    check_8c5dca763ec2_49 later := reached_later h le
example : ¬ check_8c5dca763ec2_49 20211231 ∧ check_8c5dca763ec2_49 20220101 := by
  unfold check_8c5dca763ec2_49 reached
  decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第十五条　供热工程竣工后，供热企业、房地产开发企业等建设单位应当组织竣工验收，并于验收合格之日起十五日内将竣工验收资料报供热主管部门备案。
供热工程未经验收或者验收不合格的，不得交付使用。
日数余量 · 「十五日内」
-/
def check_43aa2e61ea56_15 := remaining .day 15
theorem rule_43aa2e61ea56_15 (used : Nat) :
    (∃ r : Int, check_43aa2e61ea56_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_43aa2e61ea56_15 .day 14, check_43aa2e61ea56_15 .day 15, check_43aa2e61ea56_15 .day 16, check_43aa2e61ea56_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第五十七条　违反本条例规定，符合集中供热条件的热用户申请供热，供热企业无正当理由拒绝供热的，由供热主管部门责令限期改正，逾期不改正的，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_43aa2e61ea56_57 := inBand 3000000 30000000
theorem rule_43aa2e61ea56_57 (fen : Nat) :
    check_43aa2e61ea56_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_43aa2e61ea56_57 2999999, check_43aa2e61ea56_57 3000000, check_43aa2e61ea56_57 30000000, check_43aa2e61ea56_57 30000001) =
    (false, true, true, false) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第五十八条　违反本条例规定，热用户有妨碍供用热设施正常运行行为的，由供热主管部门责令限期改正，逾期不改正的，对单位热用户可以处一万元以上五万元以下罚款，对个人热用户可以处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_43aa2e61ea56_58 := inBand 1000000 5000000
theorem rule_43aa2e61ea56_58 (fen : Nat) :
    check_43aa2e61ea56_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_43aa2e61ea56_58 999999, check_43aa2e61ea56_58 1000000, check_43aa2e61ea56_58 5000000, check_43aa2e61ea56_58 5000001) =
    (false, true, true, false) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第五十九条　违反本条例规定，危害供热设施安全的，由供热主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下罚款，对个人处五千元以下罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_43aa2e61ea56_59 := inBand 3000000 10000000
theorem rule_43aa2e61ea56_59 (fen : Nat) :
    check_43aa2e61ea56_59 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_43aa2e61ea56_59 2999999, check_43aa2e61ea56_59 3000000, check_43aa2e61ea56_59 10000000, check_43aa2e61ea56_59 10000001) =
    (false, true, true, false) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第六十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_43aa2e61ea56_62 := reached 20231101
theorem rule_43aa2e61ea56_62 (d : Nat) (h : check_43aa2e61ea56_62 d) (later : Nat) (le : d ≤ later) :
    check_43aa2e61ea56_62 later := reached_later h le
example : ¬ check_43aa2e61ea56_62 20231031 ∧ check_43aa2e61ea56_62 20231101 := by
  unfold check_43aa2e61ea56_62 reached
  decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第四十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_01a8c92a13f5_44 := reached 20250301
theorem rule_01a8c92a13f5_44 (d : Nat) (h : check_01a8c92a13f5_44 d) (later : Nat) (le : d ≤ later) :
    check_01a8c92a13f5_44 later := reached_later h le
example : ¬ check_01a8c92a13f5_44 20250228 ∧ check_01a8c92a13f5_44 20250301 := by
  unfold check_01a8c92a13f5_44 reached
  decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第十一条　饲养犬只实行免疫接种制度。养犬人应当在以下时限内，将犬只送至农业农村部门公布的犬只免疫网点接受狂犬病免疫接种：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他未免疫犬只，自养犬人取得犬只之日起十五日内。
农业农村部门应当按照合理布局、方便接种的原则设置犬只免疫网点，组织狂犬病免疫接种工作，发放狂犬病免疫证明，并将犬只免疫信息及时录入养犬管理信息系统。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_8d0b85326c95_11 := remaining .day 15
theorem rule_8d0b85326c95_11 (used : Nat) :
    (∃ r : Int, check_8d0b85326c95_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d0b85326c95_11 .day 14, check_8d0b85326c95_11 .day 15, check_8d0b85326c95_11 .day 16, check_8d0b85326c95_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第十六条　公安机关自收到养犬登记申请材料之日起三个工作日内进行审核。符合养犬登记条件的，应当予以登记，并发放养犬登记证和犬牌；不符合登记条件的，不予登记，并书面说明理由，告知申请人十日内将犬只自行妥善处置或者送交犬只收容场所。
养犬登记证、犬牌毁损、遗失的，养犬人应当在十五日内补办。
工作日数余量 · 「自收到养犬登记申请材料之日起三个工作日内」
-/
def check_8d0b85326c95_16 := remaining .workday 3
theorem rule_8d0b85326c95_16 (used : Nat) :
    (∃ r : Int, check_8d0b85326c95_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8d0b85326c95_16 .workday 2, check_8d0b85326c95_16 .workday 3, check_8d0b85326c95_16 .workday 4, check_8d0b85326c95_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第十八条　有下列情形之一的，养犬人应当自下列事项发生之日起十五日内，持养犬登记证及相关材料向公安机关申请办理变更或者注销登记：
（一）养犬人住址或者地址变更的；
（二）饲养的犬只出售或者赠与他人的；
（三）放弃饲养犬只，并送交犬只收容场所的；
（四）饲养的犬只死亡或者失踪的。
任一情形 · 「有下列情形之一的，养犬人应当自下列事项发生之日起十五日内，持养犬登记证及相关材料向公安机关申请办理变更或者注销登记：」
-/
def check_8d0b85326c95_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8d0b85326c95_18 (x1 x2 x3 x4 : Bool) :
    check_8d0b85326c95_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8d0b85326c95_18, and_assoc]
example : (check_8d0b85326c95_18 false false false false, check_8d0b85326c95_18 false false false true, check_8d0b85326c95_18 true false false false) =
    (false, true, true) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第三十九条　违反本条例规定，养犬人有下列行为之一的，由公安机关按照下列规定处理:
（一）在重点管理区饲养犬只超过限养数量的，责令限期改正，并按每只处五百元罚款；逾期未改正的，没收犬只。
（二）在重点管理区未办理养犬登记或者续签手续的，责令限期改正，并对个人按每只处五百元罚款，对单位按每只处一千元罚款；逾期未改正的，没收犬只。
（三）在重点管理区饲养禁养犬只的，责令限期改正，并对个人按每只处一千元罚款，对单位按每只处二千元罚款；逾期未改正的，没收犬只。
（四）携带禁养犬只进入重点管理区的，责令改正，并对个人处五十元以上二百元以下罚款，对单位处五百元以上一千元以下罚款；拒不改正的，没收犬只。
（五）饲养犬只干扰他人正常生活、放任犬只恐吓他人或者驱使犬只伤害他人的，以及伪造、变造、买卖养犬有关证件的，依法承担相应法律责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8d0b85326c95_39 := inBand 5000 20000
theorem rule_8d0b85326c95_39 (fen : Nat) :
    check_8d0b85326c95_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8d0b85326c95_39 4999, check_8d0b85326c95_39 5000, check_8d0b85326c95_39 20000, check_8d0b85326c95_39 20001) =
    (false, true, true, false) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第四十条　违反本条例规定，养犬人有下列行为之一的，由城市管理部门按照下列规定处理：
（一）侵占楼道、通道、绿地等公共区域养犬的，责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
（二）在重点管理区携犬出户未佩戴犬牌的，未用犬绳（链）牵领或者犬绳（链）不合标准的，责令改正；拒不改正的，处五十元罚款。
（三）在重点管理区携犬出户不即时清理犬粪的，责令改正；拒不改正的，处二十元以上一百元以下罚款。
（四）携犬进入设有犬只禁入标识的城市公园、广场等场所的，责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_8d0b85326c95_40 := inBand 50000 100000
theorem rule_8d0b85326c95_40 (fen : Nat) :
    check_8d0b85326c95_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_8d0b85326c95_40 49999, check_8d0b85326c95_40 50000, check_8d0b85326c95_40 100000, check_8d0b85326c95_40 100001) =
    (false, true, true, false) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第四十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_8d0b85326c95_44 := reached 20210101
theorem rule_8d0b85326c95_44 (d : Nat) (h : check_8d0b85326c95_44 d) (later : Nat) (le : d ≤ later) :
    check_8d0b85326c95_44 later := reached_later h le
example : ¬ check_8d0b85326c95_44 20201231 ∧ check_8d0b85326c95_44 20210101 := by
  unfold check_8d0b85326c95_44 reached
  decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文
第六十条　负责地方性法规实施的单位，应当自制定、修改的地方性法规实施满一年之日起三十日内，向市人民代表大会常务委员会书面报告地方性法规实施情况。
日数余量 · 「自制定、修改的地方性法规实施满一年之日起三十日内」
-/
def check_36473c9b213a_60 := remaining .day 30
theorem rule_36473c9b213a_60 (used : Nat) :
    (∃ r : Int, check_36473c9b213a_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_36473c9b213a_60 .day 29, check_36473c9b213a_60 .day 30, check_36473c9b213a_60 .day 31, check_36473c9b213a_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文
第二十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7762918f51a3_20 := reached 20230101
theorem rule_7762918f51a3_20 (d : Nat) (h : check_7762918f51a3_20 d) (later : Nat) (le : d ≤ later) :
    check_7762918f51a3_20 later := reached_later h le
example : ¬ check_7762918f51a3_20 20221231 ∧ check_7762918f51a3_20 20230101 := by
  unfold check_7762918f51a3_20 reached
  decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_85f4f6db0340_45 := reached 20240101
theorem rule_85f4f6db0340_45 (d : Nat) (h : check_85f4f6db0340_45 d) (later : Nat) (le : d ≤ later) :
    check_85f4f6db0340_45 later := reached_later h le
example : ¬ check_85f4f6db0340_45 20231231 ∧ check_85f4f6db0340_45 20240101 := by
  unfold check_85f4f6db0340_45 reached
  decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文
第二十四条　违反本条例规定，单位和个人擅自占用居住区共有绿地的，由城市绿化行政主管部门责令限期退还、恢复原状，可以并处一万元以上十万元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_fc2b1d646032_24 := inBand 1000000 10000000
theorem rule_fc2b1d646032_24 (fen : Nat) :
    check_fc2b1d646032_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fc2b1d646032_24 999999, check_fc2b1d646032_24 1000000, check_fc2b1d646032_24 10000000, check_fc2b1d646032_24 10000001) =
    (false, true, true, false) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文
第二十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_fc2b1d646032_26 := reached 20230101
theorem rule_fc2b1d646032_26 (d : Nat) (h : check_fc2b1d646032_26 d) (later : Nat) (le : d ≤ later) :
    check_fc2b1d646032_26 later := reached_later h le
example : ¬ check_fc2b1d646032_26 20221231 ∧ check_fc2b1d646032_26 20230101 := by
  unfold check_fc2b1d646032_26 reached
  decide

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文
第三十六条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_c277aa3a10cc_36 := reached 20260301
theorem rule_c277aa3a10cc_36 (d : Nat) (h : check_c277aa3a10cc_36 d) (later : Nat) (le : d ≤ later) :
    check_c277aa3a10cc_36 later := reached_later h le
example : ¬ check_c277aa3a10cc_36 20260228 ∧ check_c277aa3a10cc_36 20260301 := by
  unfold check_c277aa3a10cc_36 reached
  decide

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文
第二十条　违反本条例规定，在引黄干渠管理范围内，有下列行为之一的，由水行政主管部门责令其纠正违法行为、采取补救措施，并按照下列规定处罚：
（一）修建围堤、阻水渠道、阻水道路，种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）的，可以并处警告、没收违法所得、对个人处二百元以上二千元以下的罚款；对单位处一千元以上一万元以下的罚款；
（二）嬉水、游泳、野营、烧烤的，可以处警告或者一百元以上五百元以下的罚款；
（三）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的，可以并处警告、没收违法所得、对个人处三百元以上三千元以下的罚款；对单位处一千元以上一万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_84f50167c1c4_20 := inBand 20000 200000
theorem rule_84f50167c1c4_20 (fen : Nat) :
    check_84f50167c1c4_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_84f50167c1c4_20 19999, check_84f50167c1c4_20 20000, check_84f50167c1c4_20 200000, check_84f50167c1c4_20 200001) =
    (false, true, true, false) := by decide

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文
第二十四条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_84f50167c1c4_24 := reached 20230401
theorem rule_84f50167c1c4_24 (d : Nat) (h : check_84f50167c1c4_24 d) (later : Nat) (le : d ≤ later) :
    check_84f50167c1c4_24 later := reached_later h le
example : ¬ check_84f50167c1c4_24 20230331 ∧ check_84f50167c1c4_24 20230401 := by
  unfold check_84f50167c1c4_24 reached
  decide

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文
第十条　从事扒鸡生产经营活动，禁止下列行为：
（一）使用病死、毒死或者死因不明以及腐败变质的原料鸡；
（二）使用超过保质期或者变质的辅料；
（三）超范围、超限量使用食品添加剂，或者添加食品添加剂以外的化学物质和其他可能危害人体健康的物质；
（四）标注虚假生产日期、保质期；
（五）以次充好、以假充真，以不合格产品冒充合格产品；
（六）伪造产地，伪造或者冒用他人的厂名、厂址；
（七）广告宣传以虚假或者引人误解的内容欺骗、误导消费者；
（八）侵犯他人的商标权、专利权等知识产权；
（九）其他不符合法律、法规或者食品安全标准的行为。
禁止行为 · 「从事扒鸡生产经营活动，禁止下列行为：」
-/
def check_5203a01d21d4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5203a01d21d4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5203a01d21d4_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5203a01d21d4_10, and_assoc]
example : (check_5203a01d21d4_10 false false false false false false false false false, check_5203a01d21d4_10 false false false false false false false false true, check_5203a01d21d4_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文
第二十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_5203a01d21d4_26 := reached 20210301
theorem rule_5203a01d21d4_26 (d : Nat) (h : check_5203a01d21d4_26 d) (later : Nat) (le : d ≤ later) :
    check_5203a01d21d4_26 later := reached_later h le
example : ¬ check_5203a01d21d4_26 20210228 ∧ check_5203a01d21d4_26 20210301 := by
  unfold check_5203a01d21d4_26 reached
  decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第三十七条　违反本条例第十五条、第十六条、第十七条、第十八条规定的，由城市管理、住房城乡建设、交通运输、水利等主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0470e0d492b7_37 := inBand 1000000 10000000
theorem rule_0470e0d492b7_37 (fen : Nat) :
    check_0470e0d492b7_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0470e0d492b7_37 999999, check_0470e0d492b7_37 1000000, check_0470e0d492b7_37 10000000, check_0470e0d492b7_37 10000001) =
    (false, true, true, false) := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第三十八条　违反本条例第十九条第一款规定的，由城市管理主管部门和住房城乡建设主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
违反本条例第十九条第二款规定的，由城市管理主管部门和住房城乡建设主管部门按照职责责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0470e0d492b7_38 := inBand 1000000 10000000
theorem rule_0470e0d492b7_38 (fen : Nat) :
    check_0470e0d492b7_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0470e0d492b7_38 999999, check_0470e0d492b7_38 1000000, check_0470e0d492b7_38 10000000, check_0470e0d492b7_38 10000001) =
    (false, true, true, false) := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第三十九条　违反本条例第二十条、第二十一条规定的，由生态环境主管部门和城市管理主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0470e0d492b7_39 := inBand 1000000 10000000
theorem rule_0470e0d492b7_39 (fen : Nat) :
    check_0470e0d492b7_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0470e0d492b7_39 999999, check_0470e0d492b7_39 1000000, check_0470e0d492b7_39 10000000, check_0470e0d492b7_39 10000001) =
    (false, true, true, false) := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第四十条　违反本条例第二十四条规定，经批准在街道两侧和公共场地堆放易产生扬尘的物料，未采取密封、覆盖等扬尘污染防治措施的，由城市管理主管部门责令改正；拒不改正的，对个人处五百元以上三千元以下罚款，对单位处三千元以上三万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_0470e0d492b7_40 := inBand 50000 300000
theorem rule_0470e0d492b7_40 (fen : Nat) :
    check_0470e0d492b7_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_0470e0d492b7_40 49999, check_0470e0d492b7_40 50000, check_0470e0d492b7_40 300000, check_0470e0d492b7_40 300001) =
    (false, true, true, false) := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第四十二条　违反本条例第二十七条规定的，由城市管理主管部门和交通运输管理主管部门按照职责责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0470e0d492b7_42 := inBand 500000 5000000
theorem rule_0470e0d492b7_42 (fen : Nat) :
    check_0470e0d492b7_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0470e0d492b7_42 499999, check_0470e0d492b7_42 500000, check_0470e0d492b7_42 5000000, check_0470e0d492b7_42 5000001) =
    (false, true, true, false) := by decide

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文
第四十一条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_ca88c5c4a100_41 := reached 20210501
theorem rule_ca88c5c4a100_41 (d : Nat) (h : check_ca88c5c4a100_41 d) (later : Nat) (le : d ≤ later) :
    check_ca88c5c4a100_41 later := reached_later h le
example : ¬ check_ca88c5c4a100_41 20210430 ∧ check_ca88c5c4a100_41 20210501 := by
  unfold check_ca88c5c4a100_41 reached
  decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第十七条　在文物保护单位的保护范围内，禁止下列行为：
（一）攀爬、踩踏、刻划、涂污等破坏、污染文物；
（二）擅自设置户外广告设施；
（三）修建人造景点；
（四）生产、存放易燃、易爆、有毒、有腐蚀性、有放射性等危害文物安全的物品；
（五）擅自进行爆破、钻探、挖掘等作业或者栽植、移植大型乔木和修建建筑物、构筑物；
（六）建窑、建坟、取土、采石、挖渠、凿井、开矿、毁林、排污、深翻土地；
（七）进行与文物保护无关的其他建设工程；
（八）其他影响文物保护单位安全和环境的行为。
禁止行为 · 「在文物保护单位的保护范围内，禁止下列行为：」
-/
def check_493a620375db_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_493a620375db_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_493a620375db_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_493a620375db_17, and_assoc]
example : (check_493a620375db_17 false false false false false false false false, check_493a620375db_17 false false false false false false false true, check_493a620375db_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第二十一条　在工程建设和生产活动中，发现文物或者疑似文物的，应当按照下列程序处置：
（一）施工单位或者生产经营者应当立即停止工程施工或者生产活动，保护好现场，并及时向县（市、区）文物行政部门和公安机关报告，并向文物行政部门上交出土文物； 
（二）县（市、区）文物行政部门和公安机关接到报告后，应当立即赶到现场，依法采取保护措施； 
（三）县（市、区）文物行政部门应当在七日内提出处理意见，需要进行考古勘探、发掘的，依法组织实施；
（四）发现重要文物需要实施原址保护的，县级以上人民政府与建设单位协商后，可以另行安排用地或者收回土地使用权、退还已交纳的土地出让金；造成建设单位或者生产经营者经济损失的，依法给予补偿。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。
日数余量 · 「七日内」
-/
def check_493a620375db_21 := remaining .day 7
theorem rule_493a620375db_21 (used : Nat) :
    (∃ r : Int, check_493a620375db_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_493a620375db_21 .day 6, check_493a620375db_21 .day 7, check_493a620375db_21 .day 8, check_493a620375db_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第三十五条　加强文物行政执法和刑事司法衔接，建立文物行政部门和公安、司法机关案情通报、案件移送等制度。
人民法院、人民检察院、公安机关、工商行政管理（市场监督管理）和海关依法追缴、没收的文物，应当登记造册，妥善保管，并在结案后三十日内无偿交还失主或者移交同级文物行政部门。
日数余量 · 「三十日内」
-/
def check_493a620375db_35 := remaining .day 30
theorem rule_493a620375db_35 (used : Nat) :
    (∃ r : Int, check_493a620375db_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_493a620375db_35 .day 29, check_493a620375db_35 .day 30, check_493a620375db_35 .day 31, check_493a620375db_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文
第十九条　违反本条例第五条、第六条、第七条、第十条规定，在禁止燃放烟花爆竹的区域、地点和时间燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处三百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反本条例第八条规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处五百元罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_12ed4f91317e_19 := inBand 30000 50000
theorem rule_12ed4f91317e_19 (fen : Nat) :
    check_12ed4f91317e_19 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_12ed4f91317e_19 29999, check_12ed4f91317e_19 30000, check_12ed4f91317e_19 50000, check_12ed4f91317e_19 50001) =
    (false, true, true, false) := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文
第二十条　违反本条例第十一条规定，在禁止燃放烟花爆竹区域和地点内销售烟花爆竹的，由应急管理部门责令停止违法行为，处二万元以上十万元以下罚款，并没收烟花爆竹及违法所得；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_12ed4f91317e_20 := inBand 2000000 10000000
theorem rule_12ed4f91317e_20 (fen : Nat) :
    check_12ed4f91317e_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_12ed4f91317e_20 1999999, check_12ed4f91317e_20 2000000, check_12ed4f91317e_20 10000000, check_12ed4f91317e_20 10000001) =
    (false, true, true, false) := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文
第二十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_12ed4f91317e_23 := reached 20210101
theorem rule_12ed4f91317e_23 (d : Nat) (h : check_12ed4f91317e_23 d) (later : Nat) (le : d ≤ later) :
    check_12ed4f91317e_23 later := reached_later h le
example : ¬ check_12ed4f91317e_23 20201231 ∧ check_12ed4f91317e_23 20210101 := by
  unfold check_12ed4f91317e_23 reached
  decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文
第九条　新建、改建、扩建建设工程，不得影响燃气设施安全。
建设工程开工前，建设单位或者施工单位应当向燃气经营企业、燃气管理部门或者城建档案管理机构查明地下燃气设施的相关情况，接到查询请求的相关机构应当在三个工作日内给予书面答复。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全；管道燃气经营企业应当派专业人员进行现场指导。法律、法规另有规定的，依照有关法律、法规的规定执行。
因建设工程施工确需改装、迁移、拆除市政燃气设施的，建设单位应当与管道燃气经营企业协商并制定改动方案，报燃气管理部门批准，费用由建设单位承担。
工作日数余量 · 「三个工作日内」
-/
def check_02cc5790fb53_9 := remaining .workday 3
theorem rule_02cc5790fb53_9 (used : Nat) :
    (∃ r : Int, check_02cc5790fb53_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_02cc5790fb53_9 .workday 2, check_02cc5790fb53_9 .workday 3, check_02cc5790fb53_9 .workday 4, check_02cc5790fb53_9 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文
第二十八条　违反本条例规定有下列行为之一的，由燃气管理部门责令限期改正，处一万元以上十万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
（一）燃气经营企业未履行必要告知义务擅自停止供气、调整供气量的；
（二）燃气经营企业未对燃气用户的燃气设施定期进行安全检查的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_02cc5790fb53_28 := inBand 1000000 10000000
theorem rule_02cc5790fb53_28 (fen : Nat) :
    check_02cc5790fb53_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_02cc5790fb53_28 999999, check_02cc5790fb53_28 1000000, check_02cc5790fb53_28 10000000, check_02cc5790fb53_28 10000001) =
    (false, true, true, false) := by decide

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文
第四十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_26e356267ebd_46 := reached 20250101
theorem rule_26e356267ebd_46 (d : Nat) (h : check_26e356267ebd_46 d) (later : Nat) (le : d ≤ later) :
    check_26e356267ebd_46 later := reached_later h le
example : ¬ check_26e356267ebd_46 20241231 ∧ check_26e356267ebd_46 20250101 := by
  unfold check_26e356267ebd_46 reached
  decide

end LocalLaw.Supplement
