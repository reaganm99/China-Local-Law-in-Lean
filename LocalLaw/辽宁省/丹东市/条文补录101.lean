import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第三十四条　地方性法规草案经各代表团审议后，由法制委员会根据各代表团和有关的专门委员会的审议意见进行修改，提出地方性法规草案表决稿。
地方性法规草案表决稿经主席团审议通过后，提请市人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ceb1fe453721_34 := moreThanHalf
theorem rule_ceb1fe453721_34 (total yes : Nat) :
    check_ceb1fe453721_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ceb1fe453721_34 6 3, check_ceb1fe453721_34 6 4, check_ceb1fe453721_34 5 3, check_ceb1fe453721_34 5 6, check_ceb1fe453721_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第五十一条　列入常务委员会会议议程的地方性法规案，应当将地方性法规草案及其说明等通过新闻媒体、网络等媒介向社会公布，征求意见，但是经主任会议决定不予公布的除外。向社会公布征求意见的时间不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_ceb1fe453721_51 := floorMet 15
theorem rule_ceb1fe453721_51 (actual : Nat) : check_ceb1fe453721_51 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_ceb1fe453721_51 14, check_ceb1fe453721_51 15, check_ceb1fe453721_51 16) = (false, true, true) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第五十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_ceb1fe453721_55 := moreThanHalf
theorem rule_ceb1fe453721_55 (total yes : Nat) :
    check_ceb1fe453721_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ceb1fe453721_55 6 3, check_ceb1fe453721_55 6 4, check_ceb1fe453721_55 5 3, check_ceb1fe453721_55 5 6, check_ceb1fe453721_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第六十四条　地方性法规解释草案表决稿由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_ceb1fe453721_64 := moreThanHalf
theorem rule_ceb1fe453721_64 (total yes : Nat) :
    check_ceb1fe453721_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ceb1fe453721_64 6 3, check_ceb1fe453721_64 6 4, check_ceb1fe453721_64 5 3, check_ceb1fe453721_64 5 6, check_ceb1fe453721_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_62d3c5eccecc_8 := fractionMin 2 3
theorem rule_62d3c5eccecc_8 (total part : Nat) :
    check_62d3c5eccecc_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_62d3c5eccecc_8 3 1, check_62d3c5eccecc_8 3 2, check_62d3c5eccecc_8 3 3, check_62d3c5eccecc_8 0 0, check_62d3c5eccecc_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文
第十三条　主席团主持市人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_62d3c5eccecc_13 := moreThanHalf
theorem rule_62d3c5eccecc_13 (total yes : Nat) :
    check_62d3c5eccecc_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_62d3c5eccecc_13 6 3, check_62d3c5eccecc_13 6 4, check_62d3c5eccecc_13 5 3, check_62d3c5eccecc_13 5 6, check_62d3c5eccecc_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文
第四十五条　市人民代表大会选举，如果所提本市出席省人民代表大会代表候选人的人数超过《选举法》规定的最高差额比例，所提本级国家机关领导人员候选人的人数超过大会选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据预选时得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
市人民代表大会换届选举本级国家机关领导人员和省人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_62d3c5eccecc_45 := floorMet 2
theorem rule_62d3c5eccecc_45 (actual : Nat) : check_62d3c5eccecc_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_62d3c5eccecc_45 1, check_62d3c5eccecc_45 2, check_62d3c5eccecc_45 3) = (false, true, true) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文
第六十四条　大会全体会议表决议案，以全体代表的过半数通过。表决结果由会议主持人当场宣布。会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_62d3c5eccecc_64 := moreThanHalf
theorem rule_62d3c5eccecc_64 (total yes : Nat) :
    check_62d3c5eccecc_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_62d3c5eccecc_64 6 3, check_62d3c5eccecc_64 6 4, check_62d3c5eccecc_64 5 3, check_62d3c5eccecc_64 5 6, check_62d3c5eccecc_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文
第六十九条　违反本条例规定，养老机构及其工作人员侵害老年人人身和财产权益，或者未按照约定提供服务的，依法承担民事责任；由民政部门责令改正，给予警告；情节严重的，对养老机构处三万元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_76b65bc62918_69 := ceilingMet 3000000
theorem rule_76b65bc62918_69 (actual : Nat) : check_76b65bc62918_69 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_76b65bc62918_69 2999999, check_76b65bc62918_69 3000000, check_76b65bc62918_69 3000001) = (true, true, false) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第二十六条　农村垃圾清扫、投放责任人未按规定清扫、投放责任区内垃圾的，由县（市）区城乡建设行政主管部门责令限期改正；逾期未改正的，对单位处三百元以下罚款，对个人处一百元以下罚款。
罚款上限 · 「三百元以下罚款」
-/
def check_78f27b9850b9_26 := ceilingMet 30000
theorem rule_78f27b9850b9_26 (actual : Nat) : check_78f27b9850b9_26 actual = true ↔ actual - 30000 = 0 :=
  ceiling_excess 30000 actual
example : (check_78f27b9850b9_26 29999, check_78f27b9850b9_26 30000, check_78f27b9850b9_26 30001) = (true, true, false) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文
第二十三条　以划拨方式取得国有土地使用权的建设项目，在办理划拨土地批准手续前，建设单位应当向市、县（市）城乡规划主管部门申请核发建设用地规划许可证。
以出让方式取得国有土地使用权的建设项目，建设单位在取得建设项目的批准、核准、备案文件和签订国有土地使用权出让合同后，向市、县（市）城乡规划主管部门领取建设用地规划许可证。
建设单位或者个人取得建设用地规划许可证后，应当在一年内向县级以上地方人民政府土地管理部门申请用地，需要延期的，应当在建设用地规划许可证有效期满前三十日内向原核发部门申请办理延期手续，经批准可以延期一次，延长期限不得超过一年。有效期满未获得用地的或者申请延期未批准的，建设用地规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_afed4ad3c930_23 := ceilingMet 1
theorem rule_afed4ad3c930_23 (actual : Nat) : check_afed4ad3c930_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_afed4ad3c930_23 0, check_afed4ad3c930_23 1, check_afed4ad3c930_23 2) = (true, true, false) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第二十六条　在供热期内，供热单位应当按照供热运行标准确定的供热温度、压力、流量等运行参数，保证安全、稳定、连续、达标供热，实行二十四小时不间断服务，加强巡视检查，及时处理发现的问题。采用锅炉间歇式供热的，每天锅炉供热运行时间不得少于十六小时。
因供热设施故障造成暂停供热的，供热单位应当立即组织抢修。供热设施发生故障不能正常供热，需要停热八小时以上的，热源单位和供热单位应当及时通知用户，并立即组织抢修，及时恢复供热，同时向供热行政主管部门报告。连续停热超过二十四小时的，供热单位应当自停热之时起至温度达标之日止，按照已交热费日平均数的两倍向用户退费。
向供热单位供应水、电、燃气、燃油、煤炭或者热能的单位，应当依法保障供应，不得擅自中断。
数量下限 · 「不得少于十六小时」
-/
def check_428261599381_26 := floorMet 16
theorem rule_428261599381_26 (actual : Nat) : check_428261599381_26 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_428261599381_26 15, check_428261599381_26 16, check_428261599381_26 17) = (false, true, true) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第三十五条　用户应当在供热期开始前向供热单位一次性全额交纳当年供热期的热费，双方另有约定的，从其约定。未与供热单位签订供用热合同，但已形成事实供用热关系的，应当按照规定交纳热费。未按规定办理停热手续，供热期开始后也未交纳热费被采取停热措施的，期间已供热天数的热费由用户承担，但最高收取天数不得超过十五天。
数量上限 · 「不得超过十五天」
-/
def check_428261599381_35 := ceilingMet 15
theorem rule_428261599381_35 (actual : Nat) : check_428261599381_35 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_428261599381_35 14, check_428261599381_35 15, check_428261599381_35 16) = (true, true, false) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第三十八条　河道采砂权的出让应当通过招标、拍卖、挂牌等交易方式进行。招标、拍卖、挂牌出让工作由市水行政主管部门统一组织实施。
河道采砂权出让期限不得超过三年。取得河道采砂权的单位或者个人应当缴纳采砂权出让价款和采砂恢复保证金。
数量上限 · 「不得超过三年」
-/
def check_094012389146_38 := ceilingMet 3
theorem rule_094012389146_38 (actual : Nat) : check_094012389146_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_094012389146_38 2, check_094012389146_38 3, check_094012389146_38 4) = (true, true, false) := by decide

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文
第十一条　县（市）区文化和旅游主管部门与相关部门共同组成的调查部门，根据调查结果形成红色资源建议名单，经县（市）区人民政府审核通过后报市文化和旅游主管部门。
市文化和旅游主管部门会同退役军人事务、住房和城乡建设、档案、民政、党史等部门组织专家委员会根据认定标准和办法进行评审，拟定建议名单并向社会公示，征求公众意见，公示时间不少于二十个工作日。
市文化和旅游主管部门根据专家评审意见和公示结果，提出红色资源建议名录，由市人民政府核定后向社会公布。相关主管部门应当建立红色资源名录档案。
数量下限 · 「不少于二十个工作日」
-/
def check_c4f8dae6f95c_11 := floorMet 20
theorem rule_c4f8dae6f95c_11 (actual : Nat) : check_c4f8dae6f95c_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c4f8dae6f95c_11 19, check_c4f8dae6f95c_11 20, check_c4f8dae6f95c_11 21) = (false, true, true) := by decide

end LocalLaw.Supplement
