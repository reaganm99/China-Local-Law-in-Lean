import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第三十八条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出法规草案表决稿。
过半数 · 「过半数」
-/
def check_d1e809aaf680_38 := moreThanHalf
theorem rule_d1e809aaf680_38 (total yes : Nat) :
    check_d1e809aaf680_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d1e809aaf680_38 6 3, check_d1e809aaf680_38 6 4, check_d1e809aaf680_38 5 3, check_d1e809aaf680_38 5 6, check_d1e809aaf680_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第五十二条　实行两次或者三次审议的法规案，经常务委员会会议第一次审议后，应当将法规草案修改文稿报省人民代表大会常务委员会法制工作机构并向社会公布，同时向人大代表、有关单位、基层立法联系点等征求意见；实行一次审议的法规案，应当在决定列入常务委员会会议议程前将法规草案向社会公布，征求意见。经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于15日。
数量下限 · 「不少于15日」
-/
def check_d1e809aaf680_52 := floorMet 15
theorem rule_d1e809aaf680_52 (actual : Nat) : check_d1e809aaf680_52 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d1e809aaf680_52 14, check_d1e809aaf680_52 15, check_d1e809aaf680_52 16) = (false, true, true) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第五十四条　法规草案经常务委员会会议第二次审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提请主任会议审议，主任会议作出是否提请常务委员会表决的决定。提请常务委员会会议表决的，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d1e809aaf680_54 := moreThanHalf
theorem rule_d1e809aaf680_54 (total yes : Nat) :
    check_d1e809aaf680_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d1e809aaf680_54 6 3, check_d1e809aaf680_54 6 4, check_d1e809aaf680_54 5 3, check_d1e809aaf680_54 5 6, check_d1e809aaf680_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第七十八条　地方性法规应当明确规定施行日期。除程序性规定外，地方性法规从公布到施行的日期不少于30日。
数量下限 · 「不少于30日」
-/
def check_d1e809aaf680_78 := floorMet 30
theorem rule_d1e809aaf680_78 (actual : Nat) : check_d1e809aaf680_78 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d1e809aaf680_78 29, check_d1e809aaf680_78 30, check_d1e809aaf680_78 31) = (false, true, true) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_b1cd00625b3f_7 := moreThanHalf
theorem rule_b1cd00625b3f_7 (total yes : Nat) :
    check_b1cd00625b3f_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b1cd00625b3f_7 6 3, check_b1cd00625b3f_7 6 4, check_b1cd00625b3f_7 5 3, check_b1cd00625b3f_7 5 6, check_b1cd00625b3f_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文
第五十条　表决议案由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_b1cd00625b3f_50 := moreThanHalf
theorem rule_b1cd00625b3f_50 (total yes : Nat) :
    check_b1cd00625b3f_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b1cd00625b3f_50 6 3, check_b1cd00625b3f_50 6 4, check_b1cd00625b3f_50 5 3, check_b1cd00625b3f_50 5 6, check_b1cd00625b3f_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文
第十五条　居民热用户认为室内温度未达到供热标准的，可以告知供热单位，供热单位应当自被告知之时起十小时内进行现场测温。双方对测温结果有异议的，供热单位和居民热用户可以申请供热主管部门测定，供热主管部门应当自申请之时起二十四小时内组织测温，确定室内温度。
现场测温要在连续两天内完成，测温次数不少于四次，测温时间为每日七时至十时、十六时至二十一时，现场测温不收取费用。测温应当以居民卧室、起居室（厅）的门进深二分之一处距地面一点四米高点为检测点进行检测，以最低值为准。测温记录需经供热用热双方签字确认。
供热单位未按照规定及时测温、不在测温记录上签字或者不留存测温记录的，视为当日温度低于十六摄氏度。居民热用户无正当理由不配合测温、在测温前打开门（窗）散热等影响测温数据的或者不在测温记录上签字的，视为当日温度达到二十摄氏度。
非居民用户的室内温度检测方法，由供热用热双方在合同中约定；未约定检测方法的，参照居民室内温度检测方法。
数量下限 · 「不少于四次」
-/
def check_1ea02266a5bf_15 := floorMet 4
theorem rule_1ea02266a5bf_15 (actual : Nat) : check_1ea02266a5bf_15 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_1ea02266a5bf_15 3, check_1ea02266a5bf_15 4, check_1ea02266a5bf_15 5) = (false, true, true) := by decide

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文
第二十四条　公民应当文明养犬，在城市建成区饲养犬只，遵守下列行为规范：
（一）养犬实行登记制度，具体办法由市人民政府制定；
（二）携带犬只出户应当束长度不超过两米的犬链，由完全民事行为能力人牵领并主动避让他人；
（三）及时清除犬只排放的粪便；
（四）携带犬只(导盲犬除外)不得进入商场、医院（宠物医院除外）、学校、幼儿园等公共场所和其他设有禁入标识的场所，不得乘坐公共汽车、轮渡等公共交通工具，乘坐出租汽车的，应当征得驾驶人同意。
数量上限 · 「不超过两米」
-/
def check_b6d9d8eb846f_24 := ceilingMet 2
theorem rule_b6d9d8eb846f_24 (actual : Nat) : check_b6d9d8eb846f_24 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b6d9d8eb846f_24 1, check_b6d9d8eb846f_24 2, check_b6d9d8eb846f_24 3) = (true, true, false) := by decide

end LocalLaw.Supplement
