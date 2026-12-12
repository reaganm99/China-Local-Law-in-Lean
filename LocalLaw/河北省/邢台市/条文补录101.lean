import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第二十七条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fa1053320658_27 := moreThanHalf
theorem rule_fa1053320658_27 (total yes : Nat) :
    check_fa1053320658_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa1053320658_27 6 3, check_fa1053320658_27 6 4, check_fa1053320658_27 5 3, check_fa1053320658_27 5 6, check_fa1053320658_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第四十一条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_fa1053320658_41 := moreThanHalf
theorem rule_fa1053320658_41 (total yes : Nat) :
    check_fa1053320658_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa1053320658_41 6 3, check_fa1053320658_41 6 4, check_fa1053320658_41 5 3, check_fa1053320658_41 5 6, check_fa1053320658_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第五十一条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fa1053320658_51 := moreThanHalf
theorem rule_fa1053320658_51 (total yes : Nat) :
    check_fa1053320658_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa1053320658_51 6 3, check_fa1053320658_51 6 4, check_fa1053320658_51 5 3, check_fa1053320658_51 5 6, check_fa1053320658_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第十一条　供热工程的设计、施工应当符合有关技术标准和规范，由具有相应资质的单位承担。在重要隐蔽工程隐蔽前，施工单位应当通知供热单位和其行政主管部门到场确认。
新建、扩建、改建城市道路如需设计和敷设供热管网的，由道路建设单位提前六个月书面通知供热单位办理各项前期手续。对于供热工程、抢修破路恢复费用应按照实际工程成本计价。
供热工程完工后，建设单位应当组织相关单位进行验收，未经验收或者验收不合格的，供热单位不予供热。
提前量 · 「提前六个月」
-/
def check_80c65d310abd_11 := leadDifference 6
theorem rule_80c65d310abd_11 (actual : Nat) : check_80c65d310abd_11 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_80c65d310abd_11 5, check_80c65d310abd_11 6, check_80c65d310abd_11 7) = (-1, 0, 1) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第三十六条　违反本条例第二十七条第一项规定，在供热管网及附属设备安全保护距离范围内，擅自倾倒、堆放危险废物的，由生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下的罚款,并没收违法所得;所需处置费用不足二十万元的，按二十万元计算。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_80c65d310abd_36 := scaledBand 3 5
theorem rule_80c65d310abd_36 (base paid : Nat) :
    check_80c65d310abd_36 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_80c65d310abd_36 101 302, check_80c65d310abd_36 101 303, check_80c65d310abd_36 101 505, check_80c65d310abd_36 101 506, check_80c65d310abd_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第三十二条　供水单位因工程施工和设备维修等原因确需暂停供水或者降压供水的，应当提前二十四小时通知用户，并向供水主管部门报告。
因发生灾难或者紧急事故未能提前通知的，应当在抢修的同时通知用户，尽快恢复正常供水，并向供水主管部门报告。
连续超过二十四小时不能恢复正常供水的，供水单位应当采取应急供水措施。
提前量 · 「提前二十四小时」
-/
def check_70730fdfe497_32 := leadDifference 24
theorem rule_70730fdfe497_32 (actual : Nat) : check_70730fdfe497_32 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_70730fdfe497_32 23, check_70730fdfe497_32 24, check_70730fdfe497_32 25) = (-1, 0, 1) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第三十三条　禁止任何单位或者个人从事下列行为：
（一）在城镇供水管道及其附属设施上私接管道取水；
（二）在城镇供水管道上直接装泵抽水；
（三）擅自在城镇公共消火栓和消防水鹤取水；
（四）超越计量器具设旁通管取水；
（五）拆动、伪造、开启法定计量检定机构加封的计量器具或者设施封印取水；
（六）拆除、倒装、损坏、回拨、改装、封闭计量器具，或者用其他手段使计量器具少计量或者不计量取水；
（七）对智能计量器具屏蔽信号、损坏传输线路或者非法充值后取水；
（八）采用其他方式盗用城镇供水的行为。
有前款规定行为之一的，应当补缴水费。
损失水量无法认定的，按照用户入户管或者在城镇供水管道及其附属设施擅自接管管径的平均流量乘以损失水时间计算。损失水日数无法认定的，按照不少于一百八十日不多于三百六十日计算；每日损失水时间，非居民用户按照每日营业时间计算，居民用户按照每日四小时计算。
数量下限 · 「不少于一百八十日」
-/
def check_70730fdfe497_33 := floorMet 180
theorem rule_70730fdfe497_33 (actual : Nat) : check_70730fdfe497_33 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_70730fdfe497_33 179, check_70730fdfe497_33 180, check_70730fdfe497_33 181) = (false, true, true) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第十八条　工业企业从事产生含挥发性有机物废气的生产和服务活动，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放。
工业涂装企业应当使用低挥发性有机物含量的涂料，并建立台账，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于三年。
化工以及其他生产和使用有机溶剂的工业企业，应当采取措施对管道、设备进行日常维护、维修，并建立泄漏检测与修复制度，减少物料泄漏，对泄漏的物料应当及时收集处理。
数量下限 · 「不得少于三年」
-/
def check_f05aa59b9a07_18 := floorMet 3
theorem rule_f05aa59b9a07_18 (actual : Nat) : check_f05aa59b9a07_18 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f05aa59b9a07_18 2, check_f05aa59b9a07_18 3, check_f05aa59b9a07_18 4) = (false, true, true) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文
第四十四条　本市实行不动产登记、交易和缴税一窗受理、并行办理、信息共享制度，办理时间不超过三个工作日。不动产出让合同、土地出让价款缴纳凭证、规划核实、土地测绘等材料或者其他能够通过信息共享获取、核验的材料，不得要求申请人提交。
数量上限 · 「不超过三个工作日」
-/
def check_f181d0377f91_44 := ceilingMet 3
theorem rule_f181d0377f91_44 (actual : Nat) : check_f181d0377f91_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f181d0377f91_44 2, check_f181d0377f91_44 3, check_f181d0377f91_44 4) = (true, true, false) := by decide

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文
第十二条　依申请列入邢窑文化资源保护名录，应当按照下列程序办理：
（一）邢窑文化资源所有人、管理人或者使用人向文化资源所在地县级人民政府文化和旅游主管部门提出书面申请；
（二）县级人民政府文化和旅游主管部门初步审查后，认为符合列入名录条件的，报市人民政府文化和旅游主管部门复查；
（三）市人民政府文化和旅游主管部门组织有关专家对拟列入保护名录的申请项目进行评审；
（四）通过评审的申请项目，由市人民政府文化和旅游主管部门予以公示，公示时间不得少于二十日；
（五）市人民政府文化和旅游主管部门根据评审意见和公示结果，提出列入保护名录的意见，报市人民政府批准公布。
无申请主体的，由所在地县级人民政府文化和旅游主管部门向市人民政府文化和旅游主管部门提出申请，按照前款规定程序确定是否列入保护名录。
数量下限 · 「不得少于二十日」
-/
def check_fe77a4f81f68_12 := floorMet 20
theorem rule_fe77a4f81f68_12 (actual : Nat) : check_fe77a4f81f68_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_fe77a4f81f68_12 19, check_fe77a4f81f68_12 20, check_fe77a4f81f68_12 21) = (false, true, true) := by decide

end LocalLaw.Supplement
