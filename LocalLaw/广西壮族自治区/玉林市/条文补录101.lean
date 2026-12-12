import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第四十四条　餐饮服务经营人和国家机关、企业事业单位食堂等应当将餐厨垃圾交由依法取得餐厨垃圾收运、处置许可的单位收集、运输，不得排入城市排水管道、公共厕所，不得与其他垃圾混倒。
餐饮服务单位应当建立餐厨垃圾收集处理情况台账，记录日产餐厨垃圾数量、处理时间和收购（集）单位的名称、地址、联系方式等信息，并保存至少两年。
数量下限 · 「至少两年」
-/
def check_cd9587d1fa35_44 := floorMet 2
theorem rule_cd9587d1fa35_44 (actual : Nat) : check_cd9587d1fa35_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cd9587d1fa35_44 1, check_cd9587d1fa35_44 2, check_cd9587d1fa35_44 3) = (false, true, true) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第八条　编制城市绿地系统规划，城市建成区绿地率不低于百分之四十，绿化覆盖率不低于百分之四十三，人均公园绿地面积不低于十四点八平方米。
城市新区建设，三百米半径内应当至少规划建设一处两千平方米以上的公园绿地，五百米半径内应当至少规划建设一处五千平方米以上的公园绿地，二千米半径内应当至少规划建设一处一万平方米以上的公园绿地。
比例下限 · 「不低于百分之四十三」
-/
def check_0b0dd09056fd_8 := fractionMin 43 100
theorem rule_0b0dd09056fd_8 (total part : Nat) :
    check_0b0dd09056fd_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 43 * total - 100 * part = 0 :=
  fraction_min_gap 43 100 total part
example : (check_0b0dd09056fd_8 100 42, check_0b0dd09056fd_8 100 43, check_0b0dd09056fd_8 100 44, check_0b0dd09056fd_8 0 0, check_0b0dd09056fd_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第九条　工程建设项目应当按照下列绿地率标准安排附属绿化用地：
（一）居住类工程建设项目不低于百分之三十,旧改住宅项目不低于百分之二十五;
（二）医院、疗养院、学校、机关团体、公共文化设施等单位不低于百分之三十五；
（三）新区的主干道不低于百分之二十，次干道不低于百分之十五，旧区扩建的主干道不低于百分之十五，次干道不低于百分之十;
（四）交通枢纽、商业中心不低于百分之二十;
（五）其他类工程建设项目绿化用地比例指标按照国家有关规定执行。
比例下限 · 「不低于百分之二十五」
-/
def check_0b0dd09056fd_9 := fractionMin 25 100
theorem rule_0b0dd09056fd_9 (total part : Nat) :
    check_0b0dd09056fd_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_0b0dd09056fd_9 100 24, check_0b0dd09056fd_9 100 25, check_0b0dd09056fd_9 100 26, check_0b0dd09056fd_9 0 0, check_0b0dd09056fd_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第三十五条　法规草案修改稿经各代表团审议，由监察法制和司法委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ff8c0b74d175_35 := moreThanHalf
theorem rule_ff8c0b74d175_35 (total yes : Nat) :
    check_ff8c0b74d175_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff8c0b74d175_35 6 3, check_ff8c0b74d175_35 6 4, check_ff8c0b74d175_35 5 3, check_ff8c0b74d175_35 5 6, check_ff8c0b74d175_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第四十一条　法规草案经三次常务委员会会议审议，由监察法制和司法委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，监察法制和司法委员会应当向全体会议作法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_ff8c0b74d175_41 := moreThanHalf
theorem rule_ff8c0b74d175_41 (total yes : Nat) :
    check_ff8c0b74d175_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff8c0b74d175_41 6 3, check_ff8c0b74d175_41 6 4, check_ff8c0b74d175_41 5 3, check_ff8c0b74d175_41 5 6, check_ff8c0b74d175_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第六十四条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_ff8c0b74d175_64 := moreThanHalf
theorem rule_ff8c0b74d175_64 (total yes : Nat) :
    check_ff8c0b74d175_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff8c0b74d175_64 6 3, check_ff8c0b74d175_64 6 4, check_ff8c0b74d175_64 5 3, check_ff8c0b74d175_64 5 6, check_ff8c0b74d175_64 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
