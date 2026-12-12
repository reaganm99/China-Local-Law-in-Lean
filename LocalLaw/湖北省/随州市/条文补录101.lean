import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fa2edce6597d_20 := moreThanHalf
theorem rule_fa2edce6597d_20 (total yes : Nat) :
    check_fa2edce6597d_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa2edce6597d_20 6 3, check_fa2edce6597d_20 6 4, check_fa2edce6597d_20 5 3, check_fa2edce6597d_20 5 6, check_fa2edce6597d_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第二十四条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的二十日前报送常务委员会。未能提前二十日报送的，一般列入下次常务委员会会议议程。
提前量 · 「提前二十日」
-/
def check_fa2edce6597d_24 := leadDifference 20
theorem rule_fa2edce6597d_24 (actual : Nat) : check_fa2edce6597d_24 actual = 0 ↔ actual = 20 :=
  lead_exact 20 actual
example : (check_fa2edce6597d_24 19, check_fa2edce6597d_24 20, check_fa2edce6597d_24 21) = (-1, 0, 1) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第三十一条　列入常务委员会会议议程的法规案，法制工作委员会应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
法制工作委员会应当将法规草案发送下级人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织和专家征求意见。
法制工作委员会应当收集整理常务委员会会议审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_fa2edce6597d_31 := floorMet 30
theorem rule_fa2edce6597d_31 (actual : Nat) : check_fa2edce6597d_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fa2edce6597d_31 29, check_fa2edce6597d_31 30, check_fa2edce6597d_31 31) = (false, true, true) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第三十七条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_fa2edce6597d_37 := moreThanHalf
theorem rule_fa2edce6597d_37 (total yes : Nat) :
    check_fa2edce6597d_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa2edce6597d_37 6 3, check_fa2edce6597d_37 6 4, check_fa2edce6597d_37 5 3, check_fa2edce6597d_37 5 6, check_fa2edce6597d_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责的，可以委托副主任召集和主持。业主委员会会议应当有过半数的委员出席，作出的决定必须经全体委员半数以上同意。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他委员或者业主可以请求街道办事处、乡镇人民政府责令限期召集；逾期仍未召集的，由街道办事处、乡镇人民政府组织召集，并重新推选业主委员会主任、副主任。
业主委员会应当于会议召开七日前，在住宅小区内显著位置公布会议时间、地点、形式、内容等。
过半数 · 「过半数」
-/
def check_9f9e3262f5df_18 := moreThanHalf
theorem rule_9f9e3262f5df_18 (total yes : Nat) :
    check_9f9e3262f5df_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9f9e3262f5df_18 6 3, check_9f9e3262f5df_18 6 4, check_9f9e3262f5df_18 5 3, check_9f9e3262f5df_18 5 6, check_9f9e3262f5df_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十九条　业主委员会应当在住宅小区内显著位置向业主公布下列资料和情况：
（一）管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；
（二）业主委员会委员、候补委员名单；
（三）物业服务合同；
（四）住宅专项维修资金的筹集、使用情况；
（五）业主共有部分的使用和经营收益情况；
（六）占用业主共有的道路或者其他场地用于停放车辆的车位使用情况；
（七）法律、法规规定的其他资料和情况。
前款第四项、第六项情况应当每年至少公布一次，前款第五项情况应当每半年公布一次，公布期限不少于三十日。业主委员会未公布前款资料和情况的，街道办事处、乡镇人民政府应当责令其限期公布。
数量下限 · 「不少于三十日」
-/
def check_9f9e3262f5df_19 := floorMet 30
theorem rule_9f9e3262f5df_19 (actual : Nat) : check_9f9e3262f5df_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9f9e3262f5df_19 29, check_9f9e3262f5df_19 30, check_9f9e3262f5df_19 31) = (false, true, true) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第三十五条　住宅小区突发失管状态时，街道办事处、乡镇人民政府应当确定应急物业服务人，保障供电、供水、供气、垃圾清运、电梯运行等应急物业服务。
街道办事处、乡镇人民政府应当将应急服务期间的服务事项、服务标准、期限、收费标准等内容在住宅小区内显著位置公示。应急物业服务期限不得超过一百八十日，费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当组织业主选聘新物业服务人，协调新选聘的物业服务人和应急物业服务人做好交接。
数量上限 · 「不得超过一百八十日」
-/
def check_9f9e3262f5df_35 := ceilingMet 180
theorem rule_9f9e3262f5df_35 (actual : Nat) : check_9f9e3262f5df_35 actual = true ↔ actual - 180 = 0 :=
  ceiling_excess 180 actual
example : (check_9f9e3262f5df_35 179, check_9f9e3262f5df_35 180, check_9f9e3262f5df_35 181) = (true, true, false) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第四十一条　按照建设工程规划许可证确定且初始登记所有权人为建设单位的车位（库）的归属，由当事人通过出售、附赠或者出租等方式约定，不得销售给业主以外的单位和个人；在首先满足业主的需要后，将车位（库）出租给业主以外的单位或者个人的，每次租赁期限不得超过一年。
业主要求承租尚未出售的车位（库）的，建设单位不得以只售不租为由拒绝出租，不得拒绝按月、按年等租期形式出租。
住宅小区内占用业主共有道路或者场地用于停放车辆的车位，属于全体业主共有，其分配、使用以及收费管理等具体事项由业主大会决定，建设单位、物业服务人不得销售或者变相销售。
住宅小区内依法配建的人民防空工程不得出售、附赠，平时用于停放汽车的，应当开放使用并保持人民防空功能，由人民防空工程投资者负责维修、保养；已交由物业服务人使用管理的，由物业服务人负责养护，按照合同约定组织维修。
住宅小区内配建车位（库）的供地、规划、预售、交易以及不动产登记的具体办法，由市人民政府另行制定。
数量上限 · 「不得超过一年」
-/
def check_9f9e3262f5df_41 := ceilingMet 1
theorem rule_9f9e3262f5df_41 (actual : Nat) : check_9f9e3262f5df_41 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9f9e3262f5df_41 0, check_9f9e3262f5df_41 1, check_9f9e3262f5df_41 2) = (true, true, false) := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第十九条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶人年满十六周岁，且没有妨碍安全驾驶的身体缺陷和疾病；
（二）驾驶人和乘坐人应当规范佩戴安全头盔；
（三）按要求悬挂号牌并保持号牌清晰、完整，不得故意遮挡、污损、伪造、变造；
（四）电动自行车的制动、喇叭、照明装置、反光装置等符合安全技术要求；
（五）在非机动车道内行驶；没有非机动车道的，在车行道最右侧行驶；
（六）按照交通信号的指示通行；遇有交通警察现场指挥时，按照交通警察的指挥通行；
（七）遇红灯时，在非机动车道或者待驶（转）区内依次等候；
（八）转弯前减速慢行，提前示意；
（九）行经交叉路口、人行横道时，减速行驶，遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路，应当避让；
（十）在夜间或者遇有雨、雾、雪、沙尘等低能见度情况行驶时，开启照明灯光，减速慢行；
（十一）驶入驶出道路、穿行道路或者改变行驶状态应当注意观察；
（十二）法律、法规规定的其他通行规定。
年满周岁 · 「年满十六周岁」
-/
def check_fb02ac69ccf7_19 := floorMet 16
theorem rule_fb02ac69ccf7_19 (actual : Nat) : check_fb02ac69ccf7_19 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_fb02ac69ccf7_19 15, check_fb02ac69ccf7_19 16, check_fb02ac69ccf7_19 17) = (false, true, true) := by decide

end LocalLaw.Supplement
