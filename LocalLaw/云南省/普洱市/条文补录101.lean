import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第二十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出修改情况报告和地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d7c735d0cee7_27 := moreThanHalf
theorem rule_d7c735d0cee7_27 (total yes : Nat) :
    check_d7c735d0cee7_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7c735d0cee7_27 6 3, check_d7c735d0cee7_27 6 4, check_d7c735d0cee7_27 5 3, check_d7c735d0cee7_27 5 6, check_d7c735d0cee7_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第四十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交有关委员会进一步审议。
对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_d7c735d0cee7_42 := moreThanHalf
theorem rule_d7c735d0cee7_42 (total yes : Nat) :
    check_d7c735d0cee7_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7c735d0cee7_42 6 3, check_d7c735d0cee7_42 6 4, check_d7c735d0cee7_42 5 3, check_d7c735d0cee7_42 5 6, check_d7c735d0cee7_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第四十五条　发布地方性法规公告，应当载明制定机关、批准机关，通过、批准和施行的日期。
地方性法规涉及公民、法人、其他组织重要权益或者需要做必要的实施准备工作的，从公布至施行的时间一般不少于30日。
地方性法规公布后，其文本以及草案说明、审议结果报告等，应当及时在常务委员会公报、普洱人大网和普洱日报上刊载。在常务委员会公报上刊登的地方性法规文本为标准文本。
数量下限 · 「不少于30日」
-/
def check_d7c735d0cee7_45 := floorMet 30
theorem rule_d7c735d0cee7_45 (actual : Nat) : check_d7c735d0cee7_45 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d7c735d0cee7_45 29, check_d7c735d0cee7_45 30, check_d7c735d0cee7_45 31) = (false, true, true) := by decide

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第五十三条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人大代表、县（区）人民代表大会常务委员会以及有关部门、组织和专家的意见，并通过普洱人大网和普洱日报等媒体公布地方性法规草案，向社会公开征求意见，主任会议决定不宜公开的除外。向社会公开征求意见的时间一般不少于30日。
数量下限 · 「不少于30日」
-/
def check_d7c735d0cee7_53 := floorMet 30
theorem rule_d7c735d0cee7_53 (actual : Nat) : check_d7c735d0cee7_53 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d7c735d0cee7_53 29, check_d7c735d0cee7_53 30, check_d7c735d0cee7_53 31) = (false, true, true) := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第十八条　物业管理委员会的任期不超过3年。
已设立业主大会、选举产生业主委员会的，乡（镇）人民政府、街道办事处应当解散物业管理委员会。
数量上限 · 「不超过3年」
-/
def check_445492ab2ce7_18 := ceilingMet 3
theorem rule_445492ab2ce7_18 (actual : Nat) : check_445492ab2ce7_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_445492ab2ce7_18 2, check_445492ab2ce7_18 3, check_445492ab2ce7_18 4) = (true, true, false) := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第三十二条　物业管理区域突发影响业主基本生活的失管状态时，乡（镇）人民政府、街道办事处应当确定应急物业服务人，提供保安、保洁、共用设施设备运行等维持业主基本生活的应急服务事项。
提供应急物业服务的，乡（镇）人民政府、街道办事处应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。应急物业服务的期限不超过6个月，费用由全体业主共同承担。
应急物业服务期间，乡（镇）人民政府、街道办事处应当组织业主共同选聘新物业服务人，并协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过6个月」
-/
def check_445492ab2ce7_32 := ceilingMet 6
theorem rule_445492ab2ce7_32 (actual : Nat) : check_445492ab2ce7_32 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_445492ab2ce7_32 5, check_445492ab2ce7_32 6, check_445492ab2ce7_32 7) = (true, true, false) := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第四十一条　违反本条例第三十八条第一款规定，开发建设单位在房屋买受人未交存首期专项维修资金的情况下交付房屋的，由县（区）住房城乡建设行政主管部门责令限期改正；逾期不改正的，处3万元以下的罚款。
罚款上限 · 「3万元以下的罚款」
-/
def check_445492ab2ce7_41 := ceilingMet 3000000
theorem rule_445492ab2ce7_41 (actual : Nat) : check_445492ab2ce7_41 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_445492ab2ce7_41 2999999, check_445492ab2ce7_41 3000000, check_445492ab2ce7_41 3000001) = (true, true, false) := by decide

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文
第八条　茶马古道文化遗产保护实行名录制度。市文化和旅游行政部门应当根据茶马古道文化遗产资源调查结果，提出茶马古道文化遗产保护建议名录，经组织专家评审、向社会公示后，报市人民政府批准并公布。公示时间不少于30日。
保护名录应当载明保护对象名称、类型、地理位置、特征、现状、日常管护责任主体等内容。
茶马古道文化遗产保护名录需要调整的，按照本条第一款规定执行。
数量下限 · 「不少于30日」
-/
def check_a6f9c0e63912_8 := floorMet 30
theorem rule_a6f9c0e63912_8 (actual : Nat) : check_a6f9c0e63912_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a6f9c0e63912_8 29, check_a6f9c0e63912_8 30, check_a6f9c0e63912_8 31) = (false, true, true) := by decide

end LocalLaw.Supplement
