import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第十六条　业主委员会应当及时将下列信息在物业管理区域内显著位置公示，并及时更新：
（一）业主委员会成员名单、职责分工和联系方式；
（二）业主大会、业主委员会的决定；
（三）业主大会、业主委员会每半年的工作经费收支情况和业主委员会成员工作补贴等费用情况；
（四）其他应当向业主公示的信息。
前款第一项应当长期公示，第二项、第三项公示时间不得少于六十日。
数量下限 · 「不得少于六十日」
-/
def check_2af68e9d832a_16 := floorMet 60
theorem rule_2af68e9d832a_16 (actual : Nat) : check_2af68e9d832a_16 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_2af68e9d832a_16 59, check_2af68e9d832a_16 60, check_2af68e9d832a_16 61) = (false, true, true) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十一条　物业管理委员会由街道办事处（镇人民政府）组织成立，成员由业主以及街道办事处（镇人民政府）、居（村）民委员会、社区服务机构、建设单位、公安派出所等派员组成。
物业管理委员会的人数为九至十三人的单数，其中业主成员不少于百分之六十，由街道办事处（镇人民政府）在业主中推荐产生。
比例下限 · 「不少于百分之六十」
-/
def check_2af68e9d832a_21 := fractionMin 60 100
theorem rule_2af68e9d832a_21 (total part : Nat) :
    check_2af68e9d832a_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_2af68e9d832a_21 100 59, check_2af68e9d832a_21 100 60, check_2af68e9d832a_21 100 61, check_2af68e9d832a_21 0 0, check_2af68e9d832a_21 100 101) =
    (false, true, true, false, false) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第三十八条　住宅专项维修资金的代管部门、业主委员会（物业管理委员会）应当每年至少一次与专户管理银行核对维修资金账目，并将下列信息在物业管理区域内显著位置公示，公示时间不得少于六十日：
（一）维修资金交存、使用、增值收益和结存的总额；
（二）发生列支的项目、费用和分摊情况；
（三）业主分户账中维修资金交存、使用、增值收益和结存的金额；
（四）其他有关维修资金使用和管理情况。
业主对公示、查询的情况有异议的，可以要求复核，代管部门、业主委员会（物业管理委员会）应当及时答复。
数量下限 · 「至少一次」
-/
def check_2af68e9d832a_38 := floorMet 1
theorem rule_2af68e9d832a_38 (actual : Nat) : check_2af68e9d832a_38 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2af68e9d832a_38 0, check_2af68e9d832a_38 1, check_2af68e9d832a_38 2) = (false, true, true) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第四十二条　物业服务企业应当及时将下列信息在物业管理区域内显著位置公示，并及时更新：
（一）物业服务企业的营业执照、项目负责人情况、联系方式、投诉电话；
（二）物业服务合同约定的服务内容、标准以及收费项目、标准等有关情况；
（三）电梯、消防、监控等专项设施设备日常维修保养单位的名称、资质、联系方式和应急处置方案等；
（四）物业费、公共水电费分摊以及物业共用部位、共用设施设备的收益收支情况；
（五）占用业主共有的道路或者其他场地停放汽车车位的收益收支情况；
（六）住宅专项维修资金使用以及业主分摊情况；
（七）物业承接查验情况；
（八）其他应当公示的信息。
前款第一项至第三项应当长期公示；第四项至第六项应当至少每年公示一次，第七项在物业服务企业办理备案后公示，公示时间均不得少于六十日。
数量下限 · 「不得少于六十日」
-/
def check_2af68e9d832a_42 := floorMet 60
theorem rule_2af68e9d832a_42 (actual : Nat) : check_2af68e9d832a_42 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_2af68e9d832a_42 59, check_2af68e9d832a_42 60, check_2af68e9d832a_42 61) = (false, true, true) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第二十一条　老年人养老以居家为基础，家庭成员应当尊重、照料和关心老年人，依法履行对老年人的赡养、扶养义务。
市、县级人民政府应当建立健全家庭养老支持政策。鼓励家庭成员与老年人共同生活或者就近居住，有关部门应当在户口迁移、医保结算、公共交通等方面给予便利和优待；民政部门通过政府购买服务等方式为有需求的家庭成员免费提供老年人照料护理技能培训。
在老年人患病住院治疗期间，其子女或者其他负有赡养、扶养义务的人员需要进行照料护理的，鼓励用人单位提供时间、工作安排等方面的便利和支持。老年人患病住院期间，子女每年享受累计不少于五天的带薪护理假。
数量下限 · 「不少于五天」
-/
def check_0b0128ef2a8e_21 := floorMet 5
theorem rule_0b0128ef2a8e_21 (actual : Nat) : check_0b0128ef2a8e_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_0b0128ef2a8e_21 4, check_0b0128ef2a8e_21 5, check_0b0128ef2a8e_21 6) = (false, true, true) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第二十八条　养老机构提供养老服务应当履行下列职责：
（一）建立入住评估制度，按照国家和省有关标准对入住老年人进行评估，并根据评估结果确定照料护理等级；
（二）与收住老年人或者其代理人签订养老服务协议，建立老年人健康档案，档案的保管期限自老年人离开养老机构之日起不少于三十年；
（三）建立健全内部管理制度，明确服务规范和工作流程；
（四）建立健全信息公开制度，将养老机构的名称、地址、联系方式、服务内容、服务方式、床位数量、收费项目和标准、管理制度等向社会公开；
（五）配备与运营规模相适应的管理人员和专业技术人员，按照相关强制性标准和服务合同约定，为收住老年人提供与其照料护理等级匹配的集中食宿、生活照料、文体娱乐、康复护理、精神慰藉等养老服务；
（六）国家和省、市规定的其他职责。
养老机构工作人员应当恪守职业精神，遵守行业规范，不得歧视、侮辱、虐待、遗弃老年人，不得有其他侵害老年人合法权益的行为。
数量下限 · 「不少于三十年」
-/
def check_0b0128ef2a8e_28 := floorMet 30
theorem rule_0b0128ef2a8e_28 (actual : Nat) : check_0b0128ef2a8e_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0b0128ef2a8e_28 29, check_0b0128ef2a8e_28 30, check_0b0128ef2a8e_28 31) = (false, true, true) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第三十一条　养老机构暂停、终止服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知收住老年人或者其代理人，并书面告知原备案民政部门。
需要安置老年人的，养老机构应当与收住老年人或者其代理人协商确定安置事宜并制定书面安置方案，并将有关情况告知民政部门。民政部门应当全程监管养老机构落实安置方案，并为其妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_0b0128ef2a8e_31 := leadDifference 60
theorem rule_0b0128ef2a8e_31 (actual : Nat) : check_0b0128ef2a8e_31 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_0b0128ef2a8e_31 59, check_0b0128ef2a8e_31 60, check_0b0128ef2a8e_31 61) = (-1, 0, 1) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第二十二条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_87603b381bc0_22 := floorMet 30
theorem rule_87603b381bc0_22 (actual : Nat) : check_87603b381bc0_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_87603b381bc0_22 29, check_87603b381bc0_22 30, check_87603b381bc0_22 31) = (false, true, true) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第二十九条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_87603b381bc0_29 := moreThanHalf
theorem rule_87603b381bc0_29 (total yes : Nat) :
    check_87603b381bc0_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_87603b381bc0_29 6 3, check_87603b381bc0_29 6 4, check_87603b381bc0_29 5 3, check_87603b381bc0_29 5 6, check_87603b381bc0_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第四十四条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会、基层立法联系点以及有关部门、组织、专家等方面征求意见。
数量下限 · 「不少于三十日」
-/
def check_87603b381bc0_44 := floorMet 30
theorem rule_87603b381bc0_44 (actual : Nat) : check_87603b381bc0_44 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_87603b381bc0_44 29, check_87603b381bc0_44 30, check_87603b381bc0_44 31) = (false, true, true) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第四十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_87603b381bc0_48 := moreThanHalf
theorem rule_87603b381bc0_48 (total yes : Nat) :
    check_87603b381bc0_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_87603b381bc0_48 6 3, check_87603b381bc0_48 6 4, check_87603b381bc0_48 5 3, check_87603b381bc0_48 5 6, check_87603b381bc0_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第五十六条　法制工作委员会拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
常务委员会会议审议后，由法制委员会根据审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《南通市人民代表大会常务委员会公报》、南通人大网和《南通日报》上刊载。
过半数 · 「过半数」
-/
def check_87603b381bc0_56 := moreThanHalf
theorem rule_87603b381bc0_56 (total yes : Nat) :
    check_87603b381bc0_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_87603b381bc0_56 6 3, check_87603b381bc0_56 6 4, check_87603b381bc0_56 5 3, check_87603b381bc0_56 5 6, check_87603b381bc0_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第五十八条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关和批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_87603b381bc0_58 := floorMet 30
theorem rule_87603b381bc0_58 (actual : Nat) : check_87603b381bc0_58 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_87603b381bc0_58 29, check_87603b381bc0_58 30, check_87603b381bc0_58 31) = (false, true, true) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第五十二条　在道路临时停车泊位停车的，应当按照规定时段停放。
在免费道路临时停车泊位持续停车不得超过四十八小时。
在免费公共停车场持续停车不得超过二十日。
数量上限 · 「不得超过四十八小时」
-/
def check_ce0b4a0c23b1_52 := ceilingMet 48
theorem rule_ce0b4a0c23b1_52 (actual : Nat) : check_ce0b4a0c23b1_52 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_ce0b4a0c23b1_52 47, check_ce0b4a0c23b1_52 48, check_ce0b4a0c23b1_52 49) = (true, true, false) := by decide

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文
第十九条　对利用财政性资金设立的科研机构、高等学校接受企业、其他组织委托项目形成的职务科技成果，合同双方可以自主约定成果归属、使用和收益分配等事项；职务科技成果归科研机构、高等学校所有的，可以按照国家有关规定赋予成果完成人（团队）所有权或者长期使用权。但可能危害国家安全、损害国家利益或者重大社会公共利益的除外。
利用财政性资金设立的科研机构和高等学校，职务科技成果转化获得的收益用于奖励研发团队的比例不低于百分之七十。
比例下限 · 「不低于百分之七十」
-/
def check_84f95c50e780_19 := fractionMin 70 100
theorem rule_84f95c50e780_19 (total part : Nat) :
    check_84f95c50e780_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_84f95c50e780_19 100 69, check_84f95c50e780_19 100 70, check_84f95c50e780_19 100 71, check_84f95c50e780_19 0 0, check_84f95c50e780_19 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
