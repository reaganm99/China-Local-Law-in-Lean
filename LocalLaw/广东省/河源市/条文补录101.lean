import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文
第三十三条　违反本条例第二十条第一款规定，将病死畜禽尸体混入生活垃圾或者丢弃到公共区域的，由动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，并可以处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_c1ef0ed3419a_33 := ceilingMet 300000
theorem rule_c1ef0ed3419a_33 (actual : Nat) : check_c1ef0ed3419a_33 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_c1ef0ed3419a_33 299999, check_c1ef0ed3419a_33 300000, check_c1ef0ed3419a_33 300001) = (true, true, false) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e7f25b64f67b_35 := moreThanHalf
theorem rule_e7f25b64f67b_35 (total yes : Nat) :
    check_e7f25b64f67b_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7f25b64f67b_35 6 3, check_e7f25b64f67b_35 6 4, check_e7f25b64f67b_35 5 3, check_e7f25b64f67b_35 5 6, check_e7f25b64f67b_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第四十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e7f25b64f67b_47 := moreThanHalf
theorem rule_e7f25b64f67b_47 (total yes : Nat) :
    check_e7f25b64f67b_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7f25b64f67b_47 6 3, check_e7f25b64f67b_47 6 4, check_e7f25b64f67b_47 5 3, check_e7f25b64f67b_47 5 6, check_e7f25b64f67b_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第五十条　常务委员会会议审议部分修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议报告或者常务委员会有关工作机构的初步审查报告，由会议进行审议。法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e7f25b64f67b_50 := moreThanHalf
theorem rule_e7f25b64f67b_50 (total yes : Nat) :
    check_e7f25b64f67b_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7f25b64f67b_50 6 3, check_e7f25b64f67b_50 6 4, check_e7f25b64f67b_50 5 3, check_e7f25b64f67b_50 5 6, check_e7f25b64f67b_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第六十五条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构作法规解释草案说明。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_e7f25b64f67b_65 := moreThanHalf
theorem rule_e7f25b64f67b_65 (total yes : Nat) :
    check_e7f25b64f67b_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e7f25b64f67b_65 6 3, check_e7f25b64f67b_65 6 4, check_e7f25b64f67b_65 5 3, check_e7f25b64f67b_65 5 6, check_e7f25b64f67b_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第十三条　属于已公布为不可移动文物、烈士纪念设施、历史建筑的革命旧址，列入保护名录。
第四类革命旧址列入保护名录的，应当按照以下程序申报：
（一）县（区）文化行政主管部门会同有关部门和党史研究机构，提出拟列入革命旧址保护名录的名单，并征求革命旧址所有权人、使用人及其他利害关系人的意见；所有权人、使用人及其他利害关系人提出异议的，可以组织听证会听取意见。
（二）在获得所有权人同意并听取有关意见后，县（区）文化行政主管部门向专家委员会提出列入保护名录的建议名单，由专家委员会会议进行论证后向社会公示，公示期限不得少于三十日；对建议名单有异议的，由专家委员会会议根据有关意见进行论证并及时反馈。如需调整建议名单的，应当重新进行公示。
（三）公示期通过后，县（区）文化行政主管部门向本级人民政府提出申报；县（区）人民政府审批通过后予以公布，报市人民政府备案。
数量下限 · 「不得少于三十日」
-/
def check_3639ae57cd04_13 := floorMet 30
theorem rule_3639ae57cd04_13 (actual : Nat) : check_3639ae57cd04_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3639ae57cd04_13 29, check_3639ae57cd04_13 30, check_3639ae57cd04_13 31) = (false, true, true) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第四十六条　违反本条例第三十三条第四、五、六、七、八项规定，在第一类、第二类和第三类革命旧址及其保护范围内进行相应违法行为的，依照有关法律法规的规定给予处罚。在第四类革命旧址及其保护范围内进行相应违法行为的，由县（区）文化行政主管部门责令改正，给予警告，可以并处二百元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款上限 · 「二百元以下的罚款」
-/
def check_3639ae57cd04_46 := ceilingMet 20000
theorem rule_3639ae57cd04_46 (actual : Nat) : check_3639ae57cd04_46 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_3639ae57cd04_46 19999, check_3639ae57cd04_46 20000, check_3639ae57cd04_46 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
