import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第二十六条　市、县（市、区）公安机关交通管理部门应当根据停车场专项规划、城市道路交通状况和停车需求变化，会同城市管理监督部门设置道路停车泊位。除大型群众性活动临时设置的停车泊位外，设置道路停车泊位的草案应当公示，征求社会公众意见。公示期不得少于5个工作日。
数量下限 · 「不得少于5个工作日」
-/
def check_d8bfaac483b1_26 := floorMet 5
theorem rule_d8bfaac483b1_26 (actual : Nat) : check_d8bfaac483b1_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d8bfaac483b1_26 4, check_d8bfaac483b1_26 5, check_d8bfaac483b1_26 6) = (false, true, true) := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第三十二条　在道路停车泊位停放车辆时，驾驶人应当遵守下列规定：
（一）按照停车标示方向停放车辆；
（二）按照规定的停车时段、停车种类停放车辆；
（三）按照规定缴纳道路停车泊位停放服务费；
（四）不得损坏道路停车泊位设施；
（五）法律、法规规定的其他事项。
在免费道路停车泊位上，车辆持续停放时间不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_d8bfaac483b1_32 := ceilingMet 48
theorem rule_d8bfaac483b1_32 (actual : Nat) : check_d8bfaac483b1_32 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_d8bfaac483b1_32 47, check_d8bfaac483b1_32 48, check_d8bfaac483b1_32 49) = (true, true, false) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第十五条　市、县（市、区）中心城区原则上不得设置临时农贸市场。因农贸市场网点缺失，确需设置临时农贸市场的，由乡（镇）人民政府或者街道办事处提出，经市、县（市、区）人民政府商务主管部门会同市场监督管理、自然资源、住房城乡建设、城市管理、农业农村、生态环境、消防等有关部门论证并同意后，方可设立。
临时农贸市场的使用期限不得超过两年，到期前由开办者自行拆除。
数量上限 · 「不得超过两年」
-/
def check_a218b639cc4c_15 := ceilingMet 2
theorem rule_a218b639cc4c_15 (actual : Nat) : check_a218b639cc4c_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a218b639cc4c_15 1, check_a218b639cc4c_15 2, check_a218b639cc4c_15 3) = (true, true, false) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第十八条　农贸市场开办者或者经营管理者在实施影响经营的市场升级改造、维修等行为时，应当提前三十日告知经营者，不可抗力突发事件除外。
提前量 · 「提前三十日」
-/
def check_a218b639cc4c_18 := leadDifference 30
theorem rule_a218b639cc4c_18 (actual : Nat) : check_a218b639cc4c_18 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_a218b639cc4c_18 29, check_a218b639cc4c_18 30, check_a218b639cc4c_18 31) = (-1, 0, 1) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第二十六条　违反本条例第十六条第二款第一项规定，刻划、涂污、损毁或者擅自移动、拆除旧石器时代遗址保护标志和地理界标等的，由公安机关或者文物行政主管部门责令赔偿损失，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_751e73347d25_26 := ceilingMet 20000
theorem rule_751e73347d25_26 (actual : Nat) : check_751e73347d25_26 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_751e73347d25_26 19999, check_751e73347d25_26 20000, check_751e73347d25_26 20001) = (true, true, false) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第二十七条　违反本条例第十六条第二款第三项规定，野炊或者焚烧祭祀品、树叶、荒草等的，由文物行政主管部门责令停止违法行为，处二百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款上限 · 「二百元以下罚款」
-/
def check_751e73347d25_27 := ceilingMet 20000
theorem rule_751e73347d25_27 (actual : Nat) : check_751e73347d25_27 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_751e73347d25_27 19999, check_751e73347d25_27 20000, check_751e73347d25_27 20001) = (true, true, false) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第三十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a34a827487c2_36 := moreThanHalf
theorem rule_a34a827487c2_36 (total yes : Nat) :
    check_a34a827487c2_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a34a827487c2_36 6 3, check_a34a827487c2_36 6 4, check_a34a827487c2_36 5 3, check_a34a827487c2_36 5 6, check_a34a827487c2_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第五十一条　法规草案修改稿经常务委员会会议审议，法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a34a827487c2_51 := moreThanHalf
theorem rule_a34a827487c2_51 (total yes : Nat) :
    check_a34a827487c2_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a34a827487c2_51 6 3, check_a34a827487c2_51 6 4, check_a34a827487c2_51 5 3, check_a34a827487c2_51 5 6, check_a34a827487c2_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第六十五条　地方性法规的解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，常务委员会全体组成人员过半数通过，由常务委员会发布公告予以公布，并及时报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_a34a827487c2_65 := moreThanHalf
theorem rule_a34a827487c2_65 (total yes : Nat) :
    check_a34a827487c2_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a34a827487c2_65 6 3, check_a34a827487c2_65 6 4, check_a34a827487c2_65 5 3, check_a34a827487c2_65 5 6, check_a34a827487c2_65 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
