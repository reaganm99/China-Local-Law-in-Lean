import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_14fac2b78656_29 := moreThanHalf
theorem rule_14fac2b78656_29 (total yes : Nat) :
    check_14fac2b78656_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_14fac2b78656_29 6 3, check_14fac2b78656_29 6 4, check_14fac2b78656_29 5 3, check_14fac2b78656_29 5 6, check_14fac2b78656_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文
第四十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_14fac2b78656_40 := moreThanHalf
theorem rule_14fac2b78656_40 (total yes : Nat) :
    check_14fac2b78656_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_14fac2b78656_40 6 3, check_14fac2b78656_40 6 4, check_14fac2b78656_40 5 3, check_14fac2b78656_40 5 6, check_14fac2b78656_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第三十三条　因抢修供水设施，确需开挖道路的，在不影响其他公共设施安全的情况下可以先抢修，后报批。集中连片区域性停水，可能对生产、生活造成重大影响的，应当在停水前报经住房和城乡建设、水行政主管部门批准，并向社会公告。
因工程施工、设备维修等原因，确需停止供水的，应当提前24小时通知用水户。因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时通知用水单位和个人，尽快恢复正常供水，并报告住房和城乡建设、水行政主管部门。
提前量 · 「提前24小时」
-/
def check_c4b1c1c3b9c8_33 := leadDifference 24
theorem rule_c4b1c1c3b9c8_33 (actual : Nat) : check_c4b1c1c3b9c8_33 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_c4b1c1c3b9c8_33 23, check_c4b1c1c3b9c8_33 24, check_c4b1c1c3b9c8_33 25) = (-1, 0, 1) := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文
第十三条　严格控制占用湿地。
因依法批准的建设项目需要临时占用湿地的，用地单位应当向自然资源主管部门提交湿地临时占用方案。临时占用湿地的期限不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。临时占用湿地期满后一年内，用地单位应当按照湿地恢复方案恢复。
因防洪抢险等突发事件需要占用湿地的，依照有关法律、法规执行。
数量上限 · 「不得超过二年」
-/
def check_cbccb66906a4_13 := ceilingMet 2
theorem rule_cbccb66906a4_13 (actual : Nat) : check_cbccb66906a4_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_cbccb66906a4_13 1, check_cbccb66906a4_13 2, check_cbccb66906a4_13 3) = (true, true, false) := by decide

end LocalLaw.Supplement
