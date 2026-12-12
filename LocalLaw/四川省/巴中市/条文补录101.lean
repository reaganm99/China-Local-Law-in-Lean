import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文
第三十四条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a86a5b2b49ea_34 := moreThanHalf
theorem rule_a86a5b2b49ea_34 (total yes : Nat) :
    check_a86a5b2b49ea_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a86a5b2b49ea_34 6 3, check_a86a5b2b49ea_34 6 4, check_a86a5b2b49ea_34 5 3, check_a86a5b2b49ea_34 5 6, check_a86a5b2b49ea_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文
第五十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a86a5b2b49ea_54 := moreThanHalf
theorem rule_a86a5b2b49ea_54 (total yes : Nat) :
    check_a86a5b2b49ea_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a86a5b2b49ea_54 6 3, check_a86a5b2b49ea_54 6 4, check_a86a5b2b49ea_54 5 3, check_a86a5b2b49ea_54 5 6, check_a86a5b2b49ea_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第三十三条　市、县级人民政府生态环境主管部门应当将城市、县城、乡镇、工业集聚区污水集中处理设施作为重点污染源进行监督管理。对城市、县城、工业集聚区污水集中处理设施的出水水质、主要污染物削减量以及污泥处置等进行每年不少于两次的监督性监测；对乡镇污水集中处理情况进行抽查、抽测。
监督性监测结果应当通报本级人民政府污水处理主管部门和污水集中处理设施维护运营单位。乡镇污水集中处理情况的抽查、抽测结果还应当通报所在的乡（镇）人民政府、街道办事处。
数量下限 · 「不少于两次」
-/
def check_fde7b61664bb_33 := floorMet 2
theorem rule_fde7b61664bb_33 (actual : Nat) : check_fde7b61664bb_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fde7b61664bb_33 1, check_fde7b61664bb_33 2, check_fde7b61664bb_33 3) = (false, true, true) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第三十五条　城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位应当保证污水处理设施连续稳定运行，不得擅自停运或者部分停运。实施设施设备大修、检修等，应当通过调节工艺运行状态保证污水处理的规模和出水水质；对确需停运或者部分停运的，维护运营单位应当提前九十个工作日，向污水处理主管部门和生态环境主管部门报告，并采取措施减少不利影响。
提前量 · 「提前九十个工作日」
-/
def check_fde7b61664bb_35 := leadDifference 90
theorem rule_fde7b61664bb_35 (actual : Nat) : check_fde7b61664bb_35 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_fde7b61664bb_35 89, check_fde7b61664bb_35 90, check_fde7b61664bb_35 91) = (-1, 0, 1) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第四十八条　违反本条例规定，在红军文物保护单位的保护范围内，有下列行为之一，造成损害尚不严重的，由文物所在单位要求其恢复原状、赔偿损失；市或者县级人民政府公安机关给予警告，可以并处二百元以下罚款。
（一）刻划、涂污、损坏红军文物的；
（二）损坏红军文物保护设施的；
（三）刻划、涂污、损毁或者擅自移动文物保护单位标识和保护界桩。
罚款上限 · 「二百元以下罚款」
-/
def check_05d6aa0fa83f_48 := ceilingMet 20000
theorem rule_05d6aa0fa83f_48 (actual : Nat) : check_05d6aa0fa83f_48 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_05d6aa0fa83f_48 19999, check_05d6aa0fa83f_48 20000, check_05d6aa0fa83f_48 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
