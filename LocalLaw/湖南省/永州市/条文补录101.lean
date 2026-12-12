import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文
第二十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_bb2df585d2b3_23 := moreThanHalf
theorem rule_bb2df585d2b3_23 (total yes : Nat) :
    check_bb2df585d2b3_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bb2df585d2b3_23 6 3, check_bb2df585d2b3_23 6 4, check_bb2df585d2b3_23 5 3, check_bb2df585d2b3_23 5 6, check_bb2df585d2b3_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文
第三十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_bb2df585d2b3_36 := moreThanHalf
theorem rule_bb2df585d2b3_36 (total yes : Nat) :
    check_bb2df585d2b3_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bb2df585d2b3_36 6 3, check_bb2df585d2b3_36 6 4, check_bb2df585d2b3_36 5 3, check_bb2df585d2b3_36 5 6, check_bb2df585d2b3_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文
第四十四条　常务委员会法制工作委员会研究拟定地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会备案，并由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_bb2df585d2b3_44 := moreThanHalf
theorem rule_bb2df585d2b3_44 (total yes : Nat) :
    check_bb2df585d2b3_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bb2df585d2b3_44 6 3, check_bb2df585d2b3_44 6 4, check_bb2df585d2b3_44 5 3, check_bb2df585d2b3_44 5 6, check_bb2df585d2b3_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第十九条　违反本条例第十四条第三款规定，擅自处理未经古树名木行政主管部门确认死亡、核实注销的古树名木，由古树名木行政主管部门或者其他有关部门没收违法所得，可以处古树名木价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_73df2149e8f0_19 := scaledBand 1 3
theorem rule_73df2149e8f0_19 (base paid : Nat) :
    check_73df2149e8f0_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_73df2149e8f0_19 101 100, check_73df2149e8f0_19 101 101, check_73df2149e8f0_19 101 303, check_73df2149e8f0_19 101 304, check_73df2149e8f0_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第二十条　违反本条例第十五条第一款规定，建设单位未采取避让保护措施、未按照保护方案施工或者未履行临时养护责任的，由古树名木行政主管部门或者其他有关部门责令停止施工，限期改正、恢复原状或者采取补救措施；造成古树名木损伤的，处古树名木损失额三倍以上五倍以下的罚款；造成古树名木死亡的，处古树名木价值五倍以上十倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_73df2149e8f0_20 := scaledBand 3 5
theorem rule_73df2149e8f0_20 (base paid : Nat) :
    check_73df2149e8f0_20 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_73df2149e8f0_20 101 302, check_73df2149e8f0_20 101 303, check_73df2149e8f0_20 101 505, check_73df2149e8f0_20 101 506, check_73df2149e8f0_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第十二条　农贸市场如需歇业或者终止经营的，应当提前三个月书面告知市、县（市、区）人民政府商务主管部门、市场监督管理部门和场内经营者，并进行公告。终止经营的，应当依法办理注销手续。
提前量 · 「提前三个月」
-/
def check_24c5a6cae68f_12 := leadDifference 3
theorem rule_24c5a6cae68f_12 (actual : Nat) : check_24c5a6cae68f_12 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_24c5a6cae68f_12 2, check_24c5a6cae68f_12 3, check_24c5a6cae68f_12 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
