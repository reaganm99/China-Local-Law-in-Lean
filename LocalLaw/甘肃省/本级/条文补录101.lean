import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文
第二十二条　违反本条例第六条第二款规定的，由炳灵寺石窟保护管理机构给予警告，可以并处二百元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_7e3216d586dd_22 := ceilingMet 20000
theorem rule_7e3216d586dd_22 (actual : Nat) : check_7e3216d586dd_22 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_7e3216d586dd_22 19999, check_7e3216d586dd_22 20000, check_7e3216d586dd_22 20001) = (true, true, false) := by decide

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文
第十条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育；农村山区或者边远地区等条件不具备的地区的儿童，可以推迟到七周岁。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当按照规定提出申请，由当地乡（镇）人民政府或者县（市、区）人民政府教育行政部门批准。
年满周岁 · 「年满六周岁」
-/
def check_94d3dd12bdde_10 := floorMet 6
theorem rule_94d3dd12bdde_10 (actual : Nat) : check_94d3dd12bdde_10 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_94d3dd12bdde_10 5, check_94d3dd12bdde_10 6, check_94d3dd12bdde_10 7) = (false, true, true) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第十条　乡镇人民代表大会会议一般每年举行两次，分别在年初和年中召开。会议召开的日期由乡镇人民代表大会主席团决定，并予以公布。
遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开的日期未能在当次会议上决定的，乡镇人民代表大会主席团可以另行决定，并予以公布。
乡镇人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_1c91a4cc3275_10 := fractionMin 1 5
theorem rule_1c91a4cc3275_10 (total part : Nat) :
    check_1c91a4cc3275_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_1c91a4cc3275_10 5 0, check_1c91a4cc3275_10 5 1, check_1c91a4cc3275_10 5 2, check_1c91a4cc3275_10 0 0, check_1c91a4cc3275_10 5 6) =
    (false, true, true, false, false) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第十二条　乡镇人民代表大会召开会议，应当根据实际需要，合理安排会期和会议日程，会期不少于一天；有选举等重要事项时，会期适当增加。
乡镇人民代表大会会议举行前，主席团应当公布会议召开的日期和建议议程，并至少在会议召开的一日前将会议资料送达代表和列席人员。
临时召集的乡镇人民代表大会会议不适用前两款规定。
数量下限 · 「不少于一天」
-/
def check_1c91a4cc3275_12 := floorMet 1
theorem rule_1c91a4cc3275_12 (actual : Nat) : check_1c91a4cc3275_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1c91a4cc3275_12 0, check_1c91a4cc3275_12 1, check_1c91a4cc3275_12 2) = (false, true, true) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第三十七条　主席团由乡镇人民代表大会从本级代表中选举产生，一般由五人至十一人组成，十万人以上的乡镇，主席团成员名额可以适当增加，但不得超过十五人。主席团成员中应当有一定比例的一线代表。
乡镇人民代表大会主席、副主席为主席团的成员。
主席团成员的名额由县级人民代表大会常务委员会根据人口规模并结合结构需要确定，在本届人民代表大会的任期内不再变动。
数量上限 · 「不得超过十五人」
-/
def check_1c91a4cc3275_37 := ceilingMet 15
theorem rule_1c91a4cc3275_37 (actual : Nat) : check_1c91a4cc3275_37 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_1c91a4cc3275_37 14, check_1c91a4cc3275_37 15, check_1c91a4cc3275_37 16) = (true, true, false) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第三十八条　在乡镇人民代表大会闭会期间，主席团会议一般每季度召开一次，也可以根据实际情况临时召开。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团会议由乡镇人民代表大会主席主持；主席因故不能主持会议时，由其委托的副主席或者其他主席团成员主持。
主席团举行会议时，可以根据会议内容，通知乡镇人民政府和有关单位负责人列席会议，可以邀请乡镇人民代表大会代表列席会议。
比例下限 · 「三分之二以上」
-/
def check_1c91a4cc3275_38 := fractionMin 2 3
theorem rule_1c91a4cc3275_38 (total part : Nat) :
    check_1c91a4cc3275_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_1c91a4cc3275_38 3 1, check_1c91a4cc3275_38 3 2, check_1c91a4cc3275_38 3 3, check_1c91a4cc3275_38 0 0, check_1c91a4cc3275_38 3 4) =
    (false, true, true, false, false) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第三十九条　主席团会议作出的决定，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_1c91a4cc3275_39 := moreThanHalf
theorem rule_1c91a4cc3275_39 (total yes : Nat) :
    check_1c91a4cc3275_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1c91a4cc3275_39 6 3, check_1c91a4cc3275_39 6 4, check_1c91a4cc3275_39 5 3, check_1c91a4cc3275_39 5 6, check_1c91a4cc3275_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第五十九条　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职，由主席团提请大会全体会议决定。大会接受辞职，须经乡镇人民代表大会过半数的代表通过。接受辞职的，应当予以公告。
过半数 · 「过半数」
-/
def check_1c91a4cc3275_59 := moreThanHalf
theorem rule_1c91a4cc3275_59 (total yes : Nat) :
    check_1c91a4cc3275_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1c91a4cc3275_59 6 3, check_1c91a4cc3275_59 6 4, check_1c91a4cc3275_59 5 3, check_1c91a4cc3275_59 5 6, check_1c91a4cc3275_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文
第十条　人事任免案经省人大常委会会议审议后，应当提付表决。表决采用无记名按表决器表决或者无记名投票表决等方式。表决时，省人大常委会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
决定代理省长、代理省监察委员会主任、代理省高级人民法院院长、代理省人民检察院检察长的人选，决定任命副省长、省人民政府秘书长和省人民政府组成部门的厅长、主任，任命省人大常委会办公厅、研究室、各工作委员会主任和省人大专门委员会副主任委员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长时，一般采用逐人无记名按表决器表决方式，经主任会议决定，也可以采用无记名投票表决方式；免职的，采用逐人无记名按表决器表决方式。
任免省人大常委会副秘书长和办公厅、研究室、各工作委员会副主任、省人大专门委员会委员、省监察委员会委员，决定任免专门人民法院院长、省人民检察院分院检察长，批准任免市（州）人民检察院检察长，采用逐人无记名按表决器表决方式；任免其他职务的人员，按照提请名单采用合并无记名按表决器表决方式。
无记名投票表决前，在省人大常委会组成人员中推选二名监票人，计票人从会议工作人员中指定；投票表决后，监票人报告计票情况，由会议主持人宣布表决结果。
常委会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
表决以省人大常委会全体组成人员的过半数赞成票通过。
过半数 · 「过半数」
-/
def check_ca15c11ff6fa_10 := moreThanHalf
theorem rule_ca15c11ff6fa_10 (total yes : Nat) :
    check_ca15c11ff6fa_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ca15c11ff6fa_10 6 3, check_ca15c11ff6fa_10 6 4, check_ca15c11ff6fa_10 5 3, check_ca15c11ff6fa_10 5 6, check_ca15c11ff6fa_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文
第十一条　听证陈述人确定后，听证机构应当在听证会举行十日前通知其相关事项，并提供法规草案文本和参阅资料。
听证陈述人应当按时出席听证会，因故不能出席的，应当提前五日告知听证机构。
提前量 · 「提前五日」
-/
def check_a407cbedce81_11 := leadDifference 5
theorem rule_a407cbedce81_11 (actual : Nat) : check_a407cbedce81_11 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_a407cbedce81_11 4, check_a407cbedce81_11 5, check_a407cbedce81_11 6) = (-1, 0, 1) := by decide

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_98e040e8498d_7 := moreThanHalf
theorem rule_98e040e8498d_7 (total yes : Nat) :
    check_98e040e8498d_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98e040e8498d_7 6 3, check_98e040e8498d_7 6 4, check_98e040e8498d_7 5 3, check_98e040e8498d_7 5 6, check_98e040e8498d_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文
第五十一条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_98e040e8498d_51 := moreThanHalf
theorem rule_98e040e8498d_51 (total yes : Nat) :
    check_98e040e8498d_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98e040e8498d_51 6 3, check_98e040e8498d_51 6 4, check_98e040e8498d_51 5 3, check_98e040e8498d_51 5 6, check_98e040e8498d_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文
第六条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_12b985e4e692_6 := fractionMin 2 3
theorem rule_12b985e4e692_6 (total part : Nat) :
    check_12b985e4e692_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_12b985e4e692_6 3 1, check_12b985e4e692_6 3 2, check_12b985e4e692_6 3 3, check_12b985e4e692_6 0 0, check_12b985e4e692_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文
第十一条　主席团主持省人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_12b985e4e692_11 := moreThanHalf
theorem rule_12b985e4e692_11 (total yes : Nat) :
    check_12b985e4e692_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_12b985e4e692_11 6 3, check_12b985e4e692_11 6 4, check_12b985e4e692_11 5 3, check_12b985e4e692_11 5 6, check_12b985e4e692_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文
第三十五条　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数一般应多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。省人民代表大会常务委员会副主任和省人民政府副省长的候选人数应比应选人数多一人至三人，省人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，进行差额选举。
如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_12b985e4e692_35 := floorMet 2
theorem rule_12b985e4e692_35 (actual : Nat) : check_12b985e4e692_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_12b985e4e692_35 1, check_12b985e4e692_35 2, check_12b985e4e692_35 3) = (false, true, true) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文
第三十七条　本省出席全国人民代表大会代表的候选人数，应比应选人数多五分之一至二分之一，进行差额选举。
提名的候选人数超过前款规定的，由主席团将全部候选人名单提交全体代表酝酿、讨论，进行预选，根据预选时得票多少的顺序，按照选举办法确定的具体差额比例，确定正式候选人名单。
提名、酝酿代表候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_12b985e4e692_37 := floorMet 2
theorem rule_12b985e4e692_37 (actual : Nat) : check_12b985e4e692_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_12b985e4e692_37 1, check_12b985e4e692_37 2, check_12b985e4e692_37 3) = (false, true, true) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文
第六十二条　大会全体会议表决议案，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_12b985e4e692_62 := moreThanHalf
theorem rule_12b985e4e692_62 (total yes : Nat) :
    check_12b985e4e692_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_12b985e4e692_62 6 3, check_12b985e4e692_62 6 4, check_12b985e4e692_62 5 3, check_12b985e4e692_62 5 6, check_12b985e4e692_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文
第四十条　经营者被责令暂停相关营业而不停止的，或者转移、隐匿、销毁依法登记保存的财物的，处相关营业所得或者转移、隐匿、销毁的财物价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1773282985a8_40 := scaledBand 1 3
theorem rule_1773282985a8_40 (base paid : Nat) :
    check_1773282985a8_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1773282985a8_40 101 100, check_1773282985a8_40 101 101, check_1773282985a8_40 101 303, check_1773282985a8_40 101 304, check_1773282985a8_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文
第九条　会计师事务所及其分所可以依法从事代理记账业务。除会计师事务所以外的机构，应当同时具备下列条件，并经其所在地县级人民政府财政部门批准，领取由财政部统一规定样式的代理记账许可证书，方可从事代理记账业务：
（一）为依法设立的企业；
（二）专职从业人员不少于三名；
（三）主管代理记账业务的负责人具有会计师以上专业技术职务资格或者从事会计工作不少于三年，且为专职从业人员；
（四）有健全的代理记账业务内部规范。
代理记账机构从业人员应当具有会计类专业基础知识和业务技能，能够独立处理基本会计业务，并由代理记账机构自主评价认定。
本条第一款所称专职从业人员是指仅在一个代理记账机构从事代理记账业务的人员。
数量下限 · 「不少于三名」
-/
def check_e3ba323f7c05_9 := floorMet 3
theorem rule_e3ba323f7c05_9 (actual : Nat) : check_e3ba323f7c05_9 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e3ba323f7c05_9 2, check_e3ba323f7c05_9 3, check_e3ba323f7c05_9 4) = (false, true, true) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文
第二十二条　供电企业在发电、供电系统正常的情况下，应当连续向电力用户供电，不得中断。电网计划停电检修应当尽量与重要电力用户设备检修同步进行。供电设施计划停电检修，应当提前七日通知电力用户或者公告；供电设施临时停电检修，应当提前二十四小时通知重要电力用户。供电企业应当按照公告或者通知时间及时恢复供电，未能按时供电的，应当及时通知电力用户，并说明原因。
电力用户对供电企业未能按时恢复供电有异议的，可以向电力管理部门投诉，受理投诉的电力管理部门应当依法处理。
提前量 · 「提前七日」
-/
def check_ceb74e470c72_22 := leadDifference 7
theorem rule_ceb74e470c72_22 (actual : Nat) : check_ceb74e470c72_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_ceb74e470c72_22 6, check_ceb74e470c72_22 7, check_ceb74e470c72_22 8) = (-1, 0, 1) := by decide

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文
第三十七条　政府采购部门应当在政府采购监督管理部门指定的媒体上及时公开政府采购全过程信息，为中小企业公平参与政府采购提供指导和服务。鼓励采购部门对信用记录良好的中小企业供应商减免投标保证金、履约保证金。
向中小企业预留的采购份额应当不低于本部门年度政府采购项目预算总额的百分之三十，其中预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇。在同等条件下，优先购买中小企业提供的合格产品或者服务。
比例下限 · 「不低于百分之六十」
-/
def check_8feb23118829_37 := fractionMin 60 100
theorem rule_8feb23118829_37 (total part : Nat) :
    check_8feb23118829_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_8feb23118829_37 100 59, check_8feb23118829_37 100 60, check_8feb23118829_37 100 61, check_8feb23118829_37 0 0, check_8feb23118829_37 100 101) =
    (false, true, true, false, false) := by decide

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文
第二十五条　职务科技成果转化后，由科技成果完成单位对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。奖励和报酬的方式、数额和时限，科技成果完成单位可以规定或者与科技人员约定。未规定、也未约定奖励和报酬方式、数额和时限的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
(一)将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之六十的比例；
(二)利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之六十的比例；
(三)将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
比例下限 · 「不低于百分之十」
-/
def check_b231509666f4_25 := fractionMin 10 100
theorem rule_b231509666f4_25 (total part : Nat) :
    check_b231509666f4_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_b231509666f4_25 100 9, check_b231509666f4_25 100 10, check_b231509666f4_25 100 11, check_b231509666f4_25 0 0, check_b231509666f4_25 100 101) =
    (false, true, true, false, false) := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文
第十二条　学校应当按照国家规定开齐开足体育课，并将达到国家学生体质健康标准要求作为教育教学考核的重要内容；根据国家学生体质健康标准，每年进行一次学生体质健康检测；保证学生在校期间每天不少于一小时的体育锻炼。
鼓励中小学校开设体育特长班，发展传统体育项目；鼓励有条件的高等院校组建高水平运动队，提高学校竞技体育水平。
幼儿园应当开展符合学前儿童特点的体育活动。
数量下限 · 「不少于一小时」
-/
def check_646e60b1800d_12 := floorMet 1
theorem rule_646e60b1800d_12 (actual : Nat) : check_646e60b1800d_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_646e60b1800d_12 0, check_646e60b1800d_12 1, check_646e60b1800d_12 2) = (false, true, true) := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文
第三十二条　公共体育场地设施应当向社会免费或者低收费开放，除季节性、突发事件应急处置等情形闭馆外，每周不少于三十五小时，每年不少于三百三十日，并公示服务内容、开放时间等事项。法定节假日和学校寒暑假期间应当延长开放时间。
政府投资兴办的全民健身场所，应当逐步向公众免费开放，公园、广场应当向公众免费提供健身活动场所。
在不影响正常工作、生产、教学秩序和安全的情况下，鼓励国家机关、企业事业单位和其他组织内部的体育场地设施向社会开放。
学校的体育场地设施应当在课余时间和节假日向学生开放。
数量下限 · 「不少于三十五小时」
-/
def check_646e60b1800d_32 := floorMet 35
theorem rule_646e60b1800d_32 (actual : Nat) : check_646e60b1800d_32 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_646e60b1800d_32 34, check_646e60b1800d_32 35, check_646e60b1800d_32 36) = (false, true, true) := by decide

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文
第九条　地方性法规制定机关征集五年立法规划项目和年度立法计划项目建议，应当发布与公众参与相关的立法信息。
地方性法规制定机关、起草单位公开征求公众对法规草案的意见的，应当发布与公众参与相关的立法信息。法规草案向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_cd1a8c50214a_9 := floorMet 30
theorem rule_cd1a8c50214a_9 (actual : Nat) : check_cd1a8c50214a_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_cd1a8c50214a_9 29, check_cd1a8c50214a_9 30, check_cd1a8c50214a_9 31) = (false, true, true) := by decide

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文
第二十五条　公共文化设施应当根据其功能特点以及服务对象的需求合理确定开放时间,开放时间不得少于国家和本省规定的最低时限。鼓励公共文化设施提供延时、错时开放服务。
公共文化设施在公休日应当正常开放，在国家法定节假日、学校寒暑假期间适当延长开放时间。
公共文化设施管理单位应当公示服务项目和开放时间。公共文化设施因维修等原因需要暂时停止开放的，应当提前七日向社会公告；临时停止开放的，应当及时公告。
提前量 · 「提前七日」
-/
def check_099eb5788a1e_25 := leadDifference 7
theorem rule_099eb5788a1e_25 (actual : Nat) : check_099eb5788a1e_25 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_099eb5788a1e_25 6, check_099eb5788a1e_25 7, check_099eb5788a1e_25 8) = (-1, 0, 1) := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文
第十四条　应聘警务辅助人员应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护宪法，遵守国家法律法规；
（三）拥护中国共产党和社会主义制度；
（四）年满十八周岁；
（五）身心健康、品行良好；
（六）具有高中以上文化程度及履行岗位职责所需的工作能力；
（七）国家和本省规定的其他条件。
文职警务辅助人员应当具备大学专科以上文化程度及履行岗位职责所需要的专业资质和专门技能。
禁止聘用法律法规和国家有关规定所规定的不得从事警务辅助工作的人员。
年满周岁 · 「年满十八周岁」
-/
def check_0038ef84349d_14 := floorMet 18
theorem rule_0038ef84349d_14 (actual : Nat) : check_0038ef84349d_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0038ef84349d_14 17, check_0038ef84349d_14 18, check_0038ef84349d_14 19) = (false, true, true) := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文
第五十条　国道、省道、县道、乡道以及高速公路建筑控制区范围，依照有关法律、行政法规的规定执行。村道建筑控制区的范围从公路用地外缘起向外的距离应当不少于三米。
新建村镇、开发区、厂矿、住宅小区、学校、货物集散地、大型商业网点、农贸市场等公共场所，其用地边界外缘与公路建筑控制区边界外缘的距离，国道、省道不少于五十米；县道、乡道不少于二十米；村道不少于十米，并应当尽可能建设在公路一侧。
除公路防护、养护需要外，禁止在公路两侧的建筑控制区内修建建筑物和地面构筑物。需要在建筑控制区内埋设管线、电缆等施工作业的，应当事先经县级以上人民政府交通运输主管部门批准。
数量下限 · 「不少于三米」
-/
def check_85b302223cfa_50 := floorMet 3
theorem rule_85b302223cfa_50 (actual : Nat) : check_85b302223cfa_50 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_85b302223cfa_50 2, check_85b302223cfa_50 3, check_85b302223cfa_50 4) = (false, true, true) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文
第六十六条　养老服务机构或者个人骗取补贴、补助、奖励的，由县级以上人民政府民政部门责令退回，并处骗取补贴、补助、奖励数额一倍以上三倍以下罚款;构成违反治安管理行为的，由公安机关依法给予处罚;构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_cc23b9ca1c1b_66 := scaledBand 1 3
theorem rule_cc23b9ca1c1b_66 (base paid : Nat) :
    check_cc23b9ca1c1b_66 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cc23b9ca1c1b_66 101 100, check_cc23b9ca1c1b_66 101 101, check_cc23b9ca1c1b_66 101 303, check_cc23b9ca1c1b_66 101 304, check_cc23b9ca1c1b_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第十二条　农业机械生产者应当具备与所生产的农业机械相适应的生产条件，依据产品标准进行生产，按照农业机械安全技术标准对生产的农业机械进行检验，在产品显著位置设置永久性铭牌，注明基本信息，并在危险部位设置安全防护装置、警示标志和中文警示说明。依法应当进行认证的农业机械，在出厂前应当标注认证标志。
农业机械产品涉及人身安全、农产品质量安全和环境保护的技术要求的，应当符合国家技术规范强制性要求。
农业机械生产者应当建立产品出厂记录制度。出厂记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_34baffc9cf3a_12 := floorMet 3
theorem rule_34baffc9cf3a_12 (actual : Nat) : check_34baffc9cf3a_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_34baffc9cf3a_12 2, check_34baffc9cf3a_12 3, check_34baffc9cf3a_12 4) = (false, true, true) := by decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第十三条　农业机械销售者应当执行进货检查验收制度。对依法实行生产许可证、强制性产品认证和推广鉴定证书的农业机械产品，销售者应当在供货方提供有关证明后进货。
农业机械销售者应当建立销售记录制度。销售记录保存期限不得少于三年。
农业机械销售者应当向购买者说明农业机械操作方法和安全注意事项，并依法开具销售发票。
数量下限 · 「不得少于三年」
-/
def check_34baffc9cf3a_13 := floorMet 3
theorem rule_34baffc9cf3a_13 (actual : Nat) : check_34baffc9cf3a_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_34baffc9cf3a_13 2, check_34baffc9cf3a_13 3, check_34baffc9cf3a_13 4) = (false, true, true) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十二条　违反本条例规定，擅自变更禁止生产区标示牌内容，损毁禁止生产区标示牌的，由县级以上人民政府农业农村行政主管部门责令限期改正；逾期未改的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_f553e5b81196_42 := ceilingMet 100000
theorem rule_f553e5b81196_42 (actual : Nat) : check_f553e5b81196_42 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f553e5b81196_42 99999, check_f553e5b81196_42 100000, check_f553e5b81196_42 100001) = (true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第四十五条　违反本条例规定，未建、伪造农产品生产档案的，由县级以上人民政府农业农村行政主管部门责令限期改正；逾期未改的，处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_f553e5b81196_45 := ceilingMet 200000
theorem rule_f553e5b81196_45 (actual : Nat) : check_f553e5b81196_45 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_f553e5b81196_45 199999, check_f553e5b81196_45 200000, check_f553e5b81196_45 200001) = (true, true, false) := by decide

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文
第十四条　贫困户、贫困村的公示期不少于五个工作日。在公示期内，村民或者有关人员对公示内容有异议的，由发布公示的村民委员会、乡镇人民政府或者县人民政府在七个工作日内作出书面答复；对答复不服的，可以向上一级人民政府提出复核申请，并由其在十五个工作日内做出书面复核答复。
数量下限 · 「不少于五个工作日」
-/
def check_d2f1038df957_14 := floorMet 5
theorem rule_d2f1038df957_14 (actual : Nat) : check_d2f1038df957_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d2f1038df957_14 4, check_d2f1038df957_14 5, check_d2f1038df957_14 6) = (false, true, true) := by decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文
第二十七条　非农村集体经济组织成员长期在农村集体经济组织工作，对集体做出贡献的，经农村集体经济组织成员大会全体成员四分之三以上同意，可以享有参与分配集体收益、享受农村集体经济组织提供的服务和福利，以及法律法规和农村集体经济组织章程规定的其他权利。
比例下限 · 「四分之三以上」
-/
def check_2af2d57af4c8_27 := fractionMin 3 4
theorem rule_2af2d57af4c8_27 (total part : Nat) :
    check_2af2d57af4c8_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_2af2d57af4c8_27 4 2, check_2af2d57af4c8_27 4 3, check_2af2d57af4c8_27 4 4, check_2af2d57af4c8_27 0 0, check_2af2d57af4c8_27 4 5) =
    (false, true, true, false, false) := by decide

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文
第二十九条　供水单位应当遵守下列规定：
（一）供水水量、水质和水压符合规定标准，并保证安全稳定供水；
（二）依照核定的价格计量收费；
（三）定期检查、维护供水设施；
（四）设立供水事故抢修电话，并向社会公布；
（五）临时停止供水的，应当提前二十四小时通知用水户；因发生自然灾害或者紧急事故，无法提前通知的，应当在抢修的同时通知用水户，并报告当地人民政府和水行政主管部门；
（六）建立规范的供水档案管理制度。
提前量 · 「提前二十四小时」
-/
def check_8a8a1fd97796_29 := leadDifference 24
theorem rule_8a8a1fd97796_29 (actual : Nat) : check_8a8a1fd97796_29 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_8a8a1fd97796_29 23, check_8a8a1fd97796_29 24, check_8a8a1fd97796_29 25) = (-1, 0, 1) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二十二条　经营者因停业、歇业、注销等导致单用途预付消费卡无法兑付，或者经营场所迁移，应当提前三十日通过多种形式告知消费者，并在经营场所、网页的显著位置发布公告。
提前量 · 「提前三十日」
-/
def check_15dd48d27e6a_22 := leadDifference 30
theorem rule_15dd48d27e6a_22 (actual : Nat) : check_15dd48d27e6a_22 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_15dd48d27e6a_22 29, check_15dd48d27e6a_22 30, check_15dd48d27e6a_22 31) = (-1, 0, 1) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二十五条　经营者应当为消费者了解单用途预付消费卡使用情况、消费记录、余额等信息提供查询。
经营者应当自最后一笔交易完成之日起保存交易记录至少三年，方便消费者查询、复制，并确保交易资料的完整性、保密性、准确性。
数量下限 · 「至少三年」
-/
def check_15dd48d27e6a_25 := floorMet 3
theorem rule_15dd48d27e6a_25 (actual : Nat) : check_15dd48d27e6a_25 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_15dd48d27e6a_25 2, check_15dd48d27e6a_25 3, check_15dd48d27e6a_25 4) = (false, true, true) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第五十三条　经过省人民代表大会常务委员会会议审议的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
机关、组织和公民对法规案的意见或者建议，可以向常务委员会法制工作机构提出。
数量下限 · 「不少于三十日」
-/
def check_32091514bb1a_53 := floorMet 30
theorem rule_32091514bb1a_53 (actual : Nat) : check_32091514bb1a_53 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_32091514bb1a_53 29, check_32091514bb1a_53 30, check_32091514bb1a_53 31) = (false, true, true) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第四十三条　信教公民有进行经常性集体宗教活动需要，尚不具备条件申请设立宗教活动场所的，由信教公民代表向所在地县级宗教事务部门提出指定宗教临时活动地点的申请。县级宗教事务部门征求所在地宗教团体和乡级人民政府意见后，作出批准或者不予批准的决定。
所在地乡级人民政府在县级宗教事务部门指导下，负责对临时活动地点的活动进行监管。村民委员会、居民委员会应当协助乡级人民政府对临时活动地点的活动进行监管。信教公民代表应当定期向乡级人民政府报告活动开展和财务管理情况。
临时活动地点有效期最长为三年。期满后仍不具备设立宗教活动场所条件且信教公民仍有举行经常性集体宗教活动需要的，应当重新申请。具备设立宗教活动场所条件的，应当按照本条例第二十七条规定的程序办理。
临时活动地点的宗教活动应当符合国家行政法规和本条例的相关规定。
数量上限 · 「最长为三年」
-/
def check_4bc68c1b298e_43 := ceilingMet 3
theorem rule_4bc68c1b298e_43 (actual : Nat) : check_4bc68c1b298e_43 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4bc68c1b298e_43 2, check_4bc68c1b298e_43 3, check_4bc68c1b298e_43 4) = (true, true, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第八十二条　擅自设立宗教活动场所的，宗教活动场所已被撤销登记或者吊销登记证书仍然进行宗教活动的，或者擅自设立宗教院校的，由宗教事务部门会同有关部门予以取缔，有违法所得、非法财物的，没收违法所得和非法财物，违法所得无法确定的，处五万元以下的罚款；有违法房屋、构筑物的，由规划、建设等部门依法处理；有违反治安管理行为的，依法给予治安管理处罚。
非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点组织、举行宗教活动，接受宗教性捐赠的，由宗教事务部门会同有关部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，可以并处违法所得一倍以上三倍以下的罚款；违法所得无法确定的，处五万元以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_4bc68c1b298e_82 := scaledBand 1 3
theorem rule_4bc68c1b298e_82 (base paid : Nat) :
    check_4bc68c1b298e_82 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4bc68c1b298e_82 101 100, check_4bc68c1b298e_82 101 101, check_4bc68c1b298e_82 101 303, check_4bc68c1b298e_82 101 304, check_4bc68c1b298e_82 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第八十八条　假冒宗教教职人员进行宗教活动或者骗取钱财等违法活动的，由宗教事务部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并处一万元以下的罚款；有违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_4bc68c1b298e_88 := ceilingMet 1000000
theorem rule_4bc68c1b298e_88 (actual : Nat) : check_4bc68c1b298e_88 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_4bc68c1b298e_88 999999, check_4bc68c1b298e_88 1000000, check_4bc68c1b298e_88 1000001) = (true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文
第八条　凡年满六周岁的儿童，不分性别、民族、种族，都应当入学接受当地规定年限的义务教育；条件不具备的地方，入学年龄可为七周岁。
年满周岁 · 「年满六周岁」
-/
def check_8ea3a0226edc_8 := floorMet 6
theorem rule_8ea3a0226edc_8 (actual : Nat) : check_8ea3a0226edc_8 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_8ea3a0226edc_8 5, check_8ea3a0226edc_8 6, check_8ea3a0226edc_8 7) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文
第二十三条　县级以上的地方各级人民代表大会代表根据本级人民代表大会常务委员会的安排，对本级或者下级国家机关和有关单位的工作进行视察。乡、民族乡、镇的人民代表大会代表根据本级人民代表大会主席团的安排，对本级人民政府和有关单位的工作进行视察，视察每年不少于一次。代表进行视察时，可以提出约见本级或者下级有关国家机关负责人。被约见的有关国家机关负责人或者由他委托的负责人员应当听取代表的建议、批评和意见。
代表可以持代表证就地进行视察。县级以上人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表要求，联系安排本级或者上级代表持代表证就地进行视察。代表持证视察时，不得将涉及代表本人及亲属个人利害关系的问题作为视察内容。
数量下限 · 「不少于一次」
-/
def check_261e897a005c_23 := floorMet 1
theorem rule_261e897a005c_23 (actual : Nat) : check_261e897a005c_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_261e897a005c_23 0, check_261e897a005c_23 1, check_261e897a005c_23 2) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文
第二十四条　代表根据本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会重点工作，每年开展专题调研不少于一次。
数量下限 · 「不少于一次」
-/
def check_261e897a005c_24 := floorMet 1
theorem rule_261e897a005c_24 (actual : Nat) : check_261e897a005c_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_261e897a005c_24 0, check_261e897a005c_24 1, check_261e897a005c_24 2) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第三十四条　代表候选人按选区或者选举单位提名产生。凡本行政区域内的选民都可以被提名为本级人民代表大会的代表候选人。
由选民直接选举人民代表大会代表的，代表候选人由各选区选民和各政党、各人民团体提名推荐。选举委员会汇总后，将代表候选人名单及代表候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提代表候选人的人数超过选举法第三十一条规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单;对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提代表候选人的人数符合选举法第三十一条规定的差额比例，直接进行投票选举。如果所提代表候选人的人数超过选举法第三十一条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据选举法确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
数量下限 · 「不得少于两天」
-/
def check_c41837ddbaee_34 := floorMet 2
theorem rule_c41837ddbaee_34 (actual : Nat) : check_c41837ddbaee_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c41837ddbaee_34 1, check_c41837ddbaee_34 2, check_c41837ddbaee_34 3) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第三十八条　由选民直接选举人民代表大会代表时，选民居住比较集中的，可以召开选举大会，进行选举；因患有疾病等原因行动不便或者居住分散并且交通不便的选民，可以在流动票箱投票；使用流动票箱投票时，至少要有两名监票人和一名计票人负责流动票箱的投票工作。
选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。选民如果在选举期间外出的，经选举委员会同意，可以通过信函、传真或者其他可记载、可存查的方式委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
选举各级人民代表大会代表时，一律采用无记名投票的方式。选举时应当设有秘密写票处。
数量上限 · 「不得超过三人」
-/
def check_c41837ddbaee_38 := ceilingMet 3
theorem rule_c41837ddbaee_38 (actual : Nat) : check_c41837ddbaee_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_c41837ddbaee_38 2, check_c41837ddbaee_38 3, check_c41837ddbaee_38 4) = (true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第四十九条　县级以上地方各级人民代表大会举行会议时，主席团或者十分之一以上代表联名，可以提出对由该级人民代表大会选出的上一级人民代表大会代表的罢免案，经全体代表过半数通过，始得罢免；在代表大会闭会期间，县级以上的地方各级人民代表大会常务委员会主任会议或者常务委员会五分之一以上组成人员联名，可以向常务委员会提出对由该级人民代表大会选出的上一级人民代表大会代表的罢免案，经常务委员会组成人员过半数通过，始得罢免。
县级以上的地方各级人民代表大会举行会议的时候，被提出罢免的代表有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。罢免案经会议审议后，由主席团提请全体会议表决。
县级以上的地方各级人民代表大会常务委员会举行会议的时候，被提出罢免的代表有权在主任会议和常务委员会全体会议上提出申辩意见，或者书面提出申辩意见，由主任会议印发会议。罢免案经会议审议后，由主任会议提请全体会议表决。
免的决议，须报送上一级人民代表大会常务委员会备案、公告。
比例下限 · 「十分之一以上」
-/
def check_c41837ddbaee_49 := fractionMin 1 10
theorem rule_c41837ddbaee_49 (total part : Nat) :
    check_c41837ddbaee_49 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_c41837ddbaee_49 10 0, check_c41837ddbaee_49 10 1, check_c41837ddbaee_49 10 2, check_c41837ddbaee_49 0 0, check_c41837ddbaee_49 10 11) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第五十五条　补选县级人民代表大会代表，由县级人民代表大会常务委员会主持，乡镇人大主席团负责实施；补选乡级人民代表大会代表由乡镇人大主席团主持。
县级人民代表大会常务委员会或者乡级人民代表大会主席团应当在补选日的七日以前向原选区选民发布补选公告，五日以前公布候选人名单，三日以前公布正式候选人名单。参加选举的选民人数超过原选区选民总数二分之一以上，选举有效。代表候选人获得参加投票的选民过半数的选票时，始得当选。
比例下限 · 「二分之一以上」
-/
def check_c41837ddbaee_55 := fractionMin 1 2
theorem rule_c41837ddbaee_55 (total part : Nat) :
    check_c41837ddbaee_55 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c41837ddbaee_55 2 0, check_c41837ddbaee_55 2 1, check_c41837ddbaee_55 2 2, check_c41837ddbaee_55 0 0, check_c41837ddbaee_55 2 3) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第七十九条　常务委员会会议审议撤职案遇到需要调查的问题时，由主任会议责成有关专门委员会或者常务委员会有关工作机构及时调查核实并向会议报告；如果会议期间无法查清的，由主任会议决定中止审议、继续调查或者组织特定问题调查委员会进行调查，由以后的常务委员会会议根据调查情况审议决定。
对撤职案进行调查的期限不得超过六十日。有关调查的具体事项由主任会议决定。
数量上限 · 「不得超过六十日」
-/
def check_e774851a4655_79 := ceilingMet 60
theorem rule_e774851a4655_79 (actual : Nat) : check_e774851a4655_79 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_e774851a4655_79 59, check_e774851a4655_79 60, check_e774851a4655_79 61) = (true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第八十条　撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e774851a4655_80 := moreThanHalf
theorem rule_e774851a4655_80 (total yes : Nat) :
    check_e774851a4655_80 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e774851a4655_80 6 3, check_e774851a4655_80 6 4, check_e774851a4655_80 5 3, check_e774851a4655_80 5 6, check_e774851a4655_80 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文
第三十一条　建设项目施工、地质勘查需要临时使用土地的，由县级以上人民政府自然资源主管部门批准。使用国有土地的，应当与自然资源主管部门签订临时使用土地合同；使用农民集体所有土地的，应当与土地所属的农村集体经济组织或者村民委员会签订临时使用土地合同。
土地使用者应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建筑物。临时用地使用人应当自临时用地期满之日起一年内，按照因地制宜的原则，恢复达到可供利用的条件。其中，使用耕地或者其他农用地的，应当恢复原种植条件或者植被条件；使用未利用地的，恢复原地形地貌，鼓励结合土地复垦提升生态系统功能。临时用地使用城市、镇规划区内土地的，使用人应当在批准期限内自行拆除临时建（构）筑物。
临时使用土地期限一般不超过二年。建设周期较长的交通、水利、能源等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。
抢险救灾、疫情防控等急需使用土地的，可以先行使用土地。其中，属于临时用地的，用后应当恢复原状并交还原土地使用者使用，不再办理用地审批手续；属于永久性建设用地的，建设单位应当在灾情、疫情应急处置工作结束后六个月内申请补办建设用地审批手续。
数量上限 · 「不超过二年」
-/
def check_b31370d62281_31 := ceilingMet 2
theorem rule_b31370d62281_31 (actual : Nat) : check_b31370d62281_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b31370d62281_31 1, check_b31370d62281_31 2, check_b31370d62281_31 3) = (true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第十一条　居民委员会实行居务公开制度，一般事项至少每季度公开一次；财务往来较多的，财务收支情况应当每月公布一次；涉及居民利益的重大事项应当随时公布。
居务事项通过居务公开栏公开，也可以采用现代信息技术公开，接受居民监督。公开的期限不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_2a0cb65e55dd_11 := floorMet 15
theorem rule_2a0cb65e55dd_11 (actual : Nat) : check_2a0cb65e55dd_11 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_2a0cb65e55dd_11 14, check_2a0cb65e55dd_11 15, check_2a0cb65e55dd_11 16) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第十四条　居民委员会成员接受居民会议或者居民代表会议对其履行职责情况的民主评议。
民主评议每年至少进行一次，由居务监督委员会主持。民主评议结果应当经居民会议或者居民代表会议到会人员的过半数通过，并及时向居民公布。居民委员会成员连续两次被评议为不称职的，其职务终止。
过半数 · 「过半数」
-/
def check_2a0cb65e55dd_14 := moreThanHalf
theorem rule_2a0cb65e55dd_14 (total yes : Nat) :
    check_2a0cb65e55dd_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a0cb65e55dd_14 6 3, check_2a0cb65e55dd_14 6 4, check_2a0cb65e55dd_14 5 3, check_2a0cb65e55dd_14 5 6, check_2a0cb65e55dd_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文
第十三条　工会主席、副主席、委员按照《中国工会章程》民主选举产生，其任期与工会委员会的任期相同。工会主席、副主席任期未满时，不得随意调动其工作。因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
罢免工会主席、副主席应当召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。
工会主席、副主席、委员缺额时，应当及时补选。
过半数 · 「过半数」
-/
def check_78619d819541_13 := moreThanHalf
theorem rule_78619d819541_13 (total yes : Nat) :
    check_78619d819541_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_78619d819541_13 6 3, check_78619d819541_13 6 4, check_78619d819541_13 5 3, check_78619d819541_13 5 6, check_78619d819541_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文
第十五条　用人单位工会专职工作人员的工资、奖励、补贴等，由所在单位支付；社会保险和其他福利待遇等，享受本单位职工同等待遇。
企业、社会组织工会兼职工作人员按照相关规定可以给予适当补贴。
基层工会的非专职委员占用生产或者工作时间参加会议或者从事工会工作，每月不超过三个工作日，其工资照发，其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_78619d819541_15 := ceilingMet 3
theorem rule_78619d819541_15 (actual : Nat) : check_78619d819541_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_78619d819541_15 2, check_78619d819541_15 3, check_78619d819541_15 4) = (true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第二条　凡涉及本省行政区域内对未成年人的保护，适用本办法。
本办法所称未成年人是指未满十八周岁的公民。
法律、行政法规对未成年人保护工作已有规定的，依照其规定执行。
未满周岁 · 「未满十八周岁」
-/
def check_48f5db816f89_2 := younger 18
theorem rule_48f5db816f89_2 (actual : Nat) : check_48f5db816f89_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_48f5db816f89_2 17, check_48f5db816f89_2 18, check_48f5db816f89_2 19) = (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第十条　未成年人的父母或者其他监护人不得实施下列行为：
（一）虐待、遗弃、非法送养未成年人或者对未成年人实施家庭暴力；
（二）放任、教唆或者利用未成年人实施违法犯罪行为；
（三）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）放任、唆使未成年人吸烟（含电子烟，下同）、饮酒、赌博、流浪乞讨或者欺凌他人；
（五）放任或者迫使应当接受义务教育的未成年人失学、辍学；
（六）放任未成年人沉迷网络，接触危害或者可能影响其身心健康的图书、报刊、电影、广播电视节目、音像制品、电子出版物和网络信息等；
（七）放任未成年人进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（八）允许、迫使未成年人从事国家规定以外的劳动；
（九）允许、迫使未成年人结婚或者为未成年人订立婚约；
（十）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十一）让未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；
（十二）让未满十六周岁的未成年人脱离监护单独生活；
（十三）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
未满周岁 · 「未满八周岁」
-/
def check_48f5db816f89_10 := younger 8
theorem rule_48f5db816f89_10 (actual : Nat) : check_48f5db816f89_10 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_48f5db816f89_10 7, check_48f5db816f89_10 8, check_48f5db816f89_10 9) = (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第五十条　任何组织或者个人不得招用未满十六周岁未成年人，国家另有规定的除外。
营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所不得招用已满十六周岁的未成年人。
招用已满十六周岁未成年人的单位和个人应当执行国家在工种、劳动时间、劳动强度和保护措施等方面的规定，不得安排其从事过重、有毒、有害等危害未成年人身心健康的劳动或者危险作业。
任何组织或者个人不得组织未成年人进行危害其身心健康的表演等活动。经未成年人的父母或者其他监护人同意，未成年人参与演出、节目制作等活动，活动组织方应当根据国家有关规定，保障未成年人合法权益。
未满周岁 · 「未满十六周岁」
-/
def check_48f5db816f89_50 := younger 16
theorem rule_48f5db816f89_50 (actual : Nat) : check_48f5db816f89_50 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_48f5db816f89_50 15, check_48f5db816f89_50 16, check_48f5db816f89_50 17) = (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第五十九条　信息处理者通过网络处理未成年人个人信息的，应当遵循合法、正当和必要的原则。处理不满十四周岁未成年人个人信息的，应当征得未成年人的父母或者其他监护人同意，但法律、行政法规另有规定的除外。
未成年人、父母或者其他监护人要求信息处理者更正、删除未成年人个人信息的，信息处理者应当及时采取措施予以更正、删除，但法律、行政法规另有规定的除外。
未满周岁 · 「不满十四周岁」
-/
def check_48f5db816f89_59 := younger 14
theorem rule_48f5db816f89_59 (actual : Nat) : check_48f5db816f89_59 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_48f5db816f89_59 13, check_48f5db816f89_59 14, check_48f5db816f89_59 15) = (true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十二条　村民小组组长由村民委员会召集村民小组会议推选产生。推选村民小组组长，由本村民小组十八周岁以上的村民三分之二以上或者三分之二以上的户的代表参加，并须经到会人员的过半数同意始得当选。
村民小组十八周岁以上的村民五分之一以上或者三分之一以上的户的代表认为村民小组组长不称职的，可以向村民委员会书面提出罢免要求，由村民委员会召集村民小组会议讨论决定。
过半数 · 「过半数」
-/
def check_1363eea8ec3d_12 := moreThanHalf
theorem rule_1363eea8ec3d_12 (total yes : Nat) :
    check_1363eea8ec3d_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1363eea8ec3d_12 6 3, check_1363eea8ec3d_12 6 4, check_1363eea8ec3d_12 5 3, check_1363eea8ec3d_12 5 6, check_1363eea8ec3d_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十四条　村民委员会实行村务公开制度。村务事项通过村务公开栏公开，也可以通过听证会、入户告知、村民告知书等形式公开，鼓励采用现代信息技术公开，必要时可在村民会议或者村民代表会议上公开。
村务事项公开时，除公布相关内容外，还应当标明公布日期、截止日期及村务监督委员会的联系方式，接受村民监督。公开的期限不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_1363eea8ec3d_14 := floorMet 15
theorem rule_1363eea8ec3d_14 (actual : Nat) : check_1363eea8ec3d_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1363eea8ec3d_14 14, check_1363eea8ec3d_14 15, check_1363eea8ec3d_14 16) = (false, true, true) := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十七条　村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。
民主评议每年至少进行一次，由村务监督委员会主持。评议结果应当经村民会议或者村民代表会议到会人员的过半数通过，并及时向村民公布。村民委员会成员连续两次被评议为不称职的，其职务终止；由村民或者村集体承担误工补贴的聘用人员被评议为不称职的，应当予以解聘。
过半数 · 「过半数」
-/
def check_1363eea8ec3d_17 := moreThanHalf
theorem rule_1363eea8ec3d_17 (total yes : Nat) :
    check_1363eea8ec3d_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1363eea8ec3d_17 6 3, check_1363eea8ec3d_17 6 4, check_1363eea8ec3d_17 5 3, check_1363eea8ec3d_17 5 6, check_1363eea8ec3d_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文
第二十四条　需要临时使用林地的，应当经县级以上人民政府林业主管部门批准；临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物。
临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过二年」
-/
def check_f705b04fed9c_24 := ceilingMet 2
theorem rule_f705b04fed9c_24 (actual : Nat) : check_f705b04fed9c_24 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f705b04fed9c_24 1, check_f705b04fed9c_24 2, check_f705b04fed9c_24 3) = (true, true, false) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第七条　居民委员会每届任期五年，届满应当及时举行换届选举。居民委员会成员可以连选连任。
因特殊原因需要提前或者延期换届选举的，由居民委员会提出申请，经居民会议或者居民代表会议讨论通过后，由管辖社区的街道办事处报县（市、区）基层群众自治指导监督部门备案。
提前或者延期换届选举的时间一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_844369fb9bf6_7 := ceilingMet 1
theorem rule_844369fb9bf6_7 (actual : Nat) : check_844369fb9bf6_7 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_844369fb9bf6_7 0, check_844369fb9bf6_7 1, check_844369fb9bf6_7 2) = (true, true, false) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第十四条　召开居民选举委员会会议，应当有过半数成员参加。居民选举委员会议事实行少数服从多数的原则。
过半数 · 「过半数」
-/
def check_844369fb9bf6_14 := moreThanHalf
theorem rule_844369fb9bf6_14 (total yes : Nat) :
    check_844369fb9bf6_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_844369fb9bf6_14 6 3, check_844369fb9bf6_14 6 4, check_844369fb9bf6_14 5 3, check_844369fb9bf6_14 5 6, check_844369fb9bf6_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第十五条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
居民的年龄计算以选举日为截止日期，出生日期以居民身份证为准，无居民身份证的以户口簿为准。
年满周岁 · 「年满十八周岁」
-/
def check_844369fb9bf6_15 := floorMet 18
theorem rule_844369fb9bf6_15 (actual : Nat) : check_844369fb9bf6_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_844369fb9bf6_15 17, check_844369fb9bf6_15 18, check_844369fb9bf6_15 19) = (false, true, true) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第二十六条　选举期间外出的选民，可以书面委托本社区其他选民代为投票。每一选民接受的委托不得超过三人。候选人不得接受委托投票。代为投票不得违背委托人的意愿。
委托人或者受托人应当在选举日的三日前到居民选举委员会办理委托登记，居民选举委员会审核后发放委托投票证，并在选举日的二日前公布委托人和受托人名单。持委托投票证的选民应当在选举日当天参加选举大会，领取选票并写票和投票。
采取居民代表选举方式的，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_844369fb9bf6_26 := ceilingMet 3
theorem rule_844369fb9bf6_26 (actual : Nat) : check_844369fb9bf6_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_844369fb9bf6_26 2, check_844369fb9bf6_26 3, check_844369fb9bf6_26 4) = (true, true, false) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文
第三十七条　违反本条例第八条、第九条规定的，由市场监督管理部门给予警告，责令停止发布广告，可以并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_78669e779933_37 := ceilingMet 3000000
theorem rule_78669e779933_37 (actual : Nat) : check_78669e779933_37 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_78669e779933_37 2999999, check_78669e779933_37 3000000, check_78669e779933_37 3000001) = (true, true, false) := by decide

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文
第十八条　违反本条例规定，生产、销售厚度小于0.01毫米或者其他指标不符合强制性国家标准农用地面覆盖薄膜的，由县级以上人民政府市场监管部门责令改正，没收违法所得，并处货值金额一倍以上五倍以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_ca489e241d4b_18 := scaledBand 1 5
theorem rule_ca489e241d4b_18 (base paid : Nat) :
    check_ca489e241d4b_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ca489e241d4b_18 101 100, check_ca489e241d4b_18 101 101, check_ca489e241d4b_18 101 505, check_ca489e241d4b_18 101 506, check_ca489e241d4b_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第四十条　未取得施工许可证、为规避办理施工许可证将工程项目分解或者开工报告未经批准擅自施工的，责令改正，对不符合开工条件的责令停止施工，对建设单位处工程合同价款百分之一以上百分之二以下罚款；对施工单位处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_29f5b95a65f5_40 := ceilingMet 3000000
theorem rule_29f5b95a65f5_40 (actual : Nat) : check_29f5b95a65f5_40 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_29f5b95a65f5_40 2999999, check_29f5b95a65f5_40 3000000, check_29f5b95a65f5_40 3000001) = (true, true, false) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第二十四条　施工单位应当建立健全企业内部教育培训考核制度，未经教育培训或者考核不合格的人员不得上岗作业。
施工单位主要负责人、项目负责人、专职安全生产管理人员应当经省住房和城乡建设或者其他有关主管部门考核合格，取得安全生产考核合格证书后，方可担任相应职务。
建筑施工特种作业人员应当经住房和城乡建设主管部门考核合格，取得相应工种的建筑施工特种作业人员资格证书方可上岗作业。对于首次上岗的建筑施工特种作业人员，施工单位应当在其正式上岗前安排不少于三个月的实习操作。
数量下限 · 「不少于三个月」
-/
def check_40eb5e28222a_24 := floorMet 3
theorem rule_40eb5e28222a_24 (actual : Nat) : check_40eb5e28222a_24 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_40eb5e28222a_24 2, check_40eb5e28222a_24 3, check_40eb5e28222a_24 4) = (false, true, true) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第十一条　执法人员进行执法活动时，应当持证上岗，主动出示执法证件，并不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_92de523f6f46_11 := floorMet 2
theorem rule_92de523f6f46_11 (actual : Nat) : check_92de523f6f46_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_92de523f6f46_11 1, check_92de523f6f46_11 2, check_92de523f6f46_11 3) = (false, true, true) := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第二十条　县级人民政府征兵办公室应当按照有关规定，组织召开会议集体审定新兵，确定拟批准服现役的应征公民、入伍去向等事项。
审定新兵会议结束当日，向社会公示拟批准服现役的应征公民名单，公示期不少于五个工作日。在公示期内，对被举报和反映存在不符合服现役条件或者违反廉洁征兵工作规定的应征公民，经核查确认属实的，取消其入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍批准书，发放入伍通知书，通知其户籍所在地的户口登记机关和征集地退役军人事务部门；征集地和户籍所在地不一致的，应当将有关信息同时提供给户籍所在地的退役军人事务部门。
数量下限 · 「不少于五个工作日」
-/
def check_f9888a05829f_20 := floorMet 5
theorem rule_f9888a05829f_20 (actual : Nat) : check_f9888a05829f_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f9888a05829f_20 4, check_f9888a05829f_20 5, check_f9888a05829f_20 6) = (false, true, true) := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第二十七条　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队的，按照中央军事委员会的规定给予处分。
有前款行为被军队除名或者被追究刑事责任的，依照本条例第二十六条第二款的规定处罚；其中，被军队除名的，由原征集地县级人民政府并处当年义务兵家庭优待金二倍以上四倍以下罚款。
倍数罚款 · 「二倍以上四倍以下罚款」
-/
def check_f9888a05829f_27 := scaledBand 2 4
theorem rule_f9888a05829f_27 (base paid : Nat) :
    check_f9888a05829f_27 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_f9888a05829f_27 101 201, check_f9888a05829f_27 101 202, check_f9888a05829f_27 101 404, check_f9888a05829f_27 101 405, check_f9888a05829f_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第十四条　招标人或者招标代理机构应当按照资格预审公告、招标公告或者投标邀请书规定的时间、地点发布资格预审文件或者招标文件。资格预审文件或者招标文件的发布期或者下载期均不得少于5日。
招标人或者其委托的招标代理机构应当及时将数据电文形式的资格预审文件、招标文件加载至公共资源交易电子服务系统，供潜在投标人免费下载或者查阅。
数量下限 · 「不得少于5日」
-/
def check_bbe0c75b8c95_14 := floorMet 5
theorem rule_bbe0c75b8c95_14 (actual : Nat) : check_bbe0c75b8c95_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_bbe0c75b8c95_14 4, check_bbe0c75b8c95_14 5, check_bbe0c75b8c95_14 6) = (false, true, true) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第三十七条　违反本条例规定，招标人超过本条例规定的比例收取投标保证金或者不按照规定退还投标保证金及银行同期存款利息的，由有关行政部门责令改正，可以处五万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_bbe0c75b8c95_37 := ceilingMet 5000000
theorem rule_bbe0c75b8c95_37 (actual : Nat) : check_bbe0c75b8c95_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_bbe0c75b8c95_37 4999999, check_bbe0c75b8c95_37 5000000, check_bbe0c75b8c95_37 5000001) = (true, true, false) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第六十三条　发展和改革部门在制定或者调整旅游景区（点）门票价格时，应当充分听取社会各方面的意见，征求旅游主管部门的意见，进行价格听证，景区（点）提高门票价格应当提前六个月公布。
提前量 · 「提前六个月」
-/
def check_00a1e21648f1_63 := leadDifference 6
theorem rule_00a1e21648f1_63 (actual : Nat) : check_00a1e21648f1_63 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_00a1e21648f1_63 5, check_00a1e21648f1_63 6, check_00a1e21648f1_63 7) = (-1, 0, 1) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第七条　村民委员会每届任期五年，届满应当及时举行换届选举。村民委员会成员可以连选连任。
因特殊原因需要提前或者延期换届选举的，由村民委员会提出申请，经村民会议或者村民代表会议讨论通过后，由管辖村的乡镇人民政府报县（市、区）基层群众自治指导监督部门备案。
提前或者延期换届选举的时间一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_6171613955d9_7 := ceilingMet 1
theorem rule_6171613955d9_7 (actual : Nat) : check_6171613955d9_7 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_6171613955d9_7 0, check_6171613955d9_7 1, check_6171613955d9_7 2) = (true, true, false) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十四条　召开村民选举委员会会议，应当有过半数成员参加。村民选举委员会议事实行少数服从多数的原则。
过半数 · 「过半数」
-/
def check_6171613955d9_14 := moreThanHalf
theorem rule_6171613955d9_14 (total yes : Nat) :
    check_6171613955d9_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6171613955d9_14 6 3, check_6171613955d9_14 6 4, check_6171613955d9_14 5 3, check_6171613955d9_14 5 6, check_6171613955d9_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十五条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
村民的年龄计算以选举日为截止日期，出生日期以居民身份证为准，无居民身份证的以户口簿为准，其他情况由村民选举委员会决定。
年满周岁 · 「年满十八周岁」
-/
def check_6171613955d9_15 := floorMet 18
theorem rule_6171613955d9_15 (actual : Nat) : check_6171613955d9_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_6171613955d9_15 17, check_6171613955d9_15 18, check_6171613955d9_15 19) = (false, true, true) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第二十条　村民委员会成员实行差额选举，主任、副主任候选人名额应当比应选名额多一人，委员候选人名额应当比应选名额多一至三人。
村民委员会成员候选人由村党组织或者登记参加选举的村民提名推荐。对村民提名推荐的，由村民选举委员会主持召开村民会议或者各村民小组会议，由过半数登记参加选举的村民直接提名。直接提名的候选人中，应当有适当数量的妇女候选人。每位村民提出的候选人人数不得超过应选名额。
候选人按照提名得票多少从高到低依次确定，其中至少有一名妇女候选人。
同一选民同时被提名为两项以上职务候选人的，本人应当以书面形式确认作为其中一项职务的候选人。
村民委员会成员候选人应当具备《中华人民共和国村民委员会组织法》等法律、法规规定的条件。
过半数 · 「过半数」
-/
def check_6171613955d9_20 := moreThanHalf
theorem rule_6171613955d9_20 (total yes : Nat) :
    check_6171613955d9_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6171613955d9_20 6 3, check_6171613955d9_20 6 4, check_6171613955d9_20 5 3, check_6171613955d9_20 5 6, check_6171613955d9_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第二十六条　登记参加选举的村民，选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。每一村民接受委托不得超过三人。候选人不得接受委托投票。代为投票不得违背委托人的意愿。
委托人或者受托人应当在选举日的三日前到村民选举委员会办理委托登记，村民选举委员会审核后发放委托投票证，并在选举日的二日前公布委托人和受托人名单。持委托投票证的选民应当在选举日当天参加选举大会，领取选票并写票和投票。
数量上限 · 「不得超过三人」
-/
def check_6171613955d9_26 := ceilingMet 3
theorem rule_6171613955d9_26 (actual : Nat) : check_6171613955d9_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6171613955d9_26 2, check_6171613955d9_26 3, check_6171613955d9_26 4) = (true, true, false) := by decide

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文
第三十五条　各级人民政府设置的适合残疾人就业的公益性岗位，按照不低于百分之三十的比例安排残疾人就业。
比例下限 · 「不低于百分之三十」
-/
def check_f9605f80d088_35 := fractionMin 30 100
theorem rule_f9605f80d088_35 (total part : Nat) :
    check_f9605f80d088_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_f9605f80d088_35 100 29, check_f9605f80d088_35 100 30, check_f9605f80d088_35 100 31, check_f9605f80d088_35 0 0, check_f9605f80d088_35 100 101) =
    (false, true, true, false, false) := by decide

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文
第三十九条　违反本条例规定，项目建设单位应当依法进行气候可行性论证而未论证的，由县级以上气象主管机构按照权限责令改正，给予警告，可以处三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_b51748c5ba90_39 := ceilingMet 3000000
theorem rule_b51748c5ba90_39 (actual : Nat) : check_b51748c5ba90_39 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b51748c5ba90_39 2999999, check_b51748c5ba90_39 3000000, check_b51748c5ba90_39 3000001) = (true, true, false) := by decide

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文
第四十条　违反本条例规定，在气候可行性论证活动中有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以处三万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）使用不符合国家气象技术标准的气象资料进行气候可行性论证的；
（二）伪造气象资料或者其他原始资料的；
（三）出具虚假论证报告的；
（四）涂改、伪造气候可行性论证报告书面评审意见的。
罚款上限 · 「三万元以下罚款」
-/
def check_b51748c5ba90_40 := ceilingMet 3000000
theorem rule_b51748c5ba90_40 (actual : Nat) : check_b51748c5ba90_40 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b51748c5ba90_40 2999999, check_b51748c5ba90_40 3000000, check_b51748c5ba90_40 3000001) = (true, true, false) := by decide

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文
第三十五条　违反本条例规定，侵占、损毁或者未经批准擅自移动气象设施的，由有关气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下罚款」
-/
def check_5b1655f14cd9_35 := ceilingMet 5000000
theorem rule_5b1655f14cd9_35 (actual : Nat) : check_5b1655f14cd9_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5b1655f14cd9_35 4999999, check_5b1655f14cd9_35 5000000, check_5b1655f14cd9_35 5000001) = (true, true, false) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文
第四十二条　违反本条例第十三条规定的行为，由县级以上人民政府自然资源主管部门予以警告，责令改正，可以并处二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二十万元以下的罚款」
-/
def check_7426b1d4b6c0_42 := ceilingMet 20000000
theorem rule_7426b1d4b6c0_42 (actual : Nat) : check_7426b1d4b6c0_42 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_7426b1d4b6c0_42 19999999, check_7426b1d4b6c0_42 20000000, check_7426b1d4b6c0_42 20000001) = (true, true, false) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第四十一条　从事住宅装饰装修的经营者，应当与消费者以书面形式约定装饰装修的项目、数量、标准、价格、材料、施工时限等内容，并按照约定的内容，保证建筑装饰装修的工程质量和环保要求，按时完工，不得偷工减料，价外加价。装饰装修工程的质保期限自装饰装修工程竣工验收合格之日起不低于两年，保修期限内因维修产生的费用由经营者承担。
违反约定条件，必须返工或者更换材料的，应当按照与消费者重新约定的时限完成返工或者更换材料，其费用由经营者承担。双方另有约定的，按照约定执行。
数量下限 · 「不低于两年」
-/
def check_f0d85173c229_41 := floorMet 2
theorem rule_f0d85173c229_41 (actual : Nat) : check_f0d85173c229_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f0d85173c229_41 1, check_f0d85173c229_41 2, check_f0d85173c229_41 3) = (false, true, true) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第四十八条　设置自动消防设施的建筑和易燃易爆场所，其管理单位应当利用远程监控等现代信息化技术、设备，建立科学的火灾预警机制，提高预防、抗御火灾和灭火救援快速反应能力。
消防控制室应当建立二十四小时值班制度，每班不得少于二人，确保及时发现并准确处置火灾和故障报警。
数量下限 · 「不得少于二人」
-/
def check_94c68ecf1065_48 := floorMet 2
theorem rule_94c68ecf1065_48 (actual : Nat) : check_94c68ecf1065_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_94c68ecf1065_48 1, check_94c68ecf1065_48 2, check_94c68ecf1065_48 3) = (false, true, true) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第五十条　消防救援机构在消防监督检查中发现下列火灾隐患，应当通知有关单位或者个人立即采取措施消除隐患，不及时消除可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施：
(一)疏散通道、安全出口数量不足或者严重堵塞，不具备安全疏散条件的；
(二)建筑消防设施严重损坏，不具备防火、灭火功能的；
(三)人员密集场所违反消防安全规定，使用、储存易燃易爆危险品的；
(四)公众聚集场所违反消防技术标准，采用易燃、可燃材料装修，可能导致重大人员伤亡的；
(五)其他可能严重威胁公共安全的火灾隐患。
临时查封期限不得超过三十日。临时查封期限届满后，当事人仍未消除火灾隐患的，消防救援机构可以再次依法予以临时查封。
数量上限 · 「不得超过三十日」
-/
def check_94c68ecf1065_50 := ceilingMet 30
theorem rule_94c68ecf1065_50 (actual : Nat) : check_94c68ecf1065_50 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_94c68ecf1065_50 29, check_94c68ecf1065_50 30, check_94c68ecf1065_50 31) = (true, true, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十四条　管道燃气应当按照国家有关规定实行特许经营制度。
特许经营的实施方案由市（州）、县（市、区）人民政府燃气主管部门组织制定，并报本级人民政府批准。市（州）、县（市、区）人民政府应当通过招标投标、竞争性谈判等竞争方式选择管道燃气特许经营者，并依法签订管道燃气特许经营协议。特许经营期限最长不超过三十年，但是法律、行政法规和国家另有规定的除外。
既有管道燃气，由市（州）、县（市、区）人民政府燃气主管部门会同有关部门根据国家有关规定组织开展特许经营评估，根据评估结果制定相应特许经营实施方案，并按照前款规定取得特许经营权。
数量上限 · 「不超过三十年」
-/
def check_35cd305b4b5f_24 := ceilingMet 30
theorem rule_35cd305b4b5f_24 (actual : Nat) : check_35cd305b4b5f_24 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_35cd305b4b5f_24 29, check_35cd305b4b5f_24 30, check_35cd305b4b5f_24 31) = (true, true, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十五条　管道燃气项目运营中，燃气主管部门应当根据管道燃气特许经营协议，对管道燃气经营者经营情况进行中期评估，评估周期一般不低于两年，特殊情况下可以实施年度评估。
数量下限 · 「不低于两年」
-/
def check_35cd305b4b5f_25 := floorMet 2
theorem rule_35cd305b4b5f_25 (actual : Nat) : check_35cd305b4b5f_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_35cd305b4b5f_25 1, check_35cd305b4b5f_25 2, check_35cd305b4b5f_25 3) = (false, true, true) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十七条　管道燃气经营者因燃气建设工程施工、设施设备检修等原因，确需降压、调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户。因突发事件影响正常供气的，应当采取紧急措施并及时告知燃气用户，同时按照规定报告燃气主管部门。影响正常供气的原因消除后，应当及时恢复供气；恢复供气应当采取安全措施，并提前通知燃气用户。
燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并按照规定时限向燃气主管部门报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_35cd305b4b5f_27 := leadDifference 48
theorem rule_35cd305b4b5f_27 (actual : Nat) : check_35cd305b4b5f_27 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_35cd305b4b5f_27 47, check_35cd305b4b5f_27 48, check_35cd305b4b5f_27 49) = (-1, 0, 1) := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第三十五条　县级以上人民政府疾病预防控制部门应当按照下列规定开展生活饮用水卫生监测：
（一）对集中式供水的出厂水水质全分析监测每年不少于二次，对集中式供水的管网末梢水定期进行监测；
（二）对二次供水、管道分质供水、现制现售饮用水按照国家和本省抽检计划要求每年进行监测；
（三）水性传染病流行期、突发生活饮用水污染事故时，应当增加监测频次。
县级以上人民政府疾病预防控制部门可以通过政府购买服务等方式，开展生活饮用水卫生监测。
数量下限 · 「不少于二次」
-/
def check_793aa82f8cb6_35 := floorMet 2
theorem rule_793aa82f8cb6_35 (actual : Nat) : check_793aa82f8cb6_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_793aa82f8cb6_35 1, check_793aa82f8cb6_35 2, check_793aa82f8cb6_35 3) = (false, true, true) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文
第三十条　收购、运输废旧电信设备、器材的单位，应当查验并留存出售单位、交运单位开具的出售、交运证明，并如实登记出售人及出售物品、交运人及交运物品的相关信息。有关证明和登记资料保存期限不得少于两年。
收购、运输废旧电信设备、器材的组织或者个人，发现侵占、盗窃、破坏电信设施的线索，应当依法向公安机关报告。
数量下限 · 「不得少于两年」
-/
def check_2b94c47f8c63_30 := floorMet 2
theorem rule_2b94c47f8c63_30 (actual : Nat) : check_2b94c47f8c63_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2b94c47f8c63_30 1, check_2b94c47f8c63_30 2, check_2b94c47f8c63_30 3) = (false, true, true) := by decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第四十五条　从事废旧电力设施器材、废旧电力金属收购的企业和个体工商户应当按照国家有关规定，向所在地县级人民政府公安机关备案。
废旧电力设施器材、废旧电力金属收购企业和个体工商户应当建立收购台账，如实登记出售人及收购物品的相关信息。发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时，应当及时报告公安机关。收购台账的保存期不得少于二年。
禁止任何单位和个人收购无合法来源证明的电线、电缆、金具、塔材等电力物资和来源不明的铜、铝、铅等有色金属。
数量下限 · 「不得少于二年」
-/
def check_24a561237054_45 := floorMet 2
theorem rule_24a561237054_45 (actual : Nat) : check_24a561237054_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_24a561237054_45 1, check_24a561237054_45 2, check_24a561237054_45 3) = (false, true, true) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文
第十四条　县级以上人民政府对无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人，或者其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的老年人、残疾人以及未满十六周岁的未成年人，给予特困人员供养。
未满周岁 · 「未满十六周岁」
-/
def check_341d47226214_14 := younger 16
theorem rule_341d47226214_14 (actual : Nat) : check_341d47226214_14 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_341d47226214_14 15, check_341d47226214_14 16, check_341d47226214_14 17) = (true, false, false) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文
第七十一条　采取虚报、隐瞒、伪造等手段，骗取社会救助资金、物资或者服务的，由有关部门决定停止社会救助，责令退回非法获取的救助资金、物资，可以处非法获取的救助款额或者物资价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_341d47226214_71 := scaledBand 1 3
theorem rule_341d47226214_71 (base paid : Nat) :
    check_341d47226214_71 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_341d47226214_71 101 100, check_341d47226214_71 101 101, check_341d47226214_71 101 303, check_341d47226214_71 101 304, check_341d47226214_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第二十二条　快递、物流、邮政寄递、仓储等单位应当严格安全查验制度，实行实名登记、收寄验视、过机安检、信息保存；发现托运、寄递疑似毒品或者非法托运、寄递麻醉药品、精神药品、易制毒化学品的，应当停止运输、寄递，并立即报告邮政管理部门和公安机关。
物流提取单据、寄递详情单和相应的电子信息档案等相关信息的保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_1856cfe5cbc9_22 := floorMet 1
theorem rule_1856cfe5cbc9_22 (actual : Nat) : check_1856cfe5cbc9_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1856cfe5cbc9_22 0, check_1856cfe5cbc9_22 1, check_1856cfe5cbc9_22 2) = (false, true, true) := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文
第十六条　红色资源保护传承工作协调机制根据红色资源调查和认定结果，拟订列入本级红色资源名录的建议名单，并组织红色资源保护传承专家委员会对建议名单进行论证、评审。建议名单应当向社会公示，征求公众意见，公示时间不得少于三十日。
红色资源保护传承工作协调机制根据公示结果，提出本级红色资源名录，报同级人民政府公布。
红色资源中涉及的文物、档案、历史建筑、烈士纪念设施和非物质文化遗产已经被确定为国家级和省级的，直接列入省级红色资源名录；被确定为市、县级的，分别直接列入市、县级红色资源名录。
数量下限 · 「不得少于三十日」
-/
def check_746700117999_16 := floorMet 30
theorem rule_746700117999_16 (actual : Nat) : check_746700117999_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_746700117999_16 29, check_746700117999_16 30, check_746700117999_16 31) = (false, true, true) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文
第三十七条　作为统计调查对象的国家机关、企业事业单位或者其他组织迟报统计资料，或者未按照国家有关规定设置原始记录、统计台账的，由县级以上人民政府统计机构责令改正，给予警告。
企业事业单位或者其他组织有前款所列行为之一的，可以并处一万元以下的罚款。
个体工商户迟报统计资料的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一千元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_2072d20e77dd_37 := ceilingMet 1000000
theorem rule_2072d20e77dd_37 (actual : Nat) : check_2072d20e77dd_37 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2072d20e77dd_37 999999, check_2072d20e77dd_37 1000000, check_2072d20e77dd_37 1000001) = (true, true, false) := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文
第五条　县级以上人民政府应当履行下列职责：
（一）将老龄事业纳入国民经济和社会发展规划，制定老龄事业发展规划和年度计划；
（二）将老龄事业经费列入财政预算，并建立与老年人口增长和经济社会发展水平相适应的经费保障机制；
（三）用于社会福利事业的彩票公益金，要将不低于百分之六十的资金用于支持养老服务；
（四）制定养老服务规范和标准，配置辖区养老服务设施，建设养老服务信息网络；
（五）培育和发展养老服务产业；
（六）支持和鼓励社会力量参与老龄事业发展；
（七）法律法规规定的其他职责。
比例下限 · 「不低于百分之六十」
-/
def check_7f384622ee36_5 := fractionMin 60 100
theorem rule_7f384622ee36_5 (total part : Nat) :
    check_7f384622ee36_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_7f384622ee36_5 100 59, check_7f384622ee36_5 100 60, check_7f384622ee36_5 100 61, check_7f384622ee36_5 0 0, check_7f384622ee36_5 100 101) =
    (false, true, true, false, false) := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文
第四十二条　老年人持身份证等有效证件，享受下列交通出行优待：
（一）火车站、汽车站、机场、码头等客运站（点）应当为老年人购票、乘坐公共交通工具提供优先服务，对行动不便的老年人应当给予照顾和帮助；
（二）候车室、候机室、公共汽车、轨道交通等不实行对号入座的公共场所和交通工具应当设置总座（席）位不少于百分之十的"老幼病残孕"座（席）位；
（三）六十周岁以上老年人半价乘坐城市市内公共交通车，逐步实现六十五周岁以上老年人免费乘坐市内公共交通车。
比例下限 · 「不少于百分之十」
-/
def check_7f384622ee36_42 := fractionMin 10 100
theorem rule_7f384622ee36_42 (total part : Nat) :
    check_7f384622ee36_42 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_7f384622ee36_42 100 9, check_7f384622ee36_42 100 10, check_7f384622ee36_42 100 11, check_7f384622ee36_42 0 0, check_7f384622ee36_42 100 101) =
    (false, true, true, false, false) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第十三条　企业、事业单位、社会组织职工代表从职工中以无记名投票方式民主选举产生，其任期与职工代表大会届期相同，可以连选连任。
选举职工代表一般以企业、事业单位、社会组织内部组织结构和职工分布状况确定选举单位。选举应当有选举单位全体职工三分之二以上参加，候选人获得选举单位全体职工半数以上赞成票方可当选。选举结果应当公布。
职工代表大会因特殊情况不能按时换届，职工代表继续履行职责。
比例下限 · 「半数以上」
-/
def check_90463e8bf2b2_13 := fractionMin 1 2
theorem rule_90463e8bf2b2_13 (total part : Nat) :
    check_90463e8bf2b2_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_90463e8bf2b2_13 2 0, check_90463e8bf2b2_13 2 1, check_90463e8bf2b2_13 2 2, check_90463e8bf2b2_13 0 0, check_90463e8bf2b2_13 2 3) =
    (false, true, true, false, false) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第十六条　职工代表大会的职工代表名额，按照下列规定确定：
（一）职工人数在一千人以下的单位，按照职工人数的百分之十至百分之三十确定，但不得少于三十名；
（二）职工人数在一千人至一万人的单位，按照职工人数的百分之三至百分之十五确定，但不得少于一百五十名；
（三）职工人数在一万人以上的单位，按照职工人数的百分之三左右确定，但不得少于三百名。
数量下限 · 「不得少于三十名」
-/
def check_90463e8bf2b2_16 := floorMet 30
theorem rule_90463e8bf2b2_16 (actual : Nat) : check_90463e8bf2b2_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_90463e8bf2b2_16 29, check_90463e8bf2b2_16 30, check_90463e8bf2b2_16 31) = (false, true, true) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第二十七条　职工代表大会应当有全体职工代表三分之二以上出席，方可召开。
职工代表大会审议通过涉及职工切身利益的重大事项，履行民主选举职权时，应当采用无记名投票方式，获得全体职工代表过半数赞成票方可通过；对于程序性的问题，可以采用举手表决或者鼓掌通过等方式。
过半数 · 「过半数」
-/
def check_90463e8bf2b2_27 := moreThanHalf
theorem rule_90463e8bf2b2_27 (total yes : Nat) :
    check_90463e8bf2b2_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90463e8bf2b2_27 6 3, check_90463e8bf2b2_27 6 4, check_90463e8bf2b2_27 5 3, check_90463e8bf2b2_27 5 6, check_90463e8bf2b2_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文
第三十七条　需要临时占用草原的，应当经县级以上人民政府草原行政主管部门审核同意。
临时占用基本草原超过十五公顷的，报省人民政府草原行政主管部门审核同意；五公顷至十五公顷的，报市（州）人民政府草原行政主管部门审核同意；不超过五公顷的或者临时占用非基本草原的，报县（市、区）人民政府草原行政主管部门审核同意。
临时占用草原的期限不得超过二年，并不得在临时占用的草原上修建永久性建筑物、构筑物；占用期满，用地单位必须恢复草原植被并及时退还。
数量上限 · 「不得超过二年」
-/
def check_5b8b8f54d7cc_37 := ceilingMet 2
theorem rule_5b8b8f54d7cc_37 (actual : Nat) : check_5b8b8f54d7cc_37 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_5b8b8f54d7cc_37 1, check_5b8b8f54d7cc_37 2, check_5b8b8f54d7cc_37 3) = (true, true, false) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文
第三十九条　违反本条例规定，在禁牧区、休牧期草原放牧的，由县级以上人民政府草原行政主管部门或者承接草原行政处罚权的乡（镇）人民政府责令改正，可以处以每个羊单位三百元以下的罚款。
罚款上限 · 「三百元以下的罚款」
-/
def check_5b8b8f54d7cc_39 := ceilingMet 30000
theorem rule_5b8b8f54d7cc_39 (actual : Nat) : check_5b8b8f54d7cc_39 actual = true ↔ actual - 30000 = 0 :=
  ceiling_excess 30000 actual
example : (check_5b8b8f54d7cc_39 29999, check_5b8b8f54d7cc_39 30000, check_5b8b8f54d7cc_39 30001) = (true, true, false) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第七十三条　机动车行驶时，驾驶人、乘坐人员应当按规定使用安全带，摩托车驾驶人及乘坐人员应当按规定戴安全头盔。摩托车后座不得乘坐未满十二周岁的未成年人，轻便摩托车不得载人。
未满周岁 · 「未满十二周岁」
-/
def check_00d78b626194_73 := younger 12
theorem rule_00d78b626194_73 (actual : Nat) : check_00d78b626194_73 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_00d78b626194_73 11, check_00d78b626194_73 12, check_00d78b626194_73 13) = (true, false, false) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第八十九条　机动车与非机动车、行人发生交通事故造成人身伤亡、财产损失，超过机动车交通事故责任强制保险责任限额的部分，非机动车、行人没有过错的，由机动车一方承担赔偿责任；有证据证明非机动车驾驶人、行人有过错的，机动车一方按照以下规定承担赔偿责任：
（一）在禁止非机动车、行人通行的道路上发生交通事故，机动车一方无过错的，承担不超过百分之五的赔偿责任；
（二）在本条第一项规定以外的道路上发生交通事故，机动车一方无过错的，承担不超过百分之十的赔偿责任；
（三）机动车一方负次要责任的，承担百分之四十至百分之五十的赔偿责任；
（四）机动车一方负同等责任的，承担百分之五十至百分之七十的赔偿责任；
（五）机动车一方负主要责任的，承担百分之七十至百分之九十的赔偿责任。
交通事故由非机动车驾驶人、行人故意碰撞机动车造成的，机动车一方不承担赔偿责任。
比例上限 · 「不超过百分之五」
-/
def check_00d78b626194_89 := fractionMax 5 100
theorem rule_00d78b626194_89 (total part : Nat) :
    check_00d78b626194_89 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_00d78b626194_89 100 4, check_00d78b626194_89 100 5, check_00d78b626194_89 100 6, check_00d78b626194_89 0 0, check_00d78b626194_89 100 101) =
    (true, true, false, false, false) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第十七条　网络预约出租汽车经营者、网络平台货运经营者应当采取技术措施和其它必要措施保证其网络安全、稳定运行，保护乘客或者托运人、驾驶人员等信息安全，不得窃取、泄露、出售或者非法向他人提供。
网络预约出租汽车经营者、网络平台货运经营者应当记录、保存平台上发布的服务信息、交易信息，并确保信息的完整性、保密性、可用性。信息保存时间自交易完成之日起不少于三年，法律法规另有规定的，依照其规定执行。
数量下限 · 「不少于三年」
-/
def check_1e792596ecdc_17 := floorMet 3
theorem rule_1e792596ecdc_17 (actual : Nat) : check_1e792596ecdc_17 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_1e792596ecdc_17 2, check_1e792596ecdc_17 3, check_1e792596ecdc_17 4) = (false, true, true) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第四十三条　危险货物承运人应当制作危险货物运单，并交由驾驶人随车携带。危险货物运单应当妥善保存，保存期限不得少于十二个月。运输危险废物的企业还应当填写并随车携带电子或者纸质形式的危险废物转移联单。
数量下限 · 「不得少于十二个月」
-/
def check_1e792596ecdc_43 := floorMet 12
theorem rule_1e792596ecdc_43 (actual : Nat) : check_1e792596ecdc_43 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_1e792596ecdc_43 11, check_1e792596ecdc_43 12, check_1e792596ecdc_43 13) = (false, true, true) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第五十三条　道路运输从业人员应当遵守国家相关法规和道路运输安全操作规程，不得违章作业。客运、货运驾驶人员驾驶时间应当符合国家有关规定，客运、货运驾驶员连续驾驶四小时的，应当停车休息，休息时间不得少于二十分钟；班车客运、包车客运和旅游客运驾驶员二十四小时内累计驾驶时间不得超过八小时。
数量上限 · 「不得超过八小时」
-/
def check_1e792596ecdc_53 := ceilingMet 8
theorem rule_1e792596ecdc_53 (actual : Nat) : check_1e792596ecdc_53 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_1e792596ecdc_53 7, check_1e792596ecdc_53 8, check_1e792596ecdc_53 9) = (true, true, false) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第二十八条　邮政企业在城市每周的营业时间应当不少于六天，投递邮件每天至少一次；在乡、镇人民政府所在地每周的营业时间应当不少于五天，投递邮件每周至少五次。
邮政营业网点调整营业时间时，应当提前五个工作日发布公告。
数量下限 · 「不少于六天」
-/
def check_8bdce6e75612_28 := floorMet 6
theorem rule_8bdce6e75612_28 (actual : Nat) : check_8bdce6e75612_28 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_8bdce6e75612_28 5, check_8bdce6e75612_28 6, check_8bdce6e75612_28 7) = (false, true, true) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第三十七条　快递企业组织投递应当不超出向用户承诺的服务时限，同城快件超过承诺时限三日，省内异地和省际快件超过承诺时限七日视为彻底延误，快递企业应当根据有关规定予以赔偿。
快递企业对快件提供至少两次免费投递。因收件人的原因投递两次未能投交的快件，收件人仍需要快递企业投递的，快递企业可以加收费用，并应当事先告知收件人收费标准。
数量下限 · 「至少两次」
-/
def check_8bdce6e75612_37 := floorMet 2
theorem rule_8bdce6e75612_37 (actual : Nat) : check_8bdce6e75612_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8bdce6e75612_37 1, check_8bdce6e75612_37 2, check_8bdce6e75612_37 3) = (false, true, true) := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第二十条　长城所在地县（市、区）和嘉峪关市人民政府文物主管部门、执法机构应当加强长城执法巡查工作，每年制定本行政区域内的长城执法巡查方案并负责实施，每季度的执法巡查不少于一次，每年对本行政区域内的全部长城段落至少巡查一次。
前款所称执法机构，是指依法被授权或者受委托承担文物行政执法职能的机构。
省、市（州）人民政府文物主管部门应当做好长城执法巡查工作的监督、检查和指导。
数量下限 · 「不少于一次」
-/
def check_3652e865cf0c_20 := floorMet 1
theorem rule_3652e865cf0c_20 (actual : Nat) : check_3652e865cf0c_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3652e865cf0c_20 0, check_3652e865cf0c_20 1, check_3652e865cf0c_20 2) = (false, true, true) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第八条　集体协商代表（以下称协商代表），是指按照法定程序产生，代表本方利益进行集体协商的人员。
双方协商代表的人数应当对等，每方不少于三人。
数量下限 · 「不少于三人」
-/
def check_b260650b176f_8 := floorMet 3
theorem rule_b260650b176f_8 (actual : Nat) : check_b260650b176f_8 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b260650b176f_8 2, check_b260650b176f_8 3, check_b260650b176f_8 4) = (false, true, true) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第九条　职工一方的协商代表，由本单位工会选派产生；未建立工会组织的，由上级工会指导职工民主推举并经半数以上职工同意。
用人单位的协商代表，由法定代表人确定。
协商双方可以委托本单位以外的专业人员担任本方协商代表,但委托人数不得超过本方协商代表人数的三分之一。
双方协商代表不得相互兼任。专职或者兼职工会工作人员不得担任用人单位的协商代表。
比例下限 · 「半数以上」
-/
def check_b260650b176f_9 := fractionMin 1 2
theorem rule_b260650b176f_9 (total part : Nat) :
    check_b260650b176f_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_b260650b176f_9 2 0, check_b260650b176f_9 2 1, check_b260650b176f_9 2 2, check_b260650b176f_9 0 0, check_b260650b176f_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第二十四条　集体合同草案应当自双方首席协商代表签字后十日内提交职工代表大会或者职工大会讨论和表决。
职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上代表或者职工出席，经应到会议代表或者职工的半数以上同意方可通过，并由双方首席协商代表签字确认。
集体合同草案未获通过的，双方应当提出修改方案重新协商。重新协商达成一致的，应当在十日内再次提交职工代表大会或者职工大会讨论和表决。
比例下限 · 「半数以上」
-/
def check_b260650b176f_24 := fractionMin 1 2
theorem rule_b260650b176f_24 (total part : Nat) :
    check_b260650b176f_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_b260650b176f_24 2 0, check_b260650b176f_24 2 1, check_b260650b176f_24 2 2, check_b260650b176f_24 0 0, check_b260650b176f_24 2 3) =
    (false, true, true, false, false) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第三十七条　区域性、行业性集体合同草案应当提交区域、行业职工代表大会审议通过;尚未建立区域、行业职工代表大会的，应当向区域、行业内职工公示，并经半数以上职工同意。
区域性、行业性集体合同草案应当经区域、行业内三分之二以上的用人单位认可。
区域性、行业性集体合同草案经职工一方通过和用人单位认可后，由双方首席协商代表签字，并依照本条例的规定报送有管辖权的县级以上人民政府人力资源和社会保障行政主管部门审查、备案。
比例下限 · 「半数以上」
-/
def check_b260650b176f_37 := fractionMin 1 2
theorem rule_b260650b176f_37 (total part : Nat) :
    check_b260650b176f_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_b260650b176f_37 2 0, check_b260650b176f_37 2 1, check_b260650b176f_37 2 2, check_b260650b176f_37 0 0, check_b260650b176f_37 2 3) =
    (false, true, true, false, false) := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文
第十八条　县级以上人民政府文化和旅游主管部门应当将专家评审后拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见，公示时间不得少于二十日。
公示期间，公民、法人和其他组织提出异议的，县级以上人民政府文化和旅游主管部门应当进行核查。经核查，认为异议不成立的，在二十日内书面告知异议人并说明理由；认为异议成立的，重新组织专家进行复审。
数量下限 · 「不得少于二十日」
-/
def check_3ff8b573fae6_18 := floorMet 20
theorem rule_3ff8b573fae6_18 (actual : Nat) : check_3ff8b573fae6_18 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_3ff8b573fae6_18 19, check_3ff8b573fae6_18 20, check_3ff8b573fae6_18 21) = (false, true, true) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第十二条　食品小作坊、小经营店和小摊点采购食品原料、辅料、食品添加剂以及食品相关产品，应当查验供货者的许可证和产品合格证明;对无法提供合格证明的食品原料，应当按照食品安全标准进行检验;不得采购或者使用不符合食品安全标准的食品原料、辅料、食品添加剂、食品相关产品。
食品小作坊、小经营店和小摊点应当建立进货查验记录制度，如实记录食品原料、辅料、食品添加剂和食品相关产品的名称、规格、数量、生产日期或者生产批号、保质期、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。
记录和凭证保存期限不少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于两年。
鼓励食品小作坊、小经营店加入食品安全信息追溯平台。
数量下限 · 「不得少于两年」
-/
def check_7331dedaea1a_12 := floorMet 2
theorem rule_7331dedaea1a_12 (actual : Nat) : check_7331dedaea1a_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7331dedaea1a_12 1, check_7331dedaea1a_12 2, check_7331dedaea1a_12 3) = (false, true, true) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第二十条　食品小作坊应当建立生产、销售台账，如实记录生产食品的名称、规格、数量、食品添加剂的使用情况、生产日期、销售去向等内容。
生产销售台账保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_7331dedaea1a_20 := floorMet 2
theorem rule_7331dedaea1a_20 (actual : Nat) : check_7331dedaea1a_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7331dedaea1a_20 1, check_7331dedaea1a_20 2, check_7331dedaea1a_20 3) = (false, true, true) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十六条　食品小作坊、小经营店和小摊点违反本条例第十条第七、九项和第十三条规定的，由县级人民政府市场监督管理部门对个人处以五十元以下、对单位处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7331dedaea1a_46 := ceilingMet 100000
theorem rule_7331dedaea1a_46 (actual : Nat) : check_7331dedaea1a_46 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7331dedaea1a_46 99999, check_7331dedaea1a_46 100000, check_7331dedaea1a_46 100001) = (true, true, false) := by decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文
第三十九条　违反本条例规定，非法占用高标准农田发展林果业或者挖塘养鱼等的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，按占用面积处耕地开垦费二倍以上五倍以下的罚款；破坏种植条件的，依照《中华人民共和国土地管理法》的规定处罚。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_49d6357abb60_39 := scaledBand 2 5
theorem rule_49d6357abb60_39 (base paid : Nat) :
    check_49d6357abb60_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_49d6357abb60_39 101 201, check_49d6357abb60_39 101 202, check_49d6357abb60_39 101 505, check_49d6357abb60_39 101 506, check_49d6357abb60_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第十八条　风景名胜区内确需建设临时建筑物、构筑物的，应当经管委会审核，按照有关法律、法规规定办理批准手续后，方可开工建设。
临时建筑物、构筑物使用期限不得超过二年。
临时建筑物、构筑物在批准的使用期限届满前，建设单位应当自行拆除，并及时清理场地，恢复生态原状。
数量上限 · 「不得超过二年」
-/
def check_d24f97614274_18 := ceilingMet 2
theorem rule_d24f97614274_18 (actual : Nat) : check_d24f97614274_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d24f97614274_18 1, check_d24f97614274_18 2, check_d24f97614274_18 3) = (true, true, false) := by decide

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文
第九十二条　违反本条例规定，乱砍滥伐林木的，由黄河流域县级以上人民政府林业和草原主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_480693c61ae8_92 := scaledBand 3 5
theorem rule_480693c61ae8_92 (base paid : Nat) :
    check_480693c61ae8_92 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_480693c61ae8_92 101 302, check_480693c61ae8_92 101 303, check_480693c61ae8_92 101 505, check_480693c61ae8_92 101 506, check_480693c61ae8_92 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
