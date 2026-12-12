import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第二十九条　养犬人携带犬只出户应当遵守下列规定：
1.  为犬只佩戴犬只标识；
（二）为犬只束牵引带，牵引带长度不得超过一点五米；
（三）在拥挤场合收紧牵引带，并避让他人尤其是老年人、残疾人、孕妇和儿童；
（四)
进入楼道或者乘坐电梯，应当避开高峰时间，并采取配戴嘴套，装入犬袋（笼）或者怀抱等预防犬只伤人的措施;
（五）乘坐出租汽车的，应当征得驾驶人员同意，并怀抱犬只或者为犬只佩戴嘴套；
（六）不得放任、驱使犬只恐吓、伤害他人；
（七）即时清除犬只排泄物；
（八）不得由未满十六周岁的未成年人单独携带。
单位饲养犬只应当拴养或者圈养，不得离开饲养场所；因免疫、登记、诊疗等原因需要离开饲养场所的，应当将犬只装入犬笼。
未满周岁 · 「未满十六周岁」
-/
def check_057c25c95265_29 := younger 16
theorem rule_057c25c95265_29 (actual : Nat) : check_057c25c95265_29 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_057c25c95265_29 15, check_057c25c95265_29 16, check_057c25c95265_29 17) = (true, false, false) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改后，提出地方性法规草案表决稿，由主席团提请大会全体会议表决。
地方性法规草案表决稿，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0e16491dc8bb_29 := moreThanHalf
theorem rule_0e16491dc8bb_29 (total yes : Nat) :
    check_0e16491dc8bb_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e16491dc8bb_29 6 3, check_0e16491dc8bb_29 6 4, check_0e16491dc8bb_29 5 3, check_0e16491dc8bb_29 5 6, check_0e16491dc8bb_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第四十条　列入常务委员会会议议程的地方性法规案，应当将地方性法规草案及其说明等在哈密市人民政府网站、《哈密日报》或者其他媒体上公布，广泛征求意见，时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_0e16491dc8bb_40 := floorMet 30
theorem rule_0e16491dc8bb_40 (actual : Nat) : check_0e16491dc8bb_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e16491dc8bb_40 29, check_0e16491dc8bb_40 30, check_0e16491dc8bb_40 31) = (false, true, true) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第四十四条　地方性法规草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0e16491dc8bb_44 := moreThanHalf
theorem rule_0e16491dc8bb_44 (total yes : Nat) :
    check_0e16491dc8bb_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e16491dc8bb_44 6 3, check_0e16491dc8bb_44 6 4, check_0e16491dc8bb_44 5 3, check_0e16491dc8bb_44 5 6, check_0e16491dc8bb_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第三十条　因基本建设等非生活临时取水的，建设单位应当提前10日向水行政部门提交临时取水申请，并按批准的计划取水、缴纳水资源费。临时取水完成后，取水设施应当移交水行政部门管理或者按规定拆除、填埋、恢复原貌。
提前量 · 「提前10日」
-/
def check_e74a124d20f1_30 := leadDifference 10
theorem rule_e74a124d20f1_30 (actual : Nat) : check_e74a124d20f1_30 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_e74a124d20f1_30 9, check_e74a124d20f1_30 10, check_e74a124d20f1_30 11) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
