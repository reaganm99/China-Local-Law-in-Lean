import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文
第三十一条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b6c931c2d55c_31 := moreThanHalf
theorem rule_b6c931c2d55c_31 (total yes : Nat) :
    check_b6c931c2d55c_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6c931c2d55c_31 6 3, check_b6c931c2d55c_31 6 4, check_b6c931c2d55c_31 5 3, check_b6c931c2d55c_31 5 6, check_b6c931c2d55c_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文
第四十条　地方性法规草案第一次审议后，市人民代表大会法制委员会、常务委员会法制工作委员会应当开展下列工作：
（一）将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外，向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报；
（二）根据市人民代表大会常务委员会组成人员、有关的专门委员会的审议意见和各方面提出的意见，会同市人民代表大会有关的专门委员会或者常务委员会工作机构、市人民政府法制机构、法规起草单位，对法规草案进行研究修改，形成法规草案征求意见稿；
（三）将法规草案征求意见稿送市人民代表大会有关的专门委员会或者常务委员会工作机构、市级有关部门、县区人民代表大会常务委员会、立法咨询专家、基层立法联系点、市人大代表和政协委员等各方面征求意见；
（四）采取座谈会、论证会、听证会等多种形式听取有关基层和相关利益群体代表、部门、人民团体、专家、市人大代表、基层立法联系点和社会有关方面的意见；
（五）综合分析各方面情况，集中研究修改；
（六）召开法制委员会会议进行统一审议，形成法规修改情况报告和草案二次审议稿；
（七）法律法规规定的其他工作。
数量下限 · 「不少于三十日」
-/
def check_b6c931c2d55c_40 := floorMet 30
theorem rule_b6c931c2d55c_40 (actual : Nat) : check_b6c931c2d55c_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b6c931c2d55c_40 29, check_b6c931c2d55c_40 30, check_b6c931c2d55c_40 31) = (false, true, true) := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第十七条　城市园林绿化工程的设计，应当委托具有相应资质的设计单位承担。
建设单位向自然资源主管部门报送建设工程设计方案时，应当包含建设项目附属绿化工程设计方案。
自然资源主管部门在开展建设工程设计方案技术审查时，应当提前三日将建设项目附属绿化工程设计方案同步推送住房城乡建设主管部门，并通知其参加联合审查。
建设项目附属绿化工程设计方案不符合规划条件的，自然资源主管部门不予核发建设工程规划许可证。
提前量 · 「提前三日」
-/
def check_861956b7227f_17 := leadDifference 3
theorem rule_861956b7227f_17 (actual : Nat) : check_861956b7227f_17 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_861956b7227f_17 2, check_861956b7227f_17 3, check_861956b7227f_17 4) = (-1, 0, 1) := by decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文
第四十条　违反本条例第三十三条第九项规定，由渔业主管部门按以下规定处罚：
（一）未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并处十万元以下的罚款；情节严重的，可以没收渔具和渔船；
（二）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞的，没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款上限 · 「十万元以下的罚款」
-/
def check_4ee2f5f66ba0_40 := ceilingMet 10000000
theorem rule_4ee2f5f66ba0_40 (actual : Nat) : check_4ee2f5f66ba0_40 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_4ee2f5f66ba0_40 9999999, check_4ee2f5f66ba0_40 10000000, check_4ee2f5f66ba0_40 10000001) = (true, true, false) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第十二条　县区人民政府组织对本行政区域内红色革命遗址遗迹进行论证、评审，并向市人民政府提出建议名录后向社会公示，公示期不少于三十日；公示期满后，列入县区名录的由县区人民政府批准公布并报市人民政府备案；列入市级名录的由县区人民政府报市人民政府审定并公布。
已公布为文物保护单位的红色革命遗址遗迹应当列入保护名录。
保护名录需要调整的按程序重新认定公布。
数量下限 · 「不少于三十日」
-/
def check_51abef99a56e_12 := floorMet 30
theorem rule_51abef99a56e_12 (actual : Nat) : check_51abef99a56e_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_51abef99a56e_12 29, check_51abef99a56e_12 30, check_51abef99a56e_12 31) = (false, true, true) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第三十五条　违反本条例第二十一条第一项、第三项规定，刻划、涂污红色革命遗址遗迹的，损坏红色革命遗址遗迹保护设施的，由市、县区人民政府文物主管部门责令改正，给予警告，并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_51abef99a56e_35 := ceilingMet 200000
theorem rule_51abef99a56e_35 (actual : Nat) : check_51abef99a56e_35 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_51abef99a56e_35 199999, check_51abef99a56e_35 200000, check_51abef99a56e_35 200001) = (true, true, false) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第三十六条　违反本条例第二十一条第四项规定，擅自移动、涂改或者损毁红色革命遗址遗迹标识的，由市、县区人民政府文物主管部门责令改正，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_51abef99a56e_36 := ceilingMet 20000
theorem rule_51abef99a56e_36 (actual : Nat) : check_51abef99a56e_36 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_51abef99a56e_36 19999, check_51abef99a56e_36 20000, check_51abef99a56e_36 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
