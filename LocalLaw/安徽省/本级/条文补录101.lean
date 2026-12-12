import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文
第十五条　鼓励、支持企业加大研发投入，企业开发新技术、新产品、新工艺或者从事核心技术、关键技术和公共技术研究的，按照国家规定享受研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免等税收优惠。
由财政资金支持形成的，不涉及国防、国家安全、国家利益和重大社会公共利益的科技成果使用权、处置权和收益权归项目承担单位，处置收益全部留归单位；政府设立的研发机构、高等院校的科技成果转化收益用于奖励科研负责人、骨干技术人员和团队的比例应当不低于百分之七十。
完善国有企业创新考核激励制度，加大科技创新指标权重，国有企业在技术创新和研发机构建设等方面投入在经营业绩考核中视同利润。
支持企业构建产品研发创新体系，推广创新方法，培训创新人才，提升创新能力。
比例下限 · 「不低于百分之七十」
-/
def check_409956503a72_15 := fractionMin 70 100
theorem rule_409956503a72_15 (total part : Nat) :
    check_409956503a72_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_409956503a72_15 100 69, check_409956503a72_15 100 70, check_409956503a72_15 100 71, check_409956503a72_15 0 0, check_409956503a72_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第二十八条　管理专利工作的部门处理专利侵权纠纷，应当自立案之日起三个月内作出处理决定。案件特别复杂，需要延长期限的，经管理专利工作的部门负责人批准可以适当延长，但最多不超过一个月。
案件处理过程中的公告、鉴定、中止等时间不计入前款所述案件办理期限。
数量上限 · 「不超过一个月」
-/
def check_f5980266d9bc_28 := ceilingMet 1
theorem rule_f5980266d9bc_28 (actual : Nat) : check_f5980266d9bc_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f5980266d9bc_28 0, check_f5980266d9bc_28 1, check_f5980266d9bc_28 2) = (true, true, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第三十三条　管理专利工作的部门查处假冒专利案件，应当自立案之日起一个月内依法作出处理决定。案件特别复杂，需要延长期限的，经管理专利工作的部门负责人批准可以适当延长，但最多不超过十五日。
案件处理过程中听证、公告等时间不计入前款所述案件办理期限。
涉外案件的处理期限，按照国家有关规定执行。
数量上限 · 「不超过十五日」
-/
def check_f5980266d9bc_33 := ceilingMet 15
theorem rule_f5980266d9bc_33 (actual : Nat) : check_f5980266d9bc_33 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_f5980266d9bc_33 14, check_f5980266d9bc_33 15, check_f5980266d9bc_33 16) = (true, true, false) := by decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文
第十一条　政府举办的综合医院、妇幼保健机构和社区卫生服务中心、乡镇卫生院、有条件的专科医院，应当设置中医药科室。县级以上公立综合医院中医床位占标准床位的比例应当不低于百分之五。
县级以上人民政府应当加强基层中医药服务能力建设，社区卫生服务中心和乡镇卫生院应当配备中医类别医师；社区卫生服务站以及有条件的村卫生室应当合理配备中医药专业技术人员。
比例下限 · 「不低于百分之五」
-/
def check_bf5cddcf6d71_11 := fractionMin 5 100
theorem rule_bf5cddcf6d71_11 (total part : Nat) :
    check_bf5cddcf6d71_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_bf5cddcf6d71_11 100 4, check_bf5cddcf6d71_11 100 5, check_bf5cddcf6d71_11 100 6, check_bf5cddcf6d71_11 0 0, check_bf5cddcf6d71_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文
第十八条　从事中医医疗活动的人员应当依法通过中医医师资格考试取得中医医师资格，并进行执业注册。
以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经省人民政府中医药主管部门组织实践技能和效果考核合格后，即可取得中医医师资格，并可在注册的执业范围内，以个人开业的方式或者在医疗机构内从事中医医疗活动。
数量下限 · 「至少两名」
-/
def check_bf5cddcf6d71_18 := floorMet 2
theorem rule_bf5cddcf6d71_18 (actual : Nat) : check_bf5cddcf6d71_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bf5cddcf6d71_18 1, check_bf5cddcf6d71_18 2, check_bf5cddcf6d71_18 3) = (false, true, true) := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文
第七条　乡镇人民代表大会会议每年一般举行两次。每年的第一次会议，应当不迟于三月底举行。乡镇人民代表大会会期不少于一天；有选举事项时，会期适当增加。
经过五分之一代表提议，可以临时召集人民代表大会会议。
乡镇人民代表大会会议，必须有三分之二以上代表出席，始得举行。
数量下限 · 「不少于一天」
-/
def check_c2c6ff74b783_7 := floorMet 1
theorem rule_c2c6ff74b783_7 (actual : Nat) : check_c2c6ff74b783_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c2c6ff74b783_7 0, check_c2c6ff74b783_7 1, check_c2c6ff74b783_7 2) = (false, true, true) := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文
第十一条　乡镇人民代表大会进行选举和通过决议，必须以全体代表的过半数通过。乡镇人民代表大会通过的决议应报上一级人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_c2c6ff74b783_11 := moreThanHalf
theorem rule_c2c6ff74b783_11 (total yes : Nat) :
    check_c2c6ff74b783_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2c6ff74b783_11 6 3, check_c2c6ff74b783_11 6 4, check_c2c6ff74b783_11 5 3, check_c2c6ff74b783_11 5 6, check_c2c6ff74b783_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文
第十九条　 乡镇人民代表大会闭会期间，主席团每三个月至少举行一次会议；主席团会议的决定须经主席团成员的过半数通过。
根据工作需要，乡长、副乡长，镇长、副镇长和有关负责人列席主席团会议。
过半数 · 「过半数」
-/
def check_c2c6ff74b783_19 := moreThanHalf
theorem rule_c2c6ff74b783_19 (total yes : Nat) :
    check_c2c6ff74b783_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2c6ff74b783_19 6 3, check_c2c6ff74b783_19 6 4, check_c2c6ff74b783_19 5 3, check_c2c6ff74b783_19 5 6, check_c2c6ff74b783_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文
第三十四条　乡镇人民代表大会代表，可以向本级人民代表大会书面提出辞职，经人民代表大会过半数的代表通过。接受辞职的，由人民代表大会予以公告。
乡镇人民代表大会主席、副主席，辞去代表职务的请求被接受的，其主席、副主席的职务相应终止，由主席团予以公告。
过半数 · 「过半数」
-/
def check_c2c6ff74b783_34 := moreThanHalf
theorem rule_c2c6ff74b783_34 (total yes : Nat) :
    check_c2c6ff74b783_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2c6ff74b783_34 6 3, check_c2c6ff74b783_34 6 4, check_c2c6ff74b783_34 5 3, check_c2c6ff74b783_34 5 6, check_c2c6ff74b783_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文
第四十三条　罢免乡镇人民代表大会代表，须经原选区过半数的选民通过。乡镇人民代表大会代表的职务被罢免的，由人民代表大会予以公告。
过半数 · 「过半数」
-/
def check_c2c6ff74b783_43 := moreThanHalf
theorem rule_c2c6ff74b783_43 (total yes : Nat) :
    check_c2c6ff74b783_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2c6ff74b783_43 6 3, check_c2c6ff74b783_43 6 4, check_c2c6ff74b783_43 5 3, check_c2c6ff74b783_43 5 6, check_c2c6ff74b783_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文
第三条　年满十八周岁具有完全民事行为能力的中国公民，依照本办法可以自愿申请旁听省人大及其常委会会议。依法被限制人身自由和剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_0d81353fb96d_3 := floorMet 18
theorem rule_0d81353fb96d_3 (actual : Nat) : check_0d81353fb96d_3 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0d81353fb96d_3 17, check_0d81353fb96d_3 18, check_0d81353fb96d_3 19) = (false, true, true) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第十六条　法规草案修改稿经各代表团审议后，法制委员会根据审议的意见进行修改，提出法规草案审议结果的报告和表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f6f074ff7291_16 := moreThanHalf
theorem rule_f6f074ff7291_16 (total yes : Nat) :
    check_f6f074ff7291_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f6f074ff7291_16 6 3, check_f6f074ff7291_16 6 4, check_f6f074ff7291_16 5 3, check_f6f074ff7291_16 5 6, check_f6f074ff7291_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等，在安徽人大网或者其他媒体向社会公布，征求意见；涉及群众利益、社会普遍关注的重要法规草案，还应当同时在《安徽日报》向社会公布。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_f6f074ff7291_40 := floorMet 30
theorem rule_f6f074ff7291_40 (actual : Nat) : check_f6f074ff7291_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f6f074ff7291_40 29, check_f6f074ff7291_40 30, check_f6f074ff7291_40 31) = (false, true, true) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第四十六条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_f6f074ff7291_46 := moreThanHalf
theorem rule_f6f074ff7291_46 (total yes : Nat) :
    check_f6f074ff7291_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f6f074ff7291_46 6 3, check_f6f074ff7291_46 6 4, check_f6f074ff7291_46 5 3, check_f6f074ff7291_46 5 6, check_f6f074ff7291_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第六十三条　法规解释草案表决稿以常务委员会全体组成人员过半数通过。通过的法规解释由常务委员会发布公告，予以公布。
过半数 · 「过半数」
-/
def check_f6f074ff7291_63 := moreThanHalf
theorem rule_f6f074ff7291_63 (total yes : Nat) :
    check_f6f074ff7291_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f6f074ff7291_63 6 3, check_f6f074ff7291_63 6 4, check_f6f074ff7291_63 5 3, check_f6f074ff7291_63 5 6, check_f6f074ff7291_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第六十五条　报请批准的法规解释，经省人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审查，提出修改意见，修改后提请常务委员会表决，以常务委员会全体组成人员过半数通过。
批准的法规解释，由制定该法规的设区的市的人民代表大会常务委员会发布公告，予以公布。
过半数 · 「过半数」
-/
def check_f6f074ff7291_65 := moreThanHalf
theorem rule_f6f074ff7291_65 (total yes : Nat) :
    check_f6f074ff7291_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f6f074ff7291_65 6 3, check_f6f074ff7291_65 6 4, check_f6f074ff7291_65 5 3, check_f6f074ff7291_65 5 6, check_f6f074ff7291_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文
第二十八条　人事任免案经省人民代表大会常务委员会审议讨论后，采用无记名按电子表决器或者无记名投票方式表决。表决时，实行逐人表决，根据具体情况也可以实行分类合并表决；先进行免职项的表决，后进行任职项的表决；表决以常务委员会全体组成人员的过半数通过。连续两次未获通过的，不得再提请任命为同一职务。
过半数 · 「过半数」
-/
def check_71f958398023_28 := moreThanHalf
theorem rule_71f958398023_28 (total yes : Nat) :
    check_71f958398023_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_71f958398023_28 6 3, check_71f958398023_28 6 4, check_71f958398023_28 5 3, check_71f958398023_28 5 6, check_71f958398023_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文
第六条　法规案经省人大常委会会议审议后，省人大常委会法制工作委员会应当将法规草案及其起草、修改的说明等，在安徽人大网站或者其他媒体向社会公布，征求意见；涉及群众利益、社会普遍关注的重要法规草案，经主任会议决定，还应当在《安徽日报》向社会公布。向社会公布征求意见的时间一般不少于十五日。征求意见的情况应当向社会通报。
数量下限 · 「不少于十五日」
-/
def check_b4219dd11694_6 := floorMet 15
theorem rule_b4219dd11694_6 (actual : Nat) : check_b4219dd11694_6 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b4219dd11694_6 14, check_b4219dd11694_6 15, check_b4219dd11694_6 16) = (false, true, true) := by decide

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文
第六条　常务委员会会议每两个月至少举行一次。有特殊需要的时候，可以临时召集会议。
常务委员会会议召开的日期由主任会议决定。
常务委员会会议由主任召集并主持。主任可以委托副主任主持会议。
常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_2ae63ddb6c9a_6 := moreThanHalf
theorem rule_2ae63ddb6c9a_6 (total yes : Nat) :
    check_2ae63ddb6c9a_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2ae63ddb6c9a_6 6 3, check_2ae63ddb6c9a_6 6 4, check_2ae63ddb6c9a_6 5 3, check_2ae63ddb6c9a_6 5 6, check_2ae63ddb6c9a_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文
第十三条　常务委员会会议设立旁听席。年满十八周岁具有完全民事行为能力的公民，可以依照《安徽省人民代表大会及其常务委员会会议公民旁听办法》申请旁听常务委员会会议。
年满周岁 · 「年满十八周岁」
-/
def check_2ae63ddb6c9a_13 := floorMet 18
theorem rule_2ae63ddb6c9a_13 (actual : Nat) : check_2ae63ddb6c9a_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_2ae63ddb6c9a_13 17, check_2ae63ddb6c9a_13 18, check_2ae63ddb6c9a_13 19) = (false, true, true) := by decide

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文
第二十九条　表决议案由常务委员会全体组成人员的过半数通过。
交付表决的议案，有修正案的，先表决修正案。
过半数 · 「过半数」
-/
def check_2ae63ddb6c9a_29 := moreThanHalf
theorem rule_2ae63ddb6c9a_29 (total yes : Nat) :
    check_2ae63ddb6c9a_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2ae63ddb6c9a_29 6 3, check_2ae63ddb6c9a_29 6 4, check_2ae63ddb6c9a_29 5 3, check_2ae63ddb6c9a_29 5 6, check_2ae63ddb6c9a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第十一条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_718df954bca4_11 := fractionMin 2 3
theorem rule_718df954bca4_11 (total part : Nat) :
    check_718df954bca4_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_718df954bca4_11 3 1, check_718df954bca4_11 3 2, check_718df954bca4_11 3 3, check_718df954bca4_11 0 0, check_718df954bca4_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第十三条　省人民代表大会每次会议举行预备会议，选举本次会议的主席团和秘书长，通过本次会议的议程和其他准备事项的决定。
预备会议选举、决定事项，由全体代表过半数通过。
预备会议由省人民代表大会常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
在举行预备会议前，各代表团对省人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项进行审议，提出意见。省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
过半数 · 「过半数」
-/
def check_718df954bca4_13 := moreThanHalf
theorem rule_718df954bca4_13 (total yes : Nat) :
    check_718df954bca4_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_13 6 3, check_718df954bca4_13 6 4, check_718df954bca4_13 5 3, check_718df954bca4_13 5 6, check_718df954bca4_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第十四条　主席团的主要职责：
（一）主持省人民代表大会会议；
（二）向会议提出议案和决议、决定草案；
（三）组织审议列入会议议程的议案和报告；
（四）依法提出各项候选人名单；
（五）提出选举办法草案，主持会议选举和组织宪法宣誓；
（六）决定议案、质询案、罢免案的审议程序；
（七）发布公告；
（八）需要由主席团决定的其他事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_718df954bca4_14 := moreThanHalf
theorem rule_718df954bca4_14 (total yes : Nat) :
    check_718df954bca4_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_14 6 3, check_718df954bca4_14 6 4, check_718df954bca4_14 5 3, check_718df954bca4_14 5 6, check_718df954bca4_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第十七条　主席团常务主席组成常务主席会议，常务主席会议行使职权，由主席团常务主席过半数通过。
主席团常务主席会议的职责：
（一）对主席团职权范围内的事项向主席团提出建议；
（二）根据需要，对会议日程安排作必要的调整；
（三）召开代表团团长会议，就有关议案和报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（四）听取有关专门委员会或者议案审查委员会对议案和报告审议、处理意见的说明，提出意见和建议；
（五）召集代表团推选的有关代表就重大的专门性问题进行讨论，并根据需要安排有关负责人列席会议，汇报情况，回答问题，会议讨论的情况和意见向主席团报告；
（六）根据主席团的授权，处理主席团职责范围内的其他事项。
过半数 · 「过半数」
-/
def check_718df954bca4_17 := moreThanHalf
theorem rule_718df954bca4_17 (total yes : Nat) :
    check_718df954bca4_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_17 6 3, check_718df954bca4_17 6 4, check_718df954bca4_17 5 3, check_718df954bca4_17 5 6, check_718df954bca4_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第十八条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_718df954bca4_18 := moreThanHalf
theorem rule_718df954bca4_18 (total yes : Nat) :
    check_718df954bca4_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_18 6 3, check_718df954bca4_18 6 4, check_718df954bca4_18 5 3, check_718df954bca4_18 5 6, check_718df954bca4_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第三十二条　代表团提出议案，应当经代表团全体会议讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
代表联名提出议案，领衔代表应当向参加联名附议的代表分别提供议案文本，经附议人认真审阅同意后签名附议；或者经集体讨论取得一致意见后，签名提出。
过半数 · 「过半数」
-/
def check_718df954bca4_32 := moreThanHalf
theorem rule_718df954bca4_32 (total yes : Nat) :
    check_718df954bca4_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_32 6 3, check_718df954bca4_32 6 4, check_718df954bca4_32 5 3, check_718df954bca4_32 5 6, check_718df954bca4_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第五十四条　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。省人民代表大会常务委员会副主任、省人民政府副省长的候选人数应比应选人数多一至三人，省人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，由省人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举本级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_718df954bca4_54 := floorMet 2
theorem rule_718df954bca4_54 (actual : Nat) : check_718df954bca4_54 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_718df954bca4_54 1, check_718df954bca4_54 2, check_718df954bca4_54 3) = (false, true, true) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第五十五条　全国人民代表大会代表的候选人数，应比应选人数多五分之一至二分之一，进行差额选举。由主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表酝酿、讨论。如果所提候选人的人数符合法定的差额比例，直接进行投票选举。如果所提候选人的人数超过法定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照大会选举办法规定的具体差额比例，确定正式代表候选人名单，进行投票选举。
省人民代表大会在选举全国人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_718df954bca4_55 := floorMet 2
theorem rule_718df954bca4_55 (actual : Nat) : check_718df954bca4_55 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_718df954bca4_55 1, check_718df954bca4_55 2, check_718df954bca4_55 3) = (false, true, true) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第七十六条　大会全体会议表决议案，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_718df954bca4_76 := moreThanHalf
theorem rule_718df954bca4_76 (total yes : Nat) :
    check_718df954bca4_76 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_718df954bca4_76 6 3, check_718df954bca4_76 6 4, check_718df954bca4_76 5 3, check_718df954bca4_76 5 6, check_718df954bca4_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十七条　行业协会违反本条例第十五条第二款规定，组织经营者相互串通，操纵市场价格或者推动商品价格过快、过高上涨的，可以处五十万元以下的罚款，情节严重的，由登记管理机关依法撤销登记。
罚款上限 · 「五十万元以下的罚款」
-/
def check_a3d6ad48f021_47 := ceilingMet 50000000
theorem rule_a3d6ad48f021_47 (actual : Nat) : check_a3d6ad48f021_47 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_a3d6ad48f021_47 49999999, check_a3d6ad48f021_47 50000000, check_a3d6ad48f021_47 50000001) = (true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第二十九条　县级以上人民政府市场监督管理部门进行价格监督检查时，发现经营者的违法行为同时具有下列三种情形的，有权责令其暂停相关营业：
（一）违法行为情节复杂或者情节严重，经查明后可能给予较重处罚的；
（二）不暂停相关营业，违法行为将继续的；
（三）不暂停相关营业，可能影响违法事实的认定，采取其他措施又不足以保证查明的。
前款规定的责令经营者暂停相关营业的期限，最长不得超过十五日。
数量上限 · 「最长不得超过十五日」
-/
def check_5ab207dc2548_29 := ceilingMet 15
theorem rule_5ab207dc2548_29 (actual : Nat) : check_5ab207dc2548_29 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_5ab207dc2548_29 14, check_5ab207dc2548_29 15, check_5ab207dc2548_29 16) = (true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第三十七条　经营者违反本条例第九条规定，采用网络、电视等方式销售商品，未在醒目位置明确标示商品的运输费用、配送方式、价款支付方式、优惠方式等内容的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_5ab207dc2548_37 := ceilingMet 500000
theorem rule_5ab207dc2548_37 (actual : Nat) : check_5ab207dc2548_37 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_5ab207dc2548_37 499999, check_5ab207dc2548_37 500000, check_5ab207dc2548_37 500001) = (true, true, false) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第二十条　职工代表大会每年至少召开一次会议。每次会议应当有三分之二以上的职工代表出席。
遇有重大事项，经三分之一以上职工代表、企业工会或者企业提议，可以召开临时会议。
比例下限 · 「三分之二以上」
-/
def check_a57eea822575_20 := fractionMin 2 3
theorem rule_a57eea822575_20 (total part : Nat) :
    check_a57eea822575_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_a57eea822575_20 3 1, check_a57eea822575_20 3 2, check_a57eea822575_20 3 3, check_a57eea822575_20 0 0, check_a57eea822575_20 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第二十五条　职工不满一百人的企业一般召开职工大会；召开职工代表大会的，代表名额不得少于三十名；职工一百人以上不满一千人的企业，代表名额以三十名为基数，职工每增加一百人，代表名额增加十名；职工一千人以上不满五千人的企业，代表名额以一百二十名为基数，职工每增加一千人，代表名额增加三十五名；职工五千人以上的企业，代表名额不得少于二百六十名。职工代表名额应当是单数。
在职工代表大会届期内，企业职工人数发生明显变化的，应当按照前款规定对代表名额作出相应增减。
数量下限 · 「不得少于三十名」
-/
def check_a57eea822575_25 := floorMet 30
theorem rule_a57eea822575_25 (actual : Nat) : check_a57eea822575_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a57eea822575_25 29, check_a57eea822575_25 30, check_a57eea822575_25 31) = (false, true, true) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第四十条　职工董事、职工监事不履行职责的，经三分之一以上的职工代表联名提议，职工代表大会全体代表的过半数通过可以罢免，并报上一级工会备案。法律法规另有规定的除外。
过半数 · 「过半数」
-/
def check_a57eea822575_40 := moreThanHalf
theorem rule_a57eea822575_40 (total yes : Nat) :
    check_a57eea822575_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a57eea822575_40 6 3, check_a57eea822575_40 6 4, check_a57eea822575_40 5 3, check_a57eea822575_40 5 6, check_a57eea822575_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文
第十三条　行政机关对企业进行执法检查应当以法律、法规或者规章为依据。
行政机关依法对企业进行执法检查，应当于检查前一个月将检查计划报同级人民政府企业负担监督管理部门和法制机构备案。企业负担监督管理部门应当对检查计划进行协调，可以联合检查的，应当联合检查，避免多头检查。实行垂直管理体制的行政机关对企业进行执法检查，应当于检查前一个月将检查计划报上一级行政机关备案。上一级行政机关应当对下一级行政机关的检查计划进行研究协调，避免重复检查。
同一行政机关对同一企业的执法检查一般每年不得超过一次。因企业涉嫌违法需要调查的，由县级以上人民政府行政主管部门负责人批准。法律、法规或者规章另有规定的除外。
执法检查、调查时，执法人员应当出具检查通知书或者批准文书，并出示相关执法证件。
数量上限 · 「不得超过一次」
-/
def check_638c84fa5d80_13 := ceilingMet 1
theorem rule_638c84fa5d80_13 (actual : Nat) : check_638c84fa5d80_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_638c84fa5d80_13 0, check_638c84fa5d80_13 1, check_638c84fa5d80_13 2) = (true, true, false) := by decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文
第十四条　在战略性新兴产业领域，由财政资金支持形成的，不涉及国防、国家安全、国家利益和重大社会公共利益的科技成果使用权、处置权和收益权归项目承担单位，处置收益全部留归单位；政府设立的研发机构、高等院校的科技成果转化收益用于奖励科研负责人、骨干技术人员和团队的比例应当不低于百分之七十。
比例下限 · 「不低于百分之七十」
-/
def check_7e7f5cd456b2_14 := fractionMin 70 100
theorem rule_7e7f5cd456b2_14 (total part : Nat) :
    check_7e7f5cd456b2_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_7e7f5cd456b2_14 100 69, check_7e7f5cd456b2_14 100 70, check_7e7f5cd456b2_14 100 71, check_7e7f5cd456b2_14 0 0, check_7e7f5cd456b2_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第二十条　新建、扩建、改建水泥生产项目，应当按照散装发放能力不低于百分之八十的标准进行设计和建设。有关项目主管部门进行生产项目审查时，应当征求同级散装水泥行政主管部门意见；未达到发放能力要求的，不予核准。
现有以生产袋装水泥为主的水泥生产企业应当限期进行技术改造，达到散装发放能力标准。具体期限由省人民政府散装水泥行政主管部门确定。
比例下限 · 「不低于百分之八十」
-/
def check_ac211aa3058c_20 := fractionMin 80 100
theorem rule_ac211aa3058c_20 (total part : Nat) :
    check_ac211aa3058c_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_ac211aa3058c_20 100 79, check_ac211aa3058c_20 100 80, check_ac211aa3058c_20 100 81, check_ac211aa3058c_20 0 0, check_ac211aa3058c_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第三十六条　政府设立的研究开发机构、高等院校在取得职务发明专利授权后或者其他科技成果形成后超过一年未组织实施、转让或者作价投资的，成果完成人和参加人在不变更成果权属的前提下，可以与成果持有单位签订合同，自行实施或者与他人合作实施成果转化，并享有合同约定的权益。科技成果持有单位在完成人和参加人提出签订实施转化的合同之日起三个月内，无正当理由不与其签订合同的，完成人和参加人可以直接实施转化，科技成果持有单位按照不高于百分之三十的比例享受转化后的收益。
转让职务科技成果时，科技成果完成人在同等条件下享有优先受让权。
比例上限 · 「不高于百分之三十」
-/
def check_b856d81d772a_36 := fractionMax 30 100
theorem rule_b856d81d772a_36 (total part : Nat) :
    check_b856d81d772a_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 30 * total = 0 :=
  fraction_max_excess 30 100 total part
example : (check_b856d81d772a_36 100 29, check_b856d81d772a_36 100 30, check_b856d81d772a_36 100 31, check_b856d81d772a_36 0 0, check_b856d81d772a_36 100 101) =
    (true, true, false, false, false) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第三十八条　政府设立的研究开发机构、高等院校未规定、也未与科技人员约定实施科技成果转化的奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）将职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项成果产生的营业利润中提取不低于百分之五的比例。
在研究开发和科技成果转化中做出主要贡献的人员，获得奖励的份额不低于奖励和报酬总额的百分之七十。承担科技成果转化的技术转移机构工作人员和管理人员获得奖励的份额不低于总额的百分之五。
本条第一款第一项所称净收入，是指转让、许可收入扣除相关税费、单位维护该科技成果的费用，以及交易过程中的评估等直接费用后的余额。
比例下限 · 「不低于百分之五」
-/
def check_b856d81d772a_38 := fractionMin 5 100
theorem rule_b856d81d772a_38 (total part : Nat) :
    check_b856d81d772a_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_b856d81d772a_38 100 4, check_b856d81d772a_38 100 5, check_b856d81d772a_38 100 6, check_b856d81d772a_38 0 0, check_b856d81d772a_38 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第三十九条　国有企业、事业单位依法对转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。奖励情况应当在所在单位公示，公示时间不少于十五个工作日。
数量下限 · 「不少于十五个工作日」
-/
def check_b856d81d772a_39 := floorMet 15
theorem rule_b856d81d772a_39 (actual : Nat) : check_b856d81d772a_39 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b856d81d772a_39 14, check_b856d81d772a_39 15, check_b856d81d772a_39 16) = (false, true, true) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第四十二条　违反本条例规定，在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_b856d81d772a_42 := scaledBand 1 5
theorem rule_b856d81d772a_42 (base paid : Nat) :
    check_b856d81d772a_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_b856d81d772a_42 101 100, check_b856d81d772a_42 101 101, check_b856d81d772a_42 101 505, check_b856d81d772a_42 101 506, check_b856d81d772a_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第四十三条　违反本条例规定，科技中介服务机构及其从业人员故意提供虚假的信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由政府有关部门依照管理职责责令改正，没收违法所得，并处以违法所得一倍以上五倍以下罚款；情节严重的，依法吊销营业执照。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_b856d81d772a_43 := scaledBand 1 5
theorem rule_b856d81d772a_43 (base paid : Nat) :
    check_b856d81d772a_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_b856d81d772a_43 101 100, check_b856d81d772a_43 101 101, check_b856d81d772a_43 101 505, check_b856d81d772a_43 101 506, check_b856d81d772a_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文
第十六条　信息工程建设竣工后，建设单位应当按规定进行性能测试，并组织验收；验收合格的，方可交付使用。
使用财政性资金建设的信息工程竣工验收，建设单位应当邀请信息化主管部门参加。
信息工程施工单位应当对工程质量承担保修责任。保修期自竣工验收合格之日起不少于两年；法律、行政法规另有规定的，从其规定。
数量下限 · 「不少于两年」
-/
def check_37bd207a107a_16 := floorMet 2
theorem rule_37bd207a107a_16 (actual : Nat) : check_37bd207a107a_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_37bd207a107a_16 1, check_37bd207a107a_16 2, check_37bd207a107a_16 3) = (false, true, true) := by decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文
第五十八条　违反本条例第十五条第二款规定，将信息工程发包给不具备相应资质的单位的，由县级以上人民政府信息化主管部门责令改正，并对直接负责的主管人员和其他责任人员依法给予处分；对不具有国家规定的资质承揽信息工程设计、施工、监理的，由县级以上人民政府信息化主管部门责令改正，没收违法所得，并处违法所得一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_37bd207a107a_58 := scaledBand 1 2
theorem rule_37bd207a107a_58 (base paid : Nat) :
    check_37bd207a107a_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_37bd207a107a_58 101 100, check_37bd207a107a_58 101 101, check_37bd207a107a_58 101 202, check_37bd207a107a_58 101 203, check_37bd207a107a_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文
第十八条　应聘辅警应当具备以下条件：
（一）年满十八周岁的中华人民共和国公民；
（二）拥护中华人民共和国宪法，遵守法律法规；
（三）具有良好的政治素质和道德品行；
（四）具有符合岗位要求的文化程度、身体条件、心理素质和工作能力；
（五）其他应当具备的条件。
年满周岁 · 「年满十八周岁」
-/
def check_ef64308d471f_18 := floorMet 18
theorem rule_ef64308d471f_18 (actual : Nat) : check_ef64308d471f_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ef64308d471f_18 17, check_ef64308d471f_18 18, check_ef64308d471f_18 19) = (false, true, true) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文
第四十条　违反本条例规定，非法制造、贩卖辅警服装、标识的，由公安机关予以没收，并处货值金额一倍以上五倍以下罚款，有违法所得的没收违法所得；非法购买、持有、使用辅警服装、标识的，由公安机关予以没收，给予警告，并可以处一千元以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_ef64308d471f_40 := scaledBand 1 5
theorem rule_ef64308d471f_40 (base paid : Nat) :
    check_ef64308d471f_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ef64308d471f_40 101 100, check_ef64308d471f_40 101 101, check_ef64308d471f_40 101 505, check_ef64308d471f_40 101 506, check_ef64308d471f_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二十四条　当事人、公证事项的利害关系人认为公证书有错误的，可以自知道或者应当知道该项公证之日起一年内向出具该公证书的公证机构提出复查。提出复查的期限自公证书出具之日起最长不得超过二十年。
数量上限 · 「最长不得超过二十年」
-/
def check_76c26e2caae5_24 := ceilingMet 20
theorem rule_76c26e2caae5_24 (actual : Nat) : check_76c26e2caae5_24 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_76c26e2caae5_24 19, check_76c26e2caae5_24 20, check_76c26e2caae5_24 21) = (true, true, false) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第十一条　律师持律师执业证书、律师事务所证明和委托书或者法律援助公函，要求会见在押的犯罪嫌疑人、被告人的，看守所应当及时安排会见，至迟不得超过四十八小时。看守所未及时安排、限制会见次数或者时间的，应当书面告知理由。
危害国家安全犯罪、恐怖活动犯罪、特别重大贿赂犯罪案件，在侦查期间律师会见在押的犯罪嫌疑人，应当经侦查机关许可。不予许可的，应当书面告知理由。
律师会见犯罪嫌疑人、被告人时不被监听。
申请律师执业的实习人员随同律师会见在押的犯罪嫌疑人或者被告人的，应当持律师执业实习证书。
数量上限 · 「不得超过四十八小时」
-/
def check_24e6fb19d3e7_11 := ceilingMet 48
theorem rule_24e6fb19d3e7_11 (actual : Nat) : check_24e6fb19d3e7_11 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_24e6fb19d3e7_11 47, check_24e6fb19d3e7_11 48, check_24e6fb19d3e7_11 49) = (true, true, false) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第三十六条　养老机构因变更或者终止等原因暂停、终止服务的，应当提前六十日书面通知老年人或者其代理人，并书面告知备案的民政部门。老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_11ce53b2c413_36 := leadDifference 60
theorem rule_11ce53b2c413_36 (actual : Nat) : check_11ce53b2c413_36 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_11ce53b2c413_36 59, check_11ce53b2c413_36 60, check_11ce53b2c413_36 61) = (-1, 0, 1) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第五十七条　机关、企业事业单位和社会组织职工年满六十周岁的父母或者赡养的老年人患病住院的，所在单位结合本单位的实际情况，依据医院开具的疾病证明，给予职工护理假。职工是独生子女的，每年护理假累计二十日；职工是非独生子女的，每年护理假累计七日。职工在护理假期间的工资、福利等待遇不变，不影响考勤、考核和晋级、晋职、提薪。
年满周岁 · 「年满六十周岁」
-/
def check_11ce53b2c413_57 := floorMet 60
theorem rule_11ce53b2c413_57 (actual : Nat) : check_11ce53b2c413_57 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_11ce53b2c413_57 59, check_11ce53b2c413_57 60, check_11ce53b2c413_57 61) = (false, true, true) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第六十七条　违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴、奖励的，由县级以上人民政府民政等部门责令退回，给予警告，并处以骗取资金数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_11ce53b2c413_67 := scaledBand 1 3
theorem rule_11ce53b2c413_67 (base paid : Nat) :
    check_11ce53b2c413_67 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_11ce53b2c413_67 101 100, check_11ce53b2c413_67 101 101, check_11ce53b2c413_67 101 303, check_11ce53b2c413_67 101 304, check_11ce53b2c413_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第十六条　内部审计机构根据年度审计工作计划确定审计项目，组成审计组实施审计。审计组成员不得少于2人。
审计组实施审计前，应当向被审计对象送达审计通知书。
数量下限 · 「不得少于2人」
-/
def check_403083af73ea_16 := floorMet 2
theorem rule_403083af73ea_16 (actual : Nat) : check_403083af73ea_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_403083af73ea_16 1, check_403083af73ea_16 2, check_403083af73ea_16 3) = (false, true, true) := by decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文
第三十九条　违反本条例第十七条规定，猎捕、收购、运输和销售农作物害虫天敌的，由县级以上人民政府林业、工商部门没收实物和违法所得，并可处以相当于实物价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_41386f0ad75b_39 := scaledBand 5 10
theorem rule_41386f0ad75b_39 (base paid : Nat) :
    check_41386f0ad75b_39 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_41386f0ad75b_39 101 504, check_41386f0ad75b_39 101 505, check_41386f0ad75b_39 101 1010, check_41386f0ad75b_39 101 1011, check_41386f0ad75b_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文
第二十三条　农村公路大修、中修养护工程应当按照规范和标准进行设计，履行基本建设程序，并按照国家和省有关规定进行验收。
农村公路大修、中修养护工程实行质量保修制度，保修期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_77511b143c63_23 := floorMet 1
theorem rule_77511b143c63_23 (actual : Nat) : check_77511b143c63_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_77511b143c63_23 0, check_77511b143c63_23 1, check_77511b143c63_23 2) = (false, true, true) := by decide

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文
第三十四条　违反本条例第二十一条规定，从事农村能源产品生产经营者，未领取生产经营许可证的，由农村能源主管部门责令其限期补办，逾期不办的，处以违法所得额一倍以上三倍以下的罚款；未领取营业执照的，由工商行政管理部门依法处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_4d620c48defe_34 := scaledBand 1 3
theorem rule_4d620c48defe_34 (base paid : Nat) :
    check_4d620c48defe_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4d620c48defe_34 101 100, check_4d620c48defe_34 101 101, check_4d620c48defe_34 101 303, check_4d620c48defe_34 101 304, check_4d620c48defe_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文
第十二条　承办单位对人大代表建议、批评和意见应当在交办之日起三个月内书面答复人大代表。对涉及面广、处理难度大的建议、批评和意见，应当及时向人大代表和交办机关说明情况，但办理期限最长不得超过六个月。
数量上限 · 「最长不得超过六个月」
-/
def check_ae8044a84025_12 := ceilingMet 6
theorem rule_ae8044a84025_12 (actual : Nat) : check_ae8044a84025_12 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ae8044a84025_12 5, check_ae8044a84025_12 6, check_ae8044a84025_12 7) = (true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第二十一条　监督检查部门在监督检查不正当竞争行为时，可行使下列职权：
（一）按照规定程序询问被检查的经营者、利害关系人和证明人，并要求提供有关证明材料或者情况；
（二）查询、复制与不正当竞争行为有关的合同、协议、帐册、单据、文件、记录；业务函电和其他资料；
（三）检查本条例第六至九条规定的与不正当竞争行为有关的财物时，可责令被检查的经营者说明该商品的来源和数量、暂停销售、听候查处，经营者不得转移、隐匿、销毁该财物；发现被检查财物有可能被转移、隐匿、销毁时，经县级以上人民政府监督检查部门负责人批准，可对有关的财物予以查封、扣留，但查封、扣留时间一般不得超过30日；对不易保存的物品应及时处理。
数量上限 · 「不得超过30日」
-/
def check_9dac0ab1fb2e_21 := ceilingMet 30
theorem rule_9dac0ab1fb2e_21 (actual : Nat) : check_9dac0ab1fb2e_21 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_9dac0ab1fb2e_21 29, check_9dac0ab1fb2e_21 30, check_9dac0ab1fb2e_21 31) = (true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第二十八条　经营者违反本条例第七条规定擅自使用知名商品特有的名称、包装、装潢，或者使用与知名商品近似的名称、包装、装潢，造成和他人的知名商品相混淆，使消费者误认为是该知名商品的，由监督检查部门责令停止违法行为，没收违法所得，并可根据情节处以违法所得一倍以上三倍以下的罚款；情节严重的，可以吊销营业执照；销售伪劣商品，构成犯罪的，依法追究刑事责任。
监督检查部门可以收缴尚未使用的侵权物品的包装和装潢，责令并监督侵权人消除现有商品上侵权的商品名称、包装和装潢，收缴从事违法活动的专用工具。采取上述措施仍不足以制止侵权行为时，监督检查部门可以责令并监督销毁侵权物品。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_9dac0ab1fb2e_28 := scaledBand 1 3
theorem rule_9dac0ab1fb2e_28 (base paid : Nat) :
    check_9dac0ab1fb2e_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9dac0ab1fb2e_28 101 100, check_9dac0ab1fb2e_28 101 101, check_9dac0ab1fb2e_28 101 303, check_9dac0ab1fb2e_28 101 304, check_9dac0ab1fb2e_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第二十九条　经营者违反本条例第八条规定擅自使用他人的企业名称或者姓名，引人误认为是他人的商品及违反本条例第九条规定对商品质量作引人误解的虚假表示的，由监督检查部门责令停止违法行为、公开更正，没收违法所得，并可根据情节处以违法所得一倍以上五倍以下的罚款；没有违法所得的，处以一万元以下的罚款；情节严重的，责令停业整顿，吊销营业执照；对尚未售出的可能危害人体健康、危及人身财产安全的商品的处理，参照《中华人民共和国产品质量法》的有关规定执行。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9dac0ab1fb2e_29 := scaledBand 1 5
theorem rule_9dac0ab1fb2e_29 (base paid : Nat) :
    check_9dac0ab1fb2e_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9dac0ab1fb2e_29 101 100, check_9dac0ab1fb2e_29 101 101, check_9dac0ab1fb2e_29 101 505, check_9dac0ab1fb2e_29 101 506, check_9dac0ab1fb2e_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十一条　经营者违反本条例第十一条第一款规定捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉的，监督检查部门应当责令其停止违法行为，消除影响。
经营者违反本条例第十一条第二款规定利用广告贬低其他经营者商品的，由监督检查部门责令公开更正，没收广告费用，并可根据情节处以广告费用一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9dac0ab1fb2e_31 := scaledBand 1 5
theorem rule_9dac0ab1fb2e_31 (base paid : Nat) :
    check_9dac0ab1fb2e_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9dac0ab1fb2e_31 101 100, check_9dac0ab1fb2e_31 101 101, check_9dac0ab1fb2e_31 101 505, check_9dac0ab1fb2e_31 101 506, check_9dac0ab1fb2e_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十九条　政府及其所属部门违反本条例第二十条规定滥用行政权力，限制经营者正当经营活动的，由上级机关责令其改正；情节严重的，由同级或者上级机关对直接责任人员给予行政处分。被指定的经营者借此销售质次价高商品或者滥收费用的，由监督检查部门没收违法所得，并可根据情节处以违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_9dac0ab1fb2e_39 := scaledBand 1 3
theorem rule_9dac0ab1fb2e_39 (base paid : Nat) :
    check_9dac0ab1fb2e_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9dac0ab1fb2e_39 101 100, check_9dac0ab1fb2e_39 101 101, check_9dac0ab1fb2e_39 101 303, check_9dac0ab1fb2e_39 101 304, check_9dac0ab1fb2e_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第四十条　经营者违反本条例第二十一条第一款第三项规定，销售或者转移、隐匿、销毁监督检查部门责令其暂停销售、听候查处的财物的，监督检查部门可根据情节处以被销售或者转移、隐匿、销毁财物的价款的一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_9dac0ab1fb2e_40 := scaledBand 1 3
theorem rule_9dac0ab1fb2e_40 (base paid : Nat) :
    check_9dac0ab1fb2e_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9dac0ab1fb2e_40 101 100, check_9dac0ab1fb2e_40 101 101, check_9dac0ab1fb2e_40 101 303, check_9dac0ab1fb2e_40 101 304, check_9dac0ab1fb2e_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十七条　违反本条例第十八条第一项、第二项规定，砍伐或者擅自移植古树名木，未构成犯罪的，由县级以上人民政府林业、城市绿化行政主管部门责令停止违法行为，没收古树名木，并处以古树名木价值1倍以上5倍以下的罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_9b05e902156a_27 := scaledBand 1 5
theorem rule_9b05e902156a_27 (base paid : Nat) :
    check_9b05e902156a_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9b05e902156a_27 101 100, check_9b05e902156a_27 101 101, check_9b05e902156a_27 101 505, check_9b05e902156a_27 101 506, check_9b05e902156a_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第三十七条　鉴定意见书有下列情形之一的，司法鉴定机构可以进行补正：
（一）文字表达有瑕疵或者错别字，但不影响司法鉴定意见的；
（二）图像、谱图、表格不清晰的；
（三）签名、印章或者编号不符合制作要求的。
补正应当在鉴定意见书上进行，由至少一名司法鉴定人在补正处签名。必要时，可以出具补正书。
对鉴定意见书进行补正，不得改变鉴定意见原意。
数量下限 · 「至少一名」
-/
def check_f750bbe7913a_37 := floorMet 1
theorem rule_f750bbe7913a_37 (actual : Nat) : check_f750bbe7913a_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f750bbe7913a_37 0, check_f750bbe7913a_37 1, check_f750bbe7913a_37 2) = (false, true, true) := by decide

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文
第三条　县级以上地方各级人民代表大会换届选举本级国家机关领导人员时，从提名、酝酿候选人到选举开始的时间不得少于两天，其间可以安排其他议程。
乡镇人民代表大会换届选举本级国家机关领导人员时，从提名、酝酿候选人到选举开始的时间不得少于一天。
数量下限 · 「不得少于两天」
-/
def check_9f16616b1ed6_3 := floorMet 2
theorem rule_9f16616b1ed6_3 (actual : Nat) : check_9f16616b1ed6_3 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9f16616b1ed6_3 1, check_9f16616b1ed6_3 2, check_9f16616b1ed6_3 3) = (false, true, true) := by decide

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文
第九条　地方各级国家机关领导人员辞职，应当依法向本级人民代表大会或者常务委员会书面提出。本级人民代表大会或者常务委员会决定是否接受辞职，应当采用无记名按电子表决器方式或者无记名投票方式表决，以全体代表或者常务委员会组成人员的过半数通过。辞职被接受的，提出辞职的人员方可离职；辞职未被接受的，提出辞职的人员不得离职。
过半数 · 「过半数」
-/
def check_9f16616b1ed6_9 := moreThanHalf
theorem rule_9f16616b1ed6_9 (total yes : Nat) :
    check_9f16616b1ed6_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9f16616b1ed6_9 6 3, check_9f16616b1ed6_9 6 4, check_9f16616b1ed6_9 5 3, check_9f16616b1ed6_9 5 6, check_9f16616b1ed6_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第五十四条　对撤职案进行调查的期限不得超过两个月。有关调查的具体事项由主任会议决定。
数量上限 · 「不得超过两个月」
-/
def check_4c700194e7f5_54 := ceilingMet 2
theorem rule_4c700194e7f5_54 (actual : Nat) : check_4c700194e7f5_54 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4c700194e7f5_54 1, check_4c700194e7f5_54 2, check_4c700194e7f5_54 3) = (true, true, false) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第五十五条　撤职案提交表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
表决撤职案采用无记名投票方式，经常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_4c700194e7f5_55 := moreThanHalf
theorem rule_4c700194e7f5_55 (total yes : Nat) :
    check_4c700194e7f5_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4c700194e7f5_55 6 3, check_4c700194e7f5_55 6 4, check_4c700194e7f5_55 5 3, check_4c700194e7f5_55 5 6, check_4c700194e7f5_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第二十七条　备案审查工作机构对规范性文件开展审查，一般应当自登记之日起三个月内完成审查工作；有特殊情况可以延长，延长期限一般不得超过三个月。
相关专门委员会或者常务委员会工作机构对分送的规范性文件一般应当在一个月内提出书面审查意见；有特殊情况可以延长，延长期限一般不得超过一个月。相关专门委员会或者常务委员会工作机构审查结束后，将书面审查意见反馈备案审查工作机构。
数量上限 · 「不得超过三个月」
-/
def check_b59bc37483d7_27 := ceilingMet 3
theorem rule_b59bc37483d7_27 (actual : Nat) : check_b59bc37483d7_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b59bc37483d7_27 2, check_b59bc37483d7_27 3, check_b59bc37483d7_27 4) = (true, true, false) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文
第十二条　地方各级人民代表大会的代表名额，依照选举法的规定确定:
（一）省的代表名额基数为三百五十名，每十五万人可以增加一名代表；
（二）设区的市的代表名额基数为二百四十名，每二万五千人可以增加一名代表；人口超过一千万的，代表总名额不得超过六百五十名；
（三）不设区的市、市辖区、县的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；
（四）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
人口居住分散的山区县、乡和民族乡，代表名额可以另加百分之五。
数量上限 · 「不得超过六百五十名」
-/
def check_8238333422ae_12 := ceilingMet 650
theorem rule_8238333422ae_12 (actual : Nat) : check_8238333422ae_12 actual = true ↔ actual - 650 = 0 :=
  ceiling_excess 650 actual
example : (check_8238333422ae_12 649, check_8238333422ae_12 650, check_8238333422ae_12 651) = (true, true, false) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文
第三十二条　由选民直接选举的人民代表大会的代表候选人，由各选区选民和各政党、各人民团体提名推荐。选举委员会在汇总代表候选人名单时，不得调换或者增减，并在选举日的十五日以前在选区公布代表候选人名单及基本情况，同时交由各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单。如果所提候选人的人数超过本细则第三十一条规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。正式代表候选人名单及基本情况在选举日的七日以前公布。同时，再次公布选举日期和地点。
县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天，各该级人民代表大会主席团将依法提出的代表候选人名单及基本情况印发全体代表，由全体代表酝酿、讨论。如果所提候选人的人数符合本细则第三十一条规定的差额比例，直接进行投票选举。如果所提候选人的人数超过本细则第三十一条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据本细则确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
正式代表候选人名单，以姓名笔画为序排列。经过预选的，按在预选中得票多少的顺序排列。
数量下限 · 「不得少于两天」
-/
def check_8238333422ae_32 := floorMet 2
theorem rule_8238333422ae_32 (actual : Nat) : check_8238333422ae_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8238333422ae_32 1, check_8238333422ae_32 2, check_8238333422ae_32 3) = (false, true, true) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文
第三十六条　选民在选举期间临时外出或因病不能参加原选区选举的，经选举委员会同意，可以书面委托他信任的选民代为投票。
每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_8238333422ae_36 := ceilingMet 3
theorem rule_8238333422ae_36 (actual : Nat) : check_8238333422ae_36 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8238333422ae_36 2, check_8238333422ae_36 3, check_8238333422ae_36 4) = (true, true, false) := by decide

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文
第二十二条　商会不得有下列行为：
（一）向会员乱收费乱摊派；
（二）在会员之间实施歧视性待遇，限制会员参加其他商会或者参加其他商会组织活动；
（三）强行要求企业入会；
（四）侵占、私分、挪用社会团体资产或者所接受的捐赠、资助；
（五）通过制定商业规则或者其他方式垄断市场，妨碍公平竞争，损害消费者合法权益或者社会公共利益；
（六）限制会员开展正当经营活动；
（七）法律法规及商会章程禁止的其他行为。
商会违反前款第一项至第四项规定的，由登记管理机关责令改正，予以警告，可以限期停止活动，并可以责令撤换直接负责的主管人员；情节严重的，撤销登记；有违法经营额或者违法所得的，予以没收，可以并处违法经营额一倍以上三倍以下或者违法所得三倍以上五倍以下的罚款。
商会违反本条第一款第五项、第六项规定的，由市场监督管理部门依法处理。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_9a2f85d84462_22 := scaledBand 3 5
theorem rule_9a2f85d84462_22 (base paid : Nat) :
    check_9a2f85d84462_22 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_9a2f85d84462_22 101 302, check_9a2f85d84462_22 101 303, check_9a2f85d84462_22 101 505, check_9a2f85d84462_22 101 506, check_9a2f85d84462_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十三条　选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证有效期为一年。需要延期的，应当在期限届满三十日前向发证机关提出延期申请，延期期限不得超过六个月。逾期未申请延期或者申请延期未获批准的，选址意见书、建设用地规划许可证、建设工程规划许可证以及乡村建设规划许可证自行失效。
数量上限 · 「不得超过六个月」
-/
def check_c6e0413dde15_33 := ceilingMet 6
theorem rule_c6e0413dde15_33 (actual : Nat) : check_c6e0413dde15_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c6e0413dde15_33 5, check_c6e0413dde15_33 6, check_c6e0413dde15_33 7) = (true, true, false) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第四十八条　对于无法确定所有人的违法建设，建设工程所在地城市、县人民政府城乡规划主管部门可以通过在新闻媒体、违法建设现场发布公告等形式告知违法建设所有人依法接受处理，公告期限不得少于三十日。公告期满仍无法确定违法建设所有人的，建设工程所在地城市、县人民政府可以责成有关部门依法处理。
数量下限 · 「不得少于三十日」
-/
def check_c6e0413dde15_48 := floorMet 30
theorem rule_c6e0413dde15_48 (actual : Nat) : check_c6e0413dde15_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c6e0413dde15_48 29, check_c6e0413dde15_48 30, check_c6e0413dde15_48 31) = (false, true, true) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第五十二条　违反本条例第二十二条规定，城乡规划编制单位有下列行为之一的，由所在地城市、县人民政府城乡规划主管部门责令限期改正，处以合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家和省有关标准和技术规范编制城乡规划的；
（三）违反所依据的城乡规划编制规划的。
违反本条例第二十二条第三款规定，城乡规划编制单位在规划成果中弄虚作假的，由所在地城市、县人民政府城乡规划主管部门责令限期改正，给予警告；情节严重的，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c6e0413dde15_52 := scaledBand 1 2
theorem rule_c6e0413dde15_52 (base paid : Nat) :
    check_c6e0413dde15_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c6e0413dde15_52 101 100, check_c6e0413dde15_52 101 101, check_c6e0413dde15_52 101 202, check_c6e0413dde15_52 101 203, check_c6e0413dde15_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第五十三条　违反本条例第二十九条第一款规定，城乡规划编制单位未按照规划条件编制修建性详细规划或者工程设计单位违反规划条件进行建设工程设计的，由项目所在地城市、县人民政府城乡规划主管部门责令改正，处以合同约定的设计费一倍以上二倍以下的罚款；情节严重的，提请原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c6e0413dde15_53 := scaledBand 1 2
theorem rule_c6e0413dde15_53 (base paid : Nat) :
    check_c6e0413dde15_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c6e0413dde15_53 101 100, check_c6e0413dde15_53 101 101, check_c6e0413dde15_53 101 202, check_c6e0413dde15_53 101 203, check_c6e0413dde15_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第十一条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。依照法律被剥夺政治权利的人除外。
计算居民的年龄以居民身份证为依据；无居民身份证的，以户籍登记为依据。
年满周岁 · 「年满十八周岁」
-/
def check_3dc27f4d1066_11 := floorMet 18
theorem rule_3dc27f4d1066_11 (actual : Nat) : check_3dc27f4d1066_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_3dc27f4d1066_11 17, check_3dc27f4d1066_11 18, check_3dc27f4d1066_11 19) = (false, true, true) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第二十二条　选举现场设发票处、秘密写票处。登记参加选举的居民凭选民证领取选票，由其本人到秘密写票处填写选票，然后投票。
登记参加选举的居民是文盲或者因残疾等原因不能填写选票的，由本人请信任的人代填选票。任何组织和个人不得指定人员代填选票。任何个人不得强行为登记参加选举的居民代填选票。
登记参加选举的居民，选举期间外出不能参加投票的，可以书面委托本社区有选举权的近亲属或者其他居民代为投票。每一选民接受的委托不得超过三人。候选人不得接受委托投票。受委托人不得再委托他人代为投票。居民选举委员会应当公布委托人和受委托人的名单。
采取居民代表选举方式的，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_3dc27f4d1066_22 := ceilingMet 3
theorem rule_3dc27f4d1066_22 (actual : Nat) : check_3dc27f4d1066_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_3dc27f4d1066_22 2, check_3dc27f4d1066_22 3, check_3dc27f4d1066_22 4) = (true, true, false) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第二十九条　居民委员会成员任期内出缺的，应当及时补选，可以召开居民会议或者居民代表会议，参照本办法规定的选举程序进行。由居民代表会议补选的，应当有三分之二以上的组成人员参加投票，以获得赞成票多的当选，获得的赞成票应当超过所投票数的二分之一。
补选的居民委员会成员的任期，到本届居民委员会届满止。
比例下限 · 「三分之二以上」
-/
def check_3dc27f4d1066_29 := fractionMin 2 3
theorem rule_3dc27f4d1066_29 (total part : Nat) :
    check_3dc27f4d1066_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_3dc27f4d1066_29 3 1, check_3dc27f4d1066_29 3 2, check_3dc27f4d1066_29 3 3, check_3dc27f4d1066_29 0 0, check_3dc27f4d1066_29 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第二十七条　管道燃气经营企业因燃气工程施工、设施检修等原因，需要降压或者暂停供气的，应当提前四十八小时通知燃气用户并公告；因不可抗力或者供气设施抢修等紧急情况，需要降压或者暂停供气的，应当及时通知燃气用户，同时向所在地燃气管理部门报告。引起停止供气的原因消除后，管道燃气经营企业应当尽快恢复供气，并在恢复供气之前及时通知燃气用户。恢复供气应当在八时至二十时之间进行。
燃气经营企业停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并提前九十个工作日向所在地燃气管理部门报告，经批准方可停业、歇业。实行特许经营的管道燃气经营企业停业、歇业，还应当遵守特许经营协议的约定。
提前量 · 「提前四十八小时」
-/
def check_5a97323663a8_27 := leadDifference 48
theorem rule_5a97323663a8_27 (actual : Nat) : check_5a97323663a8_27 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_5a97323663a8_27 47, check_5a97323663a8_27 48, check_5a97323663a8_27 49) = (-1, 0, 1) := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文
第二条　学前教育是国民教育体系的组成部分，是重要的社会公益事业。
本条例所称学前教育，是指对本省行政区域内三周岁以上不满六周岁幼儿实施的保育和教育。
未满周岁 · 「不满六周岁」
-/
def check_4a2203e96636_2 := younger 6
theorem rule_4a2203e96636_2 (actual : Nat) : check_4a2203e96636_2 actual = true ↔ 0 < 6 - actual :=
  younger_gap 6 actual
example : (check_4a2203e96636_2 5, check_4a2203e96636_2 6, check_4a2203e96636_2 7) = (true, false, false) := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文
第十七条　三周岁以上不满六周岁的幼儿可以申请进入幼儿园。在满足适龄幼儿入园的条件下，幼儿园可以适当向下延伸入园年龄。
未满周岁 · 「不满六周岁」
-/
def check_4a2203e96636_17 := younger 6
theorem rule_4a2203e96636_17 (actual : Nat) : check_4a2203e96636_17 actual = true ↔ 0 < 6 - actual :=
  younger_gap 6 actual
example : (check_4a2203e96636_17 5, check_4a2203e96636_17 6, check_4a2203e96636_17 7) = (true, false, false) := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文
第五十九条　本条例所称幼儿园，是指对三周岁以上不满六周岁幼儿提供集体保育和教育的全日制或者半日制的学前教育机构。
本条例所称公办幼儿园指利用国家财政性经费举办的由财政拨款运转的幼儿园。
本条例所称普惠性民办幼儿园，指由社会力量出资举办、享受政府财政补贴、面向社会提供普惠性服务，执行政府指导性收费项目和标准的幼儿园。
本条例所称非普惠性民办幼儿园指普惠性民办幼儿园之外的其他民办幼儿园。
本条例所称幼儿园工作人员，是指幼儿园负责人、教师、保育员、卫生保健人员、安全保卫人员、炊事员和其他工作人员。
未满周岁 · 「不满六周岁」
-/
def check_4a2203e96636_59 := younger 6
theorem rule_4a2203e96636_59 (actual : Nat) : check_4a2203e96636_59 actual = true ↔ 0 < 6 - actual :=
  younger_gap 6 actual
example : (check_4a2203e96636_59 5, check_4a2203e96636_59 6, check_4a2203e96636_59 7) = (true, false, false) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第五十七条　违反本条例第二十六条第五款规定，生产经营单位的生产区域、生活区域、储存区域之间的距离不符合法律、法规和强制性标准规定的，由县级以上人民政府应急管理部门或者其他负有安全生产监督管理职责的部门责令限期改正，处五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款上限 · 「五万元以下的罚款」
-/
def check_685a58746ce8_57 := ceilingMet 5000000
theorem rule_685a58746ce8_57 (actual : Nat) : check_685a58746ce8_57 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_685a58746ce8_57 4999999, check_685a58746ce8_57 5000000, check_685a58746ce8_57 5000001) = (true, true, false) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第十四条　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）申请开展宗教教育培训，应当符合下列条件：
（一）有举办宗教教育培训的传统和正确的教育培训宗旨；
（二）有固定的能够满足教育培训要求的场地；
（三）有合格的授课人员；
（四）有必要的资金，资金来源渠道合法；
（五）有管理组织和负责人以及健全的管理制度。
宗教团体和寺观教堂开展培养宗教教职人员、学习时间在三个月以上的宗教教育培训，应当报设区的市以上宗教事务主管部门审批；学习时间不超过三个月的，应当在培训前将有关情况报举办地县级宗教事务主管部门。
数量上限 · 「不超过三个月」
-/
def check_761811f510b9_14 := ceilingMet 3
theorem rule_761811f510b9_14 (actual : Nat) : check_761811f510b9_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_761811f510b9_14 2, check_761811f510b9_14 3, check_761811f510b9_14 4) = (true, true, false) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第五十九条　假冒宗教教职人员进行宗教活动或者骗取钱财等违法活动的，由宗教事务主管部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_761811f510b9_59 := ceilingMet 1000000
theorem rule_761811f510b9_59 (actual : Nat) : check_761811f510b9_59 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_761811f510b9_59 999999, check_761811f510b9_59 1000000, check_761811f510b9_59 1000001) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文
第六条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
年满周岁 · 「年满六周岁」
-/
def check_32660792da83_6 := floorMet 6
theorem rule_32660792da83_6 (actual : Nat) : check_32660792da83_6 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_32660792da83_6 5, check_32660792da83_6 6, check_32660792da83_6 7) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第十一条　耕地的承包期为三十年。草地的承包期为三十年至五十年。林地的承包期为三十年至七十年；特殊林木的林地承包期，经国务院林业行政主管部门批准可以延长。荒山、荒沟、荒丘、荒滩的承包期不得超过五十年。
数量上限 · 「不得超过五十年」
-/
def check_f13257741bc5_11 := ceilingMet 50
theorem rule_f13257741bc5_11 (actual : Nat) : check_f13257741bc5_11 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_f13257741bc5_11 49, check_f13257741bc5_11 50, check_f13257741bc5_11 51) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第十九条　 
 不宜采取家庭承包方式的其他农村土地，其承包方案应当经村民会议或者村民代表会议三分之二以上成员的同意，并书面公布，公布时间不得少于十五日。
承包方案应当包括承包土地的名称、坐落、面积、用途、承包方式、承包主体、承包期限、起止日期以及其他应当注明的事项。采取公开协商方式承包的，其承包方案还应当包括承包底价。
数量下限 · 「不得少于十五日」
-/
def check_f13257741bc5_19 := floorMet 15
theorem rule_f13257741bc5_19 (actual : Nat) : check_f13257741bc5_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f13257741bc5_19 14, check_f13257741bc5_19 15, check_f13257741bc5_19 16) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第二十六条　 
 前条所列土地在未用于调整承包地之前，可以采取招标、拍卖、公开协商等方式发包，发包期不得超过三年。发包的收益应当用于本集体经济组织的公益事业，其使用情况应当每年向本集体经济组织成员公布一次，并接受监督。
承包地被依法征收或占用，承包户放弃经济补偿，要求继续承包土地的，可以在前条所列土地中调整解决。
数量上限 · 「不得超过三年」
-/
def check_f13257741bc5_26 := ceilingMet 3
theorem rule_f13257741bc5_26 (actual : Nat) : check_f13257741bc5_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f13257741bc5_26 2, check_f13257741bc5_26 3, check_f13257741bc5_26 4) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第二十七条　   对承包地进行调整，应当按照下列程序进行：
（一）需要调整承包地的农户向发包方提出书面申请；
（二）发包方提出调整方案，并依法经本集体经济组织成员的村民会议或者村民代表会议三分之二以上成员的同意；
（三）发包方将讨论通过的调整方案报乡（镇）人民政府或者街道办事处和县级人民政府农业、林业等行政主管部门批准；
（四）发包方组织实施调整方案。
比例下限 · 「三分之二以上」
-/
def check_f13257741bc5_27 := fractionMin 2 3
theorem rule_f13257741bc5_27 (total part : Nat) :
    check_f13257741bc5_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f13257741bc5_27 3 1, check_f13257741bc5_27 3 2, check_f13257741bc5_27 3 3, check_f13257741bc5_27 0 0, check_f13257741bc5_27 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第三十一条　 
 乡（镇）村公共设施、公益事业建设需要占用承包地的，应当经本集体经济组织成员的村民会议或者村民代表会议三分之二以上成员同意后，依法办理有关批准手续，并对承包方依法给予补偿。
因实施村镇规划需要调整农户宅基地，经依法批准使用本集体经济组织农户承包地的，集体经济组织应当在本办法第二十五条所列土地中调整解决，或者通过承包户之间互换承包地的方式解决。
比例下限 · 「三分之二以上」
-/
def check_f13257741bc5_31 := fractionMin 2 3
theorem rule_f13257741bc5_31 (total part : Nat) :
    check_f13257741bc5_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f13257741bc5_31 3 1, check_f13257741bc5_31 3 2, check_f13257741bc5_31 3 3, check_f13257741bc5_31 0 0, check_f13257741bc5_31 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文
第五十六条　违反本办法第十五条规定，擅自倾倒、堆放、丢弃、遗撒工业固体废物，或者未采取相应防范措施，造成工业固体废物扬散、流失、渗漏或者其他环境污染的，由生态环境主管部门责令改正，没收违法所得，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0f9032ecef29_56 := scaledBand 1 3
theorem rule_0f9032ecef29_56 (base paid : Nat) :
    check_0f9032ecef29_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0f9032ecef29_56 101 100, check_0f9032ecef29_56 101 101, check_0f9032ecef29_56 101 303, check_0f9032ecef29_56 101 304, check_0f9032ecef29_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文
第五十七条　违反本办法第三十九条第一款规定，从事屠宰加工的单位未及时收集、贮存、利用或者处置加工过程中产生的固体废物的，由生态环境主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_0f9032ecef29_57 := ceilingMet 10000000
theorem rule_0f9032ecef29_57 (actual : Nat) : check_0f9032ecef29_57 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_0f9032ecef29_57 9999999, check_0f9032ecef29_57 10000000, check_0f9032ecef29_57 10000001) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文
第五十八条　违反本办法第四十九条规定，擅自倾倒、堆放危险废物的，由县级以上人民政府生态环境主管部门责令改正，没收违法所得，处所需处置费用三倍以上五倍以下的罚款，所需处置费用不足二十万元的，按二十万元计算；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_0f9032ecef29_58 := scaledBand 3 5
theorem rule_0f9032ecef29_58 (base paid : Nat) :
    check_0f9032ecef29_58 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_0f9032ecef29_58 101 302, check_0f9032ecef29_58 101 303, check_0f9032ecef29_58 101 505, check_0f9032ecef29_58 101 506, check_0f9032ecef29_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第三十八条　土地补偿费、安置补助费主要用于被征地农户。被征收的土地已经确权到户的，土地补偿费的百分之八十以上归被征地农户所有，其余部分留给农村集体经济组织，安置补助费全部归被征地农户所有；被征收的土地未确权到户的，土地补偿费、安置补助费归农村集体经济组织所有。
归农村集体经济组织所有的土地补偿费、安置补助费以及留给农村集体经济组织的土地补偿费，由村民会议或者村民代表会议研究制定具体分配方案，并经到会人员的过半数同意方可通过。土地补偿费和安置补助费分配办法由省人民政府另行制定。
过半数 · 「过半数」
-/
def check_9f8569187095_38 := moreThanHalf
theorem rule_9f8569187095_38 (total yes : Nat) :
    check_9f8569187095_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9f8569187095_38 6 3, check_9f8569187095_38 6 4, check_9f8569187095_38 5 3, check_9f8569187095_38 5 6, check_9f8569187095_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第五十三条　符合本办法农村村民申请宅基地的，应当向村民小组一级农村集体经济组织提出申请；没有设立村民小组一级农村集体经济组织的，应当向村民小组提出申请。宅基地申请依法经村民小组一级农村集体经济组织或者村民小组集体讨论通过的，应当在本集体经济组织或者村民小组范围内进行公示，公示时间不少于五个工作日。公示无异议的，由村民委员会报乡镇人民政府审批；公示有异议的，由村民小组一级集体经济组织或者村民小组进行调查，经调查异议成立的，退回宅基地申请或者修改分配方案，再次予以公示；异议不成立的，按程序报乡镇人民政府审批。涉及占用农用地的，由乡镇人民政府向有批准权的人民政府提出农用地转用申请。
农村集中建设居民点的，在充分尊重村民意愿且符合村庄规划的前提下，由一个或者数个村一级农村集体经济组织或者村民委员会提出用地申请，经乡镇人民政府审核后，报设区的市、县（市）人民政府审批。涉及农用地转为建设用地的，应当依法办理转用审批手续。
数量下限 · 「不少于五个工作日」
-/
def check_9f8569187095_53 := floorMet 5
theorem rule_9f8569187095_53 (actual : Nat) : check_9f8569187095_53 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9f8569187095_53 4, check_9f8569187095_53 5, check_9f8569187095_53 6) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第二十五条　经土壤污染状况调查和风险评估，需要实施土壤污染风险管控、修复活动的，土壤污染责任人应当按照国家和省有关规定以及技术规范，制定风险管控和修复方案，明确管控标准、防治措施、修复目标，不得对土壤、地下水和周边环境造成新的污染。
污染地块的责任人或者土地使用权人应当将土壤污染状况调查报告、风险评估报告、风险管控方案和风险管控效果评估报告、治理修复方案和治理修复效果评估报告上传全国污染地块土壤环境管理系统。报告主要内容应当通过当地政府网站等便于公众知晓的方式向社会公开，其中效果评估报告公开时间不少于两个月。
数量下限 · 「不少于两个月」
-/
def check_f81f171ae96c_25 := floorMet 2
theorem rule_f81f171ae96c_25 (actual : Nat) : check_f81f171ae96c_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f81f171ae96c_25 1, check_f81f171ae96c_25 2, check_f81f171ae96c_25 3) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文
第十条　各级人民代表大会的代表中，应当有适当数量的妇女代表，并逐步提高妇女代表的比例。各级人民代表大会的代表候选人中，妇女代表候选人所占比例一般不少于百分之三十。
比例下限 · 「不少于百分之三十」
-/
def check_a8e4bc7c704c_10 := fractionMin 30 100
theorem rule_a8e4bc7c704c_10 (total part : Nat) :
    check_a8e4bc7c704c_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_a8e4bc7c704c_10 100 29, check_a8e4bc7c704c_10 100 30, check_a8e4bc7c704c_10 100 31, check_a8e4bc7c704c_10 0 0, check_a8e4bc7c704c_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文
第四十四条　县级以上人民政府采取多种措施，拓宽公益性岗位范围，开发服务型、管理型等不同类型的就业岗位。
政府投资开发的公益性岗位，应当优先安排符合岗位要求的就业困难人员，并在相应期限内给予社会保险补贴和岗位补贴。
就业困难人员在公益性岗位就业的，享受社会保险补贴和岗位补贴期限最长不超过3年，但距法定退休年龄不足5年的，补贴期限可以延长至退休。
数量上限 · 「不超过3年」
-/
def check_f70dffa541a2_44 := ceilingMet 3
theorem rule_f70dffa541a2_44 (actual : Nat) : check_f70dffa541a2_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f70dffa541a2_44 2, check_f70dffa541a2_44 3, check_f70dffa541a2_44 4) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文
第四十六条　县级以上人民政府建立法定劳动年龄内的家庭人员均处于失业状况的城市居民家庭（以下简称零就业家庭）的就业援助制度。
零就业家庭可以向住所地公共就业服务机构申请就业援助。公共就业服务机构经确认属实的，应当为该家庭中至少一人提供适当的就业岗位。
用人单位招用零就业家庭成员的，按照国家和省有关规定享受公益性岗位补贴、社会保险补贴和一次性就业奖励。
零就业家庭成员自主创业、组织起来就业或者通过非全日制用工等方式灵活就业的，按照国家和省有关规定享受社会保险补贴和一次性就业奖励。
零就业家庭子女考入技工学校、技师学院学习的，按照国家和省有关规定享受补贴。
数量下限 · 「至少一人」
-/
def check_f70dffa541a2_46 := floorMet 1
theorem rule_f70dffa541a2_46 (actual : Nat) : check_f70dffa541a2_46 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f70dffa541a2_46 0, check_f70dffa541a2_46 1, check_f70dffa541a2_46 2) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文
第二十九条　获准出境定居的归侨、侨眷，符合离休、退休、退职条件的，应按国家规定，每年提供一份境外生存证明，其离休金、退休金、退职金、养老保险金继续发放。不符合离休、退休、退职条件的，可以按照国家规定发给离职补助费。获准回本省定居并恢复工作的，应全部退还离职补助费，其出境前的工龄和入境后重新工作的工龄可合并计算。
归侨、侨眷出国留学、求职或出境定居的，对其承租的公房，可以与产权单位签订承租保留协议，但时间最长不超过二年。出境前已购的福利房，不受其所在单位服务年限的约定，已购房屋权属不变。
数量上限 · 「不超过二年」
-/
def check_e5efa481b26e_29 := ceilingMet 2
theorem rule_e5efa481b26e_29 (actual : Nat) : check_e5efa481b26e_29 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e5efa481b26e_29 1, check_e5efa481b26e_29 2, check_e5efa481b26e_29 3) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文
第二十三条　国有文物收藏单位之间因举办展览、科学研究等需要借用馆藏文物的，应当由借出单位报主管的文物行政部门备案。借用馆藏一级文物的，应当同时报国务院文物行政部门备案，并抄报省人民政府文物行政部门；借用馆藏二级、三级文物的，应当同时报省人民政府文物行政部门备案。
非国有文物收藏单位和其他单位举办展览需要借用国有馆藏文物的，借出单位应当依法履行审批程序。
文物收藏单位之间借用文物的，应当依法签订借用协议，协议约定的期限不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_13b2d9a92c3e_23 := ceilingMet 3
theorem rule_13b2d9a92c3e_23 (actual : Nat) : check_13b2d9a92c3e_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_13b2d9a92c3e_23 2, check_13b2d9a92c3e_23 3, check_13b2d9a92c3e_23 4) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文
第十一条　县级以上人民政府水行政主管部门会同发展改革、财政、林业、农业、国土资源、环保、交通运输、规划、住房城乡建设等部门编制水土保持规划，报本级人民政府批准后，由水行政主管部门组织实施。跨行政区域的水土保持规划，由共同的上一级人民政府水行政主管部门组织编制。
编制水土保持规划，应当采取座谈会、论证会、听证会、公布规划草案等方式征求有关单位、专家和公众的意见。向社会公布水土保持规划草案的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_7613982e552a_11 := floorMet 30
theorem rule_7613982e552a_11 (actual : Nat) : check_7613982e552a_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7613982e552a_11 29, check_7613982e552a_11 30, check_7613982e552a_11 31) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第二十三条　烟草专卖行政执法人员执法检查时不得少于两人，并佩戴徽章、出示省级以上烟草专卖行政主管部门签发的检查证件；未出示有效证件的，当事人有权拒绝检查。
数量下限 · 「不得少于两人」
-/
def check_88171c16cdfe_23 := floorMet 2
theorem rule_88171c16cdfe_23 (actual : Nat) : check_88171c16cdfe_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_88171c16cdfe_23 1, check_88171c16cdfe_23 2, check_88171c16cdfe_23 3) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第二十九条　违反本办法第十八条第一项规定的，由烟草专卖行政主管部门或者由其会同有关部门责令停止违法行为，没收生产、销售的假冒伪劣烟草专卖品、违法所得，以及用于生产、销售假冒伪劣烟草专卖品的工具、设备、原辅材料、包装物，并处以违法生产、销售假冒伪劣烟草专卖品货值金额一倍以上三倍以下的罚款；情节严重的，依法吊销生产许可证、营业执照和经营许可证。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_88171c16cdfe_29 := scaledBand 1 3
theorem rule_88171c16cdfe_29 (base paid : Nat) :
    check_88171c16cdfe_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_88171c16cdfe_29 101 100, check_88171c16cdfe_29 101 101, check_88171c16cdfe_29 101 303, check_88171c16cdfe_29 101 304, check_88171c16cdfe_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第三十条　违反本办法第十八条第二项规定的，由烟草、工商、海关行政主管部门没收违法所得和走私的烟草专卖品，并处以走私烟草专卖品货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_88171c16cdfe_30 := scaledBand 1 3
theorem rule_88171c16cdfe_30 (base paid : Nat) :
    check_88171c16cdfe_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_88171c16cdfe_30 101 100, check_88171c16cdfe_30 101 101, check_88171c16cdfe_30 101 303, check_88171c16cdfe_30 101 304, check_88171c16cdfe_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文
第五十四条　老年人享受以下文体休闲优待：
（一）免费进入公园、公共博物馆（院）、公共图书馆、文化馆（站）、美术馆、科技馆、纪念馆（纪念陵园）、名人故居等；
（二）依托公共资源建设、实施政府定价或者政府指导价管理的旅游景区、景点，对六十五周岁以上老年人免票，不满六十五周岁的老年人享受半价优惠；鼓励其他旅游景区、景点对老年人实行优惠票价或者免票；
（三）政府兴办或者集体投资兴办的各类老年人活动场所，向老年人免费开放；
（四）文化和旅游部门应当组织群众文化工作者免费指导老年人开展文化娱乐活动，公共文化场所应当为老年人文艺团体开展活动免费或者低收费提供场地；
（五）体育部门应当组织社会体育指导员免费指导老年人开展体育健身活动，公共体育场馆应当为老年人免费或者低收费提供活动场地，体育部门应当将留成的体育彩票公益金安排适当资金用于开展老年人体育活动。
未满周岁 · 「不满六十五周岁」
-/
def check_c7d8836680aa_54 := younger 65
theorem rule_c7d8836680aa_54 (actual : Nat) : check_c7d8836680aa_54 actual = true ↔ 0 < 65 - actual :=
  younger_gap 65 actual
example : (check_c7d8836680aa_54 64, check_c7d8836680aa_54 65, check_c7d8836680aa_54 66) = (true, false, false) := by decide

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文
第二十四条　县级以上人民政府应当采取措施，建立健全职业教育教师专业化培养培训体系，支持有条件的应用型本科高等学校转办职业技术师范类学校；加强高等学校职业技术师范类专业建设，引导支持综合性大学和工科类大学等参与职业教育教师培养；建立普通高等学校、职业学校与企业联合培养同时具备理论教学和实践教学能力的双师型教师机制。
职业学校应当落实五年一周期的教师全员轮训制度，每年组织教师参加不少于一个月的企业实践或者实训基地实训。
省级以上产教融合型企业、规模以上企业应当按照不低于企业职工岗位百分之二的比例，接纳职业学校、职业培训机构教师实践。
数量下限 · 「不少于一个月」
-/
def check_43547675e9f6_24 := floorMet 1
theorem rule_43547675e9f6_24 (actual : Nat) : check_43547675e9f6_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_43547675e9f6_24 0, check_43547675e9f6_24 1, check_43547675e9f6_24 2) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文
第二十九条　各级人民政府及有关部门、职业学校应当落实对职业学校学生的奖励和资助制度。
公办高等职业学校应当从事业收入中提取百分之四至百分之六的资金用于资助学生，公办中等职业学校应当从事业收入中提取一定比例的资金用于资助学生。民办职业学校应当从学费收入中提取不少于百分之五的资金，用于奖励和资助学生。
省人民政府财政、教育、人力资源社会保障等部门应当按照国家有关规定，结合本省实际，完善职业学校资助资金管理制度，规范资助资金管理使用。
比例下限 · 「不少于百分之五」
-/
def check_43547675e9f6_29 := fractionMin 5 100
theorem rule_43547675e9f6_29 (total part : Nat) :
    check_43547675e9f6_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_43547675e9f6_29 100 4, check_43547675e9f6_29 100 5, check_43547675e9f6_29 100 6, check_43547675e9f6_29 0 0, check_43547675e9f6_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第十三条　机动车维修单位承修外观损坏的车辆时，应当登记送修人身份证明及车辆号牌、发动机号码、车架号码，记录外观损坏部位和损坏程度。保存登记资料不少于六个月。发现有交通事故逃逸嫌疑的车辆，应当立即报告公安机关交通管理部门。
数量下限 · 「不少于六个月」
-/
def check_aef7a980b8d3_13 := floorMet 6
theorem rule_aef7a980b8d3_13 (actual : Nat) : check_aef7a980b8d3_13 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_aef7a980b8d3_13 5, check_aef7a980b8d3_13 6, check_aef7a980b8d3_13 7) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第三十二条　在没有划分机动车道、非机动车道、人行道的道路上，机动车在道路中间通行，非机动车靠右侧通行，行人应当靠边通行。从道路边缘线算起，行人通行路面宽度不超过一米，自行车不超过一点五米，其他非机动车不超过二点二米。
数量上限 · 「不超过一米」
-/
def check_aef7a980b8d3_32 := ceilingMet 1
theorem rule_aef7a980b8d3_32 (actual : Nat) : check_aef7a980b8d3_32 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_aef7a980b8d3_32 0, check_aef7a980b8d3_32 1, check_aef7a980b8d3_32 2) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第四十二条　驾驶非机动车应当遵守下列规定：\
（一）不得在机动车辆之间穿行；\
（二）不得在车行道上停车滞留；\
（三）有转向灯的，转弯时应当提前开启转向灯；\
（四）自行车在城市道路上行驶时，可以搭载一名十二周岁以下的未成年人；搭载学龄前儿童的，应当使用安全座椅；\
（五）驾驶自行车、三轮车必须年满十二周岁，驾驶电动自行车、残疾人机动轮椅车必须年满十六周岁。
年满周岁 · 「年满十二周岁」
-/
def check_aef7a980b8d3_42 := floorMet 12
theorem rule_aef7a980b8d3_42 (actual : Nat) : check_aef7a980b8d3_42 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_aef7a980b8d3_42 11, check_aef7a980b8d3_42 12, check_aef7a980b8d3_42 13) = (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文
第三十八条　违反本办法第二十五条第二款规定，未取得人工繁育许可证或者超越人工繁育许可证范围繁育省重点保护和 有重要生态、科学、社会价值的陆生野生动物的，由县级以上人民政府野生动物保护主管部门没收野生动物及其制品，并处野生动物及其制品价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_ef072dd92fd9_38 := scaledBand 1 5
theorem rule_ef072dd92fd9_38 (base paid : Nat) :
    check_ef072dd92fd9_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ef072dd92fd9_38 101 100, check_ef072dd92fd9_38 101 101, check_ef072dd92fd9_38 101 505, check_ef072dd92fd9_38 101 506, check_ef072dd92fd9_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文
第四十条　违反本办法第二十九条第二款、第三十条第一款、第三款、第三十二条第二款规定，非法出售、利用、运输、携带、寄递省重点保护和有重要生态、科学、社会价值的陆生野生动物及其制品的，由县级以上人民政府野生动物保护主管部门或者市场监督管理部门按照职责分工没收野生动物及其制品和违法所得，并处野生动物及其制品价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_ef072dd92fd9_40 := scaledBand 1 5
theorem rule_ef072dd92fd9_40 (base paid : Nat) :
    check_ef072dd92fd9_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ef072dd92fd9_40 101 100, check_ef072dd92fd9_40 101 101, check_ef072dd92fd9_40 101 505, check_ef072dd92fd9_40 101 506, check_ef072dd92fd9_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文
第四十八条　违反本办法第十四条、第二十条、第二十二条第三款、第三十四条第三款规定行为之一的，责令停止违法行为，清除障碍或者采取其他补救措施，可以处五万元以下罚款。
违反本办法第十四条规定，在长江流域内非法侵占河湖水域，或者违法利用、占用河湖岸线的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款上限 · 「五万元以下罚款」
-/
def check_e15fc4cfeab0_48 := ceilingMet 5000000
theorem rule_e15fc4cfeab0_48 (actual : Nat) : check_e15fc4cfeab0_48 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_e15fc4cfeab0_48 4999999, check_e15fc4cfeab0_48 5000000, check_e15fc4cfeab0_48 5000001) = (true, true, false) := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文
第四十九条　违反本办法第二十一条或者第三十六条规定行为之一的，责令纠正违法行为，采取补救措施，没收非法所得，可以并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_e15fc4cfeab0_49 := ceilingMet 2000000
theorem rule_e15fc4cfeab0_49 (actual : Nat) : check_e15fc4cfeab0_49 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e15fc4cfeab0_49 1999999, check_e15fc4cfeab0_49 2000000, check_e15fc4cfeab0_49 2000001) = (true, true, false) := by decide

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文
第四十五条　 
违反本条例第五条、第三十四条第二款规定， 被审计单位拒绝、阻碍审计检查，或者拒绝、拖延提供与财政收支、财务收支有关的资料的，由审计机关责令改正，可以通报批评，给予警告；拒不改正的，对被审计单位处以五万元以下的罚款；对负有直接责任的主管人员和其他直接责任人员，可以处二万元以下的罚款，审计机关认为应当给予处分的，向有关主管机关、单位提出给予处分的建议。
罚款上限 · 「五万元以下的罚款」
-/
def check_21f3867fc71d_45 := ceilingMet 5000000
theorem rule_21f3867fc71d_45 (actual : Nat) : check_21f3867fc71d_45 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_21f3867fc71d_45 4999999, check_21f3867fc71d_45 5000000, check_21f3867fc71d_45 5000001) = (true, true, false) := by decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文
第十三条　引江济淮工程及其涉及的饮用水水源地以及河道、航道、湖泊、调蓄水库、水闸、泵站等的保护范围，按照相关法律、法规的规定划定。
尚未划定保护范围的，由引江济淮工程沿线县级以上人民政府按照下列标准划定并予以公告：
（一）新开挖的无堤防河道为自管理范围边线向外延伸至五十米以内的区域；
（二）明渠输水工程为自管理范围边线向外延伸至三十米以内的区域；
（三）暗涵、管道等地下输水工程为工程设施垂直上方地面以及从其边线向外延伸至二十米以内的区域，其中穿越城区、镇区的不少于十米；
（四）穿越河流的倒虹吸、渡槽等交叉工程为从管理范围边线或者建筑物边线向交叉河道上游延伸至不少于二百米不超过五百米、向交叉河道下游延伸至不少于五百米不超过一千米以内的区域。
数量下限 · 「不少于十米」
-/
def check_69948308459d_13 := floorMet 10
theorem rule_69948308459d_13 (actual : Nat) : check_69948308459d_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_69948308459d_13 9, check_69948308459d_13 10, check_69948308459d_13 11) = (false, true, true) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第九条　年满十八周岁的男性公民，应当被征集服现役；当年未被征集的，在二十二周岁以前，仍可以被征集服现役。普通高等学校毕业生的征集年龄可以放宽至二十四周岁，研究生的征集年龄可以放宽至二十六周岁。
根据军队需要，可以按照前款规定征集女性公民服现役。
根据军队需要和本人自愿，可以征集年满十七周岁未满十八周岁的公民服现役。
年满周岁 · 「年满十八周岁」
-/
def check_57076d6f3e8a_9 := floorMet 18
theorem rule_57076d6f3e8a_9 (actual : Nat) : check_57076d6f3e8a_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_57076d6f3e8a_9 17, check_57076d6f3e8a_9 18, check_57076d6f3e8a_9 19) = (false, true, true) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第十四条　县级以上人民政府兵役机关负责本行政区域兵役登记工作。
县级人民政府兵役机关每年一月份应当发布兵役登记公告，组织机关、团体、企业事业组织和乡镇人民政府以及街道办事处，对本单位和本行政区域当年12月31日以前年满十八周岁的男性公民进行初次兵役登记。教育、公安、退役军人事务等部门和有关学校应当协助兵役机关组织开展公民兵役登记工作。
公民初次兵役登记由其户籍所在地县级人民政府兵役机关负责，可以采取网络登记的方式进行，也可以到兵役登记站（点）现场登记。本人因身体等特殊原因不能自主完成登记的，可以委托其亲属代为登记，户籍所在地乡镇人民政府以及街道办事处应当予以协助。
年满周岁 · 「年满十八周岁」
-/
def check_57076d6f3e8a_14 := floorMet 18
theorem rule_57076d6f3e8a_14 (actual : Nat) : check_57076d6f3e8a_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_57076d6f3e8a_14 17, check_57076d6f3e8a_14 18, check_57076d6f3e8a_14 19) = (false, true, true) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第二十七条　县级人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民姓名、年龄、学历，所在乡镇（街道）、院校，是否为优先征集对象等情况，公示期不少于五个工作日。对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_57076d6f3e8a_27 := floorMet 5
theorem rule_57076d6f3e8a_27 (actual : Nat) : check_57076d6f3e8a_27 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_57076d6f3e8a_27 4, check_57076d6f3e8a_27 5, check_57076d6f3e8a_27 6) = (false, true, true) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第三十八条　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行兵役义务，并处以本县（市、区）当年义务兵家庭优待金标准二倍以上五倍以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队的，依法予以处理；被军队除名的，并按照前款规定的标准处以罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_57076d6f3e8a_38 := scaledBand 2 5
theorem rule_57076d6f3e8a_38 (base paid : Nat) :
    check_57076d6f3e8a_38 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_57076d6f3e8a_38 101 201, check_57076d6f3e8a_38 101 202, check_57076d6f3e8a_38 101 505, check_57076d6f3e8a_38 101 506, check_57076d6f3e8a_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文
第三十一条　违反本条例第十八条第二款规定，擅自向社会发布旱情预报的，责令停止违法行为，采取补救措施，可并处五千元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚。
罚款上限 · 「五千元以下罚款」
-/
def check_38276d6bed22_31 := ceilingMet 500000
theorem rule_38276d6bed22_31 (actual : Nat) : check_38276d6bed22_31 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_38276d6bed22_31 499999, check_38276d6bed22_31 500000, check_38276d6bed22_31 500001) = (true, true, false) := by decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文
第十五条　教育督导采取经常性督导、专项督导和综合督导相结合的形式。
教育督导机构根据本行政区域内的学校布局设立教育督导责任区，指派督学对责任区内的学校实施经常性督导。督学的姓名、联系方式和督导事项应当向社会公布。
经常性督导可以采取课堂听课、资料查阅、座谈走访、问卷调查、校园查看、暗访等方式。督学对责任区内学校实施经常性督导每学期不得少于两次。
数量下限 · 「不得少于两次」
-/
def check_96c7bb66ac1e_15 := floorMet 2
theorem rule_96c7bb66ac1e_15 (actual : Nat) : check_96c7bb66ac1e_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_96c7bb66ac1e_15 1, check_96c7bb66ac1e_15 2, check_96c7bb66ac1e_15 3) = (false, true, true) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十二条　违反本条例第十八条第一款规定，互联网上网服务营业场所接纳未成年人的，由县级以上人民政府文化行政部门给予警告，并按每接纳1名未成年人罚款2000元的标准处罚，但罚款总额最高不得超过15000元。第二次接纳未成年人，或者一次接纳3名以上未成年人的，除按上述规定罚款外，责令停业整顿，停业整顿时间不少于一个月；第三次接纳未成年人，或者一次接纳8名以上未成年人，或者在规定营业时间以外接纳未成年人的，除按上述规定罚款外，吊销许可证。
数量下限 · 「不少于一个月」
-/
def check_fe34fe33036a_42 := floorMet 1
theorem rule_fe34fe33036a_42 (actual : Nat) : check_fe34fe33036a_42 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fe34fe33036a_42 0, check_fe34fe33036a_42 1, check_fe34fe33036a_42 2) = (false, true, true) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第十一条　使用无线电频率，应当向无线电管理机构提出书面申请。国家另有规定的，从其规定。
无线电管理机构受理申请后，应当根据国家和省规定的审批权限，在二十个工作日内作出许可或者不予许可的决定。予以许可的，颁发无线电频率使用许可证；不予许可的，书面通知申请人并说明理由。
无线电频率使用许可的期限不得超过十年。
数量上限 · 「不得超过十年」
-/
def check_679c8df46a00_11 := ceilingMet 10
theorem rule_679c8df46a00_11 (actual : Nat) : check_679c8df46a00_11 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_679c8df46a00_11 9, check_679c8df46a00_11 10, check_679c8df46a00_11 11) = (true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第十六条　因国家修改无线电频率划分规定，或者因公共利益的需要调整或者提前收回已许可的无线电频率的，无线电管理机构应当提前六个月发布公告，告知无线电频率使用者有关事项；给使用者造成损失的，依法给予补偿。
提前量 · 「提前六个月」
-/
def check_679c8df46a00_16 := leadDifference 6
theorem rule_679c8df46a00_16 (actual : Nat) : check_679c8df46a00_16 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_679c8df46a00_16 5, check_679c8df46a00_16 6, check_679c8df46a00_16 7) = (-1, 0, 1) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第四十七条　违反本条例第二十四条规定，为非法设置、使用无线电台（站）提供设备、场所、电源等便利条件的，由无线电管理机构责令改正；拒不改正的，可以处三万元以下的罚款。 
罚款上限 · 「三万元以下的罚款」
-/
def check_679c8df46a00_47 := ceilingMet 3000000
theorem rule_679c8df46a00_47 (actual : Nat) : check_679c8df46a00_47 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_679c8df46a00_47 2999999, check_679c8df46a00_47 3000000, check_679c8df46a00_47 3000001) = (true, true, false) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第十一条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。依照法律被剥夺政治权利的人除外。
计算村民的年龄以居民身份证为依据；无居民身份证的，以户籍登记为依据。
年满周岁 · 「年满十八周岁」
-/
def check_c9e3feb27a86_11 := floorMet 18
theorem rule_c9e3feb27a86_11 (actual : Nat) : check_c9e3feb27a86_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_c9e3feb27a86_11 17, check_c9e3feb27a86_11 18, check_c9e3feb27a86_11 19) = (false, true, true) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第二十二条　选举现场设发票处、秘密写票处。登记参加选举的村民凭选民证领取选票，由其本人到秘密写票处填写选票，然后投票。
登记参加选举的村民是文盲或者因残疾等原因不能填写选票的，由本人请信任的人代填选票。任何组织和个人不得指定人员代填选票。任何个人不得强行为登记参加选举的村民代填选票。
登记参加选举的村民，选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。每一村民接受委托不得超过三人。候选人不得接受委托投票。受委托人不得再委托他人代为投票。村民选举委员会应当公布委托人和受委托人的名单。
数量上限 · 「不得超过三人」
-/
def check_c9e3feb27a86_22 := ceilingMet 3
theorem rule_c9e3feb27a86_22 (actual : Nat) : check_c9e3feb27a86_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_c9e3feb27a86_22 2, check_c9e3feb27a86_22 3, check_c9e3feb27a86_22 4) = (true, true, false) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第二十九条　村民委员会成员任期内出缺的，应当及时补选，可以召开村民会议或者村民代表会议，参照本办法规定的选举程序进行。由村民代表会议补选的，应当有三分之二以上的组成人员参加投票，以获得赞成票多的当选，获得的赞成票应当超过所投票数的二分之一。
补选的村民委员会成员的任期，到本届村民委员会届满止。
比例下限 · 「三分之二以上」
-/
def check_c9e3feb27a86_29 := fractionMin 2 3
theorem rule_c9e3feb27a86_29 (total part : Nat) :
    check_c9e3feb27a86_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c9e3feb27a86_29 3 1, check_c9e3feb27a86_29 3 2, check_c9e3feb27a86_29 3 3, check_c9e3feb27a86_29 0 0, check_c9e3feb27a86_29 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第十条　县级以上人民政府林业行政主管部门应当每五年组织一次林业有害生物普查；对松材线虫病每年至少组织一次专项调查，重点区域不少于二次；对美国白蛾每年至少组织三次专项调查。普查和专项调查情况应当向本级人民政府和上级林业行政主管部门报告。
县级以上林业行政主管部门可以根据需要，及时组织其他重大林业有害生物的专项调查。
数量下限 · 「不少于二次」
-/
def check_60c97001bf12_10 := floorMet 2
theorem rule_60c97001bf12_10 (actual : Nat) : check_60c97001bf12_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_60c97001bf12_10 1, check_60c97001bf12_10 2, check_60c97001bf12_10 3) = (false, true, true) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第二十三条　农村集体经济组织统一经营的林权流转，应当将林权评估基价、流转期限、收入分配方案等，在本集体经济组织内公告不少于十五日，并经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意。其中，流转给本集体经济组织以外的单位和个人的，应当对流入方的资信情况和经营能力进行审查，通过招标、拍卖或者公开协商等方式选择流入方，其流转方案应当报乡级人民政府批准。
数量下限 · 「不少于十五日」
-/
def check_bad1e7055965_23 := floorMet 15
theorem rule_bad1e7055965_23 (actual : Nat) : check_bad1e7055965_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_bad1e7055965_23 14, check_bad1e7055965_23 15, check_bad1e7055965_23 16) = (false, true, true) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第三十五条　林权争议处理机构对受理的林权争议案件，应当调查核实证据，查阅、复制、调取有关文件和资料，询问有关人员，必要时，应当现场勘验；对重大、复杂的案件，申请人提出或者林权争议处理机构认为必要时，可以举行听证。
林权争议处理机构调查取证不得少于二人，并出示行政执法证件。被调查单位和人员应当配合，不得拒绝、阻挠。
数量下限 · 「不得少于二人」
-/
def check_bad1e7055965_35 := floorMet 2
theorem rule_bad1e7055965_35 (actual : Nat) : check_bad1e7055965_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bad1e7055965_35 1, check_bad1e7055965_35 2, check_bad1e7055965_35 3) = (false, true, true) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第三十七条　调解未达成协议的，林权争议处理机构应当自受理之日起三个月内提出处理意见，并报本级人民政府作出处理决定。情况复杂的，经本级人民政府批准，可以适当延长，并告知申请人和被申请人，延长期限最多不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_bad1e7055965_37 := ceilingMet 30
theorem rule_bad1e7055965_37 (actual : Nat) : check_bad1e7055965_37 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_bad1e7055965_37 29, check_bad1e7055965_37 30, check_bad1e7055965_37 31) = (true, true, false) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第四十三条　违反本条例第十七条规定，未按照批准的森林公园总体规划进行建设的，由县级以上人民政府林业行政主管部门责令停止建设，恢复原状；造成森林资源破坏的，赔偿损失，并处以被毁坏森林资源价值1倍以上5倍以下罚款。
倍数罚款 · 「1倍以上5倍以下罚款」
-/
def check_e7ee7db05ead_43 := scaledBand 1 5
theorem rule_e7ee7db05ead_43 (base paid : Nat) :
    check_e7ee7db05ead_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e7ee7db05ead_43 101 100, check_e7ee7db05ead_43 101 101, check_e7ee7db05ead_43 101 505, check_e7ee7db05ead_43 101 506, check_e7ee7db05ead_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文
第二十九条　故意损坏气象探测设施的，由有关气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_76b96af48ee4_29 := ceilingMet 5000000
theorem rule_76b96af48ee4_29 (actual : Nat) : check_76b96af48ee4_29 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_76b96af48ee4_29 4999999, check_76b96af48ee4_29 5000000, check_76b96af48ee4_29 5000001) = (true, true, false) := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文
第三十条　破坏气象探测环境的，由有关气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_76b96af48ee4_30 := ceilingMet 5000000
theorem rule_76b96af48ee4_30 (actual : Nat) : check_76b96af48ee4_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_76b96af48ee4_30 4999999, check_76b96af48ee4_30 5000000, check_76b96af48ee4_30 5000001) = (true, true, false) := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文
第三十二条　传播媒体向社会转播或者转登非气象主管机构所属气象台站直接提供的天气预报信息的，由有关气象主管机构按照权限责令改正，给予警告，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_76b96af48ee4_32 := ceilingMet 5000000
theorem rule_76b96af48ee4_32 (actual : Nat) : check_76b96af48ee4_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_76b96af48ee4_32 4999999, check_76b96af48ee4_32 5000000, check_76b96af48ee4_32 5000001) = (true, true, false) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第二十八条　 
 违反本条例第十四条第四款规定，经营活动妨碍水工程安全运行的，责令停止违法行为，采取补救措施，可处以二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_8c4a1da34f05_28 := ceilingMet 2000000
theorem rule_8c4a1da34f05_28 (actual : Nat) : check_8c4a1da34f05_28 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_8c4a1da34f05_28 1999999, check_8c4a1da34f05_28 2000000, check_8c4a1da34f05_28 2000001) = (true, true, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第三十九条　 
违反本条例第二十八条规定，侵占、毁坏水文监测设施或者未经批准擅自移动、擅自使用水文监测设施，尚未构成犯罪的，由省水文机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处五万元以下罚款；违反治安管理规定的，依法给予治安管理处罚。
罚款上限 · 「五万元以下罚款」
-/
def check_bca1ff00ceb9_39 := ceilingMet 5000000
theorem rule_bca1ff00ceb9_39 (actual : Nat) : check_bca1ff00ceb9_39 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_bca1ff00ceb9_39 4999999, check_bca1ff00ceb9_39 5000000, check_bca1ff00ceb9_39 5000001) = (true, true, false) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第四十条　 
违反本条例第三十条第一项至四项规定，在水文监测环境保护范围内从事禁止性活动，尚未构成犯罪的，由省水文机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一万元以下罚款；违反治安管理规定的，依法给予治安管理处罚。
罚款上限 · 「一万元以下罚款」
-/
def check_bca1ff00ceb9_40 := ceilingMet 1000000
theorem rule_bca1ff00ceb9_40 (actual : Nat) : check_bca1ff00ceb9_40 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_bca1ff00ceb9_40 999999, check_bca1ff00ceb9_40 1000000, check_bca1ff00ceb9_40 1000001) = (true, true, false) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第二十五条　违反本条例第六条第一款规定，生产、销售拼装的货运车辆或者生产、销售擅自改装的货运车辆的，由质量技术监督、工商行政管理部门没收违法生产、销售的货运车辆成品及配件，可以并处违法产品价值三倍以上五倍以下的罚款；有营业执照的，由工商行政管理部门吊销营业执照；没有营业执照的，由工商行政管理部门予以查封。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_63873c4e4175_25 := scaledBand 3 5
theorem rule_63873c4e4175_25 (base paid : Nat) :
    check_63873c4e4175_25 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_63873c4e4175_25 101 302, check_63873c4e4175_25 101 303, check_63873c4e4175_25 101 505, check_63873c4e4175_25 101 506, check_63873c4e4175_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第十三条　基础测绘成果实行定期更新制度，更新周期不超过二年。自然灾害多发地区，以及经济建设、国防建设、生态文明建设和社会发展急需的基础测绘成果应当及时更新。
县级以上人民政府自然资源主管部门应当及时组织收集有关行政区域界线、地名地址、水系、交通、居民点、电力、植被等地理信息的变化情况。有关部门和单位应当及时提供更新资料。
数量上限 · 「不超过二年」
-/
def check_90df118e1e40_13 := ceilingMet 2
theorem rule_90df118e1e40_13 (actual : Nat) : check_90df118e1e40_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_90df118e1e40_13 1, check_90df118e1e40_13 2, check_90df118e1e40_13 3) = (true, true, false) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第三十八条　违反本条例第二十六条规定，编制行政区域地图、导航电子地图或者公开发行的交通图、旅游图等专题地图收取标载费用的，由县级以上人民政府自然资源主管部门责令限期改正，没收违法所得；逾期不改正的，处标载费用一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_90df118e1e40_38 := scaledBand 1 2
theorem rule_90df118e1e40_38 (base paid : Nat) :
    check_90df118e1e40_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_90df118e1e40_38 101 100, check_90df118e1e40_38 101 101, check_90df118e1e40_38 101 202, check_90df118e1e40_38 101 203, check_90df118e1e40_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第五十九条　经营者有下列情形之一的，由履行工商行政管理职责的部门责令改正，有违法所得的，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得无法计算的，处以十万元以下的罚款；情节严重的，责令停业整顿：
（一）违反本条例第十八条第一项、第二项、第三项规定，侵害消费者自主选择权、公平交易权的；
（二）违反本条例第二十六条第一款规定，通过网络、电视、电话、邮购等方式销售的商品的质量、性能、规格等与广告内容不相符的；
（三）违反本条例第三十条第一款规定，向消费者收取押金或者保证金、安装材料费、暂停服务手续费，限定消费者购买指定的商品的；
（四）违反本条例第三十八条第二款规定，虚列服务项目，偷换零部件，或者更换不需要更换的零部件的。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_eb3019d1c5c5_59 := scaledBand 1 5
theorem rule_eb3019d1c5c5_59 (base paid : Nat) :
    check_eb3019d1c5c5_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_eb3019d1c5c5_59 101 100, check_eb3019d1c5c5_59 101 101, check_eb3019d1c5c5_59 101 505, check_eb3019d1c5c5_59 101 506, check_eb3019d1c5c5_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第四十三条　单位按照国家规定设有消防控制室的，实行二十四小时值班制度，每班不少于两人，并持证上岗。
数量下限 · 「不少于两人」
-/
def check_797aea3f5e44_43 := floorMet 2
theorem rule_797aea3f5e44_43 (actual : Nat) : check_797aea3f5e44_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_797aea3f5e44_43 1, check_797aea3f5e44_43 2, check_797aea3f5e44_43 3) = (false, true, true) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第六十条　物业服务企业应当向业主大会、业主委员会报告下列信息，并在物业管理区域内显著位置和智慧物业管理公共服务平台公告：
（一）物业服务企业的营业执照、投诉电话及物业服务企业和项目负责人等相关信息；
（二）物业服务内容和质量要求，收费项目、标准和方式，合同履行情况；
（三）电梯、消防等具有专业技术要求的设施设备的维修保养单位名称、联系方式、维修保养记录以及安全运行状况；
（四）二次供水设施清洗记录及水质检测情况；
（五）业主共有资金、专项维修资金的使用情况；
（六）物业服务用房使用情况；
（七）物业费收支情况；
（八）法律、法规规定和物业服务合同约定其他应当公告的信息。
前款第一项至第四项的事项应当持续公开；其他事项，应当每半年至少公示一次，公告期不少于三十日。
业主对公告内容提出异议的，物业服务企业应当及时答复。
数量下限 · 「不少于三十日」
-/
def check_4e5abe519af4_60 := floorMet 30
theorem rule_4e5abe519af4_60 (actual : Nat) : check_4e5abe519af4_60 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4e5abe519af4_60 29, check_4e5abe519af4_60 30, check_4e5abe519af4_60 31) = (false, true, true) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第六十三条　物业服务合同签订前，业主委员会应当将拟签订的物业服务合同在物业管理区域内显著位置公示，充分听取业主意见后，再提交业主大会通过。物业服务合同内容确需调整的，业主委员会应当将调整的内容在物业管理区域内显著位置公示，并按照业主大会规定的程序确认调整合同。
前款规定的公示时间不得少于十日。
物业服务企业应当按照物业服务合同指派项目负责人。更换项目负责人的，应当及时告知业主并在物业管理区域显著位置进行公示。
数量下限 · 「不得少于十日」
-/
def check_4e5abe519af4_63 := floorMet 10
theorem rule_4e5abe519af4_63 (actual : Nat) : check_4e5abe519af4_63 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_4e5abe519af4_63 9, check_4e5abe519af4_63 10, check_4e5abe519af4_63 11) = (false, true, true) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第六十四条　物业服务合同期限届满前六个月，业主委员会应当召开业主大会会议，讨论决定物业服务企业的聘用事宜。业主大会决定续聘的，应当在合同期限届满前与物业服务企业续订物业服务合同；业主大会决定不续聘的，应当提前六十日书面通知物业服务企业。
物业服务期限届满前，物业服务企业不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
提前解除物业服务合同的，提出解除合同的一方应当于六十日前书面通知合同另一方，在物业管理区域内显著位置公告，并书面告知所在地的县级人民政府物业管理主管部门、街道办事处（乡镇人民政府）。但是合同对通知期限另有约定的除外。
提前量 · 「提前六十日」
-/
def check_4e5abe519af4_64 := leadDifference 60
theorem rule_4e5abe519af4_64 (actual : Nat) : check_4e5abe519af4_64 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_4e5abe519af4_64 59, check_4e5abe519af4_64 60, check_4e5abe519af4_64 61) = (-1, 0, 1) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第九十三条　住宅物业、住宅小区内的非住宅物业或者住宅小区外与单幢住宅楼结构相连的非住宅物业的业主，应当在物业交付前交存专项维修资金。但是一个业主所有且与其他物业不具有共用部位、共用设施设备的除外。
业主交存的专项维修资金及其增值部分属于业主共有。经业主共同决定，可以用于电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造。设区的市、县（市）人民政府物业管理主管部门、业主委员会应当按照国家规定每年至少一次向业主公布专项维修资金的交存、使用、增值、结存等情况。
数量下限 · 「至少一次」
-/
def check_4e5abe519af4_93 := floorMet 1
theorem rule_4e5abe519af4_93 (actual : Nat) : check_4e5abe519af4_93 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4e5abe519af4_93 0, check_4e5abe519af4_93 1, check_4e5abe519af4_93 2) = (false, true, true) := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文
第二十三条　公安机关对特种行业进行检查时，执法人员不得少于两人，并应当出示证件。未出示证件的，经营者有权拒绝接受检查。
公安机关对特种行业进行检查，实行治安检查登记制度。检查结果由执法人员和被检查方签字确认。
数量下限 · 「不得少于两人」
-/
def check_87282fd196db_23 := floorMet 2
theorem rule_87282fd196db_23 (actual : Nat) : check_87282fd196db_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_87282fd196db_23 1, check_87282fd196db_23 2, check_87282fd196db_23 3) = (false, true, true) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第四十四条　产生污泥的单位和水体淤泥疏浚单位，应当按照国家规定的方式和标准对污泥进行安全处置，不得随意堆放和弃置污泥，不得将污泥排入水体；属于危险废弃物的，应当委托有专业资质的单位进行处置，并承担处置费用。
因生产工艺需要排放泥沙的，排放单位应当采取措施，并提前四十八小时通知下游地区，防止排放泥沙对下游地区饮用水水源造成污染。
提前量 · 「提前四十八小时」
-/
def check_9818ce7a0287_44 := leadDifference 48
theorem rule_9818ce7a0287_44 (actual : Nat) : check_9818ce7a0287_44 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_9818ce7a0287_44 47, check_9818ce7a0287_44 48, check_9818ce7a0287_44 49) = (-1, 0, 1) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第四十九条　除抢修、抢险作业外，禁止在城市市区从事下列活动：
（一）午间（中午十二点至十四点）和夜间（晚二十二点至晨六点）在噪声敏感建筑物集中区域内进行产生环境噪声污染，影响居民正常休息的施工、娱乐的；
（二）中考、高考等特殊期间，违反所在地生态环境主管部门的限制性规定，进行产生环境噪声污染活动的；
（三）在噪声敏感建筑物集中区域内从事切割、敲打、锤击等产生严重噪声污染的；
（四）在商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客、宣传商品和服务，以及在噪声敏感建筑物集中区域内使用高音广播喇叭的。
在城市市区噪声敏感建筑物集中区域内，因生产工艺等特殊需要必须连续作业，并产生环境噪声污染的建筑施工，施工单位应当持有县级以上人民政府或者有关主管部门的证明，提前二日公告附近居民，并告知所在地市、县（区）人民政府城市管理部门和生态环境主管部门。
提前量 · 「提前二日」
-/
def check_9818ce7a0287_49 := leadDifference 2
theorem rule_9818ce7a0287_49 (actual : Nat) : check_9818ce7a0287_49 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_9818ce7a0287_49 1, check_9818ce7a0287_49 2, check_9818ce7a0287_49 3) = (-1, 0, 1) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第二十三条　供电企业应当保障电能质量符合国家标准，在发电、供电系统正常运行的情况下，应当连续向用户供电，不得中断。因故需要停电的，供电企业应当按照下列要求事先通知用户或者进行公告：
（一）因供电设施计划检修需要停止供电时，应当提前7天通知用户或公告；
（二）因供电设施临时检修需要停止供电时，应当提前24小时公告并通知重要用户；
（三）因发电、供电系统发生故障需要停电、限电时，应当按照事先确定的限电序位进行停电或者限电。引起停电或限电的原因消除后，供电企业应当尽快恢复供电。
提前量 · 「提前7天」
-/
def check_d623e5a040e0_23 := leadDifference 7
theorem rule_d623e5a040e0_23 (actual : Nat) : check_d623e5a040e0_23 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_d623e5a040e0_23 6, check_d623e5a040e0_23 7, check_d623e5a040e0_23 8) = (-1, 0, 1) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第十八条　在《电动自行车安全技术规范》（GB17761-2018）实施前购买的不符合强制性国家标准的电动自行车，发放临时通行标识。临时通行期限自本条例施行之日起最长不超过三年，设区的市可以就具体期限作出规定。
取得临时通行标识的电动自行车，在临时通行期限内上道路行驶的，应当遵守本条例的规定。临时通行期满后，不得上道路行驶。
在省外取得临时通行标识但已超过其有效期的电动自行车，不得上道路行驶。
数量上限 · 「不超过三年」
-/
def check_8b0b2a698710_18 := ceilingMet 3
theorem rule_8b0b2a698710_18 (actual : Nat) : check_8b0b2a698710_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8b0b2a698710_18 2, check_8b0b2a698710_18 3, check_8b0b2a698710_18 4) = (true, true, false) := by decide

end LocalLaw.Supplement
