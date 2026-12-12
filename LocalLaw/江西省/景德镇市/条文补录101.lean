import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第二十三条　违反本条例第十五条第二款规定，景德镇陶瓷协会对符合规定条件的申请拒绝办理许可手续的，或者对不符合规定条件的申请办理许可手续，并给消费者造成损害的，由市市场监督管理部门责令景德镇陶瓷协会限期改正；拒不改正的，处以违法所得三倍以下的罚款，但最高不超过三万元；没有违法所得的，处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_efecfacbb795_23 := ceilingMet 1000000
theorem rule_efecfacbb795_23 (actual : Nat) : check_efecfacbb795_23 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_efecfacbb795_23 999999, check_efecfacbb795_23 1000000, check_efecfacbb795_23 1000001) = (true, true, false) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第三十二条　违反本条例第十七条第二款规定，未经批准交换御窑博物馆馆藏出土文物的，由市人民政府文物行政部门责令改正，可以并处二万元以下的罚款，有违法所得的，没收违法所得。
罚款上限 · 「二万元以下的罚款」
-/
def check_8e12f0863989_32 := ceilingMet 2000000
theorem rule_8e12f0863989_32 (actual : Nat) : check_8e12f0863989_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_8e12f0863989_32 1999999, check_8e12f0863989_32 2000000, check_8e12f0863989_32 2000001) = (true, true, false) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文
第三十三条　列入常务委员会会议议程的法规案，除了依法不宜公开的以外，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_f5c889cb55a4_33 := floorMet 30
theorem rule_f5c889cb55a4_33 (actual : Nat) : check_f5c889cb55a4_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f5c889cb55a4_33 29, check_f5c889cb55a4_33 30, check_f5c889cb55a4_33 31) = (false, true, true) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文
第三十七条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。法规通过后，依照本章第四节的规定报批和公布。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f5c889cb55a4_37 := moreThanHalf
theorem rule_f5c889cb55a4_37 (total yes : Nat) :
    check_f5c889cb55a4_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f5c889cb55a4_37 6 3, check_f5c889cb55a4_37 6 4, check_f5c889cb55a4_37 5 3, check_f5c889cb55a4_37 5 6, check_f5c889cb55a4_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文
第四十七条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
法规解释的报批与公布，依照本条例第三章第四节的规定执
行。
过半数 · 「过半数」
-/
def check_f5c889cb55a4_47 := moreThanHalf
theorem rule_f5c889cb55a4_47 (total yes : Nat) :
    check_f5c889cb55a4_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f5c889cb55a4_47 6 3, check_f5c889cb55a4_47 6 4, check_f5c889cb55a4_47 5 3, check_f5c889cb55a4_47 5 6, check_f5c889cb55a4_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文
第十七条　在道路上驾驶机动车，应当遵守下列规定：
（一）不得在道路上追逐竞驶；
（二）通过设置有延长待转区的路口时，应当依次进入待转区等待；
（三）通过有交通信号灯控制的路口遇停止信号时，应当靠近停止线依次等候；
（四）在夜间照明状况良好路段，距同向行驶的前方机动车间距不超过一百米，或者与对向行驶的车辆、行人交汇时，不得使用远光灯；
（五）不得穿插或者使用危险报警闪光灯尾随执行紧急任务的车队或者特种车辆，路遇正在执行紧急任务的车队或者特种车辆应当主动避让；
（六）不得有赤脚、穿拖鞋、穿跟高四厘米以上高跟鞋或者拨打接听手持电话、浏览电子设备、吸烟等妨碍安全驾驶的行为；
（七）载客汽车车厢内放置物品，不得遮挡车窗，不得从车窗、车门以及后备箱处凸出到车身以外；
（八）机动车右转进入沿街单位、小区时，应当在最右侧机动车道依次排队进入；
（九）法律、法规的其他规定。
数量上限 · 「不超过一百米」
-/
def check_25e421d70eb8_17 := ceilingMet 100
theorem rule_25e421d70eb8_17 (actual : Nat) : check_25e421d70eb8_17 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_25e421d70eb8_17 99, check_25e421d70eb8_17 100, check_25e421d70eb8_17 101) = (true, true, false) := by decide

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文
第四十六条　违反本条例第十六条规定，破坏保护标志的，由公安机关或者市、县（市、区）人民政府文化旅游主管部门给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_1b8a3df69929_46 := ceilingMet 20000
theorem rule_1b8a3df69929_46 (actual : Nat) : check_1b8a3df69929_46 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1b8a3df69929_46 19999, check_1b8a3df69929_46 20000, check_1b8a3df69929_46 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
