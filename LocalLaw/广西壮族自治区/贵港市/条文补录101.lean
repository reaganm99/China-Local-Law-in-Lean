import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文
第二十二条　路内停车泊位停放机动车的，持续占用同一免费停车泊位不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_7701f799edc0_22 := ceilingMet 48
theorem rule_7701f799edc0_22 (actual : Nat) : check_7701f799edc0_22 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_7701f799edc0_22 47, check_7701f799edc0_22 48, check_7701f799edc0_22 49) = (true, true, false) := by decide

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文
第三十条　违反本条例第二十三条第二项、第四项、第六项规定，损坏古码头及其伴生的建（构）筑物尚不严重的，损毁或者擅自移动、拆除古码头标志碑（牌）以及界碑、界桩等保护标志的，在古码头、建（构）筑物和保护标志上刻划、涂画、张贴的，由市、县（市、区）文化旅游行政主管部门责令赔偿损失，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_1956de628438_30 := ceilingMet 20000
theorem rule_1956de628438_30 (actual : Nat) : check_1956de628438_30 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1956de628438_30 19999, check_1956de628438_30 20000, check_1956de628438_30 20001) = (true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第二十八条　经许可临时占用城市道路的期限不得超过六个月。占用期限届满需要延期的,应当在期限届满前向原许可部门申请办理延期手续。
数量上限 · 「不得超过六个月」
-/
def check_64044345efd6_28 := ceilingMet 6
theorem rule_64044345efd6_28 (actual : Nat) : check_64044345efd6_28 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_64044345efd6_28 5, check_64044345efd6_28 6, check_64044345efd6_28 7) = (true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第十九条　大型户外广告设施设置的经营期限如下：
（一）立柱式户外广告设施为五年；
（二）电子显示装置户外广告设施为五年；
（三）建筑物楼顶及外立面户外广告设施为三年；
（四）临时性户外广告设施设置期限不得超过三十日。
前款第一至三项使用期满需要续期的，设置人应当在使用期限届满三十日前，向原审批的城市市容和环境卫生行政主管部门申请办理续期手续，每次续期不得超过一年，累计续期不得超过两次。
数量上限 · 「不得超过三十日」
-/
def check_25818a237a10_19 := ceilingMet 30
theorem rule_25818a237a10_19 (actual : Nat) : check_25818a237a10_19 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_25818a237a10_19 29, check_25818a237a10_19 30, check_25818a237a10_19 31) = (true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第二十三条　大型户外广告设置人应当加强安全检查，每季度不少于一次；发现有安全隐患的，应当委托具有法定资质的机构进行安全检测。
经安全检测不合格的大型户外广告设施，广告设置人应当及时维修或者拆除。
数量下限 · 「不少于一次」
-/
def check_25818a237a10_23 := floorMet 1
theorem rule_25818a237a10_23 (actual : Nat) : check_25818a237a10_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_25818a237a10_23 0, check_25818a237a10_23 1, check_25818a237a10_23 2) = (false, true, true) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第三十三条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_220289818c48_33 := moreThanHalf
theorem rule_220289818c48_33 (total yes : Nat) :
    check_220289818c48_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_220289818c48_33 6 3, check_220289818c48_33 6 4, check_220289818c48_33 5 3, check_220289818c48_33 5 6, check_220289818c48_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第五十一条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员审议的意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，法制委员会向常务委员会全体会议作草案表决稿修改情况的说明。
过半数 · 「过半数」
-/
def check_220289818c48_51 := moreThanHalf
theorem rule_220289818c48_51 (total yes : Nat) :
    check_220289818c48_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_220289818c48_51 6 3, check_220289818c48_51 6 4, check_220289818c48_51 5 3, check_220289818c48_51 5 6, check_220289818c48_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文
第三十五条　违反本条例第十六条第三款规定，在鹏山核心保护区内采脂、采挖树蔸，致使林木受到毁坏的，依法赔偿损失，由县人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9010004980d3_35 := scaledBand 1 5
theorem rule_9010004980d3_35 (base paid : Nat) :
    check_9010004980d3_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9010004980d3_35 101 100, check_9010004980d3_35 101 101, check_9010004980d3_35 101 505, check_9010004980d3_35 101 506, check_9010004980d3_35 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
