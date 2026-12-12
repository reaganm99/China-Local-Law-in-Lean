import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第二十二条　申请登记的事项记载于不动产登记簿前，全体申请人提出撤回登记申请的，登记机构应当将登记申请书以及相关材料退还申请人。部分申请人申请撤回的，不动产登记机构应当暂缓办理，办理期限不受本条例第二十九条规定的期限限制；除因司法查封等法律规定限制登记的情形以外，办理期限最长不得超过三十个工作日。 
数量上限 · 「最长不得超过三十个工作日」
-/
def check_4b6702646b86_22 := ceilingMet 30
theorem rule_4b6702646b86_22 (actual : Nat) : check_4b6702646b86_22 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_4b6702646b86_22 29, check_4b6702646b86_22 30, check_4b6702646b86_22 31) = (true, true, false) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第二十八条　有下列情形之一的，不动产登记机构应当在登记事项记载于登记簿前进行公告，但涉及国家秘密的除外： 
（一）政府组织的集体土地所有权登记； 
（二）宅基地使用权及房屋所有权，集体建设用地使用权及建筑物、构筑物所有权，土地承包经营权等不动产权利的首次登记；
（三）依职权更正、注销登记； 
（四）转让不动产的单位已注销，并且无权利义务承继人，受让方申请登记的； 
（五）转让不动产的自然人死亡，并且无权利义务承继人，受让方申请登记的； 
（六）申请不动产继承、受遗赠登记未提交生效法律文书或者公证书； 
（七）法律、行政法规规定的其他情形。 
公告应当在不动产登记机构门户网站以及不动产所在地等指定场所发布，公告期限不少于十五个工作日，前款第五项、第六项公告期限不少于六十日。公告期满无异议或者异议不成立的，不动产登记机构应当及时记载于不动产登记簿。 
数量下限 · 「不少于十五个工作日」
-/
def check_4b6702646b86_28 := floorMet 15
theorem rule_4b6702646b86_28 (actual : Nat) : check_4b6702646b86_28 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_4b6702646b86_28 14, check_4b6702646b86_28 15, check_4b6702646b86_28 16) = (false, true, true) := by decide

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文
第四十二条　负有编制部门预算职责的部门应当统筹制定本部门面向中小企业采购的具体方案，预留政府采购份额专门面向中小企业采购，并在年度政府预算中列示。
采购限额标准以上，两百万元以下的货物和服务采购项目、四百万元以下的工程采购项目，适宜由中小企业提供的，采购人应当专门面向中小企业采购。
本条第二款规定以外的政府采购项目，向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
比例下限 · 「不低于百分之六十」
-/
def check_9d2013bf8d66_42 := fractionMin 60 100
theorem rule_9d2013bf8d66_42 (total part : Nat) :
    check_9d2013bf8d66_42 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9d2013bf8d66_42 100 59, check_9d2013bf8d66_42 100 60, check_9d2013bf8d66_42 100 61, check_9d2013bf8d66_42 0 0, check_9d2013bf8d66_42 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文
第三十七条　人力资源服务机构不得有下列行为：
（一）发布虚假招聘信息，或者发布的信息包含歧视性内容；
（二）伪造、变造、转让人力资源服务许可证；
（三）超出核准的业务范围经营；
（四）为无合法证照的用人单位、无合法身份证件的求职者提供职业中介服务；
（五）采取欺诈、暴力、胁迫或者其他不正当手段开展人力资源服务；
（六）以开展服务为名牟取不正当利益；
（七）非法介绍未满十六周岁的未成年人就业；
（八）介绍求职者从事法律、法规禁止从事的职业；
（九）介绍用人单位或者求职者从事违法活动；
（十）扣押求职者的居民身份证等证件，或者向求职者收取押金；
（十一）违反规定收取服务费；
（十二）泄露、违法使用在业务活动中收集或者知悉的国家秘密、工作秘密、商业秘密和个人信息；
（十三）其他违反法律、法规规定的行为。
经营性人力资源服务机构应当公平竞争，不得扰乱人力资源市场价格秩序，不得采取垄断、不正当竞争等手段开展服务活动。
未满周岁 · 「未满十六周岁」
-/
def check_4ca68e2d3199_37 := younger 16
theorem rule_4ca68e2d3199_37 (actual : Nat) : check_4ca68e2d3199_37 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_4ca68e2d3199_37 15, check_4ca68e2d3199_37 16, check_4ca68e2d3199_37 17) = (true, false, false) := by decide

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文
第二十四条　依法办理结婚登记的夫妻，在享受国家规定婚假的基础上，延长婚假十天。
符合本条例规定生育子女的夫妻，女方在享受国家规定产假的基础上，延长产假不少于三十天，男方享受护理假不少于十五天。推动实行父母育儿假制度。产假、护理假和育儿假的具体实施办法，由省人民政府制定。
前两款规定的假期视为出勤，在规定假期内照发工资，不影响福利待遇，国家法定休假日不计入前两款规定的假期。
用人单位根据具体情况，可以给予其他优惠待遇。
数量下限 · 「不少于三十天」
-/
def check_eb2e8e50a99c_24 := floorMet 30
theorem rule_eb2e8e50a99c_24 (actual : Nat) : check_eb2e8e50a99c_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_eb2e8e50a99c_24 29, check_eb2e8e50a99c_24 30, check_eb2e8e50a99c_24 31) = (false, true, true) := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文
第二十条　承办单位应当自代表建议、批评和意见交办之日起三个月内答复代表；确实不能按期答复的，应当向交办机关说明情况，但答复期限最长不得超过六个月。
数量上限 · 「最长不得超过六个月」
-/
def check_dc69ed600c13_20 := ceilingMet 6
theorem rule_dc69ed600c13_20 (actual : Nat) : check_dc69ed600c13_20 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_dc69ed600c13_20 5, check_dc69ed600c13_20 6, check_dc69ed600c13_20 7) = (true, true, false) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第十条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_4ed353778875_10 := moreThanHalf
theorem rule_4ed353778875_10 (total yes : Nat) :
    check_4ed353778875_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4ed353778875_10 6 3, check_4ed353778875_10 6 4, check_4ed353778875_10 5 3, check_4ed353778875_10 5 6, check_4ed353778875_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第五十二条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_4ed353778875_52 := moreThanHalf
theorem rule_4ed353778875_52 (total yes : Nat) :
    check_4ed353778875_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4ed353778875_52 6 3, check_4ed353778875_52 6 4, check_4ed353778875_52 5 3, check_4ed353778875_52 5 6, check_4ed353778875_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第五十五条　本省选出的全国人民代表大会代表，可以向常务委员会书面提出辞去代表职务的请求。常务委员会接受其辞去代表职务，采用第五十一条的表决方式，经常务委员会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4ed353778875_55 := moreThanHalf
theorem rule_4ed353778875_55 (total yes : Nat) :
    check_4ed353778875_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4ed353778875_55 6 3, check_4ed353778875_55 6 4, check_4ed353778875_55 5 3, check_4ed353778875_55 5 6, check_4ed353778875_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第五十六条　主任会议或者常务委员会五分之一以上组成人员联名，可以向常务委员会提出对由本省选出的全国人民代表大会代表的罢免案。罢免案应当写明罢免理由。
罢免案经常务委员会会议审议后，由主任会议提请常务委员会全体会议表决。表决罢免案采用无记名的方式，经常务委员会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4ed353778875_56 := moreThanHalf
theorem rule_4ed353778875_56 (total yes : Nat) :
    check_4ed353778875_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4ed353778875_56 6 3, check_4ed353778875_56 6 4, check_4ed353778875_56 5 3, check_4ed353778875_56 5 6, check_4ed353778875_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第七条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_294b2a91c307_7 := fractionMin 2 3
theorem rule_294b2a91c307_7 (total part : Nat) :
    check_294b2a91c307_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_294b2a91c307_7 3 1, check_294b2a91c307_7 3 2, check_294b2a91c307_7 3 3, check_294b2a91c307_7 0 0, check_294b2a91c307_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第十三条　省人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和其他准备事项的决定。预备会议选举主席团和秘书长、通过有关事项的决定，由全体代表的过半数通过。
预备会议由省人民代表大会常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
过半数 · 「过半数」
-/
def check_294b2a91c307_13 := moreThanHalf
theorem rule_294b2a91c307_13 (total yes : Nat) :
    check_294b2a91c307_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_294b2a91c307_13 6 3, check_294b2a91c307_13 6 4, check_294b2a91c307_13 5 3, check_294b2a91c307_13 5 6, check_294b2a91c307_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第十五条　省人民代表大会会议由主席团主持。
主席团会议应当有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_294b2a91c307_15 := moreThanHalf
theorem rule_294b2a91c307_15 (total yes : Nat) :
    check_294b2a91c307_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_294b2a91c307_15 6 3, check_294b2a91c307_15 6 4, check_294b2a91c307_15 5 3, check_294b2a91c307_15 5 6, check_294b2a91c307_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第三十二条　拟向省人民代表大会提出的法规案，在省人民代表大会闭会期间，可以先向省人民代表大会常务委员会提出，经常务委员会按照有关程序审议后，决定提请省人民代表大会审议。
省人民代表大会常务委员会对准备提请省人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_294b2a91c307_32 := floorMet 30
theorem rule_294b2a91c307_32 (actual : Nat) : check_294b2a91c307_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_294b2a91c307_32 29, check_294b2a91c307_32 30, check_294b2a91c307_32 31) = (false, true, true) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第四十五条　提名、推荐的候选人数符合规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，进行选举；超过规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，依照有关法律规定进行预选，确定正式候选人名单，进行选举。
省人民代表大会换届选举省级国家机关领导人员、选举本省出席全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_294b2a91c307_45 := floorMet 2
theorem rule_294b2a91c307_45 (actual : Nat) : check_294b2a91c307_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_294b2a91c307_45 1, check_294b2a91c307_45 2, check_294b2a91c307_45 3) = (false, true, true) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文
第六十五条　大会全体会议表决议案、决议、决定、办法，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_294b2a91c307_65 := moreThanHalf
theorem rule_294b2a91c307_65 (total yes : Nat) :
    check_294b2a91c307_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_294b2a91c307_65 6 3, check_294b2a91c307_65 6 4, check_294b2a91c307_65 5 3, check_294b2a91c307_65 5 6, check_294b2a91c307_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第十二条　治安保卫重点单位和单位治安保卫重要部位应当按照相关法律、法规和国家标准、行业标准、地方标准以及国家、省有关规范，设置安全防范措施。
没有相关标准、规范的，单位应当对治安保卫重要部位确定治安保卫工作责任人员，根据安全防范需要设置必要的视频监控系统、入侵报警系统、紧急报警装置、实体防护装置或者其他安全技术防范设施，实施重点保护。
安全技术防范系统工程建设及其使用的产品和设备应当符合法律、法规以及有关技术标准、规范和规定的要求；视频监控应当能够清晰分辨人和物的外表特征，视频图像信息保存时间不少于三十日，被确定为防范恐怖袭击的重点目标的管理单位采集的视频图像信息保存期限不少于九十日；视频监控、入侵探测、紧急报警装置应当按照规定和需求与公安机关联网，或者与单位监控室、值班室相联。
数量下限 · 「不少于三十日」
-/
def check_dfb792b14ae0_12 := floorMet 30
theorem rule_dfb792b14ae0_12 (actual : Nat) : check_dfb792b14ae0_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfb792b14ae0_12 29, check_dfb792b14ae0_12 30, check_dfb792b14ae0_12 31) = (false, true, true) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第十八条　治安保卫管理人员在单位领导和公安机关业务指导下，从事本单位内部治安保卫管理工作。单位治安保卫管理人员应当年满十八周岁，身心健康、品行良好，具有相应的治安保卫知识。
年满周岁 · 「年满十八周岁」
-/
def check_dfb792b14ae0_18 := floorMet 18
theorem rule_dfb792b14ae0_18 (actual : Nat) : check_dfb792b14ae0_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dfb792b14ae0_18 17, check_dfb792b14ae0_18 18, check_dfb792b14ae0_18 19) = (false, true, true) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二十七条　单位违反本条例规定，公安机关责令限期整改的，整改期限不超过六十日。单位在整改期间应当采取必要的防范措施。
数量上限 · 「不超过六十日」
-/
def check_dfb792b14ae0_27 := ceilingMet 60
theorem rule_dfb792b14ae0_27 (actual : Nat) : check_dfb792b14ae0_27 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_dfb792b14ae0_27 59, check_dfb792b14ae0_27 60, check_dfb792b14ae0_27 61) = (true, true, false) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二十八条　单位认为有正当理由不能在整改期限内整改完毕的，应当在整改期限届满前向发出整改通知书的公安机关提出书面延期整改申请。公安机关应当对延期申请进行审查，在三个工作日内作出是否同意延期的决定。延期整改期限不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_dfb792b14ae0_28 := ceilingMet 30
theorem rule_dfb792b14ae0_28 (actual : Nat) : check_dfb792b14ae0_28 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_dfb792b14ae0_28 29, check_dfb792b14ae0_28 30, check_dfb792b14ae0_28 31) = (true, true, false) := by decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文
第九条　职工代表大会的代表名额，按照下列规定确定：
（一）职工不足一百人的企业召开职工代表大会的，代表名额不得少于三十名；
（二）职工一百人以上一千人以下的企业，代表名额以四十名为基数，职工每超过一百人，代表名额增加七名；
（三）职工一千人以上五千人以下的企业，代表名额以一百名为基数，职工每超过一千人，代表名额增加二十五名；
（四）职工超过五千人的企业，代表名额不得少于二百名。
在职工代表大会届期内，职工人数有明显变化的，代表名额应当按照前款规定作出调整，并由企业工会报上一级工会备案。
职工代表大会代表中，企业董事会成员、执行董事、中高级管理人员不得超过代表总名额的百分之二十。女代表比例应当与女职工人数所占比例相适应。劳务派遣用工较多的，职工代表中应该有劳务派遣工。
数量下限 · 「不得少于三十名」
-/
def check_ae37a3ab3520_9 := floorMet 30
theorem rule_ae37a3ab3520_9 (actual : Nat) : check_ae37a3ab3520_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ae37a3ab3520_9 29, check_ae37a3ab3520_9 30, check_ae37a3ab3520_9 31) = (false, true, true) := by decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文
第十三条　职工代表大会应当有三分之二以上的代表出席，才能举行。进行选举、作出决议和通过事项应当经全体代表的过半数通过。
本条例规定应当由职工代表大会通过的事项，应当采用无记名投票表决方式。
过半数 · 「过半数」
-/
def check_ae37a3ab3520_13 := moreThanHalf
theorem rule_ae37a3ab3520_13 (total yes : Nat) :
    check_ae37a3ab3520_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ae37a3ab3520_13 6 3, check_ae37a3ab3520_13 6 4, check_ae37a3ab3520_13 5 3, check_ae37a3ab3520_13 5 6, check_ae37a3ab3520_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第四十五条　全面推行工程建设项目分级分类管理，在确保安全前提下，对社会投资的小型低风险新建、改扩建项目，由政府部门发布统一的企业开工条件，企业取得用地、满足开工条件后作出相关承诺，政府部门直接发放相关证书，项目即可开工。推进工程建设项目审批管理系统与投资审批、规划、消防等管理系统数据实时共享，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
对重大工程建设项目中不影响安全和公共利益的非关键要件，在审批流程中探索试行“容缺后补”机制，允许市场主体在竣工验收备案前补齐相关材料。对社会投资的低风险工程建设项目，建设工程规划许可和施工许可可以合并办理，从立项到不动产登记全流程审批时间不超过十五个工作日。
数量上限 · 「不超过十五个工作日」
-/
def check_db1269d466ad_45 := ceilingMet 15
theorem rule_db1269d466ad_45 (actual : Nat) : check_db1269d466ad_45 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_db1269d466ad_45 14, check_db1269d466ad_45 15, check_db1269d466ad_45 16) = (true, true, false) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第六十七条　制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件，应当充分听取市场主体、行业协会商会、消费者等方面的意见，除依法需要保密的外，应当向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
涉及市场主体的规范性文件和政策出台后，除依法需要保密的外，应当及时向社会公布，并同步进行宣传解读。建立完善涉及市场主体的改革措施及时公开和推送制度。健全完善涉及市场主体规范性文件和政策评估调整机制。
数量下限 · 「不少于三十日」
-/
def check_db1269d466ad_67 := floorMet 30
theorem rule_db1269d466ad_67 (actual : Nat) : check_db1269d466ad_67 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_db1269d466ad_67 29, check_db1269d466ad_67 30, check_db1269d466ad_67 31) = (false, true, true) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第七十一条　制定与市场主体生产经营活动密切相关的地方性法规、规章和规范性文件，应当为市场主体留出一般不少于三十日的适应调整期，涉及国家安全和公布后不立即施行将有碍施行的除外。
数量下限 · 「不少于三十日」
-/
def check_db1269d466ad_71 := floorMet 30
theorem rule_db1269d466ad_71 (actual : Nat) : check_db1269d466ad_71 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_db1269d466ad_71 29, check_db1269d466ad_71 30, check_db1269d466ad_71 31) = (false, true, true) := by decide

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文
第十九条　利用财政性资金设立的研究开发机构、高等学校等单位应当履行以下职责，促进本单位科技成果转化：
（一）加强对科技成果转化的管理、组织和协调，建立符合本单位特点的科技成果转化全流程管理制度，规范科技成果的登记、确权、转化方式、成果评估、知识产权保护、合同管理、转让履约、收益分配、异议处理等，并明确相关事项受理周期和重大事项集体决策程序；
（二）支持本单位人员转化科技成果；
（三）保障职务科技成果完成人和转化人获得奖励和报酬；
（四）依法向其主管部门提交科技成果转化年度报告；
（五）法律、法规规定的其他职责。
科技成果转化工作中涉及的重大事项，应当集体研究决策。制定科技成果转化管理制度应当充分听取本单位职工意见，按照本单位重大决策事项的相关规定审议通过，并在单位内公示，公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_dffa907e08c8_19 := floorMet 15
theorem rule_dffa907e08c8_19 (actual : Nat) : check_dffa907e08c8_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_dffa907e08c8_19 14, check_dffa907e08c8_19 15, check_dffa907e08c8_19 16) = (false, true, true) := by decide

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文
第二十八条　职务科技成果转化后，由科技成果完成单位对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。科技成果完成单位可以规定或者与科技人员约定奖励和报酬的方式、数额和时限。
科技成果完成单位未规定、也未与科技人员约定的，按照《中华人民共和国促进科技成果转化法》规定的标准，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬。其中，利用财政性资金设立的研究开发机构、高等学校等单位按照下列标准，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后，可以从开始盈利的年度起连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例。奖励期满后依据其他法律法规应当继续给予奖励或者报酬的，从其规定。
利用财政性资金设立的研究开发机构、高等学校等单位可以从科技成果转化净收入中提取不高于百分之三十的比例，用于研究开发、科技成果转化以及科研团队、技术转移机构建设等。
比例下限 · 「不低于百分之五」
-/
def check_dffa907e08c8_28 := fractionMin 5 100
theorem rule_dffa907e08c8_28 (total part : Nat) :
    check_dffa907e08c8_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_dffa907e08c8_28 100 4, check_dffa907e08c8_28 100 5, check_dffa907e08c8_28 100 6, check_dffa907e08c8_28 0 0, check_dffa907e08c8_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第二十四条　信访人可以通过网络、书信、传真、电话、走访等形式提出信访事项。
倡导信访人通过国家机关设立的网络信访受理平台提出信访事项。
以走访方式提出信访事项的，应当凭本人有效身份证明，到有权处理信访事项的本级或者上一级国家机关设立或者指定的接待场所提出。
就同一事项集体走访的，应当推选代表，代表人数不得超过五人。
数量上限 · 「不得超过五人」
-/
def check_b6b5b679d27a_24 := ceilingMet 5
theorem rule_b6b5b679d27a_24 (actual : Nat) : check_b6b5b679d27a_24 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_b6b5b679d27a_24 4, check_b6b5b679d27a_24 5, check_b6b5b679d27a_24 6) = (true, true, false) := by decide

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文
第七条　凡居住在本省行政区域内的公民，男性十一至六十周岁，女性十一至五十五周岁，除丧失劳动能力者外，均应当参加义务植树活动。
年满十八周岁的适龄公民每人每年应当义务植树三至五棵，或者通过抚育管护、自然保护、认种认养、设施修建、捐资捐物、志愿服务等形式完成相应的植树义务。
对十一至十七周岁的青少年，应当就近安排参加力所能及的义务植树活动。
年满周岁 · 「年满十八周岁」
-/
def check_b451e5b27fff_7 := floorMet 18
theorem rule_b451e5b27fff_7 (actual : Nat) : check_b451e5b27fff_7 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b451e5b27fff_7 17, check_b451e5b27fff_7 18, check_b451e5b27fff_7 19) = (false, true, true) := by decide

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文
第十六条　年满十八周岁的适龄公民，无故不履行植树义务的，由所在单位给予批评教育，并令其限期补植。
单位未按规定完成义务植树任务的，由绿化委员会或乡（镇）人民政府责令其限期完成，逾期未完成的，给予通报批评。
年满周岁 · 「年满十八周岁」
-/
def check_b451e5b27fff_16 := floorMet 18
theorem rule_b451e5b27fff_16 (actual : Nat) : check_b451e5b27fff_16 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b451e5b27fff_16 17, check_b451e5b27fff_16 18, check_b451e5b27fff_16 19) = (false, true, true) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第十四条　公共交通经营者应当在公安机关指导下，制定防范和应对处置治安突发事件的预案，防范恐怖袭击重点目标的管理单位还应当制定防范和应对处置恐怖活动的预案，每年开展不少于一次应急演练。
数量下限 · 「不少于一次」
-/
def check_fc8eb89f6135_14 := floorMet 1
theorem rule_fc8eb89f6135_14 (actual : Nat) : check_fc8eb89f6135_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fc8eb89f6135_14 0, check_fc8eb89f6135_14 1, check_fc8eb89f6135_14 2) = (false, true, true) := by decide

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文
第二十七条　公共图书馆应当固定开放时间，每周开放时间应当符合下列要求：
（一）省级公共图书馆不少于七十小时；
（二）市级公共图书馆不少于六十四小时；
（三）县级公共图书馆不少于五十六小时；
（四）少年儿童图书馆和公共图书馆开设的少年儿童阅览区（室）不少于四十小时，在寒暑假期间可以适当延长开放时间。
公共图书馆在公休日应当开放，在国家法定节假日应当有开放时间，开放时段可以根据实际确定、调整，并提前向社会公布。
鼓励有条件的公共图书馆根据社会公众需求提供延时服务、错时服务和特定时间服务。
数量下限 · 「不少于七十小时」
-/
def check_4e288de2f90d_27 := floorMet 70
theorem rule_4e288de2f90d_27 (actual : Nat) : check_4e288de2f90d_27 actual = true ↔ 70 - actual = 0 :=
  floor_gap 70 actual
example : (check_4e288de2f90d_27 69, check_4e288de2f90d_27 70, check_4e288de2f90d_27 71) = (false, true, true) := by decide

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文
第三十条　公共文化设施应当根据其功能和特点向公众开放，其服务内容和开放时间应当公示。开放时间不得少于国家规定的最少时限。因特殊原因需要改变公共文化服务事项或者临时停止开放的，应当提前七日向社会公布。
提前量 · 「提前七日」
-/
def check_17f09cc88a5e_30 := leadDifference 7
theorem rule_17f09cc88a5e_30 (actual : Nat) : check_17f09cc88a5e_30 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_17f09cc88a5e_30 6, check_17f09cc88a5e_30 7, check_17f09cc88a5e_30 8) = (-1, 0, 1) := by decide

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文
第五十六条　公共文化设施管理单位违反本条例第三十一条规定，利用公共文化设施开展与其功能、用途不相适应的活动的，由文化等有关部门责令限期改正，没收违法所得；违法所得五千元以下的，可以处一万元以下罚款；违法所得五千元以上的，并处违法所得二倍以上五倍以下罚款；对负有责任的主管人员和其他直接责任人员，依法给予行政处分。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_17f09cc88a5e_56 := scaledBand 2 5
theorem rule_17f09cc88a5e_56 (base paid : Nat) :
    check_17f09cc88a5e_56 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_17f09cc88a5e_56 101 201, check_17f09cc88a5e_56 101 202, check_17f09cc88a5e_56 101 505, check_17f09cc88a5e_56 101 506, check_17f09cc88a5e_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文
第二十条　公证机构对申请公证的事项以及当事人提供的证明材料有疑义，按照办证规则需要核实有关情况的，应当在一个月内予以核实或者委托异地公证机构代为核实。因特殊情况不能按期完成的，经公证机构负责人批准，可以延长核实期限，并应当将延长期限的理由告知申请人。延长期限最长不得超过二个月。
数量上限 · 「最长不得超过二个月」
-/
def check_0b7b3c3720a4_20 := ceilingMet 2
theorem rule_0b7b3c3720a4_20 (actual : Nat) : check_0b7b3c3720a4_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_0b7b3c3720a4_20 1, check_0b7b3c3720a4_20 2, check_0b7b3c3720a4_20 3) = (true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第三十五条　新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离应当符合下列标准，并尽可能在公路一侧建设：
（一）国道、省道不少于五十米；
（二）县道、乡道不少于二十米。
数量下限 · 「不少于五十米」
-/
def check_e1ae4f51926f_35 := floorMet 50
theorem rule_e1ae4f51926f_35 (actual : Nat) : check_e1ae4f51926f_35 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_e1ae4f51926f_35 49, check_e1ae4f51926f_35 50, check_e1ae4f51926f_35 51) = (false, true, true) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第三十八条　在公路上增设平交道口应当严格控制。确需增设或者改造平交道口的，应当按照管理权限报经相应的交通运输主管部门和公安机关批准。属于经营性公路的，还应当征求公路经营企业的意见。
增设或者改造平交道口，应当满足行车视距要求，按照批准的设计图纸和公路工程技术标准修建。与公路搭接的道路不少于一百米的路面应当采取硬化措施。
县（市、区）人民政府应当组织交通运输、公安等部门和有关乡镇人民政府（街道办事处）开展平交道口安全治理，对不符合设置间距要求的平交道口，逐步归并减少；对交通事故多发的平交道口，加强道路交通安全管理，完善标志、标线，设置信号灯、示警桩、减速装置等设施，必要时予以改造或者关闭。
数量下限 · 「不少于一百米」
-/
def check_e1ae4f51926f_38 := floorMet 100
theorem rule_e1ae4f51926f_38 (actual : Nat) : check_e1ae4f51926f_38 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_e1ae4f51926f_38 99, check_e1ae4f51926f_38 100, check_e1ae4f51926f_38 101) = (false, true, true) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第四十七条　交通运输主管部门会同公安机关按照国家和省有关规划建设固定超限检测站点、设置动态检测监控设施，对货运车辆进行超限超载检测。启用动态检测监控设施应当提前十五日向社会公告，并在来车方向至少二百米处设置提示标志。
对动态检测监控设施记录的超限超载事实和检测确定的质量、外廓尺寸等，经查证属实，可以作为处理的依据。
数量下限 · 「至少二百米」
-/
def check_e1ae4f51926f_47 := floorMet 200
theorem rule_e1ae4f51926f_47 (actual : Nat) : check_e1ae4f51926f_47 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_e1ae4f51926f_47 199, check_e1ae4f51926f_47 200, check_e1ae4f51926f_47 201) = (false, true, true) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第五十八条　还贷性收费公路的收费期限，由省人民政府依照国务院交通运输主管部门的规定，按照收费还清贷款和有偿筹资本息的原则确定，最长不超过十五年。经营性收费公路的收费经营期限，应当以投资预测回收期加合理年限盈利期确定，最长不超过二十五年。
因收费公路里程、规模发生变化，需要调整收费期限、标准的，应当按照本条例第五十六条第二款规定办理批准手续。
收费公路收费期满或者因收费站点撤并，公路收费单位应当及时拆除收费站及其附属设施，不得继续收取车辆通行费。
数量上限 · 「不超过十五年」
-/
def check_e1ae4f51926f_58 := ceilingMet 15
theorem rule_e1ae4f51926f_58 (actual : Nat) : check_e1ae4f51926f_58 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_e1ae4f51926f_58 14, check_e1ae4f51926f_58 15, check_e1ae4f51926f_58 16) = (true, true, false) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第四十八条　养老机构暂停、终止服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知入住的老年人或者其代理人，并书面告知民政部门。老年人需要安置的，养老机构应当与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助，并全程监管。
提前量 · 「提前六十日」
-/
def check_56e31841522b_48 := leadDifference 60
theorem rule_56e31841522b_48 (actual : Nat) : check_56e31841522b_48 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_56e31841522b_48 59, check_56e31841522b_48 60, check_56e31841522b_48 61) = (-1, 0, 1) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第九条　农业机械生产者应当建立健全质量保障控制体系，按照农业机械安全技术标准组织生产，在农业机械危险部位设置安全防护装置。
农业机械生产者应当对产品进行检验。经检验合格的，应当附产品合格证、使用说明书和标注安全警示标志。产品经检验合格方可出厂销售。
农业机械生产者应当建立产品出厂记录制度，出厂记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_911b9463b56c_9 := floorMet 3
theorem rule_911b9463b56c_9 (actual : Nat) : check_911b9463b56c_9 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_911b9463b56c_9 2, check_911b9463b56c_9 3, check_911b9463b56c_9 4) = (false, true, true) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第十条　农业机械销售者应当查验产品合格证等证明文件或者认证标志。
农业机械销售者应当向购买者当面交验、试机，介绍产品使用方法和维护保养知识，说明安全注意事项，开具销售发票，提供产品合格证和使用说明书。
农业机械销售者应当建立销售记录制度，销售记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_911b9463b56c_10 := floorMet 3
theorem rule_911b9463b56c_10 (actual : Nat) : check_911b9463b56c_10 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_911b9463b56c_10 2, check_911b9463b56c_10 3, check_911b9463b56c_10 4) = (false, true, true) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第十四条　从事农业机械维修经营应当符合国家规定的条件，取得相应的农业机械维修技术合格证书，并依法办理工商登记手续。
农业机械维修经营者应当遵守相关的安全技术标准和维修质量保证期的规定，在核准的维修等级范围内开展业务，保证维修质量；发现维修的农业机械存在其他安全隐患的，应当告知送修人。
农业机械维修经营者应当填写维修记录，维修记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_911b9463b56c_14 := floorMet 3
theorem rule_911b9463b56c_14 (actual : Nat) : check_911b9463b56c_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_911b9463b56c_14 2, check_911b9463b56c_14 3, check_911b9463b56c_14 4) = (false, true, true) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第二十三条　拖拉机、联合收割机操作证件有效期为六年；有效期满，操作人员可以向原发证机关申请续展。未满十八周岁的，不得操作拖拉机、联合收割机。操作人员年满七十周岁的，原发证机关应当注销其操作证件。
未满周岁 · 「未满十八周岁」
-/
def check_911b9463b56c_23 := younger 18
theorem rule_911b9463b56c_23 (actual : Nat) : check_911b9463b56c_23 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_911b9463b56c_23 17, check_911b9463b56c_23 18, check_911b9463b56c_23 19) = (true, false, false) := by decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文
第四十二条　违反本条例第三十一条规定，销售利用残次零配件或者报废农业机械的发动机、方向机、变速箱、前后桥、车架等部件拼装农业机械的，由市场监督管理部门责令改正，没收违法所得和违法销售的农业机械，并处违法产品货值金额一倍以上三倍以下罚款；情节严重的，吊销营业执照。
农业机械维修经营者违反本条例第三十一条规定，使用不符合农业机械安全技术标准的配件维修农业机械，或者拼装改装农业机械整机，或者承揽维修已经达到报废条件的农业机械的，由农业机械管理部门责令改正，没收违法所得，并处违法经营额一倍以上二倍以下罚款；拒不改正的，处违法金营额二倍以上五倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6b293e4f4efd_42 := scaledBand 1 3
theorem rule_6b293e4f4efd_42 (base paid : Nat) :
    check_6b293e4f4efd_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6b293e4f4efd_42 101 100, check_6b293e4f4efd_42 101 101, check_6b293e4f4efd_42 101 303, check_6b293e4f4efd_42 101 304, check_6b293e4f4efd_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文
第十六条　集体经济组织依法预留的机动地、通过依法开垦等方式增加的土地、发包方依法收回和承包方依法、自愿交回的土地，应当用于调整承包土地或者发包给新增人口。
前款所列土地尚未用于调整承包土地或者发包给新增人口的，由集体经济组织采取招标、公开协商等方式发包，承包期不得超过三年。其经营、收益及收益使用情况，应当每年向本集体经济组织成员公布一次。
数量上限 · 「不得超过三年」
-/
def check_39d80c234802_16 := ceilingMet 3
theorem rule_39d80c234802_16 (actual : Nat) : check_39d80c234802_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_39d80c234802_16 2, check_39d80c234802_16 3, check_39d80c234802_16 4) = (true, true, false) := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第十二条　成员（代表）大会会议每年召开一次，由理事会召集，理事长主持。经十分之一以上的成员（代表）、三分之一以上的理事或者监事会提议，应当召开成员（代表）大会临时会议。
成员大会会议有全体成员二分之一以上参加方可举行，成员代表大会会议有全体代表三分之二以上参加方可举行。
成员（代表）大会会议修改章程、决定农村集体经济组织合并、分立、解散以及表决章程规定的重大事项，应当由参加人数三分之二以上通过；表决其他事项，应当由参加人数二分之一以上通过。成员（代表）大会会议表决实行一人一票制。
比例下限 · 「十分之一以上」
-/
def check_59d375b99fa9_12 := fractionMin 1 10
theorem rule_59d375b99fa9_12 (total part : Nat) :
    check_59d375b99fa9_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_59d375b99fa9_12 10 0, check_59d375b99fa9_12 10 1, check_59d375b99fa9_12 10 2, check_59d375b99fa9_12 0 0, check_59d375b99fa9_12 10 11) =
    (false, true, true, false, false) := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第三十四条　农村集体资产评估应当委托具有资质的资产评估机构进行。对金额较小的农村集体资产评估，可以适当简化标准和程序，具体办法由县级农村集体资产主管部门制定。
农村集体资产评估结果应当向本集体经济组织成员公示，公示时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_59d375b99fa9_34 := floorMet 15
theorem rule_59d375b99fa9_34 (actual : Nat) : check_59d375b99fa9_34 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_59d375b99fa9_34 14, check_59d375b99fa9_34 15, check_59d375b99fa9_34 16) = (false, true, true) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第二十七条　拟向省人民代表大会提出的地方性法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请省人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求省人民代表大会代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
常务委员会对拟提请省人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_b6c8d2f959a6_27 := floorMet 30
theorem rule_b6c8d2f959a6_27 (actual : Nat) : check_b6c8d2f959a6_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b6c8d2f959a6_27 29, check_b6c8d2f959a6_27 30, check_b6c8d2f959a6_27 31) = (false, true, true) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第三十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b6c8d2f959a6_35 := moreThanHalf
theorem rule_b6c8d2f959a6_35 (total yes : Nat) :
    check_b6c8d2f959a6_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6c8d2f959a6_35 6 3, check_b6c8d2f959a6_35 6 4, check_b6c8d2f959a6_35 5 3, check_b6c8d2f959a6_35 5 6, check_b6c8d2f959a6_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第五十二条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送相关领域的省人民代表大会代表、设区的市人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等方面征求意见。
各机关、组织和公民等方面提出的意见送法制工作委员会，由法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_b6c8d2f959a6_52 := floorMet 30
theorem rule_b6c8d2f959a6_52 (actual : Nat) : check_b6c8d2f959a6_52 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b6c8d2f959a6_52 29, check_b6c8d2f959a6_52 30, check_b6c8d2f959a6_52 31) = (false, true, true) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第五十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b6c8d2f959a6_56 := moreThanHalf
theorem rule_b6c8d2f959a6_56 (total yes : Nat) :
    check_b6c8d2f959a6_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6c8d2f959a6_56 6 3, check_b6c8d2f959a6_56 6 4, check_b6c8d2f959a6_56 5 3, check_b6c8d2f959a6_56 5 6, check_b6c8d2f959a6_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第七十三条　省人民政府、省监察委员会、省高级人民法院、省人民检察院、专门委员会、常务委员会工作机构以及设区的市人民代表大会常务委员会，可以向省人民代表大会常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《江苏省人民代表大会常务委员会公报》、江苏人大网和《新华日报》上刊载。
过半数 · 「过半数」
-/
def check_b6c8d2f959a6_73 := moreThanHalf
theorem rule_b6c8d2f959a6_73 (total yes : Nat) :
    check_b6c8d2f959a6_73 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6c8d2f959a6_73 6 3, check_b6c8d2f959a6_73 6 4, check_b6c8d2f959a6_73 5 3, check_b6c8d2f959a6_73 5 6, check_b6c8d2f959a6_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第八十条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期；设区的市地方性法规的题注还应当载明批准机关、批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_b6c8d2f959a6_80 := floorMet 30
theorem rule_b6c8d2f959a6_80 (actual : Nat) : check_b6c8d2f959a6_80 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b6c8d2f959a6_80 29, check_b6c8d2f959a6_80 30, check_b6c8d2f959a6_80 31) = (false, true, true) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第二十七条　用人单位与劳动者可以在劳动合同中约定保守用人单位的商业秘密和与知识产权相关的保密事项。
对负有保密义务的劳动者，用人单位可以与其在劳动合同或者保密协议中，就劳动者要求解除劳动合同的提前通知期以及提前通知期内的岗位调整、劳动报酬作出约定。提前通知期不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_8878110c6bcf_27 := ceilingMet 6
theorem rule_8878110c6bcf_27 (actual : Nat) : check_8878110c6bcf_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_8878110c6bcf_27 5, check_8878110c6bcf_27 6, check_8878110c6bcf_27 7) = (true, true, false) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第二十八条　用人单位对处于竞业限制期限内的离职劳动者应当按月给予经济补偿，月经济补偿额不得低于该劳动者离开用人单位前十二个月的月平均工资的三分之一。
用人单位未按照约定给予劳动者经济补偿的，劳动者可以不履行竞业限制义务，但劳动者已经履行的，有权要求用人单位给予经济补偿。
竞业限制约定中的同类产品、同类业务仅限于劳动者离职前用人单位实际生产或者经营的相关产品和业务。竞业限制的期限由当事人约定，最长不得超过二年。
数量上限 · 「最长不得超过二年」
-/
def check_8878110c6bcf_28 := ceilingMet 2
theorem rule_8878110c6bcf_28 (actual : Nat) : check_8878110c6bcf_28 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8878110c6bcf_28 1, check_8878110c6bcf_28 2, check_8878110c6bcf_28 3) = (true, true, false) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第四十一条　非全日制用工，是指以小时计酬为主，劳动者在同一用人单位一般平均每日工作时间不超过四小时，每周工作时间累计不超过二十四小时的用工形式。
非全日制用工不适用带薪年休假、加班加点、医疗期等规定。用人单位和劳动者另有约定的除外。
数量上限 · 「不超过四小时」
-/
def check_8878110c6bcf_41 := ceilingMet 4
theorem rule_8878110c6bcf_41 (actual : Nat) : check_8878110c6bcf_41 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_8878110c6bcf_41 3, check_8878110c6bcf_41 4, check_8878110c6bcf_41 5) = (true, true, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第十五条　职工自用人单位为其足额缴纳职工基本医疗保险费到账的次日起，享受职工基本医疗保险待遇。
灵活就业人员首次参加职工基本医疗保险的，在待遇享受等待期期满后享受职工基本医疗保险待遇。
城乡居民在集中缴费期按时缴纳城乡居民基本医疗保险费的，自下一年度1月1日起享受城乡居民基本医疗保险待遇；城乡居民在非集中缴费期缴纳城乡居民基本医疗保险费的，在待遇享受等待期期满后享受城乡居民基本医疗保险待遇。
本条第二款、第三款规定的待遇享受等待期不超过两个月，具体时间由统筹地区医疗保障部门确定。新生儿、医疗救助对象等参加城乡居民基本医疗保险，免除待遇享受等待期。
数量上限 · 「不超过两个月」
-/
def check_270edf5e71bd_15 := ceilingMet 2
theorem rule_270edf5e71bd_15 (actual : Nat) : check_270edf5e71bd_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_270edf5e71bd_15 1, check_270edf5e71bd_15 2, check_270edf5e71bd_15 3) = (true, true, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十三条　定点医药机构有下列情形之一的，由医疗保障行政部门责令改正，并可以约谈有关负责人；造成医疗保障基金损失的，依法责令退回，处造成损失金额一倍以上二倍以下的罚款；拒不改正或者造成严重后果的，依法责令定点医药机构暂停相关责任部门六个月以上一年以下涉及医疗保障基金使用的医药服务；违反其他法律、行政法规的，由有关主管部门依法处理：
（一）分解住院、挂床住院；
（二）违反诊疗规范过度诊疗、过度检查、分解处方、超量开药、重复开药或者提供其他不必要的医药服务；
（三）重复收费、超标准收费、分解项目收费；
（四）串换药品、医用耗材、诊疗项目和服务设施，以药换物；
（五）为参保人员利用其享受医疗保障待遇的机会转卖药品，接受返还现金、实物，或者获得其他非法利益提供便利；
（六）为非定点医药机构提供医保费用结算服务；
（七）将不属于医疗保障基金支付范围的医药费用纳入医疗保障基金结算；
（八）高套病种编码，转嫁住院费用；
（九）造成医疗保障基金损失的其他违法行为。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_270edf5e71bd_73 := scaledBand 1 2
theorem rule_270edf5e71bd_73 (base paid : Nat) :
    check_270edf5e71bd_73 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_270edf5e71bd_73 101 100, check_270edf5e71bd_73 101 101, check_270edf5e71bd_73 101 202, check_270edf5e71bd_73 101 203, check_270edf5e71bd_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十五条　定点医药机构通过下列方式骗取医疗保障基金支出的，由医疗保障行政部门责令退回，处骗取金额二倍以上五倍以下的罚款；责令定点医药机构暂停相关责任部门六个月以上一年以下涉及医疗保障基金使用的医药服务，直至由医疗保障经办机构解除服务协议；有执业资格的，由有关主管部门依法吊销执业资格：
（一）诱导、协助他人冒名或者虚假就医、购药，提供虚假证明材料，或者串通他人虚开费用单据；
（二）伪造、变造、隐匿、涂改、销毁医学文书、医学证明、会计凭证、电子信息等有关资料；
（三）虚构医药服务项目；
（四）其他骗取医疗保障基金支出的行为。
定点医药机构以骗取医疗保障基金为目的，实施本条例第七十三条规定行为之一，造成医疗保障基金损失的，按照本条规定处理。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_270edf5e71bd_75 := scaledBand 2 5
theorem rule_270edf5e71bd_75 (base paid : Nat) :
    check_270edf5e71bd_75 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_270edf5e71bd_75 101 201, check_270edf5e71bd_75 101 202, check_270edf5e71bd_75 101 505, check_270edf5e71bd_75 101 506, check_270edf5e71bd_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十七条　个人有下列情形之一的，由医疗保障行政部门责令改正；造成医疗保障基金损失的，责令退回；属于参保人员的，暂停其医疗费用联网结算三个月至十二个月：
（一）将本人的医疗保障凭证交由他人冒名使用；
（二）重复享受医疗保障待遇；
（三）利用享受医疗保障待遇的机会转卖药品，接受返还现金、实物，或者获得其他非法利益。
个人以骗取医疗保障基金为目的，有下列情形之一的，除依照前款规定处理外，由医疗保障行政部门处骗取金额二倍以上五倍以下的罚款：
（一）实施前款规定行为之一，造成医疗保障基金损失；
（二）使用他人医疗保障凭证冒名就医、购药；
（三）通过伪造、变造、隐匿、涂改、销毁医学文书、医学证明、会计凭证、电子信息等有关资料或者虚构医药服务项目等方式，骗取医疗保障基金支出。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_270edf5e71bd_77 := scaledBand 2 5
theorem rule_270edf5e71bd_77 (base paid : Nat) :
    check_270edf5e71bd_77 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_270edf5e71bd_77 101 201, check_270edf5e71bd_77 101 202, check_270edf5e71bd_77 101 505, check_270edf5e71bd_77 101 506, check_270edf5e71bd_77 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十八条　医药企业、用人单位等以欺诈、伪造证明材料或者其他手段骗取医疗保障基金支出的，由医疗保障行政部门责令退回，处骗取金额二倍以上五倍以下的罚款。
受委托承担医疗保障经办业务的商业保险机构和社会组织，有前款规定行为的，由医疗保障行政部门依照前款规定处理，并可以解除委托服务协议。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_270edf5e71bd_78 := scaledBand 2 5
theorem rule_270edf5e71bd_78 (base paid : Nat) :
    check_270edf5e71bd_78 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_270edf5e71bd_78 101 201, check_270edf5e71bd_78 101 202, check_270edf5e71bd_78 101 505, check_270edf5e71bd_78 101 506, check_270edf5e71bd_78 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第二十六条　患者在医疗机构内死亡的，医疗机构应当立即通知患方，告知遗体处置规定，协助患方将遗体移送太平间、殡仪馆。遗体在病房、监护室等诊疗场所停放的时间不得超过二小时，在太平间停放的时间不得超过四十八小时。
患方违反遗体处置规定，不听劝告的，医疗机构在向所在地卫生健康行政部门和公安机关报告后，可以通知殡仪馆接收遗体。
殡仪馆接到医疗机构通知后，应当安排车辆和人员到达现场，按照规定办理接收遗体手续，并移送遗体到殡仪馆。
数量上限 · 「不得超过二小时」
-/
def check_140d761491b5_26 := ceilingMet 2
theorem rule_140d761491b5_26 (actual : Nat) : check_140d761491b5_26 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_140d761491b5_26 1, check_140d761491b5_26 2, check_140d761491b5_26 3) = (true, true, false) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第三十五条　医患双方自行协商解决医疗纠纷的，按照下列规定进行：
（一）在医疗机构设立的专门场所或者双方同意的其他场所进行协商；
（二）双方参加协商的人数均不超过五人，并相互表明身份，受委托的应当出示委托书；
（三）理性、文明表达意见，平等、充分协商，公平、合理解决纠纷；
（四）协商一致的，制作、签署书面和解协议。
医疗纠纷索赔金额十万元以上的，公立医疗机构不得自行协商处理。
数量上限 · 「不超过五人」
-/
def check_140d761491b5_35 := ceilingMet 5
theorem rule_140d761491b5_35 (actual : Nat) : check_140d761491b5_35 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_140d761491b5_35 4, check_140d761491b5_35 5, check_140d761491b5_35 6) = (true, true, false) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第四十四条　司法鉴定机构进行医疗损害鉴定，鉴定人应当组织召开听证会，听取医患双方的陈述。听证会应当有不少于三名具有临床二级学科分类相关专业高级职称的专家参加，邀请的专家应当出具评议意见并签名，由司法鉴定机构存入鉴定档案。
数量下限 · 「不少于三名」
-/
def check_140d761491b5_44 := floorMet 3
theorem rule_140d761491b5_44 (actual : Nat) : check_140d761491b5_44 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_140d761491b5_44 2, check_140d761491b5_44 3, check_140d761491b5_44 4) = (false, true, true) := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文
第五十条　被申请人违反人身安全保护令，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，人民法院应当给予训诫，可以根据情节轻重处以一千元以下罚款、十五日以下拘留。
被申请人因违反人身安全保护令，被人民法院列入失信被执行人名单的，有关部门或者机构应当依法将其失信信息纳入公共信用信息系统，实施失信惩戒。
罚款上限 · 「一千元以下罚款」
-/
def check_dd8c7fba045f_50 := ceilingMet 100000
theorem rule_dd8c7fba045f_50 (actual : Nat) : check_dd8c7fba045f_50 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_dd8c7fba045f_50 99999, check_dd8c7fba045f_50 100000, check_dd8c7fba045f_50 100001) = (true, true, false) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第三十三条　司法鉴定意见书有下列情形之一的，鉴定机构应当进行补正：
（一）图像、谱图、表格不清晰；
（二）签名、印章或者编号不符合制作要求；
（三）文字表达有瑕疵或者错别字。
补正应当在原司法鉴定意见书上进行，由至少一名鉴定人在补正处签名。必要时，可以出具补正书。
对司法鉴定意见书进行补正，不得改变司法鉴定意见的原意。
数量下限 · 「至少一名」
-/
def check_8fa0cd95c18d_33 := floorMet 1
theorem rule_8fa0cd95c18d_33 (actual : Nat) : check_8fa0cd95c18d_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8fa0cd95c18d_33 0, check_8fa0cd95c18d_33 1, check_8fa0cd95c18d_33 2) = (false, true, true) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第四条　年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_85a0262c198f_4 := floorMet 18
theorem rule_85a0262c198f_4 (actual : Nat) : check_85a0262c198f_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_85a0262c198f_4 17, check_85a0262c198f_4 18, check_85a0262c198f_4 19) = (false, true, true) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第十六条　地方各级人民代表大会的代表名额，依照选举法的规定确定：
（一）省人民代表大会的代表名额基数为三百五十名，每十五万人可以增加一名代表；
（二）设区的市人民代表大会的代表名额基数为二百四十名，每二万五千人可以增加一名代表；人口超过一千万的，代表总名额不得超过六百五十名；
（三）县级人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；
（四）乡级人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名。
省人民代表大会代表的具体名额，由全国人民代表大会常务委员会依法确定。设区的市和县级的人民代表大会代表的具体名额，由省人民代表大会常务委员会依法确定，报全国人民代表大会常务委员会备案。乡级的人民代表大会代表的具体名额，由县级的人民代表大会常务委员会依法确定，报上一级人民代表大会常务委员会备案。
数量上限 · 「不得超过六百五十名」
-/
def check_85a0262c198f_16 := ceilingMet 650
theorem rule_85a0262c198f_16 (actual : Nat) : check_85a0262c198f_16 actual = true ↔ actual - 650 = 0 :=
  ceiling_excess 650 actual
example : (check_85a0262c198f_16 649, check_85a0262c198f_16 650, check_85a0262c198f_16 651) = (true, true, false) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第二十七条　选民登记按选区进行，经登记确认的选民资格长期有效。每次选举前对本选区上次选民登记以后新满十八周岁的、新迁入的和被剥夺政治权利期满后恢复政治权利的人员，进行选民登记；对迁出本选区的和依法被剥夺政治权利的人员，不列入选民名单，对死亡的人员从选民名单上除名。
计算年满十八周岁的截止时间，以当地确定的选举日为准。出生日期以户口簿或者居民身份证记载的时间为准。
年满周岁 · 「年满十八周岁」
-/
def check_85a0262c198f_27 := floorMet 18
theorem rule_85a0262c198f_27 (actual : Nat) : check_85a0262c198f_27 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_85a0262c198f_27 17, check_85a0262c198f_27 18, check_85a0262c198f_27 19) = (false, true, true) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第四十四条　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。推荐代表候选人的政党、人民团体和代表可以在代表小组会议上介绍所推荐的代表候选人的情况。
如果所提代表候选人的人数符合选举法规定的多于应选代表名额五分之一至二分之一差额比例的，将代表候选人名单按姓名笔划顺序排列，直接进行投票选举。
如果所提代表候选人的人数超过应选代表名额二分之一的，则进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，代表候选人不限于各该级人民代表大会的代表。
数量下限 · 「不得少于两天」
-/
def check_85a0262c198f_44 := floorMet 2
theorem rule_85a0262c198f_44 (actual : Nat) : check_85a0262c198f_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_85a0262c198f_44 1, check_85a0262c198f_44 2, check_85a0262c198f_44 3) = (false, true, true) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第五十条　每一选民在一次选举中只有一个投票权。在选民直接选举人民代表大会代表时，选民根据选举委员会的规定，凭居民身份证或者选民证领取选票。
选民如果在选举期间外出的，经选举委员会或者由选举委员会授权选区选举工作小组同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
因传染病疫情正在接受隔离治疗、隔离医学观察的选民，可以书面委托其他选民代为投票，也可以在流动票箱投票。办理委托投票手续和采用流动票箱投票，应当依法采取必要的防护措施。
本细则第三十三条第一款规定的人员，经选举委员会和执行监禁、羁押、拘留的机关共同决定，可以在当地参加投票；不在当地参加投票的，可以委托有选举权的亲属或者其他选民代为投票，或者在流动票箱投票；被判处拘役、受拘留的人员，也可以在选举日回原选区参加投票。
数量上限 · 「不得超过三人」
-/
def check_85a0262c198f_50 := ceilingMet 3
theorem rule_85a0262c198f_50 (actual : Nat) : check_85a0262c198f_50 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_85a0262c198f_50 2, check_85a0262c198f_50 3, check_85a0262c198f_50 4) = (true, true, false) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第五十一条　投票站或者选举大会，应当由选举委员会派人或者委托选区选举工作小组负责人主持。选举时应当公布选民人数、代表候选人名单、应选代表名额和投票注意事项，并应当设有秘密写票处。
投票选举前应当由选民推选监票人和计票人。
选举机构应当严格管理流动票箱，规范流动票箱的操作程序。每个流动票箱应当设二名监票人和至少一名选举工作人员。在流动票箱投票的选民应当登记造册，并由本人在登记册上签名。投票结束后，由监票人封好票箱并签名。
代表候选人及其近亲属不得主持本选区的投票选举，也不得担任监票人、计票人。
数量下限 · 「至少一名」
-/
def check_85a0262c198f_51 := floorMet 1
theorem rule_85a0262c198f_51 (actual : Nat) : check_85a0262c198f_51 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_85a0262c198f_51 0, check_85a0262c198f_51 1, check_85a0262c198f_51 2) = (false, true, true) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文
第八十一条　违反本条例第十四条第二款规定，接受未依法取得行政许可或者未依法报送有关信息的省外转入固体废物，或者为擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧省外转入固体废物提供帮助或者便利条件的，由生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门责令改正，可以处违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_b3896a6eb331_81 := scaledBand 1 5
theorem rule_b3896a6eb331_81 (base paid : Nat) :
    check_b3896a6eb331_81 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_b3896a6eb331_81 101 100, check_b3896a6eb331_81 101 101, check_b3896a6eb331_81 101 505, check_b3896a6eb331_81 101 506, check_b3896a6eb331_81 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第三十五条　因公共利益需要依法对农民集体所有土地实施征收的，设区的市、县（市、区）人民政府应当发布拟征收土地公告。
拟征收土地公告应当采用多种有利于社会公众知晓的方式，在政府门户网站和拟征收土地所在的乡（镇）和村、村民小组范围内发布。公告内容包括征收目的、征收范围、工作时序安排等，公告时间不少于十个工作日。
数量下限 · 「不少于十个工作日」
-/
def check_9ab3ca9b6267_35 := floorMet 10
theorem rule_9ab3ca9b6267_35 (actual : Nat) : check_9ab3ca9b6267_35 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9ab3ca9b6267_35 9, check_9ab3ca9b6267_35 10, check_9ab3ca9b6267_35 11) = (false, true, true) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第三十七条　设区的市、县（市、区）人民政府应当依据调查结果和风险评估报告，组织自然资源、财政、人力资源社会保障、住房城乡建设、农业农村、医疗保障等有关部门拟订征地补偿安置方案。征地补偿安置方案包括征收范围、土地现状、征收目的、补偿标准、安置方式、社会保障等内容。征地补偿安置方案中的补偿标准应当包括土地、农村村民住宅、其他地上附着物和青苗等事项。
征地补偿安置方案在政府门户网站和拟征收土地所在的乡（镇）和村、村民小组范围内进行公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。公告应当明确意见提交方式，公告时间不少于三十日。
过半数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织召开听证会。
虽未过半数但有部分被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定，设区的市、县（市、区）人民政府认为确有必要的，可以组织召开听证会。
设区的市、县（市、区）人民政府根据法律、法规的规定和听证会、征求意见情况，修改征地补偿安置方案并予以公告。
数量下限 · 「不少于三十日」
-/
def check_9ab3ca9b6267_37 := floorMet 30
theorem rule_9ab3ca9b6267_37 (actual : Nat) : check_9ab3ca9b6267_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9ab3ca9b6267_37 29, check_9ab3ca9b6267_37 30, check_9ab3ca9b6267_37 31) = (false, true, true) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第四十条　征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当在征收土地所在的乡（镇）和村、村民小组范围内发布征收土地公告，并组织实施。公告应当公布征收范围和征收时间等具体工作安排，公告时间不少于三十日。
对个别未达成补偿安置协议的，由设区的市、县（市、区）人民政府依法作出征地补偿安置决定。
数量下限 · 「不少于三十日」
-/
def check_9ab3ca9b6267_40 := floorMet 30
theorem rule_9ab3ca9b6267_40 (actual : Nat) : check_9ab3ca9b6267_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9ab3ca9b6267_40 29, check_9ab3ca9b6267_40 30, check_9ab3ca9b6267_40 31) = (false, true, true) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第六十四条　临时使用国有土地或者农民集体所有土地的，由土地所在地设区的市、县（市、区）自然资源主管部门批准，期限一般不超过二年。交通、水利、能源等基础设施建设周期较长的，临时用地期限按照法律、行政法规执行。
土地使用者应当根据土地权属，与自然资源主管部门或者农村集体经济组织、村民委员会签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费。临时用地的使用者应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建筑物。
临时使用土地期满之日起一年内，由土地使用者完成土地复垦，未按照规定完成复垦的，应当缴纳土地复垦费，由县（市、区）人民政府自然资源主管部门组织完成土地复垦。其中占用耕地的，应当恢复原有种植条件；无法恢复，造成损失的，应当承担相应的经济补偿责任。
数量上限 · 「不超过二年」
-/
def check_9ab3ca9b6267_64 := ceilingMet 2
theorem rule_9ab3ca9b6267_64 (actual : Nat) : check_9ab3ca9b6267_64 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9ab3ca9b6267_64 1, check_9ab3ca9b6267_64 2, check_9ab3ca9b6267_64 3) = (true, true, false) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文
第六十九条　实施土壤污染风险管控和修复的责任主体应当依法将土壤污染状况调查报告、风险评估报告、风险管控方案和风险管控效果评估报告、治理修复方案和治理修复效果评估报告上传全国土壤环境信息平台，并将报告主要内容通过其网站等便于公众知晓的方式向社会公开，公开时间不得少于两个月。
数量下限 · 「不得少于两个月」
-/
def check_0a2b1f5bf235_69 := floorMet 2
theorem rule_0a2b1f5bf235_69 (actual : Nat) : check_0a2b1f5bf235_69 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0a2b1f5bf235_69 1, check_0a2b1f5bf235_69 2, check_0a2b1f5bf235_69 3) = (false, true, true) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文
第二十六条　地方金融监督管理部门实施现场检查时，可以采取下列措施：
（一）进入地方金融组织经营场所；
（二）询问工作人员，要求其对有关检查事项作出说明；
（三）查阅、复制与检查事项有关的文件、资料；
（四）检查业务信息系统；
（五）对可能灭失或者以后难以取得的文件、资料、电子设备等证据材料，依法予以先行登记保存；
（六）法律、法规和国家规定可以采取的其他现场检查措施。
进行现场检查，应当经地方金融监督管理部门负责人批准，检查人员不得少于两人，并应当出示执法证件和检查通知书；必要时，可以按照相关程序聘请资信良好的会计师事务所、律师事务所、鉴定机构等第三方专业机构协助开展现场检查。
地方金融组织及其工作人员对依法进行的监督检查应当予以配合，不得拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_76758f2bcbd7_26 := floorMet 2
theorem rule_76758f2bcbd7_26 (actual : Nat) : check_76758f2bcbd7_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_76758f2bcbd7_26 1, check_76758f2bcbd7_26 2, check_76758f2bcbd7_26 3) = (false, true, true) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第二十条　  城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见；公告的时间不少于三十日。法律、行政法规规定不得公开的内容除外。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
省域城镇体系规划、区域性城镇体系规划、城市总体规划、镇总体规划批准前，审批机关应当组织专家和有关部门进行审查。
数量下限 · 「不少于三十日」
-/
def check_29cc7912d1b1_20 := floorMet 30
theorem rule_29cc7912d1b1_20 (actual : Nat) : check_29cc7912d1b1_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_29cc7912d1b1_20 29, check_29cc7912d1b1_20 30, check_29cc7912d1b1_20 31) = (false, true, true) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第三十三条　 国有土地使用权出让应当符合城乡规划。城市、县城乡规划主管部门应当参与土地储备年度计划和国有土地使用权出让计划的制定。
在国有土地使用权出让前，城市、县城乡规划主管部门应当依据控制性详细规划、修建性详细规划确定拟出让地块的规划条件，作为国有土地使用权出让合同的组成部分。
规划条件应当明确出让地块的位置、范围和面积，使用性质，容积率、建筑密度、建筑高度、建筑退让、绿地率、出入口方位、停车泊位、必须配置的公共服务设施和市政基础设施、地下空间开发利用等规划要求，以及有关规划引导要素，并附规划用地红线图。需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
确定规划条件应当同时明确其有效期。规划条件的有效期不得少于一年。超过有效期出让国有土地使用权的，应当在出让前重新核定规划条件。重新核定规划条件的，不得违反控制性详细规划和修建性详细规划。
未经城乡规划主管部门确定规划条件的，国有土地使用权不得出让。国有土地使用权出让合同不得改变规划条件。规划条件未纳入国有土地使用权出让合同的，该国有土地使用权出让合同无效。
住宅项目的规划条件除了应当明确本条第三款规定的内容外，还应当明确同步建设的基础设施、公共服务设施的建设时序，并作为国有土地使用权出让合同的内容。住宅项目的建设单位应当按照国有土地使用权出让合同的规定同步建设基础设施、公共服务设施。
数量下限 · 「不得少于一年」
-/
def check_29cc7912d1b1_33 := floorMet 1
theorem rule_29cc7912d1b1_33 (actual : Nat) : check_29cc7912d1b1_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_29cc7912d1b1_33 0, check_29cc7912d1b1_33 1, check_29cc7912d1b1_33 2) = (false, true, true) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第三十七条　  在城市、镇规划区内需要临时用地的，应当向城市、县城乡规划主管部门申请核发临时建设用地规划许可证，申请办理临时用地手续。批准临时用地，不得影响城乡规划实施、妨碍城市安全。
临时用地规划许可的有效期一般不得超过两年。确需延长的，使用单位或者个人应当在期限届满之日的三十日前，向城乡规划主管部门申请办理临时用地规划许可的延期手续，延长的期限不得超过一年。
临时用地的使用单位或者个人应当在期限届满之日前归还用地。
数量上限 · 「不得超过两年」
-/
def check_29cc7912d1b1_37 := ceilingMet 2
theorem rule_29cc7912d1b1_37 (actual : Nat) : check_29cc7912d1b1_37 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_29cc7912d1b1_37 1, check_29cc7912d1b1_37 2, check_29cc7912d1b1_37 3) = (true, true, false) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第四十条　  城乡规划主管部门应当就下列建设工程的修建性详细规划、建设工程设计方案，以公示、听证会、座谈会等形式，听取利害关系人的意见：
（一）与居住建筑相邻，可能影响居民合法权益的；
（二）位于文物保护单位建设控制地带、历史文化街区和风景名胜区内的。
可能对居住环境造成重大影响的建设项目，城乡规划主管部门在核发选址意见书前，应当以公示、听证会、座谈会等形式，听取利害关系人的意见。
核发建设工程规划许可证时，涉及修改修建性详细规划、建设工程设计方案的，应当重新听取利害关系人的意见。
公示的时间不少于十日。
数量下限 · 「不少于十日」
-/
def check_29cc7912d1b1_40 := floorMet 10
theorem rule_29cc7912d1b1_40 (actual : Nat) : check_29cc7912d1b1_40 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_29cc7912d1b1_40 9, check_29cc7912d1b1_40 10, check_29cc7912d1b1_40 11) = (false, true, true) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第四十七条　 临时建设的使用期，一般不得超过两年；确需延长的，应当在期限届满之日的三十日前，向城乡规划主管部门申请办理延期手续。延长的期限不得超过一年。临时建设应当在批准的使用期限内自行拆除，恢复场地原有状况。
临时建设不得擅自改变使用性质，不得办理房屋产权登记。
数量上限 · 「不得超过两年」
-/
def check_29cc7912d1b1_47 := ceilingMet 2
theorem rule_29cc7912d1b1_47 (actual : Nat) : check_29cc7912d1b1_47 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_29cc7912d1b1_47 1, check_29cc7912d1b1_47 2, check_29cc7912d1b1_47 3) = (true, true, false) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第六十一条　 城乡规划编制单位或者勘察设计单位有下列行为之一的，由项目所在地城市、县城乡规划主管部门责令限期改正，处以合同约定的规划编制费、设计费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）违反国家和省有关标准编制城乡规划的；
（二）违反城乡规划主管部门核发的建设工程规划许可证、乡村建设规划许可证提供施工图纸的。
省外的城乡规划编制单位在本省行政区域内承担规划编制任务未备案的，由城乡规划主管部门责令补办备案手续。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_29cc7912d1b1_61 := scaledBand 1 2
theorem rule_29cc7912d1b1_61 (base paid : Nat) :
    check_29cc7912d1b1_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_29cc7912d1b1_61 101 100, check_29cc7912d1b1_61 101 101, check_29cc7912d1b1_61 101 202, check_29cc7912d1b1_61 101 203, check_29cc7912d1b1_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文
第二十三条　违反本条例规定，有下列行为之一的，由城市人民政府建设（园林）行政主管部门责令停止侵害，可以并处损失费一倍以上五倍以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）损坏城市树木花草的；
（二）擅自砍伐城市树木的；
（三）损坏城市绿化设施的。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_bb839f39828d_23 := scaledBand 1 5
theorem rule_bb839f39828d_23 (base paid : Nat) :
    check_bb839f39828d_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_bb839f39828d_23 101 100, check_bb839f39828d_23 101 101, check_bb839f39828d_23 101 505, check_bb839f39828d_23 101 506, check_bb839f39828d_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文
第四十四条　县（市、区）人民政府及其有关部门应当落实一般诊疗费和基本药物补助政策、村卫生室运行经费保障，动态调整乡村医生补助标准，提高乡村医生收入水平。
县（市、区）人民政府及其有关部门应当鼓励和支持乡村医生参加学历教育、考取执业医师（执业助理医师）资格，推动乡村医生向执业医师（执业助理医师）转化。
支持乡村医生参加企业职工养老保险、医疗保险、工伤保险等，逐步做实乡村医生社会保险缴费基数。对未纳入企业职工养老保险、年满六十周岁的乡村医生，县（市、区）人民政府应当采取补助等方式动态提高其养老待遇。
年满周岁 · 「年满六十周岁」
-/
def check_cbe0ac9e59a3_44 := floorMet 60
theorem rule_cbe0ac9e59a3_44 (actual : Nat) : check_cbe0ac9e59a3_44 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_cbe0ac9e59a3_44 59, check_cbe0ac9e59a3_44 60, check_cbe0ac9e59a3_44 61) = (false, true, true) := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文
第二十七条　未经批准非法占用基本农田进行非农业建设的，由县级以上人民政府土地管理部门责令退还非法占用的基本农田，限期拆除在非法占用的基本农田上新建的建筑物及其他设施，恢复耕种条件，并对非法占用的土地，每平方米处以十五元以下的罚款；情节严重的，由主管部门对单位主管人员和主要经办人员给予行政处分。
罚款上限 · 「十五元以下的罚款」
-/
def check_34af40edb745_27 := ceilingMet 1500
theorem rule_34af40edb745_27 (actual : Nat) : check_34af40edb745_27 actual = true ↔ actual - 1500 = 0 :=
  ceiling_excess 1500 actual
example : (check_34af40edb745_27 1499, check_34af40edb745_27 1500, check_34af40edb745_27 1501) = (true, true, false) := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文
第三十一条　非法在基本农田保护区内取土、挖砂、采石、建房、建窑、建坟、采矿、堆放固体废弃物或者从事其他活动破坏基本农田，毁坏耕种条件的，由县级以上人民政府土地行政主管部门责令其改正或者限期治理，恢复原耕种条件，并处占用基本农田的耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_34af40edb745_31 := scaledBand 1 2
theorem rule_34af40edb745_31 (base paid : Nat) :
    check_34af40edb745_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_34af40edb745_31 101 100, check_34af40edb745_31 101 101, check_34af40edb745_31 101 202, check_34af40edb745_31 101 203, check_34af40edb745_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第五十五条　违反本条例第十六条第一款规定，建设项目的环境影响报告书、报告表未经有审批权的生态环境主管部门审查或者审查后未予批准，或者未依照《中华人民共和国环境影响评价法》的规定重新报批或者报请重新审核环境影响报告书、报告表，建设单位擅自开工建设的，由生态环境主管部门责令停止建设，根据违法情节和危害后果，处建设项目总投资额百分之一以上百分之五以下罚款，并可以责令恢复原状；对建设单位直接负责的主管人员和其他直接责任人员，依法给予处分。建设单位未依法备案建设项目环境影响登记表的，由生态环境主管部门责令改正，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_f5c26ac4078e_55 := ceilingMet 5000000
theorem rule_f5c26ac4078e_55 (actual : Nat) : check_f5c26ac4078e_55 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f5c26ac4078e_55 4999999, check_f5c26ac4078e_55 5000000, check_f5c26ac4078e_55 5000001) = (true, true, false) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文
第十条　妇女享有与男子平等的选举权和被选举权。
地方各级人民代表大会代表候选人中妇女所占比例应当不低于百分之二十五，并逐步提高。
地方各级人民代表大会常务委员会组成人员中应当有适当数量的妇女。
村（居）民委员会成员中，应当有一名以上妇女成员。村（居）民代表会议中妇女代表的比例不低于三分之一。农村集体经济组织设立成员代表大会的，应当有适当数量的妇女代表。
比例下限 · 「不低于百分之二十五」
-/
def check_d09616cdb5f5_10 := fractionMin 25 100
theorem rule_d09616cdb5f5_10 (total part : Nat) :
    check_d09616cdb5f5_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_d09616cdb5f5_10 100 24, check_d09616cdb5f5_10 100 25, check_d09616cdb5f5_10 100 26, check_d09616cdb5f5_10 0 0, check_d09616cdb5f5_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第十七条　宗教活动场所的筹备设立期，寺观教堂不超过五年，其他固定宗教活动处所不超过三年。
宗教活动场所经批准筹备并建设完工后，应当按照国家有关规定申请登记。符合法人条件的，可以依法办理法人登记。
数量上限 · 「不超过五年」
-/
def check_35d9f85b351c_17 := ceilingMet 5
theorem rule_35d9f85b351c_17 (actual : Nat) : check_35d9f85b351c_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_35d9f85b351c_17 4, check_35d9f85b351c_17 5, check_35d9f85b351c_17 6) = (true, true, false) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第二十六条　已登记的宗教活动场所有以下情形之一的，所在地宗教团体应当到县（市、区）宗教事务部门申请办理注销登记手续：
（一）无宗教教职人员或者符合本宗教规定的其他人员主持宗教活动；
（二）当地信教公民不再有经常进行集体宗教活动的需要；
（三）长期未开展宗教活动；
（四）其他不再具备设立条件的情形。
宗教活动场所所在地县（市、区）宗教事务部门应当在收到宗教团体的申请后向社会公示，公示时间不少于十日；公示无异议或者异议不成立的，收回《宗教活动场所登记证》，指导宗教活动场所成立清算组织，依法进行清算。清算工作完成后，宗教事务部门办理宗教活动场所注销登记，取得法人资格的宗教活动场所按照规定办理法人注销登记。
对依法应当注销的宗教活动场所，所在地宗教团体未申请办理注销登记手续的，县（市、区）宗教事务部门可以在征求所在地宗教团体、乡镇人民政府、街道办事处的意见后，按照前款规定办理注销登记。
数量下限 · 「不少于十日」
-/
def check_35d9f85b351c_26 := floorMet 10
theorem rule_35d9f85b351c_26 (actual : Nat) : check_35d9f85b351c_26 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_35d9f85b351c_26 9, check_35d9f85b351c_26 10, check_35d9f85b351c_26 11) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文
第八条　凡当年八月三十一日之前（含八月三十一日）年满六周岁的儿童，其父母或者其他监护人应当送其入学接受并完成义务教育。
适龄儿童、少年确因身体状况等原因需要延缓入学的，其父母或者其他监护人应当提出申请，提供二级以上医疗机构出具的病历等身体状况材料，由当地乡镇人民政府或者县级教育行政部门批准。
学生确因身体状况等原因需要休学的，其父母或者其他监护人应当提出申请，提供二级以上医疗机构出具的病历等身体状况材料，由县级教育行政部门批准。
延缓入学、休学的期限不超过一年，期限届满仍需要延缓入学或者休学的，应当在期限届满十日前按照前两款规定重新提出申请。
年满周岁 · 「年满六周岁」
-/
def check_d8eb20f487d2_8 := floorMet 6
theorem rule_d8eb20f487d2_8 (actual : Nat) : check_d8eb20f487d2_8 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_d8eb20f487d2_8 5, check_d8eb20f487d2_8 6, check_d8eb20f487d2_8 7) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文
第二十一条　县级以上的地方各级人民代表大会代表在本级或者下级人民代表大会常务委员会，乡级人民代表大会代表在本级人民代表大会主席团协助下，按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。
代表小组推选一至两名代表为小组召集人。小组召集人负责制定小组活动计划，组织小组活动。代表小组应当确定联络员，为代表小组活动服务。
代表应当参加本代表小组的活动。省人民代表大会代表的代表小组活动一般每年安排不少于两次。设区的市和县级、乡级人民代表大会代表的代表小组活动一般每年安排不少于四次。代表因故不能参加活动的，应当向代表小组召集人请假。
县级以上的地方各级人民代表大会代表可以参加下级人民代表大会代表的代表小组活动。
数量下限 · 「不少于两次」
-/
def check_082aca1a2496_21 := floorMet 2
theorem rule_082aca1a2496_21 (actual : Nat) : check_082aca1a2496_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_082aca1a2496_21 1, check_082aca1a2496_21 2, check_082aca1a2496_21 3) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十一条　违反本办法第五条第二款规定的，监督检查部门应当责令停止违法行为，没收违法所得，并可以根据情节处以违法所得一倍以上三倍以下的罚款。\
对侵权物品，监督检查部门可以收缴尚未使用的侵权的包装和装潢，责令并监督侵权人消除现存商品上侵权的商品名称、包装和装潢，收缴从事违法活动的专用工具。采取上述措施仍不足以制止侵权行为的，监督检查部门可以责令并监督侵权人销毁侵权物品。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_25d9b6c42f86_21 := scaledBand 1 3
theorem rule_25d9b6c42f86_21 (base paid : Nat) :
    check_25d9b6c42f86_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_25d9b6c42f86_21 101 100, check_25d9b6c42f86_21 101 101, check_25d9b6c42f86_21 101 303, check_25d9b6c42f86_21 101 304, check_25d9b6c42f86_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十二条　违反本办法第六条、第七条规定的，监督检查部门应当责令更正，消除影响，没收违法所得，收缴从事违法活动的专用工具，并可以根据情节处以违法所得一倍以上五倍以下的罚款；对可能危及人身、财产安全的商品应当予以没收或者销毁。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_25d9b6c42f86_22 := scaledBand 1 5
theorem rule_25d9b6c42f86_22 (base paid : Nat) :
    check_25d9b6c42f86_22 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_25d9b6c42f86_22 101 100, check_25d9b6c42f86_22 101 101, check_25d9b6c42f86_22 101 505, check_25d9b6c42f86_22 101 506, check_25d9b6c42f86_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十三条　违反本办法第八条规定的，监督检查部门应当责令停止违法行为，消除影响，并可以根据情节处以广告费用一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_25d9b6c42f86_23 := scaledBand 1 5
theorem rule_25d9b6c42f86_23 (base paid : Nat) :
    check_25d9b6c42f86_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_25d9b6c42f86_23 101 100, check_25d9b6c42f86_23 101 101, check_25d9b6c42f86_23 101 505, check_25d9b6c42f86_23 101 506, check_25d9b6c42f86_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十七条　经营者有违反被责令暂停销售，不得转移、隐匿、销毁与不正当竞争行为有关的财物的行为的，监督检查部门可以根据情节处以被销售、转移、隐匿、销毁财物价款的一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_25d9b6c42f86_27 := scaledBand 1 3
theorem rule_25d9b6c42f86_27 (base paid : Nat) :
    check_25d9b6c42f86_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_25d9b6c42f86_27 101 100, check_25d9b6c42f86_27 101 101, check_25d9b6c42f86_27 101 303, check_25d9b6c42f86_27 101 304, check_25d9b6c42f86_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文
第十一条　以普通话为工作语言的下列人员的普通话水平应当达到相应的等级标准：
（一）国家机关工作人员应当达到三级甲等以上水平；
（二）学校以及其他教育机构的教师应当达到二级水平，其中语文教师、幼儿园教师和担任对外汉语教学的教师应当达到二级甲等以上水平，语音教师和播音、主持、影视剧表演等专业教师应当达到一级水平；
（三）广播电台、电视台的播音员、节目主持人和影视话剧演员应当达到一级水平，其中省级广播电台、电视台的播音员和节目主持人应当达到一级甲等水平。
普通话水平测试时年满五十周岁的前款（一）、（二）项所列人员，提倡使用普通话，不适用前款规定。
有关单位对未达到规定普通话等级标准的人员，应当分别情况进行培训，使其逐步达到规定的等级标准。经普通话水平测试合格的人员，由省语言文字工作部门颁发等级证明。
年满周岁 · 「年满五十周岁」
-/
def check_19eec91bc319_11 := floorMet 50
theorem rule_19eec91bc319_11 (actual : Nat) : check_19eec91bc319_11 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_19eec91bc319_11 49, check_19eec91bc319_11 50, check_19eec91bc319_11 51) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文
第三十条　基层工会的非专职委员占用生产或者工作时间从事工会工作，每月不超过三个工作日，年内可以累计使用。确需增加工作日的，由工会与单位协商。
基层工会的劳动法律监督员、劳动争议调解员和劳动保护监督检查员依法履行职责，不受每月三个工作日的限制。
前两款所列人员依法履行职责期间，工资和其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_7c677d2a6b44_30 := ceilingMet 3
theorem rule_7c677d2a6b44_30 (actual : Nat) : check_7c677d2a6b44_30 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7c677d2a6b44_30 2, check_7c677d2a6b44_30 3, check_7c677d2a6b44_30 4) = (true, true, false) := by decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文
第十四条　鼓励优秀初高中毕业生报考师范类专业，师范类专业学生按照国家规定享受专业奖学金。
享受师范专业奖学金的毕业生在教师岗位的服务期应不低于五年（不含试用期）；服务期未满的，不得调离教师岗位。
数量下限 · 「不低于五年」
-/
def check_59e9445b233c_14 := floorMet 5
theorem rule_59e9445b233c_14 (actual : Nat) : check_59e9445b233c_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_59e9445b233c_14 4, check_59e9445b233c_14 5, check_59e9445b233c_14 6) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第十五条　村民代表由村民委员会组织村民按照每五户至十五户推选一人，或者由各村民小组推选若干人，村民代表具体人数由村民会议讨论决定。
按户推选村民代表的，应当有推选户十八周岁以上的村民半数以上参加推选；村民小组推选村民代表的，应当有该小组三分之二以上的户的代表参加推选。推选村民代表采用无记名投票或者举手表决方式，按照获得过半数投票的得票数从高到低产生。一户不得产生两名以上的村民代表。
村民代表的任期与村民委员会的任期相同，可以连选连任。
比例下限 · 「半数以上」
-/
def check_390bd60ff713_15 := fractionMin 1 2
theorem rule_390bd60ff713_15 (total part : Nat) :
    check_390bd60ff713_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_390bd60ff713_15 2 0, check_390bd60ff713_15 2 1, check_390bd60ff713_15 2 2, check_390bd60ff713_15 0 0, check_390bd60ff713_15 2 3) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第十七条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。根据实际需要，村民委员会可以临时召集村民代表会议。
村民委员会应当在村民代表会议召开三日前公布会议议程，并通知村民代表。村民代表应当在会前就有关事项广泛征求村民的意见和建议。
召开村民代表会议，必须有三分之二以上的组成人员参加。村民代表会议的决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_390bd60ff713_17 := moreThanHalf
theorem rule_390bd60ff713_17 (total yes : Nat) :
    check_390bd60ff713_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_390bd60ff713_17 6 3, check_390bd60ff713_17 6 4, check_390bd60ff713_17 5 3, check_390bd60ff713_17 5 6, check_390bd60ff713_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第十九条　村民小组在村民委员会的组织下开展活动。村民小组会议讨论决定本村民小组的重要事项。村民小组会议应当有本村民小组三分之二以上年满十八周岁的村民，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组会议的决定不得与村民会议、村民代表会议的决定相抵触。村民会议、村民代表会议的决定不得侵害村民小组的合法权益。
年满周岁 · 「年满十八周岁」
-/
def check_390bd60ff713_19 := floorMet 18
theorem rule_390bd60ff713_19 (actual : Nat) : check_390bd60ff713_19 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_390bd60ff713_19 17, check_390bd60ff713_19 18, check_390bd60ff713_19 19) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第二十二条　村民小组五分之一以上年满十八周岁的村民或者三分之一以上的户的代表认为村民小组组长不称职的，可以向村民委员会书面提出罢免要求，由村民委员会召集村民小组会议讨论决定。
村民小组组长的补选，由村民委员会召集村民小组会议推选产生。
年满周岁 · 「年满十八周岁」
-/
def check_390bd60ff713_22 := floorMet 18
theorem rule_390bd60ff713_22 (actual : Nat) : check_390bd60ff713_22 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_390bd60ff713_22 17, check_390bd60ff713_22 18, check_390bd60ff713_22 19) = (false, true, true) := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文
第二十八条　用人单位应当为有不满一周岁婴儿的女职工安排每天不少于一小时哺乳时间；女职工生育多胞胎的，每多哺乳一个婴儿每天增加一小时哺乳时间。女职工比较多的用人单位应当根据女职工的需要设立哺乳室。
机场、车站、码头、大型商场等公共场所应当设置母婴室，并配备相应的设施，为哺乳提供便利条件。
未满周岁 · 「不满一周岁」
-/
def check_74545fd0383b_28 := younger 1
theorem rule_74545fd0383b_28 (actual : Nat) : check_74545fd0383b_28 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_74545fd0383b_28 0, check_74545fd0383b_28 1, check_74545fd0383b_28 2) = (true, false, false) := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文
第四十二条　违反本办法第十八条规定，人类辅助生殖技术和精子库技术服务机构有下列行为之一的，由省卫生健康行政部门给予三万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）未健全人类辅助生殖技术档案的；
（二）技术服务质量不符合国家规定的标准的；
（三）非法进行性别选择的；
（四）买卖配子、合子、胚胎的；
（五）使用不具有《人类精子库批准证书》机构提供的精子的。
罚款上限 · 「三万元以下罚款」
-/
def check_74545fd0383b_42 := ceilingMet 3000000
theorem rule_74545fd0383b_42 (actual : Nat) : check_74545fd0383b_42 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_74545fd0383b_42 2999999, check_74545fd0383b_42 3000000, check_74545fd0383b_42 3000001) = (true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第二十条　用人单位安排劳动者加班加点，应当按照下列标准支付劳动者加班加点的工资：
（一）工作日延长劳动时间的，按照不低于本人工资的百分之一百五十支付加点工资；
（二）在休息日劳动又不能在六个月之内安排同等时间补休的，按照不低于本人工资的百分之二百支付加班工资；
（三）在法定休假日劳动的，按照不低于本人工资的百分之三百支付加班工资。
前款第一项、第三项的加班加点工资支付周期自加班加点当日起最长不得超过一个月；第二项的加班工资支付周期自加班当日起最长不得超过六个月，但劳动合同履行期限不足六个月的，应当在劳动合同剩余时间内支付完毕。
数量上限 · 「最长不得超过一个月」
-/
def check_3a48a7636af6_20 := ceilingMet 1
theorem rule_3a48a7636af6_20 (actual : Nat) : check_3a48a7636af6_20 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3a48a7636af6_20 0, check_3a48a7636af6_20 1, check_3a48a7636af6_20 2) = (true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第二十七条　公共视听载体运营单位应当对已播放的内容予以保存，保存期限不得少于三十日。保存的数据资料在保存期内不得修改、删除。
数量下限 · 「不得少于三十日」
-/
def check_5d84512d94fc_27 := floorMet 30
theorem rule_5d84512d94fc_27 (actual : Nat) : check_5d84512d94fc_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5d84512d94fc_27 29, check_5d84512d94fc_27 30, check_5d84512d94fc_27 31) = (false, true, true) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第九条　县（市、区）人民政府兵役机关应当通过政府网站、政务新媒体或者广播、电视、报刊、短信等便于公众知晓的途径，适时发布兵役登记公告，组织机关、团体、企业事业组织和乡镇人民政府（街道办事处）做好本单位和本区域当年12月31日前年满十八周岁的男性公民初次兵役登记工作，对参加过初次兵役登记的适龄男性公民进行信息核验更新。
公安机关应当根据兵役机关的工作需要，提供本地区适龄公民的名单和其他有关情况。
年满周岁 · 「年满十八周岁」
-/
def check_53d5586fa099_9 := floorMet 18
theorem rule_53d5586fa099_9 (actual : Nat) : check_53d5586fa099_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_53d5586fa099_9 17, check_53d5586fa099_9 18, check_53d5586fa099_9 19) = (false, true, true) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第十四条　县（市、区）人民政府征兵办公室应当按照国家规定集体审定新兵。
县（市、区）人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民姓名、年龄、学历、所在乡镇（街道）或者院系、是否为优先征集对象等情况，公示期不少于五个工作日。对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，县（市、区）人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具入伍批准书，发给入伍通知书，通知其户籍所在地的户口登记机关和退役军人事务部门。
数量下限 · 「不少于五个工作日」
-/
def check_53d5586fa099_14 := floorMet 5
theorem rule_53d5586fa099_14 (actual : Nat) : check_53d5586fa099_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_53d5586fa099_14 4, check_53d5586fa099_14 5, check_53d5586fa099_14 6) = (false, true, true) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第十九条　从本省入伍的普通高等学校全日制毕业生和在校生服义务兵役期间，由批准入伍地的县（市、区）人民政府每年按照下列比例发放奖励金：
（一）本科在校生不低于批准入伍地的县（市、区）义务兵家庭优待金的百分之五十，研究生在校生以及已毕业的本科生、研究生不低于百分之六十；
（二）专科在校生不低于批准入伍地的县（市、区）义务兵家庭优待金的百分之四十，已毕业的不低于百分之五十。
上半年被批准入伍的拟于当年毕业的普通高等学校全日制学生修完教育教学计划规定内容，成绩合格，达到毕业条件，学校准予毕业的，按照毕业生标准发放奖励金。
从本省入伍的技工院校技师班（预备技师班）全日制毕业生和在校生服义务兵役期间，分别按照普通高等学校全日制本科毕业生和在校生标准发放奖励金；技工院校高级工班全日制毕业生和在校生服义务兵役期间，分别按照普通高等学校全日制专科毕业生和在校生标准发放奖励金。
比例下限 · 「不低于百分之六十」
-/
def check_53d5586fa099_19 := fractionMin 60 100
theorem rule_53d5586fa099_19 (total part : Nat) :
    check_53d5586fa099_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_53d5586fa099_19 100 59, check_53d5586fa099_19 100 60, check_53d5586fa099_19 100 61, check_53d5586fa099_19 0 0, check_53d5586fa099_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第十五条　招标人可以依法对一定期限内的重复性采购项目或者不同实施主体的同类采购项目实行集中招标，同时确定多个中标人名单。
经招标确定后的多个中标人名单应当根据项目属性确定有效期限，有效期限不超过二年。国家对有效期限另有规定的，从其规定。
数量上限 · 「不超过二年」
-/
def check_1f012bf1d8d5_15 := ceilingMet 2
theorem rule_1f012bf1d8d5_15 (actual : Nat) : check_1f012bf1d8d5_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1f012bf1d8d5_15 1, check_1f012bf1d8d5_15 2, check_1f012bf1d8d5_15 3) = (true, true, false) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第二十九条　招标文件、资格预审文件发售时间不得少于五日。
依法必须进行招标的项目，招标文件自开始发出之日至提交投标文件截止之日的最短期限，按照国家和省有关规定执行。
数量下限 · 「不得少于五日」
-/
def check_1f012bf1d8d5_29 := floorMet 5
theorem rule_1f012bf1d8d5_29 (actual : Nat) : check_1f012bf1d8d5_29 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_1f012bf1d8d5_29 4, check_1f012bf1d8d5_29 5, check_1f012bf1d8d5_29 6) = (false, true, true) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第三十六条　招标人应当按照法律、法规和国家有关规定妥善保存招标项目的档案，包括项目审批、核准或者备案文件、资格预审公告、资格预审文件、招标公告、招标文件、评标报告、中标通知书、中标人投标文件、异议投诉、合同等相关材料。
电子招标投标交易系统运营机构应当保存在交易中交互、生成的电子档案，并为招标人查询、获取招标项目档案提供便利。符合档案管理要求的电子档案与纸质档案具有同等效力。依法必须进行招标的项目的档案保存时间不得少于十五年。
任何单位和个人不得伪造、隐匿或者损毁招标项目档案。
数量下限 · 「不得少于十五年」
-/
def check_1f012bf1d8d5_36 := floorMet 15
theorem rule_1f012bf1d8d5_36 (actual : Nat) : check_1f012bf1d8d5_36 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1f012bf1d8d5_36 14, check_1f012bf1d8d5_36 15, check_1f012bf1d8d5_36 16) = (false, true, true) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第十二条　政府还贷公路的收费期限，最长不得超过十五年。经营性公路的收费期限，最长不得超过二十五年。
数量上限 · 「最长不得超过十五年」
-/
def check_1fe930c4113d_12 := ceilingMet 15
theorem rule_1fe930c4113d_12 (actual : Nat) : check_1fe930c4113d_12 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_1fe930c4113d_12 14, check_1fe930c4113d_12 15, check_1fe930c4113d_12 16) = (true, true, false) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第三十七条　收费公路经营管理者对收费公路进行大修、改建等，影响车辆正常通行时，应当将工程施工信息提前五日向社会公布，并按期施工、竣工。
收费公路经营管理者进行收费公路的养护作业，应当按照有关规定设置道路交通标志和安全设施，加强养护作业人员和现场的安全管理，不得影响车辆通行安全。
提前量 · 「提前五日」
-/
def check_1fe930c4113d_37 := leadDifference 5
theorem rule_1fe930c4113d_37 (actual : Nat) : check_1fe930c4113d_37 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_1fe930c4113d_37 4, check_1fe930c4113d_37 5, check_1fe930c4113d_37 6) = (-1, 0, 1) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第五十八条　高速公路和其他封闭式收费公路的收费站区分为主线收费站区和匝道收费站区。
主线收费站区的范围：高速公路和其他封闭式收费公路建筑控制区以内，主线收费站收费亭中心线位置向公路纵向延伸各不超过三百米的范围。
匝道收费站区的范围：高速公路和其他封闭式收费公路建筑控制区以内，匝道收费站收费亭中心线位置向公路纵向延伸各不超过一百五十米的范围。
非封闭式收费公路的收费站区：收费公路建筑控制区以内，收费站收费亭中心线位置向公路纵向延伸各不超过一百五十米的范围。
高速公路服务区的范围：高速公路隔离栅以内，单侧驶入服务区的减速车道起点至驶离服务区的加速车道终点之间的区域。
数量上限 · 「不超过三百米」
-/
def check_1fe930c4113d_58 := ceilingMet 300
theorem rule_1fe930c4113d_58 (actual : Nat) : check_1fe930c4113d_58 actual = true ↔ actual - 300 = 0 :=
  ceiling_excess 300 actual
example : (check_1fe930c4113d_58 299, check_1fe930c4113d_58 300, check_1fe930c4113d_58 301) = (true, true, false) := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第二十六条　教育督导机构根据本行政区域内学校布局以及办学规模等情况划分教育督导责任区。
教育督导机构应当指派督学对教育督导责任区内学校开展经常性督导，每月至少一次。教育督导责任区经常性督导工作规程由省教育督导机构另行制定。
数量下限 · 「至少一次」
-/
def check_762e8b9b192b_26 := floorMet 1
theorem rule_762e8b9b192b_26 (actual : Nat) : check_762e8b9b192b_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_762e8b9b192b_26 0, check_762e8b9b192b_26 1, check_762e8b9b192b_26 2) = (false, true, true) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文
第二条　本省行政区域内未满十八周岁公民的保护，适用本条例。
未满周岁 · 「未满十八周岁」
-/
def check_46d6ebc11c89_2 := younger 18
theorem rule_46d6ebc11c89_2 (actual : Nat) : check_46d6ebc11c89_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_46d6ebc11c89_2 17, check_46d6ebc11c89_2 18, check_46d6ebc11c89_2 19) = (true, false, false) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第四条　村民委员会每届任期五年，届满应当及时进行换届选举。村民委员会成员可以连选连任。
因特殊原因需要提前或者延期换届选举的，由村民委员会提出申请，村民会议或者村民代表会议讨论通过后，经乡镇人民政府报请县（市、区）人民政府批准。提前或者延期一般不得超过一年。
因区划调整需要重新组建村民委员会的，应当自区划批复之日起六个月内进行选举。
数量上限 · 「不得超过一年」
-/
def check_64d5cea611c1_4 := ceilingMet 1
theorem rule_64d5cea611c1_4 (actual : Nat) : check_64d5cea611c1_4 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_64d5cea611c1_4 0, check_64d5cea611c1_4 1, check_64d5cea611c1_4 2) = (true, true, false) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第十二条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，依法享有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
选民的年龄计算从出生日到选举日，以居民身份证登记的出生日期为准。暂无居民身份证的，以户口簿登记的出生日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_64d5cea611c1_12 := floorMet 18
theorem rule_64d5cea611c1_12 (actual : Nat) : check_64d5cea611c1_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_64d5cea611c1_12 17, check_64d5cea611c1_12 18, check_64d5cea611c1_12 19) = (false, true, true) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第十六条　村民委员会成员候选人由村党组织或者登记参加选举的村民提名推荐。村民提名村民委员会成员候选人的，应当由村民选举委员会组织过半数登记参加选举的村民提名推选。候选人的名额应当多于应选名额。
提名推荐候选人，应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。被开除中国共产党党籍，因犯罪受过刑事处罚，利用宗族或者黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
过半数 · 「过半数」
-/
def check_64d5cea611c1_16 := moreThanHalf
theorem rule_64d5cea611c1_16 (total yes : Nat) :
    check_64d5cea611c1_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64d5cea611c1_16 6 3, check_64d5cea611c1_16 6 4, check_64d5cea611c1_16 5 3, check_64d5cea611c1_16 5 6, check_64d5cea611c1_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第二十五条　登记参加选举的村民，选举期间因外出、健康等原因不能参加投票的，可以书面委托本村有选举权的近亲属或者其他选民代为投票。无法及时办理书面委托的，可以采取村具体选举办法认可的形式办理委托投票手续。
同一受委托人接受委托不得超过三人。被确定为村民委员会成员候选人的，不得接受委托。
数量上限 · 「不得超过三人」
-/
def check_64d5cea611c1_25 := ceilingMet 3
theorem rule_64d5cea611c1_25 (actual : Nat) : check_64d5cea611c1_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_64d5cea611c1_25 2, check_64d5cea611c1_25 3, check_64d5cea611c1_25 4) = (true, true, false) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第四十二条　村民委员会成员因被罢免、辞职、职务自行终止等原因出缺的，可以由村民会议或者村民代表会议参照本办法以及村具体选举办法规定的程序进行补选。候选人获得参加村民会议的村民过半数或者村民代表会议组成人员的三分之二以上赞成票的，始得当选。补选结果应当公布。补选的村民委员会成员，其任职期限到本届村民委员会任期届满时止。
补选时，村民委员会没有妇女成员的，应当至少补选一名妇女成员。
距离村民委员会换届选举时间不足一年且不影响工作的，可以不进行补选。
过半数 · 「过半数」
-/
def check_64d5cea611c1_42 := moreThanHalf
theorem rule_64d5cea611c1_42 (total yes : Nat) :
    check_64d5cea611c1_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64d5cea611c1_42 6 3, check_64d5cea611c1_42 6 4, check_64d5cea611c1_42 5 3, check_64d5cea611c1_42 5 6, check_64d5cea611c1_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第十五条　检验检测机构应当将检验检测活动的原始记录、检验检测报告归档保存，保存期限不得少于六年。法律、法规和部门规章对保存期限另有规定的，从其规定。
数量下限 · 「不得少于六年」
-/
def check_b8e7e3acf88d_15 := floorMet 6
theorem rule_b8e7e3acf88d_15 (actual : Nat) : check_b8e7e3acf88d_15 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_b8e7e3acf88d_15 5, check_b8e7e3acf88d_15 6, check_b8e7e3acf88d_15 7) = (false, true, true) := by decide

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文
第五十一条　各级福利彩票公益金每年安排不低于百分之二十的经费用于残疾人事业。各级体育部门每年在体育彩票的本级留成公益金群众体育经费中，安排一定经费用于支持残疾人体育事业。
比例下限 · 「不低于百分之二十」
-/
def check_fa87354493a0_51 := fractionMin 20 100
theorem rule_fa87354493a0_51 (total part : Nat) :
    check_fa87354493a0_51 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_fa87354493a0_51 100 19, check_fa87354493a0_51 100 20, check_fa87354493a0_51 100 21, check_fa87354493a0_51 0 0, check_fa87354493a0_51 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文
第六十一条　行政服务机构、社区服务机构以及供水、供电、供气、供热等公共服务机构，应当设置低位服务台或者无障碍服务窗口，配备必要的无障碍设备和辅助器具，为残疾人提供无障碍服务。
公开出版发行的影视类录像制品应当加配字幕。
电视台应当每周至少一次免费开播手语新闻节目，并加配字幕，条件具备的每天至少播放一次，并逐步扩大节目范围。
电信、互联网经营者应当创造条件，为有需求的残疾人提供无障碍服务。音视频以及多媒体设备、移动智能终端设备、电信终端设备制造者应当提供与无障碍信息交流服务相衔接的技术、产品。
数量下限 · 「至少一次」
-/
def check_fa87354493a0_61 := floorMet 1
theorem rule_fa87354493a0_61 (actual : Nat) : check_fa87354493a0_61 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fa87354493a0_61 0, check_fa87354493a0_61 1, check_fa87354493a0_61 2) = (false, true, true) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第二十条　对非正常死亡、身份确认的逝者遗体，有关部门根据工作需要可以向殡仪馆书面提出保留遗体的意见并明确保存期限。保存期限一般不得超过三个月，因特殊案情需要保存的除外。
无保留遗体通知或者有关部门通知的遗体保存期限届满，丧事承办人不签署同意火化确认书又无正当理由，殡仪馆书面告知六十日后丧事承办人仍不办理的，或者无法联系到丧事承办人，殡仪馆在当地主要媒体公告满一百八十日的，可以在书面告知有关部门并向当地民政部门报告后，按照相关程序和礼仪火化遗体，并将相关影像资料存入业务档案。
数量上限 · 「不得超过三个月」
-/
def check_13b1277af2ef_20 := ceilingMet 3
theorem rule_13b1277af2ef_20 (actual : Nat) : check_13b1277af2ef_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_13b1277af2ef_20 2, check_13b1277af2ef_20 3, check_13b1277af2ef_20 4) = (true, true, false) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第五十条　殡葬服务单位有下列情形之一的，由民政部门责令限期改正，给予警告；有违法所得的，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款：
（一）不按照本条例规定接运遗体、火化遗体、出具火化证明或者处理骨灰的；
（二）预签墓（格）位安葬服务合同的；
（三）违反本条例规定提供墓（格）位的。
违反本条例第二十八条第二款规定，误导、捆绑或者强制提供殡葬服务，或者有不正当价格行为的，由市场监督管理部门依法查处；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_13b1277af2ef_50 := scaledBand 1 3
theorem rule_13b1277af2ef_50 (base paid : Nat) :
    check_13b1277af2ef_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_13b1277af2ef_50 101 100, check_13b1277af2ef_50 101 101, check_13b1277af2ef_50 101 303, check_13b1277af2ef_50 101 304, check_13b1277af2ef_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文
第二十一条　民兵预备役人员平时的政治教育，应当以民兵干部、基干民兵和预备役部队官兵为重点对象。基干民兵、预备役部队官兵每年集中进行政治教育的时间不少于十六课时。普通民兵的政治教育，结合组织整顿、征兵和重大节日活动等时机进行，每年不少于两次。
民兵、预备役部队训练期间的政治教育应当纳入训练计划，统一安排和组织实施。
县（市、区）人民武装部和预备役团分别负责对民兵、预备役部队官兵政治教育进行检查和考核。
数量下限 · 「不少于两次」
-/
def check_3c2745aeaba3_21 := floorMet 2
theorem rule_3c2745aeaba3_21 (actual : Nat) : check_3c2745aeaba3_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3c2745aeaba3_21 1, check_3c2745aeaba3_21 2, check_3c2745aeaba3_21 3) = (false, true, true) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文
第三十七条　破坏气象探测环境的，责任人必须按照标准及时整改。无法整改或者整改后仍达不到标准的，应当由地方人民政府组织建设符合标准的探测场地及相关基础设施，有关费用由责任人承担。
确因实施城市规划或者国家和省重点工程建设需要，必须迁移气象台站或者其气象设施的，拆迁人必须报省级以上气象主管机构批准。迁移、重建气象台站或者气象设施的费用由拆迁人承担。
迁移气象台站的，应当进行对比观测，对比观测时间不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_4eaed6f18972_37 := floorMet 1
theorem rule_4eaed6f18972_37 (actual : Nat) : check_4eaed6f18972_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4eaed6f18972_37 0, check_4eaed6f18972_37 1, check_4eaed6f18972_37 2) = (false, true, true) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文
第十条　编制水土保持规划，应当遵循统筹协调、分类指导的原则，与主体功能区规划、土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调。
水行政主管部门应当在编制水土保持规划过程中采取论证会、听证会或者其他方式征求有关单位、专家和公众的意见。水土保持规划草案应当向社会公告，公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_b711265250c9_10 := floorMet 30
theorem rule_b711265250c9_10 (actual : Nat) : check_b711265250c9_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b711265250c9_10 29, check_b711265250c9_10 30, check_b711265250c9_10 31) = (false, true, true) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第十八条　用于水域治安防范的视频监控设备，应当与公安机关联网。视频监控资料保存时间不得少于三十日，但法律、行政法规另有规定的，从其规定。
数量下限 · 「不得少于三十日」
-/
def check_0ff3dfd51d73_18 := floorMet 30
theorem rule_0ff3dfd51d73_18 (actual : Nat) : check_0ff3dfd51d73_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0ff3dfd51d73_18 29, check_0ff3dfd51d73_18 30, check_0ff3dfd51d73_18 31) = (false, true, true) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文
第二十八条　在水库水域从事水产养殖，应当符合水功能区划、水库管理和保护规划、渔业养殖规划、水质保护目标和水库安全运行要求，依法领取养殖证。
承包水库水域从事水产养殖的，应当与水库管理单位签订协议，实行有偿使用。协议应当明确水产养殖服从水库蓄洪、泄洪和抗旱调水的要求，承包期限每次一般不超过五年。
数量上限 · 「不超过五年」
-/
def check_d62f180aa3a4_28 := ceilingMet 5
theorem rule_d62f180aa3a4_28 (actual : Nat) : check_d62f180aa3a4_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d62f180aa3a4_28 4, check_d62f180aa3a4_28 5, check_d62f180aa3a4_28 6) = (true, true, false) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第十八条　因工程建设等需要建设临时港口设施使用港口岸线的，使用人应当向交通运输主管部门提出书面申请，说明港口岸线临时使用的期限、范围、功能、恢复措施等事项。
建设临时港口设施，申请使用沿江、沿海和京杭运河港口岸线的，由设区的市交通运输主管部门受理并审批，许可决定报省交通运输主管部门备案；申请使用其他港口岸线的，由县（市、区）交通运输主管部门受理并审批，许可决定报设区的市交通运输主管部门备案。
建设临时港口设施使用内河港口岸线的期限自获得许可之日起不得超过六个月，使用沿江、沿海港口岸线的期限不得超过一年；期满需要续期使用的，续期最长不得超过工程建设期限。因国家和省重大工程建设项目需要，建设临时港口设施使用港口岸线的期限，可以根据工程建设期限确定。
临时使用的港口岸线，不得建设永久性设施。建设的临时性设施，岸线使用人应当自使用期满后三个月内自行拆除，恢复岸线原貌。
数量上限 · 「不得超过六个月」
-/
def check_cea0c0e1bcaa_18 := ceilingMet 6
theorem rule_cea0c0e1bcaa_18 (actual : Nat) : check_cea0c0e1bcaa_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_cea0c0e1bcaa_18 5, check_cea0c0e1bcaa_18 6, check_cea0c0e1bcaa_18 7) = (true, true, false) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第三十六条　违反本条例第十五条第一款规定，同一项目用海化整为零、分解报批骗取批准，非法占用海域的，由自然资源行政主管部门责令退还非法占用的海域，恢复海域原状，没收违法所得，并处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下的罚款；骗取批准进行围海、填海活动的，并处非法占用海域期间内该海域面积应缴纳的海域使用金十倍以上二十倍以下的罚款。
倍数罚款 · 「五倍以上十五倍以下的罚款」
-/
def check_4a1e892b9c1c_36 := scaledBand 5 15
theorem rule_4a1e892b9c1c_36 (base paid : Nat) :
    check_4a1e892b9c1c_36 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 10 * base :=
  scaled_offset 5 15 base paid (by decide)
example : (check_4a1e892b9c1c_36 101 504, check_4a1e892b9c1c_36 101 505, check_4a1e892b9c1c_36 101 1515, check_4a1e892b9c1c_36 101 1516, check_4a1e892b9c1c_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第三十八条　违反本条例第二十九条第四项规定，擅自改变经批准的海域用途的，责令限期改正，没收违法所得，并按本条规定处以罚款；拒不改正的，由批准海域使用权的人民政府收回海域使用权，由颁发不动产权属证书的不动产登记机构注销不动产权属证书：
（一）擅自将非填海用途改为填海的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金十倍以上十五倍以下的罚款；
（二）擅自将非围海用途改为围海的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金八倍以上十二倍以下的罚款；
（三）擅自将海域用途作其他改变的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金五倍以上十倍以下的罚款。
倍数罚款 · 「十倍以上十五倍以下的罚款」
-/
def check_4a1e892b9c1c_38 := scaledBand 10 15
theorem rule_4a1e892b9c1c_38 (base paid : Nat) :
    check_4a1e892b9c1c_38 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 5 * base :=
  scaled_offset 10 15 base paid (by decide)
example : (check_4a1e892b9c1c_38 101 1009, check_4a1e892b9c1c_38 101 1010, check_4a1e892b9c1c_38 101 1515, check_4a1e892b9c1c_38 101 1516, check_4a1e892b9c1c_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第十九条　经营者提供的商品或者服务不符合质量要求的，消费者可以依照国家规定、当事人约定退货，或者要求经营者履行更换、修理等义务。经营者应当在国家规定或者其承诺的期限内，及时履行退货、退款、更换、重作、修理等义务。履行义务的期限自经营者向消费者交付商品或者提供服务完结之日起计算；需要经营者安装调试后方能使用的商品，自安装调试完毕之日起计算，但因消费者原因未及时安装调试的除外。
经营者履行修理义务的期限不得少于六个月，但低值易耗商品除外。商品房、汽车等特殊商品，国家另有规定的，从其规定。
数量下限 · 「不得少于六个月」
-/
def check_5105daa0642a_19 := floorMet 6
theorem rule_5105daa0642a_19 (actual : Nat) : check_5105daa0642a_19 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_5105daa0642a_19 5, check_5105daa0642a_19 6, check_5105daa0642a_19 7) = (false, true, true) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第三十九条　从事住宅装饰装修的经营者，应当与消费者订立书面合同，约定装饰装修工程的项目、施工方案、标准、期限、质量、价格、室内环境检测指标、保修内容、保修期限、质量要求和质量验收方式、施工安全责任、违约责任等内容；经营者提供装饰装修材料的，还应当书面约定材料的名称、规格、价格、环保和安全指标、等级等，材料应当经消费者验收、认可。
从事住宅装饰装修的经营者，应当保证质量，不得偷工减料。提供的装饰装修材料应当符合国家规定的环保要求。因经营者的原因需要返工、重作的，经营者应当免费返工、重作。
装饰装修工程的质保期限自工程竣工验收合格之日起不少于二年，有防水要求的厨房、卫生间和外墙面等部位的防渗漏质保期限不少于五年。质保期限内因维修产生的费用由经营者承担。
数量下限 · 「不少于二年」
-/
def check_5105daa0642a_39 := floorMet 2
theorem rule_5105daa0642a_39 (actual : Nat) : check_5105daa0642a_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5105daa0642a_39 1, check_5105daa0642a_39 2, check_5105daa0642a_39 3) = (false, true, true) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第七十条　实施消防监督检查不得少于两人，并应当出示证件。
消防监督检查人员可以进入单位、场所进行检查，测试消防设施，调阅有关资料，询问、了解有关情况。对检查发现的可能严重威胁公共安全的火灾隐患，按照有关规定对危险部位或者场所采取临时查封措施；对检查发现不合格消防产品和国家明令淘汰的消防产品的情况通报市场监督管理部门。监督检查应当尽量避免或者减少对被检查单位、场所正常工作、生活和生产经营活动的影响。
数量下限 · 「不得少于两人」
-/
def check_01a9c73ee46d_70 := floorMet 2
theorem rule_01a9c73ee46d_70 (actual : Nat) : check_01a9c73ee46d_70 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_01a9c73ee46d_70 1, check_01a9c73ee46d_70 2, check_01a9c73ee46d_70 3) = (false, true, true) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第三十八条　违反本条例规定，无证经营水产苗种的，由县级以上地方人民政府渔业渔政主管部门责令停止经营，没收水产苗种和违法所得，并处水产苗种价值一倍以上十倍以下的罚款。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_9467bd115ba2_38 := scaledBand 1 10
theorem rule_9467bd115ba2_38 (base paid : Nat) :
    check_9467bd115ba2_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_9467bd115ba2_38 101 100, check_9467bd115ba2_38 101 101, check_9467bd115ba2_38 101 1010, check_9467bd115ba2_38 101 1011, check_9467bd115ba2_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第四十二条　违反本条例规定，使用含有毒有害物质的钓饵、窝料和添加剂垂钓，或者在水产种质资源保护区所在湖泊水域，使用多杆、多钩等器具和鱼虾类活体水生生物垂钓，使用可视化设备、遥控器具垂钓，或者利用船、艇、筏、浮具等辅助垂钓的，由县级以上地方人民政府渔业渔政主管部门或者其所属的渔政渔港监督管理机构责令改正，没收渔获物、违法所得和渔具，可以并处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_9467bd115ba2_42 := ceilingMet 2000000
theorem rule_9467bd115ba2_42 (actual : Nat) : check_9467bd115ba2_42 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_9467bd115ba2_42 1999999, check_9467bd115ba2_42 2000000, check_9467bd115ba2_42 2000001) = (true, true, false) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文
第二条　在本省行政区域以及毗邻海域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
江河、湖泊、海域等的湿地保护、利用、修复及相关管理活动，还应当适用水资源管理、河道管理、水库管理、湖泊保护、防洪、水污染防治、海洋环境保护、长江保护、水路交通运输、渔业、海域使用管理等有关法律法规的规定。
数量上限 · 「不超过六米」
-/
def check_76bd6ac33b75_2 := ceilingMet 6
theorem rule_76bd6ac33b75_2 (actual : Nat) : check_76bd6ac33b75_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_76bd6ac33b75_2 5, check_76bd6ac33b75_2 6, check_76bd6ac33b75_2 7) = (true, true, false) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文
第二十一条　建设项目确需临时占用湿地的，应当依据土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对用地单位或者个人恢复湿地的情况进行监督。
因抢险救灾、防洪、疫情防控等紧急情形需要临时占用湿地的，依照有关法律法规规定执行。
数量上限 · 「不得超过二年」
-/
def check_76bd6ac33b75_21 := ceilingMet 2
theorem rule_76bd6ac33b75_21 (actual : Nat) : check_76bd6ac33b75_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_76bd6ac33b75_21 1, check_76bd6ac33b75_21 2, check_76bd6ac33b75_21 3) = (true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第三十条　燃气经营者应当增强储气能力，保障燃气正常供应，不得擅自降压、停止供气、更换气种或者迁移燃气供应站点；确需降压、停止供气、更换气种或者迁移燃气供应站点的，应当向燃气主管部门报告，并对用户的燃气供应事宜作出妥善安排。
管道燃气经营者因燃气工程施工、设施检修等情况，确需降压或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知。因突发事件或者燃气设施抢修等紧急情况，确需降压或者停气的，应当及时告知用户；恢复供气应当事先通知用户。
提前量 · 「提前四十八小时」
-/
def check_bd58f25bb91e_30 := leadDifference 48
theorem rule_bd58f25bb91e_30 (actual : Nat) : check_bd58f25bb91e_30 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_bd58f25bb91e_30 47, check_bd58f25bb91e_30 48, check_bd58f25bb91e_30 49) = (-1, 0, 1) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第六十三条　违反本条例第三十三第三款，第三十七条第一款第一项至第六项规定的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「十万元以下罚款」
-/
def check_bd58f25bb91e_63 := ceilingMet 10000000
theorem rule_bd58f25bb91e_63 (actual : Nat) : check_bd58f25bb91e_63 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_bd58f25bb91e_63 9999999, check_bd58f25bb91e_63 10000000, check_bd58f25bb91e_63 10000001) = (true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第五十一条　物业服务收费应当明码标价，物业服务企业应当在物业管理区域内显著位置，将服务内容、服务标准、收费项目、收费标准等有关情况如实公示。
物业服务企业应当按照物业服务合同的约定定期将物业费和经营设施收益收支情况、公共水电费分摊情况如实公示。
物业服务企业可以根据物业服务合同预收物业费，但是预收物业费的期限最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_4ba1afce5484_51 := ceilingMet 1
theorem rule_4ba1afce5484_51 (actual : Nat) : check_4ba1afce5484_51 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4ba1afce5484_51 0, check_4ba1afce5484_51 1, check_4ba1afce5484_51 2) = (true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第五十五条　业主依照法定程序共同决定解聘物业服务企业的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务企业，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务企业损失的，除不可归责于业主的事由外，业主应当赔偿损失。
提前量 · 「提前六十日」
-/
def check_4ba1afce5484_55 := leadDifference 60
theorem rule_4ba1afce5484_55 (actual : Nat) : check_4ba1afce5484_55 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_4ba1afce5484_55 59, check_4ba1afce5484_55 60, check_4ba1afce5484_55 61) = (-1, 0, 1) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第五十六条　物业服务合同期限届满九十日前，业主委员会应当组织召开业主大会会议，决定续聘或者另聘物业服务企业，并将决定书面通知原物业服务企业，但是合同对通知期限另有约定的除外；同时书面告知物业所在地的县（市、区）物业管理行政主管部门和街道办事处（乡镇人民政府），并在物业管理区域显著位置公告。 
物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外；同时书面告知物业所在地的县（市、区）物业管理行政主管部门和街道办事处（乡镇人民政府），并在物业管理区域显著位置公告。
业主依法共同决定续聘的，业主委员会应当在物业服务合同期限届满前与原物业服务企业续签物业服务合同。
物业服务合同期限届满，业主没有依法作出续聘或者另聘决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知另一方当事人；同时书面告知物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府），并在物业管理区域显著位置公告。
提前量 · 「提前六十日」
-/
def check_4ba1afce5484_56 := leadDifference 60
theorem rule_4ba1afce5484_56 (actual : Nat) : check_4ba1afce5484_56 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_4ba1afce5484_56 59, check_4ba1afce5484_56 60, check_4ba1afce5484_56 61) = (-1, 0, 1) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第六十三条　  物业管理区域内规划用于停放汽车的车位、车库，建设单位应当首先满足本区域内业主的停车需要，其归属由当事人通过出售、附赠或者出租等方式约定。
建设单位办理商品房房屋预销售登记后出售或者附赠的车位、车库，应当明示并在物业管理区域内显著位置公示拟出售车位、车库的产权证明文件和出售价格。拟出售车位、车库数量少于本区域要求购买车位、车库业主的房屋套数时，应当通过抽签等公平方式确定，每户业主只能购买一个车位或者车库。
建设单位未出售或者未附赠的车位、车库，应当优先出租给本区域内业主，租金按照价格行政主管部门核定的标准执行；业主要求承租车位、车库的，建设单位不得只售不租。拟出租车位、车库数量少于本区域要求承租车位、车库业主的房屋套数时，应当通过抽签等公平方式确定给未购买或者未受赠车位、车库的业主，每户业主只能承租一个车位或者车库。
在首先满足本物业管理区域内业主的购买和承租需要后还有多余车位、车库的，可以出租给本物业管理区域外的使用人，但租赁期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_4ba1afce5484_63 := ceilingMet 6
theorem rule_4ba1afce5484_63 (actual : Nat) : check_4ba1afce5484_63 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_4ba1afce5484_63 5, check_4ba1afce5484_63 6, check_4ba1afce5484_63 7) = (true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第六十七条　  物业管理区域内依法配建的人民防空工程，应当按照设计文件在实地标注。
物业管理区域内依法配建的人民防空工程平时用作停车位的，应当向业主开放，出租的租赁期限不得超过三年，不得将停车位出售、附赠。
人民防空工程平时用作停车位收取的汽车停放费、租金，应当依照有关规定，用于该人民防空工程设施的维护管理和停车管理的必要支出，有剩余费用的按照本条例第六十六条第一款规定使用。管理办法和具体收费标准由省价格行政主管部门会同物业管理、人防等行政主管部门制定并公布。
数量上限 · 「不得超过三年」
-/
def check_4ba1afce5484_67 := ceilingMet 3
theorem rule_4ba1afce5484_67 (actual : Nat) : check_4ba1afce5484_67 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4ba1afce5484_67 2, check_4ba1afce5484_67 3, check_4ba1afce5484_67 4) = (true, true, false) := by decide

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文
第三十一条　违反本条例第二十三条第一款规定，移植树龄十年以上林木或者未经批准采伐珍贵树木的，由所在地林业行政主管部门责令补种移植株数十倍的树木，没收移植的林木或者移植林木所得，并处移植林木价值三倍以上十倍以下的罚款；拒不补种树木或者补种不符合国家有关规定的，由所在地林业行政主管部门代为补种，所需费用由违法者承担。
倍数罚款 · 「三倍以上十倍以下的罚款」
-/
def check_d0f5e6a79d4f_31 := scaledBand 3 10
theorem rule_d0f5e6a79d4f_31 (base paid : Nat) :
    check_d0f5e6a79d4f_31 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 7 * base :=
  scaled_offset 3 10 base paid (by decide)
example : (check_d0f5e6a79d4f_31 101 302, check_d0f5e6a79d4f_31 101 303, check_d0f5e6a79d4f_31 101 1010, check_d0f5e6a79d4f_31 101 1011, check_d0f5e6a79d4f_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文
第三十二条　违反本条例第二十五条规定，开发利用经营活动造成生态公益林毁坏的，由林业行政主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，并处毁坏林木价值三倍以上五倍以下的罚款；拒不补种树木或者补种不符合国家有关规定的，由林业行政主管部门代为补种，所需费用由违法者承担。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_d0f5e6a79d4f_32 := scaledBand 3 5
theorem rule_d0f5e6a79d4f_32 (base paid : Nat) :
    check_d0f5e6a79d4f_32 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_d0f5e6a79d4f_32 101 302, check_d0f5e6a79d4f_32 101 303, check_d0f5e6a79d4f_32 101 505, check_d0f5e6a79d4f_32 101 506, check_d0f5e6a79d4f_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文
第五十八条　工业涂装、包装印刷、木材加工、纺织等行业企业应当使用低挥发性有机物含量的涂料、油墨、胶粘剂、清洗剂等，并建立台账，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_494db03361b4_58 := floorMet 3
theorem rule_494db03361b4_58 (actual : Nat) : check_494db03361b4_58 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_494db03361b4_58 2, check_494db03361b4_58 3, check_494db03361b4_58 4) = (false, true, true) := by decide

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文
第二十九条　省农业农村主管部门主管全省水生生物增殖放流工作。设区的市、县（市、区）农业农村主管部门负责本行政区域内水生生物增殖放流的组织、协调与监督管理。
单位和个人自行开展规模性水生生物增殖放流活动的，应当按照国家规定提前十五日向当地农业农村主管部门报告增殖放流的种类、数量、规格、时间和地点等事项，接受监督检查。
农业农村主管部门根据国家和省有关规定，确定应当报告并接受监督检查的增殖放流活动的具体规模标准，并向社会公布。
提前量 · 「提前十五日」
-/
def check_022ee3b00685_29 := leadDifference 15
theorem rule_022ee3b00685_29 (actual : Nat) : check_022ee3b00685_29 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_022ee3b00685_29 14, check_022ee3b00685_29 15, check_022ee3b00685_29 16) = (-1, 0, 1) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文
第六十四条　违反本条例第四十五条第一款规定，未取得国家规定的资质从事专利代理业务的，责令停止违法行为，没收违法所得，并处违法所得一倍以上五倍以下的罚款。
违反本条例第四十五条第二款、第三款规定，专利代理机构就同一专利申请或者专利权的事务接受有利益冲突的其他当事人的委托，指派专利代理师承办与其本人或者其近亲属有利益冲突的专利代理业务，或者泄露委托人的发明创造内容的，责令限期改正，予以警告，可以处十万元以下的罚款；情节严重或者逾期未改正的，提请国务院专利行政部门依法处理。
违反本条例第四十五条第二款、第三款规定，专利代理师自行接受委托办理专利代理业务，或者泄露委托人的发明创造内容的，责令限期改正，予以警告，可以处五万元以下的罚款；情节严重或者逾期未改正的，提请国务院专利行政部门依法处理。
专利侵权纠纷经行政裁决、司法判决后，侵权人再次侵犯同一专利权的，责令侵权人停止侵权，没收违法所得，并可以处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处二十万元以下的罚款。
本条规定的行政处罚，由省、设区的市知识产权部门具体实施。
罚款上限 · 「五万元以下的罚款」
-/
def check_62f02681b3e1_64 := ceilingMet 5000000
theorem rule_62f02681b3e1_64 (actual : Nat) : check_62f02681b3e1_64 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_62f02681b3e1_64 4999999, check_62f02681b3e1_64 5000000, check_62f02681b3e1_64 5000001) = (true, true, false) := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文
第五十五条　参保单位未按时足额缴纳社会保险费的，由社会保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由社会保险行政部门或者税务机关处欠缴数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c4ffbea6240c_55 := scaledBand 1 3
theorem rule_c4ffbea6240c_55 (base paid : Nat) :
    check_c4ffbea6240c_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c4ffbea6240c_55 101 100, check_c4ffbea6240c_55 101 101, check_c4ffbea6240c_55 101 303, check_c4ffbea6240c_55 101 304, check_c4ffbea6240c_55 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
