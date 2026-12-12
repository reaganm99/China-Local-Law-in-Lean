import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第二十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fa6f03e0910b_21 := moreThanHalf
theorem rule_fa6f03e0910b_21 (total yes : Nat) :
    check_fa6f03e0910b_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa6f03e0910b_21 6 3, check_fa6f03e0910b_21 6 4, check_fa6f03e0910b_21 5 3, check_fa6f03e0910b_21 5 6, check_fa6f03e0910b_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第三十七条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fa6f03e0910b_37 := moreThanHalf
theorem rule_fa6f03e0910b_37 (total yes : Nat) :
    check_fa6f03e0910b_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa6f03e0910b_37 6 3, check_fa6f03e0910b_37 6 4, check_fa6f03e0910b_37 5 3, check_fa6f03e0910b_37 5 6, check_fa6f03e0910b_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第五十条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人民代表大会代表，县级人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_fa6f03e0910b_50 := floorMet 30
theorem rule_fa6f03e0910b_50 (actual : Nat) : check_fa6f03e0910b_50 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fa6f03e0910b_50 29, check_fa6f03e0910b_50 30, check_fa6f03e0910b_50 31) = (false, true, true) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第二十九条　南汀河干流河道管理范围：有堤防的河道为两岸堤防及其之间的水域、沙洲、滩地、行洪区和堤防内沿边线向外延50米的区域；无堤防的河道按照岸线控制线之间范围以历史最高洪水位或者设计洪水位起沿地表外延50米的区域。具体管理范围由市人民政府组织划定并设立标志，予以公告。
南汀河一级支流河道管理范围参照干流划定办法按外延不低于10米标准由南汀河流域县区人民政府划定并设立标志，予以公告。
数量下限 · 「不低于10米」
-/
def check_48c4a5102875_29 := floorMet 10
theorem rule_48c4a5102875_29 (actual : Nat) : check_48c4a5102875_29 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_48c4a5102875_29 9, check_48c4a5102875_29 10, check_48c4a5102875_29 11) = (false, true, true) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第三十九条　河道采砂经营权应当采取公开招标、拍卖等公平竞争的方式取得。河道采砂许可证有效期不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_48c4a5102875_39 := ceilingMet 3
theorem rule_48c4a5102875_39 (actual : Nat) : check_48c4a5102875_39 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_48c4a5102875_39 2, check_48c4a5102875_39 3, check_48c4a5102875_39 4) = (true, true, false) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第十五条　河道采砂许可证有效期不得超过3年。
河道采砂许可证有效期届满或者累计采砂量达到许可总量时，采砂单位应当终止采砂行为，并按照规定对作业现场进行清理、拆除采砂设备、设施和复平采砂坑槽、清除行洪障碍物，恢复自然河道；发证机关应当依法注销河道采砂许可证，并予以公告。
采砂作业方式、机具需要变更的，应当向作出许可决定的县（区）人民政府水行政主管部门申请办理变更手续。
数量上限 · 「不得超过3年」
-/
def check_6d735a5fd9fc_15 := ceilingMet 3
theorem rule_6d735a5fd9fc_15 (actual : Nat) : check_6d735a5fd9fc_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6d735a5fd9fc_15 2, check_6d735a5fd9fc_15 3, check_6d735a5fd9fc_15 4) = (true, true, false) := by decide

end LocalLaw.Supplement
