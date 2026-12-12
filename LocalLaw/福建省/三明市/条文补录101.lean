import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第三十六条　违反本条例第十五条第五项规定，致使森林、林木受到损坏的，依法赔偿损失；由林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值两倍以上五倍以下罚款。
倍数罚款 · 「两倍以上五倍以下罚款」
-/
def check_c728bf1fa98c_36 := scaledBand 2 5
theorem rule_c728bf1fa98c_36 (base paid : Nat) :
    check_c728bf1fa98c_36 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c728bf1fa98c_36 101 201, check_c728bf1fa98c_36 101 202, check_c728bf1fa98c_36 101 505, check_c728bf1fa98c_36 101 506, check_c728bf1fa98c_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_098a6b3f1848_30 := moreThanHalf
theorem rule_098a6b3f1848_30 (total yes : Nat) :
    check_098a6b3f1848_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_098a6b3f1848_30 6 3, check_098a6b3f1848_30 6 4, check_098a6b3f1848_30 5 3, check_098a6b3f1848_30 5 6, check_098a6b3f1848_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文
第四十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_098a6b3f1848_46 := moreThanHalf
theorem rule_098a6b3f1848_46 (total yes : Nat) :
    check_098a6b3f1848_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_098a6b3f1848_46 6 3, check_098a6b3f1848_46 6 4, check_098a6b3f1848_46 5 3, check_098a6b3f1848_46 5 6, check_098a6b3f1848_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文
第五十二条　专门委员会、常务委员会有关工作机构研究拟订法规解释草案，由主任会议提请列入常务委员会会议审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，十五日内报省人民代表大会常务委员会批准。批准后，常务委员会及时发布公告予以公布。
过半数 · 「过半数」
-/
def check_098a6b3f1848_52 := moreThanHalf
theorem rule_098a6b3f1848_52 (total yes : Nat) :
    check_098a6b3f1848_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_098a6b3f1848_52 6 3, check_098a6b3f1848_52 6 4, check_098a6b3f1848_52 5 3, check_098a6b3f1848_52 5 6, check_098a6b3f1848_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十八条　饲养的犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内，将超过限养数量的犬只转让给符合养犬条件的个人或者送至犬只收容留检场所。鼓励养犬人对饲养的犬只实施绝育措施。
个人接收临时寄养犬只的，应当符合养犬条件，且寄养犬只已办理养犬登记。个人接收临时寄养犬只的数量不得超过一只，寄养时间不得超过两个月。
数量上限 · 「不得超过两个月」
-/
def check_09e3fa417a65_18 := ceilingMet 2
theorem rule_09e3fa417a65_18 (actual : Nat) : check_09e3fa417a65_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_09e3fa417a65_18 1, check_09e3fa417a65_18 2, check_09e3fa417a65_18 3) = (true, true, false) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第九条　建设项目的园林绿化用地面积占建设项目用地总面积的比例指标（以下简称“绿地率”），应当符合下列规定：
（一）新建城区中居住用地、一般单位不得低于百分之三十，学校、医院、疗养院、机关团体、公共文化设施等单位不得低于百分之三十五；
（二）旧城改造区中居住用地、一般单位不得低于百分之二十五，学校、医院、疗养院、机关团体、公共文化设施等单位不得低于百分之三十；
（三）工业、商业、城市道路以及其他建设项目的绿地率按照城市绿地系统规划执行。
单位和居住用地现有绿地率低于前款规定，尚有空地可以绿化的，应当限期绿化，不得闲置，不得他用。
比例下限 · 「不得低于百分之三十五」
-/
def check_44748d93c05a_9 := fractionMin 35 100
theorem rule_44748d93c05a_9 (total part : Nat) :
    check_44748d93c05a_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_44748d93c05a_9 100 34, check_44748d93c05a_9 100 35, check_44748d93c05a_9 100 36, check_44748d93c05a_9 0 0, check_44748d93c05a_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第十五条　园林绿化工程施工合同应当约定不少于一年的施工保修养护期。保修养护期满，城市园林绿化主管部门应当监督工程移交，并在三个月内完成工程质量综合评价，评价结果纳入园林绿化市场主体信用记录。
数量下限 · 「不少于一年」
-/
def check_44748d93c05a_15 := floorMet 1
theorem rule_44748d93c05a_15 (actual : Nat) : check_44748d93c05a_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_44748d93c05a_15 0, check_44748d93c05a_15 1, check_44748d93c05a_15 2) = (false, true, true) := by decide

end LocalLaw.Supplement
