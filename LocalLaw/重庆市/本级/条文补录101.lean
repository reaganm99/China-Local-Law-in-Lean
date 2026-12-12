import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文
第四十条　违反本条例规定，为明知是假冒专利提供运输、仓储、隐匿、广告、展示等便利条件的，由专利管理部门责令改正，没收违法所得。拒不改正的，处违法所得一倍以上三倍以下的罚款；没有违法所得的，处二万元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c490ba76abd3_40 := scaledBand 1 3
theorem rule_c490ba76abd3_40 (base paid : Nat) :
    check_c490ba76abd3_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c490ba76abd3_40 101 100, check_c490ba76abd3_40 101 101, check_c490ba76abd3_40 101 303, check_c490ba76abd3_40 101 304, check_c490ba76abd3_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文
第二十三条　以师承方式学习中医或者经多年实践医术确有专长的人员，由至少两名中医医师推荐，经市中医药主管部门组织实践技能和效果考核合格后，可以取得中医（专长）医师资格。
市、区县（自治县）中医药主管部门应当对中医（专长）医师资格考核报名资料真实性、医学渊源、中医药技术方法独特性、安全性和医学伦理等进行审核。
数量下限 · 「至少两名」
-/
def check_d630eb2dfddc_23 := floorMet 2
theorem rule_d630eb2dfddc_23 (actual : Nat) : check_d630eb2dfddc_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d630eb2dfddc_23 1, check_d630eb2dfddc_23 2, check_d630eb2dfddc_23 3) = (false, true, true) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文
第七条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
暂缓入学、休学、复学、转学的，其父母或者其他法定监护人应当按照本市义务教育阶段学校学籍管理规定办理相关手续。
年满周岁 · 「年满六周岁」
-/
def check_309203bf7c3a_7 := floorMet 6
theorem rule_309203bf7c3a_7 (actual : Nat) : check_309203bf7c3a_7 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_309203bf7c3a_7 5, check_309203bf7c3a_7 6, check_309203bf7c3a_7 7) = (false, true, true) := by decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文
第十条　乡、民族乡、镇人民代表大会会议，必须有三分之二以上代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_2469a33f4d6e_10 := fractionMin 2 3
theorem rule_2469a33f4d6e_10 (total part : Nat) :
    check_2469a33f4d6e_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_2469a33f4d6e_10 3 1, check_2469a33f4d6e_10 3 2, check_2469a33f4d6e_10 3 3, check_2469a33f4d6e_10 0 0, check_2469a33f4d6e_10 3 4) =
    (false, true, true, false, false) := by decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文
第十六条　乡、民族乡、镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由主席团交有关机关和组织研究处理，并从交办之日起两个月内办结并书面答复代表。个别确实需要延长办理期限的，最迟不得超过四个月。对迫切需要办理又有条件办理的，有关机关和组织应当在会议期间办理或者提出办理方案答复代表。
乡、民族乡、镇人民代表大会代表建议、批评和意见的办理情况，有关机关和组织应当向本级人民代表大会主席团书面报告，并印发下一年第一次人民代表大会会议。代表建议、批评和意见及其办理情况，应当予以公开。
数量上限 · 「不得超过四个月」
-/
def check_2469a33f4d6e_16 := ceilingMet 4
theorem rule_2469a33f4d6e_16 (actual : Nat) : check_2469a33f4d6e_16 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_2469a33f4d6e_16 3, check_2469a33f4d6e_16 4, check_2469a33f4d6e_16 5) = (true, true, false) := by decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文
第十七条　乡、民族乡、镇人民代表大会进行选举和作出决议、决定，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2469a33f4d6e_17 := moreThanHalf
theorem rule_2469a33f4d6e_17 (total yes : Nat) :
    check_2469a33f4d6e_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2469a33f4d6e_17 6 3, check_2469a33f4d6e_17 6 4, check_2469a33f4d6e_17 5 3, check_2469a33f4d6e_17 5 6, check_2469a33f4d6e_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文
第三十条　乡、民族乡、镇人民代表大会主席团由代表七人至十一人组成，九万人以上的，最多不超过十三人。每届人民代表大会第一次会议主席团成员候选人名单由上届人民代表大会主席团提出，在新的一届人民代表大会第一次会议预备会议上选举产生。在本届人民代表大会任期内，经代表大会预备会议通过，可以对主席团成员进行调整。
乡、民族乡、镇人民代表大会主席、副主席为主席团成员。主席或者副主席因故不能担任职务的时候，由主席团在主席团成员中决定代理人选。
主席团成员不得担任国家行政机关职务；如果担任国家行政机关职务，必须向人民代表大会辞去主席团成员的职务。
数量上限 · 「不超过十三人」
-/
def check_2469a33f4d6e_30 := ceilingMet 13
theorem rule_2469a33f4d6e_30 (actual : Nat) : check_2469a33f4d6e_30 actual = true ↔ actual - 13 = 0 :=
  ceiling_excess 13 actual
example : (check_2469a33f4d6e_30 12, check_2469a33f4d6e_30 13, check_2469a33f4d6e_30 14) = (true, true, false) := by decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文
第五十条　乡、民族乡、镇人民代表大会代表受选民的监督。选民有权罢免自己选出的代表。罢免代表须经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_2469a33f4d6e_50 := moreThanHalf
theorem rule_2469a33f4d6e_50 (total yes : Nat) :
    check_2469a33f4d6e_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2469a33f4d6e_50 6 3, check_2469a33f4d6e_50 6 4, check_2469a33f4d6e_50 5 3, check_2469a33f4d6e_50 5 6, check_2469a33f4d6e_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第三十条　人力资源服务机构开展人力资源服务时，不得有下列行为：
（一）发布虚假求职和招聘信息，或者发布的信息中包含歧视性内容；
（二）超越许可证核准的业务范围开展人力资源服务活动；
（三）伪造、涂改、出借、出租、转让人力资源服务许可证；
（四）为无合法证照的用人单位提供人力资源服务；
（五）介绍未满十六周岁的未成年人就业；
（六）为无合法身份证件的求职者提供人力资源服务；
（七）介绍求职者从事法律、法规禁止从事的职业；
（八）扣押求职者的居民身份证或者其他证件；
（九）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（十）违反规定收取服务费；
（十一）以暴力、胁迫、欺诈等方式进行人力资源服务活动；
（十二）采取不正当竞争手段从事业务活动或者损害利害关系人的合法权益；
（十三）泄露、违法使用在业务活动中收集或者知悉的用人单位商业秘密、求职者个人信息；
（十四）其他违反法律、法规规定的行为。
未满周岁 · 「未满十六周岁」
-/
def check_36aa6ed1d30c_30 := younger 16
theorem rule_36aa6ed1d30c_30 (actual : Nat) : check_36aa6ed1d30c_30 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_36aa6ed1d30c_30 15, check_36aa6ed1d30c_30 16, check_36aa6ed1d30c_30 17) = (true, false, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第三十七条　市、区县（自治县）人力资源社会保障行政部门对人力资源服务机构实施监督检查，可以采取下列措施：
（一）进入被检查单位进行检查；
（二）询问有关人员，查阅服务台账等服务信息档案；
（三）要求被检查单位提供与检查事项相关的文件资料，并作出解释和说明；
（四）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；
（五）法律、法规规定的其他措施。
市、区县（自治县）人力资源社会保障行政部门实施监督检查时，监督检查人员不得少于两人，应当出示执法证件，告知检查事项，同步形成现场检查笔录、视听资料等，对被检查单位的商业秘密和相关人员的个人信息应当予以保密。
对市、区县（自治县）人力资源社会保障行政部门依法进行的监督检查，被检查单位应当配合，如实提供相关资料和信息，不得隐瞒、拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_36aa6ed1d30c_37 := floorMet 2
theorem rule_36aa6ed1d30c_37 (actual : Nat) : check_36aa6ed1d30c_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_36aa6ed1d30c_37 1, check_36aa6ed1d30c_37 2, check_36aa6ed1d30c_37 3) = (false, true, true) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十四条　违反本条例规定，用人单位招用人员，有下列行为的，按照下列规定进行处罚：
（一）扣押求职者的居民身份证或者其他证件，以及以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物的，按照《中华人民共和国劳动合同法》的规定予以处罚。
（二）招用未满十六周岁的未成年人等法律、行政法规规定不得招用的人员的，按照《中华人民共和国劳动法》、《中华人民共和国未成年人保护法》等法律、行政法规的规定予以处罚。
（三）招用无合法身份证件的人员，由市、区县（自治县）人力资源社会保障行政部门责令改正，并处二百元以上一千元以下的罚款。
（四）泄露或者违法使用所知悉的求职者个人信息，按照有关个人信息保护的法律、行政法规的规定予以处罚。
（五）以招聘人员为名牟取不正当利益或者进行其他违法活动的，由市、区县（自治县）人力资源社会保障行政部门责令改正，并处二百元以上一千元以下的罚款；法律、法规另有规定的，从其规定。
未满周岁 · 「未满十六周岁」
-/
def check_36aa6ed1d30c_44 := younger 16
theorem rule_36aa6ed1d30c_44 (actual : Nat) : check_36aa6ed1d30c_44 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_36aa6ed1d30c_44 15, check_36aa6ed1d30c_44 16, check_36aa6ed1d30c_44 17) = (true, false, false) := by decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文
第十一条　代表团提出议案，应当经代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
代表联名提出议案，领衔代表应当向附议代表提供议案文本，使附议代表了解议案内容。附议代表应当在审阅议案文本并同意后，签名附议。有条件集体讨论的，附议代表应当参加领衔代表组织的集体讨论，取得一致意见后，签名附议。
过半数 · 「过半数」
-/
def check_60e5784da9e6_11 := moreThanHalf
theorem rule_60e5784da9e6_11 (total yes : Nat) :
    check_60e5784da9e6_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_60e5784da9e6_11 6 3, check_60e5784da9e6_11 6 4, check_60e5784da9e6_11 5 3, check_60e5784da9e6_11 5 6, check_60e5784da9e6_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文
第四十六条　表决议案，由常委会全体组成人员的过半数赞成通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_e4757f3902c2_46 := moreThanHalf
theorem rule_e4757f3902c2_46 (total yes : Nat) :
    check_e4757f3902c2_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e4757f3902c2_46 6 3, check_e4757f3902c2_46 6 4, check_e4757f3902c2_46 5 3, check_e4757f3902c2_46 5 6, check_e4757f3902c2_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第五条　市人民代表大会会议每年至少举行一次，一般于第一季度举行，会议召开的日期由市人大常委会决定并予以公布。遇有特殊情况，市人大常委会可以决定适当提前或者推迟召开会议。
市人大常委会可以授权主任会议调整市人民代表大会会议召开的日期，并予以公布。
市人大常委会认为必要，或者有五分之一以上的代表提议，可以临时召集市人民代表大会会议。
市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_d51fe30272d4_5 := fractionMin 1 5
theorem rule_d51fe30272d4_5 (total part : Nat) :
    check_d51fe30272d4_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_d51fe30272d4_5 5 0, check_d51fe30272d4_5 5 1, check_d51fe30272d4_5 5 2, check_d51fe30272d4_5 0 0, check_d51fe30272d4_5 5 6) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第十四条　市人民代表大会会议举行前，召开预备会议，选举大会主席团成员和秘书长，通过会议议程和关于会议其他准备事项的决定。
预备会议由市人大常委会主持。每届市人民代表大会第一次会议的预备会议，由上届市人大常委会主持。
预备会议选举和决定事项，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d51fe30272d4_14 := moreThanHalf
theorem rule_d51fe30272d4_14 (total yes : Nat) :
    check_d51fe30272d4_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d51fe30272d4_14 6 3, check_d51fe30272d4_14 6 4, check_d51fe30272d4_14 5 3, check_d51fe30272d4_14 5 6, check_d51fe30272d4_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第十七条　主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_d51fe30272d4_17 := moreThanHalf
theorem rule_d51fe30272d4_17 (total yes : Nat) :
    check_d51fe30272d4_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d51fe30272d4_17 6 3, check_d51fe30272d4_17 6 4, check_d51fe30272d4_17 5 3, check_d51fe30272d4_17 5 6, check_d51fe30272d4_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第四十八条　每届市人民代表大会第一次会议决定设立市人民代表大会专门委员会，并确定市人民代表大会各专门委员会的名称和职数。
设立市人民代表大会专门委员会，通过市人民代表大会各专门委员会主任委员、副主任委员和委员人选，应当单独列入会议议程。市人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，提请市人民代表大会全体会议表决，由全体代表的过半数通过。
根据需要，每届市人民代表大会第一次会议可以先行通过个别专门委员会组成人员人选。
在市人民代表大会闭会期间，市人大常委会可以任免市人民代表大会各专门委员会的个别副主任委员和部分委员。
过半数 · 「过半数」
-/
def check_d51fe30272d4_48 := moreThanHalf
theorem rule_d51fe30272d4_48 (total yes : Nat) :
    check_d51fe30272d4_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d51fe30272d4_48 6 3, check_d51fe30272d4_48 6 4, check_d51fe30272d4_48 5 3, check_d51fe30272d4_48 5 6, check_d51fe30272d4_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第七十二条　列入市人民代表大会会议议程需要表决的议案和决议、决定草案，在进行表决的市人民代表大会全体会议召开前，应当经过充分审议。代表在审议中对议案和决议、决定草案有重要不同意见的，经主席团提出，由出席会议的代表过半数同意，可以不交付表决。
较多的代表对提请表决的议案、决议、决定草案中的部分条款有不同意见的，经主席团决定，可以将部分条款分别交市人民代表大会全体会议表决。
过半数 · 「过半数」
-/
def check_d51fe30272d4_72 := moreThanHalf
theorem rule_d51fe30272d4_72 (total yes : Nat) :
    check_d51fe30272d4_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d51fe30272d4_72 6 3, check_d51fe30272d4_72 6 4, check_d51fe30272d4_72 5 3, check_d51fe30272d4_72 5 6, check_d51fe30272d4_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第七十三条　市人民代表大会全体会议表决议案或者决议、决定草案，由全体代表的过半数通过。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
表决结果由大会执行主席当场宣布。
过半数 · 「过半数」
-/
def check_d51fe30272d4_73 := moreThanHalf
theorem rule_d51fe30272d4_73 (total yes : Nat) :
    check_d51fe30272d4_73 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d51fe30272d4_73 6 3, check_d51fe30272d4_73 6 4, check_d51fe30272d4_73 5 3, check_d51fe30272d4_73 5 6, check_d51fe30272d4_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文
第三十二条　电力企业、供电企业应当依法保障电力设施正常、稳定运行，保证供电可靠性，保证供电质量符合国家规定。未保证供电质量或者违法中断供电，给用户造成损失的，应当依法承担赔偿责任。
电力行政主管部门应当加强对供电可靠性的监督，对低于有关规定的，依法予以处理。
市场主体申请接入低压供电的，供电企业接电时间不得超过八个工作日。
数量上限 · 「不得超过八个工作日」
-/
def check_f5a18c8da102_32 := ceilingMet 8
theorem rule_f5a18c8da102_32 (actual : Nat) : check_f5a18c8da102_32 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_f5a18c8da102_32 7, check_f5a18c8da102_32 8, check_f5a18c8da102_32 9) = (true, true, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第三十一条　供电企业采取中止供电措施应当按照下列要求事先通告：
（一）因电力设施计划检修需要中止供电的，供电企业应当提前七日通告用电人；
（二）因电力设施临时检修需要中止供电的，供电企业应当提前二十四小时通告用电人；
（三）因本条例第三十条第二款第三项、第四项、第八项情形需要采取中止供电措施的，供电企业应当在采取停电措施七日前通知用电人。
提前量 · 「提前七日」
-/
def check_9b38fdc929af_31 := leadDifference 7
theorem rule_9b38fdc929af_31 (actual : Nat) : check_9b38fdc929af_31 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_9b38fdc929af_31 6, check_9b38fdc929af_31 7, check_9b38fdc929af_31 8) = (-1, 0, 1) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十条　违反本条例第十二条第二项至第五项规定和第十七条第二款规定，实施危害电力建设或进行危及电力设施保护区内电力运行安全行为的，由电力行政主管部门责令改正、恢复原状、消除危险并处一万元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第一款规定，在电力设施保护区内种植高杆植物或修建建筑物、构筑物危及电力设施安全的，责令限期改正；逾期未改正的，强制拆除；危及电力设施安全的高杆植物由电力企业依法予以修剪、砍伐。
罚款上限 · 「一万元以下罚款」
-/
def check_9b38fdc929af_50 := ceilingMet 1000000
theorem rule_9b38fdc929af_50 (actual : Nat) : check_9b38fdc929af_50 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_9b38fdc929af_50 999999, check_9b38fdc929af_50 1000000, check_9b38fdc929af_50 1000001) = (true, true, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十六条　违反本条例第四十三条第一项规定，供电企业无正当理由拒绝供电，由工商行政管理部门依法处理。
违反本条例第四十三条第二项规定，不执行国家规定的电价，擅自设立收费项目或变更收费标准的，由物价行政管理部门给予警告，责令返还违法收取的费用，可并处违法收取的费用一倍以上五倍以下罚款；情节严重的，对有关主管人员和直接责任人员给予行政处分。
违反本条例第四十三条第三项至第五项规定损害用电人利益的，由电力行政主管部门给予警告，责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分；给用电人造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_9b38fdc929af_56 := scaledBand 1 5
theorem rule_9b38fdc929af_56 (base paid : Nat) :
    check_9b38fdc929af_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9b38fdc929af_56 101 100, check_9b38fdc929af_56 101 101, check_9b38fdc929af_56 101 505, check_9b38fdc929af_56 101 506, check_9b38fdc929af_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十八条　违反本条例第三十八条第一款规定窃电的，窃电者应当补交电费，按照供用电合同承担违约责任，并由电力行政主管部门责令停止违法行为，可并处应缴电费一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第三十八条第三款规定，胁迫、指使、协助他人窃电或向他人传授窃电方法的，由公安机关按照《中华人民共和国治安管理处罚法》有关规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例第三十八条第四款规定，制造窃电装置的，责令停止违法行为，没收生产工具、窃电装置及违法所得，情节严重的，可并处生产窃电装置货值金额二倍以上五倍以下罚款；销售窃电装置的，责令停止违法行为，没收窃电装置及违法所得，情节严重的，可并处销售窃电装置货值金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_9b38fdc929af_58 := scaledBand 1 5
theorem rule_9b38fdc929af_58 (base paid : Nat) :
    check_9b38fdc929af_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9b38fdc929af_58 101 100, check_9b38fdc929af_58 101 101, check_9b38fdc929af_58 101 505, check_9b38fdc929af_58 101 506, check_9b38fdc929af_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文
第十四条　自行实施转化或与他人合作实施转化的科技成果，实施转化成功投产后，成果实施单位应当连续三至五年，每年从实施该项科技成果的净收入中按照不低于百分之五的比例提取资金，对完成该项科技成果转化做出重要贡献的科技人员和其他有功人员给予奖励。
按照国家有关规定，可将上述奖励折算为相关人员的股份或出资比例。该持股人依据其所持股份或出资比例分享企业收益。
科研机构、高等学校转化职务科技成果以股份或出资比例等股权形式给予个人奖励，获奖人在取得股份、出资比例时，免缴个人所得税；取得按股份、出资比例分红或转让股权、出资比例所得时，应依法缴纳个人所得税。
比例下限 · 「不低于百分之五」
-/
def check_a891e7501187_14 := fractionMin 5 100
theorem rule_a891e7501187_14 (total part : Nat) :
    check_a891e7501187_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_a891e7501187_14 100 4, check_a891e7501187_14 100 5, check_a891e7501187_14 100 6, check_a891e7501187_14 0 0, check_a891e7501187_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第二十三条　信访人走访提出信访事项的，应当持本人有效身份证件，在有权处理的国家机关公布的来访接待时间、设立或者指定的接待场所提出，也可以预约走访。
多人采用走访形式提出共同信访事项的，应当推举不超过五人的代表。代表应当向其他信访人如实转告办理意见或者相关信息。
信访人采用口头形式提出信访事项的，信访工作人员应当记录信访人的姓名（名称）、身份证号码、联系电话、住址、请求、事实和理由等基本情况，并由信访人确认。
数量上限 · 「不超过五人」
-/
def check_1c2cf33144fc_23 := ceilingMet 5
theorem rule_1c2cf33144fc_23 (actual : Nat) : check_1c2cf33144fc_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_1c2cf33144fc_23 4, check_1c2cf33144fc_23 5, check_1c2cf33144fc_23 6) = (true, true, false) := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文
第二十四条　公共体育设施应当根据其功能、特点，按照国家有关规定，向公众免费或者优惠开放，并向公众公示收费标准、服务内容和开放时间等。
向公众开放公共体育设施收取费用的，其收费标准、收取费用的管理和使用应当依法接受财政、审计和市场监督管理等部门的监督和指导。
公共体育设施因维修等原因需要暂时停止开放的，应当提前七日向公众公示停止开放原因、停止开放时间等。涉及重大安全隐患整改等紧急情况除外。
提前量 · 「提前七日」
-/
def check_324ff434fc20_24 := leadDifference 7
theorem rule_324ff434fc20_24 (actual : Nat) : check_324ff434fc20_24 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_324ff434fc20_24 6, check_324ff434fc20_24 7, check_324ff434fc20_24 8) = (-1, 0, 1) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第四十条　下列人员享受免费乘车待遇：
（一）身高1.3米以下的儿童；
（二）残疾军人、伤残人民警察；
（三）年满六十五周岁的老年人；
（四）一级、二级残疾人。
国家和本市对享受优惠乘车待遇另有规定的，适用其规定。
除身高1.3米以下的儿童外，前述享受优惠乘车待遇的人员，未按照规定出示有效的乘车优惠凭证，或者将乘车优惠凭证转借、转让他人使用的，客运驾驶员等从业人员有权要求乘客按照普通乘客支付车费。
年满周岁 · 「年满六十五周岁」
-/
def check_e8bbcef12b25_40 := floorMet 65
theorem rule_e8bbcef12b25_40 (actual : Nat) : check_e8bbcef12b25_40 actual = true ↔ 65 - actual = 0 :=
  floor_gap 65 actual
example : (check_e8bbcef12b25_40 64, check_e8bbcef12b25_40 65, check_e8bbcef12b25_40 66) = (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第十一条　公路养护作业需要封闭公路的，或者占用半幅公路进行作业的，除紧急情况外，公路养护作业单位应当在作业开始之日至少五日前，通过媒体向社会公告施工路段、施工时间、分流路线等信息，并在施工路段前方及分流路口设置公告牌；不能绕行的，应当修建临时道路。
数量下限 · 「至少五日」
-/
def check_bd6e978d743a_11 := floorMet 5
theorem rule_bd6e978d743a_11 (actual : Nat) : check_bd6e978d743a_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_bd6e978d743a_11 4, check_bd6e978d743a_11 5, check_bd6e978d743a_11 6) = (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第二十二条　在公路建筑控制区范围内除公路保护、养护需要外，禁止修建建筑物和地面构筑物。公路建筑控制区划定前已经合法修建的不得扩建，因公路建设或者保障公路运行安全等原因需要拆除的应当依法给予补偿。
公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米；
（五）村道不少于三米。
属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于三十米，高速公路立交桥匝道不少于五十米。
公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围根据安全视距等要求确定。
数量下限 · 「不少于二十米」
-/
def check_bd6e978d743a_22 := floorMet 20
theorem rule_bd6e978d743a_22 (actual : Nat) : check_bd6e978d743a_22 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_bd6e978d743a_22 19, check_bd6e978d743a_22 20, check_bd6e978d743a_22 21) = (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十二条　损害或者侵占战备渡口及其附属设施的，由公路管理机构责令停止违法行为，给予警告，可以并处五万元以下罚款；造成经济损失的，应当依法赔偿。
罚款上限 · 「五万元以下罚款」
-/
def check_bd6e978d743a_62 := ceilingMet 5000000
theorem rule_bd6e978d743a_62 (actual : Nat) : check_bd6e978d743a_62 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_bd6e978d743a_62 4999999, check_bd6e978d743a_62 5000000, check_bd6e978d743a_62 5000001) = (true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十三条　违反本条例第三十条第一项至第三项规定的，由公路管理机构责令停止违法行为，可以处五千元以下罚款。
违反本条例第三十条第四项至第七项规定的，由公路管理机构责令停止违法行为，可以处三万元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_bd6e978d743a_63 := ceilingMet 500000
theorem rule_bd6e978d743a_63 (actual : Nat) : check_bd6e978d743a_63 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_bd6e978d743a_63 499999, check_bd6e978d743a_63 500000, check_bd6e978d743a_63 500001) = (true, true, false) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文
第六十八条　违反本条例第二十五条规定，养老机构或者其他组织、个人骗取补贴、补助的，由民政部门责令退回，并处骗取补贴、补助数额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d1e863f783fb_68 := scaledBand 1 3
theorem rule_d1e863f783fb_68 (base paid : Nat) :
    check_d1e863f783fb_68 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d1e863f783fb_68 101 100, check_d1e863f783fb_68 101 101, check_d1e863f783fb_68 101 303, check_d1e863f783fb_68 101 304, check_d1e863f783fb_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文
第二十条　区县（自治县）人民政府应当确定农村公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米的公路用地，不足一米的，应当逐步完善。受地形、地质等条件限制的村道，可以不确定两侧边沟（截水沟、坡脚护坡道）外缘起的公路用地或者适当降低标准。
数量下限 · 「不少于一米」
-/
def check_ad3359e67892_20 := floorMet 1
theorem rule_ad3359e67892_20 (actual : Nat) : check_ad3359e67892_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ad3359e67892_20 0, check_ad3359e67892_20 1, check_ad3359e67892_20 2) = (false, true, true) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文
第三十条　从事动物运输的单位、个人以及车辆，应当向所在地区县（自治县）人民政府农业农村主管部门备案，妥善保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息。
从事跨省、自治区、直辖市运输畜禽的车辆，应当按照国家有关规定配备卫星定位系统车载终端，定位系统相关信息记录保存期限不得少于二个月。
数量下限 · 「不得少于二个月」
-/
def check_366746c519ba_30 := floorMet 2
theorem rule_366746c519ba_30 (actual : Nat) : check_366746c519ba_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_366746c519ba_30 1, check_366746c519ba_30 2, check_366746c519ba_30 3) = (false, true, true) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第四十六条　  医疗机构暂停执业的，应当在暂停执业前三十日内向原许可机关报告，由原许可机关向社会公告。
非因改建、扩建、迁建原因暂停执业时间不得超过一年，超过一年的，视为歇业。
数量上限 · 「不得超过一年」
-/
def check_7f757487f8e1_46 := ceilingMet 1
theorem rule_7f757487f8e1_46 (actual : Nat) : check_7f757487f8e1_46 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_7f757487f8e1_46 0, check_7f757487f8e1_46 1, check_7f757487f8e1_46 2) = (true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十二条　违反本条例第三十二条规定的，由卫生健康主管部门责令改正，处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_7f757487f8e1_62 := ceilingMet 300000
theorem rule_7f757487f8e1_62 (actual : Nat) : check_7f757487f8e1_62 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_7f757487f8e1_62 299999, check_7f757487f8e1_62 300000, check_7f757487f8e1_62 300001) = (true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十四条　违反本条例第三十七条规定的，由卫生健康主管部门责令其停止违法活动，没收违法所得和药品、器械，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_7f757487f8e1_64 := ceilingMet 1000000
theorem rule_7f757487f8e1_64 (actual : Nat) : check_7f757487f8e1_64 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_7f757487f8e1_64 999999, check_7f757487f8e1_64 1000000, check_7f757487f8e1_64 1000001) = (true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十八条　  违反本条例第四十六条第一款规定的，由卫生健康主管部门责令改正；情节严重的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_7f757487f8e1_68 := ceilingMet 1000000
theorem rule_7f757487f8e1_68 (actual : Nat) : check_7f757487f8e1_68 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_7f757487f8e1_68 999999, check_7f757487f8e1_68 1000000, check_7f757487f8e1_68 1000001) = (true, true, false) := by decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文
第九条　厂务公开的基本形式是职工（代表）大会。
企业事业单位和民办非企业单位应当设立固定的厂务公开栏，公布应当公开的事项，公布的时间不得少于十五天。
涉及厂务公开的一般性事项可以采取情况发布会、内部信息网络、广播电视、内部报刊、墙报等形式进行。
数量下限 · 「不得少于十五天」
-/
def check_1a19c28aa345_9 := floorMet 15
theorem rule_1a19c28aa345_9 (actual : Nat) : check_1a19c28aa345_9 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1a19c28aa345_9 14, check_1a19c28aa345_9 15, check_1a19c28aa345_9 16) = (false, true, true) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第二十六条　国家级历史文化名城保护规划由市人民政府组织编制。
市级历史文化名城，历史文化名镇、名村、街区，传统风貌区的保护规划由区县（自治县）人民政府组织编制，经市城乡规划主管部门会同有关部门审查后，报市人民政府审批。
主城区的历史建筑保护规划，由区人民政府组织编制，经市城乡规划主管部门会同有关部门审查后，报市人民政府审批。其他区县（自治县）的历史建筑保护规划，由区县（自治县）城乡规划主管部门组织编制，报区县（自治县）人民政府审批，并报市城乡规划主管部门备案。
在报送审批前，组织编制机关应当依法将保护规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众意见，公告时间不得少于三十日。组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_ddf2fb5a196c_26 := floorMet 30
theorem rule_ddf2fb5a196c_26 (actual : Nat) : check_ddf2fb5a196c_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ddf2fb5a196c_26 29, check_ddf2fb5a196c_26 30, check_ddf2fb5a196c_26 31) = (false, true, true) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第三十五条　经营者违反本条例第六条第一款的规定，实施混淆行为的，由监督检查部门责令停止违法行为，没收混淆的产品、标签、包装、宣传材料、模具、印版、图纸资料等违法商品。违法经营额五万元以上的，可以并处违法经营额五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，可以并处二十五万元以下的罚款。情节严重的，吊销营业执照。
经营者登记的名称违反本条例第六条规定的，应当及时办理名称变更登记；名称变更前，由原登记机关以统一社会信用代码代替其名称。
罚款上限 · 「二十五万元以下的罚款」
-/
def check_1e0c451093a7_35 := ceilingMet 25000000
theorem rule_1e0c451093a7_35 (actual : Nat) : check_1e0c451093a7_35 actual = true ↔ actual - 25000000 = 0 :=
  ceiling_excess 25000000 actual
example : (check_1e0c451093a7_35 24999999, check_1e0c451093a7_35 25000000, check_1e0c451093a7_35 25000001) = (true, true, false) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第三十六条　经营者违反本条例第六条第四款的规定，销售他人实施混淆行为的商品的，由监督检查部门责令停止违法行为，没收违法商品。违法经营额五万元以上的，可以并处违法经营额三倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，可以并处五万元以下的罚款。情节严重的，吊销营业执照。
经营者不知道所销售商品存在混淆情形，能证明该商品是自己合法取得并说明提供者的，由监督检查部门责令停止销售。
罚款上限 · 「五万元以下的罚款」
-/
def check_1e0c451093a7_36 := ceilingMet 5000000
theorem rule_1e0c451093a7_36 (actual : Nat) : check_1e0c451093a7_36 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1e0c451093a7_36 4999999, check_1e0c451093a7_36 5000000, check_1e0c451093a7_36 5000001) = (true, true, false) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第四十条　经营者违反本条例第十六条规定，借助行政机关和法律、法规授权的具有管理公共事务职能的组织或者具有市场支配地位的其他经营者的指定行为销售质价不符的商品的，由监督检查部门责令停止违法行为，没收违法所得，可以并处违法经营额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1e0c451093a7_40 := scaledBand 1 3
theorem rule_1e0c451093a7_40 (base paid : Nat) :
    check_1e0c451093a7_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1e0c451093a7_40 101 100, check_1e0c451093a7_40 101 101, check_1e0c451093a7_40 101 303, check_1e0c451093a7_40 101 304, check_1e0c451093a7_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第三十六条　经审查，备案审查工作机构、相关专工委均认为规范性文件有本条例第二十四条所列情形之一的，备案审查工作机构应当与制定机关沟通，要求制定机关及时修改或者废止。
制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。书面处理计划包括处置方式、完成时限、责任单位等内容。
制定机关一般应当在六个月内完成规范性文件处置工作，最长处置期限不得超过一年。规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，或者立即停止执行其中明显违反法律、法规的规定。
数量上限 · 「不得超过一年」
-/
def check_db50c4654fe3_36 := ceilingMet 1
theorem rule_db50c4654fe3_36 (actual : Nat) : check_db50c4654fe3_36 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_db50c4654fe3_36 0, check_db50c4654fe3_36 1, check_db50c4654fe3_36 2) = (true, true, false) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第十三条　房屋征收项目和征收范围确定后，自公布之日起，除经依法批准的危房解危改造外，任何组织或者个人不得在征收范围内实施新建、扩建、改建房屋或者改变土地、房屋用途等行为。违反规定实施的，所增加的费用不予补偿。
房屋征收范围公布后，有下列行为之一的，不增加补偿：
（一）转让土地使用权、房屋所有权或者设定其他权利；
（二）以征收范围内的房屋为住所或者经营场所申请办理企业、个体工商户及其他组织的设立或者变更登记；
（三）其他不当增加补偿费用的行为。
区县（自治县）房屋征收部门应当将房屋征收项目、征收范围及前两款所列事项在征收范围内公布，并书面通知教育、公安、民政、规划自然资源、城市管理、市场监管、不动产登记等部门和机构暂停办理相关手续。暂停办理通知应当载明暂停的事项和期限，暂停期限自公布之日起最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_5ece454ddfa6_13 := ceilingMet 1
theorem rule_5ece454ddfa6_13 (actual : Nat) : check_5ece454ddfa6_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_5ece454ddfa6_13 0, check_5ece454ddfa6_13 1, check_5ece454ddfa6_13 2) = (true, true, false) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第十七条　区县（自治县）房屋征收部门应当对征收范围内未经登记的建筑进行调查，当事人应当给予配合。区县（自治县）人民政府应当组织住房城乡建设、规划自然资源、城市管理等有关部门依据各自职责对调查结果进行认定。对认定为合法建筑的，应当给予补偿；对认定为违法建筑的，不予补偿；未超过批准期限的临时建筑结合剩余期限给予适当补偿。
未经登记建筑的认定和处理结果应当在房屋征收范围内公示，公示期不得少于七个工作日。
数量下限 · 「不得少于七个工作日」
-/
def check_5ece454ddfa6_17 := floorMet 7
theorem rule_5ece454ddfa6_17 (actual : Nat) : check_5ece454ddfa6_17 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_5ece454ddfa6_17 6, check_5ece454ddfa6_17 7, check_5ece454ddfa6_17 8) = (false, true, true) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第十八条　区县（自治县）房屋征收部门拟定征收补偿方案，报区县（自治县）人民政府。区县（自治县）人民政府应当组织论证并公布，征求公众意见。征求意见期限不得少于三十日。
征收补偿方案应当包括下列内容：
（一）房屋征收补偿的法律、法规依据；
（二）房屋征收目的和征收范围；
（三）房屋征收实施单位；
（四）房屋征收补偿方式和补偿标准；
（五）搬迁补助、货币补偿或者产权调换补助、提前签约奖励标准；
（六）产权调换房屋的地点、面积、价格等情况；
（七）签约时间及期限；
（八）征收补偿方案制定单位联系方式；
（九）其他事项。
区县（自治县）人民政府应当将征收补偿方案征求意见情况和根据公众意见修改的情况及时予以公布。
数量下限 · 「不得少于三十日」
-/
def check_5ece454ddfa6_18 := floorMet 30
theorem rule_5ece454ddfa6_18 (actual : Nat) : check_5ece454ddfa6_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5ece454ddfa6_18 29, check_5ece454ddfa6_18 30, check_5ece454ddfa6_18 31) = (false, true, true) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第十九条　因旧城区改建需要征收房屋的，超过半数被征收人在征求意见期限内对征收补偿方案提出异议的，区县（自治县）人民政府应当组织由被征收人和公众代表参加的听证会，并根据听证会情况修改征收补偿方案。
报名参加听证会的被征收人为十人以上的，被征收人代表由报名参加听证会的被征收人通过推举或者抽签等方式确定，确定的被征收人代表应当不少于十人；报名参加听证会的被征收人不足十人的，均作为被征收人代表。公众代表由人大代表、政协委员、专家以及其他公众担任。
区县（自治县）房屋征收部门应当提前七个工作日将听证会的时间、地点通知被征收人代表和公众代表，并予以公告。听证会应当公开举行。
区县（自治县）人民政府应当将征求意见情况、听证情况，以及根据被征收人代表和公众代表意见修改的情况及时予以公布。
数量下限 · 「不少于十人」
-/
def check_5ece454ddfa6_19 := floorMet 10
theorem rule_5ece454ddfa6_19 (actual : Nat) : check_5ece454ddfa6_19 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_5ece454ddfa6_19 9, check_5ece454ddfa6_19 10, check_5ece454ddfa6_19 11) = (false, true, true) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第二十二条　因旧城区改建需要征收房屋的，在房屋征收决定作出前，区县（自治县）房屋征收部门应当与被征收人预先签订附生效条件的补偿协议。
在签约期限内，签订附生效条件的补偿协议的户数达到规定比例的，由区县（自治县）人民政府作出房屋征收决定，补偿协议生效；未达到规定比例的，终止征收程序，补偿协议不生效。签订附生效条件的补偿协议的户数比例由区县（自治县）人民政府确定，但不得低于百分之八十。
比例下限 · 「不得低于百分之八十」
-/
def check_5ece454ddfa6_22 := fractionMin 80 100
theorem rule_5ece454ddfa6_22 (total part : Nat) :
    check_5ece454ddfa6_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_5ece454ddfa6_22 100 79, check_5ece454ddfa6_22 100 80, check_5ece454ddfa6_22 100 81, check_5ece454ddfa6_22 0 0, check_5ece454ddfa6_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文
第三十九条　 普通高等学校、高级中学应当将国防动员教育作为必修课纳入学校教育之中，通过课堂理论教学、军事技能训练等方式，普及国防动员知识。
普通高等学校开设的军事理论课程中有关国防动员的内容不少于十二个学时，开展的军事训练活动中有关国防动员技能的训练不少于两天。
数量下限 · 「不少于两天」
-/
def check_b2f111a027c4_39 := floorMet 2
theorem rule_b2f111a027c4_39 (actual : Nat) : check_b2f111a027c4_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b2f111a027c4_39 1, check_b2f111a027c4_39 2, check_b2f111a027c4_39 3) = (false, true, true) := by decide

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文
第二十一条　小学和初级中学学生的国防教育，应当将课堂教学与课外活动相结合，通过相关课程教学、军事体验活动、读书演讲、知识竞赛等形式，使其掌握必要的国防常识。
高级中学以及相当于高级中学学校学生的国防教育，应当通过开设国防教育知识讲座、开展学生军事训练等方式进行，使其掌握必要的国防知识与技能。学生接受国防教育情况应当进行考勤登记，军训成绩应当记入学生本人学籍档案。
高等学校学生的国防教育，应当通过军事理论课程、军事训练和其他国防教育方式进行，使其掌握基本的国防知识与技能。学习、军训情况应当严格考勤、考核，成绩记入本人学籍档案。
小学和中学学生每年参加各种形式的国防教育活动不少于一次。高等学校学生接受军事理论课程不少于三十六个学时，军事训练为二至三周。
数量下限 · 「不少于一次」
-/
def check_ea413b64fcc3_21 := floorMet 1
theorem rule_ea413b64fcc3_21 (actual : Nat) : check_ea413b64fcc3_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ea413b64fcc3_21 0, check_ea413b64fcc3_21 1, check_ea413b64fcc3_21 2) = (false, true, true) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第二十五条　自受理登记申请次日起，登记机构应当于下列时限内，将申请登记事项记载于不动产登记簿或者作出不予登记的决定：
（一）集体土地所有权、土地使用权或者房屋所有权登记时限:初始登记、转移登记十五个工作日，变更登记十个工作日，注销登记五个工作日；
（二）土地房屋抵押权、地役权登记时限:初始登记、转移登记七个工作日，注销登记五个工作日；
（三）预告登记、更正登记五个工作日；
（四）其他登记三个工作日。
申请人补充材料、登记机构实地查看、公告的时间，不计入登记时限。登记机构实地查看时间不得超过五个工作日。
因特殊原因不能在规定时限内完成登记的，经登记机构负责人批准可以延长登记时间，但是，延长时间不得超过本条规定的原时限。
数量上限 · 「不得超过五个工作日」
-/
def check_093e81c0475a_25 := ceilingMet 5
theorem rule_093e81c0475a_25 (actual : Nat) : check_093e81c0475a_25 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_093e81c0475a_25 4, check_093e81c0475a_25 5, check_093e81c0475a_25 6) = (true, true, false) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第三十五条　依法征收农民集体所有土地的，区县（自治县）人民政府应当发布征收土地预公告。
征收土地预公告应当包括征收范围、征收目的、开展土地现状调查的安排等内容，预公告时间不少于十个工作日。
征收土地预公告发布之日起，任何单位和个人不得在拟征收土地范围内实施抢栽抢建等不当增加征地补偿安置费用的行为。违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
区县（自治县）人民政府应当对已发布征收土地预公告的地块实施管护，规划自然资源、住房城乡建设、农业农村、市场监管、林业、乡（镇）人民政府、街道办事处等单位暂停办理涉及栽种、建设等增加征地补偿安置费用的相关手续，暂停期限自征收土地预公告之日起最长不得超过一年。需报国务院批准征收土地的，报国务院批准时间不计算在暂停期限内。
数量下限 · 「不少于十个工作日」
-/
def check_22e4e7aa1373_35 := floorMet 10
theorem rule_22e4e7aa1373_35 (actual : Nat) : check_22e4e7aa1373_35 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_22e4e7aa1373_35 9, check_22e4e7aa1373_35 10, check_22e4e7aa1373_35 11) = (false, true, true) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第三十六条　征收土地预公告发布后，区县（自治县）人民政府应当开展拟征收土地现状调查和社会稳定风险评估。
土地现状调查由区县（自治县）人民政府组织规划自然资源等部门、乡（镇）人民政府、街道办事处、农村集体经济组织、村民委员会、村民小组开展。土地现状调查应当查明被征地农村集体经济组织人口情况，拟征收土地的位置、权属、地类、面积，以及农村房屋、其他地上附着物和青苗等的权属、种类、数量等情况；涉及生产经营活动搬迁的，还应当查明生产经营以及设施设备等情况。被征收土地的所有权人、使用权人应当配合现状调查，调查结果应当由被征收土地的所有权人、使用权人签字（盖章）确认。拒绝签字（盖章）或者因客观原因无法签字（盖章）的，由不少于两名调查人员如实记录，并由见证人签字，也可以由公证机构进行公证。
社会稳定风险评估由区县（自治县）人民政府组织有关部门、单位或者委托第三方机构开展，对拟征收土地的社会稳定风险状况进行综合研判，确定风险点和风险等级，提出风险防范和处置预案。社会稳定风险评估应当有被征地的农村集体经济组织及其成员、村民委员会、村民小组和其他利害关系人参加。
数量下限 · 「不少于两名」
-/
def check_22e4e7aa1373_36 := floorMet 2
theorem rule_22e4e7aa1373_36 (actual : Nat) : check_22e4e7aa1373_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_22e4e7aa1373_36 1, check_22e4e7aa1373_36 2, check_22e4e7aa1373_36 3) = (false, true, true) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第四十八条　建设项目施工、地质勘查需要临时使用土地的，应当尽量不占或者少占耕地。临时用地单位应当向区县（自治县）规划自然资源主管部门、林业主管部门提出临时用地申请，由区县（自治县）规划自然资源主管部门、林业主管部门批准。
临时使用土地期限一般不超过二年，建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。城镇开发边界内临时建设工程规划许可的期限应当与临时用地期限相衔接。
临时用地单位应当根据土地权属，与农村集体经济组织、村民委员会或者区县（自治县）规划自然资源主管部门等签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费。
临时用地单位应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建筑物。
数量上限 · 「不超过二年」
-/
def check_22e4e7aa1373_48 := ceilingMet 2
theorem rule_22e4e7aa1373_48 (actual : Nat) : check_22e4e7aa1373_48 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_22e4e7aa1373_48 1, check_22e4e7aa1373_48 2, check_22e4e7aa1373_48 3) = (true, true, false) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第七十条　违反本条例规定，建设单位未按照规定进行耕地耕作层土壤剥离的，由规划自然资源主管部门责令限期改正；逾期不改正的，按照未剥离面积处以耕地开垦费二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_22e4e7aa1373_70 := scaledBand 2 5
theorem rule_22e4e7aa1373_70 (base paid : Nat) :
    check_22e4e7aa1373_70 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_22e4e7aa1373_70 101 201, check_22e4e7aa1373_70 101 202, check_22e4e7aa1373_70 101 505, check_22e4e7aa1373_70 101 506, check_22e4e7aa1373_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第四十八条　列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议审议后，将法规草案及其起草、修改的说明等公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_6e1533977beb_48 := floorMet 30
theorem rule_6e1533977beb_48 (actual : Nat) : check_6e1533977beb_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e1533977beb_48 29, check_6e1533977beb_48 30, check_6e1533977beb_48 31) = (false, true, true) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第五十二条　市人民代表大会常务委员会全体会议表决法规草案表决稿前，对法规草案表决稿中有重大争议的条款，主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会全体会议单独表决。
单独表决的条款经市人民代表大会常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决；也可以决定暂不交付表决，交法制委员会或者市人民代表大会有关专门委员会进一步审议。
市人民代表大会常务委员会全体会议表决法规草案表决稿和单独表决的条款，以市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6e1533977beb_52 := moreThanHalf
theorem rule_6e1533977beb_52 (total yes : Nat) :
    check_6e1533977beb_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e1533977beb_52 6 3, check_6e1533977beb_52 6 4, check_6e1533977beb_52 5 3, check_6e1533977beb_52 5 6, check_6e1533977beb_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第五十六条　市人民代表大会常务委员会会议审查报请批准的自治条例和单行条例时，在全体会议上听取自治县人民代表大会常务委员会负责人的说明，由分组会议进行审议。市人民代表大会有关专门委员会对自治条例、单行条例的审议意见，应当发送全体会议。
分组审议后，法制委员会根据市人民代表大会有关专门委员会的审议意见和市人民代表大会常务委员会组成人员的审议意见，提出审查结果的报告和批准决定草案。批准决定草案可以对报请批准的自治条例、单行条例提出修改意见。
审查结果报告和批准决定草案，经主任会议决定，提请本次或者下次市人民代表大会常务委员会全体会议表决。批准决定草案以市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6e1533977beb_56 := moreThanHalf
theorem rule_6e1533977beb_56 (total yes : Nat) :
    check_6e1533977beb_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e1533977beb_56 6 3, check_6e1533977beb_56 6 4, check_6e1533977beb_56 5 3, check_6e1533977beb_56 5 6, check_6e1533977beb_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第六十八条　法规解释草案表决稿经主任会议决定，提请市人民代表大会常务委员会全体会议表决，以市人民代表大会常务委员会全体组成人员的过半数通过，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_6e1533977beb_68 := moreThanHalf
theorem rule_6e1533977beb_68 (total yes : Nat) :
    check_6e1533977beb_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e1533977beb_68 6 3, check_6e1533977beb_68 6 4, check_6e1533977beb_68 5 3, check_6e1533977beb_68 5 6, check_6e1533977beb_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第二十一条　地方金融管理部门开展现场检查时，可以采取下列措施：
（一）进入地方金融组织经营场所进行检查；
（二）调取、查阅、复制与检查事项有关的文件、资料；
（三）检查有关业务数据管理系统以及数据等；
（四）询问地方金融组织的工作人员，要求其对有关检查事项作出说明；
（五）法律、法规和国家规定的其他现场检查措施。
地方金融管理部门开展现场检查时，检查人员不得少于二人，并出示执法证件和检查通知书。
有关单位和个人应当配合现场检查，如实说明有关情况、提供文件资料，不得隐瞒、拒绝或者阻碍。
数量下限 · 「不得少于二人」
-/
def check_c676c9272f7e_21 := floorMet 2
theorem rule_c676c9272f7e_21 (actual : Nat) : check_c676c9272f7e_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c676c9272f7e_21 1, check_c676c9272f7e_21 2, check_c676c9272f7e_21 3) = (false, true, true) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十九条　市地方金融管理部门依照本条例规定对地方金融组织处以罚款的，根据具体情形，可以同时对负有责任的董事、监事、高级管理人员处五万元以下的罚款；情节严重的，可以禁止其在一定期限内担任或者终身禁止其担任地方金融组织的董事、监事、高级管理人员。
罚款上限 · 「五万元以下的罚款」
-/
def check_c676c9272f7e_49 := ceilingMet 5000000
theorem rule_c676c9272f7e_49 (actual : Nat) : check_c676c9272f7e_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c676c9272f7e_49 4999999, check_c676c9272f7e_49 5000000, check_c676c9272f7e_49 5000001) = (true, true, false) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文
第五十二条　侵占、损毁、损坏、擅自移动地质灾害监测设施、标志或者地质灾害治理工程设施的，由规划自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，可以处五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_f7dc296989df_52 := ceilingMet 5000000
theorem rule_f7dc296989df_52 (actual : Nat) : check_f7dc296989df_52 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f7dc296989df_52 4999999, check_f7dc296989df_52 5000000, check_f7dc296989df_52 5000001) = (true, true, false) := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第三十六条　采取虚报、隐瞒、伪造等手段骗取最低生活保障金，或者在享受居民最低生活保障期间，家庭人口、收入、财产和消费支出状况发生变化，应当告知乡（镇）人民政府、街道办事处而不告知的，由区县（自治县）民政部门决定减发或者停发最低生活保障金，责令其退回非法获取的最低生活保障金；情节严重的，处非法获取的金额一倍以上三倍以下罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》进行处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_5d91112b9b8a_36 := scaledBand 1 3
theorem rule_5d91112b9b8a_36 (base paid : Nat) :
    check_5d91112b9b8a_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5d91112b9b8a_36 101 100, check_5d91112b9b8a_36 101 101, check_5d91112b9b8a_36 101 303, check_5d91112b9b8a_36 101 304, check_5d91112b9b8a_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第二十九条　编制和修改城乡规划，在报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_be7bfb6ca5d0_29 := floorMet 30
theorem rule_be7bfb6ca5d0_29 (actual : Nat) : check_be7bfb6ca5d0_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_be7bfb6ca5d0_29 29, check_be7bfb6ca5d0_29 30, check_be7bfb6ca5d0_29 31) = (false, true, true) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第五十六条　临时建设的使用期限应当符合下列规定:
（一）临时售楼用房和临时施工用房的使用期限不得超过该工程的综合竣工验收时间；
（二）已经依法征收的国有储备土地上的临时建设不得超过临时使用土地批准文件确定的期限；
（三）其他临时建（构）筑物的批准使用期限不得超过两年。
临时建设使用期限届满后确需延长的，可以在期限届满三十日前申请延期一次，因城乡公共服务、公共管理、基础设施建设进行的临时建设，申请延长的期限不得超过两年；其他临时建设申请延长的期限不得超过一年，且不得超过批准的土地使用期限。
数量上限 · 「不得超过一年」
-/
def check_be7bfb6ca5d0_56 := ceilingMet 1
theorem rule_be7bfb6ca5d0_56 (actual : Nat) : check_be7bfb6ca5d0_56 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_be7bfb6ca5d0_56 0, check_be7bfb6ca5d0_56 1, check_be7bfb6ca5d0_56 2) = (true, true, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第六十四条　取得选址意见书之日起两年内未取得建设用地规划许可证或者未取得有关部门批准、核准文件，且未经批准延期的，选址意见书失效。
取得建设用地规划许可证之日起两年内未取得建设工程规划许可证，且未经批准延期的，建设用地规划许可证失效。
取得建设工程规划许可证或者乡村建设规划许可证之日起一年内未进行建设，且未经批准延期的，建设工程规划许可证或者乡村建设规划许可证失效。
申请延期应当在期限届满三十日前向原审批机关提出。经批准延期的，其延长期限不得超过一年。
其他规划文书的时效由审批机关在核发该文书时确定。
规划文书失效的，审批机关应当依法注销。
数量上限 · 「不得超过一年」
-/
def check_be7bfb6ca5d0_64 := ceilingMet 1
theorem rule_be7bfb6ca5d0_64 (actual : Nat) : check_be7bfb6ca5d0_64 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_be7bfb6ca5d0_64 0, check_be7bfb6ca5d0_64 1, check_be7bfb6ca5d0_64 2) = (true, true, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第七十六条　城乡规划主管部门和乡（镇）人民政府、街道办事处对城乡规划的实施情况进行监督检查，有权采取以下措施:
（一）要求有关单位和人员提供与监督检查事项有关的文件、资料，并进行复制；
（二）要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测；
（三）责令有关单位和人员停止违反城乡规划法律、法规的行为。
有关行政机关在调查或者进行检查时，执法人员不得少于两人。执法人员应当出示执法证件，并为被监督检查的单位和个人保守商业秘密。被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
数量下限 · 「不得少于两人」
-/
def check_be7bfb6ca5d0_76 := floorMet 2
theorem rule_be7bfb6ca5d0_76 (actual : Nat) : check_be7bfb6ca5d0_76 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_be7bfb6ca5d0_76 1, check_be7bfb6ca5d0_76 2, check_be7bfb6ca5d0_76 3) = (false, true, true) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第八十六条　市政道路、管线工程项目未办理建设工程规划许可证或者擅自改变建设工程规划许可内容进行建设的，由城乡规划主管部门责令停止建设；不影响规划实施的，处违法建设部分的建设工程造价百分之五罚款；对规划实施有影响的，责令限期改正，处违法建设部分的建设工程造价百分之十罚款；逾期未改正的，处建设工程造价一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_be7bfb6ca5d0_86 := scaledBand 1 3
theorem rule_be7bfb6ca5d0_86 (base paid : Nat) :
    check_be7bfb6ca5d0_86 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_be7bfb6ca5d0_86 101 100, check_be7bfb6ca5d0_86 101 101, check_be7bfb6ca5d0_86 101 303, check_be7bfb6ca5d0_86 101 304, check_be7bfb6ca5d0_86 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第九十条　城乡规划编制单位有下列行为之一的，由所在地县级以上城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上两倍以下罚款；情节严重的，提请原发证机关责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任:
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家标准和规范的强制性规定编制城乡规划的。
未依法取得资质证书承揽城乡规划编制工作的，由所在地的县级以上城乡规划主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。
以欺骗手段取得资质证书承揽城乡规划编制工作的，提请原发证机关吊销资质证书，依照本条第一款规定处以罚款；造成损失的，依法承担赔偿责任。
城乡规划编制单位取得资质证书后，不再符合资质证书证明的资质条件的，由原发证机关责令限期改正；逾期不改正的，降低资质等级或者吊销资质证书。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_be7bfb6ca5d0_90 := scaledBand 1 2
theorem rule_be7bfb6ca5d0_90 (base paid : Nat) :
    check_be7bfb6ca5d0_90 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_be7bfb6ca5d0_90 101 100, check_be7bfb6ca5d0_90 101 101, check_be7bfb6ca5d0_90 101 202, check_be7bfb6ca5d0_90 101 203, check_be7bfb6ca5d0_90 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第九十四条　有关部门和乡（镇）人民政府、街道办事处依照本条例规定作出的行政处罚决定依法送达当事人后，当事人应当在规定期限内履行行政处罚决定；逾期不履行的，有关部门和乡（镇）人民政府、街道办事处可以依法向人民法院申请强制执行。
有关部门和乡（镇）人民政府、街道办事处依法作出责令停止建设、限期整改、限期拆除或者回填的决定，当事人不停止建设、逾期未整改、逾期未拆除或者回填的，由作出行政决定的主管部门或者乡（镇）人民政府、街道办事处提请区县（自治县）人民政府作出采取查封施工现场、强制整改、强制拆除或者回填等决定。区县（自治县）人民政府应当在实施强制拆除、整改或者回填七日前发布公告。强制拆除、整改或者回填所需费用由违法建设当事人承担。
无法确定当事人的，应当在违法建设现场和公共媒体发布公告，要求当事人限期依法接受处理，公告时间不少于十日；仍然无法确定当事人的，可以强制拆除或者回填。
数量下限 · 「不少于十日」
-/
def check_be7bfb6ca5d0_94 := floorMet 10
theorem rule_be7bfb6ca5d0_94 (actual : Nat) : check_be7bfb6ca5d0_94 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_be7bfb6ca5d0_94 9, check_be7bfb6ca5d0_94 10, check_be7bfb6ca5d0_94 11) = (false, true, true) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第二十条　城市供水企业因工程施工、设备维修等原因确需停止供水的，应当经城市供水节水主管部门批准并提前二十四小时通知用水人。因发生灾害或者紧急事故不能提前通知的，应当在抢修的同时通知用水人，尽快恢复正常供水，并报告城市供水节水主管部门。超过二十四小时仍不能恢复供水的，城市供水节水主管部门应当组织应急供水，保证居民基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_53c41b5a7915_20 := leadDifference 24
theorem rule_53c41b5a7915_20 (actual : Nat) : check_53c41b5a7915_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_53c41b5a7915_20 23, check_53c41b5a7915_20 24, check_53c41b5a7915_20 25) = (-1, 0, 1) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十五条　用水人违反本条例规定，有下列行为之一的，由城市供水节水主管部门责令限期改正，补交水费，处应当补交水费三倍以上五倍以下的罚款。情节严重的，经市或者区县（自治县）人民政府批准，可以在一定时间内停止供水：
（一）绕过结算水表取水或者采用其他方式盗用供水的；
（二）擅自在城市供水管网上直接装泵加压取水的；
（三）擅自向其他单位或者个人转供城市供水的。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_53c41b5a7915_55 := scaledBand 3 5
theorem rule_53c41b5a7915_55 (base paid : Nat) :
    check_53c41b5a7915_55 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_53c41b5a7915_55 101 302, check_53c41b5a7915_55 101 303, check_53c41b5a7915_55 101 505, check_53c41b5a7915_55 101 506, check_53c41b5a7915_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第十五条　新建建设项目应当按照规定建设附属绿地，绿地率应当符合以下要求：
（一）居住项目不低于百分之三十，拆除重建的城市更新居住项目不低于百分之二十五；
（二）公共管理与公共服务设施项目不低于百分之三十五；
（三）商务设施项目不低于百分之二十五，商业设施项目不低于百分之十；
（四）道路与交通设施项目不低于百分之二十；
（五）其他类型的建设项目绿地率应当符合国家和本市相关规定。
因用地条件、建设项目特殊性等原因，绿地率不能达到前款规定确需调整的，建设用地使用权出让前，应当经规划自然资源部门会同城市园林绿化主管部门专题论证后，主城区由市人民政府批准，其他由所在区县（自治县）人民政府批准。
比例下限 · 「不低于百分之三十五」
-/
def check_11d468cecb90_15 := fractionMin 35 100
theorem rule_11d468cecb90_15 (total part : Nat) :
    check_11d468cecb90_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_11d468cecb90_15 100 34, check_11d468cecb90_15 100 35, check_11d468cecb90_15 100 36, check_11d468cecb90_15 0 0, check_11d468cecb90_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第十六条　其他绿化空间控制应当符合以下要求：
（一）长江、嘉陵江城市蓝线外侧，城镇规划建设用地内尚未建设的区域控制宽度不少于五十米的绿化缓冲带，非城镇建设用地区域控制宽度不少于一百米的绿化缓冲带；
（二）其他江河溪流湖库沿岸，铁路、高速公路、城市快速路两侧等应当设置防护绿地，其宽度按照有关规定执行；
（三）组团隔离带宽度不小于一百米；
（四）因历史文化保护需要，在历史文化名镇、街区，传统风貌区和历史建筑保护范围内进行建设活动，不低于原有的绿地面积；
（五）用于城市园林绿化的苗圃、花圃、草圃等生产绿地，应当适应城市园林绿化建设的需要，其总面积不低于城市建成区面积的百分之二。
数量下限 · 「不少于五十米」
-/
def check_11d468cecb90_16 := floorMet 50
theorem rule_11d468cecb90_16 (actual : Nat) : check_11d468cecb90_16 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_11d468cecb90_16 49, check_11d468cecb90_16 50, check_11d468cecb90_16 51) = (false, true, true) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第三十四条　主城区范围内，临时占用城市园林公共绿地四百平方米以上的，报市城市园林绿化主管部门审批；其他由所在区县（自治县）城市园林绿化主管部门审批。
临时占用城市园林绿地不得超过两年，因特殊需要超过两年的，应当依法申请延期。
临时占用城市园林绿地的，到期应当归还，并恢复绿地。
临时占用城市园林公共绿地的，应当按照规定缴纳城市园林绿化补偿费。
数量上限 · 「不得超过两年」
-/
def check_11d468cecb90_34 := ceilingMet 2
theorem rule_11d468cecb90_34 (actual : Nat) : check_11d468cecb90_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_11d468cecb90_34 1, check_11d468cecb90_34 2, check_11d468cecb90_34 3) = (true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十四条　本市对新建商品住宅实行交付使用告知和公示制度。房地产开发企业应当将符合本条例第二十三条规定的证明材料于交房前五日内在交房现场显著位置公示，公示期限不得少于三十日。
房地产开发企业在公示前五日内应当将住宅项目完成配套设施建设情况证明材料书面告知住房城乡建设主管部门，住房城乡建设主管部门应当加强对房地产开发企业执行新建商品住宅交付使用及公示情况的监督检查。
数量下限 · 「不得少于三十日」
-/
def check_3f74a22250d8_24 := floorMet 30
theorem rule_3f74a22250d8_24 (actual : Nat) : check_3f74a22250d8_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3f74a22250d8_24 29, check_3f74a22250d8_24 30, check_3f74a22250d8_24 31) = (false, true, true) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第三十条　管线权属、管理单位应当定期清查废弃管线，并做好记录。
对于存在安全隐患的废弃管线，管线权属、管理单位应当依法及时拆除。其他废弃管线，经管线行业主管部门确认后，管线权属、管理单位应当封填管道以及检查井，进行无害化、消除危险等处理，明确断开点位，在城市更新、城市道路新改扩建时按照相关规定予以拆除。
权属不明的废弃管线，由所在地区县（自治县）人民政府予以公告，公告时间不少于三十日。公告期满后仍无法确定权属单位的，由所在地区县（自治县）人民政府组织相关管线行业主管部门进行拆除或者封填。
数量下限 · 「不少于三十日」
-/
def check_7b5d1b11c9b6_30 := floorMet 30
theorem rule_7b5d1b11c9b6_30 (actual : Nat) : check_7b5d1b11c9b6_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7b5d1b11c9b6_30 29, check_7b5d1b11c9b6_30 30, check_7b5d1b11c9b6_30 31) = (false, true, true) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第五十一条　住房城乡建设主管部门和其他有关部门依法对房地产交易和中介服务进行监督检查，有权采取以下措施：
（一）进入有关单位办公场所、经营场所现场进行检查；
（二）要求有关单位和人员就监督事项涉及的问题进行解释和说明；
（三）要求有关单位和人员提供与监督事项有关的文件、资料并进行复制；
（四）拍照、摄像、记录与检查事项有关的情况；
（五）责令有关单位和个人停止违反法律、法规的行为；
住房城乡建设主管部门和其他有关部门工作人员履行前款规定的监督检查职责时，应当不少于二人，并出示执法证件。被监督检查的单位及个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
数量下限 · 「不少于二人」
-/
def check_5ac1555f3637_51 := floorMet 2
theorem rule_5ac1555f3637_51 (actual : Nat) : check_5ac1555f3637_51 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5ac1555f3637_51 1, check_5ac1555f3637_51 2, check_5ac1555f3637_51 3) = (false, true, true) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第二十六条　设立基层法律服务所应当采取合伙形式，并具备下列条件:
（一）有自己的名称、住所和章程；
（二）有不少于二名具有二年以上基层法律服务工作者执业经历的合伙人；
（三）有符合市司法行政部门规定数额的资产。
数量下限 · 「不少于二名」
-/
def check_6ddbca4bca15_26 := floorMet 2
theorem rule_6ddbca4bca15_26 (actual : Nat) : check_6ddbca4bca15_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6ddbca4bca15_26 1, check_6ddbca4bca15_26 2, check_6ddbca4bca15_26 3) = (false, true, true) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第四十三条　基层法律服务工作者有下列行为之一的，由区县（自治县）司法行政部门给予停止执业六个月以上一年以下的处罚，可以并处五千元以下的罚款；有违法所得的，没收违法所得；情节严重的，由市司法行政部门吊销法律服务工作者执业证；构成犯罪的，依法追究刑事责任:
（一）违反规定会见法官、检察官、仲裁员以及其他有关工作人员的；
（二）向法官、检察官、仲裁员以及其他工作人员行贿，介绍贿赂或者指使、诱导当事人行贿，或者以其他不正当方式影响依法办理案件的；
（三）故意提供虚假证据或者威胁、利诱他人提供虚假证据，妨碍对方当事人合法取得证据的；
（四）接受对方当事人财物或者其他利益，与对方当事人或者第三人恶意串通，侵害委托人权益的；
（五）扰乱法庭、仲裁庭秩序，干扰诉讼、仲裁活动的正常进行的；
（六）煽动、教唆当事人采取扰乱公共秩序、危害公共安全等非法手段解决争议的；
（七）在法庭上发表危害国家安全、恶意诽谤他人、严重扰乱法庭秩序的言论的；
（八）泄露国家秘密的。
罚款上限 · 「五千元以下的罚款」
-/
def check_6ddbca4bca15_43 := ceilingMet 500000
theorem rule_6ddbca4bca15_43 (actual : Nat) : check_6ddbca4bca15_43 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_6ddbca4bca15_43 499999, check_6ddbca4bca15_43 500000, check_6ddbca4bca15_43 500001) = (true, true, false) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第四十八条　没有取得法律服务执业证的人员以基层法律服务工作者名义从事法律服务业务的，或者未取得基层法律服务所执业许可的组织以基层法律服务所名义开展法律服务活动的，由区县（自治县）司法行政部门责令停止非法执业，没收违法所得，处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6ddbca4bca15_48 := scaledBand 1 5
theorem rule_6ddbca4bca15_48 (base paid : Nat) :
    check_6ddbca4bca15_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6ddbca4bca15_48 101 100, check_6ddbca4bca15_48 101 101, check_6ddbca4bca15_48 101 505, check_6ddbca4bca15_48 101 506, check_6ddbca4bca15_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第三十三条　在生产、运输、储存过程中，可能产生二氧化硫、氮氧化物、烟尘、粉尘、恶臭气体，以及含重金属、持久性有机污染物等大气污染物的企业事业单位和其他生产经营者，应当遵守下列规定，采取配置相关污染防治设施等措施予以控制，达到国家和本市规定的大气排放标准，防止污染周边环境：
（一）火电、水泥工业企业以及燃煤锅炉使用单位应当按照规定配套建设脱硫、脱硝、除尘等污染防治设施，采用先进的大气污染物协同控制技术和装备。
（二）生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定在密闭空间或者设备中进行，并安装、使用污染防治设施，保持正常运行；无法密闭的，应当采取有效措施减少废气排放。
（三）工业涂装企业和涉及喷涂作业的机动车维修服务企业等，应当使用低挥发性有机物含量的原辅材料和产品，或者进行工艺改造，并对原辅材料储运、加工生产、废弃物处置等环节实施全过程控制。
（四）石油、化工及其他生产和使用有机溶剂的企业，应当采取措施对管道、设备进行日常维护、维修，减少物料的泄漏，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制；物料已经泄漏的，应当及时收集处理。
（五）储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用，每年向生态环境主管部门报送油气排放检测报告。
（六）其他向大气排放粉尘、恶臭气体，以及含重金属、持久性有机污染物等有毒有害气体的工业企业，应当按照规定配套安装净化装置或者采取其他措施减少污染物排放。
前款第一项规定的燃煤锅炉使用单位，对不能达标排放的燃煤锅炉，应当按照规定限期改用天然气、页岩气、电等清洁能源。前款第三项规定的企业，应当建立与挥发性有机物排放有关的台账，台账的保存时间不得低于五年。新建、扩建和改建前款第二项规定的排放挥发性有机物的企业，应当使用低挥发性有机物含量的涂料。
数量下限 · 「不得低于五年」
-/
def check_01c5111672d9_33 := floorMet 5
theorem rule_01c5111672d9_33 (actual : Nat) : check_01c5111672d9_33 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_01c5111672d9_33 4, check_01c5111672d9_33 5, check_01c5111672d9_33 6) = (false, true, true) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第二十九条　违反本条例规定，擅自移动、拆除、损毁大足石刻保护标志或者界碑界桩的，责令改正，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_b84bd87824c1_29 := ceilingMet 20000
theorem rule_b84bd87824c1_29 (actual : Nat) : check_b84bd87824c1_29 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_b84bd87824c1_29 19999, check_b84bd87824c1_29 20000, check_b84bd87824c1_29 20001) = (true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第十九条　市、区县（自治县）人民政府或者其授权的天然气管理部门应当按照国家有关规定与选定的企业签订特许经营协议。特许经营协议应当包括以下内容：
（一）特许经营范围和期限；
（二）设施的建设和权属，以及相应的维护和更新改造；
（三）天然气质量标准、计量标准和服务规范；
（四）确定和调整天然气价格及其他收费标准的方法与原则；
（五）政府承诺和保障；
（六）违约责任及争议解决方式；
（七）其他需要明确的事项。
特许经营期限应当根据经营规模、经营方式、投资回报周期等因素确定，最长不得超过三十年。
天然气管理部门和城乡规划、城乡建设、发展改革等有关部门应当在各自职责范围内，履行天然气特许经营协议约定的内容。
数量上限 · 「最长不得超过三十年」
-/
def check_bb459f0b56b4_19 := ceilingMet 30
theorem rule_bb459f0b56b4_19 (actual : Nat) : check_bb459f0b56b4_19 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_bb459f0b56b4_19 29, check_bb459f0b56b4_19 30, check_bb459f0b56b4_19 31) = (true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第三十二条　管道天然气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知天然气用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知天然气用户。
提前量 · 「提前四十八小时」
-/
def check_bb459f0b56b4_32 := leadDifference 48
theorem rule_bb459f0b56b4_32 (actual : Nat) : check_bb459f0b56b4_32 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_bb459f0b56b4_32 47, check_bb459f0b56b4_32 48, check_bb459f0b56b4_32 49) = (-1, 0, 1) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第三十四条　不符合享受失业保险待遇条件，骗取失业保险金和其他失业保险待遇的，由失业保险经办机构责令退还；情节严重的，由人力资源和社会保障行政部门处骗取金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e06597f54209_34 := scaledBand 1 3
theorem rule_e06597f54209_34 (base paid : Nat) :
    check_e06597f54209_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e06597f54209_34 101 100, check_e06597f54209_34 101 101, check_e06597f54209_34 101 303, check_e06597f54209_34 101 304, check_e06597f54209_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文
第十二条　市和区县（自治县）人民代表大会在换届选举时，妇女代表候选人比例不低于百分之二十五。乡镇人民代表大会在换届选举时，妇女代表候选人比例不低于百分之二十。
各级人民代表大会常务委员会委员候选人中，妇女应占一定的比例。市和区县（自治县）人民代表大会常务委员会和人民政府的领导成员候选人中，至少各有一名妇女。乡镇人民代表大会和人民政府的领导成员候选人中，至少有一名妇女。
比例下限 · 「不低于百分之二十五」
-/
def check_9d665c54bbbc_12 := fractionMin 25 100
theorem rule_9d665c54bbbc_12 (total part : Nat) :
    check_9d665c54bbbc_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_9d665c54bbbc_12 100 24, check_9d665c54bbbc_12 100 25, check_9d665c54bbbc_12 100 26, check_9d665c54bbbc_12 0 0, check_9d665c54bbbc_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文
第二十三条　市、区县（自治县）人民代表大会十分之一以上代表联名，有权依法对本级人民代表大会常务委员会组成人员、人民政府组成人员、监察委员会主任、人民法院院长、人民检察院检察长提出罢免案。
乡、民族乡、镇的人民代表大会五分之一以上代表联名，有权依法对本级人民代表大会主席、副主席和人民政府领导人员提出罢免案。
罢免案应当写明罢免的对象和理由，并提供有关材料。
罢免案由大会主席团交各代表团或者代表小组审议后，提请大会全体会议表决，表决采取无记名投票的方式，以全体代表的过半数通过。罢免结果由大会主席团公告。
过半数 · 「过半数」
-/
def check_a75e051f3c19_23 := moreThanHalf
theorem rule_a75e051f3c19_23 (total yes : Nat) :
    check_a75e051f3c19_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a75e051f3c19_23 6 3, check_a75e051f3c19_23 6 4, check_a75e051f3c19_23 5 3, check_a75e051f3c19_23 5 6, check_a75e051f3c19_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第四条　中华人民共和国年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_2a1150c521ab_4 := floorMet 18
theorem rule_2a1150c521ab_4 (actual : Nat) : check_2a1150c521ab_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_2a1150c521ab_4 17, check_2a1150c521ab_4 18, check_2a1150c521ab_4 19) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第十四条　本市各级人民代表大会的代表名额，按照下列规定确定：
（一）市人民代表大会代表名额基数为三百五十名，每二万五千人可以增加一名代表；但是，代表总名额不能超过一千名。
（二）区县（自治县）的代表名额基数为一百四十名，每五千人可以增加一名代表，代表总名额不得超过四百五十名。
（三）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的本市各级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为本市各级人民代表大会的代表总名额。
少数民族人口较多或者人口居住分散的县、自治县、乡、民族乡，经市人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_2a1150c521ab_14 := ceilingMet 450
theorem rule_2a1150c521ab_14 (actual : Nat) : check_2a1150c521ab_14 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_2a1150c521ab_14 449, check_2a1150c521ab_14 450, check_2a1150c521ab_14 451) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第三十六条　市和区县（自治县）人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天，各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提候选人的人数符合本细则第三十三条规定的差额比例，直接进行投票选举。如果所提候选人的人数超过本细则第三十三条规定的最高差额比例，进行预选。根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据本细则确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
预选办法可由本级人民代表大会主席团决定。
数量下限 · 「不得少于两天」
-/
def check_2a1150c521ab_36 := floorMet 2
theorem rule_2a1150c521ab_36 (actual : Nat) : check_2a1150c521ab_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2a1150c521ab_36 1, check_2a1150c521ab_36 2, check_2a1150c521ab_36 3) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第四十四条　选民如果在选举期间外出，经选举委员会或者选区选举工作领导小组同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_2a1150c521ab_44 := ceilingMet 3
theorem rule_2a1150c521ab_44 (actual : Nat) : check_2a1150c521ab_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2a1150c521ab_44 2, check_2a1150c521ab_44 3, check_2a1150c521ab_44 4) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第五十五条　区县（自治县）人民代表大会会议期间，主席团或者十分之一以上代表联名，在人民代表大会闭会期间，主任会议或者常务委员会五分之一以上组成人员联名，可以提出对该级人民代表大会选出的市人民代表大会代表的罢免案。罢免案应当写明罢免的对象和理由，并附相关材料。
主席团提出的罢免案，由主席团执行主席、常务主席提议，主席团全体会议决定是否提请大会全体会议表决。主任会议提出的罢免案，由召集人提议，主任会议决定是否提请常务委员会会议表决。
被提请罢免的市人民代表大会代表有权在主席团会议和全体会议上，或者主任会议和常务委员会会议上，提出口头或者书面申辩意见，由主席团或者主任会议印发会议。
在人民代表大会期间，罢免市人民代表大会代表，必须经区县（自治县）人民代表大会全体代表的过半数通过；在人民代表大会闭会期间，必须经区县（自治县）人民代表大会常务委员会全体组成人员的过半数通过。
罢免的决议，应当经市人民代表大会常务委员会代表资格审查委员会审查，报市人民代表大会常务委员会备案、公告。
比例下限 · 「十分之一以上」
-/
def check_2a1150c521ab_55 := fractionMin 1 10
theorem rule_2a1150c521ab_55 (total part : Nat) :
    check_2a1150c521ab_55 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_2a1150c521ab_55 10 0, check_2a1150c521ab_55 10 1, check_2a1150c521ab_55 10 2, check_2a1150c521ab_55 0 0, check_2a1150c521ab_55 10 11) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第五十六条　罢免区县（自治县）人民代表大会代表，原选区选民五十人以上联名，罢免乡、民族乡、镇人民代表大会代表，原选区选民三十人以上联名，可以向区县（自治县）人民代表大会常务委员会书面提出罢免要求。罢免案应当写明罢免的对象和理由，并附相关材料。
被提请罢免的区县（自治县）和乡、民族乡、镇人民代表大会代表有权在选民会议上提出口头或者书面申辩意见，由区县（自治县）人民代表大会常务委员会将罢免要求和申辩意见印发原选区选民或者选民小组。
区县（自治县）人民代表大会常务委员会应当对罢免要求和申辩意见及时进行研究，必要时进行调查。如果罢免理由成立，应当立即提交原选区选民表决；如果罢免理由不成立，应当及时向选民说明情况，由选民决定是否撤回罢免要求，如果选民不同意撤回，由区县（自治县）人民代表大会常务委员会提交原选区选民表决。罢免时，是否印发调查核实材料由区县（自治县）人民代表大会常务委员会决定。
罢免区县（自治县）人民代表大会代表和乡、民族乡、镇人民代表大会代表，必须经原选区全体选民的过半数通过。原选区选民人数发生变化的，罢免时按原选区现有选民计算。
表决对乡、民族乡、镇人民代表大会代表的罢免要求，可以由乡、民族乡、镇人民代表大会主席团协助组织。乡、民族乡、镇人民代表大会代表的罢免结果，应当立即告知乡、民族乡、镇人民代表大会主席团。
代表被罢免的，由区县（自治县）人民代表大会常务委员会或者乡、民族乡、镇人民代表大会的代表资格审查委员会报区县（自治县）人民代表大会常务委员会或者乡、民族乡、镇人民代表大会予以公告。
过半数 · 「过半数」
-/
def check_2a1150c521ab_56 := moreThanHalf
theorem rule_2a1150c521ab_56 (total yes : Nat) :
    check_2a1150c521ab_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a1150c521ab_56 6 3, check_2a1150c521ab_56 6 4, check_2a1150c521ab_56 5 3, check_2a1150c521ab_56 5 6, check_2a1150c521ab_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文
第二十七条　市、区县（自治县）人民政府应当根据经济社会发展水平和公众文化需求，确定并公布免费开放的公共文化设施目录以及有关信息。
公共文化设施管理单位应当根据设施的功能、用途，按照有关规定，将免费开放的公共空间、基本项目、服务时间、服务规范等信息在服务场所显著位置和公共数字文化服务平台上公示。公共文化设施因维修等原因需要暂时停止开放的，应当提前七日向公众公告；因突发性原因临时停止开放的，应当及时公告。
公共文化设施管理单位提供免费服务项目，应当按照国家规定，结合服务对象特点提供错时、延时开放服务。法定节假日和学生寒暑假期间应当适当延长开放时间。
提前量 · 「提前七日」
-/
def check_e5e70d0fa486_27 := leadDifference 7
theorem rule_e5e70d0fa486_27 (actual : Nat) : check_e5e70d0fa486_27 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_e5e70d0fa486_27 6, check_e5e70d0fa486_27 7, check_e5e70d0fa486_27 8) = (-1, 0, 1) := by decide

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文
第三十三条　长期在乡、镇农业技术推广机构中从事农业技术推广服务工作成绩显著、经考试考核合格的，按国家规定可以转为非农业人口，可以招聘、可以正式录用为乡、镇农业技术推广机构的人员。其具体办法由市人事部门会同市农业技术推广行政部门制定。
在乡、镇农业技术推广机构从事农业技术推广工作的人员，区县（自治县）人民政府可根据实际情况对其实行岗位补贴。
国家农业技术推广人员在区县（自治县）、乡、镇农业技术推广岗位累计从事农业技术推广工作三十年（女性二十五年），其中在乡、镇不少于二十年（女性十五年），并在该岗位退休的，可在退休标准金基础上增加百分之十以上的退休生活补贴。其具体数额比例，由区县（自治县）人民政府决定。
数量下限 · 「不少于二十年」
-/
def check_103868b70616_33 := floorMet 20
theorem rule_103868b70616_33 (actual : Nat) : check_103868b70616_33 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_103868b70616_33 19, check_103868b70616_33 20, check_103868b70616_33 21) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第十四条　调整土地按照下列程序进行：
（一）发包方依据本办法规定对符合条件的农户范围、调整顺序、调整面积等事项进行确认并拟订调整方案；
（二）公示调整方案，且公示期不得少于十五日；
（三）经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表通过调整方案；
（四）发包方将通过的调整方案报乡镇人民政府、街道办事处和区县（自治县）人民政府农业农村、林业等部门批准；
（五）发包方组织实施调整方案；
（六）签订或者变更承包合同并完善登记手续。
数量下限 · 「不得少于十五日」
-/
def check_209bd84f4ce5_14 := floorMet 15
theorem rule_209bd84f4ce5_14 (actual : Nat) : check_209bd84f4ce5_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_209bd84f4ce5_14 14, check_209bd84f4ce5_14 15, check_209bd84f4ce5_14 16) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第二十一条　以其他方式承包农村土地，在同等条件下，本集体经济组织成员有优先承包权。
本集体经济组织成员主张优先承包权的，应当在集体经济组织确定的期间内，书面提出优先承包请求。集体经济组织确定的期间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_209bd84f4ce5_21 := floorMet 30
theorem rule_209bd84f4ce5_21 (actual : Nat) : check_209bd84f4ce5_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_209bd84f4ce5_21 29, check_209bd84f4ce5_21 30, check_209bd84f4ce5_21 31) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第二十五条　对符合临时庇护条件的家庭暴力受害人，负责处置的公安机关或者妇女联合会应当通知并协助民政部门将其安排至临时庇护场所、救助管理机构或者福利机构。
区县（自治县）人民政府可以单独或者依托救助管理机构、福利机构在本辖区内设立临时庇护场所，或者通过政府购买服务的方式，为家庭暴力受害人提供临时帮助。依托救助管理机构、福利机构设立的临时庇护场所应当与其他救助服务区域分开设置。
临时庇护场所依据性别、年龄实行分类分区救助，为受害人提供食宿、心理安慰、法律帮助等临时救助，保护受害人安全和隐私，防止加害人继续实施加害行为。对无民事行为能力、限制民事行为能力的受害人，还应当安排专人陪护并提供适合其年龄、智力、心理的照顾。
临时庇护期限一般不超过十日；确因特殊情况需要延长的，应当报区县（自治县）民政部门同意。
数量上限 · 「不超过十日」
-/
def check_dc0456dfb0b0_25 := ceilingMet 10
theorem rule_dc0456dfb0b0_25 (actual : Nat) : check_dc0456dfb0b0_25 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_dc0456dfb0b0_25 9, check_dc0456dfb0b0_25 10, check_dc0456dfb0b0_25 11) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第三十九条　人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，人民法院可以根据申请人的申请撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_dc0456dfb0b0_39 := ceilingMet 6
theorem rule_dc0456dfb0b0_39 (actual : Nat) : check_dc0456dfb0b0_39 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_dc0456dfb0b0_39 5, check_dc0456dfb0b0_39 6, check_dc0456dfb0b0_39 7) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第四十三条　被申请人违反人身安全保护令，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，人民法院应当给予训诫，可以根据情节轻重处以一千元以下罚款、十五日以下拘留。
罚款上限 · 「一千元以下罚款」
-/
def check_dc0456dfb0b0_43 := ceilingMet 100000
theorem rule_dc0456dfb0b0_43 (actual : Nat) : check_dc0456dfb0b0_43 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_dc0456dfb0b0_43 99999, check_dc0456dfb0b0_43 100000, check_dc0456dfb0b0_43 100001) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第五十七条　特定问题调查委员会成员名单由主任会议提出，经人大常委会审议通过。特定问题调查委员会成员由本级人大常委会组成人员和本级人大代表担任，设主任委员一人、副主任委员若干人和委员若干人，总人数不得少于五人。
特定问题调查委员会根据需要可以聘请有关专家参加调查工作，可以在国家机关中选配工作人员，为调查委员会提供服务。
数量下限 · 「不得少于五人」
-/
def check_5da8a2c44507_57 := floorMet 5
theorem rule_5da8a2c44507_57 (actual : Nat) : check_5da8a2c44507_57 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_5da8a2c44507_57 4, check_5da8a2c44507_57 5, check_5da8a2c44507_57 6) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第六十八条　人大常委会会议审议撤职案时，有关机关的负责人应当到会听取审议情况，回答询问或者作补充说明。
撤职案在提请表决前，被提出撤职的人员有权在人大常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发人大常委会会议。
撤职案的表决采用无记名投票方式，由人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5da8a2c44507_68 := moreThanHalf
theorem rule_5da8a2c44507_68 (total yes : Nat) :
    check_5da8a2c44507_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5da8a2c44507_68 6 3, check_5da8a2c44507_68 6 4, check_5da8a2c44507_68 5 3, check_5da8a2c44507_68 5 6, check_5da8a2c44507_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文
第二十条　归侨、侨眷申请自费出国留学、讲学的，或者因经商出境的，在取得前往国入境签证前，所在单位或学校不得要求其退职或退学；在获准离境后应当允许其保留公职或学籍至少一年。
归侨、侨眷申请出境定居，所在单位和有关部门应及时办理有关手续，不得无故阻挠和拖延；在其取得定居国入境签证前，不得以出境定居为由予以辞退、解职或者解除终止劳动合同。
数量下限 · 「至少一年」
-/
def check_9c2f813d52fd_20 := floorMet 1
theorem rule_9c2f813d52fd_20 (actual : Nat) : check_9c2f813d52fd_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9c2f813d52fd_20 0, check_9c2f813d52fd_20 1, check_9c2f813d52fd_20 2) = (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第六条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。
召集村民会议，应当提前十天通知村民。
提前量 · 「提前十天」
-/
def check_ec5f7c1f0bbc_6 := leadDifference 10
theorem rule_ec5f7c1f0bbc_6 (actual : Nat) : check_ec5f7c1f0bbc_6 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_ec5f7c1f0bbc_6 9, check_ec5f7c1f0bbc_6 10, check_ec5f7c1f0bbc_6 11) = (-1, 0, 1) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第七条　村民会议一般集中召开，也可以分片区召开。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
村民外出，村民委员会不能与本人取得联系或者联系后不能回村参加会议的，以及正在发病期间的精神病患者和无法明确表达本人意志的智力残疾者，不计算在参加村民会议的村民总数内。村民委员会应当在村民会议上报告村民总数统计情况和不计算在参加村民会议的村民总数内的村民的联系情况。
比例下限 · 「三分之二以上」
-/
def check_ec5f7c1f0bbc_7 := fractionMin 2 3
theorem rule_ec5f7c1f0bbc_7 (total part : Nat) :
    check_ec5f7c1f0bbc_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_ec5f7c1f0bbc_7 3 1, check_ec5f7c1f0bbc_7 3 2, check_ec5f7c1f0bbc_7 3 3, check_ec5f7c1f0bbc_7 0 0, check_ec5f7c1f0bbc_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第十一条　村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意，且不得与村民会议所作的决定相抵触。
村民代表会议讨论决定的事项分歧较大，难以形成决议的，应当提交村民会议讨论决定。
过半数 · 「过半数」
-/
def check_ec5f7c1f0bbc_11 := moreThanHalf
theorem rule_ec5f7c1f0bbc_11 (total yes : Nat) :
    check_ec5f7c1f0bbc_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ec5f7c1f0bbc_11 6 3, check_ec5f7c1f0bbc_11 6 4, check_ec5f7c1f0bbc_11 5 3, check_ec5f7c1f0bbc_11 5 6, check_ec5f7c1f0bbc_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第二十六条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_ec5f7c1f0bbc_26 := moreThanHalf
theorem rule_ec5f7c1f0bbc_26 (total yes : Nat) :
    check_ec5f7c1f0bbc_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ec5f7c1f0bbc_26 6 3, check_ec5f7c1f0bbc_26 6 4, check_ec5f7c1f0bbc_26 5 3, check_ec5f7c1f0bbc_26 5 6, check_ec5f7c1f0bbc_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文
第四十一条　违反本办法规定，开垦五度以上、二十五度以下的荒坡地未制定水土流失防治方案的，由水行政主管部门责令限期改正；逾期未制定水土流失防治方案的，按照开垦面积，对个人处每平方米一元以下的罚款，对单位处每平方米五元以下的罚款。
罚款上限 · 「一元以下的罚款」
-/
def check_8216a44c56b8_41 := ceilingMet 100
theorem rule_8216a44c56b8_41 (actual : Nat) : check_8216a44c56b8_41 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_8216a44c56b8_41 99, check_8216a44c56b8_41 100, check_8216a44c56b8_41 101) = (true, true, false) := by decide

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文
第十六条　市、区县（自治县）人民政府及其有关部门应当将职业教育教师的培养培训工作纳入教师队伍建设规划，提升职业学校教师理论教学和实践教学能力，培养高素质专业化教师队伍。
支持高等学校按照规定设立职业教育师范院系、开设相关专业，联合企业、事业单位、行业组织等合作开展职业教育教师培养培训。
职业学校应当落实五年一周期的教师全员轮训制度，职业学校专业课教师（含实习指导教师）每五年到企业或者生产服务一线实践的时间不少于六个月。产教融合型企业、规模以上企业应当提供职工总数百分之二以上的岗位接纳教师实践。
数量下限 · 「不少于六个月」
-/
def check_7886f47ea6fe_16 := floorMet 6
theorem rule_7886f47ea6fe_16 (actual : Nat) : check_7886f47ea6fe_16 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_7886f47ea6fe_16 5, check_7886f47ea6fe_16 6, check_7886f47ea6fe_16 7) = (false, true, true) := by decide

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文
第六十八条　在未完成企业生产、生活迁建任务并形成生产能力前利用移民补偿资金归还企业集资、贷款或其他债务的，由移民行政部门责令限期退还，并可处以五万元以下的罚款；对直接负责的主管人员及直接责任人员，可依法给予行政处分；造成移民补偿资金重大损失，构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_540e00300e52_68 := ceilingMet 5000000
theorem rule_540e00300e52_68 (actual : Nat) : check_540e00300e52_68 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_540e00300e52_68 4999999, check_540e00300e52_68 5000000, check_540e00300e52_68 5000001) = (true, true, false) := by decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文
第四十七条　用人单位、经营性人力资源服务机构、培训机构和劳动者骗取就业专项资金的，由人力资源和社会保障行政部门责令退回被骗取的就业专项资金，处骗取金额一倍以上三倍以下罚款；有违法所得的，没收违法所得；情节严重的，吊销人力资源服务许可证，取消享受政府补贴培训资格；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e3ea40d64a96_47 := scaledBand 1 3
theorem rule_e3ea40d64a96_47 (base paid : Nat) :
    check_e3ea40d64a96_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e3ea40d64a96_47 101 100, check_e3ea40d64a96_47 101 101, check_e3ea40d64a96_47 101 303, check_e3ea40d64a96_47 101 304, check_e3ea40d64a96_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文
第五十条　经营性人力资源服务机构以职业中介活动为名，骗取劳动者钱物的，由人力资源和社会保障行政部门吊销其人力资源服务许可证，没收违法所得，并处违法所得三倍以上五倍以下罚款。对当事人造成损害的，应当承担赔偿责任。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_e3ea40d64a96_50 := scaledBand 3 5
theorem rule_e3ea40d64a96_50 (base paid : Nat) :
    check_e3ea40d64a96_50 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_e3ea40d64a96_50 101 302, check_e3ea40d64a96_50 101 303, check_e3ea40d64a96_50 101 505, check_e3ea40d64a96_50 101 506, check_e3ea40d64a96_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第六条　居民委员会每届任期五年，届满应当及时举行换届选举。居民委员会成员可以连选连任。
居民委员会因特殊情况不能按时举行换届选举的，街道办事处应当报区县（自治县）人民政府批准；区县（自治县）辖区内所有居民委员会因特殊情况不能按时举行换届选举的，区县（自治县）人民政府应当报市人民政府批准；全市辖区内所有居民委员会因特殊情况不能按时举行换届选举的，市人民政府应当报市人民代表大会常务委员会批准。延期换届选举的时间一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_5dc78122069b_6 := ceilingMet 1
theorem rule_5dc78122069b_6 (actual : Nat) : check_5dc78122069b_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_5dc78122069b_6 0, check_5dc78122069b_6 1, check_5dc78122069b_6 2) = (true, true, false) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第十五条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
居民的年龄计算以选举日为截止日期，出生日期以居民身份证记载的日期为准，无居民身份证的，以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_5dc78122069b_15 := floorMet 18
theorem rule_5dc78122069b_15 (actual : Nat) : check_5dc78122069b_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_5dc78122069b_15 17, check_5dc78122069b_15 18, check_5dc78122069b_15 19) = (false, true, true) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第二十七条　选举期间外出的选民，可以书面委托本社区其他选民代为投票。每一选民接受的委托不得超过三人。候选人不得接受委托投票。代为投票不得违背委托人的意愿。
委托人或者受委托人应当在选举日五日前向居民选举委员会申请办理委托投票，居民选举委员会审核后发放委托投票证，并在选举日两日前在居民委员会和各居民小组所在地公布委托人和受委托人名单。
采取居民代表选举方式的，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_5dc78122069b_27 := ceilingMet 3
theorem rule_5dc78122069b_27 (actual : Nat) : check_5dc78122069b_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_5dc78122069b_27 2, check_5dc78122069b_27 3, check_5dc78122069b_27 4) = (true, true, false) := by decide

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文
第十条　工会组织的建立，应当报上一级工会批准。
市和区县（自治县）总工会及其产业工会每届任期五年。基层工会委员会每届任期三年或者五年。任期届满应当如期进行换届选举，在特殊情况下，经上一级工会批准，可以提前或延期举行。
工会主席、副主席和经费审查委员会主任、副主任缺额时，应当及时补选，空缺时间一般不超过三个月。
数量上限 · 「不超过三个月」
-/
def check_bbaa37f8d789_10 := ceilingMet 3
theorem rule_bbaa37f8d789_10 (actual : Nat) : check_bbaa37f8d789_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_bbaa37f8d789_10 2, check_bbaa37f8d789_10 3, check_bbaa37f8d789_10 4) = (true, true, false) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第十六条　市政设施养护维修施工现场应当设置规范的警示标志，标明修复期限，采取安全防护措施，保障行人、车辆安全；施工时应当采取低噪声、防扬尘的施工设备和施工方法，符合环境保护要求。
施工现场影响交通安全、畅通的，依照《重庆市道路交通安全条例》的相关规定执行。
对位于繁华地段、窗口地区主干道的重大养护维修工程，应当提前五日向社会发布公告，同时要避开交通高峰期。
城市道路养护维修专用车辆应当使用统一标志，执行应急任务时，在保证交通安全畅通的情况下，不受行驶路线和行驶方向的限制。
提前量 · 「提前五日」
-/
def check_c13323a40263_16 := leadDifference 5
theorem rule_c13323a40263_16 (actual : Nat) : check_c13323a40263_16 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_c13323a40263_16 4, check_c13323a40263_16 5, check_c13323a40263_16 6) = (-1, 0, 1) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第三十条　建设单位或者建设项目主管部门审定竣工结算实行限时制。竣工结算资料齐备的大中型工程的结算审定，不得超过三个月，一般小型工程应当不超过一个月。
数量上限 · 「不得超过三个月」
-/
def check_9502480e74c6_30 := ceilingMet 3
theorem rule_9502480e74c6_30 (actual : Nat) : check_9502480e74c6_30 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9502480e74c6_30 2, check_9502480e74c6_30 3, check_9502480e74c6_30 4) = (true, true, false) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第二十三条　建筑围护结构保温工程的保修期限不得低于五年。保修期自竣工验收合格之日起计算。
建筑围护结构保温工程在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务。
数量下限 · 「不得低于五年」
-/
def check_16d9b2888cc0_23 := floorMet 5
theorem rule_16d9b2888cc0_23 (actual : Nat) : check_16d9b2888cc0_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_16d9b2888cc0_23 4, check_16d9b2888cc0_23 5, check_16d9b2888cc0_23 6) = (false, true, true) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第三十七条　违反本条例规定，设计单位在初步设计阶段未编制建筑节能设计专篇和项目热工计算书，或者在施工图设计阶段未落实初步设计审批意见和建筑节能强制性标准规定的技术措施的，由住房城乡建设主管部门责令限期改正；逾期未改正的，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_16d9b2888cc0_37 := ceilingMet 3000000
theorem rule_16d9b2888cc0_37 (actual : Nat) : check_16d9b2888cc0_37 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_16d9b2888cc0_37 2999999, check_16d9b2888cc0_37 3000000, check_16d9b2888cc0_37 3000001) = (true, true, false) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第十八条　市、区县（自治县）人民政府批准举办的展会或者各类大型活动需要设置临时户外广告的，可以在批准的展会或者大型活动的举办区域范围内设置。设置人应当持临时户外广告设置方案和展会（活动）批准文件向城市管理主管部门申请设置临时户外广告。
主城区范围内的临时户外广告由市城市管理主管部门批准设置，其他区县（自治县）范围内的临时户外广告由所在地区县（自治县）城市管理主管部门批准设置。
临时户外广告的设置期限应当与经批准的展会或者活动的期限一致，但是，最长不得超过三十日。设置期满，设置人应当在二十四小时内负责拆除。
数量上限 · 「最长不得超过三十日」
-/
def check_48c03fe9e630_18 := ceilingMet 30
theorem rule_48c03fe9e630_18 (actual : Nat) : check_48c03fe9e630_18 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_48c03fe9e630_18 29, check_48c03fe9e630_18 30, check_48c03fe9e630_18 31) = (true, true, false) := by decide

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文
第二十三条　经认定登记的技术合同，提供技术的当事人可从所取得的技术性收入中，提取百分之二十至百分之四十的奖励费，直接服务于本市农业、环境保护收入中，可提取不超过百分之五十的奖励费，作为对该技术项目直接完成人的奖励。奖励费在成本费用中列支，不计入单位工资总额。
比例上限 · 「不超过百分之五十」
-/
def check_a3e27370ee86_23 := fractionMax 50 100
theorem rule_a3e27370ee86_23 (total part : Nat) :
    check_a3e27370ee86_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 50 * total = 0 :=
  fraction_max_excess 50 100 total part
example : (check_a3e27370ee86_23 100 49, check_a3e27370ee86_23 100 50, check_a3e27370ee86_23 100 51, check_a3e27370ee86_23 0 0, check_a3e27370ee86_23 100 101) =
    (true, true, false, false, false) := by decide

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文
第三十一条　伪造或骗取技术合同认定登记、备案登记证明的，由技术市场主管部门予以撤销，对其处以五千元以下的罚款，并对已经享受优惠的，由技术市场管理部门会同有关部门对优惠所得予以收缴。
罚款上限 · 「五千元以下的罚款」
-/
def check_a3e27370ee86_31 := ceilingMet 500000
theorem rule_a3e27370ee86_31 (actual : Nat) : check_a3e27370ee86_31 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a3e27370ee86_31 499999, check_a3e27370ee86_31 500000, check_a3e27370ee86_31 500001) = (true, true, false) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第五十二条　本市推行招标投标资料电子化管理。依法必须进行招标的项目，招标人、招标代理机构、招标投标交易场所运行服务机构应当按照国家有关规定妥善保存招标档案。招标档案的保存期限自合同签订之日起，不少于十五年。
数量下限 · 「不少于十五年」
-/
def check_52e643524797_52 := floorMet 15
theorem rule_52e643524797_52 (actual : Nat) : check_52e643524797_52 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_52e643524797_52 14, check_52e643524797_52 15, check_52e643524797_52 16) = (false, true, true) := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第十九条　 督学对学校依法依规办学实施经常性督导，发现问题应当及时督促学校处理。
经常性督导每学期不得少于两次；经常性督导结束，督学应当向教育督导机构提交督导报告。
数量下限 · 「不得少于两次」
-/
def check_c2f43f6bf354_19 := floorMet 2
theorem rule_c2f43f6bf354_19 (actual : Nat) : check_c2f43f6bf354_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c2f43f6bf354_19 1, check_c2f43f6bf354_19 2, check_c2f43f6bf354_19 3) = (false, true, true) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第十六条　数据处理者开展数据处理活动的，应当记录维护数据安全所需的日志，并按照下列要求保存：
（一）日志留存时间不得少于六个月；
（二）互联网政务应用的相关日志留存时间不得少于一年；
（三）涉及重要数据安全事件处置、溯源的，相关日志留存时间不得少于一年；
（四）涉及向他人提供、委托处理、共同处理重要数据、个人信息的，相关日志留存时间不得少于三年。
数量下限 · 「不得少于六个月」
-/
def check_6bd4072b5580_16 := floorMet 6
theorem rule_6bd4072b5580_16 (actual : Nat) : check_6bd4072b5580_16 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_6bd4072b5580_16 5, check_6bd4072b5580_16 6, check_6bd4072b5580_16 7) = (false, true, true) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第四十八条　利用公共资源建设的景区门票价格及景区内交通运输服务价格实行政府定价或者政府指导价，严格控制价格上涨，不得通过增加另行收费项目等方式变相涨价。拟收费或者提高价格的，应当举行听证会，征求旅游者、经营者和有关方面的意见，论证其必要性、可行性。
景区提高门票价格应当提前六个月公布。
景区内设有收费旅游点或者旅游项目的，经营者应当分别设置单一门票和联票、套票，并同时向旅游者公示，由旅游者选购；不得强行向旅游者销售联票、套票，或者以有偿搭配其他产品、服务的方式售票。
提前量 · 「提前六个月」
-/
def check_f9de6045d20c_48 := leadDifference 6
theorem rule_f9de6045d20c_48 (actual : Nat) : check_f9de6045d20c_48 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_f9de6045d20c_48 5, check_f9de6045d20c_48 6, check_f9de6045d20c_48 7) = (-1, 0, 1) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第四十六条　人民法院在司法活动中，应当严格执行不公开审理的规定。对已满十四周岁未满十六周岁的未成年人犯罪案件，一律不公开审理；已满十六周岁未满十八周岁的未成年人犯罪案件，一般也不公开审理。
对被害人为未成年人的性侵害案件，人民法院一律不得公开审理，公安机关、人民检察院、人民法院以及司法行政主管部门在办理案件过程中，应当给予被害人特别保护。
年满周岁 · 「已满十四周岁」
-/
def check_3319b6f498f7_46 := floorMet 14
theorem rule_3319b6f498f7_46 (actual : Nat) : check_3319b6f498f7_46 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_3319b6f498f7_46 13, check_3319b6f498f7_46 14, check_3319b6f498f7_46 15) = (false, true, true) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第六条　村民委员会每届任期五年，届满应当及时举行换届选举。村民委员会成员可以连选连任。
乡、民族乡、镇辖区内有村民委员会因特殊情况不能按时举行换届选举的，乡、民族乡、镇人民政府应当报区县（自治县）人民政府批准；区县（自治县）辖区内所有村民委员会因特殊情况不能按时举行换届选举的，区县（自治县）人民政府应当报市人民政府批准；全市辖区内所有村民委员会因特殊情况不能按时举行换届选举的，市人民政府应当报市人民代表大会常务委员会批准。延期换届选举的时间一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_8932e57a0540_6 := ceilingMet 1
theorem rule_8932e57a0540_6 (actual : Nat) : check_8932e57a0540_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8932e57a0540_6 0, check_8932e57a0540_6 1, check_8932e57a0540_6 2) = (true, true, false) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第十六条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。但是，依照法律被剥夺政治权利的人除外。
村民的年龄计算以选举日为截止日期，出生日期以居民身份证记载的日期为准，无居民身份证的以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_8932e57a0540_16 := floorMet 18
theorem rule_8932e57a0540_16 (actual : Nat) : check_8932e57a0540_16 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8932e57a0540_16 17, check_8932e57a0540_16 18, check_8932e57a0540_16 19) = (false, true, true) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第二十九条　登记参加选举的村民，选举期间不能到场参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。但是，每一村民接受委托投票不得超过三人。候选人不得接受委托投票。代为投票不得违背委托人的意愿。
禁止投票现场临时委托的行为。委托人或者受委托人应当在选举日五日前向村民选举委员会申请办理委托投票，村民选举委员会审核后发放委托投票证，并在选举日两日前在村民委员会和各村民小组所在地公布委托人和受委托人名单。
数量上限 · 「不得超过三人」
-/
def check_8932e57a0540_29 := ceilingMet 3
theorem rule_8932e57a0540_29 (actual : Nat) : check_8932e57a0540_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8932e57a0540_29 2, check_8932e57a0540_29 3, check_8932e57a0540_29 4) = (true, true, false) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十一条　投票结束后，所有票箱应当当场密封，并于当日由三名以上选举工作人员护送到选举主会场集中，由监票人、计票人当众共同开启，由唱票人、计票人公开唱票和计票。
有登记参加选举的村民的过半数参加投票的，选举有效。每次选举收回的票数多于发出票数的，选举无效；等于或者少于发出票数的，选举有效。选票上所选的每项职务人数多于应选人数的为无效票；等于或者少于应选人数的为有效票。
对无法辨认的选票，经监票人认定，提交村民选举委员会审查。村民选举委员会确认部分无法辨认的选票，能辨认的部分有效；全部无法辨认的为无效票。无效票计入选票总数。
投票结果由监票人当场公布，并记录、签字。
过半数 · 「过半数」
-/
def check_8932e57a0540_31 := moreThanHalf
theorem rule_8932e57a0540_31 (total yes : Nat) :
    check_8932e57a0540_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8932e57a0540_31 6 3, check_8932e57a0540_31 6 4, check_8932e57a0540_31 5 3, check_8932e57a0540_31 5 6, check_8932e57a0540_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十一条　村民代表由各村民小组的村民按照每五至十五户推选一人或者由每个村民小组推选若干人的方式推选。妇女村民代表应当占村民代表会议组成人员的三分之一以上。
三分之二以上有选举权的户代表或者本村民小组三分之二以上登记参加选举的村民参加投票，推选有效，获得过半数选票的当选。获得过半数选票的人数多于应选人数时，得票多的当选；票数相等，不能确定当选人时，应当对得票数相等的人再次投票，得票多的当选；当选人数不足应选名额的，应当就不足的名额另行选举。
比例下限 · 「三分之一以上」
-/
def check_8932e57a0540_41 := fractionMin 1 3
theorem rule_8932e57a0540_41 (total part : Nat) :
    check_8932e57a0540_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_8932e57a0540_41 3 0, check_8932e57a0540_41 3 1, check_8932e57a0540_41 3 2, check_8932e57a0540_41 0 0, check_8932e57a0540_41 3 4) =
    (false, true, true, false, false) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第四十三条　因村镇供水工程施工或者供水设施检修等原因，需要临时停止供水的，供水单位应当提前二十四小时通知用水户。预计连续超过四十八小时不能恢复正常供水的，供水单位应当采取必要的应急供水措施，保证用水户生活用水。
因发生灾害或者紧急事故致使供水中断的，供水单位应当积极组织抢修，及时通知用水户，并报告区县（自治县）水行政主管部门和乡（镇）人民政府、街道办事处。
提前量 · 「提前二十四小时」
-/
def check_c4c5ea623b58_43 := leadDifference 24
theorem rule_c4c5ea623b58_43 (actual : Nat) : check_c4c5ea623b58_43 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_c4c5ea623b58_43 23, check_c4c5ea623b58_43 24, check_c4c5ea623b58_43 25) = (-1, 0, 1) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第四十四条　已投入运行的村镇供水工程，供水单位不得随意停止或者退出运营。
供水单位确需停止或者退出供水运营的，应当提前三个月按照监督管理权限向区县（自治县）人民政府或者乡（镇）人民政府、街道办事处提出申请，有关人民政府应当采取相应措施保证供水。
提前量 · 「提前三个月」
-/
def check_c4c5ea623b58_44 := leadDifference 3
theorem rule_c4c5ea623b58_44 (actual : Nat) : check_c4c5ea623b58_44 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_c4c5ea623b58_44 2, check_c4c5ea623b58_44 3, check_c4c5ea623b58_44 4) = (-1, 0, 1) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文
第四十九条　违反城乡规划主管部门核发的规划许可的规定进行建设的，由所在地城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之十的罚款。无法采取改正措施消除对规划实施影响的，限期拆除；不能拆除的，没收实物或者违法收入，可并处建设工程造价百分之十的罚款。
违反本条例第二十条第三款规定，未经城乡建设主管部门或者受其委托的乡（镇）人民政府批准擅自施工的，由所在地城乡建设主管部门或者受其委托的乡（镇）人民政府责令停止施工，限期改正。对建设单位或者个人处工程合同价款百分之一以上百分之二以下罚款；对施工单位处三万元以下罚款。
违反乡（镇）人民政府核发的农村居民住宅建设规划许可的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正，逾期不改正的，可以拆除。
修建违法建筑的，由具有查处职责的相关部门或者乡（镇）人民政府依法查处。
罚款上限 · 「三万元以下罚款」
-/
def check_1130839cb8ba_49 := ceilingMet 3000000
theorem rule_1130839cb8ba_49 (actual : Nat) : check_1130839cb8ba_49 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_1130839cb8ba_49 2999999, check_1130839cb8ba_49 3000000, check_1130839cb8ba_49 3000001) = (true, true, false) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文
第五十条　违反村镇环境卫生和村容镇貌管理的规定，乱堆粪便、垃圾、柴草、杂物的，由村民委员会批评教育，责令改正；拒不改正的，乡（镇）人民政府可以处五百元以下罚款。
破坏绿化、损毁古树名木，或者有其他破坏村容镇貌和环境卫生行为的，由乡（镇）人民政府或者有关主管部门责令改正，依照法律、法规的规定处以罚款；造成损失的，应当依法赔偿。
罚款上限 · 「五百元以下罚款」
-/
def check_1130839cb8ba_50 := ceilingMet 50000
theorem rule_1130839cb8ba_50 (actual : Nat) : check_1130839cb8ba_50 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_1130839cb8ba_50 49999, check_1130839cb8ba_50 50000, check_1130839cb8ba_50 50001) = (true, true, false) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第十七条　人民警察在查禁赌博活动时不得少于二人，并应严格遵守法定程序，主动向当事人或有关人员出示执法证件。
数量下限 · 「不得少于二人」
-/
def check_e75967f0f818_17 := floorMet 2
theorem rule_e75967f0f818_17 (actual : Nat) : check_e75967f0f818_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e75967f0f818_17 1, check_e75967f0f818_17 2, check_e75967f0f818_17 3) = (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第二十一条　新造林作业与防火林带建设应当同步规划、同步设计、同步施工、同步验收，并将相关资料报区县（自治县）林业主管部门备案。
新造林面积在二十公顷以上的，应当按照每公顷不低于十米的标准营造生物防火林带。现有成片的针叶林区面积在三十公顷以上的，应当按照生物防火林带建设规划新建或者改建。
林区的住宅、厂房、易燃易爆场所周围，应当开辟宽度在十米以上的防火隔离带或者营造生物防火林带。
数量下限 · 「不低于十米」
-/
def check_d4537728a74d_21 := floorMet 10
theorem rule_d4537728a74d_21 (actual : Nat) : check_d4537728a74d_21 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d4537728a74d_21 9, check_d4537728a74d_21 10, check_d4537728a74d_21 11) = (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第二十六条　森林火灾扑救队伍应当配备扑救工具和装备，接受森林防火指挥机构的指挥调度。
各级人民政府森林防火指挥机构应当每年组织森林火灾扑救队伍开展不少于一次业务知识培训和森林火灾应急演练。
数量下限 · 「不少于一次」
-/
def check_d4537728a74d_26 := floorMet 1
theorem rule_d4537728a74d_26 (actual : Nat) : check_d4537728a74d_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d4537728a74d_26 0, check_d4537728a74d_26 1, check_d4537728a74d_26 2) = (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第四十八条　区县（自治县）人民政府林业主管部门可以委托乡（镇）林业站对违反《森林防火条例》和本条例规定的行为，实施警告或者处二百元以下罚款的处罚。
罚款上限 · 「二百元以下罚款」
-/
def check_d4537728a74d_48 := ceilingMet 20000
theorem rule_d4537728a74d_48 (actual : Nat) : check_d4537728a74d_48 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_d4537728a74d_48 19999, check_d4537728a74d_48 20000, check_d4537728a74d_48 20001) = (true, true, false) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第二十六条　植物检疫证书有效期不得超过三十天。
植物检疫证书由市植物检疫机构按照国家农业、林业主管部门规定的格式统一印制。
数量上限 · 「不得超过三十天」
-/
def check_bc3a952aa0f2_26 := ceilingMet 30
theorem rule_bc3a952aa0f2_26 (actual : Nat) : check_bc3a952aa0f2_26 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_bc3a952aa0f2_26 29, check_bc3a952aa0f2_26 30, check_bc3a952aa0f2_26 31) = (true, true, false) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文
第五条　市、区县（自治县）人民政府应当将残疾人事业经费列入财政预算，建立稳定的经费保障机制。
市、区县（自治县）留存的福利彩票公益金应当按照不低于百分之十的比例用于发展残疾人事业，体育彩票公益金应当按照不低于百分之五的比例用于发展残疾人体育事业。
鼓励社会组织和个人为发展残疾人事业提供捐助和服务。
财政、审计等部门应当加强对残疾人事业经费和彩票公益金使用情况的检查、监督。
比例下限 · 「不低于百分之十」
-/
def check_f2bf49c1e2d0_5 := fractionMin 10 100
theorem rule_f2bf49c1e2d0_5 (total part : Nat) :
    check_f2bf49c1e2d0_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_f2bf49c1e2d0_5 100 9, check_f2bf49c1e2d0_5 100 10, check_f2bf49c1e2d0_5 100 11, check_f2bf49c1e2d0_5 0 0, check_f2bf49c1e2d0_5 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第十条　正常死亡的遗体火化，必须凭卫生行政部门规定的医疗机构或公安部门出具的死亡证明。
非正常死亡的遗体或无名尸体火化，由区县（自治县）以上公安、检察、审判机关出据死亡鉴定书。遗体因办案需保存在殡仪馆的，不得超过三十日；确需延期的，由办案单位持区县（自治县）以上公安、检察、审判机关出具的证明，办理延期手续；逾期未办理延期手续的，殡仪馆可直接火化。
数量上限 · 「不得超过三十日」
-/
def check_30103694f75a_10 := ceilingMet 30
theorem rule_30103694f75a_10 (actual : Nat) : check_30103694f75a_10 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_30103694f75a_10 29, check_30103694f75a_10 30, check_30103694f75a_10 31) = (true, true, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十一条　严格限制公墓、墓穴占地面积和使用年限。埋葬骨灰的单人墓和双人合葬墓占地面积不得超过一平方米；埋葬遗体的单人墓占地面积不得超过四平方米；埋葬遗体的双人合葬墓占地面积不得超过六平方米。墓穴使用期限不超过二十年，逾期，墓主应重新办理手续。
数量上限 · 「不超过二十年」
-/
def check_30103694f75a_21 := ceilingMet 20
theorem rule_30103694f75a_21 (actual : Nat) : check_30103694f75a_21 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_30103694f75a_21 19, check_30103694f75a_21 20, check_30103694f75a_21 21) = (true, true, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十七条　未经批准，擅自兴建殡葬设施或者建立或恢复宗族墓地的，由区县（自治县）民政部门会同住房城乡建设、规划自然资源部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_30103694f75a_27 := scaledBand 1 3
theorem rule_30103694f75a_27 (base paid : Nat) :
    check_30103694f75a_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_30103694f75a_27 101 100, check_30103694f75a_27 101 101, check_30103694f75a_27 101 303, check_30103694f75a_27 101 304, check_30103694f75a_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十九条　墓穴占地面积超过规定标准的，由区县（自治县）民政部门责令停止限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_30103694f75a_29 := scaledBand 1 3
theorem rule_30103694f75a_29 (base paid : Nat) :
    check_30103694f75a_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_30103694f75a_29 101 100, check_30103694f75a_29 101 101, check_30103694f75a_29 101 303, check_30103694f75a_29 101 304, check_30103694f75a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第二十三条　在水域举办大型群众性活动，承办者应当按照法律、行政法规的规定提出申请，取得公安机关安全许可。
在水域举办非大型群众性活动的，承办者的主要负责人为安全责任人。在水上举办参加人数三十人以上或者在其他水域举办参加人数二百人以上的非大型群众性活动，承办者应当提前七日向活动地公安机关报告，并提供安全工作方案、应急救援预案以及负责人身份证明等材料，配备安全工作人员，配置救生设施设备。公安机关接到报告后，应当及时派员进行指导、监督和检查。
在活动举办过程中发生公共安全事故的，安全责任人应当立即启动应急救援预案并向公安机关报告。
提前量 · 「提前七日」
-/
def check_52985f94780a_23 := leadDifference 7
theorem rule_52985f94780a_23 (actual : Nat) : check_52985f94780a_23 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_52985f94780a_23 6, check_52985f94780a_23 7, check_52985f94780a_23 8) = (-1, 0, 1) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第四十三条　拒不缴纳、拖延缴纳或者拖欠水资源费的，由市、区县（自治县）水行政主管部门责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应缴或者补缴水资源费一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_53a67d8c3adb_43 := scaledBand 1 5
theorem rule_53a67d8c3adb_43 (base paid : Nat) :
    check_53a67d8c3adb_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_53a67d8c3adb_43 101 100, check_53a67d8c3adb_43 101 101, check_53a67d8c3adb_43 101 505, check_53a67d8c3adb_43 101 506, check_53a67d8c3adb_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文
第十三条　市级河长履行下列主要职责：
（一）落实本级总河长决策事项，组织领导责任河流管理保护工作，督促协调解决重大问题；
（二）审查责任河流一河一策方案并督促实施；
（三）巡查责任河流，每年不少于两次；
（四）明确跨行政区域河流管理保护责任，协调责任河流上下游、左右岸落实联防联控；
（五）监督指导本级河长制责任单位、下级总河长、责任河流河长履行职责；
（六）国家和本市规定的其他职责。
数量下限 · 「不少于两次」
-/
def check_f39c581669da_13 := floorMet 2
theorem rule_f39c581669da_13 (actual : Nat) : check_f39c581669da_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f39c581669da_13 1, check_f39c581669da_13 2, check_f39c581669da_13 3) = (false, true, true) := by decide

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文
第十四条　区县（自治县）级河长履行下列主要职责：
（一）落实本级总河长决策事项，组织领导责任河流管理保护工作，组织开展突出问题专项整治；
（二）审查责任河流一河一策方案并督促实施；
（三）巡查责任河流，每季度不少于一次，协调解决巡河发现、本级有关部门和下一级河长上报、社会公众反映的有关问题；
（四）统筹责任河流上下游、左右岸、干支流管理保护工作，落实区域联防联控、部门协同联动；
（五）督促本级河长制责任单位、下级总河长、责任河流河长履行职责；
（六）落实市级河长、河长办公室交办事项；
（七）国家和本市规定的其他职责。
数量下限 · 「不少于一次」
-/
def check_f39c581669da_14 := floorMet 1
theorem rule_f39c581669da_14 (actual : Nat) : check_f39c581669da_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f39c581669da_14 0, check_f39c581669da_14 1, check_f39c581669da_14 2) = (false, true, true) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第十九条　基础测绘成果应当定期更新，更新周期应当与经济社会发展相适应，最长不得超过五年。
经济建设、国防建设、社会发展、生态保护、国土空间规划和自然灾害防治急需的基础测绘成果应当及时更新。
数量上限 · 「最长不得超过五年」
-/
def check_df27ece25c7e_19 := ceilingMet 5
theorem rule_df27ece25c7e_19 (actual : Nat) : check_df27ece25c7e_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_df27ece25c7e_19 4, check_df27ece25c7e_19 5, check_df27ece25c7e_19 6) = (true, true, false) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第五十七条　违反本条例规定，承包单位将测绘地理信息项目转包的，由规划自然资源主管部门责令限期改正，处约定报酬一倍以上二倍以下的罚款；情节严重的，吊销测绘资质证书。
违反本条例规定，承包单位将测绘地理信息项目违法分包或者接受分包的单位将测绘地理信息项目再次分包的，由规划自然资源主管部门责令限期改正，处分包金额千分之五以上千分之十以下的罚款；情节严重的，责令停业整顿。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_df27ece25c7e_57 := scaledBand 1 2
theorem rule_df27ece25c7e_57 (base paid : Nat) :
    check_df27ece25c7e_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_df27ece25c7e_57 101 100, check_df27ece25c7e_57 101 101, check_df27ece25c7e_57 101 202, check_df27ece25c7e_57 101 203, check_df27ece25c7e_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第五十八条　违反本条例规定，编制行政区划地图进行有偿标注、登载广告，或者违规收取公共地理信息标注费用的，由规划自然资源主管部门责令限期改正，处违法所得一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_df27ece25c7e_58 := scaledBand 1 2
theorem rule_df27ece25c7e_58 (base paid : Nat) :
    check_df27ece25c7e_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_df27ece25c7e_58 101 100, check_df27ece25c7e_58 101 101, check_df27ece25c7e_58 101 202, check_df27ece25c7e_58 101 203, check_df27ece25c7e_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第四十八条　违反本条例第十一条、第十三条、第十四条、第十五条、第十六条、第二十八条规定的，予以警告、处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_04601ef9c3f2_48 := ceilingMet 1000000
theorem rule_04601ef9c3f2_48 (actual : Nat) : check_04601ef9c3f2_48 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_04601ef9c3f2_48 999999, check_04601ef9c3f2_48 1000000, check_04601ef9c3f2_48 1000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第四十九条　违反本条例第十二条规定的，没收非法财物、没收违法所得、处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_04601ef9c3f2_49 := ceilingMet 1000000
theorem rule_04601ef9c3f2_49 (actual : Nat) : check_04601ef9c3f2_49 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_04601ef9c3f2_49 999999, check_04601ef9c3f2_49 1000000, check_04601ef9c3f2_49 1000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十条　有下列情形之一的，根据情节予以警告、没收非法财物、没收违法所得、处以违法所得一倍以上五倍以下罚款，没有违法所得的，处以一万元以下罚款；情节严重的，责令停业整顿：
（一）有本条例第十七条所列行为之一的；
（二）违反本条例规定，对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，故意拖延或者无理拒绝的。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_04601ef9c3f2_50 := scaledBand 1 5
theorem rule_04601ef9c3f2_50 (base paid : Nat) :
    check_04601ef9c3f2_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_04601ef9c3f2_50 101 100, check_04601ef9c3f2_50 101 101, check_04601ef9c3f2_50 101 505, check_04601ef9c3f2_50 101 506, check_04601ef9c3f2_50 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
