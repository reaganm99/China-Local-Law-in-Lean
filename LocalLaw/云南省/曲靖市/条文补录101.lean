import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第三十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行统一审议和修改，提出法规草案修改情况报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_79d7e9ae22cb_31 := moreThanHalf
theorem rule_79d7e9ae22cb_31 (total yes : Nat) :
    check_79d7e9ae22cb_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79d7e9ae22cb_31 6 3, check_79d7e9ae22cb_31 6 4, check_79d7e9ae22cb_31 5 3, check_79d7e9ae22cb_31 5 6, check_79d7e9ae22cb_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第五十四条　地方性法规草案表决稿由主任会议提请市人大常委会全体会议表决，由市人大常委会全体组成人员的过半数通过。
地方性法规草案表决稿交付市人大常委会会议表决前，主任会议根据市人大常委会审议的情况，可以决定将个别意见分歧较大的重要条款提请市人大常委会会议单独表决。
单独表决的条款经市人大常委会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交由法制委员会和有关委员会进一步审议。
对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_79d7e9ae22cb_54 := moreThanHalf
theorem rule_79d7e9ae22cb_54 (total yes : Nat) :
    check_79d7e9ae22cb_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79d7e9ae22cb_54 6 3, check_79d7e9ae22cb_54 6 4, check_79d7e9ae22cb_54 5 3, check_79d7e9ae22cb_54 5 6, check_79d7e9ae22cb_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第八十二条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关、批准日期。经过修改的法规，应当依次载明修改机关、修改日期、批准机关、批准日期。
地方性法规应当明确规定施行日期，除必须立即实施的外，从公布到施行的日期不少于30日。
数量下限 · 「不少于30日」
-/
def check_79d7e9ae22cb_82 := floorMet 30
theorem rule_79d7e9ae22cb_82 (actual : Nat) : check_79d7e9ae22cb_82 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_79d7e9ae22cb_82 29, check_79d7e9ae22cb_82 30, check_79d7e9ae22cb_82 31) = (false, true, true) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第三十七条　市、县（市、区）人民政府应当及时足额拨付养老服务专项资金，不得截留、挪用专项资金，实行专款专用。
市、县（市、区）人民政府应当将本级用于社会福利事业的福利彩票公益金，按照不低于百分之六十的比例用于发展养老服务，并随老年人口的增加逐步提高比例。
鼓励金融机构通过银行贷款、融资租赁、信托计划等方式，加强对养老服务机构的融资支持。
比例下限 · 「不低于百分之六十」
-/
def check_05e5cb713eb2_37 := fractionMin 60 100
theorem rule_05e5cb713eb2_37 (total part : Nat) :
    check_05e5cb713eb2_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_05e5cb713eb2_37 100 59, check_05e5cb713eb2_37 100 60, check_05e5cb713eb2_37 100 61, check_05e5cb713eb2_37 0 0, check_05e5cb713eb2_37 100 101) =
    (false, true, true, false, false) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第四十九条　违反本条例第三十六条第一款、第四款规定，养老服务机构或者其他组织、个人采取虚报、隐瞒、伪造等手段，骗取补贴、补助的，由民政部门依法追回，可以处骗取补贴、补助金额1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_05e5cb713eb2_49 := scaledBand 1 3
theorem rule_05e5cb713eb2_49 (base paid : Nat) :
    check_05e5cb713eb2_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_05e5cb713eb2_49 101 100, check_05e5cb713eb2_49 101 101, check_05e5cb713eb2_49 101 303, check_05e5cb713eb2_49 101 304, check_05e5cb713eb2_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第十七条　城市综合管理部门在开展执法活动时，除法律法规另有规定外，执法人员不得少于两人，应当着装统一，按照要求佩戴标志标识，主动向当事人及相关人员出示行政执法证件，做到用语规范、举止文明。
数量下限 · 「不得少于两人」
-/
def check_41f9608dc501_17 := floorMet 2
theorem rule_41f9608dc501_17 (actual : Nat) : check_41f9608dc501_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_41f9608dc501_17 1, check_41f9608dc501_17 2, check_41f9608dc501_17 3) = (false, true, true) := by decide

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文
第三十条　违反本条例第十四条第三款规定的，由市、县（市、区）文化和旅游（文物）部门或者退役军人事务部门按照职责责令改正；拒不改正的，给予警告，可以并处500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_aa0101900a5b_30 := ceilingMet 50000
theorem rule_aa0101900a5b_30 (actual : Nat) : check_aa0101900a5b_30 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_aa0101900a5b_30 49999, check_aa0101900a5b_30 50000, check_aa0101900a5b_30 50001) = (true, true, false) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第二十八条　违反本条例第十九条第二项规定，在地表水集中式饮用水水源一级保护区内放养畜禽的，由市生态环境主管部门责令停止违法行为，可以处500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_d30f74bd1776_28 := ceilingMet 50000
theorem rule_d30f74bd1776_28 (actual : Nat) : check_d30f74bd1776_28 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_d30f74bd1776_28 49999, check_d30f74bd1776_28 50000, check_d30f74bd1776_28 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
