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

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文
第二十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_84cd01a5f514_24 := reached 20220101
theorem rule_84cd01a5f514_24 (d : Nat) (h : check_84cd01a5f514_24 d) (later : Nat) (le : d ≤ later) :
    check_84cd01a5f514_24 later := reached_later h le
example : ¬ check_84cd01a5f514_24 20211231 ∧ check_84cd01a5f514_24 20220101 := by
  unfold check_84cd01a5f514_24 reached
  decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第四十二条　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和保山人大网、市级主要媒体上刊载，以常务委员会公报上刊登的地方性法规文本为标准文本。
地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_6ff3f224b483_42 := remaining .day 30
theorem rule_6ff3f224b483_42 (used : Nat) :
    (∃ r : Int, check_6ff3f224b483_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ff3f224b483_42 .day 29, check_6ff3f224b483_42 .day 30, check_6ff3f224b483_42 .day 31, check_6ff3f224b483_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第四十三条　常务委员会在地方性法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_6ff3f224b483_43 := remaining .day 15
theorem rule_6ff3f224b483_43 (used : Nat) :
    (∃ r : Int, check_6ff3f224b483_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ff3f224b483_43 .day 14, check_6ff3f224b483_43 .day 15, check_6ff3f224b483_43 .day 16, check_6ff3f224b483_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十二条　在和顺古镇风貌协调区内禁止下列行为：
（一）开垦、填埋、占用湿地，擅自改变湿地用途；
（二）擅自进行爆破、取土、挖沙、采石、围填水面；
（三）设置、张贴损坏或者影响风貌的标牌、广告、招贴；
（四）在街道两侧和公共场所堆放建筑物料，搭建建筑物、构筑物或者其他设施；
（五）在历史建筑物、历史构筑物上刻划、涂污；
（六）露天焚烧垃圾、秸杆；
（七）法律、法规规定的其他禁止性行为。
禁止行为 · 「在和顺古镇风貌协调区内禁止下列行为：」
-/
def check_28c0b26859f3_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_28c0b26859f3_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_28c0b26859f3_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_28c0b26859f3_22, and_assoc]
example : (check_28c0b26859f3_22 false false false false false false false, check_28c0b26859f3_22 false false false false false false true, check_28c0b26859f3_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十三条　在和顺古镇建设控制区内除第二十二条禁止的行为外，还禁止下列行为：
（一）损毁确定保护的建筑物、构筑物以及其他设施；
（二）破坏古民居、古建筑中的门、窗、牌、匾以及其他装饰构件；
（三）擅自在建筑物屋顶以及外立面使用反光材料，架设阳光棚、雨棚、钢架房、铁皮房、水塔、太阳能等附属设施。
禁止行为 · 「在和顺古镇建设控制区内除第二十二条禁止的行为外，还禁止下列行为：」
-/
def check_28c0b26859f3_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28c0b26859f3_23 (x1 x2 x3 : Bool) :
    check_28c0b26859f3_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28c0b26859f3_23, and_assoc]
example : (check_28c0b26859f3_23 false false false, check_28c0b26859f3_23 false false true, check_28c0b26859f3_23 true false false) =
    (false, true, true) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十四条　在和顺古镇核心保护区内除第二十二条、第二十三条禁止的行为外，还禁止下列行为：
（一）擅自破墙开店；
（二）使用高噪音设施设备招揽顾客、举行活动；
（三）擅自在公共区域摆摊设点。
禁止行为 · 「在和顺古镇核心保护区内除第二十二条、第二十三条禁止的行为外，还禁止下列行为：」
-/
def check_28c0b26859f3_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28c0b26859f3_24 (x1 x2 x3 : Bool) :
    check_28c0b26859f3_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28c0b26859f3_24, and_assoc]
example : (check_28c0b26859f3_24 false false false, check_28c0b26859f3_24 false false true, check_28c0b26859f3_24 true false false) =
    (false, true, true) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十六条　违反本条例第二十二条规定的，由负责和顺古镇保护和管理的机构按下列规定处罚：
（一）违反第一项规定的，责令限期恢复原状，并处每平方米50元以上100元以下罚款；
（二）违反第二项规定的，责令停止违法行为，限期修复；逾期不修复的，由有关部门组织修复，所需修复费用由行为人承担，对行为人并处1万元以上10万元以下的罚款；
（三）违反第三项规定的，责令限期改正，恢复原状；逾期不改正的，对个人处200元以上2000元以下罚款，对单位处2000元以上2万元以下的罚款；
（四）违反第四项规定的，责令停止违法行为，限期改正，可以并处100元以上500元以下的罚款；
（五）违反第五项规定的，责令恢复原状或者采取其他补救措施，处50元的罚款；
（六）违反第六项规定的，责令改正，可以并处500元以上2000元以下的罚款。
罚款区间 · 「50元以上100元以下罚款」
-/
def check_28c0b26859f3_26 := inBand 5000 10000
theorem rule_28c0b26859f3_26 (fen : Nat) :
    check_28c0b26859f3_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_28c0b26859f3_26 4999, check_28c0b26859f3_26 5000, check_28c0b26859f3_26 10000, check_28c0b26859f3_26 10001) =
    (false, true, true, false) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十七条　违反本条例第二十三条规定的，由负责和顺古镇保护和管理的机构按下列规定处罚：
（一）违反第一项、第二项规定的，责令停止违法行为，限期改正或者采取其他补救措施；逾期不改正或者未采取其他补救措施的，处1万元以上10万元以下的罚款；情节严重的，处10万元以上50万元以下的罚款；
（二）违反第三项规定的，责令限期改正，恢复原状；逾期不改正的，指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担，并处200元以上1000元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_28c0b26859f3_27 := inBand 1000000 10000000
theorem rule_28c0b26859f3_27 (fen : Nat) :
    check_28c0b26859f3_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_28c0b26859f3_27 999999, check_28c0b26859f3_27 1000000, check_28c0b26859f3_27 10000000, check_28c0b26859f3_27 10000001) =
    (false, true, true, false) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十八条　违反本条例第二十四条规定的，由负责和顺古镇保护和管理的机构按下列规定处罚：
（一）违反第一项规定的，责令停止违法行为，限期改正或者采取其他补救措施；逾期不改正或者未采取其他补救措施的，处1万元以上10万元以下的罚款；情节严重的，处10万元以上50万元以下的罚款；
（二）违反第二项规定的，予以警告；警告后不改正的，处200元以上500元以下的罚款；
（三）违反第三项规定的，责令改正，可以并处300元以上3000以下的罚款；情节严重的，处3000元以上3万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_28c0b26859f3_28 := inBand 1000000 10000000
theorem rule_28c0b26859f3_28 (fen : Nat) :
    check_28c0b26859f3_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_28c0b26859f3_28 999999, check_28c0b26859f3_28 1000000, check_28c0b26859f3_28 10000000, check_28c0b26859f3_28 10000001) =
    (false, true, true, false) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第三十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_28c0b26859f3_32 := reached 20210701
theorem rule_28c0b26859f3_32 (d : Nat) (h : check_28c0b26859f3_32 d) (later : Nat) (le : d ≤ later) :
    check_28c0b26859f3_32 later := reached_later h le
example : ¬ check_28c0b26859f3_32 20210630 ∧ check_28c0b26859f3_32 20210701 := by
  unfold check_28c0b26859f3_32 reached
  decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第十四条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、口香糖、易拉罐、塑料瓶、玻璃瓶、包装袋等废弃物；
（三）乱扔动物尸体，乱倒污水、食物残渣、粪便；
（四）焚烧垃圾、秸秆等其他废弃物；
（五）向河道、湖泊、池塘等公共水域扫入、倾倒垃圾等废弃物；
（六）其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_d7c4982696b7_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d7c4982696b7_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d7c4982696b7_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d7c4982696b7_14, and_assoc]
example : (check_d7c4982696b7_14 false false false false false false, check_d7c4982696b7_14 false false false false false true, check_d7c4982696b7_14 true false false false false false) =
    (false, true, true) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十四条　违反本条例第十二条规定的，责令限期改正；拒不改正的，对个人处50元以上200元以下罚款，对单位处500元以上5000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d7c4982696b7_24 := inBand 5000 20000
theorem rule_d7c4982696b7_24 (fen : Nat) :
    check_d7c4982696b7_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d7c4982696b7_24 4999, check_d7c4982696b7_24 5000, check_d7c4982696b7_24 20000, check_d7c4982696b7_24 20001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十五条　违反本条例第十三条规定的，责令改正，可以并处300元以上3000元以下罚款；情节严重的，处3000元以上3万元以下罚款；造成损坏的，依法承担赔偿责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_d7c4982696b7_25 := inBand 30000 300000
theorem rule_d7c4982696b7_25 (fen : Nat) :
    check_d7c4982696b7_25 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_d7c4982696b7_25 29999, check_d7c4982696b7_25 30000, check_d7c4982696b7_25 300000, check_d7c4982696b7_25 300001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十六条　违反本条例第十四条规定的，按照下列规定处罚：
1.  违反第一项、第二项规定的，予以警告，可以并处50元以上200元以下罚款；
2.  违反第三项规定的，责令改正，可以并处300元以上1500元以下罚款；
3.  违反第四项规定的，责令改正，可以并处500元以上2000元以下罚款；
4.  违反第五项规定的，责令停止违法行为，处1000元以上5000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d7c4982696b7_26 := inBand 5000 20000
theorem rule_d7c4982696b7_26 (fen : Nat) :
    check_d7c4982696b7_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d7c4982696b7_26 4999, check_d7c4982696b7_26 5000, check_d7c4982696b7_26 20000, check_d7c4982696b7_26 20001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十七条　违反本条例第十五条规定的，责令改正，对个人可以并处50元以上200元以下罚款；对单位可以并处300元以上3000元以下罚款；情节严重的，处3000元以上3万元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d7c4982696b7_27 := inBand 5000 20000
theorem rule_d7c4982696b7_27 (fen : Nat) :
    check_d7c4982696b7_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d7c4982696b7_27 4999, check_d7c4982696b7_27 5000, check_d7c4982696b7_27 20000, check_d7c4982696b7_27 20001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十八条　违反本条例第十六条规定的，责令限期改正，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_d7c4982696b7_28 := inBand 100000 500000
theorem rule_d7c4982696b7_28 (fen : Nat) :
    check_d7c4982696b7_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d7c4982696b7_28 99999, check_d7c4982696b7_28 100000, check_d7c4982696b7_28 500000, check_d7c4982696b7_28 500001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十条　违反本条例第十八条第一款规定的，责令改正，处2000元以上2万元以下罚款。
违反第二款规定的，责令改正，可以并处100元以上500元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_d7c4982696b7_30 := inBand 200000 2000000
theorem rule_d7c4982696b7_30 (fen : Nat) :
    check_d7c4982696b7_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d7c4982696b7_30 199999, check_d7c4982696b7_30 200000, check_d7c4982696b7_30 2000000, check_d7c4982696b7_30 2000001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十一条　违反本条例第十九条规定的，责令改正；拒不改正的，对个人处50元以上200元以下罚款，对单位处500元以上2000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d7c4982696b7_31 := inBand 5000 20000
theorem rule_d7c4982696b7_31 (fen : Nat) :
    check_d7c4982696b7_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d7c4982696b7_31 4999, check_d7c4982696b7_31 5000, check_d7c4982696b7_31 20000, check_d7c4982696b7_31 20001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十二条　违反本条例第二十条第一款规定的，责令改正；拒不改正的，处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d7c4982696b7_32 := inBand 5000 20000
theorem rule_d7c4982696b7_32 (fen : Nat) :
    check_d7c4982696b7_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d7c4982696b7_32 4999, check_d7c4982696b7_32 5000, check_d7c4982696b7_32 20000, check_d7c4982696b7_32 20001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十三条　违反本条例第二十一条规定的，责令限期改正，处300元以上1500元以下罚款。
罚款区间 · 「300元以上1500元以下罚款」
-/
def check_d7c4982696b7_33 := inBand 30000 150000
theorem rule_d7c4982696b7_33 (fen : Nat) :
    check_d7c4982696b7_33 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 120000 :=
  offset_iff 30000 150000 fen (by decide)
example : (check_d7c4982696b7_33 29999, check_d7c4982696b7_33 30000, check_d7c4982696b7_33 150000, check_d7c4982696b7_33 150001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十四条　违反本条例第二十二条规定的，责令改正，可以并处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_d7c4982696b7_34 := inBand 50000 500000
theorem rule_d7c4982696b7_34 (fen : Nat) :
    check_d7c4982696b7_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d7c4982696b7_34 49999, check_d7c4982696b7_34 50000, check_d7c4982696b7_34 500000, check_d7c4982696b7_34 500001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十五条　违反本条例第二十三条规定的，责令改正；拒不改正的，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_d7c4982696b7_35 := inBand 10000 50000
theorem rule_d7c4982696b7_35 (fen : Nat) :
    check_d7c4982696b7_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d7c4982696b7_35 9999, check_d7c4982696b7_35 10000, check_d7c4982696b7_35 50000, check_d7c4982696b7_35 50001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第三十八条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_d7c4982696b7_38 := reached 20191001
theorem rule_d7c4982696b7_38 (d : Nat) (h : check_d7c4982696b7_38 d) (later : Nat) (le : d ≤ later) :
    check_d7c4982696b7_38 later := reached_later h le
example : ¬ check_d7c4982696b7_38 20190930 ∧ check_d7c4982696b7_38 20191001 := by
  unfold check_d7c4982696b7_38 reached
  decide

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文
第三十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_124ce75c09d8_33 := reached 20230101
theorem rule_124ce75c09d8_33 (d : Nat) (h : check_124ce75c09d8_33 d) (later : Nat) (le : d ≤ later) :
    check_124ce75c09d8_33 later := reached_later h le
example : ¬ check_124ce75c09d8_33 20221231 ∧ check_124ce75c09d8_33 20230101 := by
  unfold check_124ce75c09d8_33 reached
  decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十一条　昌宁田园城市保护区内禁止下列行为：
（一）采石、采砂、取土；
（二）新建、扩建石灰窑、砖瓦窑、石材加工点；
（三）露天焚烧农作物秸秆、可燃废弃物；
（四）新建、改建和扩建不符合田园城市建筑风貌的建筑物、构筑物；
（五）新建、扩建畜禽养殖场、养殖小区；
（六）覆盖、堵截、侵占河道、渠道、水域；在河道内洗沙；
（七）猎捕白鹭、猕猴等国家、省重点保护和有益的或者有重要经济、科学研究价值的野生动物；
（八）擅自在公共区域设置、张贴、喷涂商业广告；
（九）在墓葬规划区外新建墓穴。
禁止行为 · 「昌宁田园城市保护区内禁止下列行为：」
-/
def check_d7ca7bd1ef78_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d7ca7bd1ef78_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d7ca7bd1ef78_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d7ca7bd1ef78_21, and_assoc]
example : (check_d7ca7bd1ef78_21 false false false false false false false false false, check_d7ca7bd1ef78_21 false false false false false false false false true, check_d7ca7bd1ef78_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十二条　一级保护区内还禁止下列行为：
（一）在河西水库、麻地河水库、秧田洼水库库区内从事网箱养殖、垂钓、旅游开发或者其他污染水体的活动；
（二）在右甸河堤坡堆放、存储秸杆、农家肥；
（三）县城北部、南部及九甲片区闲置、荒芜农田；
（四）破坏、移动保护区界桩、标志。
禁止行为 · 「一级保护区内还禁止下列行为：」
-/
def check_d7ca7bd1ef78_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d7ca7bd1ef78_22 (x1 x2 x3 x4 : Bool) :
    check_d7ca7bd1ef78_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d7ca7bd1ef78_22, and_assoc]
example : (check_d7ca7bd1ef78_22 false false false false, check_d7ca7bd1ef78_22 false false false true, check_d7ca7bd1ef78_22 true false false false) =
    (false, true, true) := by decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十六条　违反本条例第二十一条规定，责令停止违法行为，并按照下列规定予以处罚：
（一）违反第一项规定的，没收违法所得，并处5000元以上5万元以下罚款；
（二）违反第二项规定的，限期拆除，并处5000元以上5万元以下罚款；
（三）违反第三项规定的，可以处200元以上2000元以下罚款；
（四）违反第四项规定的，限期拆除，对单位处5万元以上10万元以下罚款，对个人处1万元以上5万元以下罚款；
（五）违反第五项规定的，依照国家畜禽养殖法律、法规规定处罚；
（六）违反第六项规定，覆盖、堵截、侵占河道、渠道、水域的，处1万元以上10万元以下罚款；河道内洗沙的，处1000元以上1万元以下罚款；
（七）违反第七项规定的，依照《中华人民共和国野生动物保护法》等法律、法规规定处罚；
（八）违反第八项规定的，限期拆除，处200元以上2000元以下罚款；
（九）违反第九项规定的，限期拆除。法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，昌宁县人民政府可以依法强制拆除。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_d7ca7bd1ef78_26 := inBand 5000000 10000000
theorem rule_d7ca7bd1ef78_26 (fen : Nat) :
    check_d7ca7bd1ef78_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d7ca7bd1ef78_26 4999999, check_d7ca7bd1ef78_26 5000000, check_d7ca7bd1ef78_26 10000000, check_d7ca7bd1ef78_26 10000001) =
    (false, true, true, false) := by decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十七条　违反本条例第二十二条规定，按照下列规定予以处罚：
（一）违反第一项规定的，责令停止违法行为，对单位处2万元以上10万元以下罚款；对个人处100元以上500元以下罚款；
（二）违反第二项规定的，责令改正，可处200元以下罚款；
（三）违反第三项规定的，依照《中华人民共和国土地管理法》和《基本农田保护条例》等法律、法规规定处罚；
（四）违反第四项规定的，责令改正，赔偿损失，处200元以上1000元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_d7ca7bd1ef78_27 := inBand 2000000 10000000
theorem rule_d7ca7bd1ef78_27 (fen : Nat) :
    check_d7ca7bd1ef78_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d7ca7bd1ef78_27 1999999, check_d7ca7bd1ef78_27 2000000, check_d7ca7bd1ef78_27 10000000, check_d7ca7bd1ef78_27 10000001) =
    (false, true, true, false) := by decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十九条　违反本条例第二十四条第一项、第二项规定的，责令改正，可以处200元以上1000元以下罚款；违反第三项规定的，责令改正，处300元以上3000元以下罚款，情节严重的，处3000元以上3万元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_d7ca7bd1ef78_29 := inBand 20000 100000
theorem rule_d7ca7bd1ef78_29 (fen : Nat) :
    check_d7ca7bd1ef78_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d7ca7bd1ef78_29 19999, check_d7ca7bd1ef78_29 20000, check_d7ca7bd1ef78_29 100000, check_d7ca7bd1ef78_29 100001) =
    (false, true, true, false) := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文
第十七条　在集中式饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建制药、化工、造纸、制革、印染、农药等对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）丢弃或者掩埋动物尸体；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「在集中式饮用水水源准保护区内，禁止下列行为：」
-/
def check_98ccfe2faed2_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_98ccfe2faed2_17 (x1 x2 x3 : Bool) :
    check_98ccfe2faed2_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_98ccfe2faed2_17, and_assoc]
example : (check_98ccfe2faed2_17 false false false, check_98ccfe2faed2_17 false false true, check_98ccfe2faed2_17 true false false) =
    (false, true, true) := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文
第十八条　在集中式饮用水水源二级保护区内，除本条例第十七条禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物、危险废物集中贮存、利用、处置设施、场所或者生活垃圾填埋场；
（四）建设畜禽养殖场、养殖小区；
（五）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（六）建造坟墓；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「在集中式饮用水水源二级保护区内，除本条例第十七条禁止的行为外，还禁止下列行为：」
-/
def check_98ccfe2faed2_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_98ccfe2faed2_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_98ccfe2faed2_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_98ccfe2faed2_18, and_assoc]
example : (check_98ccfe2faed2_18 false false false false false false false, check_98ccfe2faed2_18 false false false false false false true, check_98ccfe2faed2_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文
第十九条　在集中式饮用水水源一级保护区内，除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、餐饮、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「在集中式饮用水水源一级保护区内，除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：」
-/
def check_98ccfe2faed2_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_98ccfe2faed2_19 (x1 x2 x3 : Bool) :
    check_98ccfe2faed2_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_98ccfe2faed2_19, and_assoc]
example : (check_98ccfe2faed2_19 false false false, check_98ccfe2faed2_19 false false true, check_98ccfe2faed2_19 true false false) =
    (false, true, true) := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文
第三十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_98ccfe2faed2_33 := reached 20240101
theorem rule_98ccfe2faed2_33 (d : Nat) (h : check_98ccfe2faed2_33 d) (later : Nat) (le : d ≤ later) :
    check_98ccfe2faed2_33 later := reached_later h le
example : ¬ check_98ccfe2faed2_33 20231231 ∧ check_98ccfe2faed2_33 20240101 := by
  unfold check_98ccfe2faed2_33 reached
  decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第十条　松山战役战场遗址保护范围内禁止下列行为：
（一）破坏遗迹、遗物等遗存；
（二）擅自进行爆破、钻探、挖掘、采矿、采砂、采石、取土等作业；
（三）损毁、擅自移动标识、标志、界桩或者其他纪念、保护、管理设施；
（四）在文物或者纪念、保护、管理设施上刻划、涂污；
（五）违规携带火种和易燃易爆物品进入林区或者野外用火；
（六）擅自兴建坟墓或者设立纪念设施；
（七）擅自摆摊设点、张贴宣传品；
（八）放养畜禽；
（九）违规倾倒或者堆放垃圾、废弃物，违规排放污染物；
（十）其他损害遗址的行为。
禁止行为 · 「松山战役战场遗址保护范围内禁止下列行为：」
-/
def check_43f55ebdc6cc_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_43f55ebdc6cc_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_43f55ebdc6cc_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_43f55ebdc6cc_10, and_assoc]
example : (check_43f55ebdc6cc_10 false false false false false false false false false false, check_43f55ebdc6cc_10 false false false false false false false false false true, check_43f55ebdc6cc_10 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第十四条　违反本条例第十条规定的，由龙陵县文物行政主管部门责令停止违法行为，并按照下列规定进行处罚：
（一）违反第一项、第二项规定之一的，由龙陵县文物行政主管部门或者国土资源行政主管部门责令改正，造成严重后果的，处5万元以上50万元以下的罚款；
（二）违反第三项、第四项规定之一的，由龙陵县文物行政主管部门给予警告，可以并处200元以下的罚款；
（三）违反第五项规定之一的，由龙陵县林业行政主管部门给予警告，对个人并处300元以上3000元以下的罚款，对单位并处1万元以上5万元以下的罚款；
（四）违反第六项规定之一的，由龙陵县民政部门会同文物、住房和城乡建设、国土资源行政主管部门予以取缔，责令恢复原状，并处2000元以上1万元以下的罚款；
（五）违反第七项至第九项规定之一的，由龙陵县文物行政主管部门给予警告，限期改正；逾期不改的，并处100元以上300元以下的罚款；情节严重的，并处300元以上1000元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_43f55ebdc6cc_14 := inBand 5000000 50000000
theorem rule_43f55ebdc6cc_14 (fen : Nat) :
    check_43f55ebdc6cc_14 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_43f55ebdc6cc_14 4999999, check_43f55ebdc6cc_14 5000000, check_43f55ebdc6cc_14 50000000, check_43f55ebdc6cc_14 50000001) =
    (false, true, true, false) := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第十五条　违反本条例第十一条规定的，按照下列规定进行处罚：
（一）违反第一项至第三项规定之一的，由龙陵县文物行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，可以并处5万元以上10万元以下的罚款；情节严重的，并处10万元以上20万元以下的罚款；
（二）违反第四项规定之一的，由龙陵县文物行政主管部门给予警告，造成严重后果的，并处2000元以上2万元以下的罚款；造成文物损坏的，责令赔偿。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_43f55ebdc6cc_15 := inBand 5000000 10000000
theorem rule_43f55ebdc6cc_15 (fen : Nat) :
    check_43f55ebdc6cc_15 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_43f55ebdc6cc_15 4999999, check_43f55ebdc6cc_15 5000000, check_43f55ebdc6cc_15 10000000, check_43f55ebdc6cc_15 10000001) =
    (false, true, true, false) := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第十六条　违反本条例第十二条规定的，由龙陵县文物行政主管部门责令停止违法行为，造成严重后果的，对建设单位或者个人处5万元以上50万元以下的罚款；违法建筑物、构筑物由当地人民政府责令限期拆除；拒不执行的，依法拆除。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def check_43f55ebdc6cc_16 := inBand 5000000 50000000
theorem rule_43f55ebdc6cc_16 (fen : Nat) :
    check_43f55ebdc6cc_16 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_43f55ebdc6cc_16 4999999, check_43f55ebdc6cc_16 5000000, check_43f55ebdc6cc_16 50000000, check_43f55ebdc6cc_16 50000001) =
    (false, true, true, false) := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第二十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_43f55ebdc6cc_20 := reached 20190101
theorem rule_43f55ebdc6cc_20 (d : Nat) (h : check_43f55ebdc6cc_20 d) (later : Nat) (le : d ≤ later) :
    check_43f55ebdc6cc_20 later := reached_later h le
example : ¬ check_43f55ebdc6cc_20 20181231 ∧ check_43f55ebdc6cc_20 20190101 := by
  unfold check_43f55ebdc6cc_20 reached
  decide

end LocalLaw.Supplement
