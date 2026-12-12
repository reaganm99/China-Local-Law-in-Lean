import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文
第三十五条　市、县（市、区）人民政府应当将本级留成用于社会福利的福利彩票公益金按照不低于百分之五十五的比例集中用于养老服务，并随着老年人口的增加逐步提高投入比例。
鼓励公民、法人和其他组织对养老服务事业进行慈善捐赠，开展多种形式的老年人关爱服务活动。
比例下限 · 「不低于百分之五十五」
-/
def check_f491f052fffd_35 := fractionMin 55 100
theorem rule_f491f052fffd_35 (total part : Nat) :
    check_f491f052fffd_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_f491f052fffd_35 100 54, check_f491f052fffd_35 100 55, check_f491f052fffd_35 100 56, check_f491f052fffd_35 0 0, check_f491f052fffd_35 100 101) =
    (false, true, true, false, false) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第三十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b2c79f8cedf7_35 := moreThanHalf
theorem rule_b2c79f8cedf7_35 (total yes : Nat) :
    check_b2c79f8cedf7_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2c79f8cedf7_35 6 3, check_b2c79f8cedf7_35 6 4, check_b2c79f8cedf7_35 5 3, check_b2c79f8cedf7_35 5 6, check_b2c79f8cedf7_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第五十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b2c79f8cedf7_55 := moreThanHalf
theorem rule_b2c79f8cedf7_55 (total yes : Nat) :
    check_b2c79f8cedf7_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2c79f8cedf7_55 6 3, check_b2c79f8cedf7_55 6 4, check_b2c79f8cedf7_55 5 3, check_b2c79f8cedf7_55 5 6, check_b2c79f8cedf7_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第六十九条　地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_b2c79f8cedf7_69 := moreThanHalf
theorem rule_b2c79f8cedf7_69 (total yes : Nat) :
    check_b2c79f8cedf7_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2c79f8cedf7_69 6 3, check_b2c79f8cedf7_69 6 4, check_b2c79f8cedf7_69 5 3, check_b2c79f8cedf7_69 5 6, check_b2c79f8cedf7_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第二十二条　管道燃气经营企业停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，在九十个工作日前向所在地燃气主管部门报告，经批准方可停业、歇业。
因施工、检修等原因需要临时调整管道燃气供气量或者暂停供气的，燃气经营企业应当将影响区域和时间提前四十八小时予以公告或者书面通知燃气用户，并在施工、检修等完成后三小时内恢复正常供气。居民用户恢复供气时间不能安排在二十二时至次日六时之间。
因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
因气源短缺需限制用户用气量的，应当优先保障居民生活用气，并将限制供气措施提前通知燃气用户。
提前量 · 「提前四十八小时」
-/
def check_bffdb70d1a41_22 := leadDifference 48
theorem rule_bffdb70d1a41_22 (actual : Nat) : check_bffdb70d1a41_22 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_bffdb70d1a41_22 47, check_bffdb70d1a41_22 48, check_bffdb70d1a41_22 49) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
