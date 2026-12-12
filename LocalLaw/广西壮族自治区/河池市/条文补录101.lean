import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十九条　违反本条例第十七条第二款规定的，由市容和环境卫生行政主管部门责令限期清理，恢复原状，可以处二万元以下罚款；逾期不清理或者不恢复原状的，经县级以上人民政府批准，依法组织予以清理、拆除。
罚款上限 · 「二万元以下罚款」
-/
def check_95c5dd905a4d_39 := ceilingMet 2000000
theorem rule_95c5dd905a4d_39 (actual : Nat) : check_95c5dd905a4d_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_95c5dd905a4d_39 1999999, check_95c5dd905a4d_39 2000000, check_95c5dd905a4d_39 2000001) = (true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十一条　违反本条例第十九条第二款规定的，由市容和环境卫生行政主管部门责令限期改正，可处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_95c5dd905a4d_41 := ceilingMet 2000000
theorem rule_95c5dd905a4d_41 (actual : Nat) : check_95c5dd905a4d_41 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_95c5dd905a4d_41 1999999, check_95c5dd905a4d_41 2000000, check_95c5dd905a4d_41 2000001) = (true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第二十六条　建筑垃圾消纳场达到核准容量或者因其他原因无法继续消纳建筑垃圾需停止使用的，建筑垃圾消纳场业主应当提前三十日书面告知所在地市容环境卫生主管部门，由所在地市容环境卫生主管部门按照规定办理注销手续并向社会公布。
提前量 · 「提前三十日」
-/
def check_409349986b61_26 := leadDifference 30
theorem rule_409349986b61_26 (actual : Nat) : check_409349986b61_26 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_409349986b61_26 29, check_409349986b61_26 30, check_409349986b61_26 31) = (-1, 0, 1) := by decide

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文
第十八条　机动车驾驶人停放车辆应当遵守下列规定：
（一）在道路停车泊位按照规定的停放方向、时段、准停车型停放车辆；
（二）不得损坏停车场内设施、设备；
（三）按照规定支付车辆停放服务费用；
（四）在道路停车泊位和免费的公共停车场，不得占用两个以上停车泊位；
（五）在同一实施免费道路停车泊位上，车辆持续停放时间不得超过七十二小时；
（六）在道路停车泊位不得停放待售、待租的机动车；
（七）法律、法规规定的其他事项。
数量上限 · 「不得超过七十二小时」
-/
def check_73ed7a73f7ae_18 := ceilingMet 72
theorem rule_73ed7a73f7ae_18 (actual : Nat) : check_73ed7a73f7ae_18 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_73ed7a73f7ae_18 71, check_73ed7a73f7ae_18 72, check_73ed7a73f7ae_18 73) = (true, true, false) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第三十二条　法规草案修改稿经各代表团审议，由法制和监察司法委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_905f717b5231_32 := moreThanHalf
theorem rule_905f717b5231_32 (total yes : Nat) :
    check_905f717b5231_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_905f717b5231_32 6 3, check_905f717b5231_32 6 4, check_905f717b5231_32 5 3, check_905f717b5231_32 5 6, check_905f717b5231_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第五十条　法规草案修改稿经常务委员会会议审议，法制和监察司法委员会根据常务委员会组成人员审议的意见进行修改，提出法规草案建议表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制和监察司法委员会进一步审议。
过半数 · 「过半数」
-/
def check_905f717b5231_50 := moreThanHalf
theorem rule_905f717b5231_50 (total yes : Nat) :
    check_905f717b5231_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_905f717b5231_50 6 3, check_905f717b5231_50 6 4, check_905f717b5231_50 5 3, check_905f717b5231_50 5 6, check_905f717b5231_50 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
