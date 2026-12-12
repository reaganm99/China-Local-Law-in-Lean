import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文
第九条　人大街道工委会议每季度至少举行一次，会议必须有过半数的人大街道工委组成人员出席。
人大街道工委主任因故不能召集会议的，可以委托副主任或者委员召集。
过半数 · 「过半数」
-/
def check_7fc7232fd51f_9 := moreThanHalf
theorem rule_7fc7232fd51f_9 (total yes : Nat) :
    check_7fc7232fd51f_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7fc7232fd51f_9 6 3, check_7fc7232fd51f_9 6 4, check_7fc7232fd51f_9 5 3, check_7fc7232fd51f_9 5 6, check_7fc7232fd51f_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文
第十条　人大街道工委年度工作计划、代表联络站活动计划等重要事项，应当经人大街道工委会议讨论通过。
会议讨论通过有关事项，应当经人大街道工委全体组成人员的过半数同意。
过半数 · 「过半数」
-/
def check_7fc7232fd51f_10 := moreThanHalf
theorem rule_7fc7232fd51f_10 (total yes : Nat) :
    check_7fc7232fd51f_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7fc7232fd51f_10 6 3, check_7fc7232fd51f_10 6 4, check_7fc7232fd51f_10 5 3, check_7fc7232fd51f_10 5 6, check_7fc7232fd51f_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第九条　专业技术人员接受继续教育的时间，应当每年累计不少于十二天或者七十二学时。
数量下限 · 「不少于十二天」
-/
def check_b2edb1bc5388_9 := floorMet 12
theorem rule_b2edb1bc5388_9 (actual : Nat) : check_b2edb1bc5388_9 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_b2edb1bc5388_9 11, check_b2edb1bc5388_9 12, check_b2edb1bc5388_9 13) = (false, true, true) := by decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文
第十四条　以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经省人民政府中医药主管部门组织实践技能和效果考核取得《中医（专长）医师资格证书》的，可以向其拟执业机构所在地县级以上人民政府中医药主管部门提出注册申请，按照考核内容进行执业注册。
注册后取得《中医（专长）医师执业证书》的，可以在注册的执业范围内以个人开业的方式或者在医疗机构内从事中医医疗活动。
数量下限 · 「至少两名」
-/
def check_a5727a6fbf98_14 := floorMet 2
theorem rule_a5727a6fbf98_14 (actual : Nat) : check_a5727a6fbf98_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a5727a6fbf98_14 1, check_a5727a6fbf98_14 2, check_a5727a6fbf98_14 3) = (false, true, true) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第七条　乡镇人民代表大会召开会议时，选举主席团。主席团选举产生后，负责主持本次人民代表大会会议和召集下一次的本级人民代表大会会议。
乡镇人民代表大会会议一般每年年初和年中各举行一次。经五分之一以上代表提议，可以临时召集本级人民代表大会会议。
乡镇人民代表大会会议会期不少于一天，有选举事项时适当延长会期。临时举行的乡镇人民代表大会会议会期，可以少于一天。
数量下限 · 「不少于一天」
-/
def check_771f7932214d_7 := floorMet 1
theorem rule_771f7932214d_7 (actual : Nat) : check_771f7932214d_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_771f7932214d_7 0, check_771f7932214d_7 1, check_771f7932214d_7 2) = (false, true, true) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第十六条　乡镇人民代表大会进行选举和表决，以全体代表的过半数通过。
乡镇人民代表大会通过决议、决定，按照大会议事规则可以采取投票、电子表决或者举手等方式进行表决。
过半数 · 「过半数」
-/
def check_771f7932214d_16 := moreThanHalf
theorem rule_771f7932214d_16 (total yes : Nat) :
    check_771f7932214d_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_771f7932214d_16 6 3, check_771f7932214d_16 6 4, check_771f7932214d_16 5 3, check_771f7932214d_16 5 6, check_771f7932214d_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第十九条　主席团由七至十一人组成；九万人以上的乡镇，主席团成员的名额可以适当增加，但不得超过十五人。
数量上限 · 「不得超过十五人」
-/
def check_771f7932214d_19 := ceilingMet 15
theorem rule_771f7932214d_19 (actual : Nat) : check_771f7932214d_19 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_771f7932214d_19 14, check_771f7932214d_19 15, check_771f7932214d_19 16) = (true, true, false) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第二十二条　主席团在本级人民代表大会闭会期间，至少每三个月举行一次会议。
主席团会议由乡镇人民代表大会主席召集，应当有全体成员的过半数出席，方能举行。
过半数 · 「过半数」
-/
def check_771f7932214d_22 := moreThanHalf
theorem rule_771f7932214d_22 (total yes : Nat) :
    check_771f7932214d_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_771f7932214d_22 6 3, check_771f7932214d_22 6 4, check_771f7932214d_22 5 3, check_771f7932214d_22 5 6, check_771f7932214d_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第二十四条　主席团决定事项，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_771f7932214d_24 := moreThanHalf
theorem rule_771f7932214d_24 (total yes : Nat) :
    check_771f7932214d_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_771f7932214d_24 6 3, check_771f7932214d_24 6 4, check_771f7932214d_24 5 3, check_771f7932214d_24 5 6, check_771f7932214d_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第四十三条　主席团应当有计划地组织好乡镇人民代表大会代表的学习培训工作。上级人民代表大会常务委员会应当对学习培训工作予以指导和支持。每届培训不少于一次，培训时间不少于三天。
数量下限 · 「不少于一次」
-/
def check_771f7932214d_43 := floorMet 1
theorem rule_771f7932214d_43 (actual : Nat) : check_771f7932214d_43 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_771f7932214d_43 0, check_771f7932214d_43 1, check_771f7932214d_43 2) = (false, true, true) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第四十四条　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职。乡镇人民代表大会接受辞职，须经人民代表大会过半数的代表通过。
过半数 · 「过半数」
-/
def check_771f7932214d_44 := moreThanHalf
theorem rule_771f7932214d_44 (total yes : Nat) :
    check_771f7932214d_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_771f7932214d_44 6 3, check_771f7932214d_44 6 4, check_771f7932214d_44 5 3, check_771f7932214d_44 5 6, check_771f7932214d_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第四十五条　选民有权依法罢免自己选出的代表。罢免乡镇人民代表大会代表由原选区选民三十人以上联名，向县级人民代表大会常务委员会书面提出罢免要求，罢免要求应当写明罢免理由。
被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
罢免代表需经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_771f7932214d_45 := moreThanHalf
theorem rule_771f7932214d_45 (total yes : Nat) :
    check_771f7932214d_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_771f7932214d_45 6 3, check_771f7932214d_45 6 4, check_771f7932214d_45 5 3, check_771f7932214d_45 5 6, check_771f7932214d_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第三十五条　生产者、销售者不按国家有关规定负责产品的修理、更换、退货和赔偿的，责令限期改正；拒不改正的，责令赔偿损失，可处违法所得一倍以上五倍以下的罚款，没有违法所得的，处以一万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_8eac5d407c67_35 := scaledBand 1 5
theorem rule_8eac5d407c67_35 (base paid : Nat) :
    check_8eac5d407c67_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_8eac5d407c67_35 101 100, check_8eac5d407c67_35 101 101, check_8eac5d407c67_35 101 505, check_8eac5d407c67_35 101 506, check_8eac5d407c67_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第三十六条　广告经营者和报刊、广播电台、电视台违反本条例第十四条规定的，责令停止发布广告并公开更正，没收该广告的广告费收入，处以该广告费一倍以上五倍以下的罚款，情节严重的，吊销广告经营许可证。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_8eac5d407c67_36 := scaledBand 1 5
theorem rule_8eac5d407c67_36 (base paid : Nat) :
    check_8eac5d407c67_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_8eac5d407c67_36 101 100, check_8eac5d407c67_36 101 101, check_8eac5d407c67_36 101 505, check_8eac5d407c67_36 101 506, check_8eac5d407c67_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文
第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频等方式出席会议。
过半数 · 「过半数」
-/
def check_b244498400a5_6 := moreThanHalf
theorem rule_b244498400a5_6 (total yes : Nat) :
    check_b244498400a5_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b244498400a5_6 6 3, check_b244498400a5_6 6 4, check_b244498400a5_6 5 3, check_b244498400a5_6 5 6, check_b244498400a5_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文
第五十一条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_b244498400a5_51 := moreThanHalf
theorem rule_b244498400a5_51 (total yes : Nat) :
    check_b244498400a5_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b244498400a5_51 6 3, check_b244498400a5_51 6 4, check_b244498400a5_51 5 3, check_b244498400a5_51 5 6, check_b244498400a5_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文
第六条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_716516e12e56_6 := fractionMin 2 3
theorem rule_716516e12e56_6 (total part : Nat) :
    check_716516e12e56_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_716516e12e56_6 3 1, check_716516e12e56_6 3 2, check_716516e12e56_6 3 3, check_716516e12e56_6 0 0, check_716516e12e56_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文
第十一条　主席团主持省人民代表大会会议。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团的决定，获主席团全体成员的过半数赞成为通过。
过半数 · 「过半数」
-/
def check_716516e12e56_11 := moreThanHalf
theorem rule_716516e12e56_11 (total yes : Nat) :
    check_716516e12e56_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_716516e12e56_11 6 3, check_716516e12e56_11 6 4, check_716516e12e56_11 5 3, check_716516e12e56_11 5 6, check_716516e12e56_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文
第二十七条　省人民代表大会常务委员会对准备提请省人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_716516e12e56_27 := floorMet 30
theorem rule_716516e12e56_27 (actual : Nat) : check_716516e12e56_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_716516e12e56_27 29, check_716516e12e56_27 30, check_716516e12e56_27 31) = (false, true, true) := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文
第三十九条　提名的国家机关领导人员候选人数符合选举办法规定的差额数的，由主席团提交代表酝酿、讨论后，进行选举。提名的国家机关领导人员候选人数超过选举办法规定的差额数的，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
提名的全国人民代表大会代表候选人的人数符合《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》规定的差额比例的，直接进行选举；超过《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》规定的最高差额比例的，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的具体差额比例，确定正式候选人名单，进行选举。
省人民代表大会换届选举本级国家机关领导人员、选举全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_716516e12e56_39 := floorMet 2
theorem rule_716516e12e56_39 (actual : Nat) : check_716516e12e56_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_716516e12e56_39 1, check_716516e12e56_39 2, check_716516e12e56_39 3) = (false, true, true) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第八条　职工方与企业可以就下列内容进行集体协商：
（一）劳动报酬的确定、增减；
（二）工作时间，主要包括工时制度、延长工作时间办法、特殊工种的工作时间、劳动定额标准；
（三）休息休假，主要包括日休息时间、周休息日安排、年休假办法、不能实行标准工时职工的休息休假和其他假期；
（四）劳动安全与卫生；
（五）保险和福利；
（六）女职工、年满十六周岁不满十八周岁的未成年工的特殊保护措施；
（七）集体合同的违约责任；
（八）双方认为应当协商的其他内容。
年满周岁 · 「年满十六周岁」
-/
def check_bc12a371715c_8 := floorMet 16
theorem rule_bc12a371715c_8 (actual : Nat) : check_bc12a371715c_8 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_bc12a371715c_8 15, check_bc12a371715c_8 16, check_bc12a371715c_8 17) = (false, true, true) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第十三条　企业方协商代表由企业法定代表人确定，首席协商代表应当由企业法定代表人或者企业法定代表人书面委托的本企业其他管理人员担任。
职工方协商代表由工会选派或者工会组织职工民主推选产生。首席协商代表应当由工会负责人担任。企业未建立工会的，由企业所在地地方总工会组织职工民主推选协商代表，并经本企业半数以上职工同意；首席协商代表由参加协商的代表推选产生。
协商代表的更换和替补，按照协商代表产生的程序进行。
比例下限 · 「半数以上」
-/
def check_bc12a371715c_13 := fractionMin 1 2
theorem rule_bc12a371715c_13 (total part : Nat) :
    check_bc12a371715c_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_bc12a371715c_13 2 0, check_bc12a371715c_13 2 1, check_bc12a371715c_13 2 2, check_bc12a371715c_13 0 0, check_bc12a371715c_13 2 3) =
    (false, true, true, false, false) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十条　集体协商期限为送达集体协商要求书面材料之日起三个月内。根据企业实际情况，双方协商同意可以适当缩短或者延长，但延长时间最长不超过六十日。
数量上限 · 「不超过六十日」
-/
def check_bc12a371715c_20 := ceilingMet 60
theorem rule_bc12a371715c_20 (actual : Nat) : check_bc12a371715c_20 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_bc12a371715c_20 59, check_bc12a371715c_20 60, check_bc12a371715c_20 61) = (true, true, false) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第二十一条　禁止在架空电力线路保护区内实施下列行为：
（一）烧窑、烧荒、烧田埂、烧稻草和燃放烟花爆竹等可能危及供电设施安全的野外用火；
（二）种植树木、竹子等高杆植物或者搭建棚屋、铁皮屋等建筑物、构筑物可能危及供电设施安全的；
（三）堆放谷物、草料、垃圾、矿渣、帆布、塑料薄膜以及其他易燃物、易爆物、易飘挂物或者使用钓竿、钓线等可能危及供电设施安全的物品；
（四）法律、法规规定的其他可能危及供电设施安全的行为。
在依法划定的架空电力保护区、电力电缆线路保护区内进行开挖、施工等作业可能危及供电设施安全的，有关单位和个人应当取得所在地电力行政主管部门的批准，并提前十个工作日书面通知供电企业，采取安全措施后，方可进行作业。
提前量 · 「提前十个工作日」
-/
def check_ee428110763c_21 := leadDifference 10
theorem rule_ee428110763c_21 (actual : Nat) : check_ee428110763c_21 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_ee428110763c_21 9, check_ee428110763c_21 10, check_ee428110763c_21 11) = (-1, 0, 1) := by decide

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文
第四十四条　政府采购部门应当在政府采购监督管理部门指定的媒体上及时向社会公开发布采购信息，实现采购预算、采购过程、采购结果全过程信息公开，为中小企业公平参与政府采购提供指导和服务。
向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
对于非专门面向中小企业的项目，采购人或者采购代理机构应当在采购文件中作出规定，对小型微型企业产品的价格给予百分之六至百分之十的扣除，用扣除后的价格参与评审，具体扣除比例由采购人或者采购代理机构确定。
参加政府采购活动的中小企业，应当按照国家规定提供表明其为中型、小型或者微型企业的声明函，并由采购人或者采购代理机构在政府采购监督管理部门指定的媒体上进行公开。
政府采购监督检查和投诉处理中涉及对中小企业的认定，由企业所在地的县级以上人民政府负责中小企业促进工作综合管理的部门负责。
比例下限 · 「不低于百分之六十」
-/
def check_319a5831a2b3_44 := fractionMin 60 100
theorem rule_319a5831a2b3_44 (total part : Nat) :
    check_319a5831a2b3_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_319a5831a2b3_44 100 59, check_319a5831a2b3_44 100 60, check_319a5831a2b3_44 100 61, check_319a5831a2b3_44 0 0, check_319a5831a2b3_44 100 101) =
    (false, true, true, false, false) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第十一条　 高等院校、科学技术研究开发机构组织实施科技成果转化时，应当保障成果研发团队或者完成人的知情权，成果研发团队或者完成人应当配合实施科技成果转化。
高等院校、科学技术研究开发机构拟转让或者放弃持有的科技成果的，应当提前一个月书面通知成果研发团队或者完成人，成果研发团队或者完成人在同等条件下享有优先受让权。
提前量 · 「提前一个月」
-/
def check_2f3252d08cc9_11 := leadDifference 1
theorem rule_2f3252d08cc9_11 (actual : Nat) : check_2f3252d08cc9_11 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_2f3252d08cc9_11 0, check_2f3252d08cc9_11 1, check_2f3252d08cc9_11 2) = (-1, 0, 1) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第十四条　 利用本省财政性资金设立的高等院校、科学技术研究开发机构应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果价格。
通过协议定价的，科技成果持有单位应当在本单位公示科技成果名称和拟交易价格，公示时间不少于十五日。单位应当明确并公开异议处理程序和办法。通过在技术交易市场挂牌交易、拍卖方式进行科技成果转化的，可以采取公开询价的方式确定挂牌交易、拍卖前的基准价格。
数量下限 · 「不少于十五日」
-/
def check_2f3252d08cc9_14 := floorMet 15
theorem rule_2f3252d08cc9_14 (actual : Nat) : check_2f3252d08cc9_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_2f3252d08cc9_14 14, check_2f3252d08cc9_14 15, check_2f3252d08cc9_14 16) = (false, true, true) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第四十一条　 利用本省财政性资金设立的高等院校、科学技术研究开发机构未规定、也未与科技人员约定实施科技成果转化的奖励和报酬的方式和数额的，按照下列标准对完成、转化科技成果做出重要贡献的人员给予奖励和报酬:
(一)将科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之六十的比例;
(二)将科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之六十的比例;
(三)将科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例。
在研究开发和科技成果转化中做出主要贡献的人员，获得奖励和报酬的份额不低于本条第一款第一项、第二项规定总额的百分之五十。
本条第一款所称净收入是指科技成果技术合同成交额扣除完成交易发生的直接成本，包括评估费用、谈判费用、专利申请和维持等费用及税金等。
比例下限 · 「不低于百分之五」
-/
def check_2f3252d08cc9_41 := fractionMin 5 100
theorem rule_2f3252d08cc9_41 (total part : Nat) :
    check_2f3252d08cc9_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_2f3252d08cc9_41 100 4, check_2f3252d08cc9_41 100 5, check_2f3252d08cc9_41 100 6, check_2f3252d08cc9_41 0 0, check_2f3252d08cc9_41 100 101) =
    (false, true, true, false, false) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第四十六条　 
企业、高等院校和科学技术研究开发机构在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上三倍以下的罚款;没有违法所得的，处以十万元以下的罚款;构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2f3252d08cc9_46 := scaledBand 1 3
theorem rule_2f3252d08cc9_46 (base paid : Nat) :
    check_2f3252d08cc9_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2f3252d08cc9_46 101 100, check_2f3252d08cc9_46 101 101, check_2f3252d08cc9_46 101 303, check_2f3252d08cc9_46 101 304, check_2f3252d08cc9_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第四十八条　 
科技中介服务机构及其从业人员故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由政府有关部门依照管理职责责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款;没有违法所得的，处以十万元以下的罚款;情节严重的，由市场监督管理部门依法吊销营业执照;构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2f3252d08cc9_48 := scaledBand 1 3
theorem rule_2f3252d08cc9_48 (base paid : Nat) :
    check_2f3252d08cc9_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2f3252d08cc9_48 101 100, check_2f3252d08cc9_48 101 101, check_2f3252d08cc9_48 101 303, check_2f3252d08cc9_48 101 304, check_2f3252d08cc9_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第十八条　学校应当实施国家学生体质健康标准，并按照教育主管部门有关规定配备专职体育教师，按照国家课程方案和课程标准开设体育课程，培养学生掌握至少一项体育运动技能或者健身方法，并创造条件为病残学生组织适合其特点的体育活动；幼儿园应当开展适合幼儿的体育游戏活动。禁止占用或者变相占用体育课程时间。
学校应当健全和落实学生课外体育锻炼制度，开展多种形式的课间和课外体育活动，保证学生在校期间每天参加至少一小时的体育活动，每学年至少举办一次全校性运动会或者体育节。有条件的，可以组织学生参加远足、野营和体育夏（冬）令营等体育活动，发展特色体育项目。
县级以上人民政府教育主管部门应当组织实施初中毕业升学体育考试，将成绩纳入中考总分。
数量下限 · 「至少一小时」
-/
def check_38b348623363_18 := floorMet 1
theorem rule_38b348623363_18 (actual : Nat) : check_38b348623363_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_38b348623363_18 0, check_38b348623363_18 1, check_38b348623363_18 2) = (false, true, true) := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第三十条　公共体育设施应当向公众开放，全年不少于三百三十天且每周不少于五十六小时，因季节性因素关闭的除外；开放时间应当与当地公众的工作时间、学习时间适当错开，公休日、法定节假日、学校寒暑假期间应当延长开放时间；因维修、保养等原因需要暂时停止开放的，应当提前七日向社会公告。
公共体育设施管理单位应当向公众公示其服务内容和开放时间，并建立健全服务规范，拓展服务项目。
公共体育设施主体部分不得用于非体育活动，但因举办公益性活动或者大型文化活动等特殊情况临时出租的除外。公共体育场地的附属设施出租用于商业用途的，不得影响场地主体部分的功能、用途。
数量下限 · 「不少于三百三十天」
-/
def check_38b348623363_30 := floorMet 330
theorem rule_38b348623363_30 (actual : Nat) : check_38b348623363_30 actual = true ↔ 330 - actual = 0 :=
  floor_gap 330 actual
example : (check_38b348623363_30 329, check_38b348623363_30 330, check_38b348623363_30 331) = (false, true, true) := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第五十条　擅自改变公共体育设施用途的，由县级以上人民政府体育主管部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得五千元以下的，可以处一万元以下的罚款；对负有责任的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_38b348623363_50 := scaledBand 2 5
theorem rule_38b348623363_50 (base paid : Nat) :
    check_38b348623363_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_38b348623363_50 101 201, check_38b348623363_50 101 202, check_38b348623363_50 101 505, check_38b348623363_50 101 506, check_38b348623363_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文
第二十一条　公共图书馆、文化馆（站）、美术馆、非物质文化遗产馆、乡镇（街道）和村（社区）综合性文化服务中心等公共文化设施应当免费开放，其基本服务项目应当免费提供。公共文化设施管理单位不得因免费开放而降低服务水平，并应当根据公众文化需求逐步增加服务项目。
公共文化设施开放收取费用的，应当每月向中小学生免费开放不少于四日，常年向未成年人、老年人、残疾人、军人等群体优惠开放。国家和省对公共文化设施优惠开放有规定的，从其规定。
公共文化设施开放或者提供非基本服务项目等收取费用的，由县级以上人民政府文化、价格等主管部门按照各自职责批准；收取的费用，应当用于公共文化设施的维护、管理和事业发展，不得挪作他用。公共文化设施的设施设备场地不得用于与其服务无关的商业经营活动。
数量下限 · 「不少于四日」
-/
def check_984b277318d8_21 := floorMet 4
theorem rule_984b277318d8_21 (actual : Nat) : check_984b277318d8_21 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_984b277318d8_21 3, check_984b277318d8_21 4, check_984b277318d8_21 5) = (false, true, true) := by decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文
第二十二条　公共文化设施应当根据其功能特点以及服务对象的需求合理确定开放时间，开放时长不得低于国家和省的要求。鼓励提供夜间服务、延时服务、错时服务。
公共文化设施在公休日、国家法定节假日应当开放，在学校寒暑假期间适当延长开放时间。因维修、保养等原因需要暂时停止开放的，除突发原因外，公共文化设施管理单位应当提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_984b277318d8_22 := leadDifference 7
theorem rule_984b277318d8_22 (actual : Nat) : check_984b277318d8_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_984b277318d8_22 6, check_984b277318d8_22 7, check_984b277318d8_22 8) = (-1, 0, 1) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第十二条　公路建设项目验收分为交工验收和竣工验收两个阶段。
公路建设项目完工后，项目法人应当按照国家和省有关规定组织交工验收；交工验收合格的，报省人民政府交通主管部门或者其授权的交通主管部门备案，交通主管部门在十五天内未提出异议的，项目法人可以试运营，试运营期不得超过三年；试运营期计入收费期限。
试运营期满前，项目法人应当按照规定办理竣工决算申报审批工作，并及时办理环保等单项验收。单项验收合格后，项目法人应当按照管理权限及有关规定申请竣工验收，竣工验收合格的，方可正式运营。
公路建设项目竣（交）工验收必须符合国家规定的公路工程竣（交）工验收标准。
数量上限 · 「不得超过三年」
-/
def check_98c9515980b5_12 := ceilingMet 3
theorem rule_98c9515980b5_12 (actual : Nat) : check_98c9515980b5_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_98c9515980b5_12 2, check_98c9515980b5_12 3, check_98c9515980b5_12 4) = (true, true, false) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第二十条　在国道、省道上增设的平面交叉道口与公路搭接的路段，应当铺设长度不少于五十米的次高级以上路面。
数量下限 · 「不少于五十米」
-/
def check_98c9515980b5_20 := floorMet 50
theorem rule_98c9515980b5_20 (actual : Nat) : check_98c9515980b5_20 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_98c9515980b5_20 49, check_98c9515980b5_20 50, check_98c9515980b5_20 51) = (false, true, true) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第二十二条　公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：国道不少于二十米；省道不少于十五米；县道不少于十米；乡道不少于五米。属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于三十米。公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围根据安全视距等要求确定。
建筑控制区的具体范围经县级以上人民政府确定并予公告后，由公路管理机构设置标桩、界桩。禁止在公路建筑控制区内修建建筑物和地面构筑物，但公路防护、养护需要的除外。
数量下限 · 「不少于二十米」
-/
def check_98c9515980b5_22 := floorMet 20
theorem rule_98c9515980b5_22 (actual : Nat) : check_98c9515980b5_22 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_98c9515980b5_22 19, check_98c9515980b5_22 20, check_98c9515980b5_22 21) = (false, true, true) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第四十九条　违反本条例第十八条规定，车辆在公路上擅自超限行驶的，由县级以上人民政府交通主管部门责令改正，可以处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_98c9515980b5_49 := ceilingMet 3000000
theorem rule_98c9515980b5_49 (actual : Nat) : check_98c9515980b5_49 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_98c9515980b5_49 2999999, check_98c9515980b5_49 3000000, check_98c9515980b5_49 3000001) = (true, true, false) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第五十条　违反本条例第二十二条第二款规定，在公路建筑控制区内修建建筑物或者地面构筑物的，由县级以上人民政府交通主管部门责令限期拆除，并可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_98c9515980b5_50 := ceilingMet 5000000
theorem rule_98c9515980b5_50 (actual : Nat) : check_98c9515980b5_50 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_98c9515980b5_50 4999999, check_98c9515980b5_50 5000000, check_98c9515980b5_50 5000001) = (true, true, false) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第五十二条　违反本条例第二十八条第一款规定的，由县级以上人民政府交通主管部门责令停止违法行为，影响公路畅通或者危及行车安全的，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_98c9515980b5_52 := ceilingMet 500000
theorem rule_98c9515980b5_52 (actual : Nat) : check_98c9515980b5_52 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_98c9515980b5_52 499999, check_98c9515980b5_52 500000, check_98c9515980b5_52 500001) = (true, true, false) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文
第八十四条　养老服务组织或者个人骗取补贴、补助、奖励的，由县级以上人民政府民政部门责令退回，并处骗取补贴、补助、奖励数额一倍以上三倍以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_5097f06455cc_84 := scaledBand 1 3
theorem rule_5097f06455cc_84 (base paid : Nat) :
    check_5097f06455cc_84 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5097f06455cc_84 101 100, check_5097f06455cc_84 101 101, check_5097f06455cc_84 101 303, check_5097f06455cc_84 101 304, check_5097f06455cc_84 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第二十六条　供水单位应当保持不间断供水，无正当理由不得随意停水或者降压供水。
因农村供水工程检修不能正常供水的，供水单位应当提前二十四小时告知用水户，并尽快恢复正常供水；因突发事件不能正常供水的，供水单位应当及时告知用水户。
连续四十八小时以上不能正常供水的，供水单位应当向乡镇人民政府和县级人民政府水行政主管部门报告，并采取应急供水措施。
提前量 · 「提前二十四小时」
-/
def check_941dbcbe1aaf_26 := leadDifference 24
theorem rule_941dbcbe1aaf_26 (actual : Nat) : check_941dbcbe1aaf_26 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_941dbcbe1aaf_26 23, check_941dbcbe1aaf_26 24, check_941dbcbe1aaf_26 25) = (-1, 0, 1) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第十五条　农村公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米的土地为农村公路用地。
农村公路建筑控制区的范围，从农村公路用地外缘起向外的距离标准为：
（一）县道不少于十米；
（二）乡道不少于五米；
（三）村道不少于三米。
村道的公路用地和建筑控制区因客观原因不能符合前两款规定标准的，由乡镇人民政府提出方案报县级人民政府确定。
县道、乡道的建筑控制区范围，由县级人民政府确定并予以公告。村道的建筑控制区范围，由乡镇人民政府确定并予以公告。
数量下限 · 「不少于一米」
-/
def check_03304b9e1c24_15 := floorMet 1
theorem rule_03304b9e1c24_15 (actual : Nat) : check_03304b9e1c24_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_03304b9e1c24_15 0, check_03304b9e1c24_15 1, check_03304b9e1c24_15 2) = (false, true, true) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第十六条　规划和新建村镇、开发区、学校、厂矿、货物集散地、大型商业网点和农贸市场等，与村道建筑控制区边界外缘的距离应当不少于十米，并避免在公路两侧对应进行。
数量下限 · 「不少于十米」
-/
def check_03304b9e1c24_16 := floorMet 10
theorem rule_03304b9e1c24_16 (actual : Nat) : check_03304b9e1c24_16 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_03304b9e1c24_16 9, check_03304b9e1c24_16 10, check_03304b9e1c24_16 11) = (false, true, true) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第五十三条　违反本条例第三十七条规定，擅自占用、挖掘、损坏村道，或者在村道建筑控制区内新建、扩建建筑物、构筑物的，由县级人民政府交通运输主管部门责令停止违法行为，恢复原状，可以处五千元以下的罚款。造成村道及其附属设施损坏的，依法承担赔偿责任。
罚款上限 · 「五千元以下的罚款」
-/
def check_03304b9e1c24_53 := ceilingMet 500000
theorem rule_03304b9e1c24_53 (actual : Nat) : check_03304b9e1c24_53 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_03304b9e1c24_53 499999, check_03304b9e1c24_53 500000, check_03304b9e1c24_53 500001) = (true, true, false) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第五十四条　违反本条例第三十八条规定，违法超限运输车辆和超过村道限载、限高、限宽、限长标准的车辆在村道上行驶的，由县级人民政府交通运输主管部门责令停止违法行为，可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_03304b9e1c24_54 := ceilingMet 3000000
theorem rule_03304b9e1c24_54 (actual : Nat) : check_03304b9e1c24_54 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_03304b9e1c24_54 2999999, check_03304b9e1c24_54 3000000, check_03304b9e1c24_54 3000001) = (true, true, false) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第五十五条　违反本条例第四十一条规定，故意损毁、擅自移动或者拆除超限技术监控设施设备的，由县级人民政府交通运输主管部门责令赔偿损失，可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_03304b9e1c24_55 := ceilingMet 3000000
theorem rule_03304b9e1c24_55 (actual : Nat) : check_03304b9e1c24_55 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_03304b9e1c24_55 2999999, check_03304b9e1c24_55 3000000, check_03304b9e1c24_55 3000001) = (true, true, false) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第十二条　农村集体经济组织应当制定章程，依照章程管理农村集体资产。章程应当载明下列事项：
1.  名称和场所；\
（二）宗旨；\
（三）组织的资产；\
（四）成员权利、义务；
（五）成员代表的比例、人数和产生办法；\
（六）理事机构、监事机构任期时间、人数配置及人员产生与罢免程序；\
（七）收益分配制度；\
（八）财务管理制度；
（九）审计制度；
（十）公开制度；
（十一）需要进行可行性研究、资产价值评估的具体数额标准；
（十二）章程修改程序；
（十三）成员大会和成员代表会议召开、表决程序办法；
（十四）其他涉及成员利益的重大事项。
确定前款第五项事项时，成员代表的比例一般不得低于本集体经济组织成员总人数的百分之三，人数一般不得少于十五人。
确定前款第十三项事项时，成员大会应当有本组织具有选举权的成员的半数以上参加，或者有本组织三分之二以上的户的代表参加，所作决议决定应当经到会人员的半数以上通过。成员代表会议应当有本组织三分之二以上的成员代表参加，所作决议决定应当经到会代表三分之二以上通过。
数量下限 · 「不得少于十五人」
-/
def check_4726bd58a5b3_12 := floorMet 15
theorem rule_4726bd58a5b3_12 (actual : Nat) : check_4726bd58a5b3_12 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_4726bd58a5b3_12 14, check_4726bd58a5b3_12 15, check_4726bd58a5b3_12 16) = (false, true, true) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第二十四条　本省流通的动物产品，已经检疫合格且满足可追溯条件的，不再实施检疫。调出本省的动物产品的检疫，按照国家有关规定执行。
畜禽定点屠宰或者集中屠宰企业应当建立并遵守动物产品出厂（场）记录制度，如实记录动物来源和动物产品的种类、数量、生产日期、肉品品质检验合格证号、动物产品检疫合格证号、销售日期以及购货者名称、地址、联系方式等内容，相关记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_6697d04bee62_24 := floorMet 2
theorem rule_6697d04bee62_24 (actual : Nat) : check_6697d04bee62_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6697d04bee62_24 1, check_6697d04bee62_24 2, check_6697d04bee62_24 3) = (false, true, true) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十六条　违反本条例第二十七条规定，运输途中销售、调换或者无正当理由转运生猪的，由县级以上人民政府农业农村主管部门对货主处生猪货值金额百分之五十以下的罚款；对货主以外的承运人处运输费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_6697d04bee62_36 := scaledBand 1 3
theorem rule_6697d04bee62_36 (base paid : Nat) :
    check_6697d04bee62_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6697d04bee62_36 101 100, check_6697d04bee62_36 101 101, check_6697d04bee62_36 101 303, check_6697d04bee62_36 101 304, check_6697d04bee62_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第十一条　人力资源社会保障行政部门或者劳动保障监察机构中实施劳动保障监察的人员（以下简称劳动保障监察员）进行调查、检查，不得少于两人，并应当佩戴统一的劳动保障监察标志，出示劳动保障监察证件。
劳动保障监察员在实施劳动保障监察时，应当遵守有关回避的规定。
数量下限 · 「不得少于两人」
-/
def check_65bb8addd3c0_11 := floorMet 2
theorem rule_65bb8addd3c0_11 (actual : Nat) : check_65bb8addd3c0_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_65bb8addd3c0_11 1, check_65bb8addd3c0_11 2, check_65bb8addd3c0_11 3) = (false, true, true) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第十九条　产品进货台账、生产记录、检验记录、留样记录和销售记录等应当真实、准确、及时、完整，记录保存期限不得少于产品的保质期满后半年；产品保质期少于两年的，记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_da649505dfcc_19 := floorMet 3
theorem rule_da649505dfcc_19 (actual : Nat) : check_da649505dfcc_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_da649505dfcc_19 2, check_da649505dfcc_19 3, check_da649505dfcc_19 4) = (false, true, true) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十七条　违反本条例第二十八条第一款规定，销售生产企业超出许可范围生产的化妆品，销售未备案的非特殊用途化妆品，销售伪造、变造或者冒用证照、标签、说明书、检验报告、检疫证明、批准证明文件的化妆品，销售化妆品经营者擅自分装、配制的化妆品，或者销售无法证明合法来源的化妆品的，由县级以上人民政府化妆品监督管理部门没收违法所得、违法经营的化妆品，并处违法经营的化妆品货值金额三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_da649505dfcc_57 := scaledBand 3 5
theorem rule_da649505dfcc_57 (base paid : Nat) :
    check_da649505dfcc_57 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_da649505dfcc_57 101 302, check_da649505dfcc_57 101 303, check_da649505dfcc_57 101 505, check_da649505dfcc_57 101 506, check_da649505dfcc_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十九条　违反本条例第三十一条规定，化妆品电子商务经营者未在其网站显著位置公开其销售化妆品的注册备案信息，或者上述信息的链接标识的，由县级以上人民政府市场监督管理部门责令限期改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_da649505dfcc_59 := ceilingMet 1000000
theorem rule_da649505dfcc_59 (actual : Nat) : check_da649505dfcc_59 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_da649505dfcc_59 999999, check_da649505dfcc_59 1000000, check_da649505dfcc_59 1000001) = (true, true, false) := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文
第二十三条　医疗废物暂时贮存的时间不得超过两日。医疗废物转交出去后，医疗卫生机构应当及时对暂时贮存设施、设备进行清洁和消毒。
禁止用医疗废物暂时贮存设施、设备存放其他废物、生活垃圾。
数量上限 · 「不得超过两日」
-/
def check_2ea226a6781a_23 := ceilingMet 2
theorem rule_2ea226a6781a_23 (actual : Nat) : check_2ea226a6781a_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2ea226a6781a_23 1, check_2ea226a6781a_23 2, check_2ea226a6781a_23 3) = (true, true, false) := by decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文
第十七条　华侨在农村的房屋被拆除或者坍塌，由华侨本人申请，经当地村民会议或者村民代表大会过半数同意，乡、镇人民政府审核，报县级以上人民政府批准，原宅基地未安排他人使用的，可以恢复使用原宅基地；原宅基地已安排他人使用，且村内有空闲宅基地的，可以按照不超过本省规定的宅基地用地标准，将村内空闲宅基地调整安排给华侨使用。
华侨按照前款规定使用的宅基地、在农村建设住宅占用的宅基地，以及通过继承房产使用的宅基地，符合有关法律、法规和政策规定的，可以依法向有关部门申请办理相关登记手续。
过半数 · 「过半数」
-/
def check_09e86461a432_17 := moreThanHalf
theorem rule_09e86461a432_17 (total yes : Nat) :
    check_09e86461a432_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_09e86461a432_17 6 3, check_09e86461a432_17 6 4, check_09e86461a432_17 5 3, check_09e86461a432_17 5 6, check_09e86461a432_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文
第十四条　危险货物道路运输企业应当按照下列规定配备专职安全生产管理人员：
（一）除挂车外的危险货物运输车辆不足三十辆的，配备至少一人；
（二）除挂车外的危险货物运输车辆三十辆以上的，按照每三十辆不少于一人的标准进行配备。
数量下限 · 「至少一人」
-/
def check_65a54c1eeb4b_14 := floorMet 1
theorem rule_65a54c1eeb4b_14 (actual : Nat) : check_65a54c1eeb4b_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_65a54c1eeb4b_14 0, check_65a54c1eeb4b_14 1, check_65a54c1eeb4b_14 2) = (false, true, true) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第十七条　组织编制机关在编制保护规划过程中，应当广泛征求有关部门、专家和公众的意见；必要时可以举行听证。报送保护规划审批文件时应当附具意见采纳情况和理由；经听证的，还应当附具听证笔录。
保护规划报送审批前，组织编制机关应当予以公示，公示时间不少于三十日。
省历史文化名城以及历史文化名镇、历史文化名村、历史文化街区保护规划报批前，应当按照国家有关规定报送审查。
数量下限 · 「不少于三十日」
-/
def check_4d2c208bd80d_17 := floorMet 30
theorem rule_4d2c208bd80d_17 (actual : Nat) : check_4d2c208bd80d_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4d2c208bd80d_17 29, check_4d2c208bd80d_17 30, check_4d2c208bd80d_17 31) = (false, true, true) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第二十条　执法部门查获无合法来源证明进口货物、物品等涉案财物，当事人不明的，应当进行调查，并在本部门门户网站、本级人民政府门户网站、本地主要新闻媒体发布协助调查公告。公告时间不得少于七个工作日。
协助调查公告期满，无法查清当事人的，有关执法部门应当按照前款规定的途径发布认领公告，公告时间不得少于三十日。公告期满无人认领的，予以收缴。
当事人持证明材料认领货物、物品等涉案财物的，有关执法部门应当予以核查。相关证明材料确属合法有效的，应当及时退还相关货物、物品等涉案财物；已经先行处理的，应当及时退还价款。
数量下限 · 「不得少于七个工作日」
-/
def check_88046a98248f_20 := floorMet 7
theorem rule_88046a98248f_20 (actual : Nat) : check_88046a98248f_20 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_88046a98248f_20 6, check_88046a98248f_20 7, check_88046a98248f_20 8) = (false, true, true) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第二十九条　违反本条例第十二条规定，明知他人经营无合法来源证明进口货物、物品，仍为其提供便利的，由市场监督管理、烟草专卖等有关主管部门责令停止违法行为，没收专门用于违法活动的运输工具、设备；有违法所得的，没收违法所得；没有违法所得或者违法所得不足一万元的，可以并处三万元以下罚款；违法所得超过一万元的，可以并处违法所得三倍以上五倍以下罚款。
违反本条例第十四条第二款规定提供运输、寄递、储存等服务，尚未构成走私或者其他违反海关监管规定行为的，依照前款规定处罚。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_88046a98248f_29 := scaledBand 3 5
theorem rule_88046a98248f_29 (base paid : Nat) :
    check_88046a98248f_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_88046a98248f_29 101 302, check_88046a98248f_29 101 303, check_88046a98248f_29 101 505, check_88046a98248f_29 101 506, check_88046a98248f_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第四十一条　鉴定意见书出具后，发现有下列情形之一，司法鉴定机构应当进行补正：
（一）图像、谱图、表格不清晰的；
（二）签名、盖章或者编号不符合制作要求的；
（三）文字表达有瑕疵或者错别字，但是不影响鉴定意见的。
补正应当在原鉴定意见书上进行，由至少一名原司法鉴定人在补正处签名。必要时，可以出具补正书。
原司法鉴定人被注销登记或者变更执业机构、无法取得联系的，由司法鉴定机构书面说明情况，并另行指定符合条件的其他司法鉴定人进行补正。
对鉴定意见书进行补正，不得改变鉴定意见的原意。
数量下限 · 「至少一名」
-/
def check_30a0141263f9_41 := floorMet 1
theorem rule_30a0141263f9_41 (actual : Nat) : check_30a0141263f9_41 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_30a0141263f9_41 0, check_30a0141263f9_41 1, check_30a0141263f9_41 2) = (false, true, true) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第十一条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出。联名提出的，应当主要基于代表共同调查研究，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使参加联名的代表了解建议、批评和意见的内容。参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。代表团提出建议、批评和意见，应当经代表团全体代表的过半数同意通过。
过半数 · 「过半数」
-/
def check_80a74871a5b7_11 := moreThanHalf
theorem rule_80a74871a5b7_11 (total yes : Nat) :
    check_80a74871a5b7_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_80a74871a5b7_11 6 3, check_80a74871a5b7_11 6 4, check_80a74871a5b7_11 5 3, check_80a74871a5b7_11 5 6, check_80a74871a5b7_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文
第二十条　人民代表大会常务委员会会议表决人事任免案采用无记名表决的方式，表决撤职案采用无记名投票的方式。人民代表大会常务委员会组成人员对拟任免和撤职人员可以赞成，可以反对，也可以弃权。拟任免或者撤职的人员，必须获得人民代表大会常务委员会全体组成人员过半数赞成，始得通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_a81b6e60a31f_20 := moreThanHalf
theorem rule_a81b6e60a31f_20 (total yes : Nat) :
    check_a81b6e60a31f_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a81b6e60a31f_20 6 3, check_a81b6e60a31f_20 6 4, check_a81b6e60a31f_20 5 3, check_a81b6e60a31f_20 5 6, check_a81b6e60a31f_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第三条　年满十八周岁的中华人民共和国公民，都有选举权和被选举权。依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_de57a38d7235_3 := floorMet 18
theorem rule_de57a38d7235_3 (actual : Nat) : check_de57a38d7235_3 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_de57a38d7235_3 17, check_de57a38d7235_3 18, check_de57a38d7235_3 19) = (false, true, true) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第二十一条　选民登记按选区进行。每一选民只能在一个选区办理选民登记。\
计算公民年满十八周岁的截止时间，以当地的选举日为准。
年满周岁 · 「年满十八周岁」
-/
def check_de57a38d7235_21 := floorMet 18
theorem rule_de57a38d7235_21 (actual : Nat) : check_de57a38d7235_21 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_de57a38d7235_21 17, check_de57a38d7235_21 18, check_de57a38d7235_21 19) = (false, true, true) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第三十八条　各级人民代表大会会议进行选举时，必须有三分之二以上的代表出席始得举行。没有出席选举大会的代表不得委托投票。
比例下限 · 「三分之二以上」
-/
def check_de57a38d7235_38 := fractionMin 2 3
theorem rule_de57a38d7235_38 (total part : Nat) :
    check_de57a38d7235_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_de57a38d7235_38 3 1, check_de57a38d7235_38 3 2, check_de57a38d7235_38 3 3, check_de57a38d7235_38 0 0, check_de57a38d7235_38 3 4) =
    (false, true, true, false, false) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第四十二条　县级以上各级人民代表大会换届选举本级国家机关领导成员或者换届选举上一级人民代表大会代表时，主席团将候选人名单提交代表酝酿至提名候选人截止的时间，不得少于四十八小时；乡、民族乡、镇人民代表大会换届选举本级国家机关领导成员时，主席团将候选人名单提交代表酝酿至提名候选人截止的时间，不得少于二十四小时。
数量下限 · 「不得少于四十八小时」
-/
def check_de57a38d7235_42 := floorMet 48
theorem rule_de57a38d7235_42 (actual : Nat) : check_de57a38d7235_42 actual = true ↔ 48 - actual = 0 :=
  floor_gap 48 actual
example : (check_de57a38d7235_42 47, check_de57a38d7235_42 48, check_de57a38d7235_42 49) = (false, true, true) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第十一条　预售人将已预售的商品房项目转让给其他房地产开发企业开发建设时，应当经拥有已预售商品房建筑面积的三分之二以上的预购人同意。
转让预售的商品房项目的，受让方应当为依法成立并符合资质等级要求的房地产开发经营企业。
比例下限 · 「三分之二以上」
-/
def check_104061040fa4_11 := fractionMin 2 3
theorem rule_104061040fa4_11 (total part : Nat) :
    check_104061040fa4_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_104061040fa4_11 3 1, check_104061040fa4_11 3 2, check_104061040fa4_11 3 3, check_104061040fa4_11 0 0, check_104061040fa4_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第二十一条　预售人发布预售商品房广告时，应当提前五日将拟发布的广告式样报核发商品房预售许可证的主管部门和工商行政管理部门备案，主管部门和工商行政管理部门发现该广告内容与项目不符时，应当责令其停止发布。
提前量 · 「提前五日」
-/
def check_104061040fa4_21 := leadDifference 5
theorem rule_104061040fa4_21 (actual : Nat) : check_104061040fa4_21 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_104061040fa4_21 4, check_104061040fa4_21 5, check_104061040fa4_21 6) = (-1, 0, 1) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第四十五条　危险废物产生单位必须按照国家规定处置危险废物，不得擅自倾倒、堆放。确需临时贮存的，必须采取符合国家环境保护标准的防护措施，且贮存期限不得超过一年，并向所在地县级以上人民政府生态环境主管部门报告临时贮存的时间、地点以及采取的防护措施；超期贮存危险废物的，由其所在地县级以上人民政府生态环境主管部门责令限期处置。
危险废物产生单位不处置危险废物的，由所在地县级以上人民政府生态环境主管部门责令限期改正；逾期不处置或者处置不符合国家规定的，由所在地县级以上人民政府生态环境主管部门指定单位代为处置。代为处置费用由危险废物产生单位承担。
数量上限 · 「不得超过一年」
-/
def check_1a1749b365d1_45 := ceilingMet 1
theorem rule_1a1749b365d1_45 (actual : Nat) : check_1a1749b365d1_45 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_1a1749b365d1_45 0, check_1a1749b365d1_45 1, check_1a1749b365d1_45 2) = (true, true, false) := by decide

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文
第十六条　人民政府受理土地权属纠纷案应在受理之日起六个月内作出行政裁决。特殊情况需要延长的，应向上一级人民政府报告，并书面告知当事人延期理由。延长期限一般不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_b7e614c390f1_16 := ceilingMet 6
theorem rule_b7e614c390f1_16 (actual : Nat) : check_b7e614c390f1_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_b7e614c390f1_16 5, check_b7e614c390f1_16 6, check_b7e614c390f1_16 7) = (true, true, false) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第二十七条　征收土地应当依法预公告，采用书面张贴、网站公开、信息推送或者上户送达等多种有利于社会公众知晓的方式，在拟征收土地所在的乡镇和村、村民小组范围内发布，预公告时间不少于十个工作日，并采取拍照、录像、公证等方式留存记录。
数量下限 · 「不少于十个工作日」
-/
def check_1495b88b4382_27 := floorMet 10
theorem rule_1495b88b4382_27 (actual : Nat) : check_1495b88b4382_27 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1495b88b4382_27 9, check_1495b88b4382_27 10, check_1495b88b4382_27 11) = (false, true, true) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第二十八条　土地现状调查由县级以上人民政府组织有关部门或者乡镇人民政府开展。调查结果应当由拟征收土地的所有权人、使用权人予以确认。
个别土地所有权人、使用权人因客观原因无法确认或者拒不确认的，有关部门或者乡镇人民政府应当在调查结果中注明原因，对调查结果采取见证、公证等方式留存记录，并在拟征收土地所在的乡镇和村、村民小组范围内公示，时间不少于十个工作日。公示期间有异议的，应当及时核查处理。
数量下限 · 「不少于十个工作日」
-/
def check_1495b88b4382_28 := floorMet 10
theorem rule_1495b88b4382_28 (actual : Nat) : check_1495b88b4382_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1495b88b4382_28 9, check_1495b88b4382_28 10, check_1495b88b4382_28 11) = (false, true, true) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第三十条　依法拟定的征地补偿安置方案，应当在拟征收土地所在的乡镇和村、村民小组范围内进行公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。公告时间不少于三十日，并采取拍照、录像、公证等方式留存记录。公告应当载明办理补偿登记的方式和期限、不办理补偿登记的后果以及异议反馈渠道等内容。
征地补偿安置公告期满，过半数被征地的农村集体经济组织成员对征地补偿安置方案有异议或者县级以上人民政府认为确有必要的，应当组织召开听证会。方案需要修改的，修改后重新公告，公告时间不少于十个工作日，并重新载明办理补偿登记期限；方案无需修改的，应当公布不修改的理由。
数量下限 · 「不少于三十日」
-/
def check_1495b88b4382_30 := floorMet 30
theorem rule_1495b88b4382_30 (actual : Nat) : check_1495b88b4382_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1495b88b4382_30 29, check_1495b88b4382_30 30, check_1495b88b4382_30 31) = (false, true, true) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第三十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a9ef6a47ad76_37 := moreThanHalf
theorem rule_a9ef6a47ad76_37 (total yes : Nat) :
    check_a9ef6a47ad76_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a9ef6a47ad76_37 6 3, check_a9ef6a47ad76_37 6 4, check_a9ef6a47ad76_37 5 3, check_a9ef6a47ad76_37 5 6, check_a9ef6a47ad76_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第五十七条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会工作机构应当将法规草案发送相关领域的省人民代表大会代表、设区的市的人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
数量下限 · 「不少于三十日」
-/
def check_a9ef6a47ad76_57 := floorMet 30
theorem rule_a9ef6a47ad76_57 (actual : Nat) : check_a9ef6a47ad76_57 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a9ef6a47ad76_57 29, check_a9ef6a47ad76_57 30, check_a9ef6a47ad76_57 31) = (false, true, true) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第六十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a9ef6a47ad76_63 := moreThanHalf
theorem rule_a9ef6a47ad76_63 (total yes : Nat) :
    check_a9ef6a47ad76_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a9ef6a47ad76_63 6 3, check_a9ef6a47ad76_63 6 4, check_a9ef6a47ad76_63 5 3, check_a9ef6a47ad76_63 5 6, check_a9ef6a47ad76_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第八十七条　对报请批准的地方性法规、自治条例和单行条例，经常务委员会会议审议，分别由法制委员会、华侨民族宗教委员会提出批准的决定草案，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a9ef6a47ad76_87 := moreThanHalf
theorem rule_a9ef6a47ad76_87 (total yes : Nat) :
    check_a9ef6a47ad76_87 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a9ef6a47ad76_87 6 3, check_a9ef6a47ad76_87 6 4, check_a9ef6a47ad76_87 5 3, check_a9ef6a47ad76_87 5 6, check_a9ef6a47ad76_87 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第九十四条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_a9ef6a47ad76_94 := moreThanHalf
theorem rule_a9ef6a47ad76_94 (total yes : Nat) :
    check_a9ef6a47ad76_94 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a9ef6a47ad76_94 6 3, check_a9ef6a47ad76_94 6 4, check_a9ef6a47ad76_94 5 3, check_a9ef6a47ad76_94 5 6, check_a9ef6a47ad76_94 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第三十三条　编制生活垃圾处理专项规划应当向社会公示专项规划草案，公示时间不得少于三十日，并采取论证会、听证会等方式征求专家和公众的意见。
专项规划应当在同级人民政府网站和当地主要新闻媒体公布。专项规划确需修改的，按照原审批程序办理。
数量下限 · 「不得少于三十日」
-/
def check_f58a6e422c0b_33 := floorMet 30
theorem rule_f58a6e422c0b_33 (actual : Nat) : check_f58a6e422c0b_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f58a6e422c0b_33 29, check_f58a6e422c0b_33 30, check_f58a6e422c0b_33 31) = (false, true, true) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第二十四条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
城乡规划批准前，审批机关可以委托承担规划编制任务以外的具有城乡规划编制资质的机构，对规划草案进行技术审查。
经批准的城乡规划，应当在政府网站、新闻媒体或者专门场所公告，并在政府网站长期公布。村庄规划的主要内容应当由村民委员会保存并在村庄公共场所公布，以供村民查阅咨询。
未经公布的城乡规划，不作为规划管理和城乡建设的依据。
数量下限 · 「不得少于三十日」
-/
def check_af315c3996bd_24 := floorMet 30
theorem rule_af315c3996bd_24 (actual : Nat) : check_af315c3996bd_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_af315c3996bd_24 29, check_af315c3996bd_24 30, check_af315c3996bd_24 31) = (false, true, true) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第二十九条　规划许可或者审批机关作出许可或者审批决定前，应当将许可或者审批内容、申请人和利害关系人享有的权利等事项在政府网站、建设项目现场进行公示，公示时间不得少于十日。
申请人、利害关系人对许可或者审批事项提出异议的，许可或者审批机关应当及时处理，并回复处理结果。必要时可以采取听证会或者论证会等方式听取各方意见。
数量下限 · 「不得少于十日」
-/
def check_af315c3996bd_29 := floorMet 10
theorem rule_af315c3996bd_29 (actual : Nat) : check_af315c3996bd_29 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_af315c3996bd_29 9, check_af315c3996bd_29 10, check_af315c3996bd_29 11) = (false, true, true) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第三十四条　取得建设项目选址意见书二年内尚未获得建设项目批准或者核准的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延长期限不得超过一年。未办理延期手续或者延长期逾期仍未获得建设项目批准、核准，选址意见书自行失效。
建设项目所依据的批准、核准文件被依法撤销、撤回、吊销，或者土地使用权被依法收回的，相应的项目选址意见书失效。
数量上限 · 「不得超过一年」
-/
def check_af315c3996bd_34 := ceilingMet 1
theorem rule_af315c3996bd_34 (actual : Nat) : check_af315c3996bd_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_af315c3996bd_34 0, check_af315c3996bd_34 1, check_af315c3996bd_34 2) = (true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第四十一条　建设单位或者个人申领建设工程规划许可证，应当持使用土地的证明文件、建设工程设计方案和法律、法规规定的其他材料，向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府提出申请。规划条件要求编制修建性详细规划的，应当同时提交经审定的修建性详细规划。属于原有建筑物改建、扩建的，应当同时提供房屋产权证明。
城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府依据经批准的城乡规划、规划条件、相关技术标准和规范对建设工程设计方案进行审查，提出审查意见。符合条件的，核发建设工程规划许可证。
建设工程规划许可证应当载明建设项目位置、建设规模和使用功能等内容，附经审定的建设工程设计方案总平面图。
建设单位或者个人应当在建设项目施工现场或者其他显著地点设置建设工程规划许可公告牌，载明建设工程规划许可的主要内容和图件。公告内容应当真实、有效，不得隐瞒、虚构。
取得建设工程规划许可证一年后尚未开工的，应当向原许可机关办理延期手续，延长期限不得超过六个月。未办理延期手续或者办理延期手续逾期仍未开工的，建设工程规划许可证自行失效。
数量上限 · 「不得超过六个月」
-/
def check_af315c3996bd_41 := ceilingMet 6
theorem rule_af315c3996bd_41 (actual : Nat) : check_af315c3996bd_41 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_af315c3996bd_41 5, check_af315c3996bd_41 6, check_af315c3996bd_41 7) = (true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第四十八条　在城市、镇规划区范围内进行临时建设的，应当向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府申请核发临时建设工程规划许可证。
临时建设工程规划许可证有效期不超过二年。使用期限届满确需延期的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延续期限不超过一年。
临时建设必须按照批准的用途使用，不得改变用途或者转让。
临时建设应当在批准的使用期限届满前自行拆除，恢复土地原状。
数量上限 · 「不超过二年」
-/
def check_af315c3996bd_48 := ceilingMet 2
theorem rule_af315c3996bd_48 (actual : Nat) : check_af315c3996bd_48 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_af315c3996bd_48 1, check_af315c3996bd_48 2, check_af315c3996bd_48 3) = (true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第八十六条　违反本条例规定，未依法取得有关规划许可证的在建或者建成项目，对无法确定建设单位或者个人的，城市、县人民政府城乡规划主管部门应当在报纸等公共媒体和违法建设项目现场予以公告，告知建设单位或者个人依法接受处理，公告期限不少于三十日。
无法确定建设单位或者个人的违法建设项目不及时拆除可能影响安全、交通等的，可以在向公证机关办理证据保全手续后予以强制拆除。
数量下限 · 「不少于三十日」
-/
def check_af315c3996bd_86 := floorMet 30
theorem rule_af315c3996bd_86 (actual : Nat) : check_af315c3996bd_86 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_af315c3996bd_86 29, check_af315c3996bd_86 30, check_af315c3996bd_86 31) = (false, true, true) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第二十六条　因建设或者其他特殊需要临时占用城市绿地的，应当按照下列规定经城市绿化主管部门同意，并依法办理临时用地手续：
（一）同一项目占用面积不足一千五百平方米的，经所在地县级人民政府城市绿化主管部门同意；
（二）同一项目占用面积一千五百平方米以上的，经地级以上市人民政府城市绿化主管部门同意；占用面积七千平方米以上的，地级以上市人民政府城市绿化主管部门同意前应当报告地级以上市人民政府。
临时占用城市绿地的期限一般不得超过二年，能源、交通、水利等建设周期较长的基础设施项目占用期限不得超过四年；法律、行政法规另有规定的除外。
占用期满后，建设单位应当按照规定的期限、质量要求恢复绿地。
城市绿化主管部门应当定期检查临时占用绿地情况，及时纠正超期占用、挪作他用等情形，督促建设单位按期恢复绿地及保证绿地恢复质量。
数量上限 · 「不得超过二年」
-/
def check_1048d414593e_26 := ceilingMet 2
theorem rule_1048d414593e_26 (actual : Nat) : check_1048d414593e_26 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1048d414593e_26 1, check_1048d414593e_26 2, check_1048d414593e_26 3) = (true, true, false) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第二十九条　同一项目或者同一事由迁移、砍伐树木，按照下列规定办理：
（一）迁移、砍伐二百株以上树木或者历史名园等重要场所树木的，由地级以上市人民政府城市绿化主管部门审核后，报地级以上市人民政府批准；
（二）迁移、砍伐五十株以上二百株以下树木、胸径大于五十厘米十株以上树木或者胸径八十厘米以上树木的，报地级以上市人民政府城市绿化主管部门批准；
（三）迁移、砍伐本款第一项、第二项规定以外树木的，报县级人民政府城市绿化主管部门批准。
城市绿化主管部门在批准前，应当进行现场查勘、征求社会公众意见，并进行公示，公示时间不得少于七日。属于砍伐树木的，应当征求专家意见；属于本条第一款第一项、第二项规定情形的，应当组织专家论证。
城市绿化主管部门应当依法定期向社会公开迁移、砍伐城市树木的审批、监督检查情况。
数量下限 · 「不得少于七日」
-/
def check_1048d414593e_29 := floorMet 7
theorem rule_1048d414593e_29 (actual : Nat) : check_1048d414593e_29 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_1048d414593e_29 6, check_1048d414593e_29 7, check_1048d414593e_29 8) = (false, true, true) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十二条　严禁砍伐或者擅自迁移、修剪古树名木。
因国家、省级重点建设项目无法避让或者无法有效保护古树名木，或者古树名木的生长状况对公众生命、财产安全可能造成重大危害，且采取防护措施后仍无法消除安全隐患，确需迁移城市古树名木的，由地级以上市人民政府城市绿化主管部门审查同意后，提交省人民政府城市绿化主管部门审核，报省人民政府批准。
城市绿化主管部门在审查时应当组织现场查勘和专家论证，征求社会公众意见，并进行公示，公示时间不少于十五日。
古树名木的生长状况对公众生命、财产安全可能造成危害的，县级以上人民政府城市绿化主管部门可以适当采取修剪、支架等防护措施消除安全隐患。
数量下限 · 「不少于十五日」
-/
def check_1048d414593e_32 := floorMet 15
theorem rule_1048d414593e_32 (actual : Nat) : check_1048d414593e_32 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1048d414593e_32 14, check_1048d414593e_32 15, check_1048d414593e_32 16) = (false, true, true) := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文
第十五条　出租人可以按照租赁合同收取不超过三个月租金数额的保证金。保证金的返还方式，由当事人在合同中约定。
数量上限 · 「不超过三个月」
-/
def check_82befb60cb79_15 := ceilingMet 3
theorem rule_82befb60cb79_15 (actual : Nat) : check_82befb60cb79_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_82befb60cb79_15 2, check_82befb60cb79_15 3, check_82befb60cb79_15 4) = (true, true, false) := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文
第二十二条　租赁期间，出租人转让已经出租的房屋，应当提前三个月书面通知承租人。
房地产权转移，受让人应当承担原出租人的义务并且享有出租人的权利。
提前量 · 「提前三个月」
-/
def check_82befb60cb79_22 := leadDifference 3
theorem rule_82befb60cb79_22 (actual : Nat) : check_82befb60cb79_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_82befb60cb79_22 2, check_82befb60cb79_22 3, check_82befb60cb79_22 4) = (-1, 0, 1) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第五十七条　排放油烟污染物的餐饮场所应当安装油烟净化等污染防治设施并保持正常使用，采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染；产生异味的餐饮场所还应当安装异味处理设施；大中型餐饮场所还应当安装在线监控监测设备。
排放油烟的餐饮服务经营者至少每季度对油烟净化和异味处理设施进行一次清洗维护并记录。记录材料保存期限不少于一年。
数量下限 · 「不少于一年」
-/
def check_2365ca7868c5_57 := floorMet 1
theorem rule_2365ca7868c5_57 (actual : Nat) : check_2365ca7868c5_57 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2365ca7868c5_57 0, check_2365ca7868c5_57 1, check_2365ca7868c5_57 2) = (false, true, true) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第十七条　失业人员缴费时间一至四年的，每满一年，失业保险金领取期限为一个月；四年以上的，超过四年的部分，每满半年，失业保险金领取期限增加一个月。失业保险金领取期限最长为二十四个月。
数量上限 · 「最长为二十四个月」
-/
def check_9a248f14b8e5_17 := ceilingMet 24
theorem rule_9a248f14b8e5_17 (actual : Nat) : check_9a248f14b8e5_17 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_9a248f14b8e5_17 23, check_9a248f14b8e5_17 24, check_9a248f14b8e5_17 25) = (true, true, false) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第十八条　失业人员领取失业保险金后重新就业并参加失业保险的，缴费时间重新计算；再次失业的，失业保险金领取期限与前次失业应当领取而尚未领取的期限合并计算，最长不超过二十四个月。
失业人员未领取失业保险金的，原缴费时间予以保留，重新就业并参加失业保险的，缴费时间累计计算。
已经参加失业保险的国有和县以上集体所有制单位原干部和固定工，在当地实施失业保险制度前按照国家规定计算的连续工龄视同缴费时间。
数量上限 · 「不超过二十四个月」
-/
def check_9a248f14b8e5_18 := ceilingMet 24
theorem rule_9a248f14b8e5_18 (actual : Nat) : check_9a248f14b8e5_18 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_9a248f14b8e5_18 23, check_9a248f14b8e5_18 24, check_9a248f14b8e5_18 25) = (true, true, false) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第三十七条　以欺诈、伪造证明材料、故意隐瞒事实或者其他手段骗取失业保险待遇或者失业保险基金支出的，由社会保险行政部门责令退还，处骗取金额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_9a248f14b8e5_37 := scaledBand 2 5
theorem rule_9a248f14b8e5_37 (base paid : Nat) :
    check_9a248f14b8e5_37 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_9a248f14b8e5_37 101 201, check_9a248f14b8e5_37 101 202, check_9a248f14b8e5_37 101 505, check_9a248f14b8e5_37 101 506, check_9a248f14b8e5_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第四十一条　本条例规定的缴费时间按月计算。
本条例规定的领取失业保险金期间，是指自失业保险金领取期限开始计算之日起至领取失业保险金最后一个自然月的最后一日。
本条例规定的正当理由包括失业人员在住院治疗期间、女性失业人员在怀孕期间、女性失业人员子女未满一周岁等情形。
未满周岁 · 「未满一周岁」
-/
def check_9a248f14b8e5_41 := younger 1
theorem rule_9a248f14b8e5_41 (actual : Nat) : check_9a248f14b8e5_41 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_9a248f14b8e5_41 0, check_9a248f14b8e5_41 1, check_9a248f14b8e5_41 2) = (true, false, false) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文
第五十四条　省人民政府教育、人力资源社会保障等学校主管部门应当组织开展学校安全教育和管理的科学研究。
教育主管部门应当将学校安全知识和安全技能教育纳入幼儿园、中小学校教师继续教育培训。
教育主管部门应当对新任中小学校、幼儿园校（园）长、副校（园）长和学校安全机构负责人进行不少于四十小时的安全教育任职培训。中小学校、幼儿园主管安全的副校（园）长和安全工作负责人任职期间，每年应当接受不少于二十小时的安全业务培训。
数量下限 · 「不少于四十小时」
-/
def check_1f6be3fb7d81_54 := floorMet 40
theorem rule_1f6be3fb7d81_54 (actual : Nat) : check_1f6be3fb7d81_54 actual = true ↔ 40 - actual = 0 :=
  floor_gap 40 actual
example : (check_1f6be3fb7d81_54 39, check_1f6be3fb7d81_54 40, check_1f6be3fb7d81_54 41) = (false, true, true) := by decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文
第二十条　宗教活动场所的筹备设立期限由批准设立机关根据建设规模确定，筹备设立期限一般不超过五年。未在批准期限内完成宗教活动场所筹备设立事项的，在期满三十日前经批准设立机关同意可以延长，但最长不得超过两年。筹备设立期限届满未申请延长或者筹备设立事项在延长期限内仍然无法完成的，该筹备设立许可失效。提出筹备设立申请的宗教团体应当做好财产清算等善后事宜，清算后的剩余财产应当用于与其宗旨相符的事业。
宗教活动场所筹备期间或者筹备完成后未办理登记手续的，不得对外开放或者组织开展宗教活动。
数量上限 · 「不超过五年」
-/
def check_64a6d65d61f0_20 := ceilingMet 5
theorem rule_64a6d65d61f0_20 (actual : Nat) : check_64a6d65d61f0_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_64a6d65d61f0_20 4, check_64a6d65d61f0_20 5, check_64a6d65d61f0_20 6) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第四十四条　经营者违反本办法第六条规定的，由县级以上人民政府价格主管部门责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_a286ee24b324_44 := ceilingMet 500000
theorem rule_a286ee24b324_44 (actual : Nat) : check_a286ee24b324_44 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a286ee24b324_44 499999, check_a286ee24b324_44 500000, check_a286ee24b324_44 500001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文
第二十九条　代表在本级人民代表大会闭会期间，应当积极参加统一组织和安排的履职活动，无特殊情况的，每年执行代表职务的时间为：省的代表不少于十五日，设区的市级的代表不少于十二日，县、自治县、不设区的市、市辖区的代表不少于十日，乡、民族乡、镇的代表不少于七日。
数量下限 · 「不少于十五日」
-/
def check_50cc24033005_29 := floorMet 15
theorem rule_50cc24033005_29 (actual : Nat) : check_50cc24033005_29 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_50cc24033005_29 14, check_50cc24033005_29 15, check_50cc24033005_29 16) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十条　经营者违反本办法第五条、第六条规定的，监督检查部门责令其停止违法行为，没收违法所得，根据情节，处以违法所得一倍以上三倍以下的罚款；情节严重的，可以吊销营业执照。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1cd413525f61_20 := scaledBand 1 3
theorem rule_1cd413525f61_20 (base paid : Nat) :
    check_1cd413525f61_20 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1cd413525f61_20 101 100, check_1cd413525f61_20 101 101, check_1cd413525f61_20 101 303, check_1cd413525f61_20 101 304, check_1cd413525f61_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十五条　违反本办法第十三条规定的，监督检查部门应当责令其停止违法行为，没收违法所得，并处违法所得一倍以上三倍以下罚款；情节严重的，责令停业整顿；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_1cd413525f61_25 := scaledBand 1 3
theorem rule_1cd413525f61_25 (base paid : Nat) :
    check_1cd413525f61_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1cd413525f61_25 101 100, check_1cd413525f61_25 101 101, check_1cd413525f61_25 101 303, check_1cd413525f61_25 101 304, check_1cd413525f61_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十七条　违反本办法第十五条规定的，监督检查部门应当责令其停止违法行为，没收违法所得，并根据情节处以违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1cd413525f61_27 := scaledBand 1 3
theorem rule_1cd413525f61_27 (base paid : Nat) :
    check_1cd413525f61_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1cd413525f61_27 101 100, check_1cd413525f61_27 101 101, check_1cd413525f61_27 101 303, check_1cd413525f61_27 101 304, check_1cd413525f61_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第十三条　享受政府优惠政策的各类经营性市场、商铺，应当预留一定比例的摊位优先租赁给就业困难人员和其他登记失业人员经营，按照规定免收行政事业性收费，并按照不低于百分之五十的标准减收租赁费、管理费。
比例下限 · 「不低于百分之五十」
-/
def check_2445601d2c54_13 := fractionMin 50 100
theorem rule_2445601d2c54_13 (total part : Nat) :
    check_2445601d2c54_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_2445601d2c54_13 100 49, check_2445601d2c54_13 100 50, check_2445601d2c54_13 100 51, check_2445601d2c54_13 0 0, check_2445601d2c54_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第三十一条　基层工会的非专职委员占用生产或者工作时间从事工会工作，每月不超过三个工作日；从事工会工作期间工资及其他待遇不受影响。
基层工会的非专职委员参加上级工会组织的业务培训或者依法从事劳动法律监督、劳动争议调解工作，经所在单位同意，不受前款规定的三个工作日的限制。
数量上限 · 「不超过三个工作日」
-/
def check_9aa041a76dfb_31 := ceilingMet 3
theorem rule_9aa041a76dfb_31 (actual : Nat) : check_9aa041a76dfb_31 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9aa041a76dfb_31 2, check_9aa041a76dfb_31 3, check_9aa041a76dfb_31 4) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十条　律师有下列行为之一的，由地级以上市人民政府司法行政部门给予警告，可以处五千元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业三个月以下的处罚：
（一）律师接受犯罪嫌疑人、被告人委托期间或者解除委托后，又接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人的；
（二）承办业务过程中，用明示或者暗示方式对办理结果向委托人作出不当承诺的；
（三）以诋毁其他律师事务所、律师或者支付介绍费等不正当手段承揽业务的；
（四）违反规定会见犯罪嫌疑人、被告人的；
（五）拖延、懈怠履行、擅自停止履行法律援助职责，或者擅自将法律援助案件转交其他人员办理，造成严重后果的。
罚款上限 · 「五千元以下的罚款」
-/
def check_3f7309f9e04f_60 := ceilingMet 500000
theorem rule_3f7309f9e04f_60 (actual : Nat) : check_3f7309f9e04f_60 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_3f7309f9e04f_60 499999, check_3f7309f9e04f_60 500000, check_3f7309f9e04f_60 500001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十一条　律师有下列情形之一的，由地级以上市人民政府司法行政部门给予警告、责令改正；情节严重的，给予一个月以上三个月以下停止执业的处罚：
（一）向受援人收取财物或者牟取其他不正当利益的；
（二）与他人恶意串通侵害受援人的合法权益的。
有前款第（一）项违法行为的，由地级以上市人民政府司法行政部门责令退还违法所得的财物，可以并处所收财物价值一倍以上三倍以下的罚款。违法所得的其他不正当利益，由地级以上市人民政府司法行政部门予以没收。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_3f7309f9e04f_61 := scaledBand 1 3
theorem rule_3f7309f9e04f_61 (base paid : Nat) :
    check_3f7309f9e04f_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3f7309f9e04f_61 101 100, check_3f7309f9e04f_61 101 101, check_3f7309f9e04f_61 101 303, check_3f7309f9e04f_61 101 304, check_3f7309f9e04f_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十二条　律师有下列行为之一的，由地级以上市人民政府司法行政部门给予警告，可以处一万元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业三个月以上六个月以下的处罚：
（一）律师事务所审查认定存在利益冲突后仍然接受委托，承办法律事务的；
（二）未经委托人的同意和授权变更委托事项、权限的；
（三）执业期间以非律师身份从事有偿法律服务的。
罚款上限 · 「一万元以下的罚款」
-/
def check_3f7309f9e04f_62 := ceilingMet 1000000
theorem rule_3f7309f9e04f_62 (actual : Nat) : check_3f7309f9e04f_62 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_3f7309f9e04f_62 999999, check_3f7309f9e04f_62 1000000, check_3f7309f9e04f_62 1000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十三条　律师违反本办法第四十六条、第四十七条、第四十八条规定的，由地级以上市人民政府司法行政部门给予停止执业六个月以上一年以下的处罚，可以处五万元以下的罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_3f7309f9e04f_63 := ceilingMet 5000000
theorem rule_3f7309f9e04f_63 (actual : Nat) : check_3f7309f9e04f_63 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_3f7309f9e04f_63 4999999, check_3f7309f9e04f_63 5000000, check_3f7309f9e04f_63 5000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十四条　律师事务所有下列情形之一的，由地级以上市人民政府司法行政部门视其情节给予警告、停业整顿一个月以上六个月以下的处罚，可以处十万元以下的罚款；有违法所得的，没收违法所得：
（一）对重大疑难和群体性案件指导监督不力，导致律师办理案件出现过错的；
（二）为本律师事务所律师、申请律师执业人员和辅助人员违法开展法律服务提供便利的。
律师事务所因前款违法行为受到处罚的，对其负责人视情节轻重，给予警告或者处二万元以下的罚款。
律师事务所因违反本办法规定，在受到罚款处罚后一年内又发生应当给予罚款处罚情形的，由地级以上市人民政府司法行政部门给予停业整顿一个月以上六个月以下的处罚。
罚款上限 · 「十万元以下的罚款」
-/
def check_3f7309f9e04f_64 := ceilingMet 10000000
theorem rule_3f7309f9e04f_64 (actual : Nat) : check_3f7309f9e04f_64 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_3f7309f9e04f_64 9999999, check_3f7309f9e04f_64 10000000, check_3f7309f9e04f_64 10000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文
第四十七条　违反本办法第二十九条第三款规定，超市、商场、集贸市场等商品零售场所的经营者、开办单位或出租单位无偿或者变相无偿向消费者提供塑料购物袋的，由县级以上工商行政管理部门责令改正；拒不改正的，处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_c16cb11b4deb_47 := ceilingMet 1000000
theorem rule_c16cb11b4deb_47 (actual : Nat) : check_c16cb11b4deb_47 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_c16cb11b4deb_47 999999, check_c16cb11b4deb_47 1000000, check_c16cb11b4deb_47 1000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文
第四十八条　违反本办法第三十四条规定，企业没有在产品或包装物显著位置标明最终使用后处置方法的，由县级以上人民政府质量技术监督部门责令限期改正，拒不改正的，处以五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_c16cb11b4deb_48 := ceilingMet 5000000
theorem rule_c16cb11b4deb_48 (actual : Nat) : check_c16cb11b4deb_48 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c16cb11b4deb_48 4999999, check_c16cb11b4deb_48 5000000, check_c16cb11b4deb_48 5000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文
第四十九条　违反本办法第三十五条规定，节能灯、电池生产者、销售者、进口企业拒绝回收废旧节能灯、废旧电池的，由县级以上循环经济发展综合管理部门责令改正；拒不改正的，处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_c16cb11b4deb_49 := ceilingMet 1000000
theorem rule_c16cb11b4deb_49 (actual : Nat) : check_c16cb11b4deb_49 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_c16cb11b4deb_49 999999, check_c16cb11b4deb_49 1000000, check_c16cb11b4deb_49 1000001) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第九条　利用国有文物保护单位开辟参观旅游场所，其门票收入应当在财政部门的监管下，全部用于文物保护，其中用于文物保护单位的修缮、保养的比例不得低于百分之五十。
比例下限 · 「不得低于百分之五十」
-/
def check_796684305ebc_9 := fractionMin 50 100
theorem rule_796684305ebc_9 (total part : Nat) :
    check_796684305ebc_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_796684305ebc_9 100 49, check_796684305ebc_9 100 50, check_796684305ebc_9 100 51, check_796684305ebc_9 0 0, check_796684305ebc_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第十三条　村民小组设组长一名，根据需要可以设立副组长。
村民小组组长、副组长（以下简称村民小组长）应当及时收集本村民小组村民的意见和建议，并向村民委员会反映。
村民小组在村民委员会领导下开展工作，执行村民会议、村民代表会议、村民小组会议和村民委员会的决定、决议。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_232e4e643036_13 := moreThanHalf
theorem rule_232e4e643036_13 (total yes : Nat) :
    check_232e4e643036_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_232e4e643036_13 6 3, check_232e4e643036_13 6 4, check_232e4e643036_13 5 3, check_232e4e643036_13 5 6, check_232e4e643036_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第十八条　村民不能参加推选村民小组长会议的，可以书面委托本村民小组有选举权的近亲属代为投票，但每一村民接受委托投票不得超过三人。采用户的代表投票的，户与户之间不能委托投票。
村民小组长的推选一般不使用流动票箱。
数量上限 · 「不得超过三人」
-/
def check_232e4e643036_18 := ceilingMet 3
theorem rule_232e4e643036_18 (actual : Nat) : check_232e4e643036_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_232e4e643036_18 2, check_232e4e643036_18 3, check_232e4e643036_18 4) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第二十六条　二百户以上或者居住分散的村，可以设立村民代表会议。村民代表会议由村民代表、村民委员会成员组成。村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。多民族村民居住的村，应当有人数较少的民族的代表。
村民代表的推选，由村民选举委员会主持，可以由村民按照居住相邻的原则和每五户至十五户推选一人的比例推选产生，也可以将名额分配至各村民小组，由村民小组召开村民小组会议推选产生，村民代表的人数不得少于二十人。村民代表的任期与本届村民委员会的任期相同，可以连选连任。
村民选举委员会应当在推选当日或者次日内，将推选产生的村民代表名单在村民委员会和各村民小组所在地公告，并报镇（乡）人民政府备案。
数量下限 · 「不得少于二十人」
-/
def check_232e4e643036_26 := floorMet 20
theorem rule_232e4e643036_26 (actual : Nat) : check_232e4e643036_26 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_232e4e643036_26 19, check_232e4e643036_26 20, check_232e4e643036_26 21) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文
第十条　民办学校应当聘任符合任职条件的专职校长，双方应当依法签订聘任合同，聘期不少于三年。
校长按照学校章程以及聘任合同依法履行教育教学和行政管理职权。
数量下限 · 「不少于三年」
-/
def check_3af66db4b8d8_10 := floorMet 3
theorem rule_3af66db4b8d8_10 (actual : Nat) : check_3af66db4b8d8_10 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3af66db4b8d8_10 2, check_3af66db4b8d8_10 3, check_3af66db4b8d8_10 4) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第四十四条　在河道管理范围内建设临时设施或者堆放物品的，应当服从防洪、供水和水工程安全的需要，并经县级以上人民政府水行政主管部门批准。
临时占用的期限不得超过两年；确需继续占用的，应当在期限届满前三十日内申请办理延期手续，延期时间不得超过一年。
临时占用期满，建设单位或者实际占用人应当拆除临时设施，清除堆放物品，恢复原状。
数量上限 · 「不得超过两年」
-/
def check_f60d1610963a_44 := ceilingMet 2
theorem rule_f60d1610963a_44 (actual : Nat) : check_f60d1610963a_44 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f60d1610963a_44 1, check_f60d1610963a_44 2, check_f60d1610963a_44 3) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第十五条　从事加工修理业的经营者，应当开具记有加工或修理商品的名称、数量、项目、费用、交货日期等内容的凭证，保证加工修理质量，按期交货，不得有下列行为：
（一）偷换原材料或者零配件；
（二）虚列加工或修理项目；
（三）使用伪劣零配件；
（四）谎称更换零配件；
（五）擅自提高收费标准。
从事加工修理业的经营者，应当建立并执行配件的进货检查验收制度，审验配件供货商的经营资格，验明产品合格证明和产品标识，有效保存进货和质量凭证，存档备查。有关凭证的保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_4b7ae1f89117_15 := floorMet 2
theorem rule_4b7ae1f89117_15 (actual : Nat) : check_4b7ae1f89117_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4b7ae1f89117_15 1, check_4b7ae1f89117_15 2, check_4b7ae1f89117_15 3) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第三十一条　经营者违反本办法第十二条的规定，其他法律、法规对违法行为的处罚有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门责令其改正，单处或者并处警告、没收违法所得、违法所得一倍以上五倍以下的罚款；没有违法所得的，处以一万元以下的罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_4b7ae1f89117_31 := scaledBand 1 5
theorem rule_4b7ae1f89117_31 (base paid : Nat) :
    check_4b7ae1f89117_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4b7ae1f89117_31 101 100, check_4b7ae1f89117_31 101 101, check_4b7ae1f89117_31 101 505, check_4b7ae1f89117_31 101 506, check_4b7ae1f89117_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第三十三条　经营者违反本办法损害消费者合法权益的，由市场监督管理部门或有关行政机关依照法律、法规的规定进行处罚；法律、法规未有规定的，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下的罚款，没有违法所得的，处以一万元以下的罚款，构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_4b7ae1f89117_33 := scaledBand 1 5
theorem rule_4b7ae1f89117_33 (base paid : Nat) :
    check_4b7ae1f89117_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4b7ae1f89117_33 101 100, check_4b7ae1f89117_33 101 101, check_4b7ae1f89117_33 101 505, check_4b7ae1f89117_33 101 506, check_4b7ae1f89117_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第十九条　设置火灾自动报警系统和需要联动控制消防设备的建筑（群）应当设置消防控制室。
消防控制室应当由其管理单位实行二十四小时值班制度，每班不少于两人；能够通过城市消防远程监控系统实现远程操作消防控制室所有控制功能的，每班不少于一人。消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，依法履行相关岗位职责。
数量下限 · 「不少于两人」
-/
def check_376e2d9f083a_19 := floorMet 2
theorem rule_376e2d9f083a_19 (actual : Nat) : check_376e2d9f083a_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_376e2d9f083a_19 1, check_376e2d9f083a_19 2, check_376e2d9f083a_19 3) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文
第十二条　矿山企业进行采矿作业时，必须遵守如下规定：\
（一）煤矿进行地下开采时，禁止独眼井开采、自然通风、明火照明、明火放炮和使用明刀闸开关；\
（二）小型露天矿场的采剥作业必须遵守"由上而下，分水平台阶开采"的原则。其台阶宽度不小于5米，高度和坡面角为：坚硬岩石台阶高度不超过20米，坡面角小于70°；中硬岩石台阶高度不超过15米，坡面角小于60°；软岩、砂石、土等台阶高度不超过10米，坡面角小于50°；\
（三）非煤地下开采矿山必须具有两个直通地面的安全出口和实现机械主扇通风；\
（四）矿山企业必须按国家规定设置安全标志。\
不同类型的矿山企业除遵守上款规定外，应执行国家有关产业部门或行业的安全规程。
数量上限 · 「不超过20米」
-/
def check_0450a1482a92_12 := ceilingMet 20
theorem rule_0450a1482a92_12 (actual : Nat) : check_0450a1482a92_12 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_0450a1482a92_12 19, check_0450a1482a92_12 20, check_0450a1482a92_12 21) = (true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第四十七条　计量行政主管部门的行政执法人员应当按照法定程序，公正、文明执法；在进行计量监督检查时，应当不少于两人参加，并出示行政执法证件，使用统一的执法文书；对不出示行政执法证件的，被检查者有权拒绝检查。
数量下限 · 「不少于两人」
-/
def check_ee598fe0c04e_47 := floorMet 2
theorem rule_ee598fe0c04e_47 (actual : Nat) : check_ee598fe0c04e_47 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ee598fe0c04e_47 1, check_ee598fe0c04e_47 2, check_ee598fe0c04e_47 3) = (false, true, true) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十条　违反本办法第十三条规定，制造、销售不符合产品标准要求或者国家计量技术规范要求的计量器具的，由计量行政主管部门责令停止制造、销售，没收违法制造、销售的计量器具，并处违法制造、销售计量器具货值金额一倍以上三倍以下的罚款；有违法所得的，没收违法所得。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ee598fe0c04e_50 := scaledBand 1 3
theorem rule_ee598fe0c04e_50 (base paid : Nat) :
    check_ee598fe0c04e_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ee598fe0c04e_50 101 100, check_ee598fe0c04e_50 101 101, check_ee598fe0c04e_50 101 303, check_ee598fe0c04e_50 101 304, check_ee598fe0c04e_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十六条　违反本办法第三十条规定，未标注定量包装商品净含量或者商品净含量的计量偏差不符合国家和省的有关规定的，由计量行政主管部门可以处违法商品货值金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_ee598fe0c04e_56 := scaledBand 1 3
theorem rule_ee598fe0c04e_56 (base paid : Nat) :
    check_ee598fe0c04e_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ee598fe0c04e_56 101 100, check_ee598fe0c04e_56 101 101, check_ee598fe0c04e_56 101 303, check_ee598fe0c04e_56 101 304, check_ee598fe0c04e_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第二十五条　职工因工伤需要暂停工作接受工伤医疗的，在停工留薪期内，原工资福利待遇不变，由所在单位按月支付。停工留薪期根据医疗终结期确定，由劳动能力鉴定委员会确认，最长不超过二十四个月。
工伤职工鉴定伤残等级后，停发原待遇，按照本章的有关规定享受伤残待遇。工伤职工在鉴定伤残等级后仍需治疗的，经劳动能力鉴定委员会批准，一级至四级伤残，享受伤残津贴和工伤医疗待遇；五级至十级伤残，享受工伤医疗和停工留薪期待遇。
经劳动能力鉴定委员会确认可以进行康复的，工伤职工在签订服务协议的康复机构发生的符合规定的工伤康复费用，从工伤保险基金支付。
工伤职工在停工留薪期间生活不能自理需要护理的，由所在单位负责。所在单位未派人护理的，应当参照当地护工从事同等级别护理的劳务报酬标准向工伤职工支付护理费。
数量上限 · 「不超过二十四个月」
-/
def check_bc79c915c2e6_25 := ceilingMet 24
theorem rule_bc79c915c2e6_25 (actual : Nat) : check_bc79c915c2e6_25 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_bc79c915c2e6_25 23, check_bc79c915c2e6_25 24, check_bc79c915c2e6_25 25) = (true, true, false) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第五十四条　用人单位依照本条例规定应当参加工伤保险而未参加或者未按时足额缴纳工伤保险费的，由税务部门会同相关部门责令限期改正，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由税务部门处欠缴数额一倍以上三倍以下的罚款；对其直接负责的主管人员和其他直接责任人员依法给予处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_bc79c915c2e6_54 := scaledBand 1 3
theorem rule_bc79c915c2e6_54 (base paid : Nat) :
    check_bc79c915c2e6_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bc79c915c2e6_54 101 100, check_bc79c915c2e6_54 101 101, check_bc79c915c2e6_54 101 303, check_bc79c915c2e6_54 101 304, check_bc79c915c2e6_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第五十七条　用人单位、工伤职工或者其近亲属骗取工伤保险待遇，医疗机构、康复机构、辅助器具配置机构骗取工伤保险基金支出的，由社会保险行政部门责令退还，处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_bc79c915c2e6_57 := scaledBand 2 5
theorem rule_bc79c915c2e6_57 (base paid : Nat) :
    check_bc79c915c2e6_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_bc79c915c2e6_57 101 201, check_bc79c915c2e6_57 101 202, check_bc79c915c2e6_57 101 505, check_bc79c915c2e6_57 101 506, check_bc79c915c2e6_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第十八条　日工资按照劳动者月工资额除以国家规定的月平均工作天数确定；小时工资以日工资除以日工作时间确定，日工作时间不得超过八小时。
数量上限 · 「不得超过八小时」
-/
def check_f9550d03b971_18 := ceilingMet 8
theorem rule_f9550d03b971_18 (actual : Nat) : check_f9550d03b971_18 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_f9550d03b971_18 7, check_f9550d03b971_18 8, check_f9550d03b971_18 9) = (true, true, false) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第三十二条　建设工程领域实行用工实名管理制度。施工总承包单位应当建立施工人员进出场登记制度，加强对分包单位劳动用工和工资发放的监督管理。施工总承包单位、分包单位应当建立用工管理台账，并保存至工程竣工且工资全部结清后至少两年。
数量下限 · 「至少两年」
-/
def check_f9550d03b971_32 := floorMet 2
theorem rule_f9550d03b971_32 (actual : Nat) : check_f9550d03b971_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f9550d03b971_32 1, check_f9550d03b971_32 2, check_f9550d03b971_32 3) = (false, true, true) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文
第十七条　县级以上人民政府征兵办公室应当在审定新兵前，集中组织体格检查、政治考核合格的人员进行不少于七日的役前教育。
役前教育实行集中管理，通过政治教育、适应性训练、复查复考、心理访谈等，提高预定征集的应征公民入伍适应能力。役前教育期间，发现预定征集的应征公民不符合服现役条件的，按照国家和省的规定取消预定兵资格。
数量下限 · 「不少于七日」
-/
def check_6d95c28e5955_17 := floorMet 7
theorem rule_6d95c28e5955_17 (actual : Nat) : check_6d95c28e5955_17 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_6d95c28e5955_17 6, check_6d95c28e5955_17 7, check_6d95c28e5955_17 8) = (false, true, true) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文
第二十条　县、自治县、不设区的市、市辖区人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民名单，公示内容包括应征公民的姓名、年龄、学历、入伍地或者入伍院校、是否为优先征集对象等情况，公示期不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_6d95c28e5955_20 := floorMet 5
theorem rule_6d95c28e5955_20 (actual : Nat) : check_6d95c28e5955_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6d95c28e5955_20 4, check_6d95c28e5955_20 5, check_6d95c28e5955_20 6) = (false, true, true) := by decide

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文
第六条　土地补偿费、依法应当支付给集体的安置补助费、集体所有的青苗补偿费和附着物补偿费，由被征地单位管理，主要用于发展集体生产和安排因土地被征收造成的多余劳动力的就业，也可部分用于不能就业人员的生活补助和公共福利事业，任何单位和个人不得挪用、侵占。
集体所有的土地征地各项补偿费的使用和收益分配办法，必须经村民会议或者村民代表会议过半数通过，报乡级人民政府备案。
过半数 · 「过半数」
-/
def check_62d26dceae56_6 := moreThanHalf
theorem rule_62d26dceae56_6 (total yes : Nat) :
    check_62d26dceae56_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_62d26dceae56_6 6 3, check_62d26dceae56_6 6 4, check_62d26dceae56_6 5 3, check_62d26dceae56_6 5 6, check_62d26dceae56_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文
第八条　违反本办法第五条和第六条第一款规定，挪用、占用征地各项补偿费的，限期退还款项给被征地单位；构成犯罪的，依法追究刑事责任。
违反本办法第六条第二款规定，未经村民会议或者村民代表会议过半数通过，擅自动用集体所有的征地各项补偿费的，当事人必须负责追回款项，并赔偿经济损失；构成犯罪的，依法追究刑事责任。
过半数 · 「过半数」
-/
def check_62d26dceae56_8 := moreThanHalf
theorem rule_62d26dceae56_8 (total yes : Nat) :
    check_62d26dceae56_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_62d26dceae56_8 6 3, check_62d26dceae56_8 6 4, check_62d26dceae56_8 5 3, check_62d26dceae56_8 5 6, check_62d26dceae56_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文
第二十四条　快递经营企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，不得以任何理由拒绝将快件投递到约定的收件地址、收件人或者收件人指定的代收人，不得代为确认收到快件，不得加收费用。法律、法规另有规定或者快递经营企业与用户另有约定的除外。
快递经营企业不得将快件放置在无人保管的地方，确应收件人要求将快件放置在无人保管地方的，应当告知风险。
快递经营企业将快件投递到快递末端服务设施，需经收件人同意，并告知快件投递的地址、免费保管期限以及超时保管收费标准等信息。
收件人不在约定的收件地址，且无法通过电话联系的，快递经营企业应当提供至少两次免费投递，两次投递之间应当有合理时间间隔；投递不成功的，可以根据寄件人的要求对快件作退回、改寄或者弃件处理。
数量下限 · 「至少两次」
-/
def check_cddbaa8c4725_24 := floorMet 2
theorem rule_cddbaa8c4725_24 (actual : Nat) : check_cddbaa8c4725_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cddbaa8c4725_24 1, check_cddbaa8c4725_24 2, check_cddbaa8c4725_24 3) = (false, true, true) := by decide

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文
第四十六条　快递经营企业违反本条例第十七条第二款规定，快递业务经营许可证记载事项发生变化未向作出快递业务经营许可决定的邮政管理机构申请办理变更手续的，由邮政管理机构责令改正，可以处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_cddbaa8c4725_46 := ceilingMet 1000000
theorem rule_cddbaa8c4725_46 (actual : Nat) : check_cddbaa8c4725_46 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_cddbaa8c4725_46 999999, check_cddbaa8c4725_46 1000000, check_cddbaa8c4725_46 1000001) = (true, true, false) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第二十一条　成品油批发、仓储和零售经营企业应当建立成品油管理台账，如实记录成品油来源、销售去向、储存、运输、出入库、质量检验报告、检查记录等信息，且台账的保存期限不得少于五年。
成品油批发、仓储和零售经营企业应当加强信息化、数字化建设，提高经营管理水平。
数量下限 · 「不得少于五年」
-/
def check_c1cb9277218b_21 := floorMet 5
theorem rule_c1cb9277218b_21 (actual : Nat) : check_c1cb9277218b_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c1cb9277218b_21 4, check_c1cb9277218b_21 5, check_c1cb9277218b_21 6) = (false, true, true) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第二十九条　违反本条例第二十一条第一款规定，未建立成品油管理台账，或者未如实记录信息，或者未按照规定期限保存台账的，由县级以上人民政府成品油流通主管部门责令限期改正，并可以给予警告或者处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_c1cb9277218b_29 := ceilingMet 10000000
theorem rule_c1cb9277218b_29 (actual : Nat) : check_c1cb9277218b_29 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c1cb9277218b_29 9999999, check_c1cb9277218b_29 10000000, check_c1cb9277218b_29 10000001) = (true, true, false) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第六条　房地产开发经营企业按资质条件划分为一、二、三、四四个等级，并按其资质等级承担相应的开发项目。
一、二、三级房地产开发经营企业的自有流动资金分别不得少于二千万元、一千万元和五百万元；中级以上技术和经济职称人员分别不得少于二十人、十人和五人；从事综合开发的经历分别不得少于五年、三年、二年；有相应从事综合开发的实绩。
四级房地产开发经营企业的自有流动资金不得少于三百万元，工程技术负责人应具有建筑结构专业中级以上职称，财务负责人应具有助理会计师以上职称。
自有流动资金和中级以上技术、经济职称人员达到一、二、三级房地产开发经营企业资质标准，而从事综合开发的经历和实绩未达到相应标准的，其资质可定低一个等级。
数量下限 · 「不得少于二十人」
-/
def check_b412aa7e86aa_6 := floorMet 20
theorem rule_b412aa7e86aa_6 (actual : Nat) : check_b412aa7e86aa_6 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_b412aa7e86aa_6 19, check_b412aa7e86aa_6 20, check_b412aa7e86aa_6 21) = (false, true, true) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第二十八条　违反第二十三条规定从事经纪活动的，由市场监督管理部门责令其停止经纪活动，没收非法所得，并处以非法所得一倍以上、三倍以下罚款。
倍数罚款 · 「一倍以上、三倍以下罚款」
-/
def check_b412aa7e86aa_28 := scaledBand 1 3
theorem rule_b412aa7e86aa_28 (base paid : Nat) :
    check_b412aa7e86aa_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b412aa7e86aa_28 101 100, check_b412aa7e86aa_28 101 101, check_b412aa7e86aa_28 101 303, check_b412aa7e86aa_28 101 304, check_b412aa7e86aa_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文
第十七条　房地产评估机构及其评估专业人员违反本条例，有下列行为之一的，由房地产管理部门会同有关部门给予处罚。构成犯罪的，依法追究刑事责任。
（一）擅自办理评估业务的，责令停止营业，没收非法所得，并处非法所得五倍以下的罚款；
（二）利用职权牟取私利的，予以警告，可以责令停业一个月以上六个月以下；有违法所得的，没收违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，由市场监督管理部门吊销营业执照；
（三）故意提高或者压低估价，损害当事人利益的，除赔偿经济损失外，并处所收评估费五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_975a2db0da3d_17 := scaledBand 1 5
theorem rule_975a2db0da3d_17 (base paid : Nat) :
    check_975a2db0da3d_17 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_975a2db0da3d_17 101 100, check_975a2db0da3d_17 101 101, check_975a2db0da3d_17 101 505, check_975a2db0da3d_17 101 506, check_975a2db0da3d_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文
第三十二条　违反本条例第十八条规定，为非法设置、使用无线电台提供场所、设备等便利条件的，由无线电主管部门责令改正；情节严重的，可以并处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_ef99b9ac4dbb_32 := ceilingMet 3000000
theorem rule_ef99b9ac4dbb_32 (actual : Nat) : check_ef99b9ac4dbb_32 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_ef99b9ac4dbb_32 2999999, check_ef99b9ac4dbb_32 3000000, check_ef99b9ac4dbb_32 3000001) = (true, true, false) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第二条　本条例所称未成年人是指未满十八周岁的公民。
未成年人享有生存权、发展权、受教育权、受保护权、参与权等权利，其合法权益应当得到特殊、优先保护。
各级国家机关、社会组织和个人在处理与未成年人权益有关的事务时，应当根据未成年人的身心发展规律和特点，听取并且尊重未成年人的意见。
未满周岁 · 「未满十八周岁」
-/
def check_a2efe1393b67_2 := younger 18
theorem rule_a2efe1393b67_2 (actual : Nat) : check_a2efe1393b67_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_a2efe1393b67_2 17, check_a2efe1393b67_2 18, check_a2efe1393b67_2 19) = (true, false, false) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第十一条　父母或者其他监护人不得放任未成年人夜不归宿，不得让其脱离监护单独居住，已满十六周岁并以自己的劳动收入为主要生活来源的未成年人除外。
年满周岁 · 「已满十六周岁」
-/
def check_a2efe1393b67_11 := floorMet 16
theorem rule_a2efe1393b67_11 (actual : Nat) : check_a2efe1393b67_11 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_a2efe1393b67_11 15, check_a2efe1393b67_11 16, check_a2efe1393b67_11 17) = (false, true, true) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第十二条　父母或者其他监护人负有对未成年人安全教育、保护的义务。
父母或者其他监护人应当指导未成年人正确使用电器、燃气等可能危及未成年人安全的设备、物品，给予未成年人户外活动安全的相关指引，防止未成年人参加安全保障措施不健全的户外活动。
父母或者其他监护人以及其他成年公民应当注意未成年人的乘车安全，不得将未成年人单独留在机动车内，不安排未满十二周岁的未成年人乘坐机动车副驾驶位置。
未满周岁 · 「未满十二周岁」
-/
def check_a2efe1393b67_12 := younger 12
theorem rule_a2efe1393b67_12 (actual : Nat) : check_a2efe1393b67_12 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_a2efe1393b67_12 11, check_a2efe1393b67_12 12, check_a2efe1393b67_12 13) = (true, false, false) := by decide

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文
第十一条　村务公开栏的内容应当保留不少于十日，涉及本条例第七条第三项、第四项、第六项第一目的事项应当保留六个月以上。
通过网络公开的村务内容保留期一般不少于一年。
数量下限 · 「不少于十日」
-/
def check_1cfec205f617_11 := floorMet 10
theorem rule_1cfec205f617_11 (actual : Nat) : check_1cfec205f617_11 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1cfec205f617_11 9, check_1cfec205f617_11 10, check_1cfec205f617_11 11) = (false, true, true) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第十三条　年满十八周岁的村民，依照法律规定享有选举权和被选举权。
计算村民年龄的截止时间为本村的选举日。
年满周岁 · 「年满十八周岁」
-/
def check_d7af62f10d57_13 := floorMet 18
theorem rule_d7af62f10d57_13 (actual : Nat) : check_d7af62f10d57_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d7af62f10d57_13 17, check_d7af62f10d57_13 18, check_d7af62f10d57_13 19) = (false, true, true) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第十七条　因故不能如期进行选举，由村民选举委员会提请村民会议或者村民代表会议审议，另行确定选举日，并报乡、民族乡、镇村民委员会换届选举工作指导小组备案。推迟时间不得超过三个月。推迟选举的，应当核实登记参加选举的村民名单的变动情况，并予以公告。
数量上限 · 「不得超过三个月」
-/
def check_d7af62f10d57_17 := ceilingMet 3
theorem rule_d7af62f10d57_17 (actual : Nat) : check_d7af62f10d57_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d7af62f10d57_17 2, check_d7af62f10d57_17 3, check_d7af62f10d57_17 4) = (true, true, false) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第二十二条　提名村民委员会成员候选人，应当由村民选举委员会召开村民会议、各村民小组会议或者村民代表会议投票产生。召开村民会议或者各村民小组会议的，由过半数登记参加选举的村民参加投票产生；召开村民代表会议的，由三分之二以上组成人员参加投票产生。
登记参加选举的村民可以提名村民委员会成员候选人推荐、自荐名单中的村民，也可以提名其他村民。每一村民提出的候选人人数不得超过应选名额。
正式候选人按照得票多少的顺序确定，其中应当至少有一名妇女。
过半数 · 「过半数」
-/
def check_d7af62f10d57_22 := moreThanHalf
theorem rule_d7af62f10d57_22 (total yes : Nat) :
    check_d7af62f10d57_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7af62f10d57_22 6 3, check_d7af62f10d57_22 6 4, check_d7af62f10d57_22 5 3, check_d7af62f10d57_22 5 6, check_d7af62f10d57_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第二十六条　投票选举前，村民选举委员会应当做好下列准备工作：
（一）核实登记参加选举的村民人数，办理委托投票，公布名单；
（二）提前五日公布投票选举的具体时间、地点和有关安排；
（三）准备票箱和选票，布置选举大会会场，设立投票站，在乡、民族乡、镇人民政府统一印制的选票上加盖本村村民选举委员会印章；
（四）提请村民会议或者村民代表会议决定监票人、计票人、唱票人、公共代写人等工作人员名单，并予以公布，村民委员会成员候选人及其近亲属不得担任选举工作人员；
（五）向村民公布或者说明写票方法和其他选举注意事项；
（六）完成村选举工作实施方案规定的其他准备事项。
提前量 · 「提前五日」
-/
def check_d7af62f10d57_26 := leadDifference 5
theorem rule_d7af62f10d57_26 (actual : Nat) : check_d7af62f10d57_26 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_d7af62f10d57_26 4, check_d7af62f10d57_26 5, check_d7af62f10d57_26 6) = (-1, 0, 1) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第三十一条　有登记参加选举的村民过半数参加投票，且收回选票数等于或者少于发出选票数的，选举有效；收回选票数多于发出选票数的，选举无效。
选票上所选的每项职务人数，等于或者少于应选人数的有效，多于应选人数的无效，书写模糊无法辨认或者不按规定符号填写的部分无效。
过半数 · 「过半数」
-/
def check_d7af62f10d57_31 := moreThanHalf
theorem rule_d7af62f10d57_31 (total yes : Nat) :
    check_d7af62f10d57_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7af62f10d57_31 6 3, check_d7af62f10d57_31 6 4, check_d7af62f10d57_31 5 3, check_d7af62f10d57_31 5 6, check_d7af62f10d57_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十五条　村民委员会成员出现缺额，可以由村民会议或者村民代表会议进行补选。村民委员会成员不足三人时，应当在一个月内补选；已足三人但仍缺额的，是否补选，由村民委员会提出意见，经村民会议或者村民代表会议决定，报乡、民族乡、镇人民政府备案。补选村民委员会个别成员的，由村民委员会主持；补选全体村民委员会成员的，由重新推选产生的村民选举委员会主持。
补选时，村民委员会成员中没有妇女的，应当先补选妇女成员，其他候选人可以从本届未获当选者中按照得票多少的顺序确定，也可以经村民会议或者村民代表会议重新提名确定，候选人人数可以多于或者等于应选名额。登记参加选举的村民过半数或者村民代表会议组成人员的三分之二以上参加投票，选举有效，以获得赞成票多的当选，但获得的赞成票不得少于所投票数的二分之一。补选结果应当报乡、民族乡、镇人民政府和不设区的市、市辖区、县、自治县基层群众自治指导监督部门和人民政府民政部门备案。
补选的村民委员会成员的任期至本届村民委员会任期届满时止。
过半数 · 「过半数」
-/
def check_d7af62f10d57_45 := moreThanHalf
theorem rule_d7af62f10d57_45 (total yes : Nat) :
    check_d7af62f10d57_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7af62f10d57_45 6 3, check_d7af62f10d57_45 6 4, check_d7af62f10d57_45 5 3, check_d7af62f10d57_45 5 6, check_d7af62f10d57_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第二十八条　申请人为集体组织的，应当由本组织十八周岁以上成员或者本组织成员代表会议过半数同意申请调处，并推选参加调处的代表。代表人数为三至五人，由集体组织予以授权委托。
当事人可以委托一至两名代理人参加调处活动。代理人从事林权争议调处代理活动，应当遵守有关法律法规的规定，不得提供或者协助当事人提供虚假证据材料，不得煽动、教唆当事人或者其他人扰乱调处秩序。
村（居）法律顾问应当参加调处活动。
过半数 · 「过半数」
-/
def check_49b213a3db02_28 := moreThanHalf
theorem rule_49b213a3db02_28 (total yes : Nat) :
    check_49b213a3db02_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_49b213a3db02_28 6 3, check_49b213a3db02_28 6 4, check_49b213a3db02_28 5 3, check_49b213a3db02_28 5 6, check_49b213a3db02_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第三十五条　林权争议受理后，调处机构应当及时组织调解，调解期限不得超过六个月；情况复杂的，经本级人民政府负责人批准可以延长六个月，并书面告知当事人延期理由。
调解期限自被申请人提交书面答复和有关证明材料之日起算，被申请人逾期未提交书面答复和有关证明材料的，自答复期限届满之日起算。
数量上限 · 「不得超过六个月」
-/
def check_49b213a3db02_35 := ceilingMet 6
theorem rule_49b213a3db02_35 (actual : Nat) : check_49b213a3db02_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_49b213a3db02_35 5, check_49b213a3db02_35 6, check_49b213a3db02_35 7) = (true, true, false) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第四十条　林权争议行政调解期限届满仍未达成协议的，调处机构应当提出处理建议，报本级人民政府依法作出行政裁决，下达《林木林地权属争议行政裁决书》，裁决书应当告知当事人申请法律救济的途径和期限。
作出行政裁决的期限不得超过六个月，自行政调解期限届满之日起算。情况复杂的，经本级人民政府负责人批准可以延长六个月，并书面告知当事人延期理由。
数量上限 · 「不得超过六个月」
-/
def check_49b213a3db02_40 := ceilingMet 6
theorem rule_49b213a3db02_40 (actual : Nat) : check_49b213a3db02_40 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_49b213a3db02_40 5, check_49b213a3db02_40 6, check_49b213a3db02_40 7) = (true, true, false) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第十九条　监督管理部门依法查处案件时，执法人员不得少于两名，并应当出示执法证件。
行政执法人员依法查处案件时，有关单位和个人应当予以配合，不得拒绝和干扰；被询问的生产者、销售者、提供服务者，应当如实提供有关情况和资料。
数量下限 · 「不得少于两名」
-/
def check_cc1bc7fc310f_19 := floorMet 2
theorem rule_cc1bc7fc310f_19 (actual : Nat) : check_cc1bc7fc310f_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cc1bc7fc310f_19 1, check_cc1bc7fc310f_19 2, check_cc1bc7fc310f_19 3) = (false, true, true) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第五十八条　有本条例第十二条所列行为之一的，责令改正，没收服务收入，处以十万元以下罚款，服务收入在十万元以上的，处以服务收入一倍以上三倍以下罚款；法律、法规另有规定的，从其规定。
代印、代制或者提供假冒标识或者包装物的，除按照前款规定处罚外，并没收假冒标识、包装物、模具、原材料、半成品，情节严重的，没收生产设备，依法吊销许可证。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_cc1bc7fc310f_58 := scaledBand 1 3
theorem rule_cc1bc7fc310f_58 (base paid : Nat) :
    check_cc1bc7fc310f_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cc1bc7fc310f_58 101 100, check_cc1bc7fc310f_58 101 101, check_cc1bc7fc310f_58 101 303, check_cc1bc7fc310f_58 101 304, check_cc1bc7fc310f_58 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
