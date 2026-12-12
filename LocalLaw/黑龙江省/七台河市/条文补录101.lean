import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第四十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出地方性法规草案表决稿。
过半数 · 「过半数」
-/
def check_d623301e6458_41 := moreThanHalf
theorem rule_d623301e6458_41 (total yes : Nat) :
    check_d623301e6458_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d623301e6458_41 6 3, check_d623301e6458_41 6 4, check_d623301e6458_41 5 3, check_d623301e6458_41 5 6, check_d623301e6458_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第五十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议初次审议后，将地方性法规草案修改文稿向市人民代表大会代表以及有关部门和专家、基层立法联系点等征求意见，并向社会公布，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_d623301e6458_54 := floorMet 15
theorem rule_d623301e6458_54 (actual : Nat) : check_d623301e6458_54 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d623301e6458_54 14, check_d623301e6458_54 15, check_d623301e6458_54 16) = (false, true, true) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第六十六条　地方性法规草案表决稿，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_d623301e6458_66 := moreThanHalf
theorem rule_d623301e6458_66 (total yes : Nat) :
    check_d623301e6458_66 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d623301e6458_66 6 3, check_d623301e6458_66 6 4, check_d623301e6458_66 5 3, check_d623301e6458_66 5 6, check_d623301e6458_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第八十四条　地方性法规解释草案表决稿由主任会议提请常务委员会会议表决，经常务委员会全体组成人员过半数通过。报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_d623301e6458_84 := moreThanHalf
theorem rule_d623301e6458_84 (total yes : Nat) :
    check_d623301e6458_84 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d623301e6458_84 6 3, check_d623301e6458_84 6 4, check_d623301e6458_84 5 3, check_d623301e6458_84 5 6, check_d623301e6458_84 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文
第七条　医疗卫生机构应当依法分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置，并按照类别分置于防渗漏、防锐器穿透的专用包装物或者密闭的容器内，建立医疗废物的暂时贮存设施、设备，不得露天存放医疗废物。
二级以上医疗卫生机构应将医疗废物于当日交医疗废物集中处置单位处置；其他医疗卫生机构医疗废物暂时贮存时间不得超过2日；村级医疗卫生机构应将医疗废物用密封的医疗废物周转箱运至上级乡镇医疗卫生机构集中转交医疗废物集中处置单位处置。
医疗卫生机构应当建立医源性污水处理设施或购置污水处理设备，产生的污水、传染病病人或者疑似传染病病人的排泄物，应当按照国家规定严格消毒，达到国家规定的排放标准后，方可排入污水处理系统。
数量上限 · 「不得超过2日」
-/
def check_a2e226b1d298_7 := ceilingMet 2
theorem rule_a2e226b1d298_7 (actual : Nat) : check_a2e226b1d298_7 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a2e226b1d298_7 1, check_a2e226b1d298_7 2, check_a2e226b1d298_7 3) = (true, true, false) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十二条　违反本条例第二十一条规定，擅自占用城市绿地或者临时占用城市绿地期满后未及时恢复绿地的，由城市绿化行政主管部门责令限期退还、恢复原状，按照绿地使用补偿费标准处以一倍以上三倍以下罚款；造成损失的，应当负赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3394170469fc_32 := scaledBand 1 3
theorem rule_3394170469fc_32 (base paid : Nat) :
    check_3394170469fc_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3394170469fc_32 101 100, check_3394170469fc_32 101 101, check_3394170469fc_32 101 303, check_3394170469fc_32 101 304, check_3394170469fc_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十四条　违反本条例第二十六条规定，擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，处以树木基准价值五倍以上十倍以下罚款；造成损失的，应当负赔偿责任。
树木基准价值标准由市人民政府另行制定。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_3394170469fc_34 := scaledBand 5 10
theorem rule_3394170469fc_34 (base paid : Nat) :
    check_3394170469fc_34 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_3394170469fc_34 101 504, check_3394170469fc_34 101 505, check_3394170469fc_34 101 1010, check_3394170469fc_34 101 1011, check_3394170469fc_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十五条　违反本条例第二十八条规定，砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，由城市绿化行政主管部门责令停止侵害，处以树木基准价值五倍以上十倍以下的罚款；造成损失的，应当负赔偿责任。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_3394170469fc_35 := scaledBand 5 10
theorem rule_3394170469fc_35 (base paid : Nat) :
    check_3394170469fc_35 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_3394170469fc_35 101 504, check_3394170469fc_35 101 505, check_3394170469fc_35 101 1010, check_3394170469fc_35 101 1011, check_3394170469fc_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文
第十三条　煤矸石临时堆放场（库）建设应当符合国家环境保护标准，占地规模应当与煤炭生产和洗选加工能力相匹配，不得超过三年储矸量，且应当有后续综合利用方案。
数量上限 · 「不得超过三年」
-/
def check_2a112754cd8e_13 := ceilingMet 3
theorem rule_2a112754cd8e_13 (actual : Nat) : check_2a112754cd8e_13 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2a112754cd8e_13 2, check_2a112754cd8e_13 3, check_2a112754cd8e_13 4) = (true, true, false) := by decide

end LocalLaw.Supplement
