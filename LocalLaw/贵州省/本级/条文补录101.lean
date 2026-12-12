import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第二十六条　专利管理部门在处理专利侵权纠纷时，应当指定3名以上单数承办人员办理。
查处专利案件时，执法人员不得少于2名，应当出示执法证件，并遵守保密、回避等执法管理规定。
数量下限 · 「不得少于2名」
-/
def check_51601a62dbff_26 := floorMet 2
theorem rule_51601a62dbff_26 (actual : Nat) : check_51601a62dbff_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_51601a62dbff_26 1, check_51601a62dbff_26 2, check_51601a62dbff_26 3) = (false, true, true) := by decide

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文
第十一条　从事中医医疗活动的人员应当通过中医医师资格考试取得中医医师资格，并进行执业注册。中医执业医师可以在医疗机构中，按照注册执业范围开展医疗活动。
依法经考试取得医师资格的中医医师，可以在综合医院、妇幼保健机构、专科医院等医疗机构的临床科室执业，按照所注册专业开展诊疗活动。
以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经省人民政府中医药主管部门组织实践技能和效果考核合格后，即可取得中医医师资格；按照考核内容进行执业注册后，即可在注册的执业范围内，以个人开业的方式或者在医疗机构内从事中医医疗活动。医师资格考核注册管理按照国家有关规定执行，具体实施细则由省人民政府中医药主管部门制定。
民族自治地方可以根据上位法有关规定，结合实际，制定促进和规范本地方少数民族医药事业发展的办法。
数量下限 · 「至少两名」
-/
def check_4702428dd60a_11 := floorMet 2
theorem rule_4702428dd60a_11 (actual : Nat) : check_4702428dd60a_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4702428dd60a_11 1, check_4702428dd60a_11 2, check_4702428dd60a_11 3) = (false, true, true) := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文
第十八条　凡年满6周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。条件不具备的地区，可以推迟到7周岁。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，由县级人民政府教育行政部门或者乡镇人民政府、街道办事处批准。
年满周岁 · 「年满6周岁」
-/
def check_a3325c4dc336_18 := floorMet 6
theorem rule_a3325c4dc336_18 (actual : Nat) : check_a3325c4dc336_18 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_a3325c4dc336_18 5, check_a3325c4dc336_18 6, check_a3325c4dc336_18 7) = (false, true, true) := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文
第五十三条　学校应当加强学校体育、卫生工作，完善体育、卫生设施；保证学生每天在校体育锻炼的时间不少于1小时；对学生实施公共卫生教育，普及卫生常识，预防近视和常见疾病，使学生养成良好卫生习惯。
学校应当加强学生的心理、生理健康教育。有条件的学校应当设置心理咨询室，配备专业人员，为学生提供心理咨询、辅导。
数量下限 · 「不少于1小时」
-/
def check_a3325c4dc336_53 := floorMet 1
theorem rule_a3325c4dc336_53 (actual : Nat) : check_a3325c4dc336_53 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a3325c4dc336_53 0, check_a3325c4dc336_53 1, check_a3325c4dc336_53 2) = (false, true, true) := by decide

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文
第四条　本省行政区域内，年满18周岁至60周岁的男性公民和年满18周岁至55周岁的女性公民，除丧失劳动能力外，应当按照本条例的规定参加义务植树。
年满11周岁不满18周岁的未成年人，可以根据实际情况，有组织地就近参加力所能及的义务植树。
鼓励其他人员自愿参加义务植树。
年满周岁 · 「年满11周岁」
-/
def check_2893ef6bba5b_4 := floorMet 11
theorem rule_2893ef6bba5b_4 (actual : Nat) : check_2893ef6bba5b_4 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_2893ef6bba5b_4 10, check_2893ef6bba5b_4 11, check_2893ef6bba5b_4 12) = (false, true, true) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第三十八条　新建（改、扩建）煤矿及选煤厂应当节约土地、防止环境污染，禁止建设永久性煤矸石堆放场（库）。确需建设临时性堆放场（库）的，其占地规模应当与煤炭生产和洗选加工能力相匹配，原则上占地规模按照不超过三年储矸量设计，且必须有后续综合利用方案。煤矸石临时性堆放场（库）选址、设计、建设及运行管理应当符合国家相关要求。
鼓励对煤矸石进行井下充填、发电、生产建筑材料、回收矿产品、制取化工产品、筑路、土地复垦等多途径综合利用，因地制宜选择合理的综合利用方式，提高煤矸石综合利用率。
数量上限 · 「不超过三年」
-/
def check_560d0390d2af_38 := ceilingMet 3
theorem rule_560d0390d2af_38 (actual : Nat) : check_560d0390d2af_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_560d0390d2af_38 2, check_560d0390d2af_38 3, check_560d0390d2af_38 4) = (true, true, false) := by decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文
第七条　乡、民族乡、镇人民代表大会会议一般每年举行2次，每次会期不少于1天；有选举等重要事项时，会期适当增加。经过1/5以上代表提议，或者主席团认为必要时，可以临时召开本级人民代表大会会议。
乡、民族乡、镇人民代表大会会议，有2/3以上代表出席，始得举行。
数量下限 · 「不少于1天」
-/
def check_4e7888ee4e7a_7 := floorMet 1
theorem rule_4e7888ee4e7a_7 (actual : Nat) : check_4e7888ee4e7a_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4e7888ee4e7a_7 0, check_4e7888ee4e7a_7 1, check_4e7888ee4e7a_7 2) = (false, true, true) := by decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文
第十五条　乡、民族乡、镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过。
乡、民族乡、镇人民代表大会作出的决议、决定应当按照有关规定报上一级人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_4e7888ee4e7a_15 := moreThanHalf
theorem rule_4e7888ee4e7a_15 (total yes : Nat) :
    check_4e7888ee4e7a_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4e7888ee4e7a_15 6 3, check_4e7888ee4e7a_15 6 4, check_4e7888ee4e7a_15 5 3, check_4e7888ee4e7a_15 5 6, check_4e7888ee4e7a_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文
第十八条　主席团一般每季度召开1次会议。主席团会议有全体成员的过半数出席，始得举行。
主席团召开会议的时候，可以邀请本行政区域内的各级人民代表大会代表和有关单位负责人列席。
过半数 · 「过半数」
-/
def check_4e7888ee4e7a_18 := moreThanHalf
theorem rule_4e7888ee4e7a_18 (total yes : Nat) :
    check_4e7888ee4e7a_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4e7888ee4e7a_18 6 3, check_4e7888ee4e7a_18 6 4, check_4e7888ee4e7a_18 5 3, check_4e7888ee4e7a_18 5 6, check_4e7888ee4e7a_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文
第二十七条　乡、民族乡、镇人民代表大会代表培训工作一般由县级人民代表大会常务委员会负责，每届培训不少于1次，培训时间不少于3天。主席团也可以组织代表培训。
数量下限 · 「不少于1次」
-/
def check_4e7888ee4e7a_27 := floorMet 1
theorem rule_4e7888ee4e7a_27 (actual : Nat) : check_4e7888ee4e7a_27 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4e7888ee4e7a_27 0, check_4e7888ee4e7a_27 1, check_4e7888ee4e7a_27 2) = (false, true, true) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第五十六条　交通建设工程质量监督机构监督人员执法时，不得少于两人，并应当向被监督对象出示执法证件。
从业单位应当对监督检查工作给予配合，不得拒绝或者阻碍监督人员依法执行公务。
交通建设工程质量监督机构用于监督检查的车辆，应当设置统一的标志。
数量下限 · 「不得少于两人」
-/
def check_847767d81c15_56 := floorMet 2
theorem rule_847767d81c15_56 (actual : Nat) : check_847767d81c15_56 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_847767d81c15_56 1, check_847767d81c15_56 2, check_847767d81c15_56 3) = (false, true, true) := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文
第二十一条　交通运输综合行政执法由具有行政执法资格的执法人员实施。执法人员不得少于两人，法律另有规定的除外。
交通运输综合行政执法人员应当在法定权限范围内依照法定程序行使职权，按照规定穿着执法服装、佩戴执法标志、向当事人主动出示证件，并做到严格规范、公正文明执法。
数量下限 · 「不得少于两人」
-/
def check_b9bc408a4d77_21 := floorMet 2
theorem rule_b9bc408a4d77_21 (actual : Nat) : check_b9bc408a4d77_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b9bc408a4d77_21 1, check_b9bc408a4d77_21 2, check_b9bc408a4d77_21 3) = (false, true, true) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第二十五条　凡年满16周岁，有劳动能力和就业愿望的求职者，可以通过人力资源服务机构、人力资源信息网络、招聘洽谈会等渠道求职。
年满周岁 · 「年满16周岁」
-/
def check_2b19ec6605ac_25 := floorMet 16
theorem rule_2b19ec6605ac_25 (actual : Nat) : check_2b19ec6605ac_25 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_2b19ec6605ac_25 15, check_2b19ec6605ac_25 16, check_2b19ec6605ac_25 17) = (false, true, true) := by decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文
第九条　向省人民代表大会提出的议案,应当有案由、案据和方案。案由应当明确清楚,案据应当充分合理,方案应当有具体内容。属于地方性法规案的,应当同时提交法规草案文本及说明,并提供必要的材料。
以代表团名义提出的议案,应当由代表团全体代表的过半数通过,并由代表团团长签名；代表10人以上联名提出的议案,应当有领衔代表。
过半数 · 「过半数」
-/
def check_50fde4d989b9_9 := moreThanHalf
theorem rule_50fde4d989b9_9 (total yes : Nat) :
    check_50fde4d989b9_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50fde4d989b9_9 6 3, check_50fde4d989b9_9 6 4, check_50fde4d989b9_9 5 3, check_50fde4d989b9_9 5 6, check_50fde4d989b9_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文
第三十四条　对代表提出的建议,承办单位应当自建议交办之日起3个月内将办理结果书面答复代表；对会同办理的建议，会办单位应当在收到代表建议之日起2个月内将办理意见提供给主办单位。在规定时间内办理答复确有困难的,经交办机构批准可以适当延长答复期限,但是延长时间不得超过3个月。
数量上限 · 「不得超过3个月」
-/
def check_50fde4d989b9_34 := ceilingMet 3
theorem rule_50fde4d989b9_34 (actual : Nat) : check_50fde4d989b9_34 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_50fde4d989b9_34 2, check_50fde4d989b9_34 3, check_50fde4d989b9_34 4) = (true, true, false) := by decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文
第三十六条　代表对建议的答复结果不满意的,可以提出意见,由省人大选举任免联络委员会交有关机关和组织重新办理并答复,重新办理时间不得超过30日。
数量上限 · 「不得超过30日」
-/
def check_50fde4d989b9_36 := ceilingMet 30
theorem rule_50fde4d989b9_36 (actual : Nat) : check_50fde4d989b9_36 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_50fde4d989b9_36 29, check_50fde4d989b9_36 30, check_50fde4d989b9_36 31) = (true, true, false) := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文
第七条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_8e9648ee3ad4_7 := moreThanHalf
theorem rule_8e9648ee3ad4_7 (total yes : Nat) :
    check_8e9648ee3ad4_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8e9648ee3ad4_7 6 3, check_8e9648ee3ad4_7 6 4, check_8e9648ee3ad4_7 5 3, check_8e9648ee3ad4_7 5 6, check_8e9648ee3ad4_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文
第四十三条　表决议案由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当按照规定的方式参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_8e9648ee3ad4_43 := moreThanHalf
theorem rule_8e9648ee3ad4_43 (total yes : Nat) :
    check_8e9648ee3ad4_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8e9648ee3ad4_43 6 3, check_8e9648ee3ad4_43 6 4, check_8e9648ee3ad4_43 5 3, check_8e9648ee3ad4_43 5 6, check_8e9648ee3ad4_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第八条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
省人民代表大会举行会议的时候，省人民代表大会代表应当出席，因病或者其他特殊原因不能出席的，会前应当书面向省人民代表大会常务委员会请假并获得批准；未经批准两次不出席代表大会会议的，其代表资格依法终止。
会议期间不能出席大会全体会议和大会秘书处组织的其他会议和活动的，应当通过所在代表团向大会秘书处请假并获得批准；会议期间不能出席代表团会议的，应当向所在代表团请假。
大会秘书处有关工作机构负责向秘书长报告代表出席省人民代表大会会议的情况和缺席的原因。
比例下限 · 「三分之二以上」
-/
def check_98c09cfc92aa_8 := fractionMin 2 3
theorem rule_98c09cfc92aa_8 (total part : Nat) :
    check_98c09cfc92aa_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_98c09cfc92aa_8 3 1, check_98c09cfc92aa_8 3 2, check_98c09cfc92aa_8 3 3, check_98c09cfc92aa_8 0 0, check_98c09cfc92aa_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第十七条　主席团会议有三分之二以上的主席团成员出席，始得举行。主席团决定事项，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_98c09cfc92aa_17 := moreThanHalf
theorem rule_98c09cfc92aa_17 (total yes : Nat) :
    check_98c09cfc92aa_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98c09cfc92aa_17 6 3, check_98c09cfc92aa_17 6 4, check_98c09cfc92aa_17 5 3, check_98c09cfc92aa_17 5 6, check_98c09cfc92aa_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第三十条　向省人民代表大会提出的议案，应当有案由、案据和方案。属于地方性法规案的，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。修改法规的，还应当提交修改前后的对照文本。
省人民代表大会举行会议期间，代表团或者代表联名提出的议案，应当在主席团规定的议案截止时间之前提出，由各代表团送交大会秘书处；在议案截止时间后提出的，作为建议、批评和意见处理。议案内容不属于省人民代表大会职权范围的，由主席团决定作为建议、批评和意见处理。
代表团提出议案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_98c09cfc92aa_30 := moreThanHalf
theorem rule_98c09cfc92aa_30 (total yes : Nat) :
    check_98c09cfc92aa_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98c09cfc92aa_30 6 3, check_98c09cfc92aa_30 6 4, check_98c09cfc92aa_30 5 3, check_98c09cfc92aa_30 5 6, check_98c09cfc92aa_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第六十三条　省人民代表大会会议期间未办理完毕的建议、批评和意见，由省人民代表大会有关的专门委员会交有关机关继续办理，并进行督促检查。承办机关应当自代表建议、批评和意见交办之日起三个月内将办理结果书面答复代表；在规定时间内办理答复确有困难的，可以适当延长答复期限，但是延长时间不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_98c09cfc92aa_63 := ceilingMet 3
theorem rule_98c09cfc92aa_63 (actual : Nat) : check_98c09cfc92aa_63 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_98c09cfc92aa_63 2, check_98c09cfc92aa_63 3, check_98c09cfc92aa_63 4) = (true, true, false) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第六十四条　省人民代表大会代表对所提建议、批评和意见的答复不满意的，可以提出意见，由省人民代表大会有关的专门委员会交有关机关重新办理，并负责答复代表，重新办理时间不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_98c09cfc92aa_64 := ceilingMet 30
theorem rule_98c09cfc92aa_64 (actual : Nat) : check_98c09cfc92aa_64 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_98c09cfc92aa_64 29, check_98c09cfc92aa_64 30, check_98c09cfc92aa_64 31) = (true, true, false) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第三十三条　纠纷双方当事人人数较多的，应当推举代表人参加调解，每方代表人数不超过5人，并确定1名主要代表人。
数量上限 · 「不超过5人」
-/
def check_b073536c1d8f_33 := ceilingMet 5
theorem rule_b073536c1d8f_33 (actual : Nat) : check_b073536c1d8f_33 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_b073536c1d8f_33 4, check_b073536c1d8f_33 5, check_b073536c1d8f_33 6) = (true, true, false) := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文
第二十六条　城市新建民用建筑，建设单位违反国家有关规定不修建战时可以用于防空的地下室或者不按照规定缴纳易地建设费的，由县级以上人民防空主管部门对当事人给予警告，并责令其限期修建或者缴纳，并可处以10万元以下罚款。
罚款上限 · 「10万元以下罚款」
-/
def check_73200ebca73d_26 := ceilingMet 10000000
theorem rule_73200ebca73d_26 (actual : Nat) : check_73200ebca73d_26 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_73200ebca73d_26 9999999, check_73200ebca73d_26 10000000, check_73200ebca73d_26 10000001) = (true, true, false) := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第二十二条　违反本条例第九条规定的，由县级以上人民政府价格主管部门责令限期改正，可以处以5000元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_8eee5ecba6a4_22 := ceilingMet 500000
theorem rule_8eee5ecba6a4_22 (actual : Nat) : check_8eee5ecba6a4_22 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_8eee5ecba6a4_22 499999, check_8eee5ecba6a4_22 500000, check_8eee5ecba6a4_22 500001) = (true, true, false) := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第二十四条　违反本条例第十八条规定的，由县级以上人民政府价格主管部门按照下列规定处罚：
（一）违反第一项规定的，责令限期改正，没收违法所得，并可处以5000元以下罚款；
（二）违反第二、六项规定的，责令限期改正，予以警告；逾期不改正的，并可处以5万元以下罚款；
（三）违反第四项规定的，责令改正，没收违法所得，并处以违法所得5倍以下罚款；没有违法所得的，处以20万元以下罚款；情节严重的，责令停业整顿；
（四）违反第五项规定的，责令改正，没收违法所得，并处以违法所得5倍以下罚款；没有违法所得的，处以40万元以下罚款；情节严重的，责令停业整顿。
罚款上限 · 「5000元以下罚款」
-/
def check_8eee5ecba6a4_24 := ceilingMet 500000
theorem rule_8eee5ecba6a4_24 (actual : Nat) : check_8eee5ecba6a4_24 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_8eee5ecba6a4_24 499999, check_8eee5ecba6a4_24 500000, check_8eee5ecba6a4_24 500001) = (true, true, false) := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第二十五条　违反本条例第十九条规定的，由县级以上人民政府价格主管部门按照下列规定处罚：
（一）违反第一、二、三、四、五、六、七、八项规定的，责令改正，没收违法所得，并可处以违法所得5倍以下罚款；没有违法所得的，予以警告，并可处以10万元以下罚款；情节严重的，责令停业整顿；
（二）违反第九、十、十一、十二项规定的，责令退还，无法退还的，予以没收，并可处以违法所得5倍以下罚款；没有违法所得的，予以警告，并可处以20万元以下罚款；情节严重的，责令停业整顿，暂扣或者吊销《收费许可证》；
（三）违反第十三、十四项规定的，责令改正，没收违法所得，并可处以违法所得5倍以下罚款；没有违法所得的，予以警告，并可处以30万元以下罚款；情节严重的，责令停业整顿；
（四）违反第十五项规定的，责令改正，没收违法所得，并可处以违法所得5倍以下罚款；没有违法所得的，可以处以40万元以下罚款；情节严重的，责令停业整顿；
（五）违反第十六项规定的，责令改正，没收违法所得，并可处以违法所得5倍以下罚款；没有违法所得的，予以警告，并可处以30万元以下的罚款；情节严重的，责令停业整顿，暂扣或者吊销《收费许可证》。
罚款上限 · 「10万元以下罚款」
-/
def check_8eee5ecba6a4_25 := ceilingMet 10000000
theorem rule_8eee5ecba6a4_25 (actual : Nat) : check_8eee5ecba6a4_25 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_8eee5ecba6a4_25 9999999, check_8eee5ecba6a4_25 10000000, check_8eee5ecba6a4_25 10000001) = (true, true, false) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第十条　企业方协商代表由企业法定代表人确定。
职工方协商代表由企业工会提名，并经职工代表大会或者职工大会通过。
尚未建立工会的企业，职工方协商代表由上一级工会指导企业职工民主推荐，并经半数以上职工同意。
比例下限 · 「半数以上」
-/
def check_4b1ba96c0783_10 := fractionMin 1 2
theorem rule_4b1ba96c0783_10 (total part : Nat) :
    check_4b1ba96c0783_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_4b1ba96c0783_10 2 0, check_4b1ba96c0783_10 2 1, check_4b1ba96c0783_10 2 2, check_4b1ba96c0783_10 0 0, check_4b1ba96c0783_10 2 3) =
    (false, true, true, false, false) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第十六条　职工方协商代表未依法履行职责的，职工代表大会或者职工大会有权进行更换。尚未建立职工代表大会或者职工大会的企业，经半数以上职工同意，可以变更职工方协商代表。
比例下限 · 「半数以上」
-/
def check_4b1ba96c0783_16 := fractionMin 1 2
theorem rule_4b1ba96c0783_16 (total part : Nat) :
    check_4b1ba96c0783_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_4b1ba96c0783_16 2 0, check_4b1ba96c0783_16 2 1, check_4b1ba96c0783_16 2 2, check_4b1ba96c0783_16 0 0, check_4b1ba96c0783_16 2 3) =
    (false, true, true, false, false) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第二十五条　双方协商代表就工资集体协商事项达成一致后，应当形成工资集体合同草案提交职工代表大会或者职工大会审议通过；尚未建立职工代表大会或者职工大会的，应当经半数以上职工同意。
工资集体合同草案通过后，由企业方制作工资集体合同文本，双方首席代表签字盖章。
集体合同草案未通过的，重新协商。
比例下限 · 「半数以上」
-/
def check_4b1ba96c0783_25 := fractionMin 1 2
theorem rule_4b1ba96c0783_25 (total part : Nat) :
    check_4b1ba96c0783_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_4b1ba96c0783_25 2 0, check_4b1ba96c0783_25 2 1, check_4b1ba96c0783_25 2 2, check_4b1ba96c0783_25 0 0, check_4b1ba96c0783_25 2 3) =
    (false, true, true, false, false) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第三十五条　依法签订的工资集体合同对企业以及企业全体职工具有约束力，协商双方首席代表应当每年至少1次向职工代表大会或者职工大会报告工资集体合同履行情况，接受人力资源和社会保障行政部门和上级工会的指导、监督。
数量下限 · 「至少1次」
-/
def check_4b1ba96c0783_35 := floorMet 1
theorem rule_4b1ba96c0783_35 (actual : Nat) : check_4b1ba96c0783_35 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4b1ba96c0783_35 0, check_4b1ba96c0783_35 1, check_4b1ba96c0783_35 2) = (false, true, true) := by decide

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文
第九条　职工（代表）大会应当有全体职工（代表）三分之二以上出席，方可召开。
由职工（代表）大会选举、表决的事项，获得应到会职工（代表）的过半数同意方可通过。选举或者对重大事项的表决，应当采用无记名投票的方式。
职工（代表）大会通过的决议、决定应当符合法律、法规的规定，需要修改、变更时，应当按照法定程序重新审议、表决。
过半数 · 「过半数」
-/
def check_4217b32fbe9f_9 := moreThanHalf
theorem rule_4217b32fbe9f_9 (total yes : Nat) :
    check_4217b32fbe9f_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4217b32fbe9f_9 6 3, check_4217b32fbe9f_9 6 4, check_4217b32fbe9f_9 5 3, check_4217b32fbe9f_9 5 6, check_4217b32fbe9f_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第十一条　已建立企业工会或者乡、镇、街道等基层工会组织的，职工方首席代表由工会主席或者工会主席书面委托的代表担任，其他代表应当由职工代表大会或者职工大会民主推举产生。
尚未建立工会的企业，职工方协商代表由职工选举或者由上一级工会组织指导职工民主推举产生，并且必须得到半数以上职工的同意。首席代表由协商代表推举产生。
企业中女职工和少数民族职工较多的，职工方协商代表中应当有女代表和少数民族代表。
比例下限 · 「半数以上」
-/
def check_6b718a41a3f5_11 := fractionMin 1 2
theorem rule_6b718a41a3f5_11 (total part : Nat) :
    check_6b718a41a3f5_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_6b718a41a3f5_11 2 0, check_6b718a41a3f5_11 2 1, check_6b718a41a3f5_11 2 2, check_6b718a41a3f5_11 0 0, check_6b718a41a3f5_11 2 3) =
    (false, true, true, false, false) := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文
第六十八条　制定与市场主体生产经营活动密切相关的地方性法规、政府规章、行政规范性文件，应当充分听取市场主体、行业协会商会的意见。除依法需要保密的外，应当通过网络、报纸等向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_dfdc5c01499e_68 := floorMet 30
theorem rule_dfdc5c01499e_68 (actual : Nat) : check_dfdc5c01499e_68 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfdc5c01499e_68 29, check_dfdc5c01499e_68 30, check_dfdc5c01499e_68 31) = (false, true, true) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文
第十六条　财政资金设立的研究开发机构、高等院校应当通过协议定价、在技术市场上挂牌交易、拍卖等方式确定职务科技成果转化的价格。
采用协议定价方式确定转化价格的，研究开发机构、高等院校应当通知科技成果完成人参与协商，并于协议签订前，在本单位公示拟交易的科技成果名称和交易价格，公示期不少于十五日。
对协议定价拟交易的事项提出异议的，单位应当按照事先公开的异议处理程序和办法进行处理。
数量下限 · 「不少于十五日」
-/
def check_cbe903034ad2_16 := floorMet 15
theorem rule_cbe903034ad2_16 (actual : Nat) : check_cbe903034ad2_16 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_cbe903034ad2_16 14, check_cbe903034ad2_16 15, check_cbe903034ad2_16 16) = (false, true, true) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文
第四十二条　财政资金设立的研究开发机构、高等院校应当制定转化科技成果收益分配制度，并在本单位公开相关制度。依法对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照以下规定执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例用于奖励；
（二）以科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例用于奖励；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例用于奖励；
（四）在研究开发和科技成果转化中做出主要贡献的人员，获得奖励的份额不低于奖励总额的百分之五十。
前款所称净收入，是指科技成果技术合同成交额扣除完成本次交易的直接成本后的净值。
对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。对科技人员的奖励情况，应当在所在单位公示。
比例下限 · 「不低于百分之十」
-/
def check_cbe903034ad2_42 := fractionMin 10 100
theorem rule_cbe903034ad2_42 (total part : Nat) :
    check_cbe903034ad2_42 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_cbe903034ad2_42 100 9, check_cbe903034ad2_42 100 10, check_cbe903034ad2_42 100 11, check_cbe903034ad2_42 0 0, check_cbe903034ad2_42 100 101) =
    (false, true, true, false, false) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文
第四十六条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由有关行政部门按其职责分工责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上二倍以下罚款；属于国家工作人员的，依法给予处分。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_cbe903034ad2_46 := scaledBand 1 2
theorem rule_cbe903034ad2_46 (base paid : Nat) :
    check_cbe903034ad2_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cbe903034ad2_46 101 100, check_cbe903034ad2_46 101 101, check_cbe903034ad2_46 101 202, check_cbe903034ad2_46 101 203, check_cbe903034ad2_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文
第四十七条　科技中介服务机构及其从业人员违反本条例规定，故意提供虚假的信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由有关行政部门按其职责分工责令改正，没收违法所得，并处以违法所得一倍以上二倍以下罚款；情节严重的，由登记机关依法吊销营业执照。
科技中介服务机构及其从业人员违反本条例规定，泄露国家秘密、商业秘密和技术秘密的，依法承担相应法律责任。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_cbe903034ad2_47 := scaledBand 1 2
theorem rule_cbe903034ad2_47 (base paid : Nat) :
    check_cbe903034ad2_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cbe903034ad2_47 101 100, check_cbe903034ad2_47 101 101, check_cbe903034ad2_47 101 202, check_cbe903034ad2_47 101 203, check_cbe903034ad2_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第二十一条　保健用品销售者应当建立保健用品进货查验台账，如实记录保健用品的名称、规格、数量、生产批号、保质期、供货者名称及联系方式、进货日期等内容。
保健用品进货查验台账应当真实，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_a61d605622df_21 := floorMet 2
theorem rule_a61d605622df_21 (actual : Nat) : check_a61d605622df_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a61d605622df_21 1, check_a61d605622df_21 2, check_a61d605622df_21 3) = (false, true, true) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第四十二条　违反本条例第十五条第二款规定的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处以该部分设施建设所需费用1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_ab2b47c563df_42 := scaledBand 1 3
theorem rule_ab2b47c563df_42 (base paid : Nat) :
    check_ab2b47c563df_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ab2b47c563df_42 101 100, check_ab2b47c563df_42 101 101, check_ab2b47c563df_42 101 303, check_ab2b47c563df_42 101 304, check_ab2b47c563df_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第三十五条　公共图书馆的每周开放时间：
（一）省公共图书馆不少于72小时；
（二）市州公共图书馆不少于63小时；
（三）县（市、区）公共图书馆不少于56小时；
（四）乡镇（街道）、村（社区）图书馆（室）不少于48小时。
公共图书馆应当根据公众需求，推行错时开放。
公共图书馆在公休日应当开放，在国家法定节假日应当有开放时间。
数量下限 · 「不少于72小时」
-/
def check_3b1abaed1961_35 := floorMet 72
theorem rule_3b1abaed1961_35 (actual : Nat) : check_3b1abaed1961_35 actual = true ↔ 72 - actual = 0 :=
  floor_gap 72 actual
example : (check_3b1abaed1961_35 71, check_3b1abaed1961_35 72, check_3b1abaed1961_35 73) = (false, true, true) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文
第十六条　县级以上人民政府应当确定公路两侧边沟（截水沟、坡脚护坡道）外缘、桥梁垂直投影面外缘起不少于1米的公路用地。
村道用地范围由村民会议或者村民代表会议参照前款规定确定。
数量下限 · 「不少于1米」
-/
def check_fe13ece2359a_16 := floorMet 1
theorem rule_fe13ece2359a_16 (actual : Nat) : check_fe13ece2359a_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fe13ece2359a_16 0, check_fe13ece2359a_16 1, check_fe13ece2359a_16 2) = (false, true, true) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文
第五十九条　经流动检测认定的违法超限运输车辆，拒不服从本条例第三十九条第二款规定的引导接受处理，故意堵塞公路或者强行继续行驶的，由公路管理机构强制拖离或者扣押车辆，处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_fe13ece2359a_59 := ceilingMet 3000000
theorem rule_fe13ece2359a_59 (actual : Nat) : check_fe13ece2359a_59 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_fe13ece2359a_59 2999999, check_fe13ece2359a_59 3000000, check_fe13ece2359a_59 3000001) = (true, true, false) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第六十五条　国家机关、企业事业单位和社会组织职工年满60周岁的父母或者由其赡养的老年人患病住院的，鼓励所在单位结合本单位的实际情况，依据医院开具的疾病证明，给予职工陪护假。职工是独生子女的，每年陪护假累计不超过15天；职工是非独生子女的，每年陪护假累计不超过7天。职工在陪护假期间的工资照发，福利待遇不变，不影响考勤、考核和晋级、晋职、提薪。
年满周岁 · 「年满60周岁」
-/
def check_452161a4cf5b_65 := floorMet 60
theorem rule_452161a4cf5b_65 (actual : Nat) : check_452161a4cf5b_65 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_452161a4cf5b_65 59, check_452161a4cf5b_65 60, check_452161a4cf5b_65 61) = (false, true, true) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第八十四条　违反本条例规定，建设单位未按照规定将城镇居住区配套养老服务设施以及有关建设资料全部无偿移交所在地县级人民政府的，由县级以上人民政府住房城乡建设部门责令限期改正；逾期不改正的，处以配套养老服务设施建设工程造价2倍以上5倍以下罚款。
倍数罚款 · 「2倍以上5倍以下罚款」
-/
def check_452161a4cf5b_84 := scaledBand 2 5
theorem rule_452161a4cf5b_84 (base paid : Nat) :
    check_452161a4cf5b_84 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_452161a4cf5b_84 101 201, check_452161a4cf5b_84 101 202, check_452161a4cf5b_84 101 505, check_452161a4cf5b_84 101 506, check_452161a4cf5b_84 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第八十七条　违反本条例规定，单位或者个人采取虚报、隐瞒、伪造等手段，骗取政府养老服务补贴、补助、奖励的，由县级以上人民政府民政部门责令退回，并处以骗取资金数额1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_452161a4cf5b_87 := scaledBand 1 3
theorem rule_452161a4cf5b_87 (base paid : Nat) :
    check_452161a4cf5b_87 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_452161a4cf5b_87 101 100, check_452161a4cf5b_87 101 101, check_452161a4cf5b_87 101 303, check_452161a4cf5b_87 101 304, check_452161a4cf5b_87 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文
第三十二条　违反本条例第八条第三款规定，擅自移动、损毁禁止生产区标示牌的，由县级以上人民政府农业行政主管部门责令限期改正，可以处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_3e277fbdb6ae_32 := ceilingMet 100000
theorem rule_3e277fbdb6ae_32 (actual : Nat) : check_3e277fbdb6ae_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_3e277fbdb6ae_32 99999, check_3e277fbdb6ae_32 100000, check_3e277fbdb6ae_32 100001) = (true, true, false) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第三十八条　供水单位因工程施工、供水设施检修等原因确需临时停止供水的，应当提前二十四小时通知用水户。
因发生灾害或者紧急事故不能提前通知的，供水单位应当及时抢修并发布紧急停水公告，尽快恢复正常供水。连续超过四十八小时不能恢复正常供水的，供水单位应当采取应急供水措施，保证用水户基本生活用水，并报告所在地乡镇人民政府、街道办事处和县级人民政府水行政主管部门。
提前量 · 「提前二十四小时」
-/
def check_3d1bfafba0a0_38 := leadDifference 24
theorem rule_3d1bfafba0a0_38 (actual : Nat) : check_3d1bfafba0a0_38 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_3d1bfafba0a0_38 23, check_3d1bfafba0a0_38 24, check_3d1bfafba0a0_38 25) = (-1, 0, 1) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第十五条　动物饲养场、活畜禽交易市场、动物隔离场、动物诊疗机构、屠宰厂（场、点）以及动物产品加工场所等应当建立健全动物防疫制度，配备清洗消毒设施设备，对场地、设施设备以及交通工具进行清洗、消毒。
活畜禽交易市场的开办者应当制定并实行定期清洗、消毒制度，按照有关规定对市场进行每日清洗、每周消毒。
活畜禽交易市场的开办者应当建立清洗、消毒档案，保存期限不得少于1年。
数量下限 · 「不得少于1年」
-/
def check_77cfc6987009_15 := floorMet 1
theorem rule_77cfc6987009_15 (actual : Nat) : check_77cfc6987009_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_77cfc6987009_15 0, check_77cfc6987009_15 1, check_77cfc6987009_15 2) = (false, true, true) := by decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文
第十八条　监督检查部门在调查涉嫌不正当竞争行为时，执法人员不得少于两人，并应当出示执法证件。对不出示执法证件的，被调查的经营者、利害关系人、其他有关单位和个人有权拒绝调查。
监督检查部门及其工作人员对调查中知悉的商业秘密、个人隐私和个人信息依法负有保密义务，不得泄露或者非法向他人提供。
数量下限 · 「不得少于两人」
-/
def check_023d3308a771_18 := floorMet 2
theorem rule_023d3308a771_18 (actual : Nat) : check_023d3308a771_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_023d3308a771_18 1, check_023d3308a771_18 2, check_023d3308a771_18 3) = (false, true, true) := by decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文
第二十五条　妨害监督检查部门依法履行职责，拒绝、阻碍调查的，由监督检查部门责令改正，对个人可以处一万元以下的罚款，对单位可以处十万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_023d3308a771_25 := ceilingMet 1000000
theorem rule_023d3308a771_25 (actual : Nat) : check_023d3308a771_25 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_023d3308a771_25 999999, check_023d3308a771_25 1000000, check_023d3308a771_25 1000001) = (true, true, false) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文
第十二条　供电企业用电检查人员现场检查发现确有窃电行为的，应当予以制止，可以向窃电的用户开具省级供电企业统一印制的《违章用电、窃电通知书》，要求该用户按所窃电量和供用电合同补交电费及违约使用电费。拒绝承担窃电责任或者不停止窃电行为的，供电企业应当报请当地电力行政管理部门依法处理，并可以根据有关规定和供用电合同的约定，在通知用户后，按照下列程序中止供电：
（一）对二百二十伏居民照明用户和二百二十/三百八十伏非居民照明、营业照明及动力用户或者十千伏用户，经供电企业的用电检查部门负责人批准；
（二）对三十五千伏以上用户，经供电企业负责人批准，并报电力行政管理部门备案；
（三）对与社会公共利益密切相关的用户，供电企业必须报经电力行政管理部门批准。
供电企业对窃电的用户中止供电时，不得影响其他用户正常用电。
被中止供电的用户承担了窃电责任，并停止窃电行为的，供电企业应当立即向其恢复供电，最迟不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_2774958a63df_12 := ceilingMet 24
theorem rule_2774958a63df_12 (actual : Nat) : check_2774958a63df_12 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_2774958a63df_12 23, check_2774958a63df_12 24, check_2774958a63df_12 25) = (true, true, false) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第十五条　经论证符合认定标准的古树名木大树应当由古树名木大树所在地县级人民政府古树名木大树主管部门进行公示，公示时间不少于15日。对公示有异议的，应当在公示期满前向认定部门提出异议，认定部门应当组织复查并作出决定。
数量下限 · 「不少于15日」
-/
def check_e79eae5b1b8a_15 := floorMet 15
theorem rule_e79eae5b1b8a_15 (actual : Nat) : check_e79eae5b1b8a_15 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e79eae5b1b8a_15 14, check_e79eae5b1b8a_15 15, check_e79eae5b1b8a_15 16) = (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十七条　司法鉴定意见书出具后，发现有下列情形之一的，司法鉴定机构可以进行补正：
（一）图像、谱图、表格不清晰的；
（二）签名、盖章或者编号不符合制作要求的；
（三）文字表达有瑕疵或者错别字，但是不影响司法鉴定意见的。
补正应当在原司法鉴定意见书上进行，由至少一名司法鉴定人在补正处签名。必要时，可以出具补正书。
对司法鉴定意见书进行补正，不得改变司法鉴定意见的原意。
数量下限 · 「至少一名」
-/
def check_7c4598d5db53_37 := floorMet 1
theorem rule_7c4598d5db53_37 (actual : Nat) : check_7c4598d5db53_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7c4598d5db53_37 0, check_7c4598d5db53_37 1, check_7c4598d5db53_37 2) = (false, true, true) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第五十条　未依法取得司法鉴定人执业证或者司法鉴定许可证，从事司法鉴定业务的，由省人民政府司法行政部门责令其停止司法鉴定活动，没收违法所得，并处以违法所得一倍以上三倍以下的罚款，罚款总额最高不得超过三万元。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_7c4598d5db53_50 := scaledBand 1 3
theorem rule_7c4598d5db53_50 (base paid : Nat) :
    check_7c4598d5db53_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7c4598d5db53_50 101 100, check_7c4598d5db53_50 101 101, check_7c4598d5db53_50 101 303, check_7c4598d5db53_50 101 304, check_7c4598d5db53_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第十二条　地方各级人民代表大会的代表名额，按照《选举法》的规定确定：
（一）省的代表名额基数为350名，每15万人可以增加1名代表；
（二）设区的市、自治州的代表名额基数为240名，每2万5千人可以增加1名代表；
（三）县级的代表名额基数为140名，每5千人可以增加1名代表；人口超过155万的，代表总名额不得超过450名；人口不足5万的，代表总名额可以少于140名；
（四）乡级的代表名额基数为45名，每1500人可以增加1名代表；但是，代表总名额不得超过160名；人口不足2千的，代表总名额可以少于45名。
按照前款规定的地方各级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为地方各级人民代表大会的代表总名额。
聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额另加5%。
数量上限 · 「不得超过450名」
-/
def check_e5d95655f0a8_12 := ceilingMet 450
theorem rule_e5d95655f0a8_12 (actual : Nat) : check_e5d95655f0a8_12 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_e5d95655f0a8_12 449, check_e5d95655f0a8_12 450, check_e5d95655f0a8_12 451) = (true, true, false) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第二十一条　选民登记按选区进行。选民一般应当在本人工作单位或者户口所在地的选区登记。
经登记确认的选民资格长期有效。每次选举前对上次选民登记以后新满18周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记。对选民经登记后迁出原选区的，列入新迁入地选区选民名单；对死亡的和依照法律被剥夺政治权利的人，从选民名单上除名。
计算选民年满18周岁的年龄，从出生日至本级选举委员会确定的选举日为止。选民出生日期的确认，以身份证为准，未办理身份证的，以户口簿为准。
年满周岁 · 「年满18周岁」
-/
def check_e5d95655f0a8_21 := floorMet 18
theorem rule_e5d95655f0a8_21 (actual : Nat) : check_e5d95655f0a8_21 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_e5d95655f0a8_21 17, check_e5d95655f0a8_21 18, check_e5d95655f0a8_21 19) = (false, true, true) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第三十三条　县级以上的地方各级人民代表大会代表在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于2天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果提名的候选人的差额在应选人数的五分之一至二分之一以内，直接进行投票选举。如果所提候选人数的差额超过应选人数的二分之一，进行预选，大会主席团根据候选人在预选时得票多少的顺序，按照本级人民代表大会选举办法确定的具体差额数，确定正式候选人名单，进行投票选举。
数量下限 · 「不得少于2天」
-/
def check_e5d95655f0a8_33 := floorMet 2
theorem rule_e5d95655f0a8_33 (actual : Nat) : check_e5d95655f0a8_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e5d95655f0a8_33 1, check_e5d95655f0a8_33 2, check_e5d95655f0a8_33 3) = (false, true, true) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第三十七条　选民直接选举县乡两级人民代表大会代表的投票时间一般为1至3日，特殊情况经选举委员会批准可以适当延长，但不得超过5日。
数量上限 · 「不得超过5日」
-/
def check_e5d95655f0a8_37 := ceilingMet 5
theorem rule_e5d95655f0a8_37 (actual : Nat) : check_e5d95655f0a8_37 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e5d95655f0a8_37 4, check_e5d95655f0a8_37 5, check_e5d95655f0a8_37 6) = (true, true, false) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第三十八条　选民如果在选举期间外出，经选举委员会同意，可以书面委托有选举权的亲属或者其他选民代为投票。每一选民接受委托不得超过3人，并应当按照委托人意愿代为投票。
选民如果是文盲或者因病、因残疾不能写选票的，可以委托他信任的人代写。
因选民居住分散、交通不便或者选民因病、因残疾不能到投票站或者参加选举大会投票的，选举委员会可以派工作人员带流动票箱登门接受投票。流动票箱的投票，必须在本选区计票前完成。
本条例第二十五条所列人员参加选举，由选举委员会和执行监禁、羁押、拘留的机关共同决定，可以在流动票箱投票，或者委托有选举权的亲属或者其他选民代为投票。被判处拘役、受拘留处罚的人也可以在选举日回原选区参加选举。
数量上限 · 「不得超过3人」
-/
def check_e5d95655f0a8_38 := ceilingMet 3
theorem rule_e5d95655f0a8_38 (actual : Nat) : check_e5d95655f0a8_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e5d95655f0a8_38 2, check_e5d95655f0a8_38 3, check_e5d95655f0a8_38 4) = (true, true, false) := by decide

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文
第二十七条　各级人大常委会组成人员对人事任免案可以表示赞成，可以表示反对，也可以弃权。
表决人事任免案以各级人大常委会全体组成人员过半数赞成始得通过。表决结果由会议主持人当场公布。
过半数 · 「过半数」
-/
def check_9cd7689d1c35_27 := moreThanHalf
theorem rule_9cd7689d1c35_27 (total yes : Nat) :
    check_9cd7689d1c35_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9cd7689d1c35_27 6 3, check_9cd7689d1c35_27 6 4, check_9cd7689d1c35_27 5 3, check_9cd7689d1c35_27 5 6, check_9cd7689d1c35_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文
第五十三条　撤职案应当写明撤职的对象和理由，并提供有关的材料。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_dd21c7ed0347_53 := moreThanHalf
theorem rule_dd21c7ed0347_53 (total yes : Nat) :
    check_dd21c7ed0347_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dd21c7ed0347_53 6 3, check_dd21c7ed0347_53 6 4, check_dd21c7ed0347_53 5 3, check_dd21c7ed0347_53 5 6, check_dd21c7ed0347_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第二十一条　对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_934a29169caa_21 := ceilingMet 3
theorem rule_934a29169caa_21 (actual : Nat) : check_934a29169caa_21 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_934a29169caa_21 2, check_934a29169caa_21 3, check_934a29169caa_21 4) = (true, true, false) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第二十四条　审查要求由专门委员会、备案审查工作机构、常委会其他工作机构按照职责分工进行审查、提出意见。审查建议由备案审查工作机构进行研究，必要时，送有关专门委员会、常委会其他工作机构进行审查、提出意见。
专门委员会、备案审查工作机构、常委会其他工作机构应当自收到规范性文件的审查要求或者审查建议之日起三个月内完成审查工作。有特殊情况需要延长的，应当经专门委员会、备案审查工作机构、常委会其他工作机构负责人批准，延长期限一般不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_934a29169caa_24 := ceilingMet 3
theorem rule_934a29169caa_24 (actual : Nat) : check_934a29169caa_24 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_934a29169caa_24 2, check_934a29169caa_24 3, check_934a29169caa_24 4) = (true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第十八条　在中考、高考等国家统一组织的考试期间，县级人民政府应当对在考场周围从事产生或者可能产生噪声污染影响考试环境的活动，作出时间和区域的限制性规定，并提前7日向社会公告。
在考场周围从事产生或者可能产生噪声污染影响考试环境的活动的企事业单位应当遵守前款规定。
提前量 · 「提前7日」
-/
def check_b581e6e7ef0b_18 := leadDifference 7
theorem rule_b581e6e7ef0b_18 (actual : Nat) : check_b581e6e7ef0b_18 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_b581e6e7ef0b_18 6, check_b581e6e7ef0b_18 7, check_b581e6e7ef0b_18 8) = (-1, 0, 1) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文
第三十条　国有林场森林、林木、林地的流转，应当遵循有利于保护、培育和合理利用森林资源的原则，依法采用承包、转包、出租、互换、合资合作的方式，并签订流转合同。
国有林场森林、林木、林地的流转应当进行森林资源资产评估，并经本单位全体职工或者职工代表过半数通过后，按照管理权限报县级以上人民政府林业主管部门批准后方可实施。
流转国有林场森林、林木、林地已经进行森林资源资产评估的，流转价格应当以资产评估价值为基准，原则上不得低于评估价值。
过半数 · 「过半数」
-/
def check_d2f6205bd09d_30 := moreThanHalf
theorem rule_d2f6205bd09d_30 (total yes : Nat) :
    check_d2f6205bd09d_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d2f6205bd09d_30 6 3, check_d2f6205bd09d_30 6 4, check_d2f6205bd09d_30 5 3, check_d2f6205bd09d_30 5 6, check_d2f6205bd09d_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文
第十三条　国家机关、社会团体应当根据工作性质和特点，采取国防知识讲座、业务培训、国防形势报告、过"军事日"活动等形式，开展国防教育活动；企业事业单位应当将国防教育列入职工教育和培训计划。
国家机关、社会团体、企业事业单位每年开展不少于1次的国防教育活动。
数量下限 · 「不少于1次」
-/
def check_1cba9b5b6430_13 := floorMet 1
theorem rule_1cba9b5b6430_13 (actual : Nat) : check_1cba9b5b6430_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1cba9b5b6430_13 0, check_1cba9b5b6430_13 1, check_1cba9b5b6430_13 2) = (false, true, true) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第二十八条　依法需要征收土地的，县级以上人民政府应当在拟征收土地所在的乡镇政务公开栏和村务公开栏以及村民小组显著位置公开征收土地预公告，并开展拟征收土地现状调查和社会稳定风险评估。预公告时间不少于十个工作日。
数量下限 · 「不少于十个工作日」
-/
def check_8fb18be3bb51_28 := floorMet 10
theorem rule_8fb18be3bb51_28 (actual : Nat) : check_8fb18be3bb51_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_8fb18be3bb51_28 9, check_8fb18be3bb51_28 10, check_8fb18be3bb51_28 11) = (false, true, true) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第三十六条　农村集体经济组织或者村民委员会应当将征收农村集体承包地和自留地的土地补偿费主要用于补偿被征地农民，将不低于百分之八十的土地补偿费一次性支付给被征地农民；余下部分应当由农村集体经济组织或者村民委员会设立专户管理，用于发展生产和被征地农民的生活补助。
农村集体经济组织或者村民委员会根据当地实际情况和被征地农民的意愿，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，土地补偿费可以统一安排使用，依法调整其他土地给被征地农民。
安置补助费归被征地农民所有。被征地农民同意由农村集体经济组织、村民委员会或者其他单位安置的，相应安置补助费支付给农村集体经济组织、村民委员会或者其他单位。
农村村民住宅以外的其他地上附着物和青苗等的补偿费用归其所有权人所有。
农村集体经济组织、村民委员会应当依法公开土地补偿费和安置补助费使用情况，并接受村民和社会监督。
比例下限 · 「不低于百分之八十」
-/
def check_8fb18be3bb51_36 := fractionMin 80 100
theorem rule_8fb18be3bb51_36 (total part : Nat) :
    check_8fb18be3bb51_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_8fb18be3bb51_36 100 79, check_8fb18be3bb51_36 100 80, check_8fb18be3bb51_36 100 81, check_8fb18be3bb51_36 0 0, check_8fb18be3bb51_36 100 101) =
    (false, true, true, false, false) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第三十八条　市、县人民政府可以采取长期租赁、先租赁后出让、租赁和出让相结合、弹性年期出让等方式供应工业用地。
以租赁方式供应工业用地的，承租方可以凭土地租赁合同办理建设用地规划许可、建设工程规划许可、施工许可等手续。
以弹性年期出让工业用地的，一般不超过二十年。弹性年期届满前一年内，市场主体可以申请延长土地使用年期，经原批准机关批准，应当重新签订国有土地使用权出让合同，或者签订补充协议，依法补缴国有土地使用权出让金。
数量上限 · 「不超过二十年」
-/
def check_8fb18be3bb51_38 := ceilingMet 20
theorem rule_8fb18be3bb51_38 (actual : Nat) : check_8fb18be3bb51_38 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_8fb18be3bb51_38 19, check_8fb18be3bb51_38 20, check_8fb18be3bb51_38 21) = (true, true, false) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第四十五条　建设项目施工和地质勘查需要临时使用土地的，应当签订临时使用土地合同，并约定临时使用土地补偿费。其中，临时使用农用地的，应当依法缴纳耕地占用税。
临时用地由县级以上人民政府自然资源主管部门批准，期限一般不超过二年；建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。
临时用地使用人应当自临时用地期满之日起一年内完成土地复垦。将临时使用的农用地复垦恢复原状的，依法退还已经缴纳的耕地占用税。
临时用地占用耕地的，应当恢复种植条件。其他因临时占用毁损的土地，优先复垦为耕地，新增耕地可用于占补平衡。
数量上限 · 「不超过二年」
-/
def check_8fb18be3bb51_45 := ceilingMet 2
theorem rule_8fb18be3bb51_45 (actual : Nat) : check_8fb18be3bb51_45 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8fb18be3bb51_45 1, check_8fb18be3bb51_45 2, check_8fb18be3bb51_45 3) = (true, true, false) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第六十一条　违反本条例规定，占用永久基本农田的建设单位未按照规定进行耕地耕作层剥离再利用的，县级以上人民政府自然资源主管部门应当责令限期改正；逾期不改正的，处耕地开垦费的五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_8fb18be3bb51_61 := scaledBand 5 10
theorem rule_8fb18be3bb51_61 (base paid : Nat) :
    check_8fb18be3bb51_61 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_8fb18be3bb51_61 101 504, check_8fb18be3bb51_61 101 505, check_8fb18be3bb51_61 101 1010, check_8fb18be3bb51_61 101 1011, check_8fb18be3bb51_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第十四条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3f94a88eb82f_14 := moreThanHalf
theorem rule_3f94a88eb82f_14 (total yes : Nat) :
    check_3f94a88eb82f_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f94a88eb82f_14 6 3, check_3f94a88eb82f_14 6 4, check_3f94a88eb82f_14 5 3, check_3f94a88eb82f_14 5 6, check_3f94a88eb82f_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第二十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_3f94a88eb82f_29 := floorMet 30
theorem rule_3f94a88eb82f_29 (actual : Nat) : check_3f94a88eb82f_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3f94a88eb82f_29 29, check_3f94a88eb82f_29 30, check_3f94a88eb82f_29 31) = (false, true, true) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第三十六条　法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见提出法规草案表决稿，由主任会议决定，提请常务委员会全体会议表决。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会全体会议单独表决。
单独表决的条款经常务委员会全体会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
提请常务委员会全体会议表决的法规草案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3f94a88eb82f_36 := moreThanHalf
theorem rule_3f94a88eb82f_36 (total yes : Nat) :
    check_3f94a88eb82f_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f94a88eb82f_36 6 3, check_3f94a88eb82f_36 6 4, check_3f94a88eb82f_36 5 3, check_3f94a88eb82f_36 5 6, check_3f94a88eb82f_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第四十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
省人民代表大会常务委员会的法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_3f94a88eb82f_49 := moreThanHalf
theorem rule_3f94a88eb82f_49 (total yes : Nat) :
    check_3f94a88eb82f_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f94a88eb82f_49 6 3, check_3f94a88eb82f_49 6 4, check_3f94a88eb82f_49 5 3, check_3f94a88eb82f_49 5 6, check_3f94a88eb82f_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第四十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府国土资源行政主管部门或者其他部门依据职责责令停止违法行为，对地质灾害危险性评估单位、地质灾害治理工程勘查、设计或者监理单位处以合同约定的评估费、勘查费、设计费或者监理酬金1倍以上2倍以下的罚款，对地质灾害治理工程施工单位处以工程价款2％以上4％以下的罚款，并可以责令停业整顿，降低资质等级；有违法所得的，没收违法所得；情节严重的，吊销其资质证书：
（一）在地质灾害危险性评估中弄虚作假或者故意隐瞒地质灾害真实情况的；
（二）在地质灾害治理工程勘查、设计、施工以及监理活动中弄虚作假、降低工程质量的；
（三）无资质证书或者超越其资质等级许可的范围承揽地质灾害危险性评估、地质灾害治理工程勘查、设计、施工及监理业务的；
（四）以其他单位的名义或者允许其他单位以本单位的名义承揽地质灾害危险性评估、地质灾害治理工程勘查、设计、施工和监理业务的。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_fcf593e694bf_43 := scaledBand 1 2
theorem rule_fcf593e694bf_43 (base paid : Nat) :
    check_fcf593e694bf_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_fcf593e694bf_43 101 100, check_fcf593e694bf_43 101 101, check_fcf593e694bf_43 101 202, check_fcf593e694bf_43 101 203, check_fcf593e694bf_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第十六条　省人民政府审批的州域城镇体系规划、城市总体规划以及省、州、市人民政府审批的县人民政府所在地镇的总体规划的审批时限应当不超过六个月。
县（市、特区）人民政府审批的镇总体规划、乡规划和村寨规划的审批时限应当不超过三个月。
其他城乡规划的审批时限应当不超过三个月。
数量上限 · 「不超过六个月」
-/
def check_92bb440979f4_16 := ceilingMet 6
theorem rule_92bb440979f4_16 (actual : Nat) : check_92bb440979f4_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_92bb440979f4_16 5, check_92bb440979f4_16 6, check_92bb440979f4_16 7) = (true, true, false) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第三十三条　建设工程符合城乡规划，建设工程的性质、规模、高度、建筑密度、容积率、绿地率和其他相关技术指标符合法律、法规、规章、城乡规划管理技术规定的，城乡规划主管部门应当核发建设工程规划许可证。
建设工程规划许可证办结时限为四十五日。四十五日不能办结的，经本级人民政府负责人批准，可以延长十五日，并应当将延长期限的理由告知申请人。
建设工程规划许可证自核发之日起二年内，建设项目未取得建筑工程施工许可证的，建设工程规划许可证自行失效。需要申请延期的，被许可人应当在有效期届满三十日前向原发证机关提出申请，经批准后可以延期一次，时间不得超过二年。
数量上限 · 「不得超过二年」
-/
def check_92bb440979f4_33 := ceilingMet 2
theorem rule_92bb440979f4_33 (actual : Nat) : check_92bb440979f4_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_92bb440979f4_33 1, check_92bb440979f4_33 2, check_92bb440979f4_33 3) = (true, true, false) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第四十条　城市、镇规划区内的临时用地和临时建设，不得影响城市、镇规划的实施。
城市、镇规划区内建设单位或者个人临时建设使用土地，应当向城乡规划主管部门申请办理临时用地规划许可证。
临时建设，应当经城乡规划主管部门审查批准，取得临时建设工程规划许可证。临时建筑物、构筑物不得改变为永久性建筑。
临时用地和临时建设的使用期限一般不超过二年，并挂牌公示。临时建筑物、构筑物批准期限届满之日前，应当自行拆除。
数量上限 · 「不超过二年」
-/
def check_92bb440979f4_40 := ceilingMet 2
theorem rule_92bb440979f4_40 (actual : Nat) : check_92bb440979f4_40 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_92bb440979f4_40 1, check_92bb440979f4_40 2, check_92bb440979f4_40 3) = (true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第十九条　城市公共交通的经营权期限不得超过10年。
数量上限 · 「不得超过10年」
-/
def check_92abd2f60118_19 := ceilingMet 10
theorem rule_92abd2f60118_19 (actual : Nat) : check_92abd2f60118_19 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_92abd2f60118_19 9, check_92abd2f60118_19 10, check_92abd2f60118_19 11) = (true, true, false) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第十三条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年龄计算以选举日为截止日期，出生日期以居民身份证记载的日期为准，无居民身份证的以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_4b702b7d787b_13 := floorMet 18
theorem rule_4b702b7d787b_13 (actual : Nat) : check_4b702b7d787b_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4b702b7d787b_13 17, check_4b702b7d787b_13 18, check_4b702b7d787b_13 19) = (false, true, true) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第三十三条　本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以以书面形式向居民委员会和街道办事处提出罢免居民委员会成员的要求，并说明要求罢免的理由。被提出罢免的居民委员会成员有权提出申辩意见。
罢免居民委员会成员，应当按照产生时的选举方式组织进行投票，须有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票人员的过半数通过，投票结果当场公布。
比例下限 · 「十分之一以上」
-/
def check_4b702b7d787b_33 := fractionMin 1 10
theorem rule_4b702b7d787b_33 (total part : Nat) :
    check_4b702b7d787b_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_4b702b7d787b_33 10 0, check_4b702b7d787b_33 10 1, check_4b702b7d787b_33 10 2, check_4b702b7d787b_33 0 0, check_4b702b7d787b_33 10 11) =
    (false, true, true, false, false) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十四条　违反本条例第二十一条第二款、第三款和第三十条第三项至第五项规定的，由县级以上人民政府燃气管理部门责令限期改正；逾期不改正的，对单位可处以十万元以下罚款，对个人可处以一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「十万元以下罚款」
-/
def check_fd9490a6d090_44 := ceilingMet 10000000
theorem rule_fd9490a6d090_44 (actual : Nat) : check_fd9490a6d090_44 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_fd9490a6d090_44 9999999, check_fd9490a6d090_44 10000000, check_fd9490a6d090_44 10000001) = (true, true, false) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十五条　违反本条例第三十条第一项、第二项规定的，由县级以上人民政府燃气管理部门责令限期改正；逾期不改正的，对单位可处以一万元以下罚款，对个人可处以一千元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_fd9490a6d090_45 := ceilingMet 1000000
theorem rule_fd9490a6d090_45 (actual : Nat) : check_fd9490a6d090_45 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_fd9490a6d090_45 999999, check_fd9490a6d090_45 1000000, check_fd9490a6d090_45 1000001) = (true, true, false) := by decide

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文
第十五条　扶贫对象以户为单位，由农村居民户向所在村民委员会申请，经村级初审、村民代表会议评议并公示，乡镇人民政府、街道办事处（社区）审核并公示后报县级人民政府审定。审定结果在农村居民户所在乡镇、村公告。每次公示、公告时间不得少于7日。
农村居民户对审核结果有异议的，可以在公示期内提出复核申请，乡镇人民政府、街道办事处（社区）应当进行调查、核实；农村居民户对审定结果有异议的，可以在公告期内提出复核申请，县级人民政府应当进行调查、核实。
数量下限 · 「不得少于7日」
-/
def check_fbfe4831ebdb_15 := floorMet 7
theorem rule_fbfe4831ebdb_15 (actual : Nat) : check_fbfe4831ebdb_15 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_fbfe4831ebdb_15 6, check_fbfe4831ebdb_15 7, check_fbfe4831ebdb_15 8) = (false, true, true) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第二十一条　向大气排放污染物的单位应当按照有关规定设置监测点位和采样监测平台，保证正常运行，并依法配合生态环境主管部门开展监测。
实行排污许可管理的企业事业单位和其他生产经营者，应当按照规定自行对其所排放的大气污染物进行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。不具备生态环境监测能力的单位，可以委托有法定资质的生态环境监测机构进行监测。
数量下限 · 「不得少于五年」
-/
def check_af8aece8f9ad_21 := floorMet 5
theorem rule_af8aece8f9ad_21 (actual : Nat) : check_af8aece8f9ad_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_af8aece8f9ad_21 4, check_af8aece8f9ad_21 5, check_af8aece8f9ad_21 6) = (false, true, true) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第七十一条　违反本条例第六十条第一款规定的，由城管执法部门责令改正，处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_af8aece8f9ad_71 := ceilingMet 500000
theorem rule_af8aece8f9ad_71 (actual : Nat) : check_af8aece8f9ad_71 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_af8aece8f9ad_71 499999, check_af8aece8f9ad_71 500000, check_af8aece8f9ad_71 500001) = (true, true, false) := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文
第二十条　幼儿园应当坚持保育和教育相结合的原则，面向全体学前儿童，关注个体差异，注重良好习惯养成，创造适宜的生活和活动环境，有益于学前儿童身心健康发展。
幼儿园应当以学前儿童的生活为基础，以游戏为基本活动，发展素质教育，最大限度支持学前儿童通过亲近自然、实际操作、亲身体验等方式探索学习，促进学前儿童养成良好的品德、行为习惯、安全和劳动意识，健全人格、强健体魄，在健康、语言、社会、科学、艺术等各方面协调发展。
幼儿园应当以国家通用语言文字为基本保育教育语言文字，加强学前儿童普通话教育，提高学前儿童说普通话的能力。
幼儿园应当建立科学合理的一日生活制度，做好学前儿童营养膳食、体格锻炼、全日健康观察、食品安全、卫生消毒、疾病防控等工作，为学前儿童提供安全卫生的食品和饮用水，保证每天不少于两小时的户外活动时间，其中体育活动时间不少于一小时。
数量下限 · 「不少于两小时」
-/
def check_6a8eee119388_20 := floorMet 2
theorem rule_6a8eee119388_20 (actual : Nat) : check_6a8eee119388_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6a8eee119388_20 1, check_6a8eee119388_20 2, check_6a8eee119388_20 3) = (false, true, true) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第五十九条　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点组织、举行宗教活动，接受宗教性捐赠的，由宗教事务部门会同公安、民政、住房城乡建设、教育、文化和旅游等有关部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并可处以违法所得1倍以上3倍以下的罚款；违法所得无法确定的，处以5万元以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_5ca8e990f689_59 := scaledBand 1 3
theorem rule_5ca8e990f689_59 (base paid : Nat) :
    check_5ca8e990f689_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5ca8e990f689_59 101 100, check_5ca8e990f689_59 101 101, check_5ca8e990f689_59 101 303, check_5ca8e990f689_59 101 304, check_5ca8e990f689_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文
第三十二条　代表在本级人民代表大会闭会期间专职执行代表职务每年占用的时间，省、自治州、设区的市代表不少于十五天，县代表不少于十天，乡代表不少于七天。
数量下限 · 「不少于十五天」
-/
def check_e614d2d8eabb_32 := floorMet 15
theorem rule_e614d2d8eabb_32 (actual : Nat) : check_e614d2d8eabb_32 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e614d2d8eabb_32 14, check_e614d2d8eabb_32 15, check_e614d2d8eabb_32 16) = (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文
第五十二条　选民或者选举单位有权罢免自己选出的代表。
罢免由县级以上的地方各级人民代表大会会议选举产生的代表，原选举单位在举行人民代表大会会议期间，由主席团或者十分之一以上代表联名书面提出；闭会期间，由该级人民代表大会常务委员会主任会议或者常务委员会组成人员五分之一以上联名书面向常务委员会提出。
罢免由选民直接选举产生的人民代表大会代表，必须由原选区选民依法联名书面向县级人民代表大会常务委员会提出。
罢免代表案应当写明罢免理由。被提出罢免的代表有权出席罢免该代表的会议提出申辩意见，或者书面提出申辩意见。
罢免省、自治州、设区的市人民代表大会代表，由原选举单位的人民代表大会主席团或者常务委员会主任会议提请全体会议表决。表决采取无记名投票方式，必须获得全体代表或者组成人员过半数的赞成票。
罢免由选民直接选举的代表，由县级人民代表大会常务委员会派有关负责人员到原选区主持。可以召开选区选民大会，可以设投票站，也可以采取流动票箱的方式，原选区过半数的选民参加投票，表决有效；原选区过半数选民赞成始得通过。
比例下限 · 「十分之一以上」
-/
def check_e614d2d8eabb_52 := fractionMin 1 10
theorem rule_e614d2d8eabb_52 (total part : Nat) :
    check_e614d2d8eabb_52 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_e614d2d8eabb_52 10 0, check_e614d2d8eabb_52 10 1, check_e614d2d8eabb_52 10 2, check_e614d2d8eabb_52 0 0, check_e614d2d8eabb_52 10 11) =
    (false, true, true, false, false) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第十三条　重点目标的管理单位应当履行下列职责：
（一）制定防范和应对处置恐怖活动的预案、措施，定期进行培训和演练；
（二）建立反恐怖主义工作专项经费保障制度，配备、更新防范和处置设备、设施；
（三）指定相关机构或者落实责任人员，明确岗位职责；
（四）实行风险评估，实时监测安全威胁，完善内部安全管理；
（五）对重要岗位人员进行安全背景审查；
（六）定期向公安机关和有关部门报告防范措施落实情况；
（七）依法应当履行的其他工作职责。
重点目标的管理单位应当根据国土空间规划、相关标准和实际需要，对重点目标同步设计、同步建设、同步运行符合《中华人民共和国反恐怖主义法》第二十七条规定的技防、物防设备、设施。
重点目标的管理单位应当建立公共安全视频图像信息系统值班监看、信息保存使用、运行维护等管理制度，保障相关系统正常运行。采集的视频图像信息保存期限不得少于九十日。
数量下限 · 「不得少于九十日」
-/
def check_c6be35123998_13 := floorMet 90
theorem rule_c6be35123998_13 (actual : Nat) : check_c6be35123998_13 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_c6be35123998_13 89, check_c6be35123998_13 90, check_c6be35123998_13 91) = (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第二十五条　大型活动承办单位以及重点目标的管理单位未依照规定对进入大型活动场所、机场、火车站、码头、城市轨道交通站、公路长途客运站、口岸等重点目标的人员、物品和交通工具进行安全检查的，公安机关应当责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_c6be35123998_25 := ceilingMet 10000000
theorem rule_c6be35123998_25 (actual : Nat) : check_c6be35123998_25 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c6be35123998_25 9999999, check_c6be35123998_25 10000000, check_c6be35123998_25 10000001) = (true, true, false) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第二十七条　散装汽油销售业务经营者违反本办法第十九条规定，未按规定对购买人身份进行查验，或者对身份不明、拒绝身份查验的购买人提供服务的，依法由商务主管部门或者综合行政执法部门给予警告，并责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_c6be35123998_27 := ceilingMet 10000000
theorem rule_c6be35123998_27 (actual : Nat) : check_c6be35123998_27 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c6be35123998_27 9999999, check_c6be35123998_27 10000000, check_c6be35123998_27 10000001) = (true, true, false) := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第十五条　居民会议由本社区十八周岁以上的居民组成。
居民会议由居民委员会召集。有十分之一以上的年满十八周岁居民、户的代表或者三分之一以上的居民代表提议，应当召集居民会议。召集居民会议，应当提前十日通知居民；遇有特殊情况的，可以临时通知居民。
居民会议应当有全体十八周岁以上的本社区居民或者户的代表的过半数参加。居民会议所作决定，应当经到会人员的过半数通过。
召开居民会议可以采用集体讨论、网络视频、书面征求意见等形式。
年满周岁 · 「年满十八周岁」
-/
def check_39e9a4982da2_15 := floorMet 18
theorem rule_39e9a4982da2_15 (actual : Nat) : check_39e9a4982da2_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_39e9a4982da2_15 17, check_39e9a4982da2_15 18, check_39e9a4982da2_15 19) = (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第十六条　居民代表会议由居民委员会成员和居民代表组成。居民代表应当占居民代表会议组成人员的五分之四以上。居民代表因故出缺不符合规定比例的，应当及时推选产生。
居民代表会议由居民委员会召集，每半年至少召开一次。有五分之一以上的居民代表提议，应当召集居民代表会议。召开居民代表会议，其他居民可以列席会议并发表意见。
居民代表会议应当有三分之二以上的组成人员参加方可召开。居民代表会议所作决定，应当经到会组成人员的过半数通过。遇有特殊情况，经居民委员会决定，个别居民代表可以通过网络视频、书面征求意见等形式出席会议。
过半数 · 「过半数」
-/
def check_39e9a4982da2_16 := moreThanHalf
theorem rule_39e9a4982da2_16 (total yes : Nat) :
    check_39e9a4982da2_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_39e9a4982da2_16 6 3, check_39e9a4982da2_16 6 4, check_39e9a4982da2_16 5 3, check_39e9a4982da2_16 5 6, check_39e9a4982da2_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第二十条　居民委员会实行居务公开制度，应当及时公布下列事项，接受居民的监督：
（一）居民会议或者居民代表会议讨论决定的事项及其实施情况；
（二）政府拨付和接受社会捐赠的资金、物资的管理使用情况；
（三）居民委员会所有和使用的设施的管理使用情况；
（四）社区服务项目实施情况；
（五）居民委员会组织协商确定的事项及其落实情况；
（六）居民委员会协助政府开展工作的情况；
（七）涉及本社区居民利益、居民普遍关心的其他事项。
居民委员会应当设立居务公开栏，并可以采用现代信息技术进行居务公开。公布的期限不得少于十五日。居民委员会应当保证公布事项的真实性，并接受居民的查询。涉及国家秘密、商业秘密、居民个人隐私的，依法进行处理。
居民委员会不及时公布应当公布的事项或者公布的事项不真实的，居民有权向不设区的市、市辖区的人民政府及其有关主管部门或者街道办事处反映，有关人民政府或者主管部门应当负责调查核实，责令依法公布；经查证确有违法行为的，依法追究有关人员责任。
数量下限 · 「不得少于十五日」
-/
def check_39e9a4982da2_20 := floorMet 15
theorem rule_39e9a4982da2_20 (actual : Nat) : check_39e9a4982da2_20 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_39e9a4982da2_20 14, check_39e9a4982da2_20 15, check_39e9a4982da2_20 16) = (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第十五条　村民会议由本村十八周岁以上的村民组成，每年至少召开一次，由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民；遇有特殊情况的，可以临时通知村民。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过；根据需要可以邀请驻本村的企业、事业单位、群众组织代表和法律顾问等列席。法律对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，可以采用集体讨论、网络视频、书面征求意见等形式。
提前量 · 「提前十日」
-/
def check_9c33de8baf07_15 := leadDifference 10
theorem rule_9c33de8baf07_15 (actual : Nat) : check_9c33de8baf07_15 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_9c33de8baf07_15 9, check_9c33de8baf07_15 10, check_9c33de8baf07_15 11) = (-1, 0, 1) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第十八条　人数较多或者居住分散的村，可以设立村民代表会议，讨论决定村民会议授权的事项。村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人。人口不足两千人的村，村民代表人数不少于三十人；人口两千至三千人的村，村民代表人数不少于四十人；人口三千人以上的村，村民代表人数不少于五十人。村民代表的任期与村民委员会的任期相同，可以连选连任。
村民代表应当向其推选户或者村民小组负责，接受村民监督。村民代表去世的，其资格自然终止；村民代表辞职、被剥夺政治权利、丧失行为能力的，其资格自行终止；连续三次无故不参加村民代表会议的，视为自动放弃村民代表资格。村民代表因故出缺不符合本条第一款规定比例的，应当及时推选产生。
数量下限 · 「不少于三十人」
-/
def check_9c33de8baf07_18 := floorMet 30
theorem rule_9c33de8baf07_18 (actual : Nat) : check_9c33de8baf07_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9c33de8baf07_18 29, check_9c33de8baf07_18 30, check_9c33de8baf07_18 31) = (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第十九条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。召开村民代表会议，村民委员会应当提前三至五日将讨论的事项通知村民代表会议组成人员，村民代表应当征求所代表的村民的意见和建议，并在村民代表会议上如实反映。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。遇有特殊情况，经村民委员会决定，个别村民代表可以通过网络视频、书面征求意见等形式参加会议。
过半数 · 「过半数」
-/
def check_9c33de8baf07_19 := moreThanHalf
theorem rule_9c33de8baf07_19 (total yes : Nat) :
    check_9c33de8baf07_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9c33de8baf07_19 6 3, check_9c33de8baf07_19 6 4, check_9c33de8baf07_19 5 3, check_9c33de8baf07_19 5 6, check_9c33de8baf07_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第二十条　村民小组在村民委员会的组织下开展活动。村民小组会议讨论决定本村民小组的重要事项。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组组长由村民小组会议推选。村民小组组长因故出缺的，应当及时推选产生。村民小组组长任期与村民委员会的任期相同，可以连选连任。
过半数 · 「过半数」
-/
def check_9c33de8baf07_20 := moreThanHalf
theorem rule_9c33de8baf07_20 (total yes : Nat) :
    check_9c33de8baf07_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9c33de8baf07_20 6 3, check_9c33de8baf07_20 6 4, check_9c33de8baf07_20 5 3, check_9c33de8baf07_20 5 6, check_9c33de8baf07_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第二十三条　村民委员会实行村务公开制度，应当及时公布下列事项，接受村民的监督：
（一）本办法第十五条、第十六条规定的由村民会议、村民代表会议讨论决定的事项及其实施情况；
（二）政府拨付和接受社会捐赠的救灾救助、补贴补助等资金、物资的管理使用情况；
（三）村民委员会协助人民政府开展工作的情况；
（四）村民委员会组织协商确定的事项及其落实情况；
（五）涉及本村村民利益，村民普遍关心的其他事项。
前款规定事项中，一般事项至少每季度公布一次；财务往来较多的，财务收支情况应当每月公布一次；涉及村民利益的重大事项应当随时公布；涉及国家秘密、商业秘密、村民个人隐私的，依法进行处理。
村民委员会应当设立村务公开栏，并可以采用现代信息技术进行村务公开。强农惠农富农补贴资金发放、乡村建设项目管理事项，应当通过村务公开栏和现代信息技术等便于群众知晓的形式公布。公布的期限不得少于十五日。村民委员会应当保证公布事项的真实性，并接受村民的查询。
村民委员会不及时公布应当公布的事项或者公布的事项不真实的，村民有权向乡、民族乡、镇的人民政府或者县级人民政府及其有关主管部门反映，有关人民政府或者主管部门应当负责调查核实，责令依法公布；经查证确有违法行为的，依法追究有关人员责任。
数量下限 · 「不得少于十五日」
-/
def check_9c33de8baf07_23 := floorMet 15
theorem rule_9c33de8baf07_23 (actual : Nat) : check_9c33de8baf07_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_9c33de8baf07_23 14, check_9c33de8baf07_23 15, check_9c33de8baf07_23 16) = (false, true, true) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文
第十五条　工会主席、副主席任期未满时，不得随意调动其工作。因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
罢免工会主席、副主席必须召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。
过半数 · 「过半数」
-/
def check_43176c0f8570_15 := moreThanHalf
theorem rule_43176c0f8570_15 (total yes : Nat) :
    check_43176c0f8570_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43176c0f8570_15 6 3, check_43176c0f8570_15 6 4, check_43176c0f8570_15 5 3, check_43176c0f8570_15 5 6, check_43176c0f8570_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第十条　特许经营可以采取下列形式：
（一）在一定期限内，将项目的投资建设和经营权授予法人或者其他组织，期满后按照特许经营协议无偿移交政府；
（二）在一定期限内，将建成项目的经营权授予法人或者其他组织，由特许经营者向政府支付项目建设费用，期满后按照特许经营协议无偿移交政府；
（三）在一定期限内，委托法人或者其他组织提供公共产品和服务。
前款第一、二项的特许经营期限最长不超过30年；第三项的特许经营期限最长不超过8年。
数量上限 · 「不超过30年」
-/
def check_68dfe638cb55_10 := ceilingMet 30
theorem rule_68dfe638cb55_10 (actual : Nat) : check_68dfe638cb55_10 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_68dfe638cb55_10 29, check_68dfe638cb55_10 30, check_68dfe638cb55_10 31) = (true, true, false) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第十五条　特许经营权授权主体应当依法通过招标方式，按照下列程序选择投资者或者经营者：
（一）按照特许经营项目的实施方案制定招标方案，经本级人民政府批准后，在国家或者省指定的两种以上媒体公布特许经营项目招标条件；
（二）根据招标条件，对特许经营的投标人进行资格审查和方案预审，推荐出符合条件的投标候选人；
（三）组织评审委员会依法进行评审，并经过质询和公开答辩，择优选择特许经营者；
（四）向社会公示中标结果，公示时间不少于20个工作日；
（五）公示期满，对中标者没有异议的，与中标者签订特许经营协议。
数量下限 · 「不少于20个工作日」
-/
def check_68dfe638cb55_15 := floorMet 20
theorem rule_68dfe638cb55_15 (actual : Nat) : check_68dfe638cb55_15 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_68dfe638cb55_15 19, check_68dfe638cb55_15 20, check_68dfe638cb55_15 21) = (false, true, true) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第二十五条　特许经营者应当履行下列义务：
（一）制定企业年度生产、供应计划；
（二）在特许经营协议规定的范围内从事特许经营业务；
（三）按照国家和省颁布的产品和服务标准，向用户提供安全、方便、稳定和价格合理的产品或者服务；
（四）接受有关部门对产品和服务质量的监督检查；
（五）按时将中长期发展规划、年度经营计划、年度报告、董事会决议、董事会成员和主要管理人员的变更等报授权主体备案；
（六）定期对生产设施、设备进行运行维护和更新改造，保证生产设施、设备运转良好；
（七）对提供不合格产品和不履行服务协议给用户造成损失的予以赔偿；
（八）因设备管道检修停水、停气的，应当提前24小时告知用户；
（九）法律、法规规定应当履行的其他义务。
提前量 · 「提前24小时」
-/
def check_68dfe638cb55_25 := leadDifference 24
theorem rule_68dfe638cb55_25 (actual : Nat) : check_68dfe638cb55_25 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_68dfe638cb55_25 23, check_68dfe638cb55_25 24, check_68dfe638cb55_25 25) = (-1, 0, 1) := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文
第三十二条　违反第二十条规定，擅自安装卫星地面接收设施的，由县级以上人民政府广播电视行政管理部门责令其停止违法行为，没收设备；对单位并可处以5万元以下罚款，对个人并可处以5000元以下罚款。
违反第二十三条第三款规定的，责令其退还，并追究单位负责人员和直接责任人员的责任。
罚款上限 · 「5万元以下罚款」
-/
def check_375899f30040_32 := ceilingMet 5000000
theorem rule_375899f30040_32 (actual : Nat) : check_375899f30040_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_375899f30040_32 4999999, check_375899f30040_32 5000000, check_375899f30040_32 5000001) = (true, true, false) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第五十九条　工程竣工结算文件由承包人编制，发包人审查。承包人应当按照合同约定的方法和时间，向发包人提交竣工结算报告和完整的竣工结算资料。发包人应当按照合同约定的方法和时限，完成竣工结算资料的审查；在合同约定期限，未完成对竣工结算资料审查的，视为认可。
合同未约定工程结算期限的，承包人应当在工程竣工验收后60日内向发包人提交竣工结算报告和完整的竣工结算资料；发包人应当在收到承包人提交的报告和资料后60日内完成审查。
复杂的大、中型建设项目的竣工结算期，经发包、承包双方协商一致，可以适当延长，但延长的时间最长不得超过60日。
工程竣工验收备案，双方应当提供工程竣工结算凭证。未提供结算凭证的，住房城乡建设等有关主管部门不予办理竣工验收备案手续，不动产登记机构不予办理权属登记，但已经仲裁机构或者人民法院生效裁判文书认定的工程除外。
数量上限 · 「最长不得超过60日」
-/
def check_314e16b7b217_59 := ceilingMet 60
theorem rule_314e16b7b217_59 (actual : Nat) : check_314e16b7b217_59 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_314e16b7b217_59 59, check_314e16b7b217_59 60, check_314e16b7b217_59 61) = (true, true, false) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第五条　年满十八周岁的男性公民，应当被征集服现役；当年未被征集的，在二十二周岁以前仍可以被征集服现役。普通高等学校毕业生的征集年龄可以放宽至二十四周岁，研究生的征集年龄可以放宽至二十六周岁。
根据军队需要，可以按照前款规定征集女性公民服现役。
根据军队需要和本人自愿，可以征集年满十七周岁未满十八周岁的公民服现役。
年满周岁 · 「年满十八周岁」
-/
def check_26decd41d314_5 := floorMet 18
theorem rule_26decd41d314_5 (actual : Nat) : check_26decd41d314_5 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_26decd41d314_5 17, check_26decd41d314_5 18, check_26decd41d314_5 19) = (false, true, true) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第十三条　县级人民政府兵役机关应当通过政府网站、政务新媒体或者广播、电视、报刊等便于社会公众知晓的方式，适时发布兵役登记公告，组织机关、团体、企业事业组织和乡镇人民政府以及街道办事处，对本单位和本行政区域当年12月31日以前年满十八周岁的男性公民进行初次兵役登记，对参加过初次兵役登记的适龄男性公民进行信息核验更新。
公民初次兵役登记由其户籍所在地县级人民政府兵役机关负责，可以通过全国征兵网进行网络登记，也可以到兵役登记站（点）现场登记。本人因身体等特殊原因不能自主完成登记的，可以委托其亲属代为登记，户籍所在地乡镇人民政府、街道办事处应当予以协助。
教育、公安、人力资源社会保障等部门应当配合兵役机关做好兵役登记、查验工作。
年满周岁 · 「年满十八周岁」
-/
def check_26decd41d314_13 := floorMet 18
theorem rule_26decd41d314_13 (actual : Nat) : check_26decd41d314_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_26decd41d314_13 17, check_26decd41d314_13 18, check_26decd41d314_13 19) = (false, true, true) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第二十一条　县级人民政府征兵办公室应当按照国防部征兵办公室有关规定集体审定新兵。
县级人民政府征兵办公室应当在集体审定新兵当日向社会公示拟批准服现役的应征公民姓名、年龄、学历、所在县乡或者院系、是否优先征集对象等情况，公示期不少于五个工作日。对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具入伍批准书，并发给入伍通知书，通知其户籍所在地的户口登记机关。
数量下限 · 「不少于五个工作日」
-/
def check_26decd41d314_21 := floorMet 5
theorem rule_26decd41d314_21 (actual : Nat) : check_26decd41d314_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_26decd41d314_21 4, check_26decd41d314_21 5, check_26decd41d314_21 6) = (false, true, true) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第二十一条　招标人应当按照资格预审公告、招标公告或者投标邀请书规定，通过招标公告明确的交易平台网站发售资格预审文件或者招标文件。资格预审文件或者招标文件的发售期不得少于5日。
数量下限 · 「不得少于5日」
-/
def check_f3c80488bb5b_21 := floorMet 5
theorem rule_f3c80488bb5b_21 (actual : Nat) : check_f3c80488bb5b_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f3c80488bb5b_21 4, check_f3c80488bb5b_21 5, check_f3c80488bb5b_21 6) = (false, true, true) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第三十八条　接待团队旅游的购物场所应当买卖自愿、明码标价、诚信经营，符合下列规定：
（一）符合消防安全、房屋安全、交通安全、食品安全、卫生健康、治安管理、生态环境保护等相关要求；
（二）向公众开放，不得设置相对封闭的购物区域，不得拒绝非团队客人进入；
（三）安装图像采集设备及相关设施并正常使用，设置显著提示标识，收集的视频图像信息保存时间不得少于三十日；
（四）不得采用佩戴号牌等方式标识游客身份；
（五）在经营场所显著标明与营业执照登记一致的企业名称；
（六）法律、法规明确的其他规定。
数量下限 · 「不得少于三十日」
-/
def check_c368abf7ef45_38 := floorMet 30
theorem rule_c368abf7ef45_38 (actual : Nat) : check_c368abf7ef45_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c368abf7ef45_38 29, check_c368abf7ef45_38 30, check_c368abf7ef45_38 31) = (false, true, true) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第六十五条　价格主管部门在制定或者调整利用公共资源建设的旅游景区门票及景区内游览场所、交通服务等价格时，应当按照国家和省有关规定举行听证会，听取有关部门和社会各方面的意见。
旅游景区提高门票价格应当提前六个月公布，并在报刊、电视、网站等公共媒体公示。
旅游景区按照价格管理相关规定设置单一门票和联票，供旅游者自主选择。禁止强行出售联票或者搭售内设旅游项目、收费设施。
旅游景区应当通过公开的线上、线下渠道销售门票，不得扰乱正常票务市场。
利用公共资源建设的景区应当按照有关规定对残疾人、老年人、未成年人、军人、全日制学校学生等实行门票及相关服务费用减免；鼓励其他景区对前述群体实行门票及相关服务费用减免。旅游经营者应当明示享受优惠的条件和其他相关信息。
旅游主管部门应当配合有关部门对旅游服务收费进行指导和监管。
提前量 · 「提前六个月」
-/
def check_c368abf7ef45_65 := leadDifference 6
theorem rule_c368abf7ef45_65 (actual : Nat) : check_c368abf7ef45_65 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_c368abf7ef45_65 5, check_c368abf7ef45_65 6, check_c368abf7ef45_65 7) = (-1, 0, 1) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第二条　本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_89d8fa268aac_2 := younger 18
theorem rule_89d8fa268aac_2 (actual : Nat) : check_89d8fa268aac_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_89d8fa268aac_2 17, check_89d8fa268aac_2 18, check_89d8fa268aac_2 19) = (true, false, false) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第十五条　未成年人的父母或者其他监护人不得实施下列行为：
（一）虐待、遗弃、非法送养未成年人或者对未成年人实施家庭暴力、侮辱、诽谤、歧视、恐吓、贬损等严重损害未成年人身心健康的言行；
（二）放任、教唆或者利用未成年人实施盗窃、打架斗殴、破坏公共财物等违法犯罪行为或者违反社会公德的行为；
（三）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）放任、唆使未成年人吸烟（含电子烟）、饮酒、赌博、吸毒、流浪乞讨或者欺凌他人；
（五）放任、迫使应当接受义务教育的未成年人失学、辍学、旷课；
（六）放任未成年人沉迷网络、电子游戏，接触危害或者可能影响其身心健康的图书、报刊、电影、广播电视节目、音像制品、电子出版物和网络信息等；
（七）放任未成年人夜不归宿、离家出走或者进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（八）允许、迫使未成年人从事国家规定以外的劳动；
（九）允许、迫使未成年人与他人以夫妻名义共同生活、生育或者为未成年人订立婚约；
（十）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十一）歧视女性未成年人、残疾未成年人以及有违法犯罪行为的未成年人；
（十二）让未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；
（十三）让未满十六周岁的未成年人脱离监护单独生活；
（十四）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
未满周岁 · 「未满八周岁」
-/
def check_89d8fa268aac_15 := younger 8
theorem rule_89d8fa268aac_15 (actual : Nat) : check_89d8fa268aac_15 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_89d8fa268aac_15 7, check_89d8fa268aac_15 8, check_89d8fa268aac_15 9) = (true, false, false) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第三十七条　国家机关、法律法规授权行使公权力的各类组织及法律规定的公职人员，密切接触未成年人行业的各类组织及其从业人员，在工作中发现下列未成年人遭受或者疑似遭受不法侵害以及面临不法侵害危险的，应当立即向公安机关报案或者举报：
（一）未成年人的生殖器官、隐私部位遭受或者疑似遭受非正常损伤的；
（二）不满十四周岁的女性未成年人遭受或者疑似遭受性侵害、怀孕、流产的；
（三）十四周岁以上女性未成年人遭受或者疑似遭受性侵害所致怀孕、流产的；
（四）未成年人身体存在多处损伤、严重营养不良、意识不清，存在或者疑似存在受到家庭暴力、欺凌、虐待、殴打或者被人麻醉等情形的；
（五）未成年人因自杀、自残、工伤、中毒、被人麻醉、殴打等非正常原因导致伤残、死亡情形的；
（六）未成年人被遗弃或者长期处于无人照料状态的；
（七）发现未成年人来源不明、失踪或者被拐卖、收买的；
（八）发现未成年人与他人以夫妻名义共同生活、生育的；
（九）发现未成年人被组织乞讨的；
（十）其他严重侵害未成年人身心健康的情形或者未成年人正在面临不法侵害危险的。
未满周岁 · 「不满十四周岁」
-/
def check_89d8fa268aac_37 := younger 14
theorem rule_89d8fa268aac_37 (actual : Nat) : check_89d8fa268aac_37 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_89d8fa268aac_37 13, check_89d8fa268aac_37 14, check_89d8fa268aac_37 15) = (true, false, false) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第十三条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年龄计算以选举日为截止日期，出生日期以居民身份证记载的日期为准，无居民身份证的以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_62ffca8ef43f_13 := floorMet 18
theorem rule_62ffca8ef43f_13 (actual : Nat) : check_62ffca8ef43f_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_62ffca8ef43f_13 17, check_62ffca8ef43f_13 18, check_62ffca8ef43f_13 19) = (false, true, true) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第二十五条　投票结束后，由选举工作人员将所有票箱当场密封，并集中到中心会场，由监票人、计票人当众开箱，公开唱票、计票，计票结果当场公布。
有登记参加选举的村民过半数参加投票的，选举有效。每次选举收回的票数多于发出票数的，选举无效；等于或者少于发出票数的，选举有效。每一选票所选的人数，多于应选名额的选票无效，等于或者少于应选名额的选票有效。
对无法辨认的选票，在公开唱票、计票前经监票人认定，提交村民选举委员会审查。村民选举委员会确认部分无法辨认的选票，能辨认的部分有效；全部无法辨认的为无效票。无效票计入选票总数。
过半数 · 「过半数」
-/
def check_62ffca8ef43f_25 := moreThanHalf
theorem rule_62ffca8ef43f_25 (total yes : Nat) :
    check_62ffca8ef43f_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_62ffca8ef43f_25 6 3, check_62ffca8ef43f_25 6 4, check_62ffca8ef43f_25 5 3, check_62ffca8ef43f_25 5 6, check_62ffca8ef43f_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第三十三条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以以书面形式向村民委员会和乡、民族乡、镇的人民政府提出罢免村民委员会成员的要求，并说明要求罢免的理由。被提出罢免的村民委员会成员有权提出申辩意见。
罢免村民委员会成员，须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过，投票结果当场公布。
比例下限 · 「五分之一以上」
-/
def check_62ffca8ef43f_33 := fractionMin 1 5
theorem rule_62ffca8ef43f_33 (total part : Nat) :
    check_62ffca8ef43f_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_62ffca8ef43f_33 5 0, check_62ffca8ef43f_33 5 1, check_62ffca8ef43f_33 5 2, check_62ffca8ef43f_33 0 0, check_62ffca8ef43f_33 5 6) =
    (false, true, true, false, false) := by decide

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文
第二十一条　临时使用林地的期限不得超过两年，并不得在临时使用的林地上修筑永久性建筑物；使用期满后，用地单位必须恢复林业生产条件。
申请办理临时使用林地审批手续或者申请办理占用、征收林地审批手续应当提交下列材料：
（一）项目批准文件；
（二）项目使用林地可行性报告或者林地现状调查表；
（三）项目用地单位或者个人已对林地权属单位或者个人的林地、林木进行补偿的承诺书；
（四）相关部门批准的采砂、采石、采矿、修路等建设工程的文件。
数量上限 · 「不得超过两年」
-/
def check_8c6fef6b2cdb_21 := ceilingMet 2
theorem rule_8c6fef6b2cdb_21 (actual : Nat) : check_8c6fef6b2cdb_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8c6fef6b2cdb_21 1, check_8c6fef6b2cdb_21 2, check_8c6fef6b2cdb_21 3) = (true, true, false) := by decide

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文
第二十八条　在林地权属争议未解决之前，单方或者双方改变林地现状，砍伐林木尚不构成犯罪的，由县级以上人民政府林业主管部门责令限期恢复原状、补种砍伐株数五倍的树木，处以砍伐林木价值二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_8c6fef6b2cdb_28 := scaledBand 2 5
theorem rule_8c6fef6b2cdb_28 (base paid : Nat) :
    check_8c6fef6b2cdb_28 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_8c6fef6b2cdb_28 101 201, check_8c6fef6b2cdb_28 101 202, check_8c6fef6b2cdb_28 101 505, check_8c6fef6b2cdb_28 101 506, check_8c6fef6b2cdb_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第四十六条　县级以上档案主管部门应当加强档案行政执法队伍建设和档案行政执法人员的教育培训。从事档案行政执法工作的人员，应当通过考试，取得行政执法证件。开展执法工作时，执法人员不得少于两人，法律另有规定的除外。
数量下限 · 「不得少于两人」
-/
def check_97a7792f7b11_46 := floorMet 2
theorem rule_97a7792f7b11_46 (actual : Nat) : check_97a7792f7b11_46 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_97a7792f7b11_46 1, check_97a7792f7b11_46 2, check_97a7792f7b11_46 3) = (false, true, true) := by decide

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文
第二十四条　盗伐林木的，由县级以上人民政府林业主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处以盗伐林木价值五倍以上十倍以下的罚款。
滥伐林木的，由县级以上人民政府林业主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可处以滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_b2061f3dfb25_24 := scaledBand 5 10
theorem rule_b2061f3dfb25_24 (base paid : Nat) :
    check_b2061f3dfb25_24 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_b2061f3dfb25_24 101 504, check_b2061f3dfb25_24 101 505, check_b2061f3dfb25_24 101 1010, check_b2061f3dfb25_24 101 1011, check_b2061f3dfb25_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文
第十八条　国有森林、林木、林地的流转应当进行森林资源资产评估，并经本单位全体职工或者职工代表过半数通过后，按照管理权限报县级以上人民政府林业主管部门批准后方可流转。
过半数 · 「过半数」
-/
def check_99079c04de67_18 := moreThanHalf
theorem rule_99079c04de67_18 (total yes : Nat) :
    check_99079c04de67_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_99079c04de67_18 6 3, check_99079c04de67_18 6 4, check_99079c04de67_18 5 3, check_99079c04de67_18 5 6, check_99079c04de67_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文
第十一条　在城市和有条件的乡镇，治丧和悼念活动必须在殡仪馆、火葬场及殡仪服务站内进行，禁止占道停尸治丧。
有殡仪馆、火葬场、殡仪服务站的地方，在医院死亡的遗体，存放在太平间的时间一般不超过24小时。不得在医院内设置悼念场所和进行悼念活动。
医疗卫生机构应当加强对医院太平间的遗体管理，禁止擅自接运遗体。
数量上限 · 「不超过24小时」
-/
def check_d2ece5196b79_11 := ceilingMet 24
theorem rule_d2ece5196b79_11 (actual : Nat) : check_d2ece5196b79_11 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_d2ece5196b79_11 23, check_d2ece5196b79_11 24, check_d2ece5196b79_11 25) = (true, true, false) := by decide

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文
第二十一条　将应当火化的遗体土葬的，死者原所在单位不得发给丧葬补助费；已发放的，由民政部门责令限期收回；逾期未收回的，不得发放抚恤补助，可处以丧葬补助费1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_d2ece5196b79_21 := scaledBand 1 3
theorem rule_d2ece5196b79_21 (base paid : Nat) :
    check_d2ece5196b79_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d2ece5196b79_21 101 100, check_d2ece5196b79_21 101 101, check_d2ece5196b79_21 101 303, check_d2ece5196b79_21 101 304, check_d2ece5196b79_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文
第二十三条　违反本条例第十五条的，由民政部门会同住房城乡建设、自然资源、林业、市场监管等部门依法予以取缔，责令恢复原状，没收违法所得，并可处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_d2ece5196b79_23 := scaledBand 1 3
theorem rule_d2ece5196b79_23 (base paid : Nat) :
    check_d2ece5196b79_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d2ece5196b79_23 101 100, check_d2ece5196b79_23 101 101, check_d2ece5196b79_23 101 303, check_d2ece5196b79_23 101 304, check_d2ece5196b79_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文
第二十四条　违反本条例第十七条第二款、第三款的，由民政部门责令限期改正，没收违法所得；逾期不改的，可处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_d2ece5196b79_24 := scaledBand 1 3
theorem rule_d2ece5196b79_24 (base paid : Nat) :
    check_d2ece5196b79_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d2ece5196b79_24 101 100, check_d2ece5196b79_24 101 101, check_d2ece5196b79_24 101 303, check_d2ece5196b79_24 101 304, check_d2ece5196b79_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文
第二十五条　违反本条例第十八条的，由民政部门会同市场监管部门予以没收，并可处以生产、销售金额1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_d2ece5196b79_25 := scaledBand 1 3
theorem rule_d2ece5196b79_25 (base paid : Nat) :
    check_d2ece5196b79_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d2ece5196b79_25 101 100, check_d2ece5196b79_25 101 101, check_d2ece5196b79_25 101 303, check_d2ece5196b79_25 101 304, check_d2ece5196b79_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文
第四十四条　违反本条例第十四条规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处五万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_3fbbf88a4ed3_44 := scaledBand 1 5
theorem rule_3fbbf88a4ed3_44 (base paid : Nat) :
    check_3fbbf88a4ed3_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_3fbbf88a4ed3_44 101 100, check_3fbbf88a4ed3_44 101 101, check_3fbbf88a4ed3_44 101 505, check_3fbbf88a4ed3_44 101 506, check_3fbbf88a4ed3_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第四十七条　行洪、泄洪等影响水上交通安全的，大坝管理单位应当提前四十八小时通知县级以上人民政府及其交通运输主管部门；紧急情况下，应当在作出决定后立即通知县级以上人民政府及其交通运输主管部门，并协助交通运输主管部门采取必要措施，保障水上交通安全。
需要大幅度减流或者大流量泄水的，大坝管理单位应当提前通报县级以上人民政府及其交通运输主管部门，给船舶避让留出合理时间。
提前量 · 「提前四十八小时」
-/
def check_0b4121f8d584_47 := leadDifference 48
theorem rule_0b4121f8d584_47 (actual : Nat) : check_0b4121f8d584_47 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_0b4121f8d584_47 47, check_0b4121f8d584_47 48, check_0b4121f8d584_47 49) = (-1, 0, 1) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第四十九条　违反本条例第二十四条规定的，由县级以上人民政府交通运输主管部门责令改正，对单位处五万元以下的罚款，对个人处二千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_0b4121f8d584_49 := ceilingMet 5000000
theorem rule_0b4121f8d584_49 (actual : Nat) : check_0b4121f8d584_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_0b4121f8d584_49 4999999, check_0b4121f8d584_49 5000000, check_0b4121f8d584_49 5000001) = (true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第二十四条　重要工矿企业及城镇的护岸，可以划定护岸地。护岸地范围自护岸控导工程外沿线延伸不超过十米。
数量上限 · 「不超过十米」
-/
def check_e26f067e61cc_24 := ceilingMet 10
theorem rule_e26f067e61cc_24 (actual : Nat) : check_e26f067e61cc_24 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_e26f067e61cc_24 9, check_e26f067e61cc_24 10, check_e26f067e61cc_24 11) = (true, true, false) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第三十四条　住宅装饰装修、修理、加工、安装服务经营者，应当按照国家规定或者双方约定提供服务，保证质量。
住宅装饰装修、修理、加工、安装服务经营者，不得有下列行为：
（一）谎报用工用料或者虚报修理项目；
（二）故意损坏、偷换零部件或者材料；
（三）使用不符合国家质量标准或者与约定不相符的零部件或者材料；
（四）更换不需要更换的零部件或者偷工减料、加收费用；
（五）违反法律、法规和国家规定的其他行为。
修理、加工、安装服务经营者提供服务时，应当事先告知消费者修理、加工、安装所需要的零部件、材料、价格、期限等情况，经消费者同意，出具载明加工或者修理商品的名称、数量、项目、费用、交货日期等内容的凭证后，再作修理、加工、安装。
经营者对修理的部位应当予以保修，保修责任期不得少于三十日；经营者承诺保修责任期多于三十日的，从其承诺。保修责任期自商品修复交付消费者之日起计算。法律、法规另有规定的，从其规定。
数量下限 · 「不得少于三十日」
-/
def check_e89378e5bdcf_34 := floorMet 30
theorem rule_e89378e5bdcf_34 (actual : Nat) : check_e89378e5bdcf_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e89378e5bdcf_34 29, check_e89378e5bdcf_34 30, check_e89378e5bdcf_34 31) = (false, true, true) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第五十九条　经营者违反本条例规定，有下列情形之一的，由市场监管部门或者其他有关行政部门根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下罚款；没有违法所得的，处以一万元以下罚款；情节严重的，责令停业整顿：
（一）设定最低消费数额；
（二）短缺商品数量或者将包装物计入商品的净含量；
（三）不提供购货或者服务单据；
（四）未在可能危及消费者人身、财产安全的场地、设施、设备等设置警示标志，采取防护措施；
（五）向消费者收取开瓶费等不合理费用。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_e89378e5bdcf_59 := scaledBand 1 5
theorem rule_e89378e5bdcf_59 (base paid : Nat) :
    check_e89378e5bdcf_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e89378e5bdcf_59 101 100, check_e89378e5bdcf_59 101 101, check_e89378e5bdcf_59 101 505, check_e89378e5bdcf_59 101 506, check_e89378e5bdcf_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二十五条　未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并处以10万元以下的罚款；情节严重的，并可以没收渔具和渔船。
罚款上限 · 「10万元以下的罚款」
-/
def check_b1f26de35566_25 := ceilingMet 10000000
theorem rule_b1f26de35566_25 (actual : Nat) : check_b1f26de35566_25 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_b1f26de35566_25 9999999, check_b1f26de35566_25 10000000, check_b1f26de35566_25 10000001) = (true, true, false) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文
第二十八条　严格控制占用湿地。禁止占用国家重要湿地，国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等除外。建设项目选址、选线应当避让湿地，无法避让的应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。占用湿地的，应当依法办理相关手续。
建设项目确需临时占用湿地的，应当依照有关法律、法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_e9596a42e5c3_28 := ceilingMet 2
theorem rule_e9596a42e5c3_28 (actual : Nat) : check_e9596a42e5c3_28 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e9596a42e5c3_28 1, check_e9596a42e5c3_28 2, check_e9596a42e5c3_28 3) = (true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十一条　业主委员会是业主大会的执行机构，成员由五人以上单数组成，每届任期不超过五年，具体人数和任期由业主大会议事规则约定。
数量上限 · 「不超过五年」
-/
def check_6294190bf7d2_31 := ceilingMet 5
theorem rule_6294190bf7d2_31 (actual : Nat) : check_6294190bf7d2_31 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6294190bf7d2_31 4, check_6294190bf7d2_31 5, check_6294190bf7d2_31 6) = (true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十五条　业主委员会会议应当按照业主大会议事规则的约定定期召开。经三分之一以上业主委员会成员提议，应当及时召开业主委员会会议。业主委员会会议应当有全体成员的过半数参加。
业主委员会应当在会议召开五日前将会议议题告知居（村）民委员会，并听取意见和建议。居（村）民委员会可以根据情况派代表参加。业主委员会决定的事项应当经全体成员的过半数表决通过。业主委员会候补成员列席业主委员会会议，不参与表决。
比例下限 · 「三分之一以上」
-/
def check_6294190bf7d2_35 := fractionMin 1 3
theorem rule_6294190bf7d2_35 (total part : Nat) :
    check_6294190bf7d2_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_6294190bf7d2_35 3 0, check_6294190bf7d2_35 3 1, check_6294190bf7d2_35 3 2, check_6294190bf7d2_35 0 0, check_6294190bf7d2_35 3 4) =
    (false, true, true, false, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十六条　物业管理委员会的任期不超过两年。任期届满后，仍未选举产生业主委员会的，街道办事处或者乡镇人民政府应当负责重新组建物业管理委员会。
数量上限 · 「不超过两年」
-/
def check_6294190bf7d2_46 := ceilingMet 2
theorem rule_6294190bf7d2_46 (actual : Nat) : check_6294190bf7d2_46 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6294190bf7d2_46 1, check_6294190bf7d2_46 2, check_6294190bf7d2_46 3) = (true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第五十二条　前期物业服务合同应当使用省人民政府住房和城乡建设主管部门制定的前期物业服务合同示范文本，合同期限不得超过三年。建设单位应当在房屋销售现场公示前期物业服务合同和临时管理规约。
数量上限 · 「不得超过三年」
-/
def check_6294190bf7d2_52 := ceilingMet 3
theorem rule_6294190bf7d2_52 (actual : Nat) : check_6294190bf7d2_52 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6294190bf7d2_52 2, check_6294190bf7d2_52 3, check_6294190bf7d2_52 4) = (true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第六十二条　物业管理区域处于突发失管、弃管状态时，街道办事处或者乡镇人民政府应当组织确定应急服务人，提供维持业主基本生活的应急服务，并公示应急服务的事项、期限、费用等相关内容。应急服务期限不超过十二个月，应急服务产生的费用由业主按照专有部分面积所占比例分摊，并向应急服务人支付。
街道办事处或者乡镇人民政府应当在应急服务期间指导业主决定委托管理或者自行管理。
数量上限 · 「不超过十二个月」
-/
def check_6294190bf7d2_62 := ceilingMet 12
theorem rule_6294190bf7d2_62 (actual : Nat) : check_6294190bf7d2_62 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_6294190bf7d2_62 11, check_6294190bf7d2_62 12, check_6294190bf7d2_62 13) = (true, true, false) := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文
第二十八条　临床用血的标签、包装、储存、运输，不符合国家规定的卫生标准和要求的，由县级以上人民政府卫生行政部门责令改正，给予警告，并可处以1万元以下罚款。
罚款上限 · 「1万元以下罚款」
-/
def check_fc22918bcd9f_28 := ceilingMet 1000000
theorem rule_fc22918bcd9f_28 (actual : Nat) : check_fc22918bcd9f_28 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_fc22918bcd9f_28 999999, check_fc22918bcd9f_28 1000000, check_fc22918bcd9f_28 1000001) = (true, true, false) := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第五十四条　新建、改建、扩建项目的建设单位，应当依法采取下列方式公布生态环境影响报告书、生态环境影响报告表和建设项目竣工环境保护验收情况：
（一）在建设项目所在地的公共媒体上发布公告；
（二）公开发放载明有关公告信息的印刷品；
（三）在直接受到建设项目影响的公众居住地的公告栏、出入口等张贴公告或者召开信息公告会议；
（四）其他便利公众知悉生态环境信息的公告方式。
前款第三项规定的公告时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_99ecb89ee271_54 := floorMet 10
theorem rule_99ecb89ee271_54 (actual : Nat) : check_99ecb89ee271_54 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_99ecb89ee271_54 9, check_99ecb89ee271_54 10, check_99ecb89ee271_54 11) = (false, true, true) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第十六条　电梯及其零部件的质量、安全性能和能效指标应当符合法律、法规、电梯安全技术规范和相关标准要求。电梯整机质量保证期从交付使用之日起不得低于二年，在质量保证期内制造单位或者其委托具有相应资质的维护保养单位应当提供免费维护保养，对出现质量问题的予以免费修理。出现危及安全的同一性缺陷的，电梯制造单位应当按照国家有关规定主动召回；电梯制造单位未实施召回的，市场监管部门应当责令其召回。
电梯出厂时，电梯制造单位应当提供以下相关技术资料和文件，并在电梯显著位置设置产品铭牌、安全警示标志及其说明。
（一）设计文件（含电气原理图或者液压系统图）；
（二）产品质量合格证明；
（三）安装、使用及维护保养说明；
（四）电梯部件明细表；
（五）应急处置技术指导文件；
（六）法律、法规和国家有关规定要求的其他技术资料和文件。
数量下限 · 「不得低于二年」
-/
def check_66b9ba44518c_16 := floorMet 2
theorem rule_66b9ba44518c_16 (actual : Nat) : check_66b9ba44518c_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b9ba44518c_16 1, check_66b9ba44518c_16 2, check_66b9ba44518c_16 3) = (false, true, true) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第三十六条　电梯维护保养单位应当履行下列职责：
（一）制定并实施不低于安全技术规范、相关标准及制造单位提出的维护保养要求的维护保养方案，通过电子文档等形式建立维护保养档案，档案至少保存四年；
（二）严格按照本单位质量管理体系要求加强质量管理，监督维护保养作业人员严格按照安全技术规范规定的周期、项目和作业要求实施电梯维护保养，如实填写维护保养记录，并经电梯使用单位确认；
（三）进行现场维护保养和应急救援时，持证的电梯维护保养人员不得少于2人，并应当落实现场安全保护措施，保证作业安全；
（四）针对不同类型电梯制定相应应急救援预案，配备应急救援人员、装备，每半年至少针对本单位维护保养的不同类别（类型）电梯进行一次应急救援演练；
（五）在电梯检验检测机构定期检验前，按照安全技术规范的要求完成自行检查；
（六）发现电梯存在安全隐患的，应当及时通知电梯使用单位并提出处理建议，明示整改项目；
（七）设立固定电话作为应急救援电话，建立二十四小时值班制度，保证应急救援电话畅通；
（八）接到电梯困人故障报告或者事故通知后，主城区抵达时间不超过三十分钟，主城区以外区域一般不超过一小时；
（九）法律、法规和国家有关规定要求的其他职责。
数量下限 · 「不得少于2人」
-/
def check_66b9ba44518c_36 := floorMet 2
theorem rule_66b9ba44518c_36 (actual : Nat) : check_66b9ba44518c_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b9ba44518c_36 1, check_66b9ba44518c_36 2, check_66b9ba44518c_36 3) = (false, true, true) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第十七条　畜禽定点屠宰场（点）应当建立畜禽进场查验登记制度，依法查验检疫证明等文件，利用信息化手段核实相关信息，如实记录屠宰畜禽的来源、数量、检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证。没有检疫证明等文件或者检疫证明等文件与现场检查情况不符的，不得入场（点）屠宰。发现伪造、变造检疫证明的，应当及时报告农业农村主管部门。发生动物疫情时，还应当查验、记录运输车辆基本情况。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_a05095de9da9_17 := floorMet 2
theorem rule_a05095de9da9_17 (actual : Nat) : check_a05095de9da9_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a05095de9da9_17 1, check_a05095de9da9_17 2, check_a05095de9da9_17 3) = (false, true, true) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第十八条　畜禽定点屠宰场（点）接受委托屠宰的，应当与委托人签订委托屠宰协议，明确畜禽产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于二年。
畜禽定点屠宰场（点）接受委托屠宰时收取服务费的，按照政府制定的价格标准执行，收费标准应当张贴明示。
数量下限 · 「不得少于二年」
-/
def check_a05095de9da9_18 := floorMet 2
theorem rule_a05095de9da9_18 (actual : Nat) : check_a05095de9da9_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a05095de9da9_18 1, check_a05095de9da9_18 2, check_a05095de9da9_18 3) = (false, true, true) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第二十四条　畜禽定点屠宰场（点）应当建立出场记录制度。如实记录出场（点）畜禽产品的名称、规格、数量、检疫证明号、肉品品质检验合格证号、屠宰日期、出场（点）日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_a05095de9da9_24 := floorMet 2
theorem rule_a05095de9da9_24 (actual : Nat) : check_a05095de9da9_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a05095de9da9_24 1, check_a05095de9da9_24 2, check_a05095de9da9_24 3) = (false, true, true) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第三十六条　违反本条例规定，冒用或者使用伪造的畜禽定点屠宰证书或者标志牌的，由农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
畜禽定点屠宰场（点）出借、转让畜禽定点屠宰证书或者标志牌的，依法吊销畜禽定点屠宰证书，收回标志牌；有违法所得的，由农业农村主管部门没收违法所得，并处五万元以上十万元以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_a05095de9da9_36 := scaledBand 10 20
theorem rule_a05095de9da9_36 (base paid : Nat) :
    check_a05095de9da9_36 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_a05095de9da9_36 101 1009, check_a05095de9da9_36 101 1010, check_a05095de9da9_36 101 2020, check_a05095de9da9_36 101 2021, check_a05095de9da9_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第三十七条　违反本条例规定，畜禽定点屠宰场（点）有下列情形之一的，由农业农村主管部门责令改正；拒不改正的，处二万元以下的罚款：
（一）未按照要求及时报送屠宰、销售等相关信息的；
（二）畜禽定点屠宰场（点）内存放非本场（点）屠宰的畜禽产品的；
（三）变更畜禽定点屠宰场（点）名称、法定代表人（负责人），未按照规定申请办理变更畜禽定点屠宰证书的。
罚款上限 · 「二万元以下的罚款」
-/
def check_a05095de9da9_37 := ceilingMet 2000000
theorem rule_a05095de9da9_37 (actual : Nat) : check_a05095de9da9_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_a05095de9da9_37 1999999, check_a05095de9da9_37 2000000, check_a05095de9da9_37 2000001) = (true, true, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第三十九条　违反本条例规定，畜禽定点屠宰场（点）、其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对畜禽定点屠宰场（点）或者其他单位的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款。
畜禽定点屠宰场（点）对畜禽、畜禽产品注水或者注入其他物质的，除依照前款规定处罚外，还应当由农业农村主管部门责令停业整顿；情节严重的，依法吊销畜禽定点屠宰证书，收回标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_a05095de9da9_39 := scaledBand 10 20
theorem rule_a05095de9da9_39 (base paid : Nat) :
    check_a05095de9da9_39 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_a05095de9da9_39 101 1009, check_a05095de9da9_39 101 1010, check_a05095de9da9_39 101 2020, check_a05095de9da9_39 101 2021, check_a05095de9da9_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第四十三条　违反本条例规定，畜禽定点屠宰场（点）应当召回畜禽产品而不召回的，由农业农村主管部门责令召回，停止屠宰；拒不召回或者拒不停止屠宰的，责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，依法吊销畜禽定点屠宰证书，收回标志牌。
委托人拒不执行召回规定的，依照前款规定处罚。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_a05095de9da9_43 := scaledBand 10 20
theorem rule_a05095de9da9_43 (base paid : Nat) :
    check_a05095de9da9_43 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_a05095de9da9_43 101 1009, check_a05095de9da9_43 101 1010, check_a05095de9da9_43 101 2020, check_a05095de9da9_43 101 2021, check_a05095de9da9_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文
第三十四条　管道企业制定的本企业管道事故应急预案应当包含每个高后果区的现场处置方案。管道企业制定的应急预案应当与当地政府的应急预案相衔接，并报管道所在地县级人民政府管道保护主管部门备案。高后果区情况变化时，管道企业应当更新或者重新制定高后果区现场处置方案。
管道保护主管部门每年应当组织管道企业和高后果区人员进行不少于一次的应急演练。
数量下限 · 「不少于一次」
-/
def check_6e85c9b5517a_34 := floorMet 1
theorem rule_6e85c9b5517a_34 (actual : Nat) : check_6e85c9b5517a_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6e85c9b5517a_34 0, check_6e85c9b5517a_34 1, check_6e85c9b5517a_34 2) = (false, true, true) := by decide

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文
第二十八条　从事粮食收购、加工、储存、销售等活动的经营者以及饲料、工业用粮企业，应当建立粮食经营台账，并按照有关规定，向所在地县级以上人民政府粮食行政管理部门报送基本数据和有关情况。粮食经营者保留粮食经营台账的期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_4955515a8833_28 := floorMet 3
theorem rule_4955515a8833_28 (actual : Nat) : check_4955515a8833_28 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_4955515a8833_28 2, check_4955515a8833_28 3, check_4955515a8833_28 4) = (false, true, true) := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文
第十三条　省红色资源保护管理利用工作联席会议按照国家和省的有关规定制定红色资源认定标准并组织实施。各级党史、文化和旅游（文物）、档案、退役军人、住房城乡建设等部门按照红色资源认定标准，组织开展红色资源调查工作，并将调查成果提交同级红色资源保护管理利用工作联席会议；县级未建立红色资源保护管理利用联席会议机制的，报市、州红色资源保护管理利用联席会议。市、州红色资源保护管理利用工作联席会议将调查成果汇总审核后，报省红色资源保护管理利用工作联席会议。
省红色资源保护管理利用工作联席会议按照公开、公平、公正的原则，组织专家评审，拟订列入红色资源名录的建议名单。建议名单应当向社会公示，征求公众意见，公示时间不少于二十日。根据专家评审意见和公示结果，提出红色资源建议名录，报省人民政府核定后公布。
开展红色资源调查工作的部门，应当做好记录、整理、建档工作。
鼓励组织和个人向开展红色资源调查工作的部门提出列入红色资源名录的建议。
数量下限 · 「不少于二十日」
-/
def check_de3c6091d0b1_13 := floorMet 20
theorem rule_de3c6091d0b1_13 (actual : Nat) : check_de3c6091d0b1_13 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_de3c6091d0b1_13 19, check_de3c6091d0b1_13 20, check_de3c6091d0b1_13 21) = (false, true, true) := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文
第四十二条　违反本条例规定，擅自设置、移动、涂污、损毁红色资源保护标识的，由文化和旅游（文物）部门给予警告，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_de3c6091d0b1_42 := ceilingMet 50000
theorem rule_de3c6091d0b1_42 (actual : Nat) : check_de3c6091d0b1_42 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_de3c6091d0b1_42 49999, check_de3c6091d0b1_42 50000, check_de3c6091d0b1_42 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
