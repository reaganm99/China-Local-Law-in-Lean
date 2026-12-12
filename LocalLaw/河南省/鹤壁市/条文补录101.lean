import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5839faa4836e_35 := moreThanHalf
theorem rule_5839faa4836e_35 (total yes : Nat) :
    check_5839faa4836e_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5839faa4836e_35 6 3, check_5839faa4836e_35 6 4, check_5839faa4836e_35 5 3, check_5839faa4836e_35 5 6, check_5839faa4836e_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文
第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_5839faa4836e_44 := floorMet 30
theorem rule_5839faa4836e_44 (actual : Nat) : check_5839faa4836e_44 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5839faa4836e_44 29, check_5839faa4836e_44 30, check_5839faa4836e_44 31) = (false, true, true) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5839faa4836e_46 := moreThanHalf
theorem rule_5839faa4836e_46 (total yes : Nat) :
    check_5839faa4836e_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5839faa4836e_46 6 3, check_5839faa4836e_46 6 4, check_5839faa4836e_46 5 3, check_5839faa4836e_46 5 6, check_5839faa4836e_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文
第五十四条　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5839faa4836e_54 := moreThanHalf
theorem rule_5839faa4836e_54 (total yes : Nat) :
    check_5839faa4836e_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5839faa4836e_54 6 3, check_5839faa4836e_54 6 4, check_5839faa4836e_54 5 3, check_5839faa4836e_54 5 6, check_5839faa4836e_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第十四条　向大气排放污染物的企业事业单位和其他生产经营者配套建设的大气污染防治设施，应当与生产设施同步正常使用。因设备检修、更新等原因需要停止使用的，应当提前五个工作日向所在地生态环境主管部门报告；因突发故障等原因不能正常使用的，应当采取停产限产等措施，防止或者减轻危害，并在二十四小时内向所在地生态环境主管部门报告。
提前量 · 「提前五个工作日」
-/
def check_1b642e31db52_14 := leadDifference 5
theorem rule_1b642e31db52_14 (actual : Nat) : check_1b642e31db52_14 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_1b642e31db52_14 4, check_1b642e31db52_14 5, check_1b642e31db52_14 6) = (-1, 0, 1) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十六条　违反本条例第二十三条第一款规定，生产、销售挥发性有机物含量不符合质量标准或者要求的原辅材料和产品的，由市、县（区）人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1b642e31db52_46 := scaledBand 1 5
theorem rule_1b642e31db52_46 (base paid : Nat) :
    check_1b642e31db52_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1b642e31db52_46 101 100, check_1b642e31db52_46 101 101, check_1b642e31db52_46 101 505, check_1b642e31db52_46 101 506, check_1b642e31db52_46 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
