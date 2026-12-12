import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文
第三条　村（居）民委员会制定或者修改村规民约、居民公约，应当广泛征求村（居）民意见，提出需要规范的内容和解决的问题，组织村（居）民深入开展研究、论证、协商，拟定村规民约、居民公约草案，听取党代表、人大代表、政协委员以及法律顾问、村务监督委员会、驻村（居）工作队等的意见建议。
村（居）民委员会可以将村规民约、居民公约草案送乡镇人民政府、街道办事处征求意见。
村规民约、居民公约草案应当经村（居）民会议到会人员的过半数通过。
过半数 · 「过半数」
-/
def check_0841deab69d1_3 := moreThanHalf
theorem rule_0841deab69d1_3 (total yes : Nat) :
    check_0841deab69d1_3 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0841deab69d1_3 6 3, check_0841deab69d1_3 6 4, check_0841deab69d1_3 5 3, check_0841deab69d1_3 5 6, check_0841deab69d1_3 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第二十一条　市、县（区）人民政府根据绿化工作需要，划定绿化封育区，设立封育标识，公布封育范围和封育期限，落实封育措施。
新造幼林地和其他应当封山育林的地方，由当地人民政府组织封山育林，连续封山育林时间不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_97f37fe3d4c7_21 := floorMet 5
theorem rule_97f37fe3d4c7_21 (actual : Nat) : check_97f37fe3d4c7_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_97f37fe3d4c7_21 4, check_97f37fe3d4c7_21 5, check_97f37fe3d4c7_21 6) = (false, true, true) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第四十三条　违反本条例规定，未经同意擅自占用城市绿地的，由城市绿化主管部门责令限期退还，恢复原状，可以并处所占绿地价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_97f37fe3d4c7_43 := scaledBand 3 5
theorem rule_97f37fe3d4c7_43 (base paid : Nat) :
    check_97f37fe3d4c7_43 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_97f37fe3d4c7_43 101 302, check_97f37fe3d4c7_43 101 303, check_97f37fe3d4c7_43 101 505, check_97f37fe3d4c7_43 101 506, check_97f37fe3d4c7_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第四十四条　违反本条例规定，擅自砍伐或者移植城市树木的，由城市绿化主管部门责令限期补植；擅自砍伐的，并处树木基准价值五倍以上十倍以下的罚款；擅自移植的，并处树木基准价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_97f37fe3d4c7_44 := scaledBand 5 10
theorem rule_97f37fe3d4c7_44 (base paid : Nat) :
    check_97f37fe3d4c7_44 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_97f37fe3d4c7_44 101 504, check_97f37fe3d4c7_44 101 505, check_97f37fe3d4c7_44 101 1010, check_97f37fe3d4c7_44 101 1011, check_97f37fe3d4c7_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第四十五条　违反本条例规定，擅自移植古树名木的，由绿化相关主管部门责令限期改正；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_97f37fe3d4c7_45 := scaledBand 3 5
theorem rule_97f37fe3d4c7_45 (base paid : Nat) :
    check_97f37fe3d4c7_45 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_97f37fe3d4c7_45 101 302, check_97f37fe3d4c7_45 101 303, check_97f37fe3d4c7_45 101 505, check_97f37fe3d4c7_45 101 506, check_97f37fe3d4c7_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第十三条　在城市建成区内进行临时建设的，应当经市、县（区、市）人民政府自然资源主管部门批准，临时建设影响详细规划的实施以及交通、市容、安全等的，不得批准。
临时用地由市、县（区、市）人民政府自然资源主管部门批准，期限一般不超过二年；建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的从其规定。
临时建设应当在批准的使用期限内自行拆除。
数量上限 · 「不超过二年」
-/
def check_45e070625b82_13 := ceilingMet 2
theorem rule_45e070625b82_13 (actual : Nat) : check_45e070625b82_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_45e070625b82_13 1, check_45e070625b82_13 2, check_45e070625b82_13 3) = (true, true, false) := by decide

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文
第十三条　违反本条例第十条第一项、第三项、第四项、第五项、第七项规定的，依照《中华人民共和国森林法》和《中华人民共和国森林法实施条例》有关规定处罚；违反第六项规定的，依照《森林防火条例》有关规定处罚。
违反本条例第十条第二项规定的，由林业草原主管部门责令限期改正、恢复原状，可以并处古树价值三倍以上五倍以下的罚款；造成损失的，应当负赔偿责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_3a5d26d120e7_13 := scaledBand 3 5
theorem rule_3a5d26d120e7_13 (base paid : Nat) :
    check_3a5d26d120e7_13 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_3a5d26d120e7_13 101 302, check_3a5d26d120e7_13 101 303, check_3a5d26d120e7_13 101 505, check_3a5d26d120e7_13 101 506, check_3a5d26d120e7_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第三十七条　违反本条例第十六条规定，农牧民擅自销售自用采挖的砂石料，责令停止销售行为，没收违法所得，可以并处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_ad216f7c397d_37 := ceilingMet 100000
theorem rule_ad216f7c397d_37 (actual : Nat) : check_ad216f7c397d_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_ad216f7c397d_37 99999, check_ad216f7c397d_37 100000, check_ad216f7c397d_37 100001) = (true, true, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第三十八条　违反本条例规定，擅自买卖、出租砂石料采矿权的，没收违法所得，对卖方、出租方、出让方处以违法所得一倍以下的罚款。
违反本条例规定，擅自抵押砂石料采矿权的，责令改正，没收违法所得，并处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_ad216f7c397d_38 := ceilingMet 500000
theorem rule_ad216f7c397d_38 (actual : Nat) : check_ad216f7c397d_38 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ad216f7c397d_38 499999, check_ad216f7c397d_38 500000, check_ad216f7c397d_38 500001) = (true, true, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第三十九条　违反本条例第二十八条规定，未按照批准的砂石料矿山地质环境保护与土地复垦方案治理的，或者在砂石料矿山被批准关闭、闭坑前未完成治理恢复的，由县级以上自然资源主管部门责令限期改正，并列入砂石料采矿权人异常名录或者严重违法名单；逾期拒不改正或者整改不到位的，处以三万元以下的罚款，并不受理其新的砂石料采矿许可证或者砂石料采矿许可证的延续、变更、注销申请。
罚款上限 · 「三万元以下的罚款」
-/
def check_ad216f7c397d_39 := ceilingMet 3000000
theorem rule_ad216f7c397d_39 (actual : Nat) : check_ad216f7c397d_39 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_ad216f7c397d_39 2999999, check_ad216f7c397d_39 3000000, check_ad216f7c397d_39 3000001) = (true, true, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第四十条　违反本条例第三十四条规定，扰乱、阻碍矿山地质环境保护与治理恢复工作，侵占、损坏、损毁砂石料矿山地质环境监测设施或者砂石料矿山地质环境保护与治理恢复设施的，由县级以上自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处以三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_ad216f7c397d_40 := ceilingMet 3000000
theorem rule_ad216f7c397d_40 (actual : Nat) : check_ad216f7c397d_40 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_ad216f7c397d_40 2999999, check_ad216f7c397d_40 3000000, check_ad216f7c397d_40 3000001) = (true, true, false) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第二十六条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c9885e79679d_26 := moreThanHalf
theorem rule_c9885e79679d_26 (total yes : Nat) :
    check_c9885e79679d_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c9885e79679d_26 6 3, check_c9885e79679d_26 6 4, check_c9885e79679d_26 5 3, check_c9885e79679d_26 5 6, check_c9885e79679d_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第三十二条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告或者常务委员会工作机构的审查报告，对法规草案进行审议。新制定的法规案，常务委员会会议在分组审议的基础上就其必要性和可行性进行表决，获常务委员会全体组成人员过半数通过的，该法规案继续审议；未获半数通过的，交提案人修改后再提请常务委员会进行审议或者依法终止审议。
常务委员会第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况的汇报，由常务委员会分组会议进一步审议。
常务委员会第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，常务委员会分组会议对法规草案修改稿进行审议。
常务委员会审议地方性法规案时，根据需要，可以决定对地方性法规草案中的主要问题召开联组会议或者全体会议进行讨论。
过半数 · 「过半数」
-/
def check_c9885e79679d_32 := moreThanHalf
theorem rule_c9885e79679d_32 (total yes : Nat) :
    check_c9885e79679d_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c9885e79679d_32 6 3, check_c9885e79679d_32 6 4, check_c9885e79679d_32 5 3, check_c9885e79679d_32 5 6, check_c9885e79679d_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿和修改情况的报告，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c9885e79679d_44 := moreThanHalf
theorem rule_c9885e79679d_44 (total yes : Nat) :
    check_c9885e79679d_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c9885e79679d_44 6 3, check_c9885e79679d_44 6 4, check_c9885e79679d_44 5 3, check_c9885e79679d_44 5 6, check_c9885e79679d_44 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
