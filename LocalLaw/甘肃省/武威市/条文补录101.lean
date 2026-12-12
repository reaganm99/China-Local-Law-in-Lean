import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第三十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2655412843ea_31 := moreThanHalf
theorem rule_2655412843ea_31 (total yes : Nat) :
    check_2655412843ea_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2655412843ea_31 6 3, check_2655412843ea_31 6 4, check_2655412843ea_31 5 3, check_2655412843ea_31 5 6, check_2655412843ea_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第五十一条　法制委员会负责根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_2655412843ea_51 := moreThanHalf
theorem rule_2655412843ea_51 (total yes : Nat) :
    check_2655412843ea_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2655412843ea_51 6 3, check_2655412843ea_51 6 4, check_2655412843ea_51 5 3, check_2655412843ea_51 5 6, check_2655412843ea_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第五十三条　法规草案表决稿印发常务委员会会议后，常务委员会组成人员五人以上联名，可以书面提出对法规草案表决稿的修正案，写明需要修正的条款、修正的依据及理由。修正案由主任会议决定是否提请常务委员会会议表决。不提请会议表决的，应当向修正案提案人说明。
法规草案表决稿有修正案的先表决修正案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2655412843ea_53 := moreThanHalf
theorem rule_2655412843ea_53 (total yes : Nat) :
    check_2655412843ea_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2655412843ea_53 6 3, check_2655412843ea_53 6 4, check_2655412843ea_53 5 3, check_2655412843ea_53 5 6, check_2655412843ea_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第二十五条　任何单位和个人不得擅自占用城市绿地，占用的城市绿地应当限期归还。
因建设或者其他特殊情况需要临时占用城市绿地的，应当经城市绿化行政主管部门同意，并按照有关规定办理临时用地手续。
临时占用城市绿地期限一般不超过一年。确需延长期限的，应当在期满前十五日内办理延期手续。
临时占用城市绿地期满后，占用人应当按照规定期限恢复城市绿地原状，经验收合格后，归还绿化责任人。
数量上限 · 「不超过一年」
-/
def check_4ab6886f219c_25 := ceilingMet 1
theorem rule_4ab6886f219c_25 (actual : Nat) : check_4ab6886f219c_25 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4ab6886f219c_25 0, check_4ab6886f219c_25 1, check_4ab6886f219c_25 2) = (true, true, false) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第二十六条　单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃抑尘措施，防止大气污染。
用煤单位和个人应当使用符合质量标准的煤炭。
用煤单位应当建立用煤台账，明确用煤量、用煤来源、煤质及煤炭检验报告。台账保存期限不得少于两年。
用煤单位应当安装烟气净化装置或者采取其他防护措施，并保证大气污染防治设施的正常使用。
数量下限 · 「不得少于两年」
-/
def check_ded606e038a1_26 := floorMet 2
theorem rule_ded606e038a1_26 (actual : Nat) : check_ded606e038a1_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ded606e038a1_26 1, check_ded606e038a1_26 2, check_ded606e038a1_26 3) = (false, true, true) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第三十条　石化、有机化工、电子、装备制造、工业涂装、包装印刷、家具制造等产生含有挥发性有机物废气的企业，应当使用低挥发性有机物含量的原辅材料，并建立台账，记录生产原辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_ded606e038a1_30 := floorMet 3
theorem rule_ded606e038a1_30 (actual : Nat) : check_ded606e038a1_30 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_ded606e038a1_30 2, check_ded606e038a1_30 3, check_ded606e038a1_30 4) = (false, true, true) := by decide

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文
第十一条　电动车载人载物应当遵守下列规定：
（一）十六周岁以上的未成年人驾驶电动自行车不得载人；
（二）成年人驾驶电动自行车可以搭载一名十二周岁以下的未成年人，搭载学龄前儿童的，应当使用安全座椅；
（三）电动普通摩托车后座不得乘坐未满十二周岁的未成年人，电动轻便摩托车不得载人；
（四）电动车载人不得超过核定的搭载人数；
（五）电动车载物应当符合核定的载质量，严禁超载，载物的长、宽、高不得违反装载要求，不得遗洒、飘散载运物；
（六）法律、法规规定应当遵守的其他事项。
未满周岁 · 「未满十二周岁」
-/
def check_c4522fdc9e03_11 := younger 12
theorem rule_c4522fdc9e03_11 (actual : Nat) : check_c4522fdc9e03_11 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_c4522fdc9e03_11 11, check_c4522fdc9e03_11 12, check_c4522fdc9e03_11 13) = (true, false, false) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文
第三十四条　在已经沙化的国有土地上从事防沙治沙活动的，使用年限应当由市、县（区）人民政府依法确定，使用年限不超过七十年。
数量上限 · 「不超过七十年」
-/
def check_39c0eee88c4c_34 := ceilingMet 70
theorem rule_39c0eee88c4c_34 (actual : Nat) : check_39c0eee88c4c_34 actual = true ↔ actual - 70 = 0 :=
  ceiling_excess 70 actual
example : (check_39c0eee88c4c_34 69, check_39c0eee88c4c_34 70, check_39c0eee88c4c_34 71) = (true, true, false) := by decide

end LocalLaw.Supplement
