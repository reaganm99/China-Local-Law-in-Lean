import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3b295c1678ae_20 := moreThanHalf
theorem rule_3b295c1678ae_20 (total yes : Nat) :
    check_3b295c1678ae_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3b295c1678ae_20 6 3, check_3b295c1678ae_20 6 4, check_3b295c1678ae_20 5 3, check_3b295c1678ae_20 5 6, check_3b295c1678ae_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第三十五条　法规草案修改稿经常务委员会会议审议，由常务委员会法制工作机构根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_3b295c1678ae_35 := moreThanHalf
theorem rule_3b295c1678ae_35 (total yes : Nat) :
    check_3b295c1678ae_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3b295c1678ae_35 6 3, check_3b295c1678ae_35 6 4, check_3b295c1678ae_35 5 3, check_3b295c1678ae_35 5 6, check_3b295c1678ae_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第四十二条　地方性法规解释草案表决稿由常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_3b295c1678ae_42 := moreThanHalf
theorem rule_3b295c1678ae_42 (total yes : Nat) :
    check_3b295c1678ae_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3b295c1678ae_42 6 3, check_3b295c1678ae_42 6 4, check_3b295c1678ae_42 5 3, check_3b295c1678ae_42 5 6, check_3b295c1678ae_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第五十五条　地方性法规应当明确规定施行日期。涉及公民、法人和其他组织重要权益或者需要做必要的实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_3b295c1678ae_55 := floorMet 3
theorem rule_3b295c1678ae_55 (actual : Nat) : check_3b295c1678ae_55 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3b295c1678ae_55 2, check_3b295c1678ae_55 3, check_3b295c1678ae_55 4) = (false, true, true) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第二十九条　违反本条例第十一条第二款规定，施工单位未按要求建立扬尘污染防治工作台账的，由县级以上人民政府住房和城乡建设等主管部门责令改正，并可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_73e2ce57868f_29 := ceilingMet 1000000
theorem rule_73e2ce57868f_29 (actual : Nat) : check_73e2ce57868f_29 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_73e2ce57868f_29 999999, check_73e2ce57868f_29 1000000, check_73e2ce57868f_29 1000001) = (true, true, false) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第十一条　一个物业管理区域内的业主人数，按照专有部分的数量计算，一个专有部分按一人计算。但是，建设单位未出售的部分，以及同一买受人拥有一个以上专有部分的，按一人计算。
业主人数不足五十人的，全体业主参加业主大会会议；业主人数在五十人以上的，可以幢、单元、楼层等为单位，推选业主代表参加业主大会会议。业主代表一般不得少于三十人。
数量下限 · 「不得少于三十人」
-/
def check_a9ee6ca36ba4_11 := floorMet 30
theorem rule_a9ee6ca36ba4_11 (actual : Nat) : check_a9ee6ca36ba4_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a9ee6ca36ba4_11 29, check_a9ee6ca36ba4_11 30, check_a9ee6ca36ba4_11 31) = (false, true, true) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第十四条　业主委员会是业主大会的执行机构，主要履行下列职责：
（一）召集业主大会会议；
（二）定期报告业主大会有关决定执行情况并提出建议；
（三）根据业主大会决定，代表业主大会与物业服务人签订、续签、变更或者解除物业服务合同；
（四）听取业主意见建议，监督和协助物业服务人履行物业服务合同；
（五）确认物业共有部位、共用设施设备的维修、更新、改造方案并监督实施；
（六）监督管理规约的实施；
（七）协调业主和物业服务人之间的关系，监督管理业主共有收益的使用；
（八）组织筹备业主委员会换届和补选工作；
（九）负责业主大会交办的其他事项。
业主委员会召开会议应当有超过半数成员出席，作出的决定应当经全体成员半数以上同意。
比例下限 · 「半数以上」
-/
def check_a9ee6ca36ba4_14 := fractionMin 1 2
theorem rule_a9ee6ca36ba4_14 (total part : Nat) :
    check_a9ee6ca36ba4_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_a9ee6ca36ba4_14 2 0, check_a9ee6ca36ba4_14 2 1, check_a9ee6ca36ba4_14 2 2, check_a9ee6ca36ba4_14 0 0, check_a9ee6ca36ba4_14 2 3) =
    (false, true, true, false, false) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第三十六条　违反本条例第二十六条规定，物业服务人未按明码标价规定收取费用的，由市、县（市、区）市场监管行政主管部门责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_a9ee6ca36ba4_36 := ceilingMet 500000
theorem rule_a9ee6ca36ba4_36 (actual : Nat) : check_a9ee6ca36ba4_36 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a9ee6ca36ba4_36 499999, check_a9ee6ca36ba4_36 500000, check_a9ee6ca36ba4_36 500001) = (true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十二条　违反本条例第十九条第一款第（四）项规定，向饮用水水源保护区内擅自倾倒、堆放、丢弃、遗撒工业固体废物，或者未采取相应防范措施，造成工业固体废物扬散、流失、渗漏或者其他环境污染的，由市人民政府生态环境主管部门及其派出机构责令改正，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_a55d12502045_32 := scaledBand 1 3
theorem rule_a55d12502045_32 (base paid : Nat) :
    check_a55d12502045_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a55d12502045_32 101 100, check_a55d12502045_32 101 101, check_a55d12502045_32 101 303, check_a55d12502045_32 101 304, check_a55d12502045_32 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
