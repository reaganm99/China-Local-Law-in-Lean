import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_4fa823215d34_21 := moreThanHalf
theorem rule_4fa823215d34_21 (total yes : Nat) :
    check_4fa823215d34_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fa823215d34_21 6 3, check_4fa823215d34_21 6 4, check_4fa823215d34_21 5 3, check_4fa823215d34_21 5 6, check_4fa823215d34_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第二十五条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的十五日前报送常务委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_4fa823215d34_25 := leadDifference 15
theorem rule_4fa823215d34_25 (actual : Nat) : check_4fa823215d34_25 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_4fa823215d34_25 14, check_4fa823215d34_25 15, check_4fa823215d34_25 16) = (-1, 0, 1) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第三十三条　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会法制工作委员会应当将法规草案发送县（市、区）人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织和专家征求意见。
常务委员会法制工作委员会应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_4fa823215d34_33 := floorMet 30
theorem rule_4fa823215d34_33 (actual : Nat) : check_4fa823215d34_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4fa823215d34_33 29, check_4fa823215d34_33 30, check_4fa823215d34_33 31) = (false, true, true) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第四十条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_4fa823215d34_40 := moreThanHalf
theorem rule_4fa823215d34_40 (total yes : Nat) :
    check_4fa823215d34_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fa823215d34_40 6 3, check_4fa823215d34_40 6 4, check_4fa823215d34_40 5 3, check_4fa823215d34_40 5 6, check_4fa823215d34_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第五十条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会工作机构应当及时将常务委员会公告和法规文本在常务委员会公报、襄阳人大网及市级报纸上刊登。
数量下限 · 「不得少于六十日」
-/
def check_4fa823215d34_50 := floorMet 60
theorem rule_4fa823215d34_50 (actual : Nat) : check_4fa823215d34_50 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_4fa823215d34_50 59, check_4fa823215d34_50 60, check_4fa823215d34_50 61) = (false, true, true) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第三十五条　违反本条例第十一条规定，建设单位未按照标准配套建设生活垃圾收集等环境卫生设施的，由城市管理部门责令限期改正，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_c79171b821f6_35 := ceilingMet 1000000
theorem rule_c79171b821f6_35 (actual : Nat) : check_c79171b821f6_35 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_c79171b821f6_35 999999, check_c79171b821f6_35 1000000, check_c79171b821f6_35 1000001) = (true, true, false) := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第十九条　驾驶电动自行车上道路行驶应当遵守下列规定：
（一）驾驶人年满十六周岁；
（二）实行右侧通行，不得逆向行驶；
（三）遵守交通信号灯、交通标志；
（四）有非机动车道的，在非机动车道内行驶，最高车速不得超过每小时十五公里;没有非机动车道的，应当在确保安全的前提下，靠车行道的右侧行驶；
（五）不得醉酒驾驶；
（六）不得扶身并行、互相追逐；
（七）不得以手持方式使用电话；
（八）不得驶入城市快速路、高速公路以及未设置非机动车专用道的高架道路、隧道、桥梁等禁止非机动车通行的区域；
（九）法律、法规的其他规定。
年满周岁 · 「年满十六周岁」
-/
def check_21b60e3b6c96_19 := floorMet 16
theorem rule_21b60e3b6c96_19 (actual : Nat) : check_21b60e3b6c96_19 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_21b60e3b6c96_19 15, check_21b60e3b6c96_19 16, check_21b60e3b6c96_19 17) = (false, true, true) := by decide

end LocalLaw.Supplement
