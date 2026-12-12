import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第十九条　发现农村公路坍塌、坑槽、隆起等损毁并影响通行安全时，农村公路管理机构应当立即设置警示标志，采取措施，排除险情，及时抢通和修复。
严重损坏或者中断难以修复的，应当设置限行、禁行或者绕行标志，并及时告知绕行路线。
农村公路因养护作业需要中断交通的，除紧急情况外，应当提前5日向社会公告。
提前量 · 「提前5日」
-/
def check_561d2a8daa56_19 := leadDifference 5
theorem rule_561d2a8daa56_19 (actual : Nat) : check_561d2a8daa56_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_561d2a8daa56_19 4, check_561d2a8daa56_19 5, check_561d2a8daa56_19 6) = (-1, 0, 1) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第二十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团会议汇报法规草案修改意见的报告，提出法规草案表决稿。由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f014f29b09b3_23 := moreThanHalf
theorem rule_f014f29b09b3_23 (total yes : Nat) :
    check_f014f29b09b3_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f014f29b09b3_23 6 3, check_f014f29b09b3_23 6 4, check_f014f29b09b3_23 5 3, check_f014f29b09b3_23 5 6, check_f014f29b09b3_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第三十五条　列入常务委员会会议议程的法规案，一般应当经二次常务委员会会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人关于法规草案的起草说明、有关专门委员会的审议意见报告，由会议进行审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案的审议结果报告，由会议进行审议。法制委员会应当根据会议审议的意见，对法规草案进行修改，提出法规草案表决稿，经主任会议决定，提请常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f014f29b09b3_35 := moreThanHalf
theorem rule_f014f29b09b3_35 (total yes : Nat) :
    check_f014f29b09b3_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f014f29b09b3_35 6 3, check_f014f29b09b3_35 6 4, check_f014f29b09b3_35 5 3, check_f014f29b09b3_35 5 6, check_f014f29b09b3_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第四十条　法规修正草案、审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规修正草案表决稿或者修改法规的决定草案表决稿。经主任会议决定，提请常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f014f29b09b3_40 := moreThanHalf
theorem rule_f014f29b09b3_40 (total yes : Nat) :
    check_f014f29b09b3_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f014f29b09b3_40 6 3, check_f014f29b09b3_40 6 4, check_f014f29b09b3_40 5 3, check_f014f29b09b3_40 5 6, check_f014f29b09b3_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第四十六条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。经主任会议决定，由常务委员会全体组成人员的过半数通过。
常务委员会全体会议表决通过的法规解释应当报省人民代表大会常务委员会批准，并由常务委员会发布公告予以公布。
常务委员会的法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_f014f29b09b3_46 := moreThanHalf
theorem rule_f014f29b09b3_46 (total yes : Nat) :
    check_f014f29b09b3_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f014f29b09b3_46 6 3, check_f014f29b09b3_46 6 4, check_f014f29b09b3_46 5 3, check_f014f29b09b3_46 5 6, check_f014f29b09b3_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第九条　县级以上人民政府应当组织相关部门编制城镇绿地系统规划和绿化专项规划，经依法批准后实施；县区编制的规划应当报市人民政府绿化主管部门备案。
编制绿地系统规划、绿化专项规划以及绿地修复和山体修补专项计划，应当采取座谈、论证、听证等多种形式，广泛征求意见建议，并依法将绿化规划草案予以公示，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_f5f96acfdd47_9 := floorMet 30
theorem rule_f5f96acfdd47_9 (actual : Nat) : check_f5f96acfdd47_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f5f96acfdd47_9 29, check_f5f96acfdd47_9 30, check_f5f96acfdd47_9 31) = (false, true, true) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第二十四条　临时占用城镇绿地，应当经绿化主管部门同意，并依法办理审批手续；占用期满后，应当及时恢复原状，并按照有关规定给予绿地所有者相应补偿。
临时占用城镇绿地期限一般不得超过一年，因特殊原因确需延长的，应当提前一个月办理延期手续，延长期限不得超过一年。
占用单位应当在被占城镇绿地显著位置公示占用事由、期限和批准单位、时间及恢复时限等相关信息。
因抢险救灾确需临时占用城镇绿地的，抢险救灾实施单位可以先行占用，抢险救灾后应当恢复原状。
提前量 · 「提前一个月」
-/
def check_f5f96acfdd47_24 := leadDifference 1
theorem rule_f5f96acfdd47_24 (actual : Nat) : check_f5f96acfdd47_24 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_f5f96acfdd47_24 0, check_f5f96acfdd47_24 1, check_f5f96acfdd47_24 2) = (-1, 0, 1) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第十二条　旅游景区应当规范门票价格管理，维护旅游者合法权益，并遵守下列规定：
（一）在票务中心醒目位置、在线票务平台显著位置公示门票价格、另行收费项目价格、门票减免优惠政策及团体票价，确保信息真实、准确、完整；
（二）不得超过核定的最大承载量售出门票，提前通过线上线下公开发布流量管控和门票限销措施，做好游客疏导、分流；
（三）提高门票价格应当提前六个月公布，并在报刊、电视、网站等公共媒体公示，不得擅自涨价、变相涨价；
（四）合并出售不同旅游景区或者同一旅游景区内不同游览场所门票的，合并价格不得高于各单项票价之和，且旅游者有权选择按照公示门票价格购买单项票；
（五）不得捆绑销售门票，不得强制销售联票、套票；
（六）法律、法规明确的其他规定。
提前量 · 「提前六个月」
-/
def check_8aa33b648334_12 := leadDifference 6
theorem rule_8aa33b648334_12 (actual : Nat) : check_8aa33b648334_12 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_8aa33b648334_12 5, check_8aa33b648334_12 6, check_8aa33b648334_12 7) = (-1, 0, 1) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第十四条　旅游客运经营者应当为乘客提供安全、便捷、舒适的运输服务；在旅游客运车辆显著位置明示旅游客运专用标识，配备卫星定位装置并保障其正常运行；不得擅自变更运输路线，不得超载、中途甩客。
旅游客运、游览船舶和游览排筏按照规定线路运行，经营者及其驾驶人员不得以任何名义向旅游者收取公示票价之外的费用，不得欺骗、胁迫旅游者消费。
旅游客运车辆、船舶应当配备内部图像采集设施设备，保障其正常使用，设置显著提示标识，视频图像信息保存时限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_8aa33b648334_14 := floorMet 30
theorem rule_8aa33b648334_14 (actual : Nat) : check_8aa33b648334_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8aa33b648334_14 29, check_8aa33b648334_14 30, check_8aa33b648334_14 31) = (false, true, true) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第九条　村寨规划草案应当依法予以公示，征求公众意见，公示时间不少于30日。
数量下限 · 「不少于30日」
-/
def check_e20c5a812fd7_9 := floorMet 30
theorem rule_e20c5a812fd7_9 (actual : Nat) : check_e20c5a812fd7_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e20c5a812fd7_9 29, check_e20c5a812fd7_9 30, check_e20c5a812fd7_9 31) = (false, true, true) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第十九条　农村村民以户为单位申请宅基地的面积不得超过以下标准：
（一）城市建设规划区外的郊区、坝子地区不得超过130平方米；
（二）丘陵地区不得超过170平方米；
（三）山区不得超过200平方米。
每户农村村民新建或者改扩建住房的建筑面积不得超过240平方米，楼层不得超过三层，层高一楼不得超过4米，二、三楼层高不得超过3米。
美丽乡村示范点、风景区周边旅游村寨等区域内的农村村民住房建筑面积，按照省人民政府的规定，可以适度放宽，但不得超过320平方米。
数量上限 · 「不得超过4米」
-/
def check_e20c5a812fd7_19 := ceilingMet 4
theorem rule_e20c5a812fd7_19 (actual : Nat) : check_e20c5a812fd7_19 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_e20c5a812fd7_19 3, check_e20c5a812fd7_19 4, check_e20c5a812fd7_19 5) = (true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第二十二条　在村寨建设中，搭建临时建（构）筑物的，应当经村民委员会或者村集体经济组织同意，依法报请批准。
临时建（构）筑物使用期限不得超过2年。使用期满前30日内，建设单位或者个人应当自行拆除临时建（构）筑物，清理场地，恢复原貌。
数量上限 · 「不得超过2年」
-/
def check_e20c5a812fd7_22 := ceilingMet 2
theorem rule_e20c5a812fd7_22 (actual : Nat) : check_e20c5a812fd7_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e20c5a812fd7_22 1, check_e20c5a812fd7_22 2, check_e20c5a812fd7_22 3) = (true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第三十八条　违反本条例第二十一条第三款规定的，由乡级人民政府责令改正，并处以2000元以下罚款。
罚款上限 · 「2000元以下罚款」
-/
def check_e20c5a812fd7_38 := ceilingMet 200000
theorem rule_e20c5a812fd7_38 (actual : Nat) : check_e20c5a812fd7_38 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_e20c5a812fd7_38 199999, check_e20c5a812fd7_38 200000, check_e20c5a812fd7_38 200001) = (true, true, false) := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第十二条　在虹山湖公园内建设临时建筑物、构筑物的，应当经市人民政府城乡规划行政主管部门批准。
临时建筑物、构筑物使用期限不得超过二年，建筑物、构筑物建设单位或者个人应当自期限届满之日前自行拆除并恢复原状。
数量上限 · 「不得超过二年」
-/
def check_5948e66cd92b_12 := ceilingMet 2
theorem rule_5948e66cd92b_12 (actual : Nat) : check_5948e66cd92b_12 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_5948e66cd92b_12 1, check_5948e66cd92b_12 2, check_5948e66cd92b_12 3) = (true, true, false) := by decide

end LocalLaw.Supplement
