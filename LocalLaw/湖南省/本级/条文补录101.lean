import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文
第七条　乡镇人民代表大会会议每年一般举行两次。经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
主席团应当在举行乡镇人民代表大会会议三日前，将会议举行时间和会议事项通知代表。临时举行的会议，不受上述规定限制。
乡镇人民代表大会会议会期不少于一天，有选举事项时可适当延长。临时举行的乡镇人民代表大会会议会期，不受上述时间限制。
乡镇人民代表大会会议应当有全体代表三分之二以上出席，始得举行。
数量下限 · 「不少于一天」
-/
def check_42ec4a660a56_7 := floorMet 1
theorem rule_42ec4a660a56_7 (actual : Nat) : check_42ec4a660a56_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_42ec4a660a56_7 0, check_42ec4a660a56_7 1, check_42ec4a660a56_7 2) = (false, true, true) := by decide

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文
第二十五条　乡镇人民代表大会举行会议时，主席团或者五分之一以上的代表联名，可以提出对乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。
罢免案应当写明罢免理由。
被提出罢免人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发大会全体会议。
罢免案由主席团审议后，提请大会全体会议表决，经全体代表的过半数通过，由主席团予以公告。
过半数 · 「过半数」
-/
def check_42ec4a660a56_25 := moreThanHalf
theorem rule_42ec4a660a56_25 (total yes : Nat) :
    check_42ec4a660a56_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_42ec4a660a56_25 6 3, check_42ec4a660a56_25 6 4, check_42ec4a660a56_25 5 3, check_42ec4a660a56_25 5 6, check_42ec4a660a56_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文
第二十七条　乡镇人民代表大会进行选举和表决，以全体代表的过半数通过。
乡镇人民代表大会会议的选举采取无记名投票方式。
通过决议、决定，按照大会议事规则规定的方式进行表决。
过半数 · 「过半数」
-/
def check_42ec4a660a56_27 := moreThanHalf
theorem rule_42ec4a660a56_27 (total yes : Nat) :
    check_42ec4a660a56_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_42ec4a660a56_27 6 3, check_42ec4a660a56_27 6 4, check_42ec4a660a56_27 5 3, check_42ec4a660a56_27 5 6, check_42ec4a660a56_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文
第十九条　补贴乡镇居民的财政资金，除国家另有规定外，应当通过财政补贴信息管理系统发放。
补贴乡镇居民的财政资金，乡镇人民政府应当公开补助政策；乡镇相关业务机构应当采集、核实补贴信息，并将补贴种类、标准、金额、对象、依据等信息进行公示，公示期不少于七个工作日。
县（市、区）人民政府有关部门和乡镇财政机构应当核查补贴信息。
数量下限 · 「不少于七个工作日」
-/
def check_a3165bd450e6_19 := floorMet 7
theorem rule_a3165bd450e6_19 (actual : Nat) : check_a3165bd450e6_19 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a3165bd450e6_19 6, check_a3165bd450e6_19 7, check_a3165bd450e6_19 8) = (false, true, true) := by decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文
第四条　代表可以通过代表建议、批评和意见网络平台或者使用统一印制的代表建议、批评和意见专用纸，提交建议、批评和意见。
代表可以一人提出建议、批评和意见，也可以联名提出。代表联名提出建议、批评和意见的，领衔代表应当向参加联名的代表介绍建议、批评和意见的内容，参加联名的代表应当确认建议、批评和意见内容符合其真实意愿。
代表团提出建议、批评和意见的，应当经代表团全体代表过半数同意通过，并由代表团负责人签署。
过半数 · 「过半数」
-/
def check_78973d791531_4 := moreThanHalf
theorem rule_78973d791531_4 (total yes : Nat) :
    check_78973d791531_4 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_78973d791531_4 6 3, check_78973d791531_4 6 4, check_78973d791531_4 5 3, check_78973d791531_4 5 6, check_78973d791531_4 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文
第十四条　办理代表建议、批评和意见，应当自交办之日起三个月内答复代表；涉及面广、办理难度大的代表建议、批评和意见的办理和答复期限不超过六个月。
代表建议、批评和意见由两个或者两个以上单位共同办理的，主办单位负责答复代表。主办单位答复代表时，应当综合会办单位意见，并明确注明会办单位。会办单位应当自交办之日起两个月内，向主办单位提供书面意见。
数量上限 · 「不超过六个月」
-/
def check_78973d791531_14 := ceilingMet 6
theorem rule_78973d791531_14 (actual : Nat) : check_78973d791531_14 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_78973d791531_14 5, check_78973d791531_14 6, check_78973d791531_14 7) = (true, true, false) := by decide

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文
第二十四条　省人民代表大会常务委员会决定任免、任免、批准任免、撤职、撤换、通过人选、推选和决定代理人选、接受辞职，采取无记名表决方式，均以常务委员会全体组成人员过半数通过。
常务委员会在表决人事任免案时，一般采取逐人表决的方式；省高级人民法院院长提请任免长沙、衡阳、怀化铁路运输法院审判委员会委员、庭长、副庭长、审判员，省人民检察院检察长提请任免长沙、衡阳、怀化铁路运输检察院检察委员会委员、检察员，人数较多时，在征得常务委员会组成人员同意后，可以采取合并表决的方式。
对提请省人民代表大会常务委员会会议任命而未获得通过的人选，提请人如果认为必要，可以在省人民代表大会常务委员会会议再次提请任命。在同一届人民代表大会常务委员会任期内，经两次提请任命未获得通过的人选，不得再提请任命其担任同一职务。
常务委员会会议审议人事任免案，在交付表决前，提请人要求撤回的，对该任免案的审议即行终止。常务委员会组成人员对拟任免人选意见不一致时，经主任会议讨论，可以提请常务委员会会议表决，也可以暂不提请表决。
过半数 · 「过半数」
-/
def check_6b30b4b9e108_24 := moreThanHalf
theorem rule_6b30b4b9e108_24 (total yes : Nat) :
    check_6b30b4b9e108_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6b30b4b9e108_24 6 3, check_6b30b4b9e108_24 6 4, check_6b30b4b9e108_24 5 3, check_6b30b4b9e108_24 5 6, check_6b30b4b9e108_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文
第六条　常务委员会会议每两个月至少举行一次，必要时可以加开会议。特殊情况，可以临时召集会议。常务委员会会议必须有常务委员会全体组成人员的过半数出席，才能举行。
常务委员会会议一般在每个单月的下旬召开。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。
常务委员会会议由主任召集并主持。主任可以委托副主任主持会议。主任出缺时，由副主任主持会议。
过半数 · 「过半数」
-/
def check_6c4c3da238b9_6 := moreThanHalf
theorem rule_6c4c3da238b9_6 (total yes : Nat) :
    check_6c4c3da238b9_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c4c3da238b9_6 6 3, check_6c4c3da238b9_6 6 4, check_6c4c3da238b9_6 5 3, check_6c4c3da238b9_6 5 6, check_6c4c3da238b9_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文
第二十八条　表决事项由常务委员会以全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
常务委员会会议表决除法律规定采用投票方式的外，采用按电子表决器方式或者其他方式。
过半数 · 「过半数」
-/
def check_6c4c3da238b9_28 := moreThanHalf
theorem rule_6c4c3da238b9_28 (total yes : Nat) :
    check_6c4c3da238b9_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c4c3da238b9_28 6 3, check_6c4c3da238b9_28 6 4, check_6c4c3da238b9_28 5 3, check_6c4c3da238b9_28 5 6, check_6c4c3da238b9_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第六条　代表因特殊原因不能出席省人民代表大会会议，应当在会议召开的五日前由选举单位通过省人民代表大会常务委员会办事机构办理请假手续；会议期间请假的，应当通过大会秘书处办理请假手续；会议期间请假时间不超过一天的，应当经所在代表团团长批准。
未经批准两次不出席省人民代表大会会议的，其代表资格终止。
数量上限 · 「不超过一天」
-/
def check_af71b7de1f3a_6 := ceilingMet 1
theorem rule_af71b7de1f3a_6 (actual : Nat) : check_af71b7de1f3a_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_af71b7de1f3a_6 0, check_af71b7de1f3a_6 1, check_af71b7de1f3a_6 2) = (true, true, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第十二条　省人民代表大会预备会议表决各项议程，采用按电子表决器方式或者其他方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_af71b7de1f3a_12 := moreThanHalf
theorem rule_af71b7de1f3a_12 (total yes : Nat) :
    check_af71b7de1f3a_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_af71b7de1f3a_12 6 3, check_af71b7de1f3a_12 6 4, check_af71b7de1f3a_12 5 3, check_af71b7de1f3a_12 5 6, check_af71b7de1f3a_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第十三条　省人民代表大会会议必须有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_af71b7de1f3a_13 := fractionMin 2 3
theorem rule_af71b7de1f3a_13 (total part : Nat) :
    check_af71b7de1f3a_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_af71b7de1f3a_13 3 1, check_af71b7de1f3a_13 3 2, check_af71b7de1f3a_13 3 3, check_af71b7de1f3a_13 0 0, check_af71b7de1f3a_13 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第十四条　省人民代表大会会议由主席团主持。主席团履行下列职责：
（一）主持省人民代表大会全体会议；
（二）领导省人民代表大会各专门委员会的工作；
（三）向会议提出议案和各项决议、决定草案；
（四）组织审议列入会议议程的事项；
（五）主持省人民代表大会会议的选举，提出选举的具体办法草案；
（六）通过代表提出的议案处理意见的报告，决定质询案的答复方式，提出罢免案的处理意见；
（七）发布公告；
（八）组织大会选举和表决通过的国家机关工作人员进行宪法宣誓；
（九）其他需要由主席团决定的事项。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_af71b7de1f3a_14 := moreThanHalf
theorem rule_af71b7de1f3a_14 (total yes : Nat) :
    check_af71b7de1f3a_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_af71b7de1f3a_14 6 3, check_af71b7de1f3a_14 6 4, check_af71b7de1f3a_14 5 3, check_af71b7de1f3a_14 5 6, check_af71b7de1f3a_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第二十八条　代表提出的对各方面工作的建议、批评和意见，由省人民代表大会会议工作机构交由有关机关研究处理。承办机关应当自交办之日起三个月内，至迟不超过六个月将处理情况答复代表，并抄送省人民代表大会常务委员会有关工作机构。代表对答复不满意的，可以提出意见，由省人民代表大会常务委员会有关工作机构交由有关机关再作研究处理，答复代表。
省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会常务委员会有关工作机构，应当向省人民代表大会常务委员会提出代表建议、批评、意见处理情况的报告。
数量上限 · 「不超过六个月」
-/
def check_af71b7de1f3a_28 := ceilingMet 6
theorem rule_af71b7de1f3a_28 (actual : Nat) : check_af71b7de1f3a_28 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_af71b7de1f3a_28 5, check_af71b7de1f3a_28 6, check_af71b7de1f3a_28 7) = (true, true, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第三十九条　省人民代表大会换届选举本级国家机关领导人员和应由本省选举的全国人民代表大会代表时，提名、酝酿候选人的时间均不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_af71b7de1f3a_39 := floorMet 2
theorem rule_af71b7de1f3a_39 (actual : Nat) : check_af71b7de1f3a_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_af71b7de1f3a_39 1, check_af71b7de1f3a_39 2, check_af71b7de1f3a_39 3) = (false, true, true) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第四十五条　省人民代表大会举行会议的时候，主席团、常务委员会或者十分之一以上代表联名，可以提出对省人民代表大会常务委员会组成人员，省人民政府组成人员，省监察委员会主任、省高级人民法院院长和省人民检察院检察长的罢免案，由主席团交各代表团审议后，提请大会全体会议表决；或者由主席团提出建议，经大会全体会议表决，组织调查委员会进行调查，由省人民代表大会下次会议根据调查委员会的报告审议决定。
省人民代表大会举行会议的时候，主席团或者十分之一以上代表联名，可以提出对本省选出的全国人民代表大会代表的罢免案。罢免案经会议审议后，由主席团提请大会全体会议表决。
罢免案应当写明罢免理由。
罢免案提请大会全体会议表决前，被提出罢免的人有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
罢免案的表决采用无记名投票方式，以全体代表的过半数通过，表决结果由主席团发布公告。
过半数 · 「过半数」
-/
def check_af71b7de1f3a_45 := moreThanHalf
theorem rule_af71b7de1f3a_45 (total yes : Nat) :
    check_af71b7de1f3a_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_af71b7de1f3a_45 6 3, check_af71b7de1f3a_45 6 4, check_af71b7de1f3a_45 5 3, check_af71b7de1f3a_45 5 6, check_af71b7de1f3a_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文
第五十七条　省人民代表大会会议表决议案和其他事项，以全体代表的过半数通过。表决结果由大会执行主席当场宣布。
过半数 · 「过半数」
-/
def check_af71b7de1f3a_57 := moreThanHalf
theorem rule_af71b7de1f3a_57 (total yes : Nat) :
    check_af71b7de1f3a_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_af71b7de1f3a_57 6 3, check_af71b7de1f3a_57 6 4, check_af71b7de1f3a_57 5 3, check_af71b7de1f3a_57 5 6, check_af71b7de1f3a_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文
第三十九条　制定涉及市场主体的规章、规范性文件和政策应当进行科学性、合法性以及公平竞争审查，加强与宏观政策取向一致性评估，确保各项规定衔接、协调。
制定涉及市场主体的规章、规范性文件和政策应当征求市场主体、工商联组织、行业协会商会的意见，对可能增加市场主体经营成本、影响正常生产经营的，应当设置不低于一个月的过渡期，但涉及国家安全、公共利益和公布后不立即施行将影响施行效果的除外。
涉及市场主体的政策施行后应当保持合理的稳定性，非必要不得随意调整。确需调整的，应当在调整前向社会公告，并对因政策调整造成市场主体合法权益受损的，依法依规给予补偿。
数量下限 · 「不低于一个月」
-/
def check_383ee5cc2574_39 := floorMet 1
theorem rule_383ee5cc2574_39 (actual : Nat) : check_383ee5cc2574_39 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_383ee5cc2574_39 0, check_383ee5cc2574_39 1, check_383ee5cc2574_39 2) = (false, true, true) := by decide

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文
第七条　传统村落批准公布后，县（市、区）人民政府应当自批准公布之日起一年内，组织编制传统村落保护规划，报设区的市（自治州）人民政府批准，并报省人民政府住房和城乡建设主管部门备案。
传统村落保护规划报送审批前，应当广泛征求专家和公众的意见，并经村（居）民会议或者村（居）民代表会议通过。县（市、区）人民政府应当将传统村落保护规划草案予以公示，公示时间不少于三十日。
已经编制包括传统村落保护内容的村庄规划，或者已经批准公布为省级以上历史文化名村的传统村落，不再编制传统村落保护规划。
数量下限 · 「不少于三十日」
-/
def check_a313fc5eb6e1_7 := floorMet 30
theorem rule_a313fc5eb6e1_7 (actual : Nat) : check_a313fc5eb6e1_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a313fc5eb6e1_7 29, check_a313fc5eb6e1_7 30, check_a313fc5eb6e1_7 31) = (false, true, true) := by decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文
第二十三条　使用实行牌证管理的农业机械的单位和个人，必须持有关证件到当地县级农业机械安全监理机构办理其所属农业机械的登记，领取号牌、行驶证。领取号牌前，需要临时上道路行驶的，应当领取临时通行牌证，临时通行牌证的有效期不得超过三个月。
实行牌证管理的农业机械所有权发生转移、登记内容变更或者报废的，农业机械所有人应当按照规定办理有关变更登记。
农业机械的号牌、行驶证不得转借、伪造、变造。
数量上限 · 「不得超过三个月」
-/
def check_45a90e957fdf_23 := ceilingMet 3
theorem rule_45a90e957fdf_23 (actual : Nat) : check_45a90e957fdf_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_45a90e957fdf_23 2, check_45a90e957fdf_23 3, check_45a90e957fdf_23 4) = (true, true, false) := by decide

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文
第三十二条　有下列行为之一的，由农业行政主管部门予以处罚；对单位或者个人造成直接损失的，责令依法赔偿：
（一）违反本条例第九条第二款规定，提供不符合国家有关标准的城镇垃圾、粉煤灰和污泥用作农用肥料的，责令改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处二千元以下的罚款。
（二）违反本条例第二十条第二款规定，不按照国家有关规定使用添加剂的，责令停止使用，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处五千元以下的罚款。
（三）违反本条例第二十一条第三款规定，伪造、假冒、转让、买卖无公害农产品产地认定证书、产品认证证书和标志的，责令停止违法行为，收缴其证书、标志，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处一万元以下的罚款。
（四）违反本条例第二十六条规定，破坏或者侵占农业环境保护设施的，责令停止违法行为，限期恢复原状，可以处五千元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_0da9261f43f9_32 := ceilingMet 200000
theorem rule_0da9261f43f9_32 (actual : Nat) : check_0da9261f43f9_32 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_0da9261f43f9_32 199999, check_0da9261f43f9_32 200000, check_0da9261f43f9_32 200001) = (true, true, false) := by decide

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文
第三十三条　违反本条例规定，造成农业环境污染事故，对单位或者个人造成直接损失的，应当依法赔偿；属于不按照国家有关规定使用农药、兽药、饲料和饲料添加剂等农业生产行为造成农业环境污染事故的，由农业行政主管部门给予警告，责令限期治理，根据所造成的危害后果，可以处三万元以下的罚款；属于工业污染和其他污染造成农业环境污染事故的，由县级以上人民政府环境保护行政主管部门会同同级农业行政主管部门依照国家有关法律、行政法规的规定处理。
罚款上限 · 「三万元以下的罚款」
-/
def check_0da9261f43f9_33 := ceilingMet 3000000
theorem rule_0da9261f43f9_33 (actual : Nat) : check_0da9261f43f9_33 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_0da9261f43f9_33 2999999, check_0da9261f43f9_33 3000000, check_0da9261f43f9_33 3000001) = (true, true, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第七条　人力资源和社会保障部门对用人单位劳动用工的情况实施监察，重点监察下列行为：
（一）安排女职工从事矿山井下劳动、国家规定的第四级体力劳动强度的劳动或者其他禁忌从事的劳动；
（二）安排女职工在经期从事高处、低温、冷水作业或者国家规定的第三级体力劳动强度的劳动；
（三）安排女职工在孕期从事国家规定的第三级体力劳动强度的劳动或者孕期禁忌从事的劳动；
（四）安排怀孕七个月以上的女职工夜班劳动或者延长其工作时间；
（五）安排女职工生育享受产假少于九十天；
（六）安排女职工在哺乳未满一周岁婴儿期间从事国家规定的第三级体力劳动强度的劳动或者哺乳期禁忌从事的其他劳动，以及延长其工作时间或者安排其夜班劳动；
（七）安排未成年工从事矿山井下、有毒有害、国家规定的第四级体力劳动强度的劳动或者其他禁忌从事的劳动；
（八）不对未成年工定期进行健康检查；
（九）违反劳动保障法律法规的规定延长劳动者工作时间。
未满周岁 · 「未满一周岁」
-/
def check_869b89dc5a13_7 := younger 1
theorem rule_869b89dc5a13_7 (actual : Nat) : check_869b89dc5a13_7 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_869b89dc5a13_7 0, check_869b89dc5a13_7 1, check_869b89dc5a13_7 2) = (true, false, false) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第三十四条　违反本条例第十三条规定，骗取社会保险待遇或者社会保险基金支出的，由人力资源和社会保障部门责令退还，并处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_869b89dc5a13_34 := scaledBand 2 5
theorem rule_869b89dc5a13_34 (base paid : Nat) :
    check_869b89dc5a13_34 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_869b89dc5a13_34 101 201, check_869b89dc5a13_34 101 202, check_869b89dc5a13_34 101 505, check_869b89dc5a13_34 101 506, check_869b89dc5a13_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文
第六十一条　撤职案的表决采用无记名投票方式，以人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_937e2cef25da_61 := moreThanHalf
theorem rule_937e2cef25da_61 (total yes : Nat) :
    check_937e2cef25da_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_937e2cef25da_61 6 3, check_937e2cef25da_61 6 4, check_937e2cef25da_61 5 3, check_937e2cef25da_61 5 6, check_937e2cef25da_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第十九条　凡有本行政区域内常住户口或者居住证的年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有权参加本行政区域内的选举；但是依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_27397d0c188a_19 := floorMet 18
theorem rule_27397d0c188a_19 (actual : Nat) : check_27397d0c188a_19 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_27397d0c188a_19 17, check_27397d0c188a_19 18, check_27397d0c188a_19 19) = (false, true, true) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第二十五条　计算公民是否年满十八周岁，应当算至当地的选举日为止。
年满周岁 · 「年满十八周岁」
-/
def check_27397d0c188a_25 := floorMet 18
theorem rule_27397d0c188a_25 (actual : Nat) : check_27397d0c188a_25 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_27397d0c188a_25 17, check_27397d0c188a_25 18, check_27397d0c188a_25 19) = (false, true, true) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第二十九条　县级以下人民代表大会代表实行差额选举，代表候选人的人数应当多于应选代表的名额。
正式代表候选人人数应当比应选代表名额多三分之一至一倍。如果所提候选人的人数超过法律和本细则规定的最高差额比例，由选举委员会交各该选区选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，选举委员会应当将各方面推荐的代表候选人名单交该选区选民进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。该选区选民的半数以上参加投票,预选方为有效。正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
比例下限 · 「半数以上」
-/
def check_27397d0c188a_29 := fractionMin 1 2
theorem rule_27397d0c188a_29 (total part : Nat) :
    check_27397d0c188a_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_27397d0c188a_29 2 0, check_27397d0c188a_29 2 1, check_27397d0c188a_29 2 2, check_27397d0c188a_29 0 0, check_27397d0c188a_29 2 3) =
    (false, true, true, false, false) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第三十八条　选民在选举期间外出不能参加选举的，经选举委员会同意，可以书面委托其信任的选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
本细则第二十一条规定准予行使选举权利的人员参加选举，由选举委员会和执行监禁、羁押、拘留的机关共同决定，可以委托有选举权的亲属或者其他选民代为投票；被判处拘役、受拘留处罚的人如果在本地，也可以在选举日回原户口所在地参加投票。
数量上限 · 「不得超过三人」
-/
def check_27397d0c188a_38 := ceilingMet 3
theorem rule_27397d0c188a_38 (actual : Nat) : check_27397d0c188a_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_27397d0c188a_38 2, check_27397d0c188a_38 3, check_27397d0c188a_38 4) = (true, true, false) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第四十三条　对于县级人民代表大会代表，原选区选民五十人以上联名，对于乡级人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出罢免要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
县级人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
表决罢免要求，由县级人民代表大会常务委员会派有关负责人员主持。
罢免代表，须经原选区过半数的选民通过。
罢免代表的投票，按本细则第三十四条、第三十五条第一款的规定办理。
过半数 · 「过半数」
-/
def check_27397d0c188a_43 := moreThanHalf
theorem rule_27397d0c188a_43 (total yes : Nat) :
    check_27397d0c188a_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_27397d0c188a_43 6 3, check_27397d0c188a_43 6 4, check_27397d0c188a_43 5 3, check_27397d0c188a_43 5 6, check_27397d0c188a_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文
第二十九条　土地监察人员依法执行职务时，应当出示行政执法证件；在调查取证时，土地监察人员不得少于两人。
未按照前款规定执行职务的，当事人有权拒绝。
数量下限 · 「不得少于两人」
-/
def check_5139f0d95453_29 := floorMet 2
theorem rule_5139f0d95453_29 (actual : Nat) : check_5139f0d95453_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5139f0d95453_29 1, check_5139f0d95453_29 2, check_5139f0d95453_29 3) = (false, true, true) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第十四条　地方性法规案由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fc8a9b27dd84_14 := moreThanHalf
theorem rule_fc8a9b27dd84_14 (total yes : Nat) :
    check_fc8a9b27dd84_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fc8a9b27dd84_14 6 3, check_fc8a9b27dd84_14 6 4, check_fc8a9b27dd84_14 5 3, check_fc8a9b27dd84_14 5 6, check_fc8a9b27dd84_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第二十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改情况向社会公布、征求对法规草案的意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_fc8a9b27dd84_27 := floorMet 30
theorem rule_fc8a9b27dd84_27 (actual : Nat) : check_fc8a9b27dd84_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fc8a9b27dd84_27 29, check_fc8a9b27dd84_27 30, check_fc8a9b27dd84_27 31) = (false, true, true) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第三十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_fc8a9b27dd84_38 := moreThanHalf
theorem rule_fc8a9b27dd84_38 (total yes : Nat) :
    check_fc8a9b27dd84_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fc8a9b27dd84_38 6 3, check_fc8a9b27dd84_38 6 4, check_fc8a9b27dd84_38 5 3, check_fc8a9b27dd84_38 5 6, check_fc8a9b27dd84_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第十九条　县级以上人民政府地方金融监督管理部门开展现场检查时，可以采取下列措施：
（一）进入经营活动场所进行检查；
（二）询问有关人员，要求其对检查事项作出说明；
（三）检查业务信息系统；
（四）调取、查阅、复制与检查事项有关的文件、资料，对可能被转移、隐匿、毁损或者伪造的文件、资料、电子设备等依法先行登记保存。
进入经营活动场所进行检查，应当经地方金融监督管理部门负责人批准；检查人员不得少于二人，并出示行政执法证件和检查通知书；必要时，可以按照相关规定聘请律师事务所、会计师事务所等第三方机构协助。
有关单位和个人应当配合检查，如实说明情况并提供文件资料，不得隐瞒、拒绝和阻挠。
数量下限 · 「不得少于二人」
-/
def check_3267d4dc36fb_19 := floorMet 2
theorem rule_3267d4dc36fb_19 (actual : Nat) : check_3267d4dc36fb_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3267d4dc36fb_19 1, check_3267d4dc36fb_19 2, check_3267d4dc36fb_19 3) = (false, true, true) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第五十三条　违反本条例第十三条第三款规定在店外堆物、经营、作业的，违反本条例第十六条第二款规定未将餐厨垃圾交给有资质的单位运输、处置的，由城市管理部门责令限期改正；逾期不改正的，处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_c80f74b9c063_53 := ceilingMet 1000000
theorem rule_c80f74b9c063_53 (actual : Nat) : check_c80f74b9c063_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_c80f74b9c063_53 999999, check_c80f74b9c063_53 1000000, check_c80f74b9c063_53 1000001) = (true, true, false) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第五十四条　有下列情形之一的，由城市管理部门责令改正；拒不改正的，处以罚款：
（一）违反本条例第十五条第二款规定，在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生的，处一千元以下的罚款；
（二）违反本条例第三十二条规定，在户外使用音响器材造成噪声污染的，处五百元以下的罚款；
（三）违反本条例第三十九条规定，流动商贩不在规定区域和时段经营的，处五百元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_c80f74b9c063_54 := ceilingMet 100000
theorem rule_c80f74b9c063_54 (actual : Nat) : check_c80f74b9c063_54 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_c80f74b9c063_54 99999, check_c80f74b9c063_54 100000, check_c80f74b9c063_54 100001) = (true, true, false) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第五十五条　违反本条例第十七条第一款规定，未设置围档作业、未对施工场地进出路口和出场车辆冲洗、未将泥浆和渣土等废弃物运到指定地点处置的，由城市管理部门责令改正，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_c80f74b9c063_55 := ceilingMet 3000000
theorem rule_c80f74b9c063_55 (actual : Nat) : check_c80f74b9c063_55 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_c80f74b9c063_55 2999999, check_c80f74b9c063_55 3000000, check_c80f74b9c063_55 3000001) = (true, true, false) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第五十八条　违反本条例第三十七条第三款规定的，设区的市、县（市、区）人民政府确定的执法部门对电动车驾驶人可以处一百元以下的罚款，对电动自行车驾驶人可以处五十元以下的罚款。驾驶人拒绝接受处罚的，可以暂扣车辆至指定场所；驾驶人接受处罚后，应当及时退还车辆。
罚款上限 · 「一百元以下的罚款」
-/
def check_c80f74b9c063_58 := ceilingMet 10000
theorem rule_c80f74b9c063_58 (actual : Nat) : check_c80f74b9c063_58 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_c80f74b9c063_58 9999, check_c80f74b9c063_58 10000, check_c80f74b9c063_58 10001) = (true, true, false) := by decide

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文
第十九条　禁止在基本农田保护区建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物或者进行其他破坏基本农田的活动。
违反前款规定，破坏基本农田、毁坏种植条件的，由县级以上人民政府土地行政主管部门责令限期改正或者治理，恢复原种植条件，处占用基本农田的耕地开垦费一倍以上二倍以下的罚款。在基本农田保护区建房和其他设施的，县级以上人民政府土地行政主管部门有权制止，责令限期拆除；逾期不拆除的，由县级以上人民政府土地行政主管部门申请人民法院强制执行。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_4dcc74973216_19 := scaledBand 1 2
theorem rule_4dcc74973216_19 (base paid : Nat) :
    check_4dcc74973216_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_4dcc74973216_19 101 100, check_4dcc74973216_19 101 101, check_4dcc74973216_19 101 202, check_4dcc74973216_19 101 203, check_4dcc74973216_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文
第二十一条　违反本条例规定，破坏或者擅自改变基本农田保护区标志的，由县级以上人民政府土地行政主管部门或者农业行政主管部门责令恢复原状，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_4dcc74973216_21 := ceilingMet 100000
theorem rule_4dcc74973216_21 (actual : Nat) : check_4dcc74973216_21 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_4dcc74973216_21 99999, check_4dcc74973216_21 100000, check_4dcc74973216_21 100001) = (true, true, false) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文
第四十七条　违反本条例规定，擅自将移民工程用地、移民宅基地用于非移民项目的，由县级以上人民政府自然资源主管部门会同移民管理部门依据职责，责令限期改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款。没收的违法所得和收缴的罚款，全部纳入移民资金，用于移民迁建。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_154248f7cd84_47 := scaledBand 1 3
theorem rule_154248f7cd84_47 (base paid : Nat) :
    check_154248f7cd84_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_154248f7cd84_47 101 100, check_154248f7cd84_47 101 101, check_154248f7cd84_47 101 303, check_154248f7cd84_47 101 304, check_154248f7cd84_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第十四条　筹备设立宗教活动场所，应当依法办理审批手续，并在筹备设立期内完成。
宗教活动场所的筹备设立期，寺院、宫观、清真寺、教堂（以下简称寺观教堂）不超过五年，其他固定宗教活动处所不超过三年。未在筹备设立期完成的，经审批机关同意后，可以适当延长，但延长期不得超过两年。
数量上限 · 「不超过五年」
-/
def check_39a4b2aab65b_14 := ceilingMet 5
theorem rule_39a4b2aab65b_14 (actual : Nat) : check_39a4b2aab65b_14 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_39a4b2aab65b_14 4, check_39a4b2aab65b_14 5, check_39a4b2aab65b_14 6) = (true, true, false) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第二十五条　乡镇人民政府、街道办事处应当对宗教临时活动地点的活动进行监督管理，信教公民代表应当定期向所在地乡镇人民政府、街道办事处报告活动开展和财务管理情况。
宗教临时活动地点有效期最长为三年，具备设立宗教活动场所条件后，可以办理宗教活动场所设立审批和登记手续；期满后仍不具备设立宗教活动场所条件且信教公民仍有举行经常性集体宗教活动需要的，应当向县级人民政府宗教事务部门重新提出申请。
数量上限 · 「最长为三年」
-/
def check_39a4b2aab65b_25 := ceilingMet 3
theorem rule_39a4b2aab65b_25 (actual : Nat) : check_39a4b2aab65b_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_39a4b2aab65b_25 2, check_39a4b2aab65b_25 3, check_39a4b2aab65b_25 4) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文
第二十七条　政府采购活动中的采购人或者其委托的采购代理机构应当在政府采购监督管理部门指定的媒体上及时向社会公开发布采购信息，实现采购预算、采购过程、采购结果全过程信息公开，为中小企业公平参与政府采购提供指导和服务。
向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
对于非专门面向中小企业的项目，采购人或者采购代理机构应当在采购文件中作出规定，对小型微型企业产品的价格给予百分之六至百分之十的扣除，用扣除后的价格参与评审，具体扣除比例由采购人或者采购代理机构确定。
参加政府采购活动的中小企业，应当按照国家规定提供表明其为中型、小型或者微型企业的声明函。政府采购监督检查和投诉处理中涉及对中小企业的认定，由企业所在地的县级以上人民政府工业和信息化主管部门负责。
比例下限 · 「不低于百分之六十」
-/
def check_9df1f1e7481e_27 := fractionMin 60 100
theorem rule_9df1f1e7481e_27 (total part : Nat) :
    check_9df1f1e7481e_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9df1f1e7481e_27 100 59, check_9df1f1e7481e_27 100 60, check_9df1f1e7481e_27 100 61, check_9df1f1e7481e_27 0 0, check_9df1f1e7481e_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文
第七条　凡年满六周岁的儿童免试入小学，小学毕业后免试入初中。学校不得举行或者变相举行入学选拔考试或者测试，不得将各种竞赛成绩和各类考级证书等作为入学条件。
适龄儿童、少年因身体状况需要延缓入学或者休学的，应当经乡镇人民政府或者县级人民政府教育行政部门批准。延缓入学或者休学的原因消失后，监护人应当及时送其入学、复学。
年满周岁 · 「年满六周岁」
-/
def check_86fa7b368847_7 := floorMet 6
theorem rule_86fa7b368847_7 (actual : Nat) : check_86fa7b368847_7 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_86fa7b368847_7 5, check_86fa7b368847_7 6, check_86fa7b368847_7 7) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文
第十九条　政府设立的研究开发机构、高等院校对其持有的科技成果，除涉及国家秘密、国家安全的外，可以自主决定转让、许可或者作价投资，不需报相关主管部门审批或者备案。通过协议定价方式确定科技成果价格的，应当于协议签订前在本单位显著位置公示拟交易科技成果的名称、交易价格、受让方等信息以及民主决策程序、提出异议和异议处理的程序，公示期不少于十五个工作日。受让方是科技成果完成人或者与完成人有利害关系的，应当予以注明。
数量下限 · 「不少于十五个工作日」
-/
def check_47414119b925_19 := floorMet 15
theorem rule_47414119b925_19 (actual : Nat) : check_47414119b925_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_47414119b925_19 14, check_47414119b925_19 15, check_47414119b925_19 16) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文
第二十五条　科技成果完成单位可以规定或者与科技人员约定奖励和报酬的方式、数额和时限。
科技成果完成单位未规定、也未与科技人员约定奖励和报酬方式和数额的，按照《中华人民共和国促进科技成果转化法》的规定执行。
研究开发机构、高等院校可以按照以下标准，规定或者与科技人员约定奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，可以从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例。本项所称的职务科技成果转让、许可净收入，是指转让、许可收入扣除相关税费、单位维护该项科技成果的费用以及交易过程中的评估、鉴定等直接费用后的余额。
（二）利用职务科技成果作价投资的，可以从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例。
（三）将职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
研究开发机构、高等院校可以给予科技成果转化中介服务人员、管理人员和其他从事科技成果转化人员奖励和报酬，具体比例由双方约定。
本条规定的获取奖励和报酬的人员、奖励和报酬数量、技术合同登记等信息，应当按照有关规定予以公示。
比例下限 · 「不低于百分之十」
-/
def check_47414119b925_25 := fractionMin 10 100
theorem rule_47414119b925_25 (total part : Nat) :
    check_47414119b925_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_47414119b925_25 100 9, check_47414119b925_25 100 10, check_47414119b925_25 100 11, check_47414119b925_25 0 0, check_47414119b925_25 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文
第九条　大型公共文化设施确需拆除或者改变其用途的，应当提前三个月向社会公示；通过网上征求意见和召开听证会等方式，听取公众意见；依法征得上一级人民政府相关主管部门同意，并报上一级人民政府批准后实施。
因城市建设确需拆除公共文化设施且新建公共文化设施建设时间超过三年的，县级以上人民政府应当提供过渡性的公共文化设施。
提前量 · 「提前三个月」
-/
def check_09ac27ab7732_9 := leadDifference 3
theorem rule_09ac27ab7732_9 (actual : Nat) : check_09ac27ab7732_9 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_09ac27ab7732_9 2, check_09ac27ab7732_9 3, check_09ac27ab7732_9 4) = (-1, 0, 1) := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文
第十七条　公路两侧边沟（截水沟、坡脚护坡道，下同）外缘起的下列范围以内为公路建筑控制区：
（一）国道不少于20米；
（二）省道不少于15米；
（三）县道不少于10米；
（四）乡道不少于5米；
（五）高速公路（含匝道）不少于30米，高速公路的连接道不少于20米。
在公路建筑控制区内，除公路防护、养护需要以外，不得新建、改建、扩建建筑物或者构筑物。
数量下限 · 「不少于15米」
-/
def check_34628f8b2e6d_17 := floorMet 15
theorem rule_34628f8b2e6d_17 (actual : Nat) : check_34628f8b2e6d_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_34628f8b2e6d_17 14, check_34628f8b2e6d_17 15, check_34628f8b2e6d_17 16) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文
第十八条　规划和新建城镇、开发区以及医院、学校、集贸市场，其边缘与国道、省道边沟外缘的距离不得少于50米，与县道、乡道边沟外缘的距离不得少于20米，并避免在公路两侧对应进行。
在公路上不得占道经营、以路为市。对占道经营、以路为市的，由公路管理机构提请当地县级人民政府予以取缔。
数量下限 · 「不得少于50米」
-/
def check_34628f8b2e6d_18 := floorMet 50
theorem rule_34628f8b2e6d_18 (actual : Nat) : check_34628f8b2e6d_18 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_34628f8b2e6d_18 49, check_34628f8b2e6d_18 50, check_34628f8b2e6d_18 51) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第十一条　承包期内，有下列特殊情形之一，需要对个别农户之间承包的耕地和草地适当调整的，应当按照本办法第七条的规定经本集体组织三分之二以上成员同意，并报乡镇人民政府、街道办事处和县级人民政府农村土地承包及承包合同管理机构批准：
(一)承包地因自然灾害严重毁损的；
(二)承包地被依法征收或者征用的；
(三)承包地被乡村公共设施、公益事业建设依法占用的；
(四)法律、法规规定的其他特殊情形。
比例下限 · 「三分之二以上」
-/
def check_48c22238d545_11 := fractionMin 2 3
theorem rule_48c22238d545_11 (total part : Nat) :
    check_48c22238d545_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_48c22238d545_11 3 1, check_48c22238d545_11 3 2, check_48c22238d545_11 3 3, check_48c22238d545_11 0 0, check_48c22238d545_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第十九条　乡村道路、学校、医疗卫生设施等乡村公共设施、公益事业建设需要占用承包地的，应当按照本办法第七条的规定事先经本集体组织三分之二以上成员同意，依法办理有关审批手续，并妥善安置承包方。
比例下限 · 「三分之二以上」
-/
def check_48c22238d545_19 := fractionMin 2 3
theorem rule_48c22238d545_19 (total part : Nat) :
    check_48c22238d545_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_48c22238d545_19 3 1, check_48c22238d545_19 3 2, check_48c22238d545_19 3 3, check_48c22238d545_19 0 0, check_48c22238d545_19 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第二十三条　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩(洲)、茶(果、园艺)场、养殖水面等农村土地，应当采取招标、拍卖、公开协商等方式承包。
承包方案应当明确招标、拍卖、公开协商等方式的具体程序，并按照本办法第七条的规定事先经本集体组织三分之二以上的成员同意。
比例下限 · 「三分之二以上」
-/
def check_48c22238d545_23 := fractionMin 2 3
theorem rule_48c22238d545_23 (total part : Nat) :
    check_48c22238d545_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_48c22238d545_23 3 1, check_48c22238d545_23 3 2, check_48c22238d545_23 3 3, check_48c22238d545_23 0 0, check_48c22238d545_23 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文
第十四条　监事会每年度至少召开一次会议。监事会会议由监事长召集和主持。监事会会议的表决实行一人一票，监事会会议决议应当经半数以上监事通过，重大事项的决议应当经三分之二以上监事通过。
监事会会议决议以书面形式通知理事会，理事会应当自接到通知起十日内就有关事项作出答复。
比例下限 · 「半数以上」
-/
def check_f303f6afd141_14 := fractionMin 1 2
theorem rule_f303f6afd141_14 (total part : Nat) :
    check_f303f6afd141_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_f303f6afd141_14 2 0, check_f303f6afd141_14 2 1, check_f303f6afd141_14 2 2, check_f303f6afd141_14 0 0, check_f303f6afd141_14 2 3) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文
第十三条　从事动物运输的单位和个人应当将检疫证明编号、动物种类、数量、联系人、联系方式、运输时间、启运地点、到达地点、行程路线、车辆清洗消毒以及运输过程中死亡、染疫或者疑似染疫动物处置情况等填报动物防疫信息管理系统，并妥善保存相关证明材料。跨省运输动物的车辆应当配备符合规定的卫星定位系统车载终端，行驶轨迹等相关信息记录保存期限不得少于二个月。
货主或者承运人应当按照动物检疫证明载明的目的地运输动物，中途不得转运、销售、更换和擅自弃置、处理动物。
禁止将动物屠宰加工场所内的动物以活体形式外运出场。
数量下限 · 「不得少于二个月」
-/
def check_44f9854dd5e5_13 := floorMet 2
theorem rule_44f9854dd5e5_13 (actual : Nat) : check_44f9854dd5e5_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_44f9854dd5e5_13 1, check_44f9854dd5e5_13 2, check_44f9854dd5e5_13 3) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第十五条　铁路、公路、水上、航空的货运和邮政、快递等物流运营单位应当实行安全查验制度，履行下列职责：
1.  配备安全检查员，并依照规定配备符合国家标准或者行业标准的安全检查设备；
（二）在业务操作场所建立视频图像监控和存储系统，对运输、寄递物品进行安全检查或者开封验视，收寄区域视频保存期限不少于三个月；
（三）对运输、寄递的客户身份、物品等进行查验并登记，登记信息的保存期限不少于十二个月；
（四）发现禁止运输、寄递的物品，应当按照规定予以拒收、封存或者隔离，并及时向公安机关和有关部门报告。
数量下限 · 「不少于三个月」
-/
def check_22c157c3bc7f_15 := floorMet 3
theorem rule_22c157c3bc7f_15 (actual : Nat) : check_22c157c3bc7f_15 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22c157c3bc7f_15 2, check_22c157c3bc7f_15 3, check_22c157c3bc7f_15 4) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第十七条　共享汽车等机动车租赁经营者、服务提供者应当对客户的身份进行查验，如实登记租车人身份信息、通信方式、车辆信息、租赁时间等。对身份不明或者拒绝身份查验的，不得提供服务。
网络预约出租车经营者、服务提供者应当配合交通运输部门和公安机关对网络预约出租车驾驶人员进行背景核查、资格认定和安全监管工作。
共享汽车、网络预约出租车经营者、服务提供者的网络服务平台的数据库应当接入主管部门监管平台，相关信息的保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_22c157c3bc7f_17 := floorMet 2
theorem rule_22c157c3bc7f_17 (actual : Nat) : check_22c157c3bc7f_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_22c157c3bc7f_17 1, check_22c157c3bc7f_17 2, check_22c157c3bc7f_17 3) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第十八条　二手车交易经营者、服务提供者应当对交易双方当事人身份进行查验，依照规定将交易双方当事人身份信息和通信方式、交易车辆信息、交易时间等录入主管部门信息管理系统。二手车网上交易平台、信息发布平台相关信息的保存期限不少于六个月。对身份不明或者拒绝身份查验的，不得提供服务。
数量下限 · 「不少于六个月」
-/
def check_22c157c3bc7f_18 := floorMet 6
theorem rule_22c157c3bc7f_18 (actual : Nat) : check_22c157c3bc7f_18 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_22c157c3bc7f_18 5, check_22c157c3bc7f_18 6, check_22c157c3bc7f_18 7) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第十九条　成品油销售经营者应当对散装汽油购买人的单位、身份信息、通信方式和购买数量及用途等如实登记，录入相关单位信息管理系统；对身份不明或者拒绝查验身份的，不得销售。
成品油销售站点应当确定散装汽油加油设备和区域，并对加油过程全程监督。散装汽油加油区域及其他重点部位实行二十四小时视频监控，采集的视频图像信息的保存期限不得少于三个月。
数量下限 · 「不得少于三个月」
-/
def check_22c157c3bc7f_19 := floorMet 3
theorem rule_22c157c3bc7f_19 (actual : Nat) : check_22c157c3bc7f_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22c157c3bc7f_19 2, check_22c157c3bc7f_19 3, check_22c157c3bc7f_19 4) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第十八条　从事危险废物收集、贮存、利用、处置的经营单位，应当依法取得危险废物经营许可证，按照规定建立危险废物经营台账，定期向颁发危险废物经营许可证的生态环境主管部门报告危险废物经营活动情况。
企业开展非工业产生的危险废物收集经营活动，应当取得由设区的市、自治州人民政府生态环境主管部门颁发的危险废物收集经营许可证。
新建、改建、扩建的危险废物经营建设项目，在企业依照规定完成环境保护设施竣工验收前，生态环境主管部门可以依照权限颁发有效期最长不超过一年的危险废物经营许可证。
危险废物经营单位应当按照规定填写危险废物经营台账并且保存十年以上；以填埋方式处置危险废物的，应当永久保存危险废物经营台账；终止经营活动的，应当将危险废物经营台账移交审批经营危险废物的生态环境主管部门。
数量上限 · 「不超过一年」
-/
def check_fc4674586c53_18 := ceilingMet 1
theorem rule_fc4674586c53_18 (actual : Nat) : check_fc4674586c53_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_fc4674586c53_18 0, check_fc4674586c53_18 1, check_fc4674586c53_18 2) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文
第九条　高级中学和相当于高级中学的学校应当对学生进行比较系统的国防教育，可以通过下列方式使其掌握必需的国防知识与技能：
(一)在有关课程中安排专门的国防教育内容；
(二)开展军事训练，时间不少于七天，成绩记入学籍档案。
数量下限 · 「不少于七天」
-/
def check_6a3d19fac669_9 := floorMet 7
theorem rule_6a3d19fac669_9 (actual : Nat) : check_6a3d19fac669_9 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_6a3d19fac669_9 6, check_6a3d19fac669_9 7, check_6a3d19fac669_9 8) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文
第十二条　省军区、军分区(警备区)和县(市、区)、乡镇、街道、企业人民武装部应当利用政治教育和民兵组织整顿、执行勤务、征兵以及重要节日、纪念日，做好民兵、预备役人员的国防教育工作，并协助地方做好国防教育教员培训和军事教员派遣工作。
基干民兵以及预编到现役部队、编入预备役部队的预备役人员，应当按照规定参加军事训练，每年安排不少于四次的国防教育课，普通民兵和其他预备役人员每年安排不少于二次的国防教育课。
民兵、预备役人员所在单位应当支持和配合军事机关开展国防教育。
数量下限 · 「不少于四次」
-/
def check_6a3d19fac669_12 := floorMet 4
theorem rule_6a3d19fac669_12 (actual : Nat) : check_6a3d19fac669_12 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_6a3d19fac669_12 3, check_6a3d19fac669_12 4, check_6a3d19fac669_12 5) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第二十五条　征收土地预公告由设区的市（自治州）、县（市、区）人民政府在拟征收土地所在的乡（镇）政务公开栏和村务公开栏以及村民小组显著位置公开。
拟征收土地现状调查结果由被征收土地所有权人盖章确认及三名以上被征地农民签字见证；拟征收土地上农村住宅、青苗和其他地上附着物调查结果由附着物所有权人、使用权人签字确认。不同意签字或者因客观原因无法签字的，可以对调查结果予以公证或者采取摄影、摄像等方式固定相关证据。拟征收土地现状调查结果公示应当不少于五个工作日。
社会稳定风险评估报告应当载明拟征收土地概况、用途、所在村组和其他利害关系人的意见等，明确社会稳定风险点和风险等级，提出风险防范措施和处置预案。
数量下限 · 「不少于五个工作日」
-/
def check_291b9d3cfd4d_25 := floorMet 5
theorem rule_291b9d3cfd4d_25 (actual : Nat) : check_291b9d3cfd4d_25 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_291b9d3cfd4d_25 4, check_291b9d3cfd4d_25 5, check_291b9d3cfd4d_25 6) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第五十六条　违法占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件，依照《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》给予罚款处罚的，按照下列标准执行：
（一）破坏永久基本农田的，处耕地开垦费的七倍以上十倍以下罚款；
（二）破坏永久基本农田以外的耕地的，处耕地开垦费的五倍以上七倍以下罚款。
倍数罚款 · 「七倍以上十倍以下罚款」
-/
def check_291b9d3cfd4d_56 := scaledBand 7 10
theorem rule_291b9d3cfd4d_56 (base paid : Nat) :
    check_291b9d3cfd4d_56 base paid = true ↔ 0 < base ∧ 7 * base ≤ paid ∧
      paid - 7 * base ≤ 3 * base :=
  scaled_offset 7 10 base paid (by decide)
example : (check_291b9d3cfd4d_56 101 706, check_291b9d3cfd4d_56 101 707, check_291b9d3cfd4d_56 101 1010, check_291b9d3cfd4d_56 101 1011, check_291b9d3cfd4d_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第二十三条　以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当向批准或者核准机关的同级人民政府城乡规划主管部门申请核发选址意见书。其中，应当由国务院有关主管部门批准或者核准的建设项目，由省人民政府城乡规划主管部门核发选址意见书。
建设单位申请核发选址意见书，应当持申请文件、地形图、规划选址论证报告等材料，向城乡规划主管部门提出申请。受理申请的机关对符合城乡规划或者相关专业规划的，核发选址意见书。
选址意见书有效期二年，到期未取得建设项目批准或者核准文件的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延长期限不得超过一年。逾期仍未取得建设项目批准或者核准文件的，选址意见书自行失效。
数量上限 · 「不得超过一年」
-/
def check_b1c5fb2e22f5_23 := ceilingMet 1
theorem rule_b1c5fb2e22f5_23 (actual : Nat) : check_b1c5fb2e22f5_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b1c5fb2e22f5_23 0, check_b1c5fb2e22f5_23 1, check_b1c5fb2e22f5_23 2) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第二十六条　在国有土地上进行建设活动的建设单位或者个人，应当取得城市、县人民政府城乡规划主管部门核发的建设工程规划许可证。建设工程规划许可证应当载明建设项目位置、建设规模和使用功能等内容，并附经审定的建设工程设计方案的总平面图。
建设单位或者个人申请办理建设工程规划许可证，应当持项目批准（核准、备案）文件、使用土地的有关证明文件，以及经审定的建设工程设计方案等材料，向城乡规划主管部门提出申请。需要编制修建性详细规划的，还应当提交修建性详细规划。受理申请的机关对符合控制性详细规划和建设用地规划条件的，核发建设工程规划许可证。
受理申请的机关应当在建设项目开工前组织定位、放线；其基础、管线等隐蔽工程完工后，应当组织验线。受理申请的机关应当依据修建性详细规划审定建设工程设计方案的总平面图，并予以公布；申请人应当在建设项目施工现场或者其他显著地点设置建设工程规划许可公告牌，载明建设工程规划许可的主要内容和图件。公告内容应当真实、有效。
未取得建设工程规划许可证的，建设主管部门不得办理施工审批手续。
建设工程规划许可证有效期一年，到期未取得施工许可证的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延长期限不得超过一年。逾期仍未取得施工许可证的，建设工程规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_b1c5fb2e22f5_26 := ceilingMet 1
theorem rule_b1c5fb2e22f5_26 (actual : Nat) : check_b1c5fb2e22f5_26 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b1c5fb2e22f5_26 0, check_b1c5fb2e22f5_26 1, check_b1c5fb2e22f5_26 2) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第三十条　在村庄集体土地上进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当持建设工程设计方案、村民委员会书面意见等材料向镇、乡人民政府提出申请，由镇、乡人民政府提出审查意见，报城市、县人民政府城乡规划主管部门核发乡村建设规划许可证。
在村庄规划区内进行农村村民住宅建设的，申请人持宅基地批准文件或者宅基地使用证明、户籍原件、村民委员会书面意见、住宅建设工程设计方案或者政府提供的通用设计图等材料，报所在地镇、乡人民政府审批，核发乡村建设规划许可证；需占用农用地的，申请人应当依法办理农用地转用审批手续，由镇、乡人民政府提出审查意见，报城市、县人民政府城乡规划主管部门审批，核发乡村建设规划许可证。
乡村建设规划许可证应当载明建设项目位置、建设范围、建设规模和主要功能等内容，并附经审定的住宅建设工程设计方案。
乡村建设规划许可证有效期一年，到期未取得用地审批手续的，应当在有效期届满三十日前向原核发机关申请办理延期手续，延长期限不得超过一年。逾期仍未取得用地审批手续的，乡村建设规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_b1c5fb2e22f5_30 := ceilingMet 1
theorem rule_b1c5fb2e22f5_30 (actual : Nat) : check_b1c5fb2e22f5_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b1c5fb2e22f5_30 0, check_b1c5fb2e22f5_30 1, check_b1c5fb2e22f5_30 2) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第四十五条　对无法确定建设单位或者所有人、管理人的违法建设，城市、县人民政府城乡规划主管部门或者镇、乡人民政府应当在报纸、电视、网络等公共媒体和违法建设现场发布公告，督促建设单位或者所有人、管理人依法接受处理，公告期限不得少于六十日。公告期限届满，建设单位或者所有人、管理人仍不申报接受处理的，城乡规划主管部门或者镇、乡人民政府应当及时报告城市、县人民政府，由城市、县人民政府责成有关部门予以拆除或者没收。
数量下限 · 「不得少于六十日」
-/
def check_b1c5fb2e22f5_45 := floorMet 60
theorem rule_b1c5fb2e22f5_45 (actual : Nat) : check_b1c5fb2e22f5_45 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_b1c5fb2e22f5_45 59, check_b1c5fb2e22f5_45 60, check_b1c5fb2e22f5_45 61) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文
第十四条　企业、事业单位给予职工处分，或者单方面解除劳动合同的，应当提前七日通知本单位工会。工会认为企业、事业单位违反法律、法规和有关合同，要求重新研究处理时，企业、事业单位应当研究工会的意见，并将处理结果书面通知工会。
提前量 · 「提前七日」
-/
def check_5b42be4ab311_14 := leadDifference 7
theorem rule_5b42be4ab311_14 (actual : Nat) : check_5b42be4ab311_14 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_5b42be4ab311_14 6, check_5b42be4ab311_14 7, check_5b42be4ab311_14 8) = (-1, 0, 1) := by decide

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文
第三十条　密切接触未成年人的单位及其工作人员，发现未成年人有下列情形，应当立即向公安、教育、民政等部门报告：
（一）未成年人的生殖器官、隐私部位遭受或者疑似遭受非正常损伤的；
（二）不满十四周岁的女性未成年人遭受或者疑似遭受性侵害、怀孕、流产的；
（三）十四周岁以上的女性未成年人遭受或者疑似遭受性侵害所致怀孕、流产的；
（四）胁迫、诱骗未成年人通过网络直播、网络视频聊天或者发送视频、照片等方式，暴露未成年人身体隐私部位或者实施淫秽行为的；
（五）其他遭受或者疑似遭受性侵害的情形。
公安机关、人民检察院、人民法院应当依法严厉打击对未成年人实施性侵害的违法犯罪行为。
未满周岁 · 「不满十四周岁」
-/
def check_b35fcc6b4aaa_30 := younger 14
theorem rule_b35fcc6b4aaa_30 (actual : Nat) : check_b35fcc6b4aaa_30 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_b35fcc6b4aaa_30 13, check_b35fcc6b4aaa_30 14, check_b35fcc6b4aaa_30 15) = (true, false, false) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文
第十六条　国家所有的水工程，由县级以上人民政府水行政主管部门或者水行政主管部门会同有关部门依照下列标准，报请县级以上人民政府划定管理范围和保护范围，并设立标志：
(一)防洪、防涝的堤防、间堤背水坡脚向外水平延伸30至50米(经过城镇的堤段不得少于10米)为管理范围。保护范围视堤防重要程度、堤基土质条件划定。
(二)水库库区设计洪水位线以下(包括库内岛屿)，大坝背水坡脚向外水平延伸30至200米，大坝两端山坡自开挖线起顺坡向外延伸50至100米(到达分水岭不足50米的至分水岭上)，溢洪道两端自山坡开挖线起顺坡向外延伸10至20米为管理范围。库区管理范围边缘向外延伸20至100米为保护范围；大坝、溢洪道保护范围根据坝型、坝高及坝基情况划定。
(三)船闸上下游航道护岸末端、水闸上下游翼墙末端以内为管理范围，管理范围边缘向外延伸50至200米为保护范围。
(四)引水工程、水轮泵站、水力发电站的拦河坝两端向外延伸50至200米，河床、河堤护砌线末端向上下游各延伸500米为保护范围。
(五)水力发电站厂房、机电排灌站枢纽建筑物周边向外延伸20至100米，进出水渠(管)道自拦污栅向外延伸100至500米水面为保护范围。
(六)渠道自两边渠堤外坡脚或者开挖线向外延伸1至5米，渠系建筑物周边2至10米为保护范围。
(七)其他水工程由县级以上人民政府结合实际情况，参照上述标准划定管理范围和保护范围。
国家所有以外的水工程管理范围和保护范围，可以参照前款第(一)项至第(六)项规定，由有管辖权的人民政府结合实际情况划定。
城市规划区内水工程管理范围和保护范围的划定，应当与城市总体规划相协调。
数量下限 · 「不得少于10米」
-/
def check_85db4955626b_16 := floorMet 10
theorem rule_85db4955626b_16 (actual : Nat) : check_85db4955626b_16 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_85db4955626b_16 9, check_85db4955626b_16 10, check_85db4955626b_16 11) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文
第十三条　报刊、广播、电视等媒体单位以及从事互联网、移动通讯、公共显示屏等信息服务的单位应当加强禁毒知识宣传和新闻报道，根据禁毒工作需要，免费刊登、播放禁毒公益广告和禁毒节目，每年开展公益性禁毒宣传不少于三次。
数量下限 · 「不少于三次」
-/
def check_796b1feae33f_13 := floorMet 3
theorem rule_796b1feae33f_13 (actual : Nat) : check_796b1feae33f_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_796b1feae33f_13 2, check_796b1feae33f_13 3, check_796b1feae33f_13 4) = (false, true, true) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第十一条　连续驾驶机动车达到四小时的，应当停车休息，休息时间不得少于二十分钟。驾驶危险货物道路运输车辆、班线客车、包车客车、旅游客车或者校车，在二十四小时内累计驾驶时间不得超过八小时，晚十时至次日晨六时连续驾驶时间不得超过两小时。除接驳运输外，长途客运车辆凌晨二时至五时不得载客运行。
危险货物道路运输车辆在高速公路行驶速度不得超过每小时八十公里，在其他道路上行驶速度不得超过每小时六十公里，大中型载客汽车晚十时至次日晨六时在高速公路行驶速度不得超过每小时八十公里。道路限速标志、标线标明的速度低于上述规定速度的，危险货物道路运输车辆、大中型载客汽车行驶速度不得高于限速标志、标线标明的速度。
数量上限 · 「不得超过八小时」
-/
def check_bd2f37a387fe_11 := ceilingMet 8
theorem rule_bd2f37a387fe_11 (actual : Nat) : check_bd2f37a387fe_11 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_bd2f37a387fe_11 7, check_bd2f37a387fe_11 8, check_bd2f37a387fe_11 9) = (true, true, false) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第二十八条　驾驶机动车时不得有使用耳机、耳塞收听广播以及查阅通讯信息等妨碍安全驾驶的行为；不得使用干扰交通技术监控设备的装置；按规定安装行驶记录仪的，不得更改、毁损行驶记录仪的资料。
机动车驾驶人不得允许未满十二周岁的未成年人乘坐副驾驶座位。
未满周岁 · 「未满十二周岁」
-/
def check_bd2f37a387fe_28 := younger 12
theorem rule_bd2f37a387fe_28 (actual : Nat) : check_bd2f37a387fe_28 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_bd2f37a387fe_28 11, check_bd2f37a387fe_28 12, check_bd2f37a387fe_28 13) = (true, false, false) := by decide

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文
第二十九条　互联网上网服务营业场所违反本办法第十三条第一款规定，接纳未成年人进入营业场所，或者未依法设置未成年人禁止进入标志的，由文化和旅游行政部门给予警告，可以并处一万五千元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以下罚款；情节严重的，责令停业整顿，直至依法吊销网络文化经营许可证，并由市场监督管理行政部门依法吊销营业执照。营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的场所违反本办法第十三条第一、二款规定的，由文化和旅游行政部门或者有关行政部门责令改正、给予警告、责令停业整顿、没收违法所得；违法所得二千五百元以上的，并处违法所得二倍以上四倍以下罚款；没有违法所得或者违法所得不足二千五百元的，并处二千五百元以上一万元以下罚款；对直接负责的主管人员和其他直接责任人员处一千元以下罚款；情节严重的，由市场监督管理行政部门依法吊销营业执照。
倍数罚款 · 「二倍以上四倍以下罚款」
-/
def check_edab4d55ca21_29 := scaledBand 2 4
theorem rule_edab4d55ca21_29 (base paid : Nat) :
    check_edab4d55ca21_29 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_edab4d55ca21_29 101 201, check_edab4d55ca21_29 101 202, check_edab4d55ca21_29 101 404, check_edab4d55ca21_29 101 405, check_edab4d55ca21_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文
第三十五条　被审计单位违反国家财政、财务收支规定的行为，由审计机关在法定职权范围内责令改正，通报批评，给予警告；依照《中华人民共和国审计法实施条例》的有关规定对违法取得的资产作出处理；有违法所得的，处违法所得一倍以上五倍以下的罚款；没有违法所得的，处五万元以下的罚款。
法律、行政法规对违反国家财政、财务收支规定的行为另有处罚规定的，从其规定。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_eea4adf1c38c_35 := scaledBand 1 5
theorem rule_eea4adf1c38c_35 (base paid : Nat) :
    check_eea4adf1c38c_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_eea4adf1c38c_35 101 100, check_eea4adf1c38c_35 101 101, check_eea4adf1c38c_35 101 505, check_eea4adf1c38c_35 101 506, check_eea4adf1c38c_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第三十九条　违反本条例第四条第二款规定，勘察、设计、工程监理、检验检测、施工等单位的执业人员，同时在两个或者两个以上单位执业的，由县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下罚款；情节严重的，可以责令停止执业或者吊销资格证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c7d028f60503_39 := scaledBand 2 5
theorem rule_c7d028f60503_39 (base paid : Nat) :
    check_c7d028f60503_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c7d028f60503_39 101 201, check_c7d028f60503_39 101 202, check_c7d028f60503_39 101 505, check_c7d028f60503_39 101 506, check_c7d028f60503_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第四十二条　违反本条例第十八条第一款规定，检验检测单位未取得国家规定的资质从事建设工程检验检测活动的，由省人民政府建设行政主管部门或者交通、水利等行政主管部门予以取缔，没收违法所得，处违法所得一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_c7d028f60503_42 := scaledBand 1 2
theorem rule_c7d028f60503_42 (base paid : Nat) :
    check_c7d028f60503_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c7d028f60503_42 101 100, check_c7d028f60503_42 101 101, check_c7d028f60503_42 101 202, check_c7d028f60503_42 101 203, check_c7d028f60503_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文
第十二条　每年12月31日前年满18周岁的男性公民，应当在当年的9月30日前，按照县（市、区）人民政府兵役机关的通知，持本人身份证、学历证明到兵役登记站进行兵役登记。办理兵役登记手续时应当如实填写本人情况，不得隐瞒或者弄虚作假。适龄男性公民因特殊情况不能到兵役登记站登记的，可以书面委托其亲属或者所在单位代为登记。
乡镇人民政府、街道办事处和设有人民武装部的企业事业单位应当将登记人数与公安派出所及有关单位提供的适龄男性公民的名单进行核实，发现有未登记的，应当及时督促其登记。
年满周岁 · 「年满18周岁」
-/
def check_aee67845f267_12 := floorMet 18
theorem rule_aee67845f267_12 (actual : Nat) : check_aee67845f267_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_aee67845f267_12 17, check_aee67845f267_12 18, check_aee67845f267_12 19) = (false, true, true) := by decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文
第三十七条　博物馆、纪念馆的文物陈列品禁止拍摄的，应当有标志说明。
对文物保护单位进行电影电视拍摄，拍摄单位应当提前十五日向文物所在地文物行政部门提出申请。拍摄时，不得用文物作道具。申请拍摄文物的单位应当采取必要措施确保文物安全，并按照有关规定支付费用。
新闻单位因采访需要拍摄考古发掘现场的，应当经省文物行政部门批准，专题类、直播类拍摄活动应当由省文物行政部门报国务院文物行政部门批准。
提前量 · 「提前十五日」
-/
def check_62f449e0197c_37 := leadDifference 15
theorem rule_62f449e0197c_37 (actual : Nat) : check_62f449e0197c_37 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_62f449e0197c_37 14, check_62f449e0197c_37 15, check_62f449e0197c_37 16) = (-1, 0, 1) := by decide

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文
第八条　需要临时使用林地的，应当经县级以上人民政府林业主管部门按照省人民政府林业主管部门规定的权限批准；临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物。
临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过二年」
-/
def check_fd04f3864540_8 := ceilingMet 2
theorem rule_fd04f3864540_8 (actual : Nat) : check_fd04f3864540_8 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_fd04f3864540_8 1, check_fd04f3864540_8 2, check_fd04f3864540_8 3) = (true, true, false) := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文
第二十三条　违反本条例第十一条、第十四条规定，食用林产品生产企业和农民专业合作经济组织未按规定建立和保存生产记录，林产品生产、加工企业和农民专业合作经济组织出售的林产品未按规定包装、标识的，由县级以上人民政府林业行政主管部门责令限期改正；逾期不改正的，可处以二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_476285bee129_23 := ceilingMet 200000
theorem rule_476285bee129_23 (actual : Nat) : check_476285bee129_23 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_476285bee129_23 199999, check_476285bee129_23 200000, check_476285bee129_23 200001) = (true, true, false) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第三十五条　违反本条例第二十九条规定的，由县级以上人民政府林业主管部门责令改正，有违法所得的没收违法所得；造成森林风景资源破坏的，限期进行生态修复，并处生态修复所需费用二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_38973eedc423_35 := scaledBand 2 5
theorem rule_38973eedc423_35 (base paid : Nat) :
    check_38973eedc423_35 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_38973eedc423_35 101 201, check_38973eedc423_35 101 202, check_38973eedc423_35 101 505, check_38973eedc423_35 101 506, check_38973eedc423_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文
第二十九条　违反本条例第七条第一款规定，侵占、损毁、拆除、擅自移动监测预报站点的监测设施，或者以其他方式妨害监测设施正常运行的，由县级以上人民政府农业农村主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_3b05063f65c1_29 := ceilingMet 5000000
theorem rule_3b05063f65c1_29 (actual : Nat) : check_3b05063f65c1_29 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_3b05063f65c1_29 4999999, check_3b05063f65c1_29 5000000, check_3b05063f65c1_29 5000001) = (true, true, false) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文
第三十八条　违反本条例第十五条规定，破坏野生动物栖息环境的，责令停止违法行为，限期恢复原状，处恢复原状所需费用三倍以下的罚款。非法猎捕野生动物的，没收猎捕工具和违法所得；有猎获物的，没收猎获物，处相当于猎获物价值八倍以下的罚款；没有猎获物的，处二千元以下的罚款。非法经营和运输野生动物的，没收实物和违法所得，并处相当于实物价值十倍以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_74947b0dd3d5_38 := ceilingMet 200000
theorem rule_74947b0dd3d5_38 (actual : Nat) : check_74947b0dd3d5_38 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_74947b0dd3d5_38 199999, check_74947b0dd3d5_38 200000, check_74947b0dd3d5_38 200001) = (true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第二十一条　河道采砂许可证由省人民政府水行政主管部门统一式样，由设区的市、自治州人民政府水行政主管部门统一印制，由实施许可的县级人民政府水行政主管部门发放。
河道采砂许可证内容包括许可证号、有效期、发证机关名称、发证日期，河道砂石开采权人名称，采砂船舶（机具）名称、检验证书登记号、采砂主机功率，许可河段、范围、控制开采量，最低控制开采高程以及作业方式、弃料处理方式等有关事项。
河道采砂许可证应当放置或者附着于采砂船舶（机具）的显著位置。
河道采砂许可证的有效期限不得超过一年。河道采砂许可证有效期届满，可以按照本条例规定继续申请办理河道采砂许可证；没有继续申请办理的，发证机关应当收回或者注销河道采砂许可证。
数量上限 · 「不得超过一年」
-/
def check_21f949f58c39_21 := ceilingMet 1
theorem rule_21f949f58c39_21 (actual : Nat) : check_21f949f58c39_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_21f949f58c39_21 0, check_21f949f58c39_21 1, check_21f949f58c39_21 2) = (true, true, false) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第六十二条　经营者有下列情形之一，除承担相应的民事责任外，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由履行市场监督管理职责的部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上十倍以下的罚款，没有违法所得的，处以五十万元以下的罚款；情节严重的，责令停业整顿、吊销营业执照：
（一）销售的商品掺杂、掺假、以次充好、以假充真，或者以不合格商品冒充合格商品，或者将残次品、等外品等瑕疵商品冒充合格商品的；
（二）销售的商品是国家明令淘汰，或者过期、失效、变质、受污染的；
（三）销售的商品假冒他人注册商标、产地、企业名称或者地址，或者伪造、冒用认证等质量标志，或者将组装产品冒充原装产品、非进口商品冒充进口商品的；
（四）销售的商品应当检验、检疫而未经检验、检疫，或者经检验、检疫不合格，或者伪造检验、检疫结果的；
（五）以虚假的广告、商品说明、商品标准、实物样品、现场演示等方式诱导销售商品或者提供服务的。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_9719d3949c56_62 := scaledBand 1 10
theorem rule_9719d3949c56_62 (base paid : Nat) :
    check_9719d3949c56_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_9719d3949c56_62 101 100, check_9719d3949c56_62 101 101, check_9719d3949c56_62 101 1010, check_9719d3949c56_62 101 1011, check_9719d3949c56_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第七十四条　违反本条例第六十一条规定，湘江航道上航行的船舶超过航道等级限制或者船舶吃水高于航道实际水深使用航道的，航道管理机构应当责令停止航行，限期改正；逾期不改正的，由航道管理机构暂扣船舶，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_e44140fc931c_74 := ceilingMet 1000000
theorem rule_e44140fc931c_74 (actual : Nat) : check_e44140fc931c_74 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e44140fc931c_74 999999, check_e44140fc931c_74 1000000, check_e44140fc931c_74 1000001) = (true, true, false) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第十七条　燃气企业、燃气销售网点应当遵守下列规定：
（一）燃气的质量和瓶装燃气的充装量、残液量符合国家标准，并保证持续稳定安全供气；
（二）因燃气设施计划检修或者用户违法用气等原因需要中断供气时，提前二日发出公告或者通知用户；因紧急事故等原因停止供气时，应当及时抢修，同时发出公告或者通知用户，并报告燃气主管部门；
（三）执行国家燃气设施运行、维护、抢修等安全技术规程，按照国家有关规范和标准定期检测、检修、更新燃气设施，保障燃气设施安全运行；
（四）瓶装燃气应当标明充装单位；
（五）不得用槽车直接向气瓶充装燃气，不得倒灌瓶装燃气，不得向未经检验以及检验不合格的或者残液量超过规定标准的气瓶充装燃气，不得将漏气气瓶运出储灌站或者销售网点；
（六）不得违法向用户收取费用；
（七）指导、督促用户安全使用燃气，告知报修电话。
提前量 · 「提前二日」
-/
def check_f34796336f02_17 := leadDifference 2
theorem rule_f34796336f02_17 (actual : Nat) : check_f34796336f02_17 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_f34796336f02_17 1, check_f34796336f02_17 2, check_f34796336f02_17 3) = (-1, 0, 1) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第二十二条　燃气器具安装维修企业应当遵守下列规定：
（一）在约定的时间内亮证为用户提供安装、维修服务；
（二）安装必须符合国家有关规定，管道燃气燃烧器具安装后向管道燃气企业申请验收，安装不合格的，免费重新安装；
（三）设定不低于一年的安装保修期；
（四）不得擅自改装、拆迁管道燃气设施；
（五）作业前向用户出示收费标准。
数量下限 · 「不低于一年」
-/
def check_f34796336f02_22 := floorMet 1
theorem rule_f34796336f02_22 (actual : Nat) : check_f34796336f02_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f34796336f02_22 0, check_f34796336f02_22 1, check_f34796336f02_22 2) = (false, true, true) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第三十三条　燃气用户违反本条例规定，有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自安装、改装、拆迁管道燃气设施或者改换气瓶检验标记的；
（二）倒灌瓶装燃气的；
（三）擅自倾倒瓶装燃气残液的；
（四）进行危害燃气设施安全的装饰装修等活动的。
盗用燃气的，依照有关治安管理处罚的法律规定进行处罚。
罚款上限 · 「十万元以下罚款」
-/
def check_f34796336f02_33 := ceilingMet 10000000
theorem rule_f34796336f02_33 (actual : Nat) : check_f34796336f02_33 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f34796336f02_33 9999999, check_f34796336f02_33 10000000, check_f34796336f02_33 10000001) = (true, true, false) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第十四条　首次业主大会会议筹备组负责下列工作：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）起草业主大会议事规则、管理规约、业主委员会选举办法、业主委员会工作规则；
（三）确认业主身份、人数及业主投票权数；
（四）组织业主推选业主委员会委员候选人；
（五）确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
筹备组应当在首次业主大会会议召开十五日前公示会议通知、业主及投票权数确认情况、业主委员会委员候选人情况、业主大会会议表决规则以及前款第二项规定的材料文本，公示时间不得少于七日。业主对公示内容有异议的，筹备组应当复核或者修改，并书面告知异议人。
筹备组应当自成立之日起三个月内组织召开首次业主大会会议。筹备组在业主委员会成立后即自行解散。
数量下限 · 「不得少于七日」
-/
def check_f6cb45b649f8_14 := floorMet 7
theorem rule_f6cb45b649f8_14 (actual : Nat) : check_f6cb45b649f8_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_f6cb45b649f8_14 6, check_f6cb45b649f8_14 7, check_f6cb45b649f8_14 8) = (false, true, true) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十一条　业主委员会应当建立信息公开制度，及时公示下列信息：
（一）业主大会议事规则、管理规约；
（二）业主大会和业主委员会决定；
（三）物业服务合同；
（四）经业主大会决定占用业主共有的道路或者其他场地设置的机动车停车位及其处分情况；
（五）专项维修资金的筹集、使用情况；
（六）物业共用部位、共用设施设备的经营收益及其分配与使用详细情况；
（七）业主大会、业主委员会的工作经费和业主委员会委员工作津贴详细情况；
（八）其他应当向业主、物业使用人公开的情况和资料。
前款第一、二、三、四项规定的事项应当持续公示；第五、六、七项规定的事项，业主委员会应当于每年三月底前公布上一年度的信息，公示期不少于三十日。
业主、物业使用人有权查询、复制本条第一款规定的信息及相关原始资料并依法实施监督，业主委员会、物业服务企业等应当予以配合。
数量下限 · 「不少于三十日」
-/
def check_f6cb45b649f8_21 := floorMet 30
theorem rule_f6cb45b649f8_21 (actual : Nat) : check_f6cb45b649f8_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f6cb45b649f8_21 29, check_f6cb45b649f8_21 30, check_f6cb45b649f8_21 31) = (false, true, true) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四十六条　物业服务企业退出物业项目时，尚未选聘新物业服务企业的，业主委员会可以申请街道办事处或乡镇人民政府进行应急管理；尚未成立业主大会的，十名以上业主可以联名申请街道办事处或乡镇人民政府进行应急管理。街道办事处或乡镇人民政府应当指导、督促居（村）民委员会组织不超过一年的基本保洁、秩序维护等服务，费用由全体业主共同承担。
数量上限 · 「不超过一年」
-/
def check_f6cb45b649f8_46 := ceilingMet 1
theorem rule_f6cb45b649f8_46 (actual : Nat) : check_f6cb45b649f8_46 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f6cb45b649f8_46 0, check_f6cb45b649f8_46 1, check_f6cb45b649f8_46 2) = (true, true, false) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第五十六条　业主大会可以在管理规约和议事规则中约定对专项维修资金使用采取异议表决方式投票表决。
采取异议方式投票表决的，业主大会应当在表决期限届满后将初步表决结果予以公示，并规定不少于十五日的催告期。未提出反对意见的业主在催告期内提出反对意见的，计入反对票总数；最终表决结果以催告期届满时的票数为准。
异议方式投票表决的全部资料应当保存三年以上，业主可以查询、复制相关原始资料，并依法实施监督。
数量下限 · 「不少于十五日」
-/
def check_f6cb45b649f8_56 := floorMet 15
theorem rule_f6cb45b649f8_56 (actual : Nat) : check_f6cb45b649f8_56 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f6cb45b649f8_56 14, check_f6cb45b649f8_56 15, check_f6cb45b649f8_56 16) = (false, true, true) := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文
第十三条　生猪屠宰场所发现有下列情形之一的，应当在县级人民政府农业农村主管部门监督下，按照国家有关规定进行无害化处理或者委托进行无害化处理：
（一）屠宰前确认为国家规定的病害活猪、病死或者死因不明的生猪；
（二）屠宰过程中经检疫或者肉品品质检验确认为不可食用的生猪产品；
（三）国家规定的其他应当进行无害化处理的生猪以及生猪产品。
无害化处理记录保存期限不得少于二年。
生猪屠宰场所对病害生猪以及生猪产品进行无害化处理的费用和损失，由县级以上人民政府结合本地实际给予适当补贴。
数量下限 · 「不得少于二年」
-/
def check_05bbd60d7081_13 := floorMet 2
theorem rule_05bbd60d7081_13 (actual : Nat) : check_05bbd60d7081_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_05bbd60d7081_13 1, check_05bbd60d7081_13 2, check_05bbd60d7081_13 3) = (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第二十二条　禁止非法出售、收购电力设施废旧器材。
出售电力设施废旧器材的单位和个人，应当出具单位证明或者出售人有效证件。
收购废旧电力设施器材的单位应当按照国家规定向所在地县级公安机关备案。收购废旧电力设施器材应当建立收购台账，如实登记出售单位名称、住所及经办人或者出售个人姓名、身份证件号码、住址以及废旧电力设施器材的来源、规格、数量和去向等内容；发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时，应当立即报告公安机关。收购台账的保存期不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_bde946273f03_22 := floorMet 2
theorem rule_bde946273f03_22 (actual : Nat) : check_bde946273f03_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bde946273f03_22 1, check_bde946273f03_22 2, check_bde946273f03_22 3) = (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第三十五条　供电企业查电人员进行用电检查时，不得少于两人，并出示工作证件，检查完后制作用电检查记录。用户应当提供便利。
供电企业查电人员在检查时发现窃电行为的，应当予以制止，必要时向电力行政主管部门报告。
供电企业查电人员可以通过录像、摄影、现场保存窃电装置等方式保存窃电的证据。
数量下限 · 「不得少于两人」
-/
def check_bde946273f03_35 := floorMet 2
theorem rule_bde946273f03_35 (actual : Nat) : check_bde946273f03_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bde946273f03_35 1, check_bde946273f03_35 2, check_bde946273f03_35 3) = (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第四十四条　违反本条例第三十二条规定窃电的，由电力行政主管部门责令停止违法行为、追缴电费，并处应交电费一倍以上五倍以下罚款；因窃电造成电力设施损坏或者他人损害的，窃电用户应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_bde946273f03_44 := scaledBand 1 5
theorem rule_bde946273f03_44 (base paid : Nat) :
    check_bde946273f03_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_bde946273f03_44 101 100, check_bde946273f03_44 101 101, check_bde946273f03_44 101 505, check_bde946273f03_44 101 506, check_bde946273f03_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第十三条　矿产资源勘查许可证有效期限最长为三年，探矿权人需要延长勘查工作期限的，应当在勘查许可证有效期届满三十日前申请延续登记。
探矿权人因故撤销勘查项目或者已完成勘查工作或者勘查许可证有效期满不申请延续的，应当在勘查许可证有效期内向登记管理机关报告，办理注销登记手续。
数量上限 · 「最长为三年」
-/
def check_f909db27834b_13 := ceilingMet 3
theorem rule_f909db27834b_13 (actual : Nat) : check_f909db27834b_13 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f909db27834b_13 2, check_f909db27834b_13 3, check_f909db27834b_13 4) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第二十二条　采矿许可证有效期限按矿山建设规模确定：大型矿山的，不得超过三十年；中型矿山的，不得超过二十年；小型矿山的，不得超过十年。
采矿许可证期满，采矿权人需要延续采矿的，应当在采矿许可证有效期届满三十日前到原发证机关办理采矿许可证延续登记手续。
数量上限 · 「不得超过三十年」
-/
def check_f909db27834b_22 := ceilingMet 30
theorem rule_f909db27834b_22 (actual : Nat) : check_f909db27834b_22 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_f909db27834b_22 29, check_f909db27834b_22 30, check_f909db27834b_22 31) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第三十五条　违反本条例规定，未取得勘查许可证擅自进行勘查工作的，超越批准的勘查区块范围进行勘查工作的，责令停止违法行为，予以警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_f909db27834b_35 := ceilingMet 10000000
theorem rule_f909db27834b_35 (actual : Nat) : check_f909db27834b_35 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f909db27834b_35 9999999, check_f909db27834b_35 10000000, check_f909db27834b_35 10000001) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第三十六条　违反本条例规定，未取得采矿许可证擅自采矿的，擅自进入他人依法设立的矿区范围内采矿的，责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处二十万元以下的罚款。
罚款上限 · 「二十万元以下的罚款」
-/
def check_f909db27834b_36 := ceilingMet 20000000
theorem rule_f909db27834b_36 (actual : Nat) : check_f909db27834b_36 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_f909db27834b_36 19999999, check_f909db27834b_36 20000000, check_f909db27834b_36 20000001) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第三十七条　违反本条例规定，超越批准的矿区范围采矿的，责令退回本矿区范围内开采、赔偿损失，没收越界开采的矿产品和违法所得，可以并处十万元以下的罚款；拒不退回本矿区范围内开采，造成矿产资源破坏的，吊销采矿许可证。
罚款上限 · 「十万元以下的罚款」
-/
def check_f909db27834b_37 := ceilingMet 10000000
theorem rule_f909db27834b_37 (actual : Nat) : check_f909db27834b_37 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f909db27834b_37 9999999, check_f909db27834b_37 10000000, check_f909db27834b_37 10000001) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第三十八条　违反本条例规定，买卖、出租或者以其他形式转让矿产资源的，没收违法所得，处违法所得一倍以下的罚款。
违反本条例规定，未经审批管理机关批准，擅自转让探矿权、采矿权的，责令改正，没收违法所得，处十万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
罚款上限 · 「十万元以下的罚款」
-/
def check_f909db27834b_38 := ceilingMet 10000000
theorem rule_f909db27834b_38 (actual : Nat) : check_f909db27834b_38 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f909db27834b_38 9999999, check_f909db27834b_38 10000000, check_f909db27834b_38 10000001) = (true, true, false) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第四十条　不依照本条例规定提交年度报告、拒绝接受监督检查或者弄虚作假的，责令停止违法行为，予以警告，可以并处五万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
罚款上限 · 「五万元以下的罚款」
-/
def check_f909db27834b_40 := ceilingMet 5000000
theorem rule_f909db27834b_40 (actual : Nat) : check_f909db27834b_40 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f909db27834b_40 4999999, check_f909db27834b_40 5000000, check_f909db27834b_40 5000001) = (true, true, false) := by decide

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文
第十四条　本省探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。在不损害国家安全、国家利益和重大社会公共利益的情况下，单位可以将职务科技成果所有权或者长期使用权赋予职务科技成果完成人或者团队。赋予职务科技成果完成人或者团队职务科技成果所有权的，单位与职务科技成果完成人或者团队可以约定共同共有或者按份共有。高等学校、科学技术研究开发机构约定按份共有的，职务科技成果完成人或者团队持有的份额不低于百分之七十；赋予职务科技成果完成人或者团队长期使用权的，许可使用期限不少于十年。国有企业按照企业规定对职务科技成果完成人或者团队给予股权奖励或者其他激励。
对于同一职务科技成果，科学技术人员获得职务科技成果所有权或者长期使用权的，其单位可以不再给予职务科技成果转化收益及相关奖励。
高等学校、科学技术研究开发机构将职务科技成果转让、许可他人实施的，职务科技成果完成人或者团队可以从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；利用职务科技成果作价投资的，可以从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；将职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。高等学校、科学技术研究开发机构可以给予科技成果转化中介服务人员、管理人员和其他从事科技成果转化人员奖励和报酬，具体比例由双方约定。
利用财政性资金设立的高等学校、科学技术研究开发机构及其所属具有独立法人资格的单位正职领导被赋予职务科技成果所有权或者长期使用权的，可以通过转让、许可等方式实施转化，获得奖励和报酬，但不得作价投资入股；其他科学技术人员被赋予职务科技成果所有权或者长期使用权的，可以依法通过自主实施、转让、许可或者作价投资入股等方式实施转化。
数量下限 · 「不少于十年」
-/
def check_93489db5f353_14 := floorMet 10
theorem rule_93489db5f353_14 (actual : Nat) : check_93489db5f353_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_93489db5f353_14 9, check_93489db5f353_14 10, check_93489db5f353_14 11) = (false, true, true) := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文
第十四条　红色资源保护和利用联席会议专家咨询委员会按照认定标准和程序进行评审，拟订列入红色资源名录的建议名单。红色资源中涉及的文物、档案、历史建筑、烈士纪念设施和非物质文化遗产已经被确定为国家级和省级的，直接列入省级红色资源名录的建议名单；被确定为市、县级的，分别直接列入市、县级红色资源名录的建议名单。建议名单应当向社会公示，征求公众意见，公示时间不得少于三十日。
红色资源保护和利用联席会议根据专家评审意见和公示结果，并依据国家有关规定，提出列入红色资源名录的名单，由同级人民政府公布。
数量下限 · 「不得少于三十日」
-/
def check_01b09441d620_14 := floorMet 30
theorem rule_01b09441d620_14 (actual : Nat) : check_01b09441d620_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_01b09441d620_14 29, check_01b09441d620_14 30, check_01b09441d620_14 31) = (false, true, true) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文
第三十二条　违反本条例第二十七条第二款规定的，由县级以上人民政府农业行政主管部门责令恢复原状，可以处一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「一千元以下的罚款」
-/
def check_76716ab7445e_32 := ceilingMet 100000
theorem rule_76716ab7445e_32 (actual : Nat) : check_76716ab7445e_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_76716ab7445e_32 99999, check_76716ab7445e_32 100000, check_76716ab7445e_32 100001) = (true, true, false) := by decide

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文
第三十五条　职业学校、职业培训机构开展校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入用于改善办学条件；扣除必要成本外的净收入，可以按照不超过百分之六十的比例提取资金作为绩效工资来源，并相应调整单位绩效工资总额。
比例上限 · 「不超过百分之六十」
-/
def check_387dd6040a52_35 := fractionMax 60 100
theorem rule_387dd6040a52_35 (total part : Nat) :
    check_387dd6040a52_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 60 * total = 0 :=
  fraction_max_excess 60 100 total part
example : (check_387dd6040a52_35 100 59, check_387dd6040a52_35 100 60, check_387dd6040a52_35 100 61, check_387dd6040a52_35 0 0, check_387dd6040a52_35 100 101) =
    (true, true, false, false, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第十二条　职工代表一般以班组、科室、工段为选举单位，由职工直接选举产生。选举应当有选举单位三分之二以上职工参加方为有效。职工代表候选人获得选举单位全体职工过半数赞成票方可当选。
规模较大单位的职工代表，也可以由分厂、子公司、分公司、车间的职工代表大会选举产生。
具体选举办法由企业、事业单位根据本条例以及其他法律法规的规定制定。
过半数 · 「过半数」
-/
def check_ea90f1dccf19_12 := moreThanHalf
theorem rule_ea90f1dccf19_12 (total yes : Nat) :
    check_ea90f1dccf19_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea90f1dccf19_12 6 3, check_ea90f1dccf19_12 6 4, check_ea90f1dccf19_12 5 3, check_ea90f1dccf19_12 5 6, check_ea90f1dccf19_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第十四条　职工代表中一线职工的比例应当不低于百分之五十，中层以上管理人员一般不超过百分之二十。
职工代表大会中女代表的比例应当与女职工比例相适应。
比例下限 · 「不低于百分之五十」
-/
def check_ea90f1dccf19_14 := fractionMin 50 100
theorem rule_ea90f1dccf19_14 (total part : Nat) :
    check_ea90f1dccf19_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_ea90f1dccf19_14 100 49, check_ea90f1dccf19_14 100 50, check_ea90f1dccf19_14 100 51, check_ea90f1dccf19_14 0 0, check_ea90f1dccf19_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第十八条　罢免职工代表，应当由原选举单位五分之一以上的职工提出，经原选举单位全体职工无记名投票过半数赞成票通过。
过半数 · 「过半数」
-/
def check_ea90f1dccf19_18 := moreThanHalf
theorem rule_ea90f1dccf19_18 (total yes : Nat) :
    check_ea90f1dccf19_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea90f1dccf19_18 6 3, check_ea90f1dccf19_18 6 4, check_ea90f1dccf19_18 5 3, check_ea90f1dccf19_18 5 6, check_ea90f1dccf19_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十条　不足五十人的企业、事业单位，应当建立职工大会制度；五十人以上不足一百人的，应当建立职工大会制度或者职工代表大会制度；一百人以上的，应当建立职工代表大会制度。
五十人以上不足一百人且建立职工代表大会制度的企业、事业单位，职工代表人数应当不少于二十人；一百人以上不足二百人的，职工代表人数应当不少于三十人；二百人以上不足一千人的，职工代表按职工人数的百分之十至百分之二十确定，但不少于四十人；一千人以上的，职工代表人数按职工人数的百分之五至百分之十确定，但不超过五百人。
数量下限 · 「不少于二十人」
-/
def check_ea90f1dccf19_20 := floorMet 20
theorem rule_ea90f1dccf19_20 (actual : Nat) : check_ea90f1dccf19_20 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ea90f1dccf19_20 19, check_ea90f1dccf19_20 20, check_ea90f1dccf19_20 21) = (false, true, true) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十二条　职工代表大会每届任期三年或者五年，具体任期由职工代表大会根据本单位的实际情况确定。职工代表大会每
年至少召开一次会议。
职工代表大会闭会期间，经本单位法定代表人、工会委员会或者三分之一以上职工代表提议，可以召开职工代表大会临时会议。
职工代表大会如遇企业停产整顿等特殊情况，报经上一级工会委员会同意，可以提前或者延期换届，但延期期限最长不超过二年。
数量上限 · 「不超过二年」
-/
def check_ea90f1dccf19_22 := ceilingMet 2
theorem rule_ea90f1dccf19_22 (actual : Nat) : check_ea90f1dccf19_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ea90f1dccf19_22 1, check_ea90f1dccf19_22 2, check_ea90f1dccf19_22 3) = (true, true, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十三条　职工代表大会由主席团主持会议。主席团成员从职工代表中选举产生。职工代表不足二百人的，主席团成员为职工代表人数的百分之十左右，但不少于五人；职工代表二百人以上的，主席团成员为职工代表人数的百分之八左右。主席团成员人数一般应为单数，其中中层以上管理人员不得超过半数。
数量下限 · 「不少于五人」
-/
def check_ea90f1dccf19_23 := floorMet 5
theorem rule_ea90f1dccf19_23 (actual : Nat) : check_ea90f1dccf19_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ea90f1dccf19_23 4, check_ea90f1dccf19_23 5, check_ea90f1dccf19_23 6) = (false, true, true) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十四条　职工代表大会应当有三分之二以上的职工代表出席，方可召开。职工代表大会的选举、表决事项，获得本单位全体职工代表过半数赞成票方可通过。
选举和通过涉及职工切身利益的重大事项时，应当采用无记名投票方式进行表决。
过半数 · 「过半数」
-/
def check_ea90f1dccf19_24 := moreThanHalf
theorem rule_ea90f1dccf19_24 (total yes : Nat) :
    check_ea90f1dccf19_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea90f1dccf19_24 6 3, check_ea90f1dccf19_24 6 4, check_ea90f1dccf19_24 5 3, check_ea90f1dccf19_24 5 6, check_ea90f1dccf19_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文
第二十六条　违反本条例规定，有下列行为之一的，由发展和改革、财政、市场监督行政管理部门按照各自职责，责令停止违法行为，限期将违法所得清退原交费者，无法退还的予以没收；对收费单位处以违法所得金额一倍以下的罚款，对直接责任人和主管负责人处以一千元以下的罚款；上级主管部门对直接责任人可以给予行政处分：
（一）自立收费项目或者不按照发展和改革、财政行政管理部门文件规定的标准和范围收费的；
（二）不开具规定的收费票据或者扩大收费票据使用范围收费的；
（三）收费单位合并、分设、改变名称后未报经同级发展和改革、财政行政管理部门批准继续收费的；
（四）收费单位被撤销或者收费项目被取消后不终止收费的。
罚款上限 · 「一千元以下的罚款」
-/
def check_0e36a742b807_26 := ceilingMet 100000
theorem rule_0e36a742b807_26 (actual : Nat) : check_0e36a742b807_26 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_0e36a742b807_26 99999, check_0e36a742b807_26 100000, check_0e36a742b807_26 100001) = (true, true, false) := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文
第十五条　行政执法人员进行执法检查或者查处违法行为时，必须出示行政执法证件，说明执法依据和理由；国务院规定统一着装和佩戴标志的，应当着装和佩戴标志。
依照有关法律、法规、规章的规定需要对物品进行抽样检查的，行政执法人员不得少于两人，抽取的样品不得超过规定数量，不得违反规定重复抽样。
行政执法人员违反前两款规定的，公民、法人和其他组织有权拒绝。
数量下限 · 「不得少于两人」
-/
def check_012111d661a3_15 := floorMet 2
theorem rule_012111d661a3_15 (actual : Nat) : check_012111d661a3_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_012111d661a3_15 1, check_012111d661a3_15 2, check_012111d661a3_15 3) = (false, true, true) := by decide

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文
第十一条　行政执法监督机构开展行政执法监督活动，可以采取下列措施：
（一）要求行政执法机关报告有关行政执法情况；
（二）询问行政执法机关负责人、行政执法人员、行政相对人或者其他有关人员；
（三）查阅、复制、调取行政执法案卷等有关资料；
（四）组织调查、检查、勘验等；
（五）委托符合法定条件的机构进行鉴定、评估、检验、检测等；
（六）召开听证会、座谈会、论证会等；
（七）法律、法规、规章规定的其他措施。
开展现场行政执法监督活动时，行政执法监督人员不得少于两人，并应当主动出示行政执法监督证件。
数量下限 · 「不得少于两人」
-/
def check_2212b37bff8f_11 := floorMet 2
theorem rule_2212b37bff8f_11 (actual : Nat) : check_2212b37bff8f_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2212b37bff8f_11 1, check_2212b37bff8f_11 2, check_2212b37bff8f_11 3) = (false, true, true) := by decide

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文
第十四条　县级以上人民政府财政部门在实施专项检查前应当向被检查单位送达检查通知书。实施检查时，执法人员不得少于两人，并应当出示执法证件。必要时，财政部门可以聘请专门机构或者具有专门知识的人员协助开展检查工作。
财政部门应当在检查工作结束后两个月内作出处理决定并送达被检查单位；情况复杂、不能在规定期限内作出处理决定的，经本单位负责人批准，可以延长一个月。
数量下限 · 「不得少于两人」
-/
def check_08176057a61a_14 := floorMet 2
theorem rule_08176057a61a_14 (actual : Nat) : check_08176057a61a_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_08176057a61a_14 1, check_08176057a61a_14 2, check_08176057a61a_14 3) = (false, true, true) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第二十六条　因工程施工或者通信设施建设等原因可能影响正常通信服务的，通信业务经营者应当提前七十二小时告知相关用户；可能对通信服务造成重大影响的，应当向省通信管理机构报告。
提前量 · 「提前七十二小时」
-/
def check_7fc5fe70fe96_26 := leadDifference 72
theorem rule_7fc5fe70fe96_26 (actual : Nat) : check_7fc5fe70fe96_26 actual = 0 ↔ actual = 72 :=
  lead_exact 72 actual
example : (check_7fc5fe70fe96_26 71, check_7fc5fe70fe96_26 72, check_7fc5fe70fe96_26 73) = (-1, 0, 1) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第二十二条　邮政企业在城市每周的营业时间不少于六天，投递邮件每天至少一次；在乡、镇人民政府所在地每周的营业时间不少于五天，投递邮件每周至少五次；乡镇其他地区每周的营业时间不少于三天，投递邮件每周至少三次；经邮政管理部门认定的交通不便的边远地区，应当定期投递邮件，每周至少一次，并根据需要提高投递频次。
数量下限 · 「不少于六天」
-/
def check_02f218506635_22 := floorMet 6
theorem rule_02f218506635_22 (actual : Nat) : check_02f218506635_22 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_02f218506635_22 5, check_02f218506635_22 6, check_02f218506635_22 7) = (false, true, true) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第四十三条　邮政管理部门依法行使监督检查职责时，被检查单位和个人应当予以配合，如实提供情况和有关资料，不得拒绝、拖延、阻拦；不得隐匿、销毁、转移原始资料。
邮政管理部门进行监督检查时，监督检查人员不得少于二人，并出示执法证件；对监督检查中知悉的国家秘密、商业秘密、个人隐私负有保密义务。
数量下限 · 「不得少于二人」
-/
def check_02f218506635_43 := floorMet 2
theorem rule_02f218506635_43 (actual : Nat) : check_02f218506635_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_02f218506635_43 1, check_02f218506635_43 2, check_02f218506635_43 3) = (false, true, true) := by decide

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文
第二十一条　省人民政府向省人民代表大会常务委员会报告长株潭城市群区域规划的实施情况应当每年至少一次。
数量下限 · 「至少一次」
-/
def check_e14b7212c4f1_21 := floorMet 1
theorem rule_e14b7212c4f1_21 (actual : Nat) : check_e14b7212c4f1_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e14b7212c4f1_21 0, check_e14b7212c4f1_21 1, check_e14b7212c4f1_21 2) = (false, true, true) := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文
第二十五条　违反本条例规定，雷电防护装置检测单位出具虚假检测报告的，由县级以上气象主管机构没收违法所得，可以并处违法所得二倍以上五倍以下罚款；情节严重的，责令停业整顿直至吊销资质证书；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_b42ffe59787e_25 := scaledBand 2 5
theorem rule_b42ffe59787e_25 (base paid : Nat) :
    check_b42ffe59787e_25 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_b42ffe59787e_25 101 201, check_b42ffe59787e_25 101 202, check_b42ffe59787e_25 101 505, check_b42ffe59787e_25 101 506, check_b42ffe59787e_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十五条　小作坊应当进行进货查验，如实记录食品原料、食品添加剂、食品相关产品的名称、规格、数量、生产日期或者生产批号、保质期、进货日期以及供货者名称、地址、联系方式等信息。
小作坊应当建立生产、批发台账，如实记录食品的名称、规格、数量、生产日期或者生产批号、保质期、食品添加剂的使用情况、批发销售日期以及批发购货者名称、地址、联系方式等信息。
小作坊进货查验记录，生产、批发台账以及相关凭证保存期限不得少于产品保质期满后六个月；没有明确产品保质期的，保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_8f5076f2d086_15 := floorMet 2
theorem rule_8f5076f2d086_15 (actual : Nat) : check_8f5076f2d086_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8f5076f2d086_15 1, check_8f5076f2d086_15 2, check_8f5076f2d086_15 3) = (false, true, true) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第二十七条　食品摊贩进货应当索取票据或者相关凭证。票据或者相关凭证保存期限不得少于产品保质期；没有明确产品保质期的，保存期限不得少于三个月。
数量下限 · 「不得少于三个月」
-/
def check_8f5076f2d086_27 := floorMet 3
theorem rule_8f5076f2d086_27 (actual : Nat) : check_8f5076f2d086_27 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8f5076f2d086_27 2, check_8f5076f2d086_27 3, check_8f5076f2d086_27 4) = (false, true, true) := by decide

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文
第十二条　高等院校、科研机构以及企事业单位的科技人员可以采取创办高新技术企业等多种方式，转化高新技术成果。以高新技术成果作价入股创办高新技术企业的，其知识产权所占注册资本的比例由股东约定，但最高不得超过百分之七十。
比例上限 · 「不得超过百分之七十」
-/
def check_416b856e0530_12 := fractionMax 70 100
theorem rule_416b856e0530_12 (total part : Nat) :
    check_416b856e0530_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 70 * total = 0 :=
  fraction_max_excess 70 100 total part
example : (check_416b856e0530_12 100 69, check_416b856e0530_12 100 70, check_416b856e0530_12 100 71, check_416b856e0530_12 0 0, check_416b856e0530_12 100 101) =
    (true, true, false, false, false) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文
第十八条　高速公路建设项目未按照国家规定进行交工验收或者交工验收不合格的，不得通车试运营。试运营期不得超过三年。
高速公路建设项目试运营满两年的，建设单位应当向省、设区的市（自治州）人民政府交通运输主管部门申请竣工验收；竣工验收不合格的，建设单位应当进行整改；整改完成后，重新申请竣工验收。
数量上限 · 「不得超过三年」
-/
def check_d85874de50f2_18 := ceilingMet 3
theorem rule_d85874de50f2_18 (actual : Nat) : check_d85874de50f2_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d85874de50f2_18 2, check_d85874de50f2_18 3, check_d85874de50f2_18 4) = (true, true, false) := by decide

end LocalLaw.Supplement
