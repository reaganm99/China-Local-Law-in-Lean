import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文
第十四条　不动产登记机构应当自受理登记申请之日起，按照下列时限要求，办结不动产登记手续，但法律另有规定的除外：
（一）查封登记、异议登记当场办结；
（二）地役权、抵押权、预告登记的注销登记在一个工作日内办结；
（三）宅基地使用权及房屋所有权登记，土地承包经营权登记，未能提交生效法律文书或者公证文书的继承、受遗赠的转移登记，权利归属更正登记以及依职权更正登记在三十个工作日内办结；
（四）其他不动产登记在五个工作日内办结。
依法需要进行公告的，公告时间不计算在前款规定时限内。依法需要实地查看和调查、向有关部门核查相关情况的，办结不动产登记手续的时限不得超过三十个工作日。
数量上限 · 「不得超过三十个工作日」
-/
def check_bf55877ae53a_14 := ceilingMet 30
theorem rule_bf55877ae53a_14 (actual : Nat) : check_bf55877ae53a_14 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_bf55877ae53a_14 29, check_bf55877ae53a_14 30, check_bf55877ae53a_14 31) = (true, true, false) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文
第二十一条　因继承、受遗赠取得不动产申请转移登记的，当事人应当提交死亡证明材料、遗嘱或者全部法定继承人关于不动产分配的协议以及与被继承人的亲属关系材料等，也可以提交经公证的材料或者生效的法律文书。不动产登记机构依法对继承、受遗赠的相关材料、事实进行查验、实地查看或者调查，全部继承人、相关当事人应当予以配合。
对当事人提交死亡证明材料、遗嘱或者全部法定继承人关于不动产分配的协议以及与被继承人的亲属关系材料等的，不动产登记机构可以进行公告，公告期不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_bf55877ae53a_21 := floorMet 3
theorem rule_bf55877ae53a_21 (actual : Nat) : check_bf55877ae53a_21 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_bf55877ae53a_21 2, check_bf55877ae53a_21 3, check_bf55877ae53a_21 4) = (false, true, true) := by decide

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文
第六十条　市、相关区人民政府应当推进节约集约用地，支持乡村地区开展全域土地综合整治，整体推进农用地和建设用地整理、生态保护修复和各类国土空间开发活动，提高土地使用效率。依法采取措施盘活农村存量建设用地，激活农村土地资源，完善农村新增建设用地保障机制，满足乡村产业、公共服务设施和农民住宅用地合理需求。
本市应当重点保障乡村产业用地，编制相关区、乡镇国土空间规划时，应当安排不少于百分之十的建设用地指标；制定土地利用年度计划时，应当安排至少百分之五新增建设用地指标。
本市加大设施农业用地保障力度，合理确定各类设施农业用地规模，优化备案程序，建立长效机制，促进现代农业健康发展。
村民住宅建设用地计划指标实行单列管理。
比例下限 · 「不少于百分之十」
-/
def check_94f4eb59eabd_60 := fractionMin 10 100
theorem rule_94f4eb59eabd_60 (total part : Nat) :
    check_94f4eb59eabd_60 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_94f4eb59eabd_60 100 9, check_94f4eb59eabd_60 100 10, check_94f4eb59eabd_60 100 11, check_94f4eb59eabd_60 0 0, check_94f4eb59eabd_60 100 101) =
    (false, true, true, false, false) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第四十四条　违反本条例第二十一条规定的，标识的印制者在承印、制作产品标识时不查验有关证明，印制、提供虚假的产品标识，或者向非委托人提供产品标识的，由质量技术监督部门或者工商行政管理部门按照各自职责予以责令停止印制、提供，没收非法印制或者提供的产品标识和销售收入，可以并处销售收入一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_2515c7d45b79_44 := scaledBand 1 5
theorem rule_2515c7d45b79_44 (base paid : Nat) :
    check_2515c7d45b79_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_2515c7d45b79_44 101 100, check_2515c7d45b79_44 101 101, check_2515c7d45b79_44 101 505, check_2515c7d45b79_44 101 506, check_2515c7d45b79_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文
第三十一条　符合法律规定结婚的公民，除享受国家规定的婚假外，增加婚假七天。
符合法律、法规规定生育的夫妻，女方除享受国家规定的产假外，还可以再享受生育假六十天，男方享受配偶陪产假十天。生育假享受产假同等待遇，配偶陪产假期间的工资，按照本人正常出勤应得的工资发给。
符合法律、法规规定生育的夫妻，在其子女年满三周岁之前，双方每年可以享受育儿假各五天。育儿假期间的工资，按照本人正常出勤应得的工资发给。
鼓励用人单位采取有利于照顾婴幼儿的灵活休假和弹性工作措施，支持家庭生育、养育。
年满周岁 · 「年满三周岁」
-/
def check_638d23623fa4_31 := floorMet 3
theorem rule_638d23623fa4_31 (actual : Nat) : check_638d23623fa4_31 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_638d23623fa4_31 2, check_638d23623fa4_31 3, check_638d23623fa4_31 4) = (false, true, true) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文
第三十九条　持有《光荣证》的公民，可以享受以下奖励：
（一）在子女年满十六周岁前，领取独生子女父母奖励费；
（二）农民在调整自留地和安排宅基地时，其独生子女按两个人计算分配面积；
（三）在年老退休时，领取一次性计划生育奖励费。
奖励的具体办法，由市人民政府另行规定。
持有《光荣证》的公民生育第二个及以上子女的，应当退回《光荣证》，并终止凭证享受的相关待遇。
在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
年满周岁 · 「年满十六周岁」
-/
def check_638d23623fa4_39 := floorMet 16
theorem rule_638d23623fa4_39 (actual : Nat) : check_638d23623fa4_39 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_638d23623fa4_39 15, check_638d23623fa4_39 16, check_638d23623fa4_39 17) = (false, true, true) := by decide

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文
第七条　专门委员会由主任委员、副主任委员若干人和委员若干人组成。专门委员会的成员一般不少于十人,并适当增加专门委员会驻会成员人数。
专门委员会成员中应当有适当比例的本领域或者相关领域的专业人员和熟悉人民代表大会制度的专门人员。法制委员会成员中，应当包括由其他各专门委员会驻会成员兼任的成员。
数量下限 · 「不少于十人」
-/
def check_67e45eb19923_7 := floorMet 10
theorem rule_67e45eb19923_7 (actual : Nat) : check_67e45eb19923_7 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_67e45eb19923_7 9, check_67e45eb19923_7 10, check_67e45eb19923_7 11) = (false, true, true) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文
第四条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名或者由代表团提出。
代表联名提出建议、批评和意见的，领衔代表应当使参加联名的代表了解建议、批评和意见的内容。参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。
代表团提出建议、批评和意见的，应当经过代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
过半数 · 「过半数」
-/
def check_51bcb0cf8e0a_4 := moreThanHalf
theorem rule_51bcb0cf8e0a_4 (total yes : Nat) :
    check_51bcb0cf8e0a_4 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_51bcb0cf8e0a_4 6 3, check_51bcb0cf8e0a_4 6 4, check_51bcb0cf8e0a_4 5 3, check_51bcb0cf8e0a_4 5 6, check_51bcb0cf8e0a_4 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文
第五条　代表议案的内容应当属于市人民代表大会的职权范围。
代表议案应当有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当有具体内容。提出立法议案的，应当有法规草案或者立法要旨、主要内容及其说明。
代表议案应当由代表十人以上联名提出，并有领衔代表，也可以由代表团提出。
代表联名提出议案的，议案的领衔代表应当向参加联名附议的代表提供议案文本，附议代表应当审阅议案文本。代表经过集体讨论，取得一致意见后签名提出议案。
代表团提出议案的，应当经过代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
代表提出议案应当一事一案，使用市人民代表大会秘书处（以下简称大会秘书处）统一印制的代表议案专用纸，并通过“上海市人大代表议案网上处理系统”提交。
过半数 · 「过半数」
-/
def check_8b14ba6289a5_5 := moreThanHalf
theorem rule_8b14ba6289a5_5 (total yes : Nat) :
    check_8b14ba6289a5_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8b14ba6289a5_5 6 3, check_8b14ba6289a5_5 6 4, check_8b14ba6289a5_5 5 3, check_8b14ba6289a5_5 5 6, check_8b14ba6289a5_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文
第十四条　提出议案的代表过半数且不少于十人对市人民代表大会主席团不作为代表议案的决定有异议的，可以在主席团最后一次会议召开的四小时前向主席团书面提出复议要求。
主席团应当将代表的复议要求交市人民代表大会有关专门委员会或者议案审查委员会研究，提出处理意见。主席团复议作出决定，或者交由市人民代表大会常务委员会在大会闭会后的第一次会议上复议作出决定。复议的决定应当答复提出议案的代表。
数量下限 · 「不少于十人」
-/
def check_8b14ba6289a5_14 := floorMet 10
theorem rule_8b14ba6289a5_14 (actual : Nat) : check_8b14ba6289a5_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_8b14ba6289a5_14 9, check_8b14ba6289a5_14 10, check_8b14ba6289a5_14 11) = (false, true, true) := by decide

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文
第十六条　主任会议审议决定议题，必须由全体成员的过半数同意。
过半数 · 「过半数」
-/
def check_b6d160302ee2_16 := moreThanHalf
theorem rule_b6d160302ee2_16 (total yes : Nat) :
    check_b6d160302ee2_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6d160302ee2_16 6 3, check_b6d160302ee2_16 6 4, check_b6d160302ee2_16 5 3, check_b6d160302ee2_16 5 6, check_b6d160302ee2_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文
第十七条　市人大常委会会议对任免案的表决，采取无记名投票、按表决器或者其他方式。
市人大常委会组成人员对任免案可以表示赞成，可以表示反对，也可以弃权，但不得另外提名任免他人。
任免案以市人大常委会组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_01c31fa0278a_17 := moreThanHalf
theorem rule_01c31fa0278a_17 (total yes : Nat) :
    check_01c31fa0278a_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01c31fa0278a_17 6 3, check_01c31fa0278a_17 6 4, check_01c31fa0278a_17 5 3, check_01c31fa0278a_17 5 6, check_01c31fa0278a_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文
第三十条　撤职案在提请表决前，被提出撤销职务的人员有权在市人大常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发市人大常委会会议。
撤职案的表决采用无记名投票的方式，由市人大常委会全体组成人员的过半数通过，并由市人大常委会行文通知有关国家机关。
过半数 · 「过半数」
-/
def check_01c31fa0278a_30 := moreThanHalf
theorem rule_01c31fa0278a_30 (total yes : Nat) :
    check_01c31fa0278a_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01c31fa0278a_30 6 3, check_01c31fa0278a_30 6 4, check_01c31fa0278a_30 5 3, check_01c31fa0278a_30 5 6, check_01c31fa0278a_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第三条　区人民代表大会会议每年至少举行一次，乡镇人民代表大会会议一般每年举行两次，会期和会议日程应当合理安排。会议召开的日期由区人民代表大会常务委员会或者乡镇人民代表大会主席团决定，并予以公布。
遇有特殊情况，区人民代表大会常务委员会或者乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会或者其授权的主任会议，乡镇人民代表大会主席团可以另行决定，并予以公布。
区和乡镇人民代表大会会议必须有三分之二以上的代表出席，始得举行。
区人民代表大会常务委员会或者乡镇人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
比例下限 · 「三分之二以上」
-/
def check_e21a86e8a194_3 := fractionMin 2 3
theorem rule_e21a86e8a194_3 (total part : Nat) :
    check_e21a86e8a194_3 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e21a86e8a194_3 3 1, check_e21a86e8a194_3 3 2, check_e21a86e8a194_3 3 3, check_e21a86e8a194_3 0 0, check_e21a86e8a194_3 3 4) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第四条　区人民代表大会每次会议主席团人数为区人民代表大会代表总数的百分之十至百分之十五。
区人民政府组成人员，区人民法院和人民检察院负责人不担任主席团成员的职务。
乡镇人民代表大会主席团由九人至十一人组成。乡镇人民代表大会代表名额超过七十名的，主席团人数不超过十三人。
乡镇人民代表大会主席团成员不得担任国家行政机关的职务；如果担任国家行政机关的职务，应当向本级人民代表大会辞去主席团成员的职务。
主席团会议必须有三分之二以上的主席团成员出席，始得举行。
数量上限 · 「不超过十三人」
-/
def check_e21a86e8a194_4 := ceilingMet 13
theorem rule_e21a86e8a194_4 (actual : Nat) : check_e21a86e8a194_4 actual = true ↔ actual - 13 = 0 :=
  ceiling_excess 13 actual
example : (check_e21a86e8a194_4 12, check_e21a86e8a194_4 13, check_e21a86e8a194_4 14) = (true, true, false) := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第十条　区人民代表大会常务委员会设专职主任，并设副主任若干人、委员若干人。区人民代表大会常务委员会组成人员为十五人至三十五人，人口超过一百万的，常务委员会组成人员不超过四十五人。其中，常务委员会专职委员比例应当达到百分之五十以上。
数量上限 · 「不超过四十五人」
-/
def check_e21a86e8a194_10 := ceilingMet 45
theorem rule_e21a86e8a194_10 (actual : Nat) : check_e21a86e8a194_10 actual = true ↔ actual - 45 = 0 :=
  ceiling_excess 45 actual
example : (check_e21a86e8a194_10 44, check_e21a86e8a194_10 45, check_e21a86e8a194_10 46) = (true, true, false) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_38835c5162f5_7 := moreThanHalf
theorem rule_38835c5162f5_7 (total yes : Nat) :
    check_38835c5162f5_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38835c5162f5_7 6 3, check_38835c5162f5_7 6 4, check_38835c5162f5_7 5 3, check_38835c5162f5_7 5 6, check_38835c5162f5_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文
第二十四条　列入常务委员会会议议程需要表决的议案，在审议中如认为有重大问题需要进一步研究的，经主任或者主任会议提出，出席会议的常务委员会组成人员过半数同意，可以暂不付表决，交有关专门委员会进一步研究，提出意见。
过半数 · 「过半数」
-/
def check_38835c5162f5_24 := moreThanHalf
theorem rule_38835c5162f5_24 (total yes : Nat) :
    check_38835c5162f5_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38835c5162f5_24 6 3, check_38835c5162f5_24 6 4, check_38835c5162f5_24 5 3, check_38835c5162f5_24 5 6, check_38835c5162f5_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文
第二十六条　在常务委员会举行会议的时候，市人民政府、市人民代表大会各专门委员会，或者常务委员会组成人员五人以上联名，对急需提请常务委员会会议审议的重大事项，可以向常务委员会提出临时动议，经主任会议研究，出席会议的常务委员会组成人员过半数同意，即可列入常务委员会会议议程。
过半数 · 「过半数」
-/
def check_38835c5162f5_26 := moreThanHalf
theorem rule_38835c5162f5_26 (total yes : Nat) :
    check_38835c5162f5_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38835c5162f5_26 6 3, check_38835c5162f5_26 6 4, check_38835c5162f5_26 5 3, check_38835c5162f5_26 5 6, check_38835c5162f5_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文
第四十五条　在常务委员会表决议案的全体会议上，除地方性法规议案外，常务委员会组成人员如果对议案还有意见，经会议主持人同意可以发表，意见发表后，再将议案交付表决；如果同意该议案，但需要在文字上作个别修改，经出席会议的常务委员会组成人员过半数同意，可以将该议案交付表决，文字的修改部分，授权主任会议审定。
过半数 · 「过半数」
-/
def check_38835c5162f5_45 := moreThanHalf
theorem rule_38835c5162f5_45 (total yes : Nat) :
    check_38835c5162f5_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38835c5162f5_45 6 3, check_38835c5162f5_45 6 4, check_38835c5162f5_45 5 3, check_38835c5162f5_45 5 6, check_38835c5162f5_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文
第四十六条　常务委员会会议表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_38835c5162f5_46 := moreThanHalf
theorem rule_38835c5162f5_46 (total yes : Nat) :
    check_38835c5162f5_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38835c5162f5_46 6 3, check_38835c5162f5_46 6 4, check_38835c5162f5_46 5 3, check_38835c5162f5_46 5 6, check_38835c5162f5_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第十五条　主席团的主要职责是：
（一）主持市人民代表大会会议；
（二）领导市人民代表大会各委员会的工作；
（三）向会议提出议案和各项决议草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法提出市级国家机关领导人员的人选；
（六）主持会议选举，提出选举的具体办法草案；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）其他需要由主席团决定的事项。
主席团会议必须有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_7de648ef3620_15 := moreThanHalf
theorem rule_7de648ef3620_15 (total yes : Nat) :
    check_7de648ef3620_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7de648ef3620_15 6 3, check_7de648ef3620_15 6 4, check_7de648ef3620_15 5 3, check_7de648ef3620_15 5 6, check_7de648ef3620_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第三十一条　专门委员会或者议案审查委员会在审查代表提出的议案时，可以邀请提议案的领衔人列席会议，发表意见。
大会秘书处应当将主席团通过的关于代表提出的议案审查意见的报告印发代表。
提出议案的代表过半数且不少于十人对市人民代表大会主席团不作为代表议案的决定有异议的，可以在主席团最后一次会议召开的四小时前向主席团书面提出复议要求，由主席团按照《上海市人民代表大会关于代表议案的规定》处理。
数量下限 · 「不少于十人」
-/
def check_7de648ef3620_31 := floorMet 10
theorem rule_7de648ef3620_31 (actual : Nat) : check_7de648ef3620_31 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_7de648ef3620_31 9, check_7de648ef3620_31 10, check_7de648ef3620_31 11) = (false, true, true) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第三十八条　代表十人以上联名或者一个代表团全体代表过半数同意提出的议案，经主席团审议决定不列入本次会议议程的，交有关的专门委员会或者常务委员会主任会议，在市人民代表大会闭会后审议。有关的专门委员会或者常务委员会主任会议应当在大会闭会后三个月内提出审议结果的报告，提请常务委员会审议。
过半数 · 「过半数」
-/
def check_7de648ef3620_38 := moreThanHalf
theorem rule_7de648ef3620_38 (total yes : Nat) :
    check_7de648ef3620_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7de648ef3620_38 6 3, check_7de648ef3620_38 6 4, check_7de648ef3620_38 5 3, check_7de648ef3620_38 5 6, check_7de648ef3620_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第四十八条　提出市级国家机关领导人员候选人的提名人应当书面向会议介绍候选人的基本情况和提名理由，并对代表提出的问题作必要的口头或者书面说明。
推荐全国人民代表大会代表候选人的政党、人民团体和市人民代表大会代表应当书面向会议介绍候选人的基本情况和推荐理由，并对代表提出的问题作必要的口头或者书面说明。市人民代表大会在选举全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
主席团应当将候选人的基本情况和提名或者推荐理由印发代表。
数量下限 · 「不得少于两天」
-/
def check_7de648ef3620_48 := floorMet 2
theorem rule_7de648ef3620_48 (actual : Nat) : check_7de648ef3620_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7de648ef3620_48 1, check_7de648ef3620_48 2, check_7de648ef3620_48 3) = (false, true, true) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第四十九条　市人民代表大会会议选举市级国家机关领导人员，依法进行差额选举，如果提名的候选人人数符合选举办法规定的差额数，由主席团提交各代表团酝酿、讨论后，进行选举。如果提名的候选人人数超过选举办法规定的差额数，由主席团将全部候选人名单提交各代表团酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。如果提名的市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长的候选人只有一人，也可以等额选举。
市人民代表大会换届选举市级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_7de648ef3620_49 := floorMet 2
theorem rule_7de648ef3620_49 (actual : Nat) : check_7de648ef3620_49 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7de648ef3620_49 1, check_7de648ef3620_49 2, check_7de648ef3620_49 3) = (false, true, true) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第七十四条　列入会议议程需要表决的议案和决议、决定草案，在进行大会表决的全体会议召开前，应当经过充分审议讨论。代表在审议中对议案和决议、决定草案有重要不同意见的，经主席团提出，由出席会议的代表过半数同意，可以暂不交付表决。
较多的代表对提请表决的议案、决议、决定草案中的部分条款有不同意见的，经主席团决定，可以将部分条款分别付诸大会全体会议表决。
在进行大会表决和选举的全体会议上，代表不进行大会发言。
过半数 · 「过半数」
-/
def check_7de648ef3620_74 := moreThanHalf
theorem rule_7de648ef3620_74 (total yes : Nat) :
    check_7de648ef3620_74 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7de648ef3620_74 6 3, check_7de648ef3620_74 6 4, check_7de648ef3620_74 5 3, check_7de648ef3620_74 5 6, check_7de648ef3620_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文
第七十六条　大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
会议表决议案采用无记名按表决器方式。如表决器系统在使用中发生故障，采用举手方式。
预备会议、主席团会议表决的方式，适用本条规定。
过半数 · 「过半数」
-/
def check_7de648ef3620_76 := moreThanHalf
theorem rule_7de648ef3620_76 (total yes : Nat) :
    check_7de648ef3620_76 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7de648ef3620_76 6 3, check_7de648ef3620_76 6 4, check_7de648ef3620_76 5 3, check_7de648ef3620_76 5 6, check_7de648ef3620_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第四十六条　物业服务合同期限届满前，业主委员会应当组织召开业主大会，作出续聘或者另聘物业服务企业的决定，并将决定书面通知物业服务企业。业主大会决定续聘且物业服务企业接受的，业主委员会与物业服务企业应当在物业服务合同届满前重新签订物业服务合同。
物业服务企业决定物业服务合同期限届满后不再为该物业管理区域提供物业服务的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
物业服务合同期限届满后，业主大会没有依法作出续聘或者另聘物业服务企业决定，物业服务企业按照原合同继续提供物业服务的，原合同继续有效，但是服务期限为不定期。在原合同继续有效期间，任何一方可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_8951bc663b8b_46 := leadDifference 60
theorem rule_8951bc663b8b_46 (actual : Nat) : check_8951bc663b8b_46 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_8951bc663b8b_46 59, check_8951bc663b8b_46 60, check_8951bc663b8b_46 61) = (-1, 0, 1) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第十八条　以欺骗手段违法提取本人住房公积金账户内的存储余额的，市公积金管理中心应当责令限期退回违法所提款额，并可处违法所提款额百分之十以上百分之五十以下的罚款。
以欺骗手段违法提取他人住房公积金账户内的存储余额的，市公积金管理中心应当责令限期退回违法所提款额，并可处违法所提款额一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_0ef1299d72aa_18 := scaledBand 1 5
theorem rule_0ef1299d72aa_18 (base paid : Nat) :
    check_0ef1299d72aa_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0ef1299d72aa_18 101 100, check_0ef1299d72aa_18 101 101, check_0ef1299d72aa_18 101 505, check_0ef1299d72aa_18 101 506, check_0ef1299d72aa_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第二十六条　通过网络信息平台发布房源信息的，网络信息平台经营者应当要求信息发布者提交身份、地址、联系方式以及房源核验等信息；信息发布者为住房租赁企业、房地产经纪机构的，还应当要求其提交企业备案信息及其从业人员信息。
网络信息平台经营者应当对信息发布者提交的材料进行核实，并建立档案，留存不少于三年。
网络信息平台经营者可以接受信息发布者的委托，代为进行房源核验。
数量下限 · 「不少于三年」
-/
def check_c9246deba8e8_26 := floorMet 3
theorem rule_c9246deba8e8_26 (actual : Nat) : check_c9246deba8e8_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c9246deba8e8_26 2, check_c9246deba8e8_26 3, check_c9246deba8e8_26 4) = (false, true, true) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第三十八条　保障性租赁住房出租人应当以低于同地段同品质市场租赁住房的租金水平确定租赁价格，向区房屋管理部门备案，并向社会公布。列入政府定价目录的保障性租赁住房，租赁价格按照本市相关规定执行。
保障性租赁住房租金不得高于备案的租赁价格，并应当按月或者按季度收取；收取的押金不得超过一个月租金。
除承租人另有要求的，保障性租赁住房租赁期限不得少于一年。租赁期限届满，承租人符合规定条件并申请续租的，应当予以续租。
数量上限 · 「不得超过一个月」
-/
def check_c9246deba8e8_38 := ceilingMet 1
theorem rule_c9246deba8e8_38 (actual : Nat) : check_c9246deba8e8_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c9246deba8e8_38 0, check_c9246deba8e8_38 1, check_c9246deba8e8_38 2) = (true, true, false) := by decide

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文
第六条　本市坚持农村土地集体所有、维护农村土地承包权益，保障农村土地经营权向家庭农场有序流转。
市、区农业农村部门应当优化农村土地经营权流转服务体系，健全农村土地经营权公开流转平台，并做好相关政策咨询、信息发布、价格指导等工作。
镇（乡）人民政府应当按照促进家庭农场发展的原则，结合合理利用土地、农作物生长特点和保持土地经营权流转关系相对稳定等需求确定流转期限，流转期限原则上不低于三年。
市、区农业农村部门应当健全完善农村土地经营纠纷调解、仲裁体系，有效化解土地经营权流转纠纷。
数量下限 · 「不低于三年」
-/
def check_b4a32d80851a_6 := floorMet 3
theorem rule_b4a32d80851a_6 (actual : Nat) : check_b4a32d80851a_6 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b4a32d80851a_6 2, check_b4a32d80851a_6 3, check_b4a32d80851a_6 4) = (false, true, true) := by decide

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文
第十五条　从事电子商务的企业应当根据国家有关规定，对电子商务活动中的交易标的、数量、质量、价款、履行方式、违约责任等信息进行记录并保存，保存时间不得少于两年，但国家另有规定的除外。
市经济信息化行政管理部门应当推动建立第三方电子数据保存系统，提供交易信息的保存、查询等服务。
鼓励从事电子商务的企业委托第三方电子数据保存系统保存交易信息。
数量下限 · 「不得少于两年」
-/
def check_22cbefb63cac_15 := floorMet 2
theorem rule_22cbefb63cac_15 (actual : Nat) : check_22cbefb63cac_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_22cbefb63cac_15 1, check_22cbefb63cac_15 2, check_22cbefb63cac_15 3) = (false, true, true) := by decide

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文
第三十四条　研发机构、高等院校转化科技成果所获得的收入全部留归本单位。允许研发机构、高等院校按照以下标准，规定或者与科技人员约定奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，可以从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）按照本条例第十条第一项、第二项的规定，利用职务科技成果作价投资的，可以从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后，可以从开始盈利的年度起连续五年，每年从实施该项科技成果产生的营业利润中提取不低于百分之五的比例。奖励期满后依据其他法律法规应当继续给予奖励或者报酬的，从其规定。
前款第一项所称的职务科技成果转让、许可净收入，是指转让、许可收入扣除相关税费、单位维护该科技成果的费用，以及交易过程中的评估、鉴定等直接费用后的余额。
比例下限 · 「不低于百分之五」
-/
def check_b064a02fb8d5_34 := fractionMin 5 100
theorem rule_b064a02fb8d5_34 (total part : Nat) :
    check_b064a02fb8d5_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_b064a02fb8d5_34 100 4, check_b064a02fb8d5_34 100 5, check_b064a02fb8d5_34 100 6, check_b064a02fb8d5_34 0 0, check_b064a02fb8d5_34 100 101) =
    (false, true, true, false, false) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第十八条　多人共同提出相同建议、意见和投诉请求的，提倡采用书信、电子邮件、传真、电话形式；采用走访形式的，应当推选代表提出，代表不得超过五人。信访人代表应当向其他信访人如实告知信访办理意见及相关信息。
数量上限 · 「不得超过五人」
-/
def check_aed97cad5d74_18 := ceilingMet 5
theorem rule_aed97cad5d74_18 (actual : Nat) : check_aed97cad5d74_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_aed97cad5d74_18 4, check_aed97cad5d74_18 5, check_aed97cad5d74_18 6) = (true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第十二条　经营者从事线路营运，应当取得有关交通行政管理部门授予的线路经营权。区交通行政管理部门负责授予起讫站和线路走向均在本区内线路营运的线路经营权；市交通行政管理部门负责授予其他线路营运的线路经营权。
线路经营权每期不得超过八年。在线路经营权期限内，经营者不得擅自处分取得的线路经营权。
数量上限 · 「不得超过八年」
-/
def check_af824487afce_12 := ceilingMet 8
theorem rule_af824487afce_12 (actual : Nat) : check_af824487afce_12 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_af824487afce_12 7, check_af824487afce_12 8, check_af824487afce_12 9) = (true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第二十四条　公路建设项目实行质量保修制度。保修期由合同约定，但不得少于一年。
保修期内发现公路有质量问题的，施工单位应当先行维修、返工；施工单位在规定期限内不予维修、返工的，由建设单位组织维修、返工。维修、返工所需费用由责任方承担。
数量下限 · 「不得少于一年」
-/
def check_a738fb39af4d_24 := floorMet 1
theorem rule_a738fb39af4d_24 (actual : Nat) : check_a738fb39af4d_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a738fb39af4d_24 0, check_a738fb39af4d_24 1, check_a738fb39af4d_24 2) = (false, true, true) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第三十一条　市、区交通行政管理部门应当按照公路养护技术规范，定期对管辖的公路全面进行技术状况评定，技术状况评定每年不少于一次。技术状况评定结果，作为养护工程计划安排的重要依据。
市、区交通行政管理部门应当统筹编制养护工程计划，合理确定施工期限，保障养护工程按照计划实施，减少对公路通行的影响；进行省际间养护作业的，还应当与相邻省市做好沟通衔接。
市、区交通行政管理部门与公安交通管理部门应当加强管理协同。公安交通管理部门应当做好交通安全审批、现场交通秩序管理等工作。
数量下限 · 「不少于一次」
-/
def check_a738fb39af4d_31 := floorMet 1
theorem rule_a738fb39af4d_31 (actual : Nat) : check_a738fb39af4d_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a738fb39af4d_31 0, check_a738fb39af4d_31 1, check_a738fb39af4d_31 2) = (false, true, true) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十五条　违反本条例第三十六条第四款规定，在公路建筑控制区内修建建筑物、地面构筑物或者擅自实施管线工程的，由市或者区交通行政管理部门责令其限期拆除，可处以五万元以下的罚款；逾期不拆除的，由市或者区交通行政管理部门予以强制拆除，有关费用由责任方承担。
罚款上限 · 「五万元以下的罚款」
-/
def check_a738fb39af4d_65 := ceilingMet 5000000
theorem rule_a738fb39af4d_65 (actual : Nat) : check_a738fb39af4d_65 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a738fb39af4d_65 4999999, check_a738fb39af4d_65 5000000, check_a738fb39af4d_65 5000001) = (true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十六条　违反本条例第三十七条第一款规定，造成公路路面损坏、污染或者影响公路畅通的，由市或者区交通行政管理部门责令其停止违法行为，可处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_a738fb39af4d_66 := ceilingMet 500000
theorem rule_a738fb39af4d_66 (actual : Nat) : check_a738fb39af4d_66 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a738fb39af4d_66 499999, check_a738fb39af4d_66 500000, check_a738fb39af4d_66 500001) = (true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十八条　违反本条例第四十一条规定，擅自在公路上增设、改造平面交叉道口的，由市或者区交通行政管理部门责令其恢复原状，处以五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_a738fb39af4d_68 := ceilingMet 5000000
theorem rule_a738fb39af4d_68 (actual : Nat) : check_a738fb39af4d_68 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a738fb39af4d_68 4999999, check_a738fb39af4d_68 5000000, check_a738fb39af4d_68 5000001) = (true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第六十九条　违反本条例第四十三条第一款、第二款规定，擅自在公路及公路用地范围内设置标牌、广告牌等非公路标志或者利用公路交通安全设施、交通标志和行道树设置广告的，由市或者区交通行政管理部门责令其限期拆除，可处以二万元以下的罚款；逾期不拆除的，由市或者区交通行政管理部门强制拆除，有关费用由设置者承担。
罚款上限 · 「二万元以下的罚款」
-/
def check_a738fb39af4d_69 := ceilingMet 2000000
theorem rule_a738fb39af4d_69 (actual : Nat) : check_a738fb39af4d_69 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_a738fb39af4d_69 1999999, check_a738fb39af4d_69 2000000, check_a738fb39af4d_69 2000001) = (true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第七十条　违反本条例第五十六条第二款、第五十九条第一款规定，未经批准设立收费公路或者设置车辆通行费收费站的，由市交通行政管理部门责令其停止违法行为，没收违法所得，可处以违法所得三倍以下的罚款；没有违法所得的，可处以二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_a738fb39af4d_70 := ceilingMet 2000000
theorem rule_a738fb39af4d_70 (actual : Nat) : check_a738fb39af4d_70 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_a738fb39af4d_70 1999999, check_a738fb39af4d_70 2000000, check_a738fb39af4d_70 2000001) = (true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第二十二条　养犬人携带犬只外出应当遵守下列规定：
（一）为犬只挂犬牌；
（二）为犬只束牵引带，牵引带长度不得超过两米，在拥挤场合自觉收紧牵引带；
（三）为大型犬只戴嘴套；
（四）乘坐电梯或者上下楼梯的，避开高峰时间并主动避让他人；
（五）单位饲养的烈性犬只因免疫、诊疗等原因需要离开饲养场所的，将其装入犬笼；
（六）即时清除犬只排泄的粪便。
数量上限 · 「不得超过两米」
-/
def check_bd4abe27c286_22 := ceilingMet 2
theorem rule_bd4abe27c286_22 (actual : Nat) : check_bd4abe27c286_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bd4abe27c286_22 1, check_bd4abe27c286_22 2, check_bd4abe27c286_22 3) = (true, true, false) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第四十一条　违反本条例第十条规定，对犬龄满三个月的犬只未进行狂犬病免疫接种的，由动物卫生监督机构责令改正，给予警告；拒不改正的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_bd4abe27c286_41 := ceilingMet 100000
theorem rule_bd4abe27c286_41 (actual : Nat) : check_bd4abe27c286_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_bd4abe27c286_41 99999, check_bd4abe27c286_41 100000, check_bd4abe27c286_41 100001) = (true, true, false) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第八十九条　市、区人民政府应当将本级用于社会福利事业的福利彩票公益金中不低于百分之六十的资金用于支持养老服务。
鼓励自然人、法人和其他组织通过慈善捐赠等方式支持养老服务。
本市支持专业性的社会组织依法为有需要的老年人担任监护人或者提供相关服务。
比例下限 · 「不低于百分之六十」
-/
def check_47edc0560861_89 := fractionMin 60 100
theorem rule_47edc0560861_89 (total part : Nat) :
    check_47edc0560861_89 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_47edc0560861_89 100 59, check_47edc0560861_89 100 60, check_47edc0560861_89 100 61, check_47edc0560861_89 0 0, check_47edc0560861_89 100 101) =
    (false, true, true, false, false) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第一百零五条　养老服务机构或者其他组织、个人骗取补贴、补助、奖励的，由民政部门责令退回，可处以骗取补贴、补助、奖励金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_47edc0560861_105 := scaledBand 1 3
theorem rule_47edc0560861_105 (base paid : Nat) :
    check_47edc0560861_105 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_47edc0560861_105 101 100, check_47edc0560861_105 101 101, check_47edc0560861_105 101 303, check_47edc0560861_105 101 304, check_47edc0560861_105 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第十六条　成员大会或者成员代表会议每年至少召开一次，由理事会召集，理事长主持。经十分之一以上的成员或者理事会、监事会提议，应当召开成员大会或者成员代表会议。
成员大会由全体成员二分之一以上出席方可举行，成员代表会议由全体代表三分之二以上出席方可举行。
成员大会和成员代表会议对章程规定的重大事项的决议，应当由出席人数五分之四以上通过；对一般事项的决议，应当由出席人数三分之二以上通过。
比例下限 · 「十分之一以上」
-/
def check_9bb66f7a66d1_16 := fractionMin 1 10
theorem rule_9bb66f7a66d1_16 (total part : Nat) :
    check_9bb66f7a66d1_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_9bb66f7a66d1_16 10 0, check_9bb66f7a66d1_16 10 1, check_9bb66f7a66d1_16 10 2, check_9bb66f7a66d1_16 0 0, check_9bb66f7a66d1_16 10 11) =
    (false, true, true, false, false) := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第十七条　理事会是经济合作社的管理机构，依照章程规定履行下列职责：
（一）召集成员大会或者成员代表会议；
（二）执行成员大会或者成员代表会议的决议；
（三）制定并执行农村集体资产管理的规章制度；
（四）制订年度财务收支预算、决算和收益分配方案草案；
（五）负责农村集体资产的经营和日常管理工作；
（六）向成员大会或者成员代表会议作工作报告；
（七）法律、法规和章程规定的其他职责。
理事任期由章程规定，但每届任期不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_9bb66f7a66d1_17 := ceilingMet 5
theorem rule_9bb66f7a66d1_17 (actual : Nat) : check_9bb66f7a66d1_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_9bb66f7a66d1_17 4, check_9bb66f7a66d1_17 5, check_9bb66f7a66d1_17 6) = (true, true, false) := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第十八条　监事会是经济合作社的监督机构，依照章程规定履行下列职责：
（一）检查经济合作社财务；
（二）监督理事、主要管理人员执行职务的行为，对违反法律、法规、章程以及成员大会或者成员代表会议决议的理事、主要管理人员提出罢免建议；
（三）纠正理事、主要管理人员损害经济合作社利益的行为；
（四）提议召开成员大会或者成员代表会议，在理事会不召集会议时自行召集会议；
（五）向成员大会或者成员代表会议提出提案；
（六）法律、法规和章程规定的其他职责。
监事任期由章程规定，但每届任期不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_9bb66f7a66d1_18 := ceilingMet 5
theorem rule_9bb66f7a66d1_18 (actual : Nat) : check_9bb66f7a66d1_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_9bb66f7a66d1_18 4, check_9bb66f7a66d1_18 5, check_9bb66f7a66d1_18 6) = (true, true, false) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第二十二条　违反本条例规定的行为，《出版管理条例》已规定处罚的，依照《出版管理条例》处罚。
违反本条例规定的下列行为，由市出版主管部门或者区负责出版管理的部门视情节轻重给予处罚：
（一）违反本条例第十三条第一款规定，在核定的经营场所以外营业的，责令改正，处三万元以下的罚款。
（二）违反本条例第十三条第二款规定，涂改、转让、出租或者出借许可证的，责令限期改正，没收违法所得，处三万元以下的罚款；情节严重的，并处责令停业整顿或者吊销许可证。
（三）违反本条例第十四条第一款规定，通过互联网开展出版物发行业务，未按规定备案的，责令限期改正，逾期未改正的，没收违法所得，处三万元以下的罚款。
（四）违反本条例第十七条规定，从事出版物发行业务的单位和个人或者出版物交易市场，向无许可证的单位和个人批发出版物、购进出版物或者提供出版物发行经营场所的，没收出版物和违法所得，处三万元以下的罚款；情节严重的，并处责令停业整顿或者吊销许可证。
（五）违反本条例第十九条第二款规定，搭配销售或者强行推销中学小学教辅材料的，责令停止违法行为，没收违法所得，处三万元以下的罚款。
（六）违反本条例第二十条规定，展示含有禁止内容或者情形的出版物的，没收出版物和违法所得，违法经营额一万元以上的，并处违法经营额五倍以上十倍以下的罚款；违法经营额不足一万元的，可以处五万元以下的罚款；情节严重的，并处责令停业整顿或者吊销许可证。征订、附送、散发、展示含有禁止内容或者情形的出版物宣传资料或者其他宣传资料的，责令停止违法行为，予以警告，并处三万元以下罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_d51453dc2516_22 := scaledBand 5 10
theorem rule_d51453dc2516_22 (base paid : Nat) :
    check_d51453dc2516_22 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_d51453dc2516_22 101 504, check_d51453dc2516_22 101 505, check_d51453dc2516_22 101 1010, check_d51453dc2516_22 101 1011, check_d51453dc2516_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文
第二十一条　地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_46784262d050_21 := moreThanHalf
theorem rule_46784262d050_21 (total yes : Nat) :
    check_46784262d050_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_46784262d050_21 6 3, check_46784262d050_21 6 4, check_46784262d050_21 5 3, check_46784262d050_21 5 6, check_46784262d050_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文
第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及立法背景、主要制度等事项的说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的情况应当向社会通报。
数量下限 · 「不少于十五日」
-/
def check_46784262d050_38 := floorMet 15
theorem rule_46784262d050_38 (actual : Nat) : check_46784262d050_38 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_46784262d050_38 14, check_46784262d050_38 15, check_46784262d050_38 16) = (false, true, true) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文
第四十五条　常务委员会全体会议表决地方性法规草案表决稿时，有修正案的，先审议、表决修正案。
地方性法规草案表决稿及其修正案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_46784262d050_45 := moreThanHalf
theorem rule_46784262d050_45 (total yes : Nat) :
    check_46784262d050_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_46784262d050_45 6 3, check_46784262d050_45 6 4, check_46784262d050_45 5 3, check_46784262d050_45 5 6, check_46784262d050_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文
第五十三条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_46784262d050_53 := moreThanHalf
theorem rule_46784262d050_53 (total yes : Nat) :
    check_46784262d050_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_46784262d050_53 6 3, check_46784262d050_53 6 4, check_46784262d050_53 5 3, check_46784262d050_53 5 6, check_46784262d050_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第十三条　劳动合同当事人可以约定试用期。劳动合同期限不满六个月的，不得设试用期；满六个月不满一年的，试用期不得超过一个月；满一年不满三年的，试用期不得超过三个月；满三年的，试用期不得超过六个月。
劳动合同当事人仅约定试用期的，试用期不成立，该期限即为劳动合同期限。
数量上限 · 「不得超过一个月」
-/
def check_0c5515efa38c_13 := ceilingMet 1
theorem rule_0c5515efa38c_13 (actual : Nat) : check_0c5515efa38c_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0c5515efa38c_13 0, check_0c5515efa38c_13 1, check_0c5515efa38c_13 2) = (true, true, false) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第十五条　劳动合同当事人可以在劳动合同中约定保密条款或者单独签订保密协议。商业秘密进入公知状态后，保密条款、保密协议约定的内容自行失效。
对负有保守用人单位商业秘密义务的劳动者，劳动合同当事人可以就劳动者要求解除劳动合同的提前通知期在劳动合同或者保密协议中作出约定，但提前通知期不得超过六个月。在此期间，用人单位可以采取相应的脱密措施。
数量上限 · 「不得超过六个月」
-/
def check_0c5515efa38c_15 := ceilingMet 6
theorem rule_0c5515efa38c_15 (actual : Nat) : check_0c5515efa38c_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0c5515efa38c_15 5, check_0c5515efa38c_15 6, check_0c5515efa38c_15 7) = (true, true, false) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第十六条　对负有保守用人单位商业秘密义务的劳动者，劳动合同当事人可以在劳动合同或者保密协议中约定竞业限制条款，并约定在终止或者解除劳动合同后，给予劳动者经济补偿。竞业限制的范围仅限于劳动者在离开用人单位一定期限内不得自营或者为他人经营与原用人单位有竞争的业务。竞业限制的期限由劳动合同当事人约定，最长不得超过三年，但法律、行政法规另有规定的除外。
劳动合同双方当事人约定竞业限制的，不得再约定解除劳动合同的提前通知期。
竞业限制的约定不得违反法律、法规的规定。
数量上限 · 「最长不得超过三年」
-/
def check_0c5515efa38c_16 := ceilingMet 3
theorem rule_0c5515efa38c_16 (actual : Nat) : check_0c5515efa38c_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0c5515efa38c_16 2, check_0c5515efa38c_16 3, check_0c5515efa38c_16 4) = (true, true, false) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十五条　用人单位确需依法裁减人员的，应当向工会或者全体职工说明情况，听取意见。用人单位的裁员方案应当在与工会或者职工代表协商采取补救措施的基础上确定，并向劳动保障行政部门报告。
用人单位实施裁员方案，应当提前三十日通知工会和劳动者本人。
用人单位依据本条规定裁减人员，在六个月内录用人员的，应当优先录用被裁减的人员。
提前量 · 「提前三十日」
-/
def check_0c5515efa38c_35 := leadDifference 30
theorem rule_0c5515efa38c_35 (actual : Nat) : check_0c5515efa38c_35 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_0c5515efa38c_35 29, check_0c5515efa38c_35 30, check_0c5515efa38c_35 31) = (-1, 0, 1) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第四十条　应当订立劳动合同而未订立的，劳动者可以随时终止劳动关系。
应当订立劳动合同而未订立的，用人单位提出终止劳动关系，应当提前三十日通知劳动者，但劳动者具有第三十九条规定情形之一的，劳动关系应当顺延至该情形消失。
提前量 · 「提前三十日」
-/
def check_0c5515efa38c_40 := leadDifference 30
theorem rule_0c5515efa38c_40 (actual : Nat) : check_0c5515efa38c_40 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_0c5515efa38c_40 29, check_0c5515efa38c_40 30, check_0c5515efa38c_40 31) = (-1, 0, 1) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第三条　中华人民共和国年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_c4eb1675a11e_3 := floorMet 18
theorem rule_c4eb1675a11e_3 (actual : Nat) : check_c4eb1675a11e_3 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_c4eb1675a11e_3 17, check_c4eb1675a11e_3 18, check_c4eb1675a11e_3 19) = (false, true, true) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第十一条　区人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表，人口超过一百五十五万的，代表总名额不得超过四百五十名；乡镇人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表，但是，代表总名额不得超过一百六十名。代表名额基数与按人口数增加的代表数相加，即为区或者乡镇人民代表大会的代表总名额。
区人民代表大会代表的具体名额，由市人民代表大会常务委员会依照选举法确定，报全国人民代表大会常务委员会备案。乡镇人民代表大会代表的具体名额，由区人民代表大会常务委员会依照选举法确定，报市人民代表大会常务委员会备案。
区和乡镇人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法的规定重新确定。
数量上限 · 「不得超过四百五十名」
-/
def check_c4eb1675a11e_11 := ceilingMet 450
theorem rule_c4eb1675a11e_11 (actual : Nat) : check_c4eb1675a11e_11 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_c4eb1675a11e_11 449, check_c4eb1675a11e_11 450, check_c4eb1675a11e_11 451) = (true, true, false) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第四十条　选民外出或者有其他特殊原因不能参加选举，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
数量上限 · 「不得超过三人」
-/
def check_c4eb1675a11e_40 := ceilingMet 3
theorem rule_c4eb1675a11e_40 (actual : Nat) : check_c4eb1675a11e_40 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_c4eb1675a11e_40 2, check_c4eb1675a11e_40 3, check_c4eb1675a11e_40 4) = (true, true, false) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第四十四条　每次选举，选区全体选民的过半数参加投票，选举有效。所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。每一选票所选的人数，多于规定应选代表人数的作废，等于或者少于规定应选代表人数的有效。
过半数 · 「过半数」
-/
def check_c4eb1675a11e_44 := moreThanHalf
theorem rule_c4eb1675a11e_44 (total yes : Nat) :
    check_c4eb1675a11e_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c4eb1675a11e_44 6 3, check_c4eb1675a11e_44 6 4, check_c4eb1675a11e_44 5 3, check_c4eb1675a11e_44 5 6, check_c4eb1675a11e_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文
第六十一条　定点评估机构和定点护理机构违反本条例第二十二条第二款、第三款规定，有下列情形之一，进行长期护理保险费用结算的，由医疗保障部门责令改正，并可以约谈有关负责人；造成医疗保障基金损失的，责令退回，处造成损失金额一倍以上二倍以下的罚款；拒不改正或者造成严重后果的，责令定点评估机构、定点护理机构暂停负有直接责任的工作人员六个月以上一年以下涉及医疗保障基金使用的评估、护理服务：
（一）定点评估机构确定的评估等级与参保人员真实情况不符的；
（二）定点护理机构未按照规定核验参保人员身份的；
（三）定点护理机构未按照评估等级、服务项目制定服务计划的；
（四）定点护理机构未按照服务项目、标准规范、时长频次提供服务的；
（五）定点护理机构超出服务费用标准进行长期护理保险费用结算的；
（六）造成医疗保障基金损失的其他违法行为。
定点评估机构、定点护理机构以骗取医疗保障基金为目的，实施本条前款规定行为之一的，或者通过伪造、变造护理记录、病史记录、账目、电子信息，虚构服务等方式骗取医疗保障基金支出的，由医疗保障部门责令退回，处骗取金额二倍以上五倍以下的罚款；责令定点评估机构、定点护理机构暂停负有直接责任的工作人员六个月以上一年以下涉及医疗保障基金使用的评估、护理服务。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_ce5b2d44e722_61 := scaledBand 1 2
theorem rule_ce5b2d44e722_61 (base paid : Nat) :
    check_ce5b2d44e722_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ce5b2d44e722_61 101 100, check_ce5b2d44e722_61 101 101, check_ce5b2d44e722_61 101 202, check_ce5b2d44e722_61 101 203, check_ce5b2d44e722_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文
第六十二条　参保人员违反本条例第二十二条第四款规定，以骗取医疗保障基金为目的，在申请、接受长期护理保险评估、护理服务时提供虚假信息或者材料的，由医疗保障部门责令退回，并处骗取金额二倍以上五倍以下的罚款，暂停其三个月以上十二个月以下长期护理保险费用联网结算。
参保人员重复超量配药明显超出规定范围，造成医疗保障基金损失，且未发现骗取医疗保障基金支出情形的，由医疗保障部门责令改正，退回已由医疗保障基金支付的相关费用。参保人员改正后，医疗保障部门应当要求医疗保障经办机构及时恢复联网结算。参保人员垫付的医疗费用按照规定结算。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_ce5b2d44e722_62 := scaledBand 2 5
theorem rule_ce5b2d44e722_62 (base paid : Nat) :
    check_ce5b2d44e722_62 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ce5b2d44e722_62 101 201, check_ce5b2d44e722_62 101 202, check_ce5b2d44e722_62 101 505, check_ce5b2d44e722_62 101 506, check_ce5b2d44e722_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第二十三条　经营者应当在经营场所、网站、网店首页等的显著位置公示单用途卡使用范围、经营场所租赁期限、预收资金用途和管理方式、余额查询渠道、预付款退还方式以及是否在行业主管部门备案等信息。属于本规定第十三条第二款规定情形的，经营者还应当公示其与协同监管服务平台的对接情况。
经营者决定停业、歇业或者经营场所迁移的，应当提前三十日在其经营场所、网站、网店首页等的显著位置发布公告，提供经营者的有效联系方式等信息，并以电话、短信、电子邮件等形式通知记名单用途卡消费者。消费者依照国家有关规定或者合同约定，有权要求经营者继续履行提供商品或者服务的义务，或者要求退还单用途卡余额。
提前量 · 「提前三十日」
-/
def check_99fe222c87bb_23 := leadDifference 30
theorem rule_99fe222c87bb_23 (actual : Nat) : check_99fe222c87bb_23 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_99fe222c87bb_23 29, check_99fe222c87bb_23 30, check_99fe222c87bb_23 31) = (-1, 0, 1) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第三十四条　经营者违反本规定第十四条第二款第一项、第三项至第六项规定，发行单用途卡或者为消费者办理续卡的，由行政处罚实施部门按照职责责令改正，可以根据情形单处或者并处警告、没收违法所得、处违法所得一倍以上十倍以下罚款，没有违法所得的，处五十万元以下罚款。
倍数罚款 · 「一倍以上十倍以下罚款」
-/
def check_99fe222c87bb_34 := scaledBand 1 10
theorem rule_99fe222c87bb_34 (base paid : Nat) :
    check_99fe222c87bb_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_99fe222c87bb_34 101 100, check_99fe222c87bb_34 101 101, check_99fe222c87bb_34 101 1010, check_99fe222c87bb_34 101 1011, check_99fe222c87bb_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第三十五条　经营者违反本规定第十五条、第十六条第二款规定，不符合发行单用途卡的金额、折扣率、服务期限、服务次数要求的，或者未采取有关方式对预收资金进行管理和风险控制的，由行政处罚实施部门按照职责责令限期改正；逾期不改正的，处二十万元以下罚款，责令暂时停止发卡、续卡。
罚款上限 · 「二十万元以下罚款」
-/
def check_99fe222c87bb_35 := ceilingMet 20000000
theorem rule_99fe222c87bb_35 (actual : Nat) : check_99fe222c87bb_35 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_99fe222c87bb_35 19999999, check_99fe222c87bb_35 20000000, check_99fe222c87bb_35 20000001) = (true, true, false) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文
第三十八条　未纳入房屋征收范围内的执行政府规定租金标准的公有优秀历史建筑，因保护需要恢复、调整或者改变建筑的使用性质、内部设计使用功能，确需承租人搬迁并解除租赁关系的，出租人应当补偿安置承租人；补偿安置应当高于本市房屋征收补偿安置的标准。市人民政府可以根据优秀历史建筑的类型、地段和用途等因素制定补偿安置的指导性标准。具体补偿安置的数额，由出租人和承租人根据指导性标准和合理、适当的原则协商确定。协商不成的，经当事人申请，由所在区人民政府裁决。当事人对裁决不服的，可以依法向人民法院提起诉讼。
执行市场租金标准的优秀历史建筑，因保护需要恢复、调整或者改变使用性质、内部设计使用功能，致使原租赁合同无法继续履行的，其租赁关系按照原租赁合同的约定处理。无约定的，出租人应当提前三个月书面告知承租人解除租赁合同，并依法承担相应的民事责任。
优秀历史建筑恢复、调整或者改变使用性质、内部设计使用功能后，仍然用于出租的，原承租人在同等条件下享有优先承租权；用于出售的，原承租人在同等条件下享有优先购买权。
提前量 · 「提前三个月」
-/
def check_2fb566997ab1_38 := leadDifference 3
theorem rule_2fb566997ab1_38 (actual : Nat) : check_2fb566997ab1_38 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_2fb566997ab1_38 2, check_2fb566997ab1_38 3, check_2fb566997ab1_38 4) = (-1, 0, 1) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第三十一条　司法鉴定意见书出具后，发现有下列情形之一的，司法鉴定机构应当进行补正：
（一）图像、谱图、表格不清晰的；
（二）签名、盖章或者编号不符合制作要求的；
（三）文字表达有瑕疵或者错别字，但不影响司法鉴定意见的。
补正应当在原司法鉴定意见书上进行，由至少一名司法鉴定人在补正处签名。必要时，可以出具补正书。
对司法鉴定意见书进行补正，不得改变司法鉴定意见的原意。
数量下限 · 「至少一名」
-/
def check_48d2c42b3aa9_31 := floorMet 1
theorem rule_48d2c42b3aa9_31 (actual : Nat) : check_48d2c42b3aa9_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_48d2c42b3aa9_31 0, check_48d2c42b3aa9_31 1, check_48d2c42b3aa9_31 2) = (false, true, true) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第二十一条　地方金融管理部门在开展现场检查时，可以采取下列措施：
（一）进入地方金融组织及有关单位经营活动场所进行检查；
（二）询问地方金融组织及有关单位工作人员，要求其对检查事项作出说明；
（三）检查相关业务数据管理系统等；
（四）调取、查阅、复制与检查事项有关的文件资料等；
（五）法律、法规规定的其他措施。
经市地方金融监管部门负责人批准，对可能被转移、隐匿或者损毁的文件资料、电子设备等证据材料，以及相关经营活动场所、设施，可以予以查封、扣押。
地方金融管理部门开展现场检查的，执法人员不得少于二人，应当出示行政执法证件和检查通知书。地方金融管理部门可以根据监管需要聘请律师事务所、会计师事务所等第三方机构参与监督检查。
有关单位和个人应当配合检查，如实说明有关情况并提供文件资料，不得妨害、拒绝和阻碍。
数量下限 · 「不得少于二人」
-/
def check_973b23b2ff80_21 := floorMet 2
theorem rule_973b23b2ff80_21 (actual : Nat) : check_973b23b2ff80_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_973b23b2ff80_21 1, check_973b23b2ff80_21 2, check_973b23b2ff80_21 3) = (false, true, true) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第二十三条　城乡规划编制过程中，组织编制机关应当采取论证会、座谈会等方式征求专业单位和专家的意见，并根据意见对城乡规划草案予以修改完善。
城乡规划报送审批前，组织编制机关应当将城乡规划草案予以公示，并采取论证会、听证会或者其他方式，征求专家和公众意见。城乡规划草案公示时间不得少于三十日，公示的时间、地点以及意见征集方式应当在本市有关政府网站或者新闻媒体上予以公告。组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
城乡规划经批准后，组织编制机关应当在有关政府网站上对公众意见的采纳情况予以分类答复。
数量下限 · 「不得少于三十日」
-/
def check_f9563f9fdfd6_23 := floorMet 30
theorem rule_f9563f9fdfd6_23 (actual : Nat) : check_f9563f9fdfd6_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f9563f9fdfd6_23 29, check_f9563f9fdfd6_23 30, check_f9563f9fdfd6_23 31) = (false, true, true) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第三十七条　建设项目可能对相邻居住环境或者对公共利益产生影响的，规划行政管理部门应当按照规定会同建设项目所在地的街道办事处或者乡、镇人民政府进行建设工程设计方案公示，但依法不予公开的除外。建设工程设计方案公示期限不得少于十日。规划行政管理部门应当充分考虑公众的意见，并对采纳情况予以分类答复。公示和意见反馈时间不计入建设工程设计方案审核时限。
建设工程设计方案公示应当包括建设用地范围、用地面积、规划用地性质、建筑面积、容积率等规划设计指标，以及公示期限、反馈意见的期限和途径等内容。
数量下限 · 「不得少于十日」
-/
def check_f9563f9fdfd6_37 := floorMet 10
theorem rule_f9563f9fdfd6_37 (actual : Nat) : check_f9563f9fdfd6_37 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_f9563f9fdfd6_37 9, check_f9563f9fdfd6_37 10, check_f9563f9fdfd6_37 11) = (false, true, true) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第五十九条　违反本条例第四十二条第一款规定，未通知规划行政管理部门复验而擅自开工建设的，由规划行政管理部门处二千元以下的罚款。
经复验不合格擅自开工建设或者未按放样复验要求施工，并造成后果的，按照第五十八条的规定予以处罚。
罚款上限 · 「二千元以下的罚款」
-/
def check_f9563f9fdfd6_59 := ceilingMet 200000
theorem rule_f9563f9fdfd6_59 (actual : Nat) : check_f9563f9fdfd6_59 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_f9563f9fdfd6_59 199999, check_f9563f9fdfd6_59 200000, check_f9563f9fdfd6_59 200001) = (true, true, false) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第二十二条　临时占用城市道路的期限不得超过三个月。
经批准临时占用城市道路的，应当按照批准的范围、期限、用途占用，不得损坏城市道路及市政公用、交通等设施。在被占用的城市道路上堆物的，应当设置安全防围设施。
临时占用城市道路期满后，占用人应当及时恢复城市道路原状，损坏的应当修复或者赔偿。需要继续占用城市道路的，应当办理延期审批手续，并按照累进制缴纳临时占路费。
市政公用设施施工占用城市道路超过批准的掘路施工期限的，视同临时占路。
数量上限 · 「不得超过三个月」
-/
def check_228b198d9dc6_22 := ceilingMet 3
theorem rule_228b198d9dc6_22 (actual : Nat) : check_228b198d9dc6_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_228b198d9dc6_22 2, check_228b198d9dc6_22 3, check_228b198d9dc6_22 4) = (true, true, false) := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文
第三十七条　代表应当主动与原选区选民或者原选举单位和人民群众保持密切联系，宣传法律、法规、政策，可以通过走访、座谈、视察、调研、设立代表信箱或者电子邮箱等多种方式听取并反映原选区选民或者原选举单位和人民群众的意见和要求，监督本级国家机关依法履职、改进工作、解决问题，并接受人民群众监督。
代表应当参加进社区联系人民群众的活动，每年不少于两次。市、区人民代表大会常务委员会或者乡、镇人民代表大会主席团应当根据代表履职需要，做好组织安排。
代表可以参与市、区人民代表大会常务委员会和乡、镇人民代表大会的信访工作，了解、反映人民群众的意见和要求。
数量下限 · 「不少于两次」
-/
def check_862463fa6200_37 := floorMet 2
theorem rule_862463fa6200_37 (actual : Nat) : check_862463fa6200_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_862463fa6200_37 1, check_862463fa6200_37 2, check_862463fa6200_37 3) = (false, true, true) := by decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文
第五十二条　违反本办法第三十条第二款规定，重点目标管理单位未依照规定履行反恐怖主义安全防范职责的，由公安机关给予警告，并责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_aad980fae7a9_52 := ceilingMet 10000000
theorem rule_aad980fae7a9_52 (actual : Nat) : check_aad980fae7a9_52 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_aad980fae7a9_52 9999999, check_aad980fae7a9_52 10000000, check_aad980fae7a9_52 10000001) = (true, true, false) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文
第二十二条　按照《中华人民共和国土地管理法》第五十八条第一款第（一）项规定，确需使用土地，依法收回国有土地使用权的，规划资源部门应当拟订收回国有土地使用权的方案，报经原批准用地的人民政府或者有批准权的人民政府批准。规划资源部门应当将拟收回地块的坐落、四至范围、收回理由、收回日期通知土地使用权人，并在地块范围内公告，公告期不少于三十日。
依照前款规定收回国有土地使用权的，应当对土地使用权人给予适当补偿。规划资源部门应当就补偿方案与土地使用权人进行协商，协商一致的，签订补偿协议；无法达成一致意见的，由规划资源部门委托评估机构进行评估后确定补偿方案，并报经原批准用地的人民政府或者有批准权的人民政府批准后实施。
征收国有土地上房屋，同时收回国有土地使用权的，按照国有土地上房屋征收的有关规定执行。
数量下限 · 「不少于三十日」
-/
def check_0a5e96b40015_22 := floorMet 30
theorem rule_0a5e96b40015_22 (actual : Nat) : check_0a5e96b40015_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0a5e96b40015_22 29, check_0a5e96b40015_22 30, check_0a5e96b40015_22 31) = (false, true, true) := by decide

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文
第十八条　教师的医疗同当地国家公务员享受同等待遇。
对特级教师和获得国家或者上海市人民政府授予荣誉称号的教师在医疗保健方面给予照顾，具体办法由市人民政府制定。
学校应当定期组织教师进行健康检查，对年满四十五周岁的教师，每年组织一次健康检查。健康检查所需经费由教育行政部门或者办学部门予以保证。
年满周岁 · 「年满四十五周岁」
-/
def check_338df1f281c2_18 := floorMet 45
theorem rule_338df1f281c2_18 (actual : Nat) : check_338df1f281c2_18 actual = true ↔ 45 - actual = 0 :=
  floor_gap 45 actual
example : (check_338df1f281c2_18 44, check_338df1f281c2_18 45, check_338df1f281c2_18 46) = (false, true, true) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十一条　村民小组设组长一名，由村民小组会议在本组有选举权和被选举权的村民中推选或者投票选举产生，任期与村民委员会的任期相同，可以连选连任。
本组三分之一以上有选举权的村民或者户的代表联名，可以提出罢免村民小组组长的要求，并说明罢免理由。罢免村民小组组长，应当有本组三分之二以上有选举权的村民或者户的代表投票，并应当经投票的村民或者户的代表过半数通过。被提出罢免的村民小组组长有权提出申辩。
推选、选举或者罢免村民小组组长的村民小组会议由村民委员会召集。
过半数 · 「过半数」
-/
def check_0fb7a48fcc14_11 := moreThanHalf
theorem rule_0fb7a48fcc14_11 (total yes : Nat) :
    check_0fb7a48fcc14_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0fb7a48fcc14_11 6 3, check_0fb7a48fcc14_11 6 4, check_0fb7a48fcc14_11 5 3, check_0fb7a48fcc14_11 5 6, check_0fb7a48fcc14_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十三条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民并公布会议议题和议程。
提前量 · 「提前十日」
-/
def check_0fb7a48fcc14_13 := leadDifference 10
theorem rule_0fb7a48fcc14_13 (actual : Nat) : check_0fb7a48fcc14_13 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0fb7a48fcc14_13 9, check_0fb7a48fcc14_13 10, check_0fb7a48fcc14_13 11) = (-1, 0, 1) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十四条　召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加。村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，根据需要可以邀请乡、镇人民政府职能机构、驻村企业事业单位、群众团体、社会组织和非本村户籍居民等派代表列席。
比例下限 · 「三分之二以上」
-/
def check_0fb7a48fcc14_14 := fractionMin 2 3
theorem rule_0fb7a48fcc14_14 (total part : Nat) :
    check_0fb7a48fcc14_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0fb7a48fcc14_14 3 1, check_0fb7a48fcc14_14 3 2, check_0fb7a48fcc14_14 3 3, check_0fb7a48fcc14_14 0 0, check_0fb7a48fcc14_14 3 4) =
    (false, true, true, false, false) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十七条　人数较多或者居住分散的村，可以设立村民代表会议。村民代表由村民按每五至十五户推选一人，或者由各村民小组推选若干人产生。村民代表的人数不得少于三十五人。
村民代表的任期与村民委员会的任期相同，可以连选连任；推选村民代表的户或者村民小组认为村民代表不称职或者不能履职的，可以按原推选方式予以更换。任何组织和个人不得指定、委派或者随意更换村民代表。
村民代表应当向其推选户或者村民小组负责，接受村民监督，与村民保持密切联系，及时向村民传达村民代表会议的决定，动员村民遵守、执行；及时向村民委员会或者村民代表会议反映村民的意见、要求和提出建议。
数量下限 · 「不得少于三十五人」
-/
def check_0fb7a48fcc14_17 := floorMet 35
theorem rule_0fb7a48fcc14_17 (actual : Nat) : check_0fb7a48fcc14_17 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_0fb7a48fcc14_17 34, check_0fb7a48fcc14_17 35, check_0fb7a48fcc14_17 36) = (false, true, true) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十八条　村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表会议由村民委员会召集，一般每季度召开一次，必要时可以随时召开。有五分之一以上的村民代表提议，应当召集村民代表会议。村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会的村民代表会议组成人员的过半数通过。
召开村民代表会议，根据需要可以邀请驻村企业事业单位、群众团体、社会组织和非本村户籍居民等派代表列席。
村民委员会应当在村民代表会议召开十日以前通知村民代表并公布会议议题和议程。村民代表应当在会前征求村民的意见和建议，并在村民代表会议上如实反映。
过半数 · 「过半数」
-/
def check_0fb7a48fcc14_18 := moreThanHalf
theorem rule_0fb7a48fcc14_18 (total yes : Nat) :
    check_0fb7a48fcc14_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0fb7a48fcc14_18 6 3, check_0fb7a48fcc14_18 6 4, check_0fb7a48fcc14_18 5 3, check_0fb7a48fcc14_18 5 6, check_0fb7a48fcc14_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十九条　村民小组会议由村民小组组长召集，讨论决定涉及本组村民利益的事项。本组三分之一以上年满十八周岁的村民或者户的代表提议的，应当召集村民小组会议。
召开村民小组会议，应当有本组三分之二以上年满十八周岁的村民或者户的代表参加，所作决定应当经到会人员的过半数通过。
过半数 · 「过半数」
-/
def check_0fb7a48fcc14_19 := moreThanHalf
theorem rule_0fb7a48fcc14_19 (total yes : Nat) :
    check_0fb7a48fcc14_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0fb7a48fcc14_19 6 3, check_0fb7a48fcc14_19 6 4, check_0fb7a48fcc14_19 5 3, check_0fb7a48fcc14_19 5 6, check_0fb7a48fcc14_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第三十一条　村民委员会成员实行任期和离任经济责任审计，审计包括下列事项：
（一）本村财务收支情况；
（二）本村债权债务情况；
（三）政府拨付和接受社会捐赠的资金、物资管理使用情况；
（四）本村建设项目的发包管理以及公益事业建设项目招标投标情况；
（五）本村资金管理使用以及本村资源的承包、租赁、担保、出让情况，征地补偿费的使用、分配情况；
（六）法律、法规规定或者本村五分之一以上年满十八周岁的村民要求审计的其他事项。
村民委员会成员的任期和离任经济责任审计，由区人民政府农业、财政部门或者乡、镇人民政府负责组织，可以委托社会审计机构进行。审计结果应当公布，其中离任经济责任审计结果应当在下一届村民委员会选举之前公布。
年满周岁 · 「年满十八周岁」
-/
def check_0fb7a48fcc14_31 := floorMet 18
theorem rule_0fb7a48fcc14_31 (actual : Nat) : check_0fb7a48fcc14_31 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0fb7a48fcc14_31 17, check_0fb7a48fcc14_31 18, check_0fb7a48fcc14_31 19) = (false, true, true) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文
第三十条　邮政企业、快递企业应当按照有关规定，建立邮件、快件处理场所安全管理制度，落实安全防范措施，并根据国家安全机关、海关依法履行职责的需要，为其提供相应的便利条件。
邮政企业、快递企业应当按照有关规定，在邮件、快件营业场所和处理场所安装安全监控设备。安全监控设备应当保持全天二十四小时运转；监控资料保存时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_363926a23f66_30 := floorMet 30
theorem rule_363926a23f66_30 (actual : Nat) : check_363926a23f66_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_363926a23f66_30 29, check_363926a23f66_30 30, check_363926a23f66_30 31) = (false, true, true) := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文
第六十条　法定劳动年龄内的家庭成员均处于失业状况的本市居民家庭，可以向公共就业服务机构申请就业援助。公共就业服务机构经确认属实的，应当为该家庭中至少一人提供适当的就业岗位。
数量下限 · 「至少一人」
-/
def check_cec54cbf2876_60 := floorMet 1
theorem rule_cec54cbf2876_60 (actual : Nat) : check_cec54cbf2876_60 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_cec54cbf2876_60 0, check_cec54cbf2876_60 1, check_cec54cbf2876_60 2) = (false, true, true) := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文
第三十九条　连续两年有前条所列行为之一，经教育不改的，或者入伍后在新兵训练期间擅自离开部队被除名的，两年内国家机关、社会团体、企业、事业单位和个体工商户不得录用或者录取，工商行政管理部门或者其他有关部门不得为他们办理工商营业执照或者其他专业技术证书，公安机关不得为他们办理出境手续；区、县人民政府征兵办公室并可以处以同地区当年义务兵及其家属优待金平均标准两倍以上五倍以下罚款。
倍数罚款 · 「两倍以上五倍以下罚款」
-/
def check_881baf7c18cf_39 := scaledBand 2 5
theorem rule_881baf7c18cf_39 (base paid : Nat) :
    check_881baf7c18cf_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_881baf7c18cf_39 101 201, check_881baf7c18cf_39 101 202, check_881baf7c18cf_39 101 505, check_881baf7c18cf_39 101 506, check_881baf7c18cf_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文
第十四条　区教育督导机构根据本行政区域内的学校布局和在校学生规模等情况设立教育督导责任区，并为责任区内每所学校指派不少于两名的责任督学。责任督学的姓名、联系方式和督导事项应当通过政府网站等方式向社会公布。学生及其家长、教师和社会公众对学校规范办学情况的意见和建议，可以直接向责任督学反映。
数量下限 · 「不少于两名」
-/
def check_e1c0a8b502c2_14 := floorMet 2
theorem rule_e1c0a8b502c2_14 (actual : Nat) : check_e1c0a8b502c2_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e1c0a8b502c2_14 1, check_e1c0a8b502c2_14 2, check_e1c0a8b502c2_14 3) = (false, true, true) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文
第三十八条　市级电视台应当在播出电视节目时配备同步字幕，每天播放至少一次配播手语的新闻节目，并逐步扩大配播手语的节目范围。
公开出版发行的影视制品，应当具备可供选择的字幕等无障碍功能。
鼓励网络视频节目加配字幕、手语或者口述音轨。
鼓励有条件的影剧院、社区文化活动中心等单位开设无障碍电影专场，举办无障碍电影日等活动。
数量下限 · 「至少一次」
-/
def check_8ffd735b1987_38 := floorMet 1
theorem rule_8ffd735b1987_38 (actual : Nat) : check_8ffd735b1987_38 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8ffd735b1987_38 0, check_8ffd735b1987_38 1, check_8ffd735b1987_38 2) = (false, true, true) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文
第十六条　未成年人的父母或者其他监护人应当采取下列措施，防止未成年人受到交通事故的伤害：
（一）教育未成年人遵守交通法规，增强交通安全意识；
（二）携带未满四周岁的未成年人乘坐家庭乘用车，应当配备并正确使用儿童安全座椅；携带未满十二周岁的未成年人乘坐家庭乘用车的，不得安排其乘坐在副驾驶座位；不得安排未满十二周岁的未成年人乘坐摩托车后座、轻便摩托车；
（三）不得让未满十二周岁的未成年人在道路上驾驶自行车；不得让未满十六周岁的未成年人在道路上驾驶电动自行车；
（四）为乘坐电动自行车、摩托车的未成年人正确佩戴安全头盔。
未满周岁 · 「未满四周岁」
-/
def check_c997d5bb5253_16 := younger 4
theorem rule_c997d5bb5253_16 (actual : Nat) : check_c997d5bb5253_16 actual = true ↔ 0 < 4 - actual :=
  younger_gap 4 actual
example : (check_c997d5bb5253_16 3, check_c997d5bb5253_16 4, check_c997d5bb5253_16 5) = (true, false, false) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文
第十七条　未成年人的父母或者其他监护人不得使未满八周岁或者由于生理、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；不得使未满十六周岁的未成年人脱离监护单独生活。
未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的，应当委托具有照护能力的完全民事行为能力人代为照护；无正当理由的，不得委托他人代为照护。
未满周岁 · 「未满八周岁」
-/
def check_c997d5bb5253_17 := younger 8
theorem rule_c997d5bb5253_17 (actual : Nat) : check_c997d5bb5253_17 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_c997d5bb5253_17 7, check_c997d5bb5253_17 8, check_c997d5bb5253_17 9) = (true, false, false) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文
第四十一条　任何组织或者个人不得披露未成年人的个人隐私。发布、转载、传播涉及未成年人的新闻报道等信息，应当客观、审慎和适度，不得虚构、夸大、歪曲有关内容，不得违法披露未成年人的姓名、住所、单位、照片、图像以及其他可能识别未成年人身份的信息。
任何组织或者个人处理不满十四周岁未成年人个人信息的，应当依法取得未成年人的父母或者其他监护人的同意。未成年人的父母或者其他监护人应当按照最有利于未成年人的原则，充分考虑信息处理的目的、方式、范围以及未成年人的真实意愿，审慎作出决定。
未满周岁 · 「不满十四周岁」
-/
def check_c997d5bb5253_41 := younger 14
theorem rule_c997d5bb5253_41 (actual : Nat) : check_c997d5bb5253_41 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_c997d5bb5253_41 13, check_c997d5bb5253_41 14, check_c997d5bb5253_41 15) = (true, false, false) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文
第七十七条　依法履行临时监护职责的居民委员会、村民委员会或者民政部门，对临时监护的未成年人，可以采取委托亲属抚养、家庭寄养等临时生活照料方式，或者交由未成年人救助保护机构、儿童福利机构收留、抚养。
承担临时监护职责的机构和个人应当按照有关规定，做好未成年人生活照料、医疗救治和预防接种、教育、心理辅导、情感抚慰等工作，保护未成年人人身安全；必要时，可以依法向人民法院申请人身安全保护令。
需要公安机关查找未成年人父母或者其他监护人的，公安机关应当立即查找；六个月内查找不到的，应当向居民委员会、村民委员会或者民政部门提供最终查找结论，并协同开展后续处置工作。
临时监护的期限一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_c997d5bb5253_77 := ceilingMet 1
theorem rule_c997d5bb5253_77 (actual : Nat) : check_c997d5bb5253_77 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c997d5bb5253_77 0, check_c997d5bb5253_77 1, check_c997d5bb5253_77 2) = (true, true, false) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第三条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_c9dfe2428413_3 := floorMet 18
theorem rule_c9dfe2428413_3 (actual : Nat) : check_c9dfe2428413_3 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_c9dfe2428413_3 17, check_c9dfe2428413_3 18, check_c9dfe2428413_3 19) = (false, true, true) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第九条　有选举权和被选举权的村民的年龄以户籍登记的出生日期为依据。村民年满十八周岁的计算以本村的选举日为准。
村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：
（一）户籍在本村并且在本村居住的村民；
（二）户籍在本村，不在本村居住，本人表示参加选举的村民；
（三）户籍不在本村，在本村合法稳定居住一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民。
结婚后居住在配偶户籍所在村，本人户籍未迁入，申请在配偶户籍所在村参加选举的；或者对本村集体经济依法享有权益的原村民，本人申请参加选举的，经村民选举委员会确认，可以予以登记。
已登记参加选举的村民，不得再参加其他地方村民委员会的选举。
年满周岁 · 「年满十八周岁」
-/
def check_c9dfe2428413_9 := floorMet 18
theorem rule_c9dfe2428413_9 (actual : Nat) : check_c9dfe2428413_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_c9dfe2428413_9 17, check_c9dfe2428413_9 18, check_c9dfe2428413_9 19) = (false, true, true) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第十六条　登记参加选举的村民，选举期间因外出或者特殊原因不能参加投票的，可以书面委托本村有选举权的近亲属代为投票。每一登记参加选举的村民接受的委托投票不得超过三人。接受委托投票的村民不得再委托其他村民投票。
委托人或者受委托人应当在选举日五日前到村民选举委员会办理委托投票手续，村民选举委员会审核后发放委托投票证，并在选举日二日前在村民委员会和各村民小组所在地公布委托人和受委托人的名单。禁止投票现场临时委托的行为。
数量上限 · 「不得超过三人」
-/
def check_c9dfe2428413_16 := ceilingMet 3
theorem rule_c9dfe2428413_16 (actual : Nat) : check_c9dfe2428413_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_c9dfe2428413_16 2, check_c9dfe2428413_16 3, check_c9dfe2428413_16 4) = (true, true, false) := by decide

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文
第十二条　对暂不具备制定地方标准条件，又需要统一技术要求的，市有关行政管理部门、区人民政府根据经济社会发展的需要，可以参照地方标准制定程序，制定地方标准化指导性技术文件。地方标准化指导性技术文件应当报市标准化行政主管部门备案。
地方标准化指导性技术文件的内容不得涉及公民、法人或者其他组织的权利义务。
地方标准化指导性技术文件的有效期最长不超过三年。对具备制定地方标准条件的，应当及时制定地方标准。
数量上限 · 「不超过三年」
-/
def check_d4b3f4024383_12 := ceilingMet 3
theorem rule_d4b3f4024383_12 (actual : Nat) : check_d4b3f4024383_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d4b3f4024383_12 2, check_d4b3f4024383_12 3, check_d4b3f4024383_12 4) = (true, true, false) := by decide

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文
第十三条　本市水路运输经营者停业、歇业，应当提前三十日向原审批机关申报。在办理相关手续的同时，应当交回许可证和有关业务单据。
提前量 · 「提前三十日」
-/
def check_8e8be50d9280_13 := leadDifference 30
theorem rule_8e8be50d9280_13 (actual : Nat) : check_8e8be50d9280_13 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_8e8be50d9280_13 29, check_8e8be50d9280_13 30, check_8e8be50d9280_13 31) = (-1, 0, 1) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文
第四十三条　违反本条例第三十三条第二款规定，由市水务执法总队、区河道行政主管部门或者乡（镇）水利机构责令其停止违法行为，限期改正，并可处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_b15b03ef2e8b_43 := ceilingMet 1000000
theorem rule_b15b03ef2e8b_43 (actual : Nat) : check_b15b03ef2e8b_43 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b15b03ef2e8b_43 999999, check_b15b03ef2e8b_43 1000000, check_b15b03ef2e8b_43 1000001) = (true, true, false) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第七十七条　商品交易市场的经营管理者和柜台、场地的出租者违反本条例第二十七条规定，未核验场内经营者、承租者的营业执照、许可证件等资料或者未保存复印件，不能向查询场内经营者、承租者情况的消费者提供真实信息的，或者未依法公示场内经营者、承租者的名称（姓名）、经营（租赁）期限、经营项目等事项的，由市场监督管理部门责令改正，可以单处或者并处警告、没收违法所得、处违法所得一倍以上五倍以下的罚款，没有违法所得或者违法所得无法计算的，处十万元以下的罚款。法律、法规另有规定的，从其规定。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_f4f5dee5a30b_77 := scaledBand 1 5
theorem rule_f4f5dee5a30b_77 (base paid : Nat) :
    check_f4f5dee5a30b_77 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f4f5dee5a30b_77 101 100, check_f4f5dee5a30b_77 101 101, check_f4f5dee5a30b_77 101 505, check_f4f5dee5a30b_77 101 506, check_f4f5dee5a30b_77 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第七十九条　经营者有下列情形之一的，由市场监督管理部门责令改正，并可以根据情节单处或者并处警告、没收违法所得、处违法所得三倍以上五倍以下的罚款，没有违法所得或者违法所得无法计算的，处十万元以下的罚款；情节严重的，责令停业整顿。法律、法规另有规定的，从其规定。
（一）违反本条例第二十八条第二款规定，短缺商品数量或者将包装物的重量作为商品计价依据的；
（二）违反本条例第二十九条第一款规定，不能提供证明进货来源的文件资料的；
（三）违反本条例第三十七条规定，强迫消费者购买商品或者接受服务的。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_f4f5dee5a30b_79 := scaledBand 3 5
theorem rule_f4f5dee5a30b_79 (base paid : Nat) :
    check_f4f5dee5a30b_79 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_f4f5dee5a30b_79 101 302, check_f4f5dee5a30b_79 101 303, check_f4f5dee5a30b_79 101 505, check_f4f5dee5a30b_79 101 506, check_f4f5dee5a30b_79 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第二十八条　燃气企业因施工、检修等原因需要临时调整供气量、降低燃气压力或者暂停供气的，应当将作业时间和影响区域提前三日予以公告或者书面通知燃气用户；调整供气量、降低燃气压力或者暂停供气超过二十四小时，或者涉及三千户以上燃气用户的，燃气企业应当采取相应的应急保障措施，并向市或者区住房城乡建设管理部门报告。
因突发事件影响供气的，燃气企业应当采取紧急措施并及时通知燃气用户，必要时可以请燃气用户所在地的居民委员会、村民委员会或者物业服务企业协助，并同时向市或者区住房城乡建设管理部门报告。燃气企业应当采取不间断抢修措施，直至恢复正常供气。
燃气企业应当在恢复正常供气前通知燃气用户。
提前量 · 「提前三日」
-/
def check_177d5a71248a_28 := leadDifference 3
theorem rule_177d5a71248a_28 (actual : Nat) : check_177d5a71248a_28 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_177d5a71248a_28 2, check_177d5a71248a_28 3, check_177d5a71248a_28 4) = (-1, 0, 1) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第五十七条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由住房城乡建设管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）倒灌液化石油气或者倾倒液化石油气残液，或者损坏瓶体及附件的；
（二）擅自变更瓶装燃气用气场所，或者出借、借用瓶装燃气的。
罚款上限 · 「十万元以下罚款」
-/
def check_177d5a71248a_57 := ceilingMet 10000000
theorem rule_177d5a71248a_57 (actual : Nat) : check_177d5a71248a_57 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_177d5a71248a_57 9999999, check_177d5a71248a_57 10000000, check_177d5a71248a_57 10000001) = (true, true, false) := by decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文
第十六条　采供血机构对献血者每次采集血液量一般为二百毫升，最多不得超过四百毫升，两次采集间隔不少于六个月。
数量下限 · 「不少于六个月」
-/
def check_467b73f31d73_16 := floorMet 6
theorem rule_467b73f31d73_16 (actual : Nat) : check_467b73f31d73_16 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_467b73f31d73_16 5, check_467b73f31d73_16 6, check_467b73f31d73_16 7) = (false, true, true) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第三十六条　市生态环境部门可以根据国家建设项目环境影响评价名录，结合本市实际情况，制定本市建设项目环境影响评价补充名录，并向社会公开。列入国家和本市环境影响评价名录的建设项目，应当进行环境影响评价，并按照分类管理的规定报生态环境部门审批或者备案。
生态环境部门受理建设项目环境影响评价申请后，需要对环境影响评价文件进行技术评估的，可以委托相关机构进行技术评估。技术评估的时间最长不超过三十天，不计入审批期限。
已经完成环境影响评价的规划中包含的建设项目，其环境影响评价工作应当依照有关规定予以简化。
数量上限 · 「不超过三十天」
-/
def check_5065a928fc91_36 := ceilingMet 30
theorem rule_5065a928fc91_36 (actual : Nat) : check_5065a928fc91_36 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_5065a928fc91_36 29, check_5065a928fc91_36 30, check_5065a928fc91_36 31) = (true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第五十条　排污单位应当按照国家和本市的有关规定建立环境管理台账，并对台账的真实性和完整性负责，台账的保存期限不得少于五年，但法律、法规另有规定的除外。
排污单位关闭、搬迁的，应当按照规定事先向市或者区生态环境部门报告，并制定残留污染物清理和安全处置方案，对未处置的污水、有毒有害气体、工业固体废物、放射源和放射性废物及其贮存、处置的设施、场所进行安全处理。
数量下限 · 「不得少于五年」
-/
def check_5065a928fc91_50 := floorMet 5
theorem rule_5065a928fc91_50 (actual : Nat) : check_5065a928fc91_50 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_5065a928fc91_50 4, check_5065a928fc91_50 5, check_5065a928fc91_50 6) = (false, true, true) := by decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文
第十三条　特困人员，是指同时符合下列条件的本市户籍老年人、残疾人以及未满十六周岁的未成年人：
（一）无劳动能力；
（二）可支配收入低于本市最低生活保障标准，且财产符合最低生活保障家庭财产标准规定；
（三）无法定赡养、抚养、扶养义务人，或者法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力。
未满周岁 · 「未满十六周岁」
-/
def check_f63336d1b683_13 := younger 16
theorem rule_f63336d1b683_13 (actual : Nat) : check_f63336d1b683_13 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_f63336d1b683_13 15, check_f63336d1b683_13 16, check_f63336d1b683_13 17) = (true, false, false) := by decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文
第十九条　对特困人员，按照下列规定予以供养：
（一）提供基本生活条件；
（二）对生活不能自理的给予照料；
（三）全额资助其参加城乡居民基本医疗保险和相关补充医疗保障计划；
（四）对在本市医疗保险定点医疗机构就医所产生的费用，经基本医疗保险、城乡居民大病保险及补充医疗保障计划、商业保险支付后个人负担的部分，以及住院期间的护理费用，予以全额救助；
（五）办理丧葬事宜。
特困人员中的未成年人年满十六周岁后，仍在义务教育或者高中教育（含中等职业教育）阶段就读的，继续予以供养。
对完全丧失生活自理能力的特困人员，一般实行集中供养，由供养机构提供生活照料服务；有一定生活自理能力的特困人员，可以自行选择在家分散供养或者集中供养。
年满周岁 · 「年满十六周岁」
-/
def check_f63336d1b683_19 := floorMet 16
theorem rule_f63336d1b683_19 (actual : Nat) : check_f63336d1b683_19 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_f63336d1b683_19 15, check_f63336d1b683_19 16, check_f63336d1b683_19 17) = (false, true, true) := by decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文
第二十九条　临时救助以发放救助金为主，必要时，可以采取提供实物和基本生活条件等形式给予救助。
临时救助的标准按照保障申请家庭或者个人基本生活的原则确定，每人每月一般不超过本市最低生活保障标准，每次救助时间一般不超过三个月。
对符合流浪乞讨人员救助条件的个人，按照国家和本市有关规定，给予临时食宿、急病救治、协助返回等救助。
数量上限 · 「不超过三个月」
-/
def check_f63336d1b683_29 := ceilingMet 3
theorem rule_f63336d1b683_29 (actual : Nat) : check_f63336d1b683_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f63336d1b683_29 2, check_f63336d1b683_29 3, check_f63336d1b683_29 4) = (true, true, false) := by decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文
第五十四条　采取虚报、隐瞒、伪造等手段，骗取救助资金、物资或者服务的，由相关社会救助管理部门责令退回非法获取的救助资金、物资，可以处非法获取的救助款额或者物资价值一倍以上三倍以下的罚款；构成违反治安管理行为的，由公安部门依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
乡镇人民政府、街道办事处发现骗取救助资金、物资或者服务等违法行为的，在停止救助的同时，应当及时移送相关社会救助管理部门依法进行处理。
对无理取闹或者以威胁、暴力等方式干扰社会救助工作，扰乱社会救助管理部门工作秩序，构成违反治安管理行为的，由公安部门依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
对有本条第一款、第三款规定的违法情形的人员，将其有关信息纳入本市公共信用信息平台，由相关部门按照规定实施相应惩戒措施。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_f63336d1b683_54 := scaledBand 1 3
theorem rule_f63336d1b683_54 (base paid : Nat) :
    check_f63336d1b683_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f63336d1b683_54 101 100, check_f63336d1b683_54 101 101, check_f63336d1b683_54 101 303, check_f63336d1b683_54 101 304, check_f63336d1b683_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文
第十八条　社区公共文化设施应当每天向公众开放，开放时间应当与公众的工作时间、学习时间适当错开。国家法定节假日和学校寒暑假期间，应当适当延长开放时间，并增设相应的文化服务项目。社区文化活动中心每周累计开放时间不少于五十六个小时。
鼓励有条件的社区公共文化设施延长开放时间。
社区公共文化设施的开放时间、服务项目等应当向公众公示。
社区公共文化设施因维修等原因需要暂时停止开放的，应当提前七日向公众公示。
提前量 · 「提前七日」
-/
def check_4634fbdddd88_18 := leadDifference 7
theorem rule_4634fbdddd88_18 (actual : Nat) : check_4634fbdddd88_18 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_4634fbdddd88_18 6, check_4634fbdddd88_18 7, check_4634fbdddd88_18 8) = (-1, 0, 1) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第二十三条　邮政、物流寄递企业应当建立健全禁毒管理制度，配备必要的硬件设施和技术装备，提高查验技术，加强对寄递物品的验视，防止寄递毒品和非法寄递麻醉药品、精神药品、易制毒化学品。
邮政、物流寄递企业应当按照国家有关规定实行寄递实名登记制度，相关信息的保存期限不得少于一年。国家另有规定的，从其规定。
邮政、物流寄递企业对用户寄递的物品应当实行收寄验视制度，发现寄递疑似毒品或者非法寄递麻醉药品、精神药品、易制毒化学品的，应当向相关主管部门和公安机关报告。
数量下限 · 「不得少于一年」
-/
def check_65323869b786_23 := floorMet 1
theorem rule_65323869b786_23 (actual : Nat) : check_65323869b786_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_65323869b786_23 0, check_65323869b786_23 1, check_65323869b786_23 2) = (false, true, true) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第四十一条　强制隔离戒毒决定机关对解除强制隔离戒毒的人员，可以责令其接受不超过三年的社区康复。社区康复按照国家和本市有关规定实施。
乡镇人民政府、街道办事处应当完善戒毒康复措施，建立戒毒康复人员自我管理、自我教育、自我服务的机制，提高戒毒康复效果。
被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议，吸毒成瘾但未达到强制隔离戒毒情形的，现居住地或者户籍所在地公安机关可以依法责令其接受社区戒毒。
数量上限 · 「不超过三年」
-/
def check_65323869b786_41 := ceilingMet 3
theorem rule_65323869b786_41 (actual : Nat) : check_65323869b786_41 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_65323869b786_41 2, check_65323869b786_41 3, check_65323869b786_41 4) = (true, true, false) := by decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文
第六十三条　违反本条例第三十二条规定，从事粮食收购、储存及其运输和政策性粮食购销活动的经营者未按照规定建立或者保存粮食质量安全档案的，由粮食物资储备部门责令改正，给予警告；情节严重的，可以并处二十万元以下罚款。
罚款上限 · 「二十万元以下罚款」
-/
def check_184b7bdb6999_63 := ceilingMet 20000000
theorem rule_184b7bdb6999_63 (actual : Nat) : check_184b7bdb6999_63 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_184b7bdb6999_63 19999999, check_184b7bdb6999_63 20000000, check_184b7bdb6999_63 20000001) = (true, true, false) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第四十六条　精神障碍患者在精神卫生医疗机构内已经发生或者将要发生伤害自身、危害他人安全、扰乱医疗秩序的行为，精神卫生医疗机构及其医务人员在没有其他可替代措施的情况下，可以实施约束、隔离等保护性医疗措施。精神障碍患者病情稳定后，应当及时解除保护性医疗措施。实施约束、隔离等保护性医疗措施的，一般不超过二十四小时。
保护性医疗措施的决定应当由精神科执业医师作出，并在病历资料中记载和说明理由。实施保护性医疗措施应当遵循诊断标准和治疗规范，并在实施后及时告知精神障碍患者的监护人。
禁止利用约束、隔离等保护性医疗措施惩罚精神障碍患者。
数量上限 · 「不超过二十四小时」
-/
def check_fa1fa3a5574d_46 := ceilingMet 24
theorem rule_fa1fa3a5574d_46 (actual : Nat) : check_fa1fa3a5574d_46 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_fa1fa3a5574d_46 23, check_fa1fa3a5574d_46 24, check_fa1fa3a5574d_46 25) = (true, true, false) := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文
第十四条　市红色资源传承弘扬和保护利用联席会议应当遵循公开、公平、公正的原则，从专家委员会中选取相关领域专家，按照认定标准和程序进行评审，拟订列入红色资源名录的建议名单。建议名单应当向社会公示，征求公众意见，公示时间不得少于二十日。
市红色资源传承弘扬和保护利用联席会议根据专家评审意见和公示结果，提出红色资源建议名录，由市人民政府核定后公布。
红色资源认定标准由市党史研究机构会同市宣传、档案、文化旅游、退役军人事务、规划资源、房屋管理等部门和地方志机构制订，报市红色资源传承弘扬和保护利用联席会议审定。
数量下限 · 「不得少于二十日」
-/
def check_37432314a98e_14 := floorMet 20
theorem rule_37432314a98e_14 (actual : Nat) : check_37432314a98e_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_37432314a98e_14 19, check_37432314a98e_14 20, check_37432314a98e_14 21) = (false, true, true) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第十五条　建设项目绿地面积占建设项目用地总面积的配套绿化比例，应当达到下列标准：
（一）新建居住区内绿地面积占居住区用地总面积的比例不得低于百分之三十五，其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；按照规划成片改建、扩建居住区的绿地面积不得低于居住区用地总面积的百分之二十五。
（二）新建学校、医院、疗休养院所、公共文化设施，其附属绿地面积不得低于单位用地总面积的百分之三十五；其中，传染病医院还应当建设宽度不少于五十米的防护绿地。
（三）新建工业园区附属绿地总面积不得低于工业园区用地总面积的百分之二十，工业园区内各项目的具体绿地比例，由工业园区管理机构确定；工业园区外新建工业项目以及交通枢纽、仓储等项目的附属绿地，不得低于项目用地总面积的百分之二十；新建产生有毒有害气体的项目的附属绿地面积不得低于工业项目用地总面积的百分之三十，并应当建设宽度不少于五十米的防护绿地。
（四）新建地面主干道路红线内的绿地面积不得低于道路用地总面积的百分之二十；新建其他地面道路红线内的绿地面积不得低于道路用地总面积的百分之十五。
（五）新建铁路两侧防护绿地宽度按照国家有关规定执行。
（六）其他建设项目绿地面积占建设项目用地总面积的最低比例，由市绿化管理部门参照上述规定另行制定。
在历史文化风貌保护区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
本市有关管理部门在审批建设项目的计划、设计方案、建设工程规划许可证时，应当按照本条前两款的规定执行。确因条件限制而绿地面积达不到前两款规定的建设项目，规划管理部门在审批建设工程规划许可证时，应当征求绿化管理部门的意见；建设单位应当按照所缺的绿地面积向绿化管理部门缴纳绿化补建费。绿化补建费应当上缴同级财政，专款专用，由绿化管理部门在建设项目所在区范围内安排绿化建设。
比例下限 · 「不得低于百分之三十五」
-/
def check_56ed3d6c96c9_15 := fractionMin 35 100
theorem rule_56ed3d6c96c9_15 (total part : Nat) :
    check_56ed3d6c96c9_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_56ed3d6c96c9_15 100 34, check_56ed3d6c96c9_15 100 35, check_56ed3d6c96c9_15 100 36, check_56ed3d6c96c9_15 0 0, check_56ed3d6c96c9_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第十七条　本市新建公共建筑以及改建、扩建中心城内既有公共建筑的，应当对高度不超过五十米的平屋顶实施绿化，屋顶绿化面积的具体比例由市人民政府作出规定。
中心城、新城、中心镇以及独立工业区、经济开发区等城市化地区新建快速路、轨道交通、立交桥、过街天桥的桥柱和声屏障，以及道路护栏（隔离栏）、挡土墙、防汛墙、垃圾箱房等市政公用设施的，应当实施立体绿化。
本市规划、建设管理部门在审查上述建设项目的设计方案、施工图设计文件时，应当按照本条前两款的规定执行。
本市鼓励适宜立体绿化的工业建筑、居住建筑以及本条第一款以外的公共建筑等其他建筑，实施多种形式的立体绿化。
本市应当制定立体绿化扶持政策，对发展立体绿化予以支持。
数量上限 · 「不超过五十米」
-/
def check_56ed3d6c96c9_17 := ceilingMet 50
theorem rule_56ed3d6c96c9_17 (actual : Nat) : check_56ed3d6c96c9_17 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_56ed3d6c96c9_17 49, check_56ed3d6c96c9_17 50, check_56ed3d6c96c9_17 51) = (true, true, false) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文
第四十四条　企业按照职工工资总额的百分之一点五足额提取职业教育培训经费；从业人员技能要求高、实训耗材多、培训任务重、经济效益较好的企业可以按照百分之二点五提取，列入成本开支。企业发生的职工教育经费支出，不超过工资薪金总额百分之八的部分，可以在计算企业所得税应纳税所得额时扣除；超过部分，可以在以后纳税年度结转扣除。
职业教育培训经费必须专款专用，用于一线职工职业教育培训的比例不低于百分之六十。
企业应当向职工代表大会（职工大会）或者工会报告职业教育培训经费的提取和使用情况并定期公布，接受财务主管部门、企业职工代表大会（职工大会）、工会的检查监督。
比例下限 · 「不低于百分之六十」
-/
def check_e2b9ecad8a81_44 := fractionMin 60 100
theorem rule_e2b9ecad8a81_44 (total part : Nat) :
    check_e2b9ecad8a81_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_e2b9ecad8a81_44 100 59, check_e2b9ecad8a81_44 100 60, check_e2b9ecad8a81_44 100 61, check_e2b9ecad8a81_44 0 0, check_e2b9ecad8a81_44 100 101) =
    (false, true, true, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第十五条　企事业单位的职工可以当选为职工代表。
职工代表由职工民主选举产生，实行常任制，可以连选连任，任期与职工代表大会届期相同。
选举职工代表一般以分公司（厂）、分院（校）、部门、班组、科室等为选区。选举应当有选区全体职工三分之二以上参加，候选人获得选区全体职工半数以上赞成票方可当选。选举结果应当公布。
比例下限 · 「半数以上」
-/
def check_2e3e8cbd58a1_15 := fractionMin 1 2
theorem rule_2e3e8cbd58a1_15 (total part : Nat) :
    check_2e3e8cbd58a1_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2e3e8cbd58a1_15 2 0, check_2e3e8cbd58a1_15 2 1, check_2e3e8cbd58a1_15 2 2, check_2e3e8cbd58a1_15 0 0, check_2e3e8cbd58a1_15 2 3) =
    (false, true, true, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第十六条　职工代表的构成应当以一线职工为主体，中、高层管理人员不超过百分之二十，但跨地区、跨行业的大型集团型企业的比例可以适当提高。女职工代表比例一般与本单位女职工人数所占比例相适应。
教育、科技、文化、卫生等领域的企事业单位，职工代表应当以直接从事专业技术工作的人员为主体。
比例上限 · 「不超过百分之二十」
-/
def check_2e3e8cbd58a1_16 := fractionMax 20 100
theorem rule_2e3e8cbd58a1_16 (total part : Nat) :
    check_2e3e8cbd58a1_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 20 * total = 0 :=
  fraction_max_excess 20 100 total part
example : (check_2e3e8cbd58a1_16 100 19, check_2e3e8cbd58a1_16 100 20, check_2e3e8cbd58a1_16 100 21, check_2e3e8cbd58a1_16 0 0, check_2e3e8cbd58a1_16 100 101) =
    (true, true, false, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第十九条　职工代表出现缺额时，应当由原选区依照规定的民主程序及时补选。选举结果应当公布。
职工代表因无故不履行或者无法履行代表职责而被撤免的，应当经原选区全体职工半数以上同意。
比例下限 · 「半数以上」
-/
def check_2e3e8cbd58a1_19 := fractionMin 1 2
theorem rule_2e3e8cbd58a1_19 (total part : Nat) :
    check_2e3e8cbd58a1_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2e3e8cbd58a1_19 2 0, check_2e3e8cbd58a1_19 2 1, check_2e3e8cbd58a1_19 2 2, check_2e3e8cbd58a1_19 0 0, check_2e3e8cbd58a1_19 2 3) =
    (false, true, true, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第二十一条　企事业单位职工代表大会的职工代表名额，按照下列规定确定：
（一）职工人数在一百人至三千人的，职工代表名额以三十名为基数，职工人数每增加一百人，职工代表名额增加不得少于五名；
（二）职工人数在三千人以上的，职工代表名额不得少于一百七十五名；
（三）职工人数不足一百人，实行职工代表大会制度的，职工代表名额不得少于三十名。
职工代表大会可以根据需要设置列席代表。列席代表无表决权和选举权。
数量下限 · 「不得少于五名」
-/
def check_2e3e8cbd58a1_21 := floorMet 5
theorem rule_2e3e8cbd58a1_21 (actual : Nat) : check_2e3e8cbd58a1_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_2e3e8cbd58a1_21 4, check_2e3e8cbd58a1_21 5, check_2e3e8cbd58a1_21 6) = (false, true, true) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第二十二条　职工代表大会每届任期为三年至五年。职工代表大会因故需要延期换届的，延期时间不得超过一年。
职工代表大会每年至少召开一次会议。企事业单位、工会或者三分之一以上职工代表提议，可以召开职工代表大会。
数量上限 · 「不得超过一年」
-/
def check_2e3e8cbd58a1_22 := ceilingMet 1
theorem rule_2e3e8cbd58a1_22 (actual : Nat) : check_2e3e8cbd58a1_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2e3e8cbd58a1_22 0, check_2e3e8cbd58a1_22 1, check_2e3e8cbd58a1_22 2) = (true, true, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第二十三条　职工代表大会选举产生的主席团主持会议，处理大会期间有关重大问题。
职工代表人数在三十人至一百人的，主席团可以设三至五人；职工代表人数在一百人以上的，主席团人数不得少于七人。主席团成员中，一线职工代表的比例不得少于百分之五十。
职工人数在三十人以下的，可以选举大会执行主席一人，主持召开职工大会。
数量下限 · 「不得少于七人」
-/
def check_2e3e8cbd58a1_23 := floorMet 7
theorem rule_2e3e8cbd58a1_23 (actual : Nat) : check_2e3e8cbd58a1_23 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_2e3e8cbd58a1_23 6, check_2e3e8cbd58a1_23 7, check_2e3e8cbd58a1_23 8) = (false, true, true) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第二十八条　职工代表大会须有全体职工代表三分之二以上出席，方可召开。
比例下限 · 「三分之二以上」
-/
def check_2e3e8cbd58a1_28 := fractionMin 2 3
theorem rule_2e3e8cbd58a1_28 (total part : Nat) :
    check_2e3e8cbd58a1_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_2e3e8cbd58a1_28 3 1, check_2e3e8cbd58a1_28 3 2, check_2e3e8cbd58a1_28 3 3, check_2e3e8cbd58a1_28 0 0, check_2e3e8cbd58a1_28 3 4) =
    (false, true, true, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第三十一条　职工代表大会审议通过事项，应采取无记名投票方式，并须获得全体职工代表半数以上赞成票方可通过。
比例下限 · 「半数以上」
-/
def check_2e3e8cbd58a1_31 := fractionMin 1 2
theorem rule_2e3e8cbd58a1_31 (total part : Nat) :
    check_2e3e8cbd58a1_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2e3e8cbd58a1_31 2 0, check_2e3e8cbd58a1_31 2 1, check_2e3e8cbd58a1_31 2 2, check_2e3e8cbd58a1_31 0 0, check_2e3e8cbd58a1_31 2 3) =
    (false, true, true, false, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第四十一条　区域性、行业性职工代表大会的职工代表人数和构成，由区域、行业工会与区域、行业内企业协商确定，并根据实际设立选区，组织职工按比例民主选举产生职工代表。
区域性、行业性职工代表大会的职工代表总数不得少于三十人，其中企业经营管理者不得超过百分之三十，一线职工不得少于百分之五十。
数量下限 · 「不得少于三十人」
-/
def check_2e3e8cbd58a1_41 := floorMet 30
theorem rule_2e3e8cbd58a1_41 (actual : Nat) : check_2e3e8cbd58a1_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2e3e8cbd58a1_41 29, check_2e3e8cbd58a1_41 30, check_2e3e8cbd58a1_41 31) = (false, true, true) := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十一条　违反本条例第八条规定，使用非法定计量单位的，责令其改正；属出版物的，责令其停止销售，并可处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_65e3201e740e_31 := ceilingMet 100000
theorem rule_65e3201e740e_31 (actual : Nat) : check_65e3201e740e_31 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_65e3201e740e_31 99999, check_65e3201e740e_31 100000, check_65e3201e740e_31 100001) = (true, true, false) := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十二条　违反本条例第十三条第一款、第十六条规定，应当进行强制检定的计量器具，未按照规定申请强制检定以及经强制检定不合格继续使用的，责令其停止使用，并可处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_65e3201e740e_32 := ceilingMet 100000
theorem rule_65e3201e740e_32 (actual : Nat) : check_65e3201e740e_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_65e3201e740e_32 99999, check_65e3201e740e_32 100000, check_65e3201e740e_32 100001) = (true, true, false) := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十四条　违反本条例第十九条规定，计量器具的配备和使用不符合国家和本市规定的，责令其停止使用，限期改正；逾期不改正的，处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_65e3201e740e_34 := ceilingMet 500000
theorem rule_65e3201e740e_34 (actual : Nat) : check_65e3201e740e_34 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_65e3201e740e_34 499999, check_65e3201e740e_34 500000, check_65e3201e740e_34 500001) = (true, true, false) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第五十一条　违反本条例第四十条第一款规定，修建妨碍行车瞭望的建筑物、构筑物的，由市交通行政管理部门责令限期改正；种植妨碍行车瞭望的树木的，由市交通行政管理部门责令限期修剪或者迁移。
违反第四十条第二款规定，向轨道交通轨道、高架或者隧道内抛掷杂物的，由市交通行政管理部门予以警告，并可处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_a0188ff8101d_51 := ceilingMet 50000
theorem rule_a0188ff8101d_51 (actual : Nat) : check_a0188ff8101d_51 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_a0188ff8101d_51 49999, check_a0188ff8101d_51 50000, check_a0188ff8101d_51 50001) = (true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第二十二条　尚未注册登记的机动车，因提取车辆、申请注册登记需要临时上道路行驶的，应当取得公安机关核发的临时行驶车号牌。
公安机关根据前款规定核发临时行驶车号牌，不得超过两次；每张临时行驶车号牌的有效期限不得超过十五日。
数量上限 · 「不得超过两次」
-/
def check_6554fedcb342_22 := ceilingMet 2
theorem rule_6554fedcb342_22 (actual : Nat) : check_6554fedcb342_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6554fedcb342_22 1, check_6554fedcb342_22 2, check_6554fedcb342_22 3) = (true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第三十四条　驾驶机动车上道路行驶，不得有下列行为：
（一）同方向有两条以上机动车道的道路未设置限速标志、标线的，在城市道路（城市快速路除外）上的最高行驶速度超过每小时六十公里，在公路（高速公路除外）上的最高行驶速度超过每小时八十公里；
（二）一次连续变换两条车道；
（三）机动车驾驶人未使用安全带；
（四）在高速公路上行驶时，超过座位数搭载乘客；
（五）安排未满十二周岁未成年人乘坐副驾驶座位；
（六）驾驶家庭乘用车携带未满四周岁的未成年人时，未配备或者未正确使用儿童安全座椅；
（七）拨打接听手持电话、浏览电子设备等妨碍安全驾驶的行为；
（八）道路交通安全法律、法规规定的其他禁止行为。
未满周岁 · 「未满十二周岁」
-/
def check_6554fedcb342_34 := younger 12
theorem rule_6554fedcb342_34 (actual : Nat) : check_6554fedcb342_34 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_6554fedcb342_34 11, check_6554fedcb342_34 12, check_6554fedcb342_34 13) = (true, false, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第五十九条　机关、企业、事业单位、社会组织应当加强对所属车辆和驾驶人的交通安全管理，并履行下列义务：
（一）组织制定本单位的交通安全制度，落实交通安全责任制目标，开展职工交通安全宣传教育活动；
（二）定期进行车辆安全检查，及时排除车辆故障，保障车辆安全性能，制止不符合运行安全技术条件的车辆上道路行驶；
（三）建立对所属车辆驾驶人的交通安全教育学习制度，督促车辆驾驶人遵守道路交通安全法律、法规以及相关规定；专业运输单位和机动车较多的非专业运输单位，每月应当对所属驾驶人开展不少于一次的交通安全教育；
（四）专业运输单位和车辆较多的非专业运输单位应当配备交通安全专职人员，并加强车辆营运安全管理和营运场所秩序管理；
（五）法律、法规规定的其他交通安全管理义务。
客运车辆、危险化学品运输车辆和专门为工程建设服务的车辆应当按照有关规定安装、使用符合国家标准的行驶记录仪、车载卫星定位终端或者转向可视系统，并接入相关政府部门的动态监控系统。
运输建筑垃圾、工程渣土的车辆应当按照核定的路线、时间运输建筑垃圾、工程渣土。
公安机关应当对机关、企业、事业单位、社会组织所属车辆和驾驶人交通安全管理加强指导和宣传。交通行政管理部门应当对专业运输单位安全运输加强监督管理。市交通行政管理部门、市公安机关应当建立信息交换机制，共享营运车辆、营运驾驶员及其交通安全违法、事故责任承担情况等信息。
数量下限 · 「不少于一次」
-/
def check_6554fedcb342_59 := floorMet 1
theorem rule_6554fedcb342_59 (actual : Nat) : check_6554fedcb342_59 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6554fedcb342_59 0, check_6554fedcb342_59 1, check_6554fedcb342_59 2) = (false, true, true) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第六条　企业职工一方与企业就劳动关系有关事项进行集体协商，应当按照本条例规定的程序产生各自的协商代表和首席代表。协商代表具体人数由双方协商确定，但每方协商代表人数不得少于三人，企业一方的协商代表不得多于职工一方的协商代表。
数量下限 · 「不得少于三人」
-/
def check_1a6e6038a7bd_6 := floorMet 3
theorem rule_1a6e6038a7bd_6 (actual : Nat) : check_1a6e6038a7bd_6 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_1a6e6038a7bd_6 2, check_1a6e6038a7bd_6 3, check_1a6e6038a7bd_6 4) = (false, true, true) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第七条　已经建立工会的企业，职工一方的协商代表由本企业工会选派，建立女职工委员会的，应当有女性协商代表。首席代表由工会主要负责人担任。
尚未建立工会的企业，职工一方的协商代表由上级工会指导职工民主推荐，并经本企业半数以上职工同意，首席代表由协商代表民主推荐产生。
企业一方的协商代表由企业法定代表人指派，首席代表由法定代表人或者其书面委托的人担任。
集体协商双方根据实际需要可以聘请本企业以外的专业人员担任本方协商代表，但其人数不得超过本方协商代表人数的三分之一。
集体协商双方可以更换本方的协商代表。更换协商代表，应当遵守本条例规定的代表产生程序。
比例下限 · 「半数以上」
-/
def check_1a6e6038a7bd_7 := fractionMin 1 2
theorem rule_1a6e6038a7bd_7 (total part : Nat) :
    check_1a6e6038a7bd_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_1a6e6038a7bd_7 2 0, check_1a6e6038a7bd_7 2 1, check_1a6e6038a7bd_7 2 2, check_1a6e6038a7bd_7 0 0, check_1a6e6038a7bd_7 2 3) =
    (false, true, true, false, false) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第十条　本企业产生的协商代表在工作时间内参加集体协商，以及在履职期限内利用不超过三个工作日的工作时间，从事搜集与集体协商有关资料等活动，视为提供了正常劳动，工资及各项福利不受影响。
职工一方的协商代表在履行代表职责期间，企业无正当理由不得变更其工作岗位。
数量上限 · 「不超过三个工作日」
-/
def check_1a6e6038a7bd_10 := ceilingMet 3
theorem rule_1a6e6038a7bd_10 (actual : Nat) : check_1a6e6038a7bd_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1a6e6038a7bd_10 2, check_1a6e6038a7bd_10 3, check_1a6e6038a7bd_10 4) = (true, true, false) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第二十二条　驾驶电动自行车、残疾人机动（电动）轮椅车上道路行驶，除遵守本条例第二十一条规定外，还应当遵守下列规定：
（一）驾驶人年满十六周岁；
（二）不得超过国家规定的最高时速；
（三）在夜间或者遇有雾、雨、雪、沙尘、冰雹等低能见度情况下行驶时，开启照明装置；
（四）不得连续多次、长时间鸣喇叭；
（五）电动自行车驾驶人和乘坐人员佩戴安全头盔；
（六）非下肢残疾人员不得驾驶残疾人机动（电动）轮椅车。
年满周岁 · 「年满十六周岁」
-/
def check_6ce655c35f24_22 := floorMet 16
theorem rule_6ce655c35f24_22 (actual : Nat) : check_6ce655c35f24_22 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_6ce655c35f24_22 15, check_6ce655c35f24_22 16, check_6ce655c35f24_22 17) = (false, true, true) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第三十四条　提供食品和食用农产品贮存、运输服务的经营者，应当依法查验食品生产经营者的许可证件、营业执照或者身份证件、食品和食用农产品检验或者检疫合格证明等文件，留存其复印件，并做好食品和食用农产品进出库记录、运输记录。相关文件复印件和记录的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年；食用农产品相关文件复印件和记录的保存期限不得少于六个月。
贮存、运输、陈列有特殊温度、湿度控制要求的食品和食用农产品，应当进行全程温度、湿度监控，并做好监控记录，符合保证食品和食用农产品安全所需的温度、湿度等特殊要求。监控记录保存期限不得少于二年。
数量下限 · 「不得少于六个月」
-/
def check_aabc3adf7d85_34 := floorMet 6
theorem rule_aabc3adf7d85_34 (actual : Nat) : check_aabc3adf7d85_34 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_aabc3adf7d85_34 5, check_aabc3adf7d85_34 6, check_aabc3adf7d85_34 7) = (false, true, true) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第三十六条　食用农产品批发交易市场、大型超市卖场、中央厨房、集体用餐配送单位应当配备检验设备和检验人员或者委托有资质的食品检验机构，按照国家和本市有关规定，对入场销售或者采购的食品、食用农产品进行抽样检验；发现不符合食品安全标准的，应当立即采取控制措施，并向所在地的区市场监督管理部门报告。
前款规定的抽样检验应当做好记录，记录的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年；食用农产品相关记录的保存期限不得少于六个月。
鼓励标准化菜市场配备食品快速检验设备和检验人员，为消费者提供检验服务。
数量下限 · 「不得少于二年」
-/
def check_aabc3adf7d85_36 := floorMet 2
theorem rule_aabc3adf7d85_36 (actual : Nat) : check_aabc3adf7d85_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_aabc3adf7d85_36 1, check_aabc3adf7d85_36 2, check_aabc3adf7d85_36 3) = (false, true, true) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第六十七条　食品摊贩应当保留载有所采购的食品、食品添加剂、食品相关产品的票据凭证。票据凭证保存期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_aabc3adf7d85_67 := floorMet 30
theorem rule_aabc3adf7d85_67 (actual : Nat) : check_aabc3adf7d85_67 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_aabc3adf7d85_67 29, check_aabc3adf7d85_67 30, check_aabc3adf7d85_67 31) = (false, true, true) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零二条　违反本条例第五十四条第一款规定，网络食品经营者未按照规定在自建交易网站首页或者网络食品交易第三方平台经营活动主页面的醒目位置，公示其从业人员健康证明、食品安全量化分级管理等信息的，由市场监督管理部门责令限期改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_aabc3adf7d85_102 := ceilingMet 1000000
theorem rule_aabc3adf7d85_102 (actual : Nat) : check_aabc3adf7d85_102 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_aabc3adf7d85_102 999999, check_aabc3adf7d85_102 1000000, check_aabc3adf7d85_102 1000001) = (true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零四条　违反本条例第六十条第三款规定，食品生产加工小作坊未取得准许生产证或者超出准许生产的食品品种范围，从事食品生产加工活动的，由市场监督管理部门没收违法所得、违法生产加工的食品和用于违法生产加工的工具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
明知从事前款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由市场监督管理部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款。
违反本条例第六十一条规定，食品生产加工小作坊生产活动不符合要求的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销准许生产证。
违反本条例第六十二条、第六十三条第一款规定，食品生产加工小作坊未遵守有关进货、销售记录及其保存期限要求，食品包装和标签要求等规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_aabc3adf7d85_104 := scaledBand 10 20
theorem rule_aabc3adf7d85_104 (base paid : Nat) :
    check_aabc3adf7d85_104 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_aabc3adf7d85_104 101 1009, check_aabc3adf7d85_104 101 1010, check_aabc3adf7d85_104 101 2020, check_aabc3adf7d85_104 101 2021, check_aabc3adf7d85_104 0 0) =
    (false, true, true, false, false) := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文
第四十一条　除可能影响国家安全、国家利益和重大社会公共利益的情形外，临港新片区内符合条件的高等院校、科研机构可以将本单位利用财政性资金形成的或者接受企业、其他社会组织委托形成的归单位所有的职务科技成果所有权赋予成果完成人（团队），或者赋予科研人员不低于十年的职务科技成果长期使用权。
数量下限 · 「不低于十年」
-/
def check_cfdad18b2283_41 := floorMet 10
theorem rule_cfdad18b2283_41 (actual : Nat) : check_cfdad18b2283_41 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_cfdad18b2283_41 9, check_cfdad18b2283_41 10, check_cfdad18b2283_41 11) = (false, true, true) := by decide

end LocalLaw.Supplement
