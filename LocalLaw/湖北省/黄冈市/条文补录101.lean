import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8d26e9c8970b_28 := moreThanHalf
theorem rule_8d26e9c8970b_28 (total yes : Nat) :
    check_8d26e9c8970b_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d26e9c8970b_28 6 3, check_8d26e9c8970b_28 6 4, check_8d26e9c8970b_28 5 3, check_8d26e9c8970b_28 5 6, check_8d26e9c8970b_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第三十二条　拟提请常务委员会会议审议的法规案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会办事机构应当及时送交有关专门委员会、常务委员会工作机构。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_8d26e9c8970b_32 := leadDifference 15
theorem rule_8d26e9c8970b_32 (actual : Nat) : check_8d26e9c8970b_32 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_8d26e9c8970b_32 14, check_8d26e9c8970b_32 15, check_8d26e9c8970b_32 16) = (-1, 0, 1) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第四十条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送县级人民代表大会常务委员会、相关领域的人民代表大会代表以及有关部门、团体、组织、基层立法联系点相关人员和专家等征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_8d26e9c8970b_40 := floorMet 30
theorem rule_8d26e9c8970b_40 (actual : Nat) : check_8d26e9c8970b_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8d26e9c8970b_40 29, check_8d26e9c8970b_40 30, check_8d26e9c8970b_40 31) = (false, true, true) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第四十七条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_8d26e9c8970b_47 := moreThanHalf
theorem rule_8d26e9c8970b_47 (total yes : Nat) :
    check_8d26e9c8970b_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d26e9c8970b_47 6 3, check_8d26e9c8970b_47 6 4, check_8d26e9c8970b_47 5 3, check_8d26e9c8970b_47 5 6, check_8d26e9c8970b_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第十五条　业主委员会是业主大会的执行机构，由五到十一名单数成员组成，每届任期不超过五年，可以连选连任。业主委员会主任、副主任由业主委员会在业主委员会委员中推选产生。
数量上限 · 「不超过五年」
-/
def check_f1658a0f6288_15 := ceilingMet 5
theorem rule_f1658a0f6288_15 (actual : Nat) : check_f1658a0f6288_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f1658a0f6288_15 4, check_f1658a0f6288_15 5, check_f1658a0f6288_15 6) = (true, true, false) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第二十八条　物业服务人不履行或者不能履行物业服务合同，影响业主基本生活的，由全体业主在街道办事处、乡镇人民政府的指导下共同承担管理责任。
经业主委员会或者百分之二十以上业主申请，街道办事处、乡镇人民政府可以组织实施临时物业服务，提供垃圾清运、电梯运行、安全保卫、交通管理等维持住宅小区基本生活秩序的服务，并将服务事项、服务期限、服务费用等相关内容在住宅小区内显著位置公示。
临时物业服务期限不超过一年，服务费用由全体业主共同承担。
数量上限 · 「不超过一年」
-/
def check_f1658a0f6288_28 := ceilingMet 1
theorem rule_f1658a0f6288_28 (actual : Nat) : check_f1658a0f6288_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f1658a0f6288_28 0, check_f1658a0f6288_28 1, check_f1658a0f6288_28 2) = (true, true, false) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第三十六条　按照建设工程规划许可证确定且初始登记所有权人为建设单位的车位（库）的归属，由当事人通过出售、附赠或者出租等方式约定，不得销售给业主以外的单位和个人；在首先满足业主的需要后，将车位（库）出租给业主以外的单位或者个人的，每次租赁期限不得超过一年。
业主要求承租尚未出售的车位（库）的，建设单位不得以只售不租为由拒绝出租，不得拒绝按月、按年等租期形式出租。
住宅小区内占用业主共有道路或者场地用于停放车辆的车位，属于全体业主共有，其分配、使用以及收费管理等具体事项由业主大会决定，建设单位、物业服务人不得销售或者变相销售。
住宅小区内依法配建的人民防空工程不得出售、附赠，平时用于停放汽车的，应当开放使用并保持人民防空功能，由人民防空工程投资者负责维修、保养。
住宅小区内配建车位（库）的供地、规划、预售、交易以及不动产登记的具体办法，由市人民政府另行制定。
数量上限 · 「不得超过一年」
-/
def check_f1658a0f6288_36 := ceilingMet 1
theorem rule_f1658a0f6288_36 (actual : Nat) : check_f1658a0f6288_36 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f1658a0f6288_36 0, check_f1658a0f6288_36 1, check_f1658a0f6288_36 2) = (true, true, false) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第二十四条　养老机构因变更或者解散等原因暂停、终止服务的，应当提前六十日书面通知老年人或者其代理人，并书面告知所在地民政部门。
老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助。
养老机构终止服务后，应当依法清算并办理注销登记。
提前量 · 「提前六十日」
-/
def check_2fd93f15a258_24 := leadDifference 60
theorem rule_2fd93f15a258_24 (actual : Nat) : check_2fd93f15a258_24 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_2fd93f15a258_24 59, check_2fd93f15a258_24 60, check_2fd93f15a258_24 61) = (-1, 0, 1) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第六十一条　违反本条例规定，养老服务组织或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老补贴、补助和其他优惠待遇的，由民政部门责令退回已获取的补助资金或者社会养老服务补贴，处非法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2fd93f15a258_61 := scaledBand 1 3
theorem rule_2fd93f15a258_61 (base paid : Nat) :
    check_2fd93f15a258_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2fd93f15a258_61 101 100, check_2fd93f15a258_61 101 101, check_2fd93f15a258_61 101 303, check_2fd93f15a258_61 101 304, check_2fd93f15a258_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第二十一条　未经市、县（市）人民政府同意，城市公共交通企业不得终止运营服务；因破产、解散终止运营服务的，应当提前三十日向所在地交通运输部门报告，交通运输部门应当采取临时指定城市公共交通企业、调配车辆等应对措施，确保运营服务不中断；需要重新确定承担城市公共交通运营服务企业的，交通运输部门应当按照规定及时确定。
提前量 · 「提前三十日」
-/
def check_828faf43a59b_21 := leadDifference 30
theorem rule_828faf43a59b_21 (actual : Nat) : check_828faf43a59b_21 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_828faf43a59b_21 29, check_828faf43a59b_21 30, check_828faf43a59b_21 31) = (-1, 0, 1) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第二十七条　因市政工程建设、举办大型公共活动等原因，确需临时变更城市公共交通运营线路、站点、时间的，公安部门应当提前七日告知交通运输部门，由交通运输部门组织城市公共交通企业提前三日将临时调整方案向社会公布，并按照变更后的线路、站点、时间运营。
因突发事件导致城市公共交通线路临时变更的，相关单位应当及时告知交通运输部门，由交通运输部门会同公安、城管执法等部门和城市公共交通企业制定临时调整方案，并及时向社会公布。
提前量 · 「提前七日」
-/
def check_828faf43a59b_27 := leadDifference 7
theorem rule_828faf43a59b_27 (actual : Nat) : check_828faf43a59b_27 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_828faf43a59b_27 6, check_828faf43a59b_27 7, check_828faf43a59b_27 8) = (-1, 0, 1) := by decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文
第十四条　经加装人提出，所在地村（居）民委员会应当在拟加装电梯的住宅单元楼道口、小区公示栏等显著位置，公示业主同意加装电梯的证明材料、加装电梯的设计文件以及电梯配置、使用管理要求等资料，公示期不少于十个工作日。
公示期满后，村（居）民委员会应当出具公示是否符合前款规定的意见单，并抄告乡镇人民政府、街道办事处。
数量下限 · 「不少于十个工作日」
-/
def check_9b64ef0f7cd7_14 := floorMet 10
theorem rule_9b64ef0f7cd7_14 (actual : Nat) : check_9b64ef0f7cd7_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9b64ef0f7cd7_14 9, check_9b64ef0f7cd7_14 10, check_9b64ef0f7cd7_14 11) = (false, true, true) := by decide

end LocalLaw.Supplement
