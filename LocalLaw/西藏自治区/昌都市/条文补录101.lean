import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b1817d99a17d_32 := moreThanHalf
theorem rule_b1817d99a17d_32 (total yes : Nat) :
    check_b1817d99a17d_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b1817d99a17d_32 6 3, check_b1817d99a17d_32 6 4, check_b1817d99a17d_32 5 3, check_b1817d99a17d_32 5 6, check_b1817d99a17d_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据审议意见进行修改，提出地方性法规草案表决稿，经主任会议同意后提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b1817d99a17d_44 := moreThanHalf
theorem rule_b1817d99a17d_44 (total yes : Nat) :
    check_b1817d99a17d_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b1817d99a17d_44 6 3, check_b1817d99a17d_44 6 4, check_b1817d99a17d_44 5 3, check_b1817d99a17d_44 5 6, check_b1817d99a17d_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文
第四十五条　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款未获常务委员会全体组成人员过半数通过的，经主任会议决定，该地方性法规草案表决稿暂不交付表决，交有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_b1817d99a17d_45 := moreThanHalf
theorem rule_b1817d99a17d_45 (total yes : Nat) :
    check_b1817d99a17d_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b1817d99a17d_45 6 3, check_b1817d99a17d_45 6 4, check_b1817d99a17d_45 5 3, check_b1817d99a17d_45 5 6, check_b1817d99a17d_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第九条　城市绿地分为公共绿地、单位附属绿地、生产绿地、居住区绿地、防护绿地、道路绿地和风景林地等。
在城市绿化规划建设中，各类绿地建设单项指标应达到下列标准：
（一）本市应当按照居住人口人均不少于九平方米的标准建设公共绿地；
（二）搬迁、改建、扩建、新建单位和小区绿地率不低于百分之三十；属于旧城改造的，绿地率不低于百分之二十五；
（三）对空气、土壤、水体有污染的单位绿地率不低于百分之三十，并按照有关规定营造卫生防护林带；
（四）新开发建设区、医疗卫生、科研机构、宾馆、饭店和体育场馆等大型公共建筑绿地率不低于百分之三十五；属于旧城改造的，绿地率不低于百分之三十；
（五）城市主干道绿化带面积占道路总用地比率不低于百分之二十，次干道绿化带面积所占比率不低于百分之十五；
（六）生产绿地面积占城市建成区总面积比率不低于百分之二，城市绿化苗木自给率不低于百分之五十；
（七）在公共绿地中，广场用地绿化面积所占比率不低于其陆地面积的百分之三十五，游乐公园、游园、专类公园绿化面积所占比率不低于其陆地面积的百分之六十五。
比例下限 · 「不低于百分之二十五」
-/
def check_31bf17b1427c_9 := fractionMin 25 100
theorem rule_31bf17b1427c_9 (total part : Nat) :
    check_31bf17b1427c_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_31bf17b1427c_9 100 24, check_31bf17b1427c_9 100 25, check_31bf17b1427c_9 100 26, check_31bf17b1427c_9 0 0, check_31bf17b1427c_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第二十八条　城乡规划编制单位有下列行为之一的，由县级以上人民政府城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款;情节严重的，责令其停业整顿，由原发证机关降低资质等级或者吊销资质证书;造成损失的，依法承担赔偿责任：
（一）超越资质等级许可的范围承揽城乡规划编制工作和以欺骗手段取得资质证书承揽城乡规划编制工作的;
（二）违反国家、自治区有关标准编制城乡规划的；
（三）转包城乡规划编制任务的。
未依法取得资质证书承揽城乡规划编制工作的，由县级以上人民政府城乡规划主管部门责令停止违法行为，依照前款规定处以罚款;造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_31bf17b1427c_28 := scaledBand 1 2
theorem rule_31bf17b1427c_28 (base paid : Nat) :
    check_31bf17b1427c_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_31bf17b1427c_28 101 100, check_31bf17b1427c_28 101 101, check_31bf17b1427c_28 101 202, check_31bf17b1427c_28 101 203, check_31bf17b1427c_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第十七条　河道采砂许可证的有效期限不得超过一年。
河道采砂许可证有效期届满或者累计采砂量达到许可证规定的采砂控制量的，河道采砂许可证自行失效，采砂业主应当立即终止采砂，按照规定对作业现场进行清理、修复。许可机关应当及时注销河道采砂许可证，并监督作业现场清理、修复等工作。
数量上限 · 「不得超过一年」
-/
def check_0bb8b763f17f_17 := ceilingMet 1
theorem rule_0bb8b763f17f_17 (actual : Nat) : check_0bb8b763f17f_17 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0bb8b763f17f_17 0, check_0bb8b763f17f_17 1, check_0bb8b763f17f_17 2) = (true, true, false) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第三十条　违反本条例规定，未依法取得许可从事采砂活动，或者在禁采区（含临时禁采区）、禁采期（含临时禁采期）从事采砂活动的，由市、县（区）人民政府水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处警告、违法开采的砂石货值金额二倍以上十倍以下罚款。
在金沙江河道管理范围内违法采砂的，依照《中华人民共和国长江保护法》的相关规定处罚。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_0bb8b763f17f_30 := scaledBand 2 10
theorem rule_0bb8b763f17f_30 (base paid : Nat) :
    check_0bb8b763f17f_30 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_0bb8b763f17f_30 101 201, check_0bb8b763f17f_30 101 202, check_0bb8b763f17f_30 101 1010, check_0bb8b763f17f_30 101 1011, check_0bb8b763f17f_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第三十一条　违反本条例规定，未按照河道采砂许可证中规定开采作业方式、开采期限、开采范围、开采总量等要求采砂的，由市、县（区）人民政府水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处警告、违法开采的砂石货值金额一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_0bb8b763f17f_31 := scaledBand 1 5
theorem rule_0bb8b763f17f_31 (base paid : Nat) :
    check_0bb8b763f17f_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0bb8b763f17f_31 101 100, check_0bb8b763f17f_31 101 101, check_0bb8b763f17f_31 101 505, check_0bb8b763f17f_31 101 506, check_0bb8b763f17f_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文
第十一条　红色资源按照下列程序进行认定：
（一）市、县（区）人民政府文化旅游（文物）主管部门根据红色资源调查情况，提出拟列入红色资源名录的建议名单；
（二）市、县（区）人民政府文化旅游（文物）主管部门对拟列入红色资源名录的建议名单组织红色资源保护传承专家委员会进行论证、评审，并向社会公示，征求公众意见，公示时间不得少于三十日；
（三）市、县（区）人民政府文化旅游（文物）主管部门根据红色资源保护传承专家委员会评审意见和公示结果，提出红色资源名录，由本级人民政府核定后公布。
红色资源调查认定具体办法由市人民政府制定。
数量下限 · 「不得少于三十日」
-/
def check_4524668c2df9_11 := floorMet 30
theorem rule_4524668c2df9_11 (actual : Nat) : check_4524668c2df9_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4524668c2df9_11 29, check_4524668c2df9_11 30, check_4524668c2df9_11 31) = (false, true, true) := by decide

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文
第三十四条　违反本条例规定，擅自拆除、移动、涂改、损毁红色资源保护标志的，由市、县（区）人民政府文化旅游（文物）主管部门责令改正，可以处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_4524668c2df9_34 := ceilingMet 200000
theorem rule_4524668c2df9_34 (actual : Nat) : check_4524668c2df9_34 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_4524668c2df9_34 199999, check_4524668c2df9_34 200000, check_4524668c2df9_34 200001) = (true, true, false) := by decide

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文
第十九条　违反本条例第八条规定，擅自移动、拆除和损毁芒康盐井古盐田保护标志、界碑界桩以及其他保护设施的，由公安机关责令改正，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_32a775fc5d39_19 := ceilingMet 20000
theorem rule_32a775fc5d39_19 (actual : Nat) : check_32a775fc5d39_19 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_32a775fc5d39_19 19999, check_32a775fc5d39_19 20000, check_32a775fc5d39_19 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
