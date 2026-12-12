import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文
第三十四条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6debdb6cee23_34 := moreThanHalf
theorem rule_6debdb6cee23_34 (total yes : Nat) :
    check_6debdb6cee23_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6debdb6cee23_34 6 3, check_6debdb6cee23_34 6 4, check_6debdb6cee23_34 5 3, check_6debdb6cee23_34 5 6, check_6debdb6cee23_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文
第五十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6debdb6cee23_54 := moreThanHalf
theorem rule_6debdb6cee23_54 (total yes : Nat) :
    check_6debdb6cee23_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6debdb6cee23_54 6 3, check_6debdb6cee23_54 6 4, check_6debdb6cee23_54 5 3, check_6debdb6cee23_54 5 6, check_6debdb6cee23_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十条　违反本条例第十九条规定，地下管线建设单位擅自占用、挖掘城市道路的，或者未按要求修复城市道路的，由市政工程行政主管部门或者其他有关部门责令限期改正，可以处二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_5791222809b9_40 := ceilingMet 2000000
theorem rule_5791222809b9_40 (actual : Nat) : check_5791222809b9_40 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_5791222809b9_40 1999999, check_5791222809b9_40 2000000, check_5791222809b9_40 2000001) = (true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十五条　违反本条例第二十七条规定，地下管线产权、管理单位不履行相应职责的，由市政工程行政主管部门责令限期改正，可以处二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_5791222809b9_45 := ceilingMet 2000000
theorem rule_5791222809b9_45 (actual : Nat) : check_5791222809b9_45 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_5791222809b9_45 1999999, check_5791222809b9_45 2000000, check_5791222809b9_45 2000001) = (true, true, false) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第十七条　驾驶电动自行车上道路行驶，驾驶人应当遵守下列要求：
（一）年满十六周岁；
（二）按照规定悬挂号牌；
（三）佩戴安全头盔；
（四）遵守交通信号灯、标志标线，服从交通管理；
（五）行人优先，遇行人横过道路时应当减速避让；
（六）法律法规规定的电动自行车道路行驶的其他要求。
年满周岁 · 「年满十六周岁」
-/
def check_9c7c73fd3ca0_17 := floorMet 16
theorem rule_9c7c73fd3ca0_17 (actual : Nat) : check_9c7c73fd3ca0_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9c7c73fd3ca0_17 15, check_9c7c73fd3ca0_17 16, check_9c7c73fd3ca0_17 17) = (false, true, true) := by decide

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文
第四十四条　违反本条例第二十条第三款规定，破坏宜宾白酒历史文化保护标志，或者擅自移动宜宾白酒历史文化保护标志的，由市、县级人民政府文化旅游主管部门给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_bfd71880517c_44 := ceilingMet 20000
theorem rule_bfd71880517c_44 (actual : Nat) : check_bfd71880517c_44 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_bfd71880517c_44 19999, check_bfd71880517c_44 20000, check_bfd71880517c_44 20001) = (true, true, false) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文
第二十二条　无法确定当事人的违法建设，查处机关应当在县级以上公共媒体和违法建设所在地现场显著位置发布公告，要求限期处理，公告期限不少于三十日；公告期满后仍无法确定当事人的，查处机关可以经公证机构办理证据保全手续后，依法予以处理。
数量下限 · 「不少于三十日」
-/
def check_dbf9364c4ded_22 := floorMet 30
theorem rule_dbf9364c4ded_22 (actual : Nat) : check_dbf9364c4ded_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dbf9364c4ded_22 29, check_dbf9364c4ded_22 30, check_dbf9364c4ded_22 31) = (false, true, true) := by decide

end LocalLaw.Supplement
