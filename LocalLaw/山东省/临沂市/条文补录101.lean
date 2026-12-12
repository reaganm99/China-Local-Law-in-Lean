import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文
第二十三条　在供热期开始五日前，供热企业应当进行试供热，做好调试、排气、抢修等工作。
在供热期内，供热企业应当按照有关标准和规范的规定以及供用热合同的约定，按时、连续、保质供热，不得擅自中断或者停止供热。因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日通知用户并报告供热主管部门；因突发事故不能正常供热的，供热企业应当及时通知受影响区域的用户并报告供热主管部门。连续停止供热二十四小时以上的，供热企业应当按照停供的天数退还相应热费。
提前量 · 「提前二日」
-/
def check_48a761f06ac4_23 := leadDifference 2
theorem rule_48a761f06ac4_23 (actual : Nat) : check_48a761f06ac4_23 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_48a761f06ac4_23 1, check_48a761f06ac4_23 2, check_48a761f06ac4_23 3) = (-1, 0, 1) := by decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文
第七十条　违反本条例规定，养老机构利用其场地、建筑物、设施开展与养老服务无关的活动的，由民政部门责令改正，给予警告；情节严重的，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_dfa819ccc36d_70 := ceilingMet 3000000
theorem rule_dfa819ccc36d_70 (actual : Nat) : check_dfa819ccc36d_70 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_dfa819ccc36d_70 2999999, check_dfa819ccc36d_70 3000000, check_dfa819ccc36d_70 3000001) = (true, true, false) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文
第十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a839ff582847_19 := moreThanHalf
theorem rule_a839ff582847_19 (total yes : Nat) :
    check_a839ff582847_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a839ff582847_19 6 3, check_a839ff582847_19 6 4, check_a839ff582847_19 5 3, check_a839ff582847_19 5 6, check_a839ff582847_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文
第三十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_a839ff582847_32 := floorMet 30
theorem rule_a839ff582847_32 (actual : Nat) : check_a839ff582847_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a839ff582847_32 29, check_a839ff582847_32 30, check_a839ff582847_32 31) = (false, true, true) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文
第三十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_a839ff582847_36 := moreThanHalf
theorem rule_a839ff582847_36 (total yes : Nat) :
    check_a839ff582847_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a839ff582847_36 6 3, check_a839ff582847_36 6 4, check_a839ff582847_36 5 3, check_a839ff582847_36 5 6, check_a839ff582847_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文
第四十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本条例第四章的有关规定。
过半数 · 「过半数」
-/
def check_a839ff582847_48 := moreThanHalf
theorem rule_a839ff582847_48 (total yes : Nat) :
    check_a839ff582847_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a839ff582847_48 6 3, check_a839ff582847_48 6 4, check_a839ff582847_48 5 3, check_a839ff582847_48 5 6, check_a839ff582847_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文
第八条　经营者出现重大经营风险，有可能影响经营者按照合同约定或者交易习惯正常提供商品或者服务的，应当停止发行预付卡。
经营者因停业、歇业或者经营场所迁移等原因影响预付卡兑付的，应当提前三十日发布告示，并以电话、短信、即时通讯工具、电子邮件等形式通知消费者。消费者依照国家有关规定或者合同约定，有权要求经营者继续履行提供商品或者服务的义务，或者要求退还未消费的预付款余额。
提前量 · 「提前三十日」
-/
def check_dc396c7c52fb_8 := leadDifference 30
theorem rule_dc396c7c52fb_8 (actual : Nat) : check_dc396c7c52fb_8 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_dc396c7c52fb_8 29, check_dc396c7c52fb_8 30, check_dc396c7c52fb_8 31) = (-1, 0, 1) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文
第二十九条　根据国家规定应当取得建设项目选址意见书的建设项目，建设单位在报送有关主管部门审批或者核准前，应当向城乡规划主管部门申请核发建设项目选址意见书。
建设项目选址意见书的有效期为一年。有效期内未取得建设项目批准或者核准文件的，申请人可以在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，延期期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_d85671a16a8c_29 := ceilingMet 1
theorem rule_d85671a16a8c_29 (actual : Nat) : check_d85671a16a8c_29 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d85671a16a8c_29 0, check_d85671a16a8c_29 1, check_d85671a16a8c_29 2) = (true, true, false) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文
第三十一条　使用国有建设用地进行建设活动的建设单位或者个人，应当取得市、县城乡规划主管部门核发的建设用地规划许可证。
建设用地规划许可证的有效期为一年。有效期内未取得土地使用权权属证明文件的，申请人可以在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，延期期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_d85671a16a8c_31 := ceilingMet 1
theorem rule_d85671a16a8c_31 (actual : Nat) : check_d85671a16a8c_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d85671a16a8c_31 0, check_d85671a16a8c_31 1, check_d85671a16a8c_31 2) = (true, true, false) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文
第四十条　在乡、村庄规划区内，建设单位或者个人使用农村集体土地进行农村村民住宅、乡镇企业、乡村公共设施和公益事业建设的，应当依照《山东省城乡规划条例》等有关规定办理乡村建设规划许可证。
乡村建设规划许可证的有效期为一年。确需延期的，申请人应当在期限届满三十日前向原核发机关提出延期申请，经批准可以延期二次，每次延期期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_d85671a16a8c_40 := ceilingMet 1
theorem rule_d85671a16a8c_40 (actual : Nat) : check_d85671a16a8c_40 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d85671a16a8c_40 0, check_d85671a16a8c_40 1, check_d85671a16a8c_40 2) = (true, true, false) := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第四十六条　违反本条例规定，在城市、县城、镇规划区公共绿地内折摘花木果实、践踏草坪的，由城市管理主管部门责令停止侵害；造成损失的，侵害人应当负责赔偿，城市管理主管部门可以处赔偿费一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_73eaa93fea6d_46 := scaledBand 1 3
theorem rule_73eaa93fea6d_46 (base paid : Nat) :
    check_73eaa93fea6d_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_73eaa93fea6d_46 101 100, check_73eaa93fea6d_46 101 101, check_73eaa93fea6d_46 101 303, check_73eaa93fea6d_46 101 304, check_73eaa93fea6d_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第十三条　业主委员会由五人以上单数组成，每届任期不超过五年，成员可以连选连任，具体人数、任期由业主大会议事规则约定。
业主大会议事规则可以约定选举候补成员，候补成员有权列席业主委员会会议，但不具有表决权。业主委员会成员缺额时，候补成员可以递补为业主委员会成员。候补成员的人数及递补规则应当在业主大会议事规则中约定，但人数不得超过业主委员会成员的人数。
任期内，业主委员会成员经递补人数仍不足总数的三分之二，或者出现其他无法正常运作情形的，街道办事处、乡镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
数量上限 · 「不超过五年」
-/
def check_690be2bd64f6_13 := ceilingMet 5
theorem rule_690be2bd64f6_13 (actual : Nat) : check_690be2bd64f6_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_690be2bd64f6_13 4, check_690be2bd64f6_13 5, check_690be2bd64f6_13 6) = (true, true, false) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第二十八条　建设单位、物业服务人等利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
未经业主共同决定，建设单位、物业服务人、业主委员会不得擅自利用业主共有部分进行经营，不得擅自使用属于业主共有部分产生的收益。
下列收入在扣除合理成本之后，属于业主公共收益：
（一）利用物业服务区域内业主共有道路或者场地设置停车位收取的车位场地使用费；
（二）利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入；
（三）利用物业服务用房或者公共区域获取的租金；
（四）共有部分被依法征收的补偿金；
（五）法律、法规规定的其他应当归业主共有的收入。
一个物业服务区域应当开立一个公共收益账户。业主委员会应当将公共收益单独列账、独立核算，并按季度将收支明细在物业服务区域内显著位置公示，公示时间不少于三十日。
经业主共同决定，业主公共收益可以由建设单位、物业服务人代收代管，但应当遵守前款规定。
数量下限 · 「不少于三十日」
-/
def check_690be2bd64f6_28 := floorMet 30
theorem rule_690be2bd64f6_28 (actual : Nat) : check_690be2bd64f6_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_690be2bd64f6_28 29, check_690be2bd64f6_28 30, check_690be2bd64f6_28 31) = (false, true, true) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十条　因物业服务人退出等原因导致物业服务区域突发失管状态时，街道办事处、乡镇人民政府应当组织确定应急物业服务人，提供垃圾清运、电梯运行等维持业主基本生活服务事项的应急物业服务。
街道办事处、乡镇人民政府应当将应急物业服务的内容、期限、费用等事项，在物业服务区域内显著位置公示。应急物业服务期限不得超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当组织业主共同决定选聘新物业服务人，协调应急物业服务人和新物业服务人做好交接。
数量上限 · 「不得超过六个月」
-/
def check_690be2bd64f6_30 := ceilingMet 6
theorem rule_690be2bd64f6_30 (actual : Nat) : check_690be2bd64f6_30 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_690be2bd64f6_30 5, check_690be2bd64f6_30 6, check_690be2bd64f6_30 7) = (true, true, false) := by decide

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文
第三十九条　违反本条例规定，骗取医疗临床用血费用的，由卫生主管部门没收违法所得，并处违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_ac1a5c626e46_39 := scaledBand 1 5
theorem rule_ac1a5c626e46_39 (base paid : Nat) :
    check_ac1a5c626e46_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ac1a5c626e46_39 101 100, check_ac1a5c626e46_39 101 101, check_ac1a5c626e46_39 101 505, check_ac1a5c626e46_39 101 506, check_ac1a5c626e46_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第十一条　建设单位应当对电梯土建工程承担防渗漏保修责任，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
住宅小区安装电梯的，应当采取减少振动、降低噪声的措施，确保符合民用建筑隔声设计相关标准要求。
数量下限 · 「不得少于五年」
-/
def check_43edd8188fe4_11 := floorMet 5
theorem rule_43edd8188fe4_11 (actual : Nat) : check_43edd8188fe4_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_43edd8188fe4_11 4, check_43edd8188fe4_11 5, check_43edd8188fe4_11 6) = (false, true, true) := by decide

end LocalLaw.Supplement
