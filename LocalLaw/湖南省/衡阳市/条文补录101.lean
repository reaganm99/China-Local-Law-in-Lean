import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文
第二条　本市三江六岸滨水区域总体规划的制定、修改、实施及监督，适用本条例。
本条例所称三江六岸滨水区域（以下简称滨水区域），是指本市城区范围内湘江、耒水、蒸水两岸风光带控制区和建设控制区，其具体范围由《衡阳市三江六岸滨水区域总体规划》确定。
风光带控制区范围，有防洪堤的地段以防洪堤堤顶迎水面边线为起始线、没有防洪堤的地段以设计洪水位确定起始线，向陆地延伸，湘江两岸各不少于一百五十米，耒水、蒸水两岸各不少于一百米。
建设控制区范围，以风光带控制区临陆地边线为起始线，向陆地延伸，湘江两岸各不少于二百米，耒水、蒸水两岸各不少于一百米。
数量下限 · 「不少于一百五十米」
-/
def check_0208da6facf8_2 := floorMet 150
theorem rule_0208da6facf8_2 (actual : Nat) : check_0208da6facf8_2 actual = true ↔ 150 - actual = 0 :=
  floor_gap 150 actual
example : (check_0208da6facf8_2 149, check_0208da6facf8_2 150, check_0208da6facf8_2 151) = (false, true, true) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1085f4ddfce7_15 := moreThanHalf
theorem rule_1085f4ddfce7_15 (total yes : Nat) :
    check_1085f4ddfce7_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1085f4ddfce7_15 6 3, check_1085f4ddfce7_15 6 4, check_1085f4ddfce7_15 5 3, check_1085f4ddfce7_15 5 6, check_1085f4ddfce7_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第二十八条　市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过《衡阳日报》、衡阳人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_1085f4ddfce7_28 := floorMet 30
theorem rule_1085f4ddfce7_28 (actual : Nat) : check_1085f4ddfce7_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1085f4ddfce7_28 29, check_1085f4ddfce7_28 30, check_1085f4ddfce7_28 31) = (false, true, true) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第三十二条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会或者有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_1085f4ddfce7_32 := moreThanHalf
theorem rule_1085f4ddfce7_32 (total yes : Nat) :
    check_1085f4ddfce7_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1085f4ddfce7_32 6 3, check_1085f4ddfce7_32 6 4, check_1085f4ddfce7_32 5 3, check_1085f4ddfce7_32 5 6, check_1085f4ddfce7_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文
第六条　养犬人应当依法养犬、文明养犬，不得饲养禁养犬只，在重点管理区内还应当遵守下列行为规范：
（一）携犬外出时，应当为犬只佩戴犬牌，由完全民事行为能力人使用总长不超过两米的束犬绳（链）牵领犬只，主动避让行人和车辆并保持安全距离，大型犬还应当佩戴嘴套。在楼道、电梯以及其他拥挤场所收紧犬绳贴身携犬或者怀抱犬只；
（二）不得携带犬只进入机关办公区、医院、幼儿园、学校教学区和学生宿舍区、体育场馆、博物馆、展览馆、青少年宫、图书馆、影剧院、大型活动举办期间的临时管控区以及设有禁止犬只进入标志的公共场所；
（三）所携犬只在户外便溺后，应当即时清理粪便；
（四）不得携带犬只乘坐公共交通工具。携犬乘坐小型出租汽车的，应当征得驾驶员和同车乘客同意；
（五）采取有效措施防止或者制止犬吠，避免干扰他人正常生活；
（六）不得在住宅小区楼道、楼顶、停车场、绿地等公共区域饲养犬只；
（七）不得遗弃、虐待犬只；
（八）及时将死亡犬只进行无害化处理，疑似狂犬病例死亡犬只还应当报告农业农村部门处理；
（九）放弃饲养犬只的，应当将犬只妥善处理或者送交犬只留检场所；
（十）法律法规规定的其他养犬行为规范。
数量上限 · 「不超过两米」
-/
def check_92fda7f46466_6 := ceilingMet 2
theorem rule_92fda7f46466_6 (actual : Nat) : check_92fda7f46466_6 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_92fda7f46466_6 1, check_92fda7f46466_6 2, check_92fda7f46466_6 3) = (true, true, false) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第八条　控制建设范围内的建设项目应当符合规划要求，并报相关行政主管部门批准。
村民在控制建设范围内建设住宅，每户使用土地面积（含附属设施）不得超过一百三十平方米，层数不得超过二层，檐口高度不得超过八米。
以南岳大庙为中心，东至祝圣寺山体及祝圣路、南至衡山路、西至祝融路、北至金沙路合围区域内，新建、扩建建筑物的层数不得超过三层，檐口高度不得超过十米。
数量上限 · 「不得超过八米」
-/
def check_9713ae27cae4_8 := ceilingMet 8
theorem rule_9713ae27cae4_8 (actual : Nat) : check_9713ae27cae4_8 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_9713ae27cae4_8 7, check_9713ae27cae4_8 8, check_9713ae27cae4_8 9) = (true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第十九条　使用道路临时非收费停车泊位或者非经营性公共停车区域停放车辆的，连续停放不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_756c57fa6d76_19 := ceilingMet 30
theorem rule_756c57fa6d76_19 (actual : Nat) : check_756c57fa6d76_19 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_756c57fa6d76_19 29, check_756c57fa6d76_19 30, check_756c57fa6d76_19 31) = (true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第三十九条　违反本条例第三十条第五项规定，占用消防车通道、安全出口停车的，由城市管理主管部门、公安机关交通管理部门、消防救援机构根据职责分工责令改正，或者处五百元以下罚款；拒不改正的，强制执行，所需费用由违法行为人承担。
罚款上限 · 「五百元以下罚款」
-/
def check_6354d1eb0403_39 := ceilingMet 50000
theorem rule_6354d1eb0403_39 (actual : Nat) : check_6354d1eb0403_39 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_6354d1eb0403_39 49999, check_6354d1eb0403_39 50000, check_6354d1eb0403_39 50001) = (true, true, false) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第七条　县（市、区）人民政府应当根据林地面积、火险等级等实际情况组建规模适当的森林火灾专业扑救队伍，国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构应当组建不少于二十人的森林火灾专业扑救队伍，有森林防火任务的乡（镇）人民政府、街道办事处应当组建不少于二十人的森林火灾半专业扑救队伍，有森林防火任务的村（居）民委员会应当组建不少于十人的森林火灾群众扑救队伍。
森林火灾扑救队伍的组建单位每年应当组织不少于一次的培训和演练，并为其队员购买人身意外伤害保险。
探索利用购买服务的方式鼓励、支持社会力量组建森林火灾专业扑救队伍。
数量下限 · 「不少于十人」
-/
def check_87b13c36a89b_7 := floorMet 10
theorem rule_87b13c36a89b_7 (actual : Nat) : check_87b13c36a89b_7 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_87b13c36a89b_7 9, check_87b13c36a89b_7 10, check_87b13c36a89b_7 11) = (false, true, true) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第八条　有森林防火任务的乡（镇）人民政府、街道办事处应当按照每五千亩林地面积配备不少于一名专职或者兼职护林员，根据实际情况确定护林员的工资待遇，为护林员购买人身意外伤害保险，并负责护林员的培训和考核。
国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构以及森林、林木、林地的经营者应当配备专职或者兼职护林员。
护林员在执行森林防火任务时，应当佩戴由森林防火主管部门统一制发的森林防火标志。
数量下限 · 「不少于一名」
-/
def check_87b13c36a89b_8 := floorMet 1
theorem rule_87b13c36a89b_8 (actual : Nat) : check_87b13c36a89b_8 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_87b13c36a89b_8 0, check_87b13c36a89b_8 1, check_87b13c36a89b_8 2) = (false, true, true) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第十一条　市、县（市、区）森林防火主管部门应当编制森林火灾应急预案，报本级人民政府批准，并报上一级森林防火主管部门备案，每年组织不少于一次的应急预案演练。
乡（镇）人民政府、街道办事处应当根据上一级人民政府森林火灾应急预案，制定森林火灾应急处置办法，每年组织不少于两次的应急处置办法演练。
国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构应当根据森林防火需要，制定森林火灾应急处置方案，每年组织不少于两次的应急处置方案演练。
数量下限 · 「不少于一次」
-/
def check_87b13c36a89b_11 := floorMet 1
theorem rule_87b13c36a89b_11 (actual : Nat) : check_87b13c36a89b_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_87b13c36a89b_11 0, check_87b13c36a89b_11 1, check_87b13c36a89b_11 2) = (false, true, true) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第十四条　县（市、区）人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，将林地及林地边缘以外不少于三十米的范围划定为森林防火区，并根据森林火灾发生的特点及危险程度划定森林高火险区。划定的森林防火区和森林高火险区应当向社会公布。
数量下限 · 「不少于三十米」
-/
def check_87b13c36a89b_14 := floorMet 30
theorem rule_87b13c36a89b_14 (actual : Nat) : check_87b13c36a89b_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_87b13c36a89b_14 29, check_87b13c36a89b_14 30, check_87b13c36a89b_14 31) = (false, true, true) := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第十条　生活饮用水应当符合国家生活饮用水标准。
集中式供水单位应当按照国家卫生标准配备水质监测设备和人员，进行水质检测。
二次供水设施管理单位应当每半年进行不少于一次的常规水质检测和储水设施清洗消毒。
数量下限 · 「不少于一次」
-/
def check_5f325bef89f7_10 := floorMet 1
theorem rule_5f325bef89f7_10 (actual : Nat) : check_5f325bef89f7_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5f325bef89f7_10 0, check_5f325bef89f7_10 1, check_5f325bef89f7_10 2) = (false, true, true) := by decide

end LocalLaw.Supplement
