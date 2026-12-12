import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第十五条　地方性法规草案修改稿经各代表团审议后，由常务委员会法制工作委员会根据各代表团的审议意见进行修改，再由法制委员会统一审议，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体市人大代表的过半数通过。
过半数 · 「过半数」
-/
def check_5754e60f6ea6_15 := moreThanHalf
theorem rule_5754e60f6ea6_15 (total yes : Nat) :
    check_5754e60f6ea6_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5754e60f6ea6_15 6 3, check_5754e60f6ea6_15 6 4, check_5754e60f6ea6_15 5 3, check_5754e60f6ea6_15 5 6, check_5754e60f6ea6_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第三十一条　地方性法规草案修改稿经常务委员会会议审议后，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，再由法制委员会统一审议，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_5754e60f6ea6_31 := moreThanHalf
theorem rule_5754e60f6ea6_31 (total yes : Nat) :
    check_5754e60f6ea6_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5754e60f6ea6_31 6 3, check_5754e60f6ea6_31 6 4, check_5754e60f6ea6_31 5 3, check_5754e60f6ea6_31 5 6, check_5754e60f6ea6_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十八条　违反本条例规定，有下列情形之一的，由公安机关责令改正，给予警告；拒不改正的，处五百元以下罚款：
（一）在严格管理区携带犬只外出，不按规定佩戴犬牌、使用犬绳或者犬链，或者携带犬只乘坐电梯未采取防护措施的；
（二）携带犬只进入本条例规定禁止进入的区域的；
（三）携带外来犬只进入本市行政区域不能提供免疫证明或者动物检疫合格证明的；
（四）携带烈性犬、大型犬进入严格管理区的。
违反本条例规定，养犬人遗弃犬只的，由公安机关处五百元以上二千元以下罚款，并吊销养犬许可登记，五年之内不予许可养犬。
违反本条例规定，养犬人虐待犬只的，由公安机关处五百元以上二千元以下罚款；情节严重的，没收犬只，并吊销养犬许可登记，五年之内不予许可养犬。
罚款上限 · 「五百元以下罚款」
-/
def check_eb20ec0ccf3c_18 := ceilingMet 50000
theorem rule_eb20ec0ccf3c_18 (actual : Nat) : check_eb20ec0ccf3c_18 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_eb20ec0ccf3c_18 49999, check_eb20ec0ccf3c_18 50000, check_eb20ec0ccf3c_18 50001) = (true, true, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十九条　违反本条例规定，养犬人在严格管理区携犬出户未及时清理犬只粪便的，由城市管理和综合执法部门责令改正，给予警告，并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_eb20ec0ccf3c_19 := ceilingMet 20000
theorem rule_eb20ec0ccf3c_19 (actual : Nat) : check_eb20ec0ccf3c_19 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_eb20ec0ccf3c_19 19999, check_eb20ec0ccf3c_19 20000, check_eb20ec0ccf3c_19 20001) = (true, true, false) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第二十条　农村宅基地批准书和乡村建设规划许可证有效期为一年。到期未建设需要延续的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延长期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_b4cd5f3e43f3_20 := ceilingMet 1
theorem rule_b4cd5f3e43f3_20 (actual : Nat) : check_b4cd5f3e43f3_20 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b4cd5f3e43f3_20 0, check_b4cd5f3e43f3_20 1, check_b4cd5f3e43f3_20 2) = (true, true, false) := by decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文
第十一条　城市蓝线、城市河湖污染防治规划、水资源综合利用规划、海绵城市建设专项规划、城市排水和污水处理规划报送批准前，编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。编制机关应当充分考虑专家和公众的意见，并在报送批准的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_9be2a5f6bec0_11 := floorMet 30
theorem rule_9be2a5f6bec0_11 (actual : Nat) : check_9be2a5f6bec0_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9be2a5f6bec0_11 29, check_9be2a5f6bec0_11 30, check_9be2a5f6bec0_11 31) = (false, true, true) := by decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第二十条　违反本条例第十一条第一款规定，在禁止吸烟的公共场所吸烟的，由卫生健康部门责令改正，给予警告，可以并处五百元以下罚款。场所管理者未及时制止的，由卫生健康部门给予警告，并处一万元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_4abf8979d4ce_20 := ceilingMet 50000
theorem rule_4abf8979d4ce_20 (actual : Nat) : check_4abf8979d4ce_20 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_4abf8979d4ce_20 49999, check_4abf8979d4ce_20 50000, check_4abf8979d4ce_20 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
