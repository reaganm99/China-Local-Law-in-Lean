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

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文
第十八条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_9710be20c4a0_18 := reached 20250801
theorem rule_9710be20c4a0_18 (d : Nat) (h : check_9710be20c4a0_18 d) (later : Nat) (le : d ≤ later) :
    check_9710be20c4a0_18 later := reached_later h le
example : ¬ check_9710be20c4a0_18 20250731 ∧ check_9710be20c4a0_18 20250801 := by
  unfold check_9710be20c4a0_18 reached
  decide

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文
第二十二条　漳州古城范围内，禁止下列破坏行为：
（一）损坏或者擅自迁移、拆除不可移动文物，在不可移动文物上刻划、涂污；
（二）损坏或者擅自迁移、拆除历史建筑，擅自改变历史建筑原有的高度、体量、外观形象及色彩，在历史建筑上刻划、涂污；
（三）在古树名木上刻划、涂污或者悬挂物品，破坏古树名木；
（四）破坏、污染古护城河及其设施；
（五）损毁非物质文化遗产组成部分的实物和场所；
（六）修建损害传统格局和历史风貌的建筑物、构筑物和其他设施；
（七）法律、法规禁止的其他行为。
禁止行为 · 「漳州古城范围内，禁止下列破坏行为：」
-/
def check_ee2e672cd247_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ee2e672cd247_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ee2e672cd247_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ee2e672cd247_22, and_assoc]
example : (check_ee2e672cd247_22 false false false false false false false, check_ee2e672cd247_22 false false false false false false true, check_ee2e672cd247_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文
第二十三条　漳州古城范围内，禁止下列影响市容环境卫生的行为：
（一）在建筑物、构筑物、设施或者树木上乱张贴、乱涂画；
（二）违反规定堆放物品、倾倒垃圾、排放污水、废水、油烟；
（三）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
（四）未对商业经营活动中产生的其他噪声采取有效措施造成噪声污染；
（五）影响市容环境卫生的其他行为。
禁止行为 · 「漳州古城范围内，禁止下列影响市容环境卫生的行为：」
-/
def check_ee2e672cd247_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee2e672cd247_23 (x1 x2 x3 x4 x5 : Bool) :
    check_ee2e672cd247_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee2e672cd247_23, and_assoc]
example : (check_ee2e672cd247_23 false false false false false, check_ee2e672cd247_23 false false false false true, check_ee2e672cd247_23 true false false false false) =
    (false, true, true) := by decide

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文
第二十八条　违反本条例第十三条第五款规定，擅自设置、移动、涂改或者损毁保护标志的，由城市管理部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ee2e672cd247_28 := inBand 1000000 5000000
theorem rule_ee2e672cd247_28 (fen : Nat) :
    check_ee2e672cd247_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ee2e672cd247_28 999999, check_ee2e672cd247_28 1000000, check_ee2e672cd247_28 5000000, check_ee2e672cd247_28 5000001) =
    (false, true, true, false) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第四十八条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_a97c2fdcdf8b_48 := remaining .day 15
theorem rule_a97c2fdcdf8b_48 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a97c2fdcdf8b_48 .day 14, check_a97c2fdcdf8b_48 .day 15, check_a97c2fdcdf8b_48 .day 16, check_a97c2fdcdf8b_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第五十三条　专门委员会、常务委员会有关工作机构研究拟定法规解释草案，由主任会议提请常务委员会会议审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，应当自通过之日起十五日内报请省人民代表大会常务委员会批准，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_a97c2fdcdf8b_53 := remaining .day 15
theorem rule_a97c2fdcdf8b_53 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a97c2fdcdf8b_53 .day 14, check_a97c2fdcdf8b_53 .day 15, check_a97c2fdcdf8b_53 .day 16, check_a97c2fdcdf8b_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第五十七条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案应包括备案报告、规章文本、制定说明、公布情况和立法依据表。
日数余量 · 「自公布之日起三十日内」
-/
def check_a97c2fdcdf8b_57 := remaining .day 30
theorem rule_a97c2fdcdf8b_57 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a97c2fdcdf8b_57 .day 29, check_a97c2fdcdf8b_57 .day 30, check_a97c2fdcdf8b_57 .day 31, check_a97c2fdcdf8b_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第五十九条　规章有下列情形之一的，常务委员会应当依法予以撤销：
（一）超越权限的；
（二）违反上位法规定的；
（三）规章的规定不适当，应当予以撤销的；
（四）违背法定程序的。
任一情形 · 「规章有下列情形之一的，常务委员会应当依法予以撤销：」
-/
def check_a97c2fdcdf8b_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a97c2fdcdf8b_59 (x1 x2 x3 x4 : Bool) :
    check_a97c2fdcdf8b_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a97c2fdcdf8b_59, and_assoc]
example : (check_a97c2fdcdf8b_59 false false false false, check_a97c2fdcdf8b_59 false false false true, check_a97c2fdcdf8b_59 true false false false) =
    (false, true, true) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第六十二条　有关专门委员会、常务委员会有关工作机构经审查研究，认为规章存在第五十九条所列情形之一，需要予以纠正的，应当提出书面意见。
常务委员会法制工作委员会应当会同有关专门委员会、常务委员会有关工作机构对书面意见进行研究，认为需要予以纠正的，由常务委员会办公室向市人民政府提出纠正建议。
市人民政府应当在收到纠正建议之日起四十五日内向常务委员会办公室书面反馈处理意见。
日数余量 · 「四十五日内」
-/
def check_a97c2fdcdf8b_62 := remaining .day 45
theorem rule_a97c2fdcdf8b_62 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_a97c2fdcdf8b_62 .day 44, check_a97c2fdcdf8b_62 .day 45, check_a97c2fdcdf8b_62 .day 46, check_a97c2fdcdf8b_62 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第六十四条　主任会议或者法制委员会经审查认为规章存在第五十九条所列情形之一，需要予以纠正的，由常务委员会办公室向市人民政府发出书面审查意见，要求市人民政府自行修改或者废止该规章。
市人民政府应当自收到书面审查意见之日起六十日内将处理情况向常务委员会办公室反馈，常务委员会办公室应当向主任会议或者法制委员会报告。
日数余量 · 「自收到书面审查意见之日起六十日内」
-/
def check_a97c2fdcdf8b_64 := remaining .day 60
theorem rule_a97c2fdcdf8b_64 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a97c2fdcdf8b_64 .day 59, check_a97c2fdcdf8b_64 .day 60, check_a97c2fdcdf8b_64 .day 61, check_a97c2fdcdf8b_64 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第七十条　主任会议根据工作需要，可以决定专门委员会、常务委员会有关工作机构对法规或法规中有关规定进行立法后评估。
评估报告经主任会议决定，提请常务委员会会议审议。审议意见建议修改、废止地方性法规的，专门委员会、常务委员会工作机构应当组织研究；建议完善配套制度或者法规实施工作的，有关国家机关应当在六十日内向专门委员会、常务委员会工作机构反馈处理情况。研究及处理情况应当向主任会议报告。
日数余量 · 「六十日内」
-/
def check_a97c2fdcdf8b_70 := remaining .day 60
theorem rule_a97c2fdcdf8b_70 (used : Nat) :
    (∃ r : Int, check_a97c2fdcdf8b_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a97c2fdcdf8b_70 .day 59, check_a97c2fdcdf8b_70 .day 60, check_a97c2fdcdf8b_70 .day 61, check_a97c2fdcdf8b_70 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文
第二十一条　违反本办法第十一条规定，农民专业合作社、家庭农场、家庭林场等从事农业生产活动的单位未建立农药使用量台账，或者未按照规定保存台账的，由农业农村、林业主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下的罚款。
违反本办法第十一条规定，农民专业合作社、家庭农场、家庭林场等从事农业生产活动的单位未建立化肥、农用薄膜使用量台账，或者未按照规定保存台账的，由农业农村、林业主管部门责令改正；拒不改正或者情节严重的，处二百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_14f6752e9731_21 := inBand 200000 2000000
theorem rule_14f6752e9731_21 (fen : Nat) :
    check_14f6752e9731_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_14f6752e9731_21 199999, check_14f6752e9731_21 200000, check_14f6752e9731_21 2000000, check_14f6752e9731_21 2000001) =
    (false, true, true, false) := by decide

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文
第二十三条　违反本办法第十七条规定，占用耕地从事陆域海水兑淡养殖破坏种植条件的，由自然资源主管部门、农业农村主管部门责令限期改正或者治理，可以按占用面积处耕地开垦费五倍以上十倍以下的罚款。
违反本办法第十七条规定，占用耕地从事陆域海水兑淡养殖造成农用地盐渍化的，由农业农村主管部门责令限期改正或者治理，可以按占用面积处耕地开垦费五倍以上十倍以下的罚款。
违反本办法第十七条规定，占用耕地从事陆域海水兑淡养殖造成地下水污染的，由生态环境主管部门责令限期改正或者治理，消除污染，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_14f6752e9731_23 := inBand 3000000 30000000
theorem rule_14f6752e9731_23 (fen : Nat) :
    check_14f6752e9731_23 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_14f6752e9731_23 2999999, check_14f6752e9731_23 3000000, check_14f6752e9731_23 30000000, check_14f6752e9731_23 30000001) =
    (false, true, true, false) := by decide

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文
第二十条　本规定自2019年1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_9d8a6119fcd8_20 := reached 20190101
theorem rule_9d8a6119fcd8_20 (d : Nat) (h : check_9d8a6119fcd8_20 d) (later : Nat) (le : d ≤ later) :
    check_9d8a6119fcd8_20 later := reached_later h le
example : ¬ check_9d8a6119fcd8_20 20181231 ∧ check_9d8a6119fcd8_20 20190101 := by
  unfold check_9d8a6119fcd8_20 reached
  decide

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文
第七条　养犬人应当按照以下规定到免疫定点机构定期为犬只接种狂犬病疫苗，领取犬只免疫证明、植入犬只电子芯片：
（一）幼犬犬龄满三个月之日起十五日内；
（二）已经取得犬只免疫证明的，有效期届满前一个月内；
（三）其他犬只自取得之日起十五日内。
日数余量 · 「自取得之日起十五日内」
-/
def check_f3eb0da1cca9_7 := remaining .day 15
theorem rule_f3eb0da1cca9_7 (used : Nat) :
    (∃ r : Int, check_f3eb0da1cca9_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f3eb0da1cca9_7 .day 14, check_f3eb0da1cca9_7 .day 15, check_f3eb0da1cca9_7 .day 16, check_f3eb0da1cca9_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文
第八条　养犬人自犬只取得狂犬病免疫证明之日起三十日内，向所在地的城市管理部门申请办理养犬登记。
犬只登记事项发生变更的，养犬人应当自变更之日起三十日内，持原养犬登记和变更事项证明材料到原登记部门办理变更登记。
犬只免疫有效期满未按照规定疫苗接种的，由城市管理部门注销养犬登记。
日数余量 · 「自犬只取得狂犬病免疫证明之日起三十日内」
-/
def check_f3eb0da1cca9_8 := remaining .day 30
theorem rule_f3eb0da1cca9_8 (used : Nat) :
    (∃ r : Int, check_f3eb0da1cca9_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3eb0da1cca9_8 .day 29, check_f3eb0da1cca9_8 .day 30, check_f3eb0da1cca9_8 .day 31, check_f3eb0da1cca9_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文
第十一条　有下列情形之一的，由城市管理部门予以处罚：
（一）饲养禁养犬的，没收犬只，并按每只二千元处以罚款；
（二）饲养犬只未办理养犬登记的，责令限期改正，处五百元以上一千元以下罚款；逾期不改正的，没收犬只；
（三）携犬乘坐电梯或者上下楼梯时，未采取为犬只佩戴嘴（头）套、怀抱犬只或者将犬只装入犬笼、犬袋等安全措施的，处警告；警告后不改正的，处二百元罚款，情节严重的，处二百元以上五百元以下罚款；
（四）携犬外出未即时清理犬只排泄物的，责令改正；拒不改正的，处一百元以上五百元以下罚款；
（五）养犬人遗弃犬只的，处一千元罚款。
任一情形 · 「有下列情形之一的，由城市管理部门予以处罚：」
-/
def check_f3eb0da1cca9_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3eb0da1cca9_11 (x1 x2 x3 x4 x5 : Bool) :
    check_f3eb0da1cca9_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3eb0da1cca9_11, and_assoc]
example : (check_f3eb0da1cca9_11 false false false false false, check_f3eb0da1cca9_11 false false false false true, check_f3eb0da1cca9_11 true false false false false) =
    (false, true, true) := by decide

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文
第十二条　有下列情形之一的，由公安机关予以处罚：
（一）携犬外出未使用犬绳（链）或者使用长度超过一点五米犬绳（链）的，处警告；警告后不改正的，处二百元罚款，情节严重的，处二百元以上五百元以下罚款；
（二）携犬进入禁止进入的场所的，处警告；警告后不改正的，处二百元罚款；情节严重的，处二百元以上五百元以下罚款；
（三）养犬干扰他人正常生活，放任犬只恐吓他人或者驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》的规定处罚。
任一情形 · 「有下列情形之一的，由公安机关予以处罚：」
-/
def check_f3eb0da1cca9_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f3eb0da1cca9_12 (x1 x2 x3 : Bool) :
    check_f3eb0da1cca9_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f3eb0da1cca9_12, and_assoc]
example : (check_f3eb0da1cca9_12 false false false, check_f3eb0da1cca9_12 false false true, check_f3eb0da1cca9_12 true false false) =
    (false, true, true) := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第三十二条　违反本条例第十八条第二款规定，垃圾等废弃物焚烧企业未按照规定对二噁英污染排放情况进行监测的，由市人民政府生态环境主管部门或者其派出机构责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_63f46cd41419_32 := inBand 2000000 20000000
theorem rule_63f46cd41419_32 (fen : Nat) :
    check_63f46cd41419_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_63f46cd41419_32 1999999, check_63f46cd41419_32 2000000, check_63f46cd41419_32 20000000, check_63f46cd41419_32 20000001) =
    (false, true, true, false) := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第三十三条　违反本条例第二十条第三款规定，储油库、储气库、加油加气站以及原油成品油码头，未按照规定对油气排放进行检测或者未如实报送油气排放检测报告的，由市人民政府生态环境主管部门或者其派出机构责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_63f46cd41419_33 := inBand 2000000 20000000
theorem rule_63f46cd41419_33 (fen : Nat) :
    check_63f46cd41419_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_63f46cd41419_33 1999999, check_63f46cd41419_33 2000000, check_63f46cd41419_33 20000000, check_63f46cd41419_33 20000001) =
    (false, true, true, false) := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第三十五条　违反本条例第二十七条第一款规定，建设工程施工单位未按照有关规定安装扬尘在线监测设施，并保证监测设施正常运行的，由有关部门根据部门职责依法责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_63f46cd41419_35 := inBand 1000000 10000000
theorem rule_63f46cd41419_35 (fen : Nat) :
    check_63f46cd41419_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_63f46cd41419_35 999999, check_63f46cd41419_35 1000000, check_63f46cd41419_35 10000000, check_63f46cd41419_35 10000001) =
    (false, true, true, false) := by decide

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文
第二十条　在市区内河管理范围内，禁止下列行为：
（一）从事洗涤、游泳等可能污染水体的活动；
（二）种植阻碍行洪的林木、高秆作物或者擅自砍伐树木；
（三）倾倒渣土、泥浆、垃圾或者其他废弃物；
（四）违法排放污水；
（五）在界桩、标识牌上张贴、涂污、刻划或者移动、拆除、损毁界桩、标识牌；
（六）法律法规规定的其他损坏市区内河设施和破坏市区内河生态环境的行为。
禁止行为 · 「在市区内河管理范围内，禁止下列行为：」
-/
def check_f69eb893d04a_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f69eb893d04a_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f69eb893d04a_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f69eb893d04a_20, and_assoc]
example : (check_f69eb893d04a_20 false false false false false false, check_f69eb893d04a_20 false false false false false true, check_f69eb893d04a_20 true false false false false false) =
    (false, true, true) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第九条　建设单位、施工单位或者建筑垃圾运输单位，应当向城市管理主管部门提出申请，获得城市建筑垃圾处置核准后，方可处置。
城市管理主管部门应当在接到申请后的二十日内作出是否核准的决定。予以核准的，颁发核准文件；不予核准的，应当告知申请人，并说明理由。
城市建筑垃圾处置核准的具体条件按照国家有关规定执行。
日数余量 · 「二十日内」
-/
def check_06ea1a0f2454_9 := remaining .day 20
theorem rule_06ea1a0f2454_9 (used : Nat) :
    (∃ r : Int, check_06ea1a0f2454_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_06ea1a0f2454_9 .day 19, check_06ea1a0f2454_9 .day 20, check_06ea1a0f2454_9 .day 21, check_06ea1a0f2454_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第二十七条　违反本办法第九条第一款规定，建设单位、施工单位或者建筑垃圾运输单位未经核准擅自处置建筑垃圾的，由城市管理主管部门责令改正，处十万元以上一百万元以下罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_06ea1a0f2454_27 := inBand 10000000 100000000
theorem rule_06ea1a0f2454_27 (fen : Nat) :
    check_06ea1a0f2454_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_06ea1a0f2454_27 9999999, check_06ea1a0f2454_27 10000000, check_06ea1a0f2454_27 100000000, check_06ea1a0f2454_27 100000001) =
    (false, true, true, false) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第二十八条　违反本办法第十条第二项和第十一条第一款第三项规定，施工单位未及时清运工程施工中产生的建筑垃圾，由城市管理主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_06ea1a0f2454_28 := inBand 10000000 100000000
theorem rule_06ea1a0f2454_28 (fen : Nat) :
    check_06ea1a0f2454_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_06ea1a0f2454_28 9999999, check_06ea1a0f2454_28 10000000, check_06ea1a0f2454_28 100000000, check_06ea1a0f2454_28 100000001) =
    (false, true, true, false) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第三十条　违反本办法第十九条第一项规定，建筑垃圾运输单位未按照规定的时间、路线运输建筑垃圾的，由公安机关交通管理部门依法处理。
违反本办法第十九条第二项规定，建筑垃圾运输单位未将建筑垃圾运输至建筑垃圾消纳场或者核准处置地点的，由城市管理主管部门处一万元以上三万元以下的罚款。
违反本办法第十九条第三项规定，建筑垃圾运输单位在运输过程中未密闭运输建筑垃圾或者沿途遗撒、泄漏建筑垃圾的，由城市管理主管部门责令限期改正，处二千元以上二万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_06ea1a0f2454_30 := inBand 1000000 3000000
theorem rule_06ea1a0f2454_30 (fen : Nat) :
    check_06ea1a0f2454_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_06ea1a0f2454_30 999999, check_06ea1a0f2454_30 1000000, check_06ea1a0f2454_30 3000000, check_06ea1a0f2454_30 3000001) =
    (false, true, true, false) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第三十二条　违反本办法第二十二条第一项规定，建筑垃圾消纳场消纳工业垃圾、生活垃圾和有毒有害垃圾的，由城市管理主管部门责令限期改正，给予警告，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_06ea1a0f2454_32 := inBand 500000 1000000
theorem rule_06ea1a0f2454_32 (fen : Nat) :
    check_06ea1a0f2454_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_06ea1a0f2454_32 499999, check_06ea1a0f2454_32 500000, check_06ea1a0f2454_32 1000000, check_06ea1a0f2454_32 1000001) =
    (false, true, true, false) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第三十三条　违反本办法第二十三条第一款规定，建筑垃圾消纳场未经批准擅自关闭或者无正当理由拒绝消纳建筑垃圾的，由城市管理主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_06ea1a0f2454_33 := inBand 1000000 10000000
theorem rule_06ea1a0f2454_33 (fen : Nat) :
    check_06ea1a0f2454_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06ea1a0f2454_33 999999, check_06ea1a0f2454_33 1000000, check_06ea1a0f2454_33 10000000, check_06ea1a0f2454_33 10000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第十条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、无障碍设施使用的；
（三）妨碍生产或者居民生活，损害市容市貌的；
（四）利用危房或者危及建筑物、构筑物使用安全的；
（五）利用行道树、绿化隔离带或者损毁绿地的；
（六）利用道路隔离栏、人行天桥护栏、高架轨道隔声墙、道路以及桥梁防撞墙与隔声墙的；
（七）在河道、防洪堤的安全防护范围的；
（八）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者县级以上地方人民政府禁止设置户外广告的区域设置的；
（九）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_5385b59c8073_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5385b59c8073_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5385b59c8073_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5385b59c8073_10, and_assoc]
example : (check_5385b59c8073_10 false false false false false false false false false, check_5385b59c8073_10 false false false false false false false false true, check_5385b59c8073_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第十四条　县（区）城市管理部门应当对大型户外广告设置人提交的申请材料进行审查。符合法定条件、标准的，应当在二十个工作日内依法作出准予许可的书面决定；依法作出不予许可书面决定的，应当说明理由，并告知申请人享有的救济权利和途径。
大型户外广告设施应当按照县（区）城市管理部门准予许可书面决定的要求进行设置，不得擅自变更；确需变更的，应当按照原审批程序办理。
大型户外广告设置许可期限不得超过八年，且不得超过设置人使用户外广告设施载体的期限。
设置人应当在大型户外广告许可期限届满后二十日内拆除户外广告设施。
工作日数余量 · 「二十个工作日内」
-/
def check_5385b59c8073_14 := remaining .workday 20
theorem rule_5385b59c8073_14 (used : Nat) :
    (∃ r : Int, check_5385b59c8073_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5385b59c8073_14 .workday 19, check_5385b59c8073_14 .workday 20, check_5385b59c8073_14 .workday 21, check_5385b59c8073_14 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第十五条　设置非大型户外广告设施、招牌的，设置人应当在设置竣工之日起十个工作日内向设置地点所在地县（区）城市管理部门提交下列材料，办理备案手续：
（一）设置备案表；
（二）营业执照或者其他合法有效的主体资格证明；
（三）载体所有权人书面同意证明；
（四）设置位置示意图及效果图；
（五）设施建造、制作说明和安全措施承诺书。
工作日数余量 · 「十个工作日内」
-/
def check_5385b59c8073_15 := remaining .workday 10
theorem rule_5385b59c8073_15 (used : Nat) :
    (∃ r : Int, check_5385b59c8073_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_5385b59c8073_15 .workday 9, check_5385b59c8073_15 .workday 10, check_5385b59c8073_15 .workday 11, check_5385b59c8073_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第二十六条　违反本办法第十条规定擅自设置户外广告的，由城市管理部门责令停止违法行为，限期清理、拆除；逾期不清理、拆除的，对设置大型户外广告行为人处五千元以上二万元以下的罚款，对设置中小型户外广告行为人处一千元以上五千元以下的罚款，并依法强制清理、拆除。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5385b59c8073_26 := inBand 500000 2000000
theorem rule_5385b59c8073_26 (fen : Nat) :
    check_5385b59c8073_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5385b59c8073_26 499999, check_5385b59c8073_26 500000, check_5385b59c8073_26 2000000, check_5385b59c8073_26 2000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第二十七条　违反本办法第十二条第一项、第二项规定的，由城市管理部门责令限期改正；逾期不改正的，对设置人处五百元以上二千元以下的罚款，并依法强制清理、拆除。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_5385b59c8073_27 := inBand 50000 200000
theorem rule_5385b59c8073_27 (fen : Nat) :
    check_5385b59c8073_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5385b59c8073_27 49999, check_5385b59c8073_27 50000, check_5385b59c8073_27 200000, check_5385b59c8073_27 200001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第二十八条　违反本办法第十三条第一款规定的，由城市管理部门责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，处五千元以上二万元以下的罚款，并依法强制清理、拆除或者采取其他补救措施。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5385b59c8073_28 := inBand 500000 2000000
theorem rule_5385b59c8073_28 (fen : Nat) :
    check_5385b59c8073_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5385b59c8073_28 499999, check_5385b59c8073_28 500000, check_5385b59c8073_28 2000000, check_5385b59c8073_28 2000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第二十九条　违反本办法第十四条第四款规定的，由城市管理部门责令限期拆除；逾期不拆除的，处二千元以上一万元以下的罚款，并依法强制拆除。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_5385b59c8073_29 := inBand 200000 1000000
theorem rule_5385b59c8073_29 (fen : Nat) :
    check_5385b59c8073_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5385b59c8073_29 199999, check_5385b59c8073_29 200000, check_5385b59c8073_29 1000000, check_5385b59c8073_29 1000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第三十条　违反本办法第十五条规定的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_5385b59c8073_30 := inBand 50000 200000
theorem rule_5385b59c8073_30 (fen : Nat) :
    check_5385b59c8073_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5385b59c8073_30 49999, check_5385b59c8073_30 50000, check_5385b59c8073_30 200000, check_5385b59c8073_30 200001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第三十二条　违反本办法第十八条规定的，由城市管理部门责令限期改正；逾期未改正的，对转让人和受让人分别处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_5385b59c8073_32 := inBand 50000 200000
theorem rule_5385b59c8073_32 (fen : Nat) :
    check_5385b59c8073_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5385b59c8073_32 49999, check_5385b59c8073_32 50000, check_5385b59c8073_32 200000, check_5385b59c8073_32 200001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第三十三条　违反本办法第二十条规定的，由城市管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款，并依法强制拆除。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_5385b59c8073_33 := inBand 200000 1000000
theorem rule_5385b59c8073_33 (fen : Nat) :
    check_5385b59c8073_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5385b59c8073_33 199999, check_5385b59c8073_33 200000, check_5385b59c8073_33 1000000, check_5385b59c8073_33 1000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第三十四条　违反本办法第二十二条规定的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款；造成他人损害的，依法承担法律责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_5385b59c8073_34 := inBand 100000 500000
theorem rule_5385b59c8073_34 (fen : Nat) :
    check_5385b59c8073_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5385b59c8073_34 99999, check_5385b59c8073_34 100000, check_5385b59c8073_34 500000, check_5385b59c8073_34 500001) =
    (false, true, true, false) := by decide

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文
第二十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_04c9c217521d_22 := reached 20230101
theorem rule_04c9c217521d_22 (d : Nat) (h : check_04c9c217521d_22 d) (later : Nat) (le : d ≤ later) :
    check_04c9c217521d_22 later := reached_later h le
example : ¬ check_04c9c217521d_22 20221231 ∧ check_04c9c217521d_22 20230101 := by
  unfold check_04c9c217521d_22 reached
  decide

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文
第三十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_643663e2c9d1_30 := reached 20250101
theorem rule_643663e2c9d1_30 (d : Nat) (h : check_643663e2c9d1_30 d) (later : Nat) (le : d ≤ later) :
    check_643663e2c9d1_30 later := reached_later h le
example : ¬ check_643663e2c9d1_30 20241231 ∧ check_643663e2c9d1_30 20250101 := by
  unfold check_643663e2c9d1_30 reached
  decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文
第三十条　违反本办法第十七条第一款、第四款规定，未将生活垃圾分类投放到指定的收集容器或者收集场所的，或者未将大件垃圾投放至指定地点的，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。
违反本办法第十七条第一款规定，随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_cbaa54626751_30 := inBand 5000000 50000000
theorem rule_cbaa54626751_30 (fen : Nat) :
    check_cbaa54626751_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cbaa54626751_30 4999999, check_cbaa54626751_30 5000000, check_cbaa54626751_30 50000000, check_cbaa54626751_30 50000001) =
    (false, true, true, false) := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文
第三十一条　违反本办法第十八条规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令限期改正，没收违法所得，对单位处十万元以上一百万元以下的罚款；对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_cbaa54626751_31 := inBand 10000000 100000000
theorem rule_cbaa54626751_31 (fen : Nat) :
    check_cbaa54626751_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_cbaa54626751_31 9999999, check_cbaa54626751_31 10000000, check_cbaa54626751_31 100000000, check_cbaa54626751_31 100000001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十六条　违反本办法第十条第一款第一项的规定，在饮用水水源一级保护区内从事网箱养殖，设置餐饮服务项目，组织进行旅游、垂钓、放生、露营、野炊或者其他可能污染水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人进行游泳、垂钓、放生、露营、野炊或者其他可能污染水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_2b80cc9487a2_16 := inBand 2000000 10000000
theorem rule_2b80cc9487a2_16 (fen : Nat) :
    check_2b80cc9487a2_16 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2b80cc9487a2_16 1999999, check_2b80cc9487a2_16 2000000, check_2b80cc9487a2_16 10000000, check_2b80cc9487a2_16 10000001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十七条　违反本办法第八条第一款第四项、第九条第一款第八项和第十一条第一款第二项的规定，在饮用水水源保护区使用农药或者在饮用水水源准保护区和保护范围内使用剧毒、高残留农药的，由市、县级人民政府农业农村主管部门责令改正，使用者为单位的，处五万元以上十万元以下的罚款，使用者为个人的，处一千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2b80cc9487a2_17 := inBand 5000000 10000000
theorem rule_2b80cc9487a2_17 (fen : Nat) :
    check_2b80cc9487a2_17 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2b80cc9487a2_17 4999999, check_2b80cc9487a2_17 5000000, check_2b80cc9487a2_17 10000000, check_2b80cc9487a2_17 10000001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十八条　违反本办法第十一条第一款第一项的规定，在饮用水水源保护范围内清洗装贮过油类、有毒有害物品的容器或者车辆的，由市人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；逾期不采取治理措施的，市人民政府生态环境主管部门可以依法指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2b80cc9487a2_18 := inBand 2000000 20000000
theorem rule_2b80cc9487a2_18 (fen : Nat) :
    check_2b80cc9487a2_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2b80cc9487a2_18 1999999, check_2b80cc9487a2_18 2000000, check_2b80cc9487a2_18 20000000, check_2b80cc9487a2_18 20000001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第二十条　违反本办法第十一条第一款第四项的规定，在饮用水水源保护范围内新设排污口的，由县级以上地方人民政府责令限期拆除；逾期不拆除的，强制拆除，所需费用由违法者承担，由市人民政府生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2b80cc9487a2_20 := inBand 10000000 50000000
theorem rule_2b80cc9487a2_20 (fen : Nat) :
    check_2b80cc9487a2_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2b80cc9487a2_20 9999999, check_2b80cc9487a2_20 10000000, check_2b80cc9487a2_20 50000000, check_2b80cc9487a2_20 50000001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第二十三条　有关单位及其工作人员在饮用水水源保护工作中，有下列行为之一的，由其上级行政主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法对饮用水水源水质、水量进行监测的；
（二）发现破坏、污染饮用水水源的违法行为或者接到对违法行为的举报后不及时查处的；
（三）接到饮用水水源污染事故或者隐患的报告，未及时采取应对措施的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关单位及其工作人员在饮用水水源保护工作中，有下列行为之一的，由其上级行政主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_2b80cc9487a2_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b80cc9487a2_23 (x1 x2 x3 x4 : Bool) :
    check_2b80cc9487a2_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b80cc9487a2_23, and_assoc]
example : (check_2b80cc9487a2_23 false false false false, check_2b80cc9487a2_23 false false false true, check_2b80cc9487a2_23 true false false false) =
    (false, true, true) := by decide

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文
第二十四条　本办法自2022年3月1日起施行。
施行日 · 「本办法自2022年3月1日起施行。」
-/
def check_711183634ab7_24 := reached 20220301
theorem rule_711183634ab7_24 (d : Nat) (h : check_711183634ab7_24 d) (later : Nat) (le : d ≤ later) :
    check_711183634ab7_24 later := reached_later h le
example : ¬ check_711183634ab7_24 20220228 ∧ check_711183634ab7_24 20220301 := by
  unfold check_711183634ab7_24 reached
  decide

end LocalLaw.Supplement
