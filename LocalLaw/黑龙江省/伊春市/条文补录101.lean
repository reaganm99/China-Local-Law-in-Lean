import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文
第四十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b49fe23c210b_41 := moreThanHalf
theorem rule_b49fe23c210b_41 (total yes : Nat) :
    check_b49fe23c210b_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b49fe23c210b_41 6 3, check_b49fe23c210b_41 6 4, check_b49fe23c210b_41 5 3, check_b49fe23c210b_41 5 6, check_b49fe23c210b_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文
第五十二条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案修改文稿向社会公布，征求意见，但是经主任会议决定不公布的除外，向社会公布征求意见的时间一般不少于15个工作日。
数量下限 · 「不少于15个工作日」
-/
def check_b49fe23c210b_52 := floorMet 15
theorem rule_b49fe23c210b_52 (actual : Nat) : check_b49fe23c210b_52 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b49fe23c210b_52 14, check_b49fe23c210b_52 15, check_b49fe23c210b_52 16) = (false, true, true) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文
第五十六条　法规草案表决稿经法制委员会审议提出，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_b49fe23c210b_56 := moreThanHalf
theorem rule_b49fe23c210b_56 (total yes : Nat) :
    check_b49fe23c210b_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b49fe23c210b_56 6 3, check_b49fe23c210b_56 6 4, check_b49fe23c210b_56 5 3, check_b49fe23c210b_56 5 6, check_b49fe23c210b_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文
第七十八条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。报省人民代表大会常务委员会批准后，以常务委员会公告形式公布并按规定备案。
过半数 · 「过半数」
-/
def check_b49fe23c210b_78 := moreThanHalf
theorem rule_b49fe23c210b_78 (total yes : Nat) :
    check_b49fe23c210b_78 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b49fe23c210b_78 6 3, check_b49fe23c210b_78 6 4, check_b49fe23c210b_78 5 3, check_b49fe23c210b_78 5 6, check_b49fe23c210b_78 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第三十条　建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的有效期限为二年。确需延长的，建设单位或者个人应当在有效期届满三十日前向城乡规划主管部门提出申请。经批准后，可以延续一次，延长期限不得超过一年。未获得延续批准或者在规定的期限内未取得后续批准文件的，规划许可自行失效。
数量上限 · 「不得超过一年」
-/
def check_e661935c6fa3_30 := ceilingMet 1
theorem rule_e661935c6fa3_30 (actual : Nat) : check_e661935c6fa3_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e661935c6fa3_30 0, check_e661935c6fa3_30 1, check_e661935c6fa3_30 2) = (true, true, false) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第四十条　修建性详细规划、建设工程设计方案总平面图在建设工程规划许可前应当进行批前公示，采用现场公示和政府网站公示，公示期不少于七个工作日。
在施工现场醒目位置应当设立建设工程规划许可公告牌，直至规划核实合格后方可拆除。
法律、行政法规规定不得公开的内容除外。
数量下限 · 「不少于七个工作日」
-/
def check_e661935c6fa3_40 := floorMet 7
theorem rule_e661935c6fa3_40 (actual : Nat) : check_e661935c6fa3_40 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_e661935c6fa3_40 6, check_e661935c6fa3_40 7, check_e661935c6fa3_40 8) = (false, true, true) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第二十二条　任何单位和个人不得擅自占用城市绿化用地，因建设或者其他特殊需要临时占用的，应当经城市绿化行政主管部门同意，并按照有关规定办理临时占用绿地手续。
经同意临时占用城市绿化用地的，申请人应当向绿化管理责任单位缴纳绿地占用、挖掘赔偿费。占用期满后，申请人应当及时恢复绿地。对审批范围外的其他城市绿地及设施造成损坏的，应当承担赔偿责任。
临时占用期限不得超过一年。超过一年确需继续占用的，应当在期满前十五个工作日内重新办理审批手续。每次延期时限为六个月，临时占用总期限不得超过两年。
数量上限 · 「不得超过一年」
-/
def check_e84057daca7b_22 := ceilingMet 1
theorem rule_e84057daca7b_22 (actual : Nat) : check_e84057daca7b_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e84057daca7b_22 0, check_e84057daca7b_22 1, check_e84057daca7b_22 2) = (true, true, false) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第三十三条　违反本条例第十三条规定，建设工程项目绿地率未达到标准的，由城市绿化行政主管部门责令限期改正，并对建设单位按未达标绿地面积处以所在区域当年基准地价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_e84057daca7b_33 := scaledBand 1 2
theorem rule_e84057daca7b_33 (base paid : Nat) :
    check_e84057daca7b_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e84057daca7b_33 101 100, check_e84057daca7b_33 101 101, check_e84057daca7b_33 101 202, check_e84057daca7b_33 101 203, check_e84057daca7b_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第三十七条　违反本条例第二十三条规定，商业、服务摊点不服从公园、广场绿地管理责任单位管理的，由城市绿化行政主管部门给予警告，可以并处一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销营业执照。
罚款上限 · 「一千元以下罚款」
-/
def check_e84057daca7b_37 := ceilingMet 100000
theorem rule_e84057daca7b_37 (actual : Nat) : check_e84057daca7b_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e84057daca7b_37 99999, check_e84057daca7b_37 100000, check_e84057daca7b_37 100001) = (true, true, false) := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十一条　餐厨废弃物收运单位应当遵守下列规定：
（一）与餐厨废弃物产生单位和其他生产经营者签订餐厨废弃物收运合同，约定收运时间、地点、方式等事项，并报送县级市容环境卫生主管部门备案；
（二）使用专用车辆密闭运输餐厨废弃物，保持车况良好和整洁；
（三）为专用运输车辆安装行驶及装卸记录装置，并确保准确运行；
（四）及时收运餐厨废弃物，收运间隔时限不得超过二十四小时；
（五）执行环境卫生作业标准和规范，保持收运作业区环境整洁；
（六）将餐厨废弃物交由具备相应资质条件的单位进行无害化处理；
（七）法律、法规的其他规定。
数量上限 · 「不得超过二十四小时」
-/
def check_7e07b7ef9d38_11 := ceilingMet 24
theorem rule_7e07b7ef9d38_11 (actual : Nat) : check_7e07b7ef9d38_11 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_7e07b7ef9d38_11 23, check_7e07b7ef9d38_11 24, check_7e07b7ef9d38_11 25) = (true, true, false) := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十三条　餐厨废弃物产生、收运、处置单位和其他生产经营者应当建立管理台账，如实记录餐厨废弃物有关情况，并定期向县级市容环境卫生主管部门报告。管理台账保存期限不得少于五年。
市市容环境卫生主管部门应当加快建立餐厨废弃物产生、收运、处置电子台账管理系统，对餐厨废弃物产生、收运、处置各个环节进行有效监控，发现问题及时处理。
数量下限 · 「不得少于五年」
-/
def check_7e07b7ef9d38_13 := floorMet 5
theorem rule_7e07b7ef9d38_13 (actual : Nat) : check_7e07b7ef9d38_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_7e07b7ef9d38_13 4, check_7e07b7ef9d38_13 5, check_7e07b7ef9d38_13 6) = (false, true, true) := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第二十条　违反本条例规定，畜禽养殖场利用未经无害化处理的餐厨废弃物饲喂畜禽的，由市容环境卫生主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_7e07b7ef9d38_20 := ceilingMet 10000000
theorem rule_7e07b7ef9d38_20 (actual : Nat) : check_7e07b7ef9d38_20 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_7e07b7ef9d38_20 9999999, check_7e07b7ef9d38_20 10000000, check_7e07b7ef9d38_20 10000001) = (true, true, false) := by decide

end LocalLaw.Supplement
