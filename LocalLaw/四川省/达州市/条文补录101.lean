import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文
第三十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3ff67212623f_33 := moreThanHalf
theorem rule_3ff67212623f_33 (total yes : Nat) :
    check_3ff67212623f_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3ff67212623f_33 6 3, check_3ff67212623f_33 6 4, check_3ff67212623f_33 5 3, check_3ff67212623f_33 5 6, check_3ff67212623f_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第十八条　传统村落保护与利用规划报送审批前，县级人民政府住房城乡建设主管部门应当将规划草案广泛征求专家和公众意见，并经村民会议或者村民代表会议讨论同意后予以公示，公示时间不得少于三十日。
规划报送审批文件中应当附具意见采纳情况说明。
数量下限 · 「不得少于三十日」
-/
def check_d2db3588535e_18 := floorMet 30
theorem rule_d2db3588535e_18 (actual : Nat) : check_d2db3588535e_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d2db3588535e_18 29, check_d2db3588535e_18 30, check_d2db3588535e_18 31) = (false, true, true) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第十六条　依法设立的农贸市场，不得擅自终止经营或者改变用途。确需终止经营的，农贸市场开办者应当提前三个月向县级人民政府商务部门提交书面报告，同时通知场内经营者，并向社会公布。县级人民政府商务部门应当将农贸市场终止经营的情况向同级人民政府市场监督管理部门通报。确需改变农贸市场用途的，应当由县级人民政府商务部门会同有关部门举行听证会，听取利害关系人的意见后，报本级人民政府批准。
鼓励国有企业或者农村集体经济组织等通过协议收购、产权置换或者租赁等方式，对申请终止经营的农贸市场接续经营。
提前量 · 「提前三个月」
-/
def check_f239a5ad7142_16 := leadDifference 3
theorem rule_f239a5ad7142_16 (actual : Nat) : check_f239a5ad7142_16 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_f239a5ad7142_16 2, check_f239a5ad7142_16 3, check_f239a5ad7142_16 4) = (-1, 0, 1) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第十七条　农贸市场因升级改造、设施维修等需要暂停经营的，市场开办者应当提前一个月向所在地乡镇人民政府和县级人民政府市场监督管理部门报告并向社会公示，在落实临时经营场地后方可实施。发生不可抗力事件除外。
提前量 · 「提前一个月」
-/
def check_f239a5ad7142_17 := leadDifference 1
theorem rule_f239a5ad7142_17 (actual : Nat) : check_f239a5ad7142_17 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_f239a5ad7142_17 0, check_f239a5ad7142_17 1, check_f239a5ad7142_17 2) = (-1, 0, 1) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第三十四条　违反本条例第二十四条规定，市场开办者向自产自销农民收取摊位费的，由市场监督管理部门责令限期改正，违法所得应当退还自产自销农民，无法退还的，依法没收；逾期不改正的，违法所得金额不足一百元的，处三百元罚款；违法所得超过一百元的，处违法所得金额三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_f239a5ad7142_34 := scaledBand 3 5
theorem rule_f239a5ad7142_34 (base paid : Nat) :
    check_f239a5ad7142_34 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_f239a5ad7142_34 101 302, check_f239a5ad7142_34 101 303, check_f239a5ad7142_34 101 505, check_f239a5ad7142_34 101 506, check_f239a5ad7142_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第三十一条　专用停车场、临时停车场向社会提供经营服务的，按照本条例有关公共停车场经营、管理的规定执行。
临时停车场经营期限一般不超过一年，到期确需继续经营的，停车场经营者应当在经营期限届满前二十个工作日内到原备案机关重新办理备案。
数量上限 · 「不超过一年」
-/
def check_845971afebf1_31 := ceilingMet 1
theorem rule_845971afebf1_31 (actual : Nat) : check_845971afebf1_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_845971afebf1_31 0, check_845971afebf1_31 1, check_845971afebf1_31 2) = (true, true, false) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第二十八条　因市政工程建设、重大公共活动、节假日等需要临时调整线路走向、站点、运营时间或者运力的，建设单位、活动举办单位应当提前十日通报市、县级人民政府公安、交通运输部门。市、县级人民政府公安、交通运输部门应当会同相关单位和运营企业，制定道路交通管制方案和城市公共汽车运力调配、线路临时调整方案，提前向社会公告并组织实施。
提前量 · 「提前十日」
-/
def check_a1349aab887a_28 := leadDifference 10
theorem rule_a1349aab887a_28 (actual : Nat) : check_a1349aab887a_28 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_a1349aab887a_28 9, check_a1349aab887a_28 10, check_a1349aab887a_28 11) = (-1, 0, 1) := by decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文
第十条　巴遗址遗迹保护规划，由所在地的县级人民政府组织文物、自然资源和规划、住房和城乡建设等主管部门编制。
编制巴遗址遗迹保护规划应当广泛征求有关专家和社会公众意见，征求社会公众意见时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_0938bb995836_10 := floorMet 30
theorem rule_0938bb995836_10 (actual : Nat) : check_0938bb995836_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0938bb995836_10 29, check_0938bb995836_10 30, check_0938bb995836_10 31) = (false, true, true) := by decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文
第二十四条　违反本条例第十四条第六项、第七项规定的，由市或者县级人民政府文物主管部门责令其恢复原状、赔偿损失；由市或者县级人民政府公安机关给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_0938bb995836_24 := ceilingMet 20000
theorem rule_0938bb995836_24 (actual : Nat) : check_0938bb995836_24 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_0938bb995836_24 19999, check_0938bb995836_24 20000, check_0938bb995836_24 20001) = (true, true, false) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第三十三条　物业服务区域内按照规划设置的车位（库），应当首先满足业主的需要，其归属由当事人通过出售、附赠或者出租等方式约定。
属于建设单位所有的车位（库）出租（售）的，应当提前十五日在物业服务区域显著位置和通过互联网方式公示拟出租（售）的车位（库）的数量、相关证明文件和租售价格以及承租（购买）人条件等信息。
建设单位、物业服务人不得擅自将已建成的车位（库）停止使用或者改作他用。
提前量 · 「提前十五日」
-/
def check_098003c0081d_33 := leadDifference 15
theorem rule_098003c0081d_33 (actual : Nat) : check_098003c0081d_33 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_098003c0081d_33 14, check_098003c0081d_33 15, check_098003c0081d_33 16) = (-1, 0, 1) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文
第三十三条　违反本条例规定，擅自设置、移动、拆除保护标识和界桩，或者在遗存景观、保护标识和界桩上实施涂污、刻划、张贴和攀登等损坏行为的，由市或者县级人民政府有关部门给予警告，责令其恢复原状，可以并处二百元以下罚款；情节严重的，由市或者县级人民政府公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_79bd50ab3973_33 := ceilingMet 20000
theorem rule_79bd50ab3973_33 (actual : Nat) : check_79bd50ab3973_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_79bd50ab3973_33 19999, check_79bd50ab3973_33 20000, check_79bd50ab3973_33 20001) = (true, true, false) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第十七条　周边保护区内新规划的建筑物距离常年水位线水平距离不得少于一百米。
数量下限 · 「不得少于一百米」
-/
def check_720f7a871de1_17 := floorMet 100
theorem rule_720f7a871de1_17 (actual : Nat) : check_720f7a871de1_17 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_720f7a871de1_17 99, check_720f7a871de1_17 100, check_720f7a871de1_17 101) = (false, true, true) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第二十四条　无法确定违法建设当事人的，查处机关应当在违法建设所在地显著位置张贴公告，并在政府门户网站、查处机关网站或者新闻媒体发布公告，督促违法建设当事人依法接受处理，公告期限不得少于三十日。公告期限届满仍无法确定违法建设当事人的，由查处机关依法予以处理。
附着于合法建筑上的违法建设，现有合法建筑的实际产权人为违法建设当事人。
数量下限 · 「不得少于三十日」
-/
def check_6ac9d1651f08_24 := floorMet 30
theorem rule_6ac9d1651f08_24 (actual : Nat) : check_6ac9d1651f08_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6ac9d1651f08_24 29, check_6ac9d1651f08_24 30, check_6ac9d1651f08_24 31) = (false, true, true) := by decide

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文
第二十六条　违反本条例第十四条第二款规定未取得采集证或者未按照采集证的规定采集野生药用植物的，由市、县（市、区）人民政府有关主管部门按照职责分工责令停止违法行为，没收违法采集的野生药用植物和违法所得，可以并处违法所得三倍以上十倍以下罚款；有采集证的，并可以吊销采集证。
倍数罚款 · 「三倍以上十倍以下罚款」
-/
def check_545de03d9714_26 := scaledBand 3 10
theorem rule_545de03d9714_26 (base paid : Nat) :
    check_545de03d9714_26 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 7 * base :=
  scaled_offset 3 10 base paid (by decide)
example : (check_545de03d9714_26 101 302, check_545de03d9714_26 101 303, check_545de03d9714_26 101 1010, check_545de03d9714_26 101 1011, check_545de03d9714_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文
第二十八条　违反本条例第十六条第三款规定出售、收购非法采集的野生药用植物的，由市、县（市、区）人民政府市场监督管理主管部门或者其他有关主管部门按照职责分工没收其出售、收购的违法采集的野生药用植物和违法所得，可以并处违法所得五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_545de03d9714_28 := scaledBand 5 10
theorem rule_545de03d9714_28 (base paid : Nat) :
    check_545de03d9714_28 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_545de03d9714_28 101 504, check_545de03d9714_28 101 505, check_545de03d9714_28 101 1010, check_545de03d9714_28 101 1011, check_545de03d9714_28 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
