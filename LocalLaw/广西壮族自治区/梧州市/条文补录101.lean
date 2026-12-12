import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第十三条　编制城市绿地系统规划，城市建成区绿地率不低于百分之四十，绿化覆盖率不低于百分之四十三，人均公园绿地面积不低于十五平方米，树冠覆盖率不低于百分之二十五。
比例下限 · 「不低于百分之四十三」
-/
def check_2f3a3e84ee96_13 := fractionMin 43 100
theorem rule_2f3a3e84ee96_13 (total part : Nat) :
    check_2f3a3e84ee96_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 43 * total - 100 * part = 0 :=
  fraction_min_gap 43 100 total part
example : (check_2f3a3e84ee96_13 100 42, check_2f3a3e84ee96_13 100 43, check_2f3a3e84ee96_13 100 44, check_2f3a3e84ee96_13 0 0, check_2f3a3e84ee96_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第十四条　市自然资源主管部门应当将绿地率纳入工程建设项目用地规划条件。工程建设项目用地应当按照下列绿地率标准安排附属绿化用地：
（一）新建住宅小区绿地率不低于百分之三十一，拆旧建新住宅项目绿地率不低于百分之二十五，但原来绿地率高于百分之二十五的，按原标准执行；城镇老旧小区改造、历史文化街区和历史建筑保护范围内的改造，不得减少原有绿地面积，可以采取见缝插绿等形式增加绿地；
（二）新建公共管理与公共服务项目用地绿地率不低于百分之三十五，改建、扩建公共管理与公共服务项目用地绿地率不低于百分之三十；
（三）商业服务业设施用地绿地率不低于百分之三十；
（四）公用设施用地绿地率不低于百分之三十；
（五）道路与交通设施用地绿地率不低于百分之二十，城市快速路宜根据道路特征确定道路绿化覆盖率；
（六）其他类工程建设项目绿地率由市人民政府按照不低于国家、自治区有关规范标准确定具体比例。
市人民政府可以根据社会经济发展和城市建设需要对前款规定的绿地率标准进行调整，但调整后的绿地率标准不得低于前款规定。调整后的绿地率标准应当报市人民代表大会常务委员会备案。
比例下限 · 「不低于百分之三十一」
-/
def check_2f3a3e84ee96_14 := fractionMin 31 100
theorem rule_2f3a3e84ee96_14 (total part : Nat) :
    check_2f3a3e84ee96_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 31 * total - 100 * part = 0 :=
  fraction_min_gap 31 100 total part
example : (check_2f3a3e84ee96_14 100 30, check_2f3a3e84ee96_14 100 31, check_2f3a3e84ee96_14 100 32, check_2f3a3e84ee96_14 0 0, check_2f3a3e84ee96_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第十八条　已建成的行道树和公共绿地的主要树种、绿化景观不得随意变更。因公共利益、公共安全等原因确需变更的，城市绿化行政主管部门应当组织专家对变更的必要性和合理性进行论证，并将变更方案和专家论证意见向社会公示，听取公众的意见，公示时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_2f3a3e84ee96_18 := floorMet 15
theorem rule_2f3a3e84ee96_18 (actual : Nat) : check_2f3a3e84ee96_18 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_2f3a3e84ee96_18 14, check_2f3a3e84ee96_18 15, check_2f3a3e84ee96_18 16) = (false, true, true) := by decide

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文
第二十条　停车场经营者需要中止或者终止经营的，应当提前三十日向社会公告。
提前量 · 「提前三十日」
-/
def check_7425016024ba_20 := leadDifference 30
theorem rule_7425016024ba_20 (actual : Nat) : check_7425016024ba_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_7425016024ba_20 29, check_7425016024ba_20 30, check_7425016024ba_20 31) = (-1, 0, 1) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第十四条　农贸市场开办者因市场升级改造、设施维修等情形需要整体暂停经营农贸市场的，应当提前三十日向社会公示，发生不可抗力突发事件除外。
农贸市场开办者需要终止经营农贸市场的，应当提前三个月书面告知市场监督管理部门和场内经营者。
提前量 · 「提前三十日」
-/
def check_9ea75464c5aa_14 := leadDifference 30
theorem rule_9ea75464c5aa_14 (actual : Nat) : check_9ea75464c5aa_14 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_9ea75464c5aa_14 29, check_9ea75464c5aa_14 30, check_9ea75464c5aa_14 31) = (-1, 0, 1) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第十九条　农贸市场开办者应当在市场内划出不少于百分之五的区域作为自产农产品销售区，对在该区域出售自产农产品的农民，免收市场摊位租赁费。
比例下限 · 「不少于百分之五」
-/
def check_9ea75464c5aa_19 := fractionMin 5 100
theorem rule_9ea75464c5aa_19 (total part : Nat) :
    check_9ea75464c5aa_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_9ea75464c5aa_19 100 4, check_9ea75464c5aa_19 100 5, check_9ea75464c5aa_19 100 6, check_9ea75464c5aa_19 0 0, check_9ea75464c5aa_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第三十四条　从事餐饮服务的单位和个人应当将餐厨垃圾单独收集、处置，不得与其他垃圾混倒；应当建立餐厨垃圾收集处理情况台账，并保存至少二年。
数量下限 · 「至少二年」
-/
def check_51a243f639ad_34 := floorMet 2
theorem rule_51a243f639ad_34 (actual : Nat) : check_51a243f639ad_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_51a243f639ad_34 1, check_51a243f639ad_34 2, check_51a243f639ad_34 3) = (false, true, true) := by decide

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文
第二十三条　违反本条例第二十一条规定，宝石加工单位和个人用电危害供电、用电安全或者扰乱供电、用电秩序的，由电力管理部门责令改正，给予警告；情节严重或者拒绝改正的，可以中止供电，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_eced47e0f1b6_23 := ceilingMet 5000000
theorem rule_eced47e0f1b6_23 (actual : Nat) : check_eced47e0f1b6_23 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_eced47e0f1b6_23 4999999, check_eced47e0f1b6_23 5000000, check_eced47e0f1b6_23 5000001) = (true, true, false) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_611093d40eb6_29 := moreThanHalf
theorem rule_611093d40eb6_29 (total yes : Nat) :
    check_611093d40eb6_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_611093d40eb6_29 6 3, check_611093d40eb6_29 6 4, check_611093d40eb6_29 5 3, check_611093d40eb6_29 5 6, check_611093d40eb6_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文
第四十六条　法规草案修改稿经常务委员会审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请交付常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_611093d40eb6_46 := moreThanHalf
theorem rule_611093d40eb6_46 (total yes : Nat) :
    check_611093d40eb6_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_611093d40eb6_46 6 3, check_611093d40eb6_46 6 4, check_611093d40eb6_46 5 3, check_611093d40eb6_46 5 6, check_611093d40eb6_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第三十一条　违反本条例第二十条第二项规定，刻划、涂污、损坏、擅自移动红色文化遗存保护标志或者纪念标志的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门责令改正、赔偿损失，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_63389f3fca5b_31 := ceilingMet 20000
theorem rule_63389f3fca5b_31 (actual : Nat) : check_63389f3fca5b_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_63389f3fca5b_31 19999, check_63389f3fca5b_31 20000, check_63389f3fca5b_31 20001) = (true, true, false) := by decide

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文
第十四条　违反本规定第八条第二款规定，未取得许可从事餐厨垃圾经营性收集、运输、处置活动的，由市容和环境卫生行政主管部门责令停止违法行为，并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_5656dd855527_14 := ceilingMet 3000000
theorem rule_5656dd855527_14 (actual : Nat) : check_5656dd855527_14 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_5656dd855527_14 2999999, check_5656dd855527_14 3000000, check_5656dd855527_14 3000001) = (true, true, false) := by decide

end LocalLaw.Supplement
