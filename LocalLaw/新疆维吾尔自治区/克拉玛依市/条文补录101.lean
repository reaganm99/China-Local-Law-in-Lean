import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文
第七条　市人民代表大会会议有三分之二以上的市人民代表大会代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_7867c84ff0fc_7 := fractionMin 2 3
theorem rule_7867c84ff0fc_7 (total part : Nat) :
    check_7867c84ff0fc_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7867c84ff0fc_7 3 1, check_7867c84ff0fc_7 3 2, check_7867c84ff0fc_7 3 3, check_7867c84ff0fc_7 0 0, check_7867c84ff0fc_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文
第十二条　市人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程、需要临时设立的委员会的决定和组成人员名单、关于会议的其他准备事项的决定。
预备会议由常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届常务委员会主持。
预备会议的表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7867c84ff0fc_12 := moreThanHalf
theorem rule_7867c84ff0fc_12 (total yes : Nat) :
    check_7867c84ff0fc_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7867c84ff0fc_12 6 3, check_7867c84ff0fc_12 6 4, check_7867c84ff0fc_12 5 3, check_7867c84ff0fc_12 5 6, check_7867c84ff0fc_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文
第十三条　主席团履行下列职责：
（一）主持市人民代表大会会议；
（二）向会议提出议案；
（三）决定议案是否列入会议议程；
（四）组织审议列入会议议程的议案和有关报告；
（五）决定是否将议案和决议草案、决定草案提交会议表决；
（六）主持会议选举，提出选举办法草案；
（七）确定由会议选举的自治区人民代表大会代表、市级国家机关领导人员和组成人员的正式候选人名单；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）组织宪法宣誓仪式；
（十）发布公告；
（十一）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_7867c84ff0fc_13 := moreThanHalf
theorem rule_7867c84ff0fc_13 (total yes : Nat) :
    check_7867c84ff0fc_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7867c84ff0fc_13 6 3, check_7867c84ff0fc_13 6 4, check_7867c84ff0fc_13 5 3, check_7867c84ff0fc_13 5 6, check_7867c84ff0fc_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文
第十五条　主席团常务主席履行下列职责：
（一）召集并主持主席团会议；
（二）对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整；
（三）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（四）就重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告；
（五）根据主席团授权，处理主席团职责范围内的其他事项。
常务主席决定问题，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_7867c84ff0fc_15 := moreThanHalf
theorem rule_7867c84ff0fc_15 (total yes : Nat) :
    check_7867c84ff0fc_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7867c84ff0fc_15 6 3, check_7867c84ff0fc_15 6 4, check_7867c84ff0fc_15 5 3, check_7867c84ff0fc_15 5 6, check_7867c84ff0fc_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文
第六十一条　市人民代表大会表决议案，由全体代表的过半数通过。会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_7867c84ff0fc_61 := moreThanHalf
theorem rule_7867c84ff0fc_61 (total yes : Nat) :
    check_7867c84ff0fc_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7867c84ff0fc_61 6 3, check_7867c84ff0fc_61 6 4, check_7867c84ff0fc_61 5 3, check_7867c84ff0fc_61 5 6, check_7867c84ff0fc_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第二十条　养犬人或者养犬关系人携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）用长度2米以下犬绳（链）牵领犬只，其中牵领中型犬、大型犬的绳（链）长度不得超过1米；
（三）采取收紧犬绳、贴身携带等有效措施，主动避让他人，防止扰民伤人；
（四）携带清洁工具及时清除犬只粪便、呕吐物；
（五）其他不得妨碍他人的行为。
数量上限 · 「不得超过1米」
-/
def check_04aa9fbc68e8_20 := ceilingMet 1
theorem rule_04aa9fbc68e8_20 (actual : Nat) : check_04aa9fbc68e8_20 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_04aa9fbc68e8_20 0, check_04aa9fbc68e8_20 1, check_04aa9fbc68e8_20 2) = (true, true, false) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文
第十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_cfaec50ad22c_19 := moreThanHalf
theorem rule_cfaec50ad22c_19 (total yes : Nat) :
    check_cfaec50ad22c_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cfaec50ad22c_19 6 3, check_cfaec50ad22c_19 6 4, check_cfaec50ad22c_19 5 3, check_cfaec50ad22c_19 5 6, check_cfaec50ad22c_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文
第三十一条　地方性法规草案修改稿提请常务委员会会议审议表决前，常务委员会组成人员应当到乡镇、街道、社区（村）、企业等基层单位开展调研，征求群众意见建议。
法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对法规草案修改情况进行说明。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_cfaec50ad22c_31 := moreThanHalf
theorem rule_cfaec50ad22c_31 (total yes : Nat) :
    check_cfaec50ad22c_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cfaec50ad22c_31 6 3, check_cfaec50ad22c_31 6 4, check_cfaec50ad22c_31 5 3, check_cfaec50ad22c_31 5 6, check_cfaec50ad22c_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文
第三十六条　常务委员会法制工作委员会研究拟定地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿及说明。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_cfaec50ad22c_36 := moreThanHalf
theorem rule_cfaec50ad22c_36 (total yes : Nat) :
    check_cfaec50ad22c_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cfaec50ad22c_36 6 3, check_cfaec50ad22c_36 6 4, check_cfaec50ad22c_36 5 3, check_cfaec50ad22c_36 5 6, check_cfaec50ad22c_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文
第十七条　市、区人民政府应当对已投入使用的城市道路交通信号灯、交通标志、交通标线、防护设施等交通安全设施加强管理、维护和优化。
周边交通环境发生重大变化的，公安机关交通管理部门应当及时调整和优化交通信号灯，增设或者取消限行、单行的交通标志、交通标线以及其他交通安全设施，并提前三个工作日向社会公告、广泛宣传。
提前量 · 「提前三个工作日」
-/
def check_d722b24661b9_17 := leadDifference 3
theorem rule_d722b24661b9_17 (actual : Nat) : check_d722b24661b9_17 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d722b24661b9_17 2, check_d722b24661b9_17 3, check_d722b24661b9_17 4) = (-1, 0, 1) := by decide

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文
第十二条　重点排污单位应当按照规定对排放的大气污染物自行监测；不具备自行监测能力的，可以委托有资质的生态环境监测机构进行监测。
重点排污单位自动监测设施因故障或者检修暂停运行的，应当自停运开始时起十二小时内向生态环境部门报告，同时启动手工监测，并在故障排除或者检修完成后立即恢复运行。
重点排污单位应当将自动监测设施与生态环境部门的监控平台联网，并保证自动监测设施正常运行。生态环境部门发现排污单位废气排放浓度小时均值超过有关规定的，应当及时进行调查处理。
重点排污单位对自动监测数据的真实性和准确性负责。监测记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_d3d6930a6fa9_12 := floorMet 3
theorem rule_d3d6930a6fa9_12 (actual : Nat) : check_d3d6930a6fa9_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_d3d6930a6fa9_12 2, check_d3d6930a6fa9_12 3, check_d3d6930a6fa9_12 4) = (false, true, true) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第三十三条　公共信用信息中的失信信息披露期限一般不超过三年，披露期限届满后不得再行披露。披露期限自失信行为认定之日起计算；失信行为处于持续状态的，披露期限自失信行为终止之日起计算。国家对公共信用信息披露期限另有规定的，从其规定。
数量上限 · 「不超过三年」
-/
def check_7d8aeb5944ad_33 := ceilingMet 3
theorem rule_7d8aeb5944ad_33 (actual : Nat) : check_7d8aeb5944ad_33 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7d8aeb5944ad_33 2, check_7d8aeb5944ad_33 3, check_7d8aeb5944ad_33 4) = (true, true, false) := by decide

end LocalLaw.Supplement
