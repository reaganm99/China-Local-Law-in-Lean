import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文
第三十六条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6a796ffe9ec2_36 := moreThanHalf
theorem rule_6a796ffe9ec2_36 (total yes : Nat) :
    check_6a796ffe9ec2_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a796ffe9ec2_36 6 3, check_6a796ffe9ec2_36 6 4, check_6a796ffe9ec2_36 5 3, check_6a796ffe9ec2_36 5 6, check_6a796ffe9ec2_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文
第二十五条　县（区）人民政府对村级河（湖）长工作建立评价和奖励制度，并由乡（镇）人民政府或者街道办事处组织实施。
评价意见和奖励措施应当征求村（居）民委员会的意见,并在乡（镇）人民政府或者街道办事处、村（居）民委员会所在地公示，公示期不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_8ed7f38ad01a_25 := floorMet 5
theorem rule_8ed7f38ad01a_25 (actual : Nat) : check_8ed7f38ad01a_25 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_8ed7f38ad01a_25 4, check_8ed7f38ad01a_25 5, check_8ed7f38ad01a_25 6) = (false, true, true) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第十六条　河道管理范围界限水平外延不少于十米的区域为河岸控制区，控制区内禁止新建畜禽养殖场、养殖小区、废弃物处理场、转运站以及新增畜禽养殖专业户。
河岸控制区具体范围由县（区）人民政府划定并向社会公布。
数量下限 · 「不少于十米」
-/
def check_8eb83104e554_16 := floorMet 10
theorem rule_8eb83104e554_16 (actual : Nat) : check_8eb83104e554_16 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_8eb83104e554_16 9, check_8eb83104e554_16 10, check_8eb83104e554_16 11) = (false, true, true) := by decide

end LocalLaw.Supplement
