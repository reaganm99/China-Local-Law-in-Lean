import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文
第十六条　从事中医医疗活动的人员应当通过中医医师资格考试取得中医医师资格，并进行执业注册。
中医执业医师可以在各级各类医疗机构执业，按照所注册执业范围开展医疗活动。
以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经实践技能和效果考核合格后，可取得中医医师资格；按照考核内容进行执业注册后，可在注册的执业范围内以个人开业的方式或者在医疗机构从事中医医疗活动。实践技能和效果考核由省人民政府中医药主管部门依据国务院中医药主管部门制定的分类考核办法组织进行。
数量下限 · 「至少两名」
-/
def check_b4d0975baf0a_16 := floorMet 2
theorem rule_b4d0975baf0a_16 (actual : Nat) : check_b4d0975baf0a_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b4d0975baf0a_16 1, check_b4d0975baf0a_16 2, check_b4d0975baf0a_16 3) = (false, true, true) := by decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文
第十四条　凡年满六周岁的儿童，其父母或者其他法定监护人必须送其入学接受并完成义务教育。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当持病历等身体状况材料，按照规定提出申请，由当地乡镇人民政府或者县级人民政府教育行政部门批准。延缓入学或者休学的情形消除后，应当继续接受并完成义务教育。
年满周岁 · 「年满六周岁」
-/
def check_ff0a24b463c4_14 := floorMet 6
theorem rule_ff0a24b463c4_14 (actual : Nat) : check_ff0a24b463c4_14 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_ff0a24b463c4_14 5, check_ff0a24b463c4_14 6, check_ff0a24b463c4_14 7) = (false, true, true) := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文
第三条　乡镇人民代表大会会议一般每年举行两次，每次会议会期不少于一天；有选举事项时，会期可以适当延长。
乡镇人民代表大会会议有三分之二以上代表出席，始得举行。经五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会举行会议时，可以设立议案审查委员会、财政预算审查委员会，在主席团领导下开展工作，对议案提出办理意见，对预算草案提出审查意见。
乡镇人民代表大会会议审议各项报告、议案时，乡镇人民政府应当按照要求安排有关负责人到会听取意见，回答询问，会后认真研究处理代表的意见、建议并及时反馈。
数量下限 · 「不少于一天」
-/
def check_520d7301fdcd_3 := floorMet 1
theorem rule_520d7301fdcd_3 (actual : Nat) : check_520d7301fdcd_3 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_520d7301fdcd_3 0, check_520d7301fdcd_3 1, check_520d7301fdcd_3 2) = (false, true, true) := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文
第十条　乡镇人民代表大会召开会议时，选举主席团。主席团成员由七人至十三人组成，代表名额超过一百人的，主席团成员不超过十五人，具体名额由县级人民代表大会常务委员会决定。乡镇人民代表大会主席、副主席为主席团成员。
主席团成员不得担任国家行政机关的职务；如果担任国家行政机关的职务，应当向本级人民代表大会辞去主席团成员的职务。
乡镇人民代表大会闭会期间，主席团会议每三个月至少召开一次，有三分之二以上成员出席始得举行。主席团会议作出的决定，以主席团全体成员的过半数通过。主席团召开会议时，根据需要，可以邀请乡镇人民政府领导人员和有关人员列席。
主席团在本级人民代表大会闭会期间的工作，向本级人民代表大会报告。
数量上限 · 「不超过十五人」
-/
def check_520d7301fdcd_10 := ceilingMet 15
theorem rule_520d7301fdcd_10 (actual : Nat) : check_520d7301fdcd_10 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_520d7301fdcd_10 14, check_520d7301fdcd_10 15, check_520d7301fdcd_10 16) = (true, true, false) := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文
第六条　专门委员会由主任委员、副主任委员若干人和委员若干人组成。专门委员会的组成人员一般不少于十人，并有一定数量的专职组成人员和常务委员会委员。
专门委员会应当配备适当比例的本领域或者相关领域的专业人员和熟悉人民代表大会制度的专门人员。
专门委员会组成人员出缺时应当及时进行增补。
数量下限 · 「不少于十人」
-/
def check_d82efa15a255_6 := floorMet 10
theorem rule_d82efa15a255_6 (actual : Nat) : check_d82efa15a255_6 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d82efa15a255_6 9, check_d82efa15a255_6 10, check_d82efa15a255_6 11) = (false, true, true) := by decide

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文
第八条　被约见的国家机关负责人应当根据代表提出约见的内容做好相关准备，按时参加约见活动，不得拖延、推诿和回避。因特殊原因不能按时参加约见活动的，应当向组织约见活动的人大常委会提出延期举行的申请，并说明情况，但最长延期时间不得超过三十天。
数量上限 · 「不得超过三十天」
-/
def check_72a3a43f4e28_8 := ceilingMet 30
theorem rule_72a3a43f4e28_8 (actual : Nat) : check_72a3a43f4e28_8 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_72a3a43f4e28_8 29, check_72a3a43f4e28_8 30, check_72a3a43f4e28_8 31) = (true, true, false) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第三十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_52bf21deac90_31 := moreThanHalf
theorem rule_52bf21deac90_31 (total yes : Nat) :
    check_52bf21deac90_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52bf21deac90_31 6 3, check_52bf21deac90_31 6 4, check_52bf21deac90_31 5 3, check_52bf21deac90_31 5 6, check_52bf21deac90_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第四十三条　列入常务委员会会议议程的法规案，应当将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公开的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_52bf21deac90_43 := floorMet 30
theorem rule_52bf21deac90_43 (actual : Nat) : check_52bf21deac90_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_52bf21deac90_43 29, check_52bf21deac90_43 30, check_52bf21deac90_43 31) = (false, true, true) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第四十九条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_52bf21deac90_49 := moreThanHalf
theorem rule_52bf21deac90_49 (total yes : Nat) :
    check_52bf21deac90_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52bf21deac90_49 6 3, check_52bf21deac90_49 6 4, check_52bf21deac90_49 5 3, check_52bf21deac90_49 5 6, check_52bf21deac90_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第六十一条　常务委员会对报请批准的地方性法规、自治条例和单行条例，一般经过一次会议审议后，应当作出批准的决议。批准决议由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_52bf21deac90_61 := moreThanHalf
theorem rule_52bf21deac90_61 (total yes : Nat) :
    check_52bf21deac90_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52bf21deac90_61 6 3, check_52bf21deac90_61 6 4, check_52bf21deac90_61 5 3, check_52bf21deac90_61 5 6, check_52bf21deac90_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第六十八条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会的法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_52bf21deac90_68 := moreThanHalf
theorem rule_52bf21deac90_68 (total yes : Nat) :
    check_52bf21deac90_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52bf21deac90_68 6 3, check_52bf21deac90_68 6 4, check_52bf21deac90_68 5 3, check_52bf21deac90_68 5 6, check_52bf21deac90_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文
第六条　常委会会议应当有全体组成人员的过半数出席，才能召开。
过半数 · 「过半数」
-/
def check_38997af1f283_6 := moreThanHalf
theorem rule_38997af1f283_6 (total yes : Nat) :
    check_38997af1f283_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38997af1f283_6 6 3, check_38997af1f283_6 6 4, check_38997af1f283_6 5 3, check_38997af1f283_6 5 6, check_38997af1f283_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文
第二十三条　提案者一般应当于常委会会议召开的三十日前，将拟提请本次会议审议的议案及其有关资料报送常委会有关办事机构。地方性法规案应当提前六十日报送。
提出任免案的机关应当有书面材料介绍被任免人员的基本情况及任免理由。必要时，有关的负责人应当到会回答询问。
未按照规定时间提交议案和报告的，经主任会议决定，不列入本次常委会会议议程。确需列入本次常委会会议议程的，有关机关应当说明情况，由主任会议决定是否列入本次常委会会议议程。
提前量 · 「提前六十日」
-/
def check_38997af1f283_23 := leadDifference 60
theorem rule_38997af1f283_23 (actual : Nat) : check_38997af1f283_23 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_38997af1f283_23 59, check_38997af1f283_23 60, check_38997af1f283_23 61) = (-1, 0, 1) := by decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文
第四十四条　表决的议案由常委会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_38997af1f283_44 := moreThanHalf
theorem rule_38997af1f283_44 (total yes : Nat) :
    check_38997af1f283_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38997af1f283_44 6 3, check_38997af1f283_44 6 4, check_38997af1f283_44 5 3, check_38997af1f283_44 5 6, check_38997af1f283_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文
第六条　省人民代表大会会议应当有三分之二以上的代表出席才能举行。
比例下限 · 「三分之二以上」
-/
def check_84590a6880d3_6 := fractionMin 2 3
theorem rule_84590a6880d3_6 (total part : Nat) :
    check_84590a6880d3_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_84590a6880d3_6 3 1, check_84590a6880d3_6 3 2, check_84590a6880d3_6 3 3, check_84590a6880d3_6 0 0, check_84590a6880d3_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文
第十三条　主席团的主要职责是：
（一）主持省人民代表大会会议；
（二）领导省人民代表大会各专门委员会的工作；
（三）向会议提出议案和决议草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法提出省级国家机关领导人员和组成人员的人选；
（六）主持会议选举，提出选举办法草案；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）决定需要由主席团决定的其他事项。
主席团会议应当有三分之二以上的主席团成员出席才能举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_84590a6880d3_13 := moreThanHalf
theorem rule_84590a6880d3_13 (total yes : Nat) :
    check_84590a6880d3_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_84590a6880d3_13 6 3, check_84590a6880d3_13 6 4, check_84590a6880d3_13 5 3, check_84590a6880d3_13 5 6, check_84590a6880d3_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文
第四十七条　省人民代表大会选举全国人民代表大会代表和换届选举省级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_84590a6880d3_47 := floorMet 2
theorem rule_84590a6880d3_47 (actual : Nat) : check_84590a6880d3_47 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_84590a6880d3_47 1, check_84590a6880d3_47 2, check_84590a6880d3_47 3) = (false, true, true) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文
第六十八条　大会全体会议表决议案，以全体代表的过半数通过。表决结果由会议主持人当场宣布。表决时，代表可以表示赞成，可以表示反对，也可以弃权。
大会全体会议表决，采用无记名按表决器方式。如表决器系统在使用中发生故障或者其他特殊原因无法使用表决器时，采用举手方式。
预备会议、主席团会议表决的方式，依照前款规定执行。
过半数 · 「过半数」
-/
def check_84590a6880d3_68 := moreThanHalf
theorem rule_84590a6880d3_68 (total yes : Nat) :
    check_84590a6880d3_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_84590a6880d3_68 6 3, check_84590a6880d3_68 6 4, check_84590a6880d3_68 5 3, check_84590a6880d3_68 5 6, check_84590a6880d3_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文
第十七条　企业工会主席、副主席或者委员自任职之日起，其劳动合同期限依照法律规定自动延长。任职期间个人严重过失或者达到法定退休年龄的除外。
企业工会主席、副主席任期未满时，不得随意调动其工作；因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
企业工会主席、副主席非经会员大会或者会员代表大会全体成员过半数通过，不得罢免。
过半数 · 「过半数」
-/
def check_a5e0560f81e7_17 := moreThanHalf
theorem rule_a5e0560f81e7_17 (total yes : Nat) :
    check_a5e0560f81e7_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5e0560f81e7_17 6 3, check_a5e0560f81e7_17 6 4, check_a5e0560f81e7_17 5 3, check_a5e0560f81e7_17 5 6, check_a5e0560f81e7_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第七条　职工人数一百人以上不足二百人的企业，职工代表人数不得少于三十人；二百人至一千人的企业，职工代表人数为四十人至一百人；一千人至五千人的企业，职工代表人数为一百人至二百人；五千人以上的企业，职工代表人数不得少于二百人。
数量下限 · 「不得少于三十人」
-/
def check_b9e68fa0a43b_7 := floorMet 30
theorem rule_b9e68fa0a43b_7 (actual : Nat) : check_b9e68fa0a43b_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b9e68fa0a43b_7 29, check_b9e68fa0a43b_7 30, check_b9e68fa0a43b_7 31) = (false, true, true) := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第十二条　职工代表大会每届任期三年或者五年，每年至少召开一次会议。
职工代表大会闭会期间，遇有重大事项，经企业经营者、企业工会或者三分之一以上职工代表提议，可以召开临时会议。
职工代表大会必须有三分之二以上的职工代表出席，方可召开。
比例下限 · 「三分之一以上」
-/
def check_b9e68fa0a43b_12 := fractionMin 1 3
theorem rule_b9e68fa0a43b_12 (total part : Nat) :
    check_b9e68fa0a43b_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_b9e68fa0a43b_12 3 0, check_b9e68fa0a43b_12 3 1, check_b9e68fa0a43b_12 3 2, check_b9e68fa0a43b_12 0 0, check_b9e68fa0a43b_12 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第十三条　职工代表大会选举和作出重要决议、决定，应当采用无记名投票方式，经全体职工代表过半数通过。职工代表大会审议通过的决议、决定需要修改、变更的，应当按照法定程序重新审议、表决。
过半数 · 「过半数」
-/
def check_b9e68fa0a43b_13 := moreThanHalf
theorem rule_b9e68fa0a43b_13 (total yes : Nat) :
    check_b9e68fa0a43b_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b9e68fa0a43b_13 6 3, check_b9e68fa0a43b_13 6 4, check_b9e68fa0a43b_13 5 3, check_b9e68fa0a43b_13 5 6, check_b9e68fa0a43b_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第四十三条　制定与市场主体生产经营活动密切相关的地方性法规、政府规章和其他规范性文件，应当充分听取市场主体、行业协会商会和有关方面的意见，依法开展公平竞争审查。除依法需要保密外，应当通过网络、报纸等向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
对于涉及市场主体权利义务的规范性文件，其制定机关应当适时组织开展实施后评估，并根据评估结果对规范性文件进行修改或者废止。
行政机关应当依法落实政府信息公开制度。
数量下限 · 「不少于三十日」
-/
def check_fccf89162cd6_43 := floorMet 30
theorem rule_fccf89162cd6_43 (actual : Nat) : check_fccf89162cd6_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fccf89162cd6_43 29, check_fccf89162cd6_43 30, check_fccf89162cd6_43 31) = (false, true, true) := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文
第十八条　茶叶生产经营主体应当依法建立进货查验记录和产品出厂检验记录制度，如实记载茶叶的名称、等级、规格、数量、来源、流向等内容，并保存相关凭证。
记录和凭证的保存期限不得少于茶叶保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_77bfe32ea24e_18 := floorMet 2
theorem rule_77bfe32ea24e_18 (actual : Nat) : check_77bfe32ea24e_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_77bfe32ea24e_18 1, check_77bfe32ea24e_18 2, check_77bfe32ea24e_18 3) = (false, true, true) := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文
第四十六条　违反本条例第十五条规定，使用不合格茶叶原辅料，或者在茶叶初加工中添加糖分、甜味剂、色素、香精等外源物质的，由农业农村、市场监督管理等部门按照职责分工责令改正，没收违法所得和违法生产经营的茶叶，并可以没收用于违法生产经营的工具、设备、原辅料、外源物质等物品；违法生产经营的茶叶货值金额不足1万元的，并处5千元以上5万元以下罚款；货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，依法吊销许可证。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_77bfe32ea24e_46 := scaledBand 5 10
theorem rule_77bfe32ea24e_46 (base paid : Nat) :
    check_77bfe32ea24e_46 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_77bfe32ea24e_46 101 504, check_77bfe32ea24e_46 101 505, check_77bfe32ea24e_46 101 1010, check_77bfe32ea24e_46 101 1011, check_77bfe32ea24e_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文
第十五条　实行信息化工程质量保修制度。承揽信息化工程的单位应当对信息化工程承担保修责任。
信息化工程的保修期，自工程竣工验收合格之日起不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_fc111b2819ed_15 := floorMet 3
theorem rule_fc111b2819ed_15 (actual : Nat) : check_fc111b2819ed_15 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_fc111b2819ed_15 2, check_fc111b2819ed_15 3, check_fc111b2819ed_15 4) = (false, true, true) := by decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第十八条　公共体育设施应当向公众开放，全年开放天数不少于三百三十天，每周开放时间不少于五十六小时，因季节性因素关闭的除外；开放时间应当与当地公众的工作时间、学习时间适当错开，并在法定节假日、公休日、学校寒假暑假期间延长开放时间。因举办赛事、设施维护、疫情防控等特殊情况需要暂时停止开放的，应当提前向社会公告。
县级以上人民政府体育主管部门应当会同有关部门加强公共体育设施开放使用评估，对不符合相关要求的，督促其限期整改。
数量下限 · 「不少于三百三十天」
-/
def check_6b7b02789fb2_18 := floorMet 330
theorem rule_6b7b02789fb2_18 (actual : Nat) : check_6b7b02789fb2_18 actual = true ↔ 330 - actual = 0 :=
  floor_gap 330 actual
example : (check_6b7b02789fb2_18 329, check_6b7b02789fb2_18 330, check_6b7b02789fb2_18 331) = (false, true, true) := by decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第二十条　公共体育设施管理单位不得将设施的主体部分用于非体育活动，确因举办公益性活动或者大型文化活动等特殊情况的除外。转作他用的，时间一般不得超过十日。转作他用期满，使用人应当恢复原状，不得影响该设施的功能、用途。
数量上限 · 「不得超过十日」
-/
def check_6b7b02789fb2_20 := ceilingMet 10
theorem rule_6b7b02789fb2_20 (actual : Nat) : check_6b7b02789fb2_20 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_6b7b02789fb2_20 9, check_6b7b02789fb2_20 10, check_6b7b02789fb2_20 11) = (true, true, false) := by decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第四十四条　违反本条例规定，侵占、破坏公共体育设施或者改变其功能、用途的，由县级以上人民政府体育主管部门责令改正，并可处实际损失一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6b7b02789fb2_44 := scaledBand 1 5
theorem rule_6b7b02789fb2_44 (base paid : Nat) :
    check_6b7b02789fb2_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6b7b02789fb2_44 101 100, check_6b7b02789fb2_44 101 101, check_6b7b02789fb2_44 101 505, check_6b7b02789fb2_44 101 506, check_6b7b02789fb2_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文
第三十条　公共图书馆应当按照以下要求对开放时间作出安排：
（一）省公共图书馆每周开放时间不少于六十八小时；
（二）市（州）公共图书馆每周开放时间不少于六十四小时；
（三）县（市、区）公共图书馆每周开放时间不少于五十四小时；
（四）乡镇（街道）图书馆每周开放时间不少于三十五小时。
公共图书馆在公休日应当开放，在国家法定节假日应当安排开放时间。
少年儿童图书馆、公共图书馆少年儿童服务区域在学校寒暑假期间，除闭馆等特殊情况外，每天开放时间应当不少于八小时，有条件的地方可以适当延长。
数量下限 · 「不少于六十八小时」
-/
def check_50741d75a530_30 := floorMet 68
theorem rule_50741d75a530_30 (actual : Nat) : check_50741d75a530_30 actual = true ↔ 68 - actual = 0 :=
  floor_gap 68 actual
example : (check_50741d75a530_30 67, check_50741d75a530_30 68, check_50741d75a530_30 69) = (false, true, true) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第十三条　公路管理机构依法审批涉路施工活动时，应当征求利益相关方的意见。
建设单位应当按照许可的设计和施工方案组织作业，并采取保障公路、公路附属设施质量和安全的防护措施。
建设单位应当科学安排施工时间和周期，确保公路安全和畅通；除紧急情况外，应当提前三日向社会公告。
提前量 · 「提前三日」
-/
def check_90ef4a6a5fc5_13 := leadDifference 3
theorem rule_90ef4a6a5fc5_13 (actual : Nat) : check_90ef4a6a5fc5_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_90ef4a6a5fc5_13 2, check_90ef4a6a5fc5_13 3, check_90ef4a6a5fc5_13 4) = (-1, 0, 1) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第二十条　老年人养老以居家为基础，依法负有赡养、扶养老年人义务的子女、配偶以及其他人员，应当履行对老年人经济供养、生活照料、健康关心和精神慰藉等义务。
县级以上人民政府应当制定居家养老保障措施，为家庭成员与老年人共同生活或者就近居住、照料提供支持。有关部门应当对老年人在户口迁移、医保结算、公共交通等方面给予便利或者优待。
对赡养人、扶养人照顾失能或者患病住院老年人的，用人单位应当提供便利，并给予每年累计不少于十天的护理时间；其中，独生子女的护理时间应当累计不少于十五天。护理期间视同出勤，按照规定享受相应的工资、福利待遇。
数量下限 · 「不少于十天」
-/
def check_1fe3565e0c3c_20 := floorMet 10
theorem rule_1fe3565e0c3c_20 (actual : Nat) : check_1fe3565e0c3c_20 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1fe3565e0c3c_20 9, check_1fe3565e0c3c_20 10, check_1fe3565e0c3c_20 11) = (false, true, true) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第四十四条　养老机构因变更或者终止等原因暂停、终止服务的，应当提前六十日书面通知老年人或者其代理人、监护人，并书面告知民政部门。
老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人、监护人协商确定安置事宜，制定书面安置方案，并将有关情况告知民政部门。民政部门应当全程监督养老机构落实安置方案，为养老机构妥善安置老年人提供帮助。
养老机构终止服务后，应当依法清算并办理注销登记。
提前量 · 「提前六十日」
-/
def check_1fe3565e0c3c_44 := leadDifference 60
theorem rule_1fe3565e0c3c_44 (actual : Nat) : check_1fe3565e0c3c_44 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_1fe3565e0c3c_44 59, check_1fe3565e0c3c_44 60, check_1fe3565e0c3c_44 61) = (-1, 0, 1) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第十九条　农药、兽药经营者应当按照规定建立进货检查验收、索证索票制度和采购、销售台账。
采购、销售台账保存期限不得少于二年。禁止伪造、变造采购、销售台账。
数量下限 · 「不得少于二年」
-/
def check_c543ab12af9d_19 := floorMet 2
theorem rule_c543ab12af9d_19 (actual : Nat) : check_c543ab12af9d_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c543ab12af9d_19 1, check_c543ab12af9d_19 2, check_c543ab12af9d_19 3) = (false, true, true) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第二十四条　农产品生产企业、农民专业合作社、农业社会化服务组织和规模化生产农户应当建立农产品生产记录，如实记载下列事项：
（一）使用农业投入品的名称、来源、用法、用量和使用、停用的日期；
（二）动物疫病、农作物病虫害的发生和防治情况；
（三）收获、屠宰或者捕捞的日期。
农产品生产记录保存期限不得少于二年。禁止伪造、变造农产品生产记录。根据实际需要，农产品生产记录可以增加记载事项。
数量下限 · 「不得少于二年」
-/
def check_c543ab12af9d_24 := floorMet 2
theorem rule_c543ab12af9d_24 (actual : Nat) : check_c543ab12af9d_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c543ab12af9d_24 1, check_c543ab12af9d_24 2, check_c543ab12af9d_24 3) = (false, true, true) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第五十八条　违反本条例第十八条、第二十二条规定，超出经营范围经营限制使用的农药，或者利用网络经营限制使用的农药的，由农业农村主管部门责令停止经营，没收违法所得、违法经营的农药和用于违法经营的工具、设备等，违法经营的农药货值金额不足1万元的，并处5千元以上5万元以下罚款，货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_c543ab12af9d_58 := scaledBand 5 10
theorem rule_c543ab12af9d_58 (base paid : Nat) :
    check_c543ab12af9d_58 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_c543ab12af9d_58 101 504, check_c543ab12af9d_58 101 505, check_c543ab12af9d_58 101 1010, check_c543ab12af9d_58 101 1011, check_c543ab12af9d_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第六十二条　违反本条例第三十三条规定，使用含有有毒有害物质的容器、设备收购、储存、运输农产品，或者违反国家强制性标准以及其他农产品质量安全规定使用保鲜剂、防腐剂、添加剂、包装材料等农业投入品的，由农业农村、林业、市场监督管理部门按照职责分工责令停止生产经营、追回已经销售的农产品，对违法生产经营的农产品进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的农产品货值金额不足1万元的，并处5千元以上5万元以下罚款，货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款；对农户，并处300元以上3千元以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_c543ab12af9d_62 := scaledBand 5 10
theorem rule_c543ab12af9d_62 (base paid : Nat) :
    check_c543ab12af9d_62 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_c543ab12af9d_62 101 504, check_c543ab12af9d_62 101 505, check_c543ab12af9d_62 101 1010, check_c543ab12af9d_62 101 1011, check_c543ab12af9d_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文
第八条　无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人，或者其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的农村居民，享受农村五保供养待遇。
已满六十周岁的老年人，未满十六周岁的未成年人以及经伤残鉴定丧失劳动能力的残疾人，视为无劳动能力。
个人收入低于当地农村居民最低生活保障标准的，视为无生活来源。
年满周岁 · 「已满六十周岁」
-/
def check_d1ef06c1e5ea_8 := floorMet 60
theorem rule_d1ef06c1e5ea_8 (actual : Nat) : check_d1ef06c1e5ea_8 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_d1ef06c1e5ea_8 59, check_d1ef06c1e5ea_8 60, check_d1ef06c1e5ea_8 61) = (false, true, true) := by decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文
第十一条　农村五保供养包括下列内容：
（一）供给粮油、副食品以及生活用燃料；
（二）供给服装、被褥等生活用品和零用钱；
（三）提供符合基本居住条件的住房；
（四）提供疾病治疗、日常诊疗，对生活不能自理的给予照料；
（五）办理丧葬事宜。
供养对象未满十六周岁或者已满十六周岁正在接受义务教育、高中教育（含中等职业教育）、普通高等教育的，享受农村五保供养待遇，并根据不同教育阶段需求，采取减免相关费用、发放助学金、给予生活补助等方式，保障其学习和生活。
未满周岁 · 「未满十六周岁」
-/
def check_d1ef06c1e5ea_11 := younger 16
theorem rule_d1ef06c1e5ea_11 (actual : Nat) : check_d1ef06c1e5ea_11 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_d1ef06c1e5ea_11 15, check_d1ef06c1e5ea_11 16, check_d1ef06c1e5ea_11 17) = (true, false, false) := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文
第二十五条　村道两侧边缘起向外延伸不少于1米的范围为公路用地；村道两侧边缘起向外延伸不少于3米的范围为建筑控制区。村道公路用地和建筑控制区由县级人民政府划定并向社会公告。
任何单位和个人不得在公路上及公路用地范围内非法挖砂、采石、取土、堆放物品、设置障碍、挖沟引水或者从事种植农作物、打场晒粮、倾倒垃圾、排放污物等损坏、污染公路以及影响公路安全畅通的行为，不得损毁、擅自移动、涂改公路标志或者擅自设置其他标志。除公路防护、养护需要外，禁止在村道建筑控制区内新建、扩建建筑物和地面构筑物。
数量下限 · 「不少于1米」
-/
def check_d1ff492bedb4_25 := floorMet 1
theorem rule_d1ff492bedb4_25 (actual : Nat) : check_d1ff492bedb4_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d1ff492bedb4_25 0, check_d1ff492bedb4_25 1, check_d1ff492bedb4_25 2) = (false, true, true) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第二十八条　土地调整应当按照下列程序进行：
（一）发包方依据本条例规定对符合条件的农户范围、调整顺序、调整面积等事项进行确认并拟订调整方案；
（二）公示调整方案，公示期不得少于十五日；
（三）依法召开村民会议或者村民代表会议，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，通过调整方案；
（四）发包方将调整方案报乡级土地承包经营管理机构审核，并报县级人民政府土地承包经营管理部门批准；
（五）发包方组织实施调整方案；
（六）签订承包合同并办理变更登记手续。
数量下限 · 「不得少于十五日」
-/
def check_5f82e110aae9_28 := floorMet 15
theorem rule_5f82e110aae9_28 (actual : Nat) : check_5f82e110aae9_28 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5f82e110aae9_28 14, check_5f82e110aae9_28 15, check_5f82e110aae9_28 16) = (false, true, true) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第三十二条　村集体经济组织公益事业和公共设施等建设占用承包地，应当经本集体经济组织成员的村民会议三分之二以上成员同意，在征得承包户同意并报县级人民政府土地承包经营管理部门批准后实施；用地单位应当对原承包户给予经济补偿，或者由发包方给原承包户适当调整土地。
比例下限 · 「三分之二以上」
-/
def check_5f82e110aae9_32 := fractionMin 2 3
theorem rule_5f82e110aae9_32 (total part : Nat) :
    check_5f82e110aae9_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5f82e110aae9_32 3 1, check_5f82e110aae9_32 3 2, check_5f82e110aae9_32 3 3, check_5f82e110aae9_32 0 0, check_5f82e110aae9_32 3 4) =
    (false, true, true, false, false) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文
第十三条　对烈士和因公牺牲军人的遗属、退伍伤残军人、五保户、特困户、丧失劳动能力的村民，应当免除其筹资义务。
退伍伤残军人、在校学生、孕妇、分娩后未满一年的妇女、男年满六十周岁或者女年满五十五周岁的村民和丧失劳动能力的村民，不承担筹劳义务。
年满周岁 · 「年满六十周岁」
-/
def check_b9f8042eab38_13 := floorMet 60
theorem rule_b9f8042eab38_13 (actual : Nat) : check_b9f8042eab38_13 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_b9f8042eab38_13 59, check_b9f8042eab38_13 60, check_b9f8042eab38_13 61) = (false, true, true) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文
第二十八条　违反本条例规定有下列行为之一的，由农民负担主管部门批评教育，责令限期纠正。情节严重的，由行政主管机关或者行政监察机关依法追究责任单位主要负责人和直接责任人的责任，并可以对单位及相关责任人予以通报批评；构成犯罪的，由司法机关依法追究刑事责任：
（一）未按照规定程序筹资筹劳、擅自改变资金用途或者劳务使用范围的；
（二）向农民超限额筹资筹劳、无偿调用劳动力、强制收取以资代劳款的；
（三）截留、抵扣、挪用、拖欠、私分、侵占政府提供给农民、村集体经济组织以及农民专业合作经济组织的各种资金、物资的；
（四）强制农民参加保险、接受有偿服务、强行推销商品、报刊、书籍的；
（五）违反规定向学校和学生收费、集资、摊派的；
（六）涉农收费应当公示未予公示的；
（七）阻止或者妨碍农民负担主管部门依法行使监督管理权的；
（八）迟报、谎报、瞒报和漏报涉及农民负担恶性案件、严重群体性事件或者造成重大影响的其他案（事）件的；
（九）其他违反本条例的行为。
擅自向农民、村集体经济组织以及农民专业合作经济组织设置收费、集资、罚款和摊派项目的，由同级农民负担主管部门报请同级人民政府决定予以撤销，或者由上级农民负担主管部门会同本级主管部门责令其撤销；已非法收取款物的，责令退还。拒不退还款物的，对行政机关，由上级农民负担主管部门没收款物退还给农民；对企事业单位，由当地农民负担主管部门没收款物退还给农民，并处非法收取金额或者财物等值1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_b9f8042eab38_28 := scaledBand 1 3
theorem rule_b9f8042eab38_28 (base paid : Nat) :
    check_b9f8042eab38_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b9f8042eab38_28 101 100, check_b9f8042eab38_28 101 101, check_b9f8042eab38_28 101 303, check_b9f8042eab38_28 101 304, check_b9f8042eab38_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第十三条　县级人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名。
乡级人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
本条第一款、第二款规定的县乡两级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为该级人民代表大会的代表总名额。
数量上限 · 「不得超过四百五十名」
-/
def check_1baae04b3e56_13 := ceilingMet 450
theorem rule_1baae04b3e56_13 (actual : Nat) : check_1baae04b3e56_13 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_1baae04b3e56_13 449, check_1baae04b3e56_13 450, check_1baae04b3e56_13 451) = (true, true, false) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第四十一条　选民在选举期间外出不能参加选举或者因病残等原因不能直接投票的，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托，不得超过三人，并应当按照委托人的意愿代为投票。被委托投票的选民应当在签名簿上签上委托者及本人姓名。
数量上限 · 「不得超过三人」
-/
def check_1baae04b3e56_41 := ceilingMet 3
theorem rule_1baae04b3e56_41 (actual : Nat) : check_1baae04b3e56_41 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1baae04b3e56_41 2, check_1baae04b3e56_41 3, check_1baae04b3e56_41 4) = (true, true, false) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第四十九条　对于县级人民代表大会代表，原选区选民五十人以上联名，对于乡级人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出罢免要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
县级人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
表决罢免要求，由县级人民代表大会常务委员会派有关负责人员主持。
罢免代表，可以召开原选区选民大会表决，也可以在原选区内设若干投票站或者流动票箱投票表决。
罢免代表，采用无记名表决方式，须经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_1baae04b3e56_49 := moreThanHalf
theorem rule_1baae04b3e56_49 (total yes : Nat) :
    check_1baae04b3e56_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1baae04b3e56_49 6 3, check_1baae04b3e56_49 6 4, check_1baae04b3e56_49 5 3, check_1baae04b3e56_49 5 6, check_1baae04b3e56_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文
第三十四条　人身安全保护令案件由申请人或者被申请人居住地、家庭暴力发生地的基层人民法院管辖。
人民法院受理申请后，应当依法在七十二小时内作出人身安全保护令或者驳回申请；情况紧急的，应当在二十四小时内作出。
人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，人民法院可以根据申请人的申请撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_6a402c77fa88_34 := ceilingMet 6
theorem rule_6a402c77fa88_34 (actual : Nat) : check_6a402c77fa88_34 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_6a402c77fa88_34 5, check_6a402c77fa88_34 6, check_6a402c77fa88_34 7) = (true, true, false) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第五十四条　未经依法登记的机构和人员从事司法鉴定业务的，由省人民政府司法行政部门责令其停止司法鉴定活动；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_8d9affa2c75a_54 := scaledBand 1 3
theorem rule_8d9affa2c75a_54 (base paid : Nat) :
    check_8d9affa2c75a_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8d9affa2c75a_54 101 100, check_8d9affa2c75a_54 101 101, check_8d9affa2c75a_54 101 303, check_8d9affa2c75a_54 101 304, check_8d9affa2c75a_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文
第四十条　人大常委会会议表决人事任免事项应当采取逐人表决的方式。
通过新的一届人大常委会代表资格审查委员会、工作委员会的组成人员，采取合并表决的方式。任免人民法院庭长、副庭长、审判员，有关专门人民法院、省高级人民法院直属中级法院的副院长、审判委员会委员、庭长、副庭长、审判员，直属基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员；人民检察院检察员，省人民检察院分院副检察长、检察委员会委员、检察员，派出基层检察院检察长、副检察长、检察委员会委员、检察员等职务，审议时人大常委会组成人员意见比较一致的，可以对同一任免案合并表决。
拟任免人员同时被提请任职和免职时，应当先行任职表决，再行免职表决。对同一职务的任免，应当先行免职表决，再行任职表决。
表决采取电子表决或者无记名投票的方式进行，可以赞成，可以反对，也可以弃权。任免案以人大常委会全体组成人员的过半数通过，表决结果由人大常委会会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_6d0701d9bc1f_40 := moreThanHalf
theorem rule_6d0701d9bc1f_40 (total yes : Nat) :
    check_6d0701d9bc1f_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6d0701d9bc1f_40 6 3, check_6d0701d9bc1f_40 6 4, check_6d0701d9bc1f_40 5 3, check_6d0701d9bc1f_40 5 6, check_6d0701d9bc1f_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第三十三条　制定机关一般应当在六个月内完成规范性文件处置工作。确需延长的，应当说明理由，最长期限不得超过一年。
对修改或者废止的规范性文件，制定机关应当按照本条例有关规定报送备案。
数量上限 · 「不得超过一年」
-/
def check_062169a98956_33 := ceilingMet 1
theorem rule_062169a98956_33 (actual : Nat) : check_062169a98956_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_062169a98956_33 0, check_062169a98956_33 1, check_062169a98956_33 2) = (true, true, false) := by decide

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文
第四十七条　不依照本实施办法规定办理土地登记、土地变更登记和他项权利登记的，责令限期办理，并可处以土地登记费1倍以上2倍以下的罚款。拒不办理的，占用的土地按非法占地处理。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_4631bcea6ac5_47 := scaledBand 1 2
theorem rule_4631bcea6ac5_47 (base paid : Nat) :
    check_4631bcea6ac5_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_4631bcea6ac5_47 101 100, check_4631bcea6ac5_47 101 101, check_4631bcea6ac5_47 101 202, check_4631bcea6ac5_47 101 203, check_4631bcea6ac5_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第四十三条　地方金融监督管理部门根据审慎监管的要求，可以依法采取下列措施对地方金融组织实施现场检查:
（一）询问有关人员，要求其对检查事项作出说明；
（二）查阅、复制与检查事项有关的文件、资料，检查有关业务数据信息管理系统；
（三）对可能被转移、隐匿或者毁损的文件、资料、电子设备及存储介质等先行登记封存；
（四）依法查询有关账户；
（五）其他依法可以采取的措施。
地方金融监督管理部门实施上述措施，应当取得地方金融监督管理部门负责人批准。开展现场检查时，检查人员不得少于二人，并应当出示合法证件和检查通知书，根据需要可以聘请第三方机构参与；检查结束后应当依法形成检查记录并存档。
地方金融监督管理部门、参与监督检查的第三方机构及其工作人员，对于履行职责中知悉的国家秘密、商业秘密、工作秘密和个人隐私等，应当保密。
数量下限 · 「不得少于二人」
-/
def check_4f44de9d7fdf_43 := floorMet 2
theorem rule_4f44de9d7fdf_43 (actual : Nat) : check_4f44de9d7fdf_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4f44de9d7fdf_43 1, check_4f44de9d7fdf_43 2, check_4f44de9d7fdf_43 3) = (false, true, true) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第九条　矿产资源勘查许可证的有效期最长为3年。需要延长勘查工作时间的，应在矿产资源勘查许可证有效期满前1个月内办理延续登记手续，每次延续不得超过2年。
探矿权人逾期不申请办理延续登记手续的，登记管理机关予以公告注销。
数量上限 · 「最长为3年」
-/
def check_f9b96ddbc9d3_9 := ceilingMet 3
theorem rule_f9b96ddbc9d3_9 (actual : Nat) : check_f9b96ddbc9d3_9 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f9b96ddbc9d3_9 2, check_f9b96ddbc9d3_9 3, check_f9b96ddbc9d3_9 4) = (true, true, false) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第十四条　探矿权人在矿产资源勘查许可证有效期内探明可供开采的矿体后，经登记管理机关批准，可以停止相应区块的最低地质勘查投入，并可以申请保留探矿权。保留探矿权的期限，最长不得超过2年，需要延长保留期的，可以申请延长两次，每次不得超过2年；保留探矿权的范围为可供开采的矿体范围。
在停止最低勘查投入期间和探矿权保留期间，探矿权人应当按规定缴纳探矿权使用费。
数量上限 · 「最长不得超过2年」
-/
def check_f9b96ddbc9d3_14 := ceilingMet 2
theorem rule_f9b96ddbc9d3_14 (actual : Nat) : check_f9b96ddbc9d3_14 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f9b96ddbc9d3_14 1, check_f9b96ddbc9d3_14 2, check_f9b96ddbc9d3_14 3) = (true, true, false) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第二十二条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见，公告的时间不得少于30日。法律、行政法规规定不得公开的除外。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于30日」
-/
def check_8182a9dcd187_22 := floorMet 30
theorem rule_8182a9dcd187_22 (actual : Nat) : check_8182a9dcd187_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8182a9dcd187_22 29, check_8182a9dcd187_22 30, check_8182a9dcd187_22 31) = (false, true, true) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第四十条　在规划区内修建的临时建筑不得超过2层，使用期不得超过2年。确需延期的，可依法申请延期1年。使用期满后，建设单位和个人必须在20日内自行拆除，清理现场；未自行拆除的，由所在地城市、县人民政府城乡规划主管部门责令限期拆除。因国家建设需要，拆除未超过批准期限的临时建筑应当给予适当补偿。
禁止在临时用地上建设永久性建筑。建设单位或者个人不得擅自改变临时建筑和临时用地的用途。临时建筑不得办理房屋产权登记。
数量上限 · 「不得超过2年」
-/
def check_8182a9dcd187_40 := ceilingMet 2
theorem rule_8182a9dcd187_40 (actual : Nat) : check_8182a9dcd187_40 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8182a9dcd187_40 1, check_8182a9dcd187_40 2, check_8182a9dcd187_40 3) = (true, true, false) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第五十一条　城乡规划主管部门查处违法建设工程时，无法确定其所有人、管理人的，应当通过政府网站、公示栏、有关媒体并在该违法建设场地醒目位置发布公告等，督促当事人依法接受处理。公告期不得少于60日。
数量下限 · 「不得少于60日」
-/
def check_8182a9dcd187_51 := floorMet 60
theorem rule_8182a9dcd187_51 (actual : Nat) : check_8182a9dcd187_51 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_8182a9dcd187_51 59, check_8182a9dcd187_51 60, check_8182a9dcd187_51 61) = (false, true, true) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第二十五条　城镇供水设施发生故障，供水单位应当立即组织抢修，同时通知用户。
因工程施工、设备维修等原因确需临时停止供水或者降低供水压力的，供水单位应当提前二十四小时通知用户；影响较大的，应当报经城镇供水主管部门批准。
因工程施工、设备维修等原因确需临时停止供水的，供水单位应当在二十四小时内恢复供水；二十四小时内不能恢复供水的，应当采取临时供水措施，保障居民基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_8d89cff50cae_25 := leadDifference 24
theorem rule_8d89cff50cae_25 (actual : Nat) : check_8d89cff50cae_25 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_8d89cff50cae_25 23, check_8d89cff50cae_25 24, check_8d89cff50cae_25 25) = (-1, 0, 1) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第二十九条　城镇供水特许经营者确定后，应当通过当地政府网站和其他主要新闻媒体将特许经营者的基本情况进行公示，接受社会监督；公示时间不少于三十日。
公示期满后，由城镇供水主管部门与特许经营者签订特许经营协议。
特许经营期间，市、县人民政府应当组织中介机构、专家、用户、社会公众对特许经营者的经营情况进行年度评估。
数量下限 · 「不少于三十日」
-/
def check_8d89cff50cae_29 := floorMet 30
theorem rule_8d89cff50cae_29 (actual : Nat) : check_8d89cff50cae_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8d89cff50cae_29 29, check_8d89cff50cae_29 30, check_8d89cff50cae_29 31) = (false, true, true) := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文
第四十二条　违反本条例第二十一条、第二十二条第二款规定的，由林业主管部门责令停止违法行为，限期恢复原状；毁坏林木的，补种毁坏林木株数一倍以上三倍以下的树木，可以处毁坏林木价值二倍以上五倍以下罚款；毁坏林地或者擅自改变林地用途的，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_a4ed74d30762_42 := scaledBand 2 5
theorem rule_a4ed74d30762_42 (base paid : Nat) :
    check_a4ed74d30762_42 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_a4ed74d30762_42 101 201, check_a4ed74d30762_42 101 202, check_a4ed74d30762_42 101 505, check_a4ed74d30762_42 101 506, check_a4ed74d30762_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文
第四十四条　违反本条例第二十五条第三款规定，未经审核批准或者未按照审核批准的森林抚育作业设计实施森林抚育的，由林业主管部门责令停止违法行为，补种采伐林木株数一倍以上三倍以下的树木，并处采伐林木价值二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_a4ed74d30762_44 := scaledBand 2 5
theorem rule_a4ed74d30762_44 (base paid : Nat) :
    check_a4ed74d30762_44 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_a4ed74d30762_44 101 201, check_a4ed74d30762_44 101 202, check_a4ed74d30762_44 101 505, check_a4ed74d30762_44 101 506, check_a4ed74d30762_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第五十八条　生产经营单位应当制定并及时修订本单位生产安全事故应急救援预案，每年组织演练不少于一次；对从业人员进行应急救援培训，确保其掌握本岗位自救互救和应急处置所需的知识和技能。
危险物品的生产、经营、储存、运输单位，矿山、金属冶炼、城市轨道交通运营、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集场所的单位应当向社会公布应急救援预案，至少每半年组织一次应急救援预案演练，并且将应急救援预案和演练情况报送县级以上人民政府负有安全生产监督管理职责的部门。
数量下限 · 「不少于一次」
-/
def check_aada10e7d458_58 := floorMet 1
theorem rule_aada10e7d458_58 (actual : Nat) : check_aada10e7d458_58 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_aada10e7d458_58 0, check_aada10e7d458_58 1, check_aada10e7d458_58 2) = (false, true, true) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第六十条　违反本条例规定，宗教活动场所筹备设立期对外开放、组织开展宗教活动的，由宗教事务部门责令改正；有违法所得、非法财物的，没收违法所得和非法财物，可以并处违法所得一倍以上三倍以下罚款；情节严重的，撤换筹备组织负责人。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_eb60720ae008_60 := scaledBand 1 3
theorem rule_eb60720ae008_60 (base paid : Nat) :
    check_eb60720ae008_60 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_eb60720ae008_60 101 100, check_eb60720ae008_60 101 101, check_eb60720ae008_60 101 303, check_eb60720ae008_60 101 304, check_eb60720ae008_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文
第三十九条　负有编制部门预算职责的各部门应当统筹制定本部门以及所属单位面向中小企业采购的具体方案，预留政府采购份额专门面向中小企业采购，并在年度政府预算中列示。
给中小企业预留的采购份额应当占本部门以及所属单位年度政府采购项目预算总额的百分之三十以上；其中，预留给小型和微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇。除法律法规明确规定外，不得通过设置项目库、名录库等方式排斥或者限制中小企业自由进入本地区和本行业的政府采购市场。
采购人或者其委托的采购代理机构应当依法公开政府采购全过程信息，为中小企业及时获得政府采购信息提供服务。
鼓励采购人、采购代理机构对信用记录良好的中小企业供应商减免履约保证金。
比例下限 · 「不低于百分之六十」
-/
def check_d76a19df33c5_39 := fractionMin 60 100
theorem rule_d76a19df33c5_39 (total part : Nat) :
    check_d76a19df33c5_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_d76a19df33c5_39 100 59, check_d76a19df33c5_39 100 60, check_d76a19df33c5_39 100 61, check_d76a19df33c5_39 0 0, check_d76a19df33c5_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文
第三十一条　在人民防空工程控制用地范围内或者口部及专用通道上建造建筑物和构筑物，或者在人民防空工程安全使用的范围内进行违法作业的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期改正；拒不改正的，对个人处以2千元以下罚款，对单位处以2万元以下罚款。
罚款上限 · 「2万元以下罚款」
-/
def check_fdfd2162f3a1_31 := ceilingMet 2000000
theorem rule_fdfd2162f3a1_31 (actual : Nat) : check_fdfd2162f3a1_31 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_fdfd2162f3a1_31 1999999, check_fdfd2162f3a1_31 2000000, check_fdfd2162f3a1_31 2000001) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文
第十九条　企业、研究开发机构、高等院校转化职务科技成果，应当对完成、转化该项科技成果作出重要贡献的人员给予奖励和报酬。科技成果完成单位可以规定或者与科技人员约定奖励和报酬的方式、数额和时限，并依法予以落实。
科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准给予奖励和报酬：
（一）将该项科技成果以技术转让或者许可方式实施转化的，按照转让或者许可所得净收入提取不低于百分之七十的比例；
（二）将该项科技成果以作价投资实施转化的，按照形成的股份或者出资比例提取不低于百分之七十的比例；
（三）将该项科技成果自行实施转化或者与他人合作实施转化的，应当在转化项目投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例给予奖励和报酬，或者参照此比例，给予一次性奖励。
比例下限 · 「不低于百分之五」
-/
def check_3c92c55ac398_19 := fractionMin 5 100
theorem rule_3c92c55ac398_19 (total part : Nat) :
    check_3c92c55ac398_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_3c92c55ac398_19 100 4, check_3c92c55ac398_19 100 5, check_3c92c55ac398_19 100 6, check_3c92c55ac398_19 0 0, check_3c92c55ac398_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第四十五条　人民政府、人民法院和人民检察院向本级常务委员会依法提出的撤职案，应当分别由人民政府主要负责人、人民法院院长、人民检察院检察长签署提出。
主任会议依法提出的撤职案，由主任会议全体成员的过半数通过。
五分之一以上常务委员会组成人员依法书面联名提出的撤职案，应当注明撤职案的联名领衔人。
撤职案应当写明撤职的对象和理由，并提供有关材料。
过半数 · 「过半数」
-/
def check_7398f4c8ec8c_45 := moreThanHalf
theorem rule_7398f4c8ec8c_45 (total yes : Nat) :
    check_7398f4c8ec8c_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7398f4c8ec8c_45 6 3, check_7398f4c8ec8c_45 6 4, check_7398f4c8ec8c_45 5 3, check_7398f4c8ec8c_45 5 6, check_7398f4c8ec8c_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第四十八条　常务委员会审议撤职案，认为需要就有关问题作进一步调查的，有关机关应当及时调查核实并提出调查报告，由主任会议决定提请以后的常务委员会会议根据调查情况作出决定。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_7398f4c8ec8c_48 := moreThanHalf
theorem rule_7398f4c8ec8c_48 (total yes : Nat) :
    check_7398f4c8ec8c_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7398f4c8ec8c_48 6 3, check_7398f4c8ec8c_48 6 4, check_7398f4c8ec8c_48 5 3, check_7398f4c8ec8c_48 5 6, check_7398f4c8ec8c_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文
第五条　居民会议每年至少召开一次。有五分之一以上年满十八周岁的居民或者五分之一以上的户或者三分之一以上的居民小组提议，应召集居民会议。必要时，可以召开居民代表议事会，讨论本居住地区居民有关的问题。
居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组推选代表二至三人参加。必要时，可以邀请本居住地区内的机关、企事业单位和群众团体派代表出席。
居民会议必须有全体十八周岁以上的居民或者户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过有效。
年满周岁 · 「年满十八周岁」
-/
def check_8fce6ce59e44_5 := floorMet 18
theorem rule_8fce6ce59e44_5 (actual : Nat) : check_8fce6ce59e44_5 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8fce6ce59e44_5 17, check_8fce6ce59e44_5 18, check_8fce6ce59e44_5 19) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文
第十一条　居民委员会成员接受居民监督。有五分之一以上的年满十八周岁的居民联名，可以向居民会议提出撤换居民委员会成员的建议，由居民会议依法决定。居民委员会成员因故出缺时，由居民委员会召集居民会议按选举程序进行补选。补选的居民委员会成员任期随本届居民委员会届满终止，可以连选连任。
年满周岁 · 「年满十八周岁」
-/
def check_8fce6ce59e44_11 := floorMet 18
theorem rule_8fce6ce59e44_11 (actual : Nat) : check_8fce6ce59e44_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8fce6ce59e44_11 17, check_8fce6ce59e44_11 18, check_8fce6ce59e44_11 19) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文
第十二条　各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并逐步提高妇女代表的比例。在换届选举时，各级人民代表大会的代表候选人中妇女的比例应当不低于百分之三十。
村（居）民委员会成员中，应当保证有适当数量的妇女成员。
职工代表大会中女职工代表比例应当与女职工占全体职工人数的比例相适应。
比例下限 · 「不低于百分之三十」
-/
def check_404c86af48be_12 := fractionMin 30 100
theorem rule_404c86af48be_12 (total part : Nat) :
    check_404c86af48be_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_404c86af48be_12 100 29, check_404c86af48be_12 100 30, check_404c86af48be_12 100 31, check_404c86af48be_12 0 0, check_404c86af48be_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第十四条　基层工会委员会召开会议或者组织职工活动，应当在生产或者工作时间以外进行，需要占用生产或者工作时间的，应当事先征得企业、事业单位、社会组织的同意。
基层工会的非专职委员参加会议或者从事工会工作，占用生产或者工作时间每月不超过三个工作日的，工资等待遇不受影响；依法履行劳动法律监督、劳动人事争议调解、劳动保护监督等职责，工作时间可不受三个工作日限制。
数量上限 · 「不超过三个工作日」
-/
def check_6d2ca807370c_14 := ceilingMet 3
theorem rule_6d2ca807370c_14 (actual : Nat) : check_6d2ca807370c_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6d2ca807370c_14 2, check_6d2ca807370c_14 3, check_6d2ca807370c_14 4) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第十六条　县级以上人民政府与同级工会建立联席会议制度，通报政府重要工作部署和与工会工作有关的行政措施，研究解决涉及职工切身利益和工会工作的有关问题，联席会议每年召开不少于一次。
县级以上人民政府人力资源和社会保障部门应当会同同级工会和企业方面的代表，建立劳动关系三方协商制度，定期召开三方协商会议，协商解决劳动关系方面的各项重大问题。
数量下限 · 「不少于一次」
-/
def check_6d2ca807370c_16 := floorMet 1
theorem rule_6d2ca807370c_16 (actual : Nat) : check_6d2ca807370c_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6d2ca807370c_16 0, check_6d2ca807370c_16 1, check_6d2ca807370c_16 2) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第二条　本省行政区域内未满十八周岁公民的保护，适用本办法。
未成年人享有生存权、发展权、受教育权、受保护权、参与权等权利，其合法权益应当得到特殊、优先保护。
未满周岁 · 「未满十八周岁」
-/
def check_e363feb4d1f9_2 := younger 18
theorem rule_e363feb4d1f9_2 (actual : Nat) : check_e363feb4d1f9_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_e363feb4d1f9_2 17, check_e363feb4d1f9_2 18, check_e363feb4d1f9_2 19) = (true, false, false) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第八条　父母或者其他监护人不得因未成年人的性别、健康状况、是否婚生以及有违法犯罪行为等任何理由，拒绝履行监护职责和抚养、教育义务。没有监护措施，不得让未满十六周岁的未成年人分户独居。
禁止对未成年人实施殴打、辱骂、体罚等家庭暴力行为，禁止虐待、遗弃未成年人，禁止溺婴和其他残害婴儿的行为，不得歧视女性未成年人或者有残疾的未成年人。
未满周岁 · 「未满十六周岁」
-/
def check_e363feb4d1f9_8 := younger 16
theorem rule_e363feb4d1f9_8 (actual : Nat) : check_e363feb4d1f9_8 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_e363feb4d1f9_8 15, check_e363feb4d1f9_8 16, check_e363feb4d1f9_8 17) = (true, false, false) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第二十三条　学校、幼儿园、托儿所应当制定突发事件应急预案，针对各种灾害、传染性疾病、食物中毒、意外伤害等突发事件进行的安全演练，每学期不少于一次。教育行政部门应当予以指导和监督。
发生突发事件和未成年人人身伤害事故时，学校、幼儿园、托儿所应当优先保护未成年人的安全，及时救护，妥善处理，并向有关主管部门报告。
数量下限 · 「不少于一次」
-/
def check_e363feb4d1f9_23 := floorMet 1
theorem rule_e363feb4d1f9_23 (actual : Nat) : check_e363feb4d1f9_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e363feb4d1f9_23 0, check_e363feb4d1f9_23 1, check_e363feb4d1f9_23 2) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第三十六条　任何单位和个人不得招用未满十六周岁的未成年人，国家另有规定的除外。
依照国家有关规定招用已满十六周岁的未成年人，应当执行国家有关工种、劳动时间、劳动强度和劳动保护措施的规定，不得安排其从事过重、有毒、有害等危害未成年人身心健康的劳动或者危险作业。
未满周岁 · 「未满十六周岁」
-/
def check_e363feb4d1f9_36 := younger 16
theorem rule_e363feb4d1f9_36 (actual : Nat) : check_e363feb4d1f9_36 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_e363feb4d1f9_36 15, check_e363feb4d1f9_36 16, check_e363feb4d1f9_36 17) = (true, false, false) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第五十一条　违反本办法第三十三条第二款规定，在中小学校、幼儿园、托儿所的教室、寝室、活动室、阅览室和未成年人活动的其他室内场所吸烟、饮酒的，所在学校（园、所）应当及时制止，予以批评教育；拒不改正的，由教育行政部门处以200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_e363feb4d1f9_51 := ceilingMet 20000
theorem rule_e363feb4d1f9_51 (actual : Nat) : check_e363feb4d1f9_51 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_e363feb4d1f9_51 19999, check_e363feb4d1f9_51 20000, check_e363feb4d1f9_51 20001) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第八条　村民委员会会议由村民委员会主任召集并主持。村民委员会主任因故不能召集和主持的，由村民委员会副主任或者由村民委员会推举一名委员召集和主持。村务监督委员会成员、村民小组组长可以列席村民委员会会议。
村民委员会决定事项应当经村民委员会全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_d83a689ed2cf_8 := moreThanHalf
theorem rule_d83a689ed2cf_8 (total yes : Nat) :
    check_d83a689ed2cf_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d83a689ed2cf_8 6 3, check_d83a689ed2cf_8 6 4, check_d83a689ed2cf_8 5 3, check_d83a689ed2cf_8 5 6, check_d83a689ed2cf_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第十条　村民小组组长由村民小组会议推选，任期与村民委员会的任期相同，可以连选连任。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上参加，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_d83a689ed2cf_10 := moreThanHalf
theorem rule_d83a689ed2cf_10 (total yes : Nat) :
    check_d83a689ed2cf_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d83a689ed2cf_10 6 3, check_d83a689ed2cf_10 6 4, check_d83a689ed2cf_10 5 3, check_d83a689ed2cf_10 5 6, check_d83a689ed2cf_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第十二条　村民会议由本村十八周岁以上的村民组成，由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当及时召开村民会议。召集村民会议，应当提前十天通知村民，并告知会议内容。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。
提前量 · 「提前十天」
-/
def check_d83a689ed2cf_12 := leadDifference 10
theorem rule_d83a689ed2cf_12 (actual : Nat) : check_d83a689ed2cf_12 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_d83a689ed2cf_12 9, check_d83a689ed2cf_12 10, check_d83a689ed2cf_12 11) = (-1, 0, 1) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第十五条　村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表由村民委员会组织推选，按照每五户至十五户推选一人，或者由各村民小组按照分配名额推选。按户推选村民代表的，可以自愿联户推选，也可以按照住地划户推选；村民小组推选村民代表的,应当召开村民小组会议推选。
村民代表总人数不得少于二十五人，其任期与村民委员会成员的任期相同，可以连选连任。
数量下限 · 「不得少于二十五人」
-/
def check_d83a689ed2cf_15 := floorMet 25
theorem rule_d83a689ed2cf_15 (actual : Nat) : check_d83a689ed2cf_15 actual = true ↔ 25 - actual = 0 :=
  floor_gap 25 actual
example : (check_d83a689ed2cf_15 24, check_d83a689ed2cf_15 25, check_d83a689ed2cf_15 26) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第十七条　村民代表会议由村民委员会召集。村民代表会议每季度不少于一次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数通过。
数量下限 · 「不少于一次」
-/
def check_d83a689ed2cf_17 := floorMet 1
theorem rule_d83a689ed2cf_17 (actual : Nat) : check_d83a689ed2cf_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d83a689ed2cf_17 0, check_d83a689ed2cf_17 1, check_d83a689ed2cf_17 2) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文
第五条　残疾人事业经费列入本级财政预算，建立稳定的经费保障机制，并随着经济发展和财政收入增长逐步增加。
各级福利彩票公益金地方留存部分，每年应当按照不低于百分之十的比例用于残疾人康复、教育、就业、救助等福利事业。各级体育彩票公益金地方留存部分，每年应当按照不低于百分之五的比例用于发展残疾人体育事业。
财政、审计等部门应当加强对残疾人事业经费、彩票公益金、残疾人就业保障金、社会捐赠等资金使用情况的监督。
比例下限 · 「不低于百分之十」
-/
def check_b335d74bc9ca_5 := fractionMin 10 100
theorem rule_b335d74bc9ca_5 (total part : Nat) :
    check_b335d74bc9ca_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_b335d74bc9ca_5 100 9, check_b335d74bc9ca_5 100 10, check_b335d74bc9ca_5 100 11, check_b335d74bc9ca_5 0 0, check_b335d74bc9ca_5 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文
第二十八条　违反本办法规定有下列行为之一的，由县级以上渔业行政主管部门或者其所属的渔政监督管理机构按以下相应规定处罚：
（一）未依法取得养殖证、超越养殖证许可范围或者使用无效养殖证从事养殖生产的，责令补办养殖证或者拆除养殖设施。
（二）生产、销售含有毒有害物质的渔用饲料和渔药的，没收实物及违法所得，并处1万元以下的罚款。
（三）对未经批准在渔港港区进行工程建设或者从事渔港港埠经营业务的，责令限期补办手续，可并处1万元以下的罚款。
（四）非法采捕、收购、运输天然水域有重要经济价值的水生动植物亲体、卵、苗种的，没收实物及违法所得，并处5000元以下的罚款；对捕捉、收购、贩运、销售青蛙的，没收实物和违法所得，可并处相当于实物价值5倍以下的罚款。
罚款上限 · 「5000元以下的罚款」
-/
def check_0cb718d21210_28 := ceilingMet 500000
theorem rule_0cb718d21210_28 (actual : Nat) : check_0cb718d21210_28 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_0cb718d21210_28 499999, check_0cb718d21210_28 500000, check_0cb718d21210_28 500001) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文
第三十五条　违反本办法第二十条规定，销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品的，由烟草专卖行政主管部门予以没收并销毁，并处违法经营走私烟草专卖品货值一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2ebef7767791_35 := scaledBand 1 3
theorem rule_2ebef7767791_35 (base paid : Nat) :
    check_2ebef7767791_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2ebef7767791_35 101 100, check_2ebef7767791_35 101 101, check_2ebef7767791_35 101 303, check_2ebef7767791_35 101 304, check_2ebef7767791_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文
第三十条　实施《矿山安全法》第四十条规定的处罚为：
（一）未按规定对职工进行安全教育、培训，分配职工上岗作业和特种作业人员无证上岗的，责令立即改正，拒不改正的，可按每发现1人，处企业200元以下罚款；
（二）使用不符合国家安全标准或者行业安全标准的设备、器材、防护用品、安全检测仪器的，责令限期改正，并可处企业500元至1000元的罚款；
（三）未按规定提取或者使用安全技术措施专项费用的，责令改正，并可处以未提金额5％－10％的罚款；
（四）拒绝矿山安全监察人员现场检查或者在被检查时不如实反映情况以及发现事故隐患不予整改的，处企业1000元至10000元的罚款；
（五）隐瞒事故或未按规定及时报告矿山事故的，责令立即补报，并可按每迟报1日，处企业500元以下罚款；对伤亡人数每隐瞒少报1人，处企业2000元以下罚款。
矿山企业有上述各项行为之一，情节严重的，由安全生产监督管理部门提请县级以上人民政府决定责令停产整顿，对主管人员和直接责任人员由其所在单位或者上级主管机关给予行政处分。
罚款上限 · 「200元以下罚款」
-/
def check_1b9e4bea41df_30 := ceilingMet 20000
theorem rule_1b9e4bea41df_30 (actual : Nat) : check_1b9e4bea41df_30 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1b9e4bea41df_30 19999, check_1b9e4bea41df_30 20000, check_1b9e4bea41df_30 20001) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文
第三十二条　矿山企业忽视安全生产，造成责任事故的，对主管人员和直接责任人员给予行政处分，构成犯罪的，依法追究刑事责任；安全生产监督管理部门可按每重伤或死亡1人处企业10000元以下的罚款，并可以根据情节轻重，对有关责任人处200元至2000元的罚款。
罚款上限 · 「10000元以下的罚款」
-/
def check_1b9e4bea41df_32 := ceilingMet 1000000
theorem rule_1b9e4bea41df_32 (actual : Nat) : check_1b9e4bea41df_32 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_1b9e4bea41df_32 999999, check_1b9e4bea41df_32 1000000, check_1b9e4bea41df_32 1000001) = (true, true, false) := by decide

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文
第四十三条　鼓励和支持老年人开展文化体育活动，丰富精神文化生活。
各级人民政府应当规划、完善覆盖城乡的公共文化体育设施和场所，为老年人提供体育健身、书报阅读、科学普及、戏曲表演、影视观赏等公共文化体育服务。将体育彩票公益金不低于百分之十的比例用于发展老年体育事业。
比例下限 · 「不低于百分之十」
-/
def check_ae7d3f2562ee_43 := fractionMin 10 100
theorem rule_ae7d3f2562ee_43 (total part : Nat) :
    check_ae7d3f2562ee_43 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_ae7d3f2562ee_43 100 9, check_ae7d3f2562ee_43 100 10, check_ae7d3f2562ee_43 100 11, check_ae7d3f2562ee_43 0 0, check_ae7d3f2562ee_43 100 101) =
    (false, true, true, false, false) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第十七条　公路客运车辆、城市公交车辆、出租车、重型载货汽车、危险货物运输车辆的所属单位，应当在公安机关交通管理部门的指导和监督下，对其驾驶人员定期组织道路交通安全法律法规和相关知识的培训，每年培训时间不少于五天。
数量下限 · 「不少于五天」
-/
def check_c95c89e21102_17 := floorMet 5
theorem rule_c95c89e21102_17 (actual : Nat) : check_c95c89e21102_17 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c95c89e21102_17 4, check_c95c89e21102_17 5, check_c95c89e21102_17 6) = (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第二十二条　遇有大型群众性活动、大范围施工需要采取限制或者禁止通行措施，或者作出与公众道路交通活动直接有关的决定时，公安机关交通管理部门应当提前七日向社会公告。因工程建设需要中断国道、省道或者高速公路的，应当在省内或者省以上影响较大的新闻媒体上公告施工时间、期限及交通疏导措施。
提前量 · 「提前七日」
-/
def check_c95c89e21102_22 := leadDifference 7
theorem rule_c95c89e21102_22 (actual : Nat) : check_c95c89e21102_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_c95c89e21102_22 6, check_c95c89e21102_22 7, check_c95c89e21102_22 8) = (-1, 0, 1) := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文
第三十五条　违反本办法第二十二条第一款规定，破坏、侵占、毁损堤防、水闸、护岸、泵站、排水渠系等防洪排涝工程和气象、水文、通讯设施、测量标志以及防汛备用器材、物料的，责令停止违法行为，采取补救措施，可以处5万元以下的罚款；造成损坏的，依法承担民事责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下的罚款」
-/
def check_b04108c9d107_35 := ceilingMet 5000000
theorem rule_b04108c9d107_35 (actual : Nat) : check_b04108c9d107_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b04108c9d107_35 4999999, check_b04108c9d107_35 5000000, check_b04108c9d107_35 5000001) = (true, true, false) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第二十五条　就业困难人员包括：
（一）女性年满四十周岁或者男性年满五十周岁的失业人员；
（二）连续失业一年以上的人员；
（三）失地农民；
（四）城镇零就业家庭成员或者享受城镇居民最低生活保障的人员；
（五）农村零转移就业贫困家庭成员；
（六）毕业一年以上未就业的高校毕业生；
（七）残疾人；
（八）各级社会福利机构供养的成年孤儿和社会成年孤儿。
县级以上人民政府可以根据本地实际情况扩大援助范围。
年满周岁 · 「年满四十周岁」
-/
def check_436973e351c5_25 := floorMet 40
theorem rule_436973e351c5_25 (actual : Nat) : check_436973e351c5_25 actual = true ↔ 40 - actual = 0 :=
  floor_gap 40 actual
example : (check_436973e351c5_25 39, check_436973e351c5_25 40, check_436973e351c5_25 41) = (false, true, true) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第六条　居民委员会每届任期五年，届满应当及时举行换届选举。居民委员会成员可以连选连任。
因特殊情况需要提前或者延期换届选举的，由居民委员会提出申请，居民会议或者居民代表会议讨论通过后，经街道办事处报请县（市、区）人民政府批准。提前或者延期期限一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_a588f2b4c5d3_6 := ceilingMet 1
theorem rule_a588f2b4c5d3_6 (actual : Nat) : check_a588f2b4c5d3_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a588f2b4c5d3_6 0, check_a588f2b4c5d3_6 1, check_a588f2b4c5d3_6 2) = (true, true, false) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第十四条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
居民年龄的计算时间，以选举日为准。居民出生日期以居民身份证为准；无居民身份证的，以户口登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_a588f2b4c5d3_14 := floorMet 18
theorem rule_a588f2b4c5d3_14 (actual : Nat) : check_a588f2b4c5d3_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_a588f2b4c5d3_14 17, check_a588f2b4c5d3_14 18, check_a588f2b4c5d3_14 19) = (false, true, true) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第二十六条　居民选举委员会应当在投票前做好下列准备工作：
（一）提前五日公布选举日投票的具体时间、地点、投票方式；
（二）准备投票箱、选票和选举结果报告单；
（三）布置选举大会会场或者投票站，设立选票发放处、秘密写票处、投票处、代写处、计票处等；
（四）向居民公布或者说明投票方法和其他选举注意事项；
（五）完成其他有关工作。
投票箱应当符合安全、保密的要求；每个投票箱应当至少有两名监票人。
选票由县（市、区）或者街道居民委员会选举工作指导组统一印制，加盖居民选举委员会印章并签封。
候选人及其近亲属不得担任选举工作人员。
提前量 · 「提前五日」
-/
def check_a588f2b4c5d3_26 := leadDifference 5
theorem rule_a588f2b4c5d3_26 (actual : Nat) : check_a588f2b4c5d3_26 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_a588f2b4c5d3_26 4, check_a588f2b4c5d3_26 5, check_a588f2b4c5d3_26 6) = (-1, 0, 1) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第二十八条　选举期间外出的选民，可以书面委托本社区其他选民代为投票。每一选民接受的委托不得超过三人，且应当尊重委托人意愿。候选人不得接受委托投票。
委托人或者受托人应当在选举日的七日前，向居民选举委员会申请办理委托投票。居民选举委员会经核查确认委托有效后，发放委托投票证，并在选举日的五日前公布委托人和受委托人名单。
采取居民代表选举方式的，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_a588f2b4c5d3_28 := ceilingMet 3
theorem rule_a588f2b4c5d3_28 (actual : Nat) : check_a588f2b4c5d3_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a588f2b4c5d3_28 2, check_a588f2b4c5d3_28 3, check_a588f2b4c5d3_28 4) = (true, true, false) := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第二十五条　工会劳动法律监督员开展调查时，应当不少于两人；必要时，上级工会劳动法律监督委员会可以派员参与调查。
工会劳动法律监督员开展调查时，应当表明身份，做好调查笔录，经用人单位核阅后，由调查人员和用人单位的有关人员共同签名或者盖章。用人单位拒绝签名或者盖章的，应当在调查笔录上注明。
数量下限 · 「不少于两人」
-/
def check_72726385ed4a_25 := floorMet 2
theorem rule_72726385ed4a_25 (actual : Nat) : check_72726385ed4a_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_72726385ed4a_25 1, check_72726385ed4a_25 2, check_72726385ed4a_25 3) = (false, true, true) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第四十七条　违反本条例规定，未取得信息网络传播视听节目许可，擅自开展信息网络传播视听节目服务的，由县级以上人民政府广播电视行政部门给予警告、责令改正，没收违法所得，可以并处1万元以上3万元以下罚款；情节严重的，依法予以取缔，没收从事违法活动的设备，并处投资总额一倍以上二倍以下罚款。
违反本条例规定，未按照许可或者备案的事项开展信息网络传播视听节目服务的，由县级以上人民政府广播电视行政部门给予警告、责令改正，可以并处1万元以上3万元以下罚款；情节严重的，依法吊销许可证。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_361ff688f952_47 := scaledBand 1 2
theorem rule_361ff688f952_47 (base paid : Nat) :
    check_361ff688f952_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_361ff688f952_47 101 100, check_361ff688f952_47 101 101, check_361ff688f952_47 101 202, check_361ff688f952_47 101 203, check_361ff688f952_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第十五条　每年12月31日以前年满十八周岁的男性公民，都应当在当年进行初次兵役登记。公民初次兵役登记由其户籍所在地县级人民政府兵役机关负责。
县级人民政府兵役机关应当适时发布兵役登记公告，组织机关、团体、企业事业单位和乡镇人民政府、街道办事处，开展兵役登记宣传教育，对本单位和本行政区域的适龄男性公民进行初次兵役登记。
教育、公安、人力资源和社会保障、卫生健康、退役军人事务等部门，应当协助兵役机关开展初次兵役登记工作。
年满周岁 · 「年满十八周岁」
-/
def check_968c326561c4_15 := floorMet 18
theorem rule_968c326561c4_15 (actual : Nat) : check_968c326561c4_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_968c326561c4_15 17, check_968c326561c4_15 18, check_968c326561c4_15 19) = (false, true, true) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第三十二条　县级以上人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民及递补人员名单，公示期不少于五个工作日。
对被举报或者反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消其入伍资格，出现的缺额从递补人员中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_968c326561c4_32 := floorMet 5
theorem rule_968c326561c4_32 (actual : Nat) : check_968c326561c4_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_968c326561c4_32 4, check_968c326561c4_32 5, check_968c326561c4_32 6) = (false, true, true) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第四十八条　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府依法强制其履行兵役义务，处当年义务兵家庭优待金一倍以上二倍以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒，依法向社会公布。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_968c326561c4_48 := scaledBand 1 2
theorem rule_968c326561c4_48 (base paid : Nat) :
    check_968c326561c4_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_968c326561c4_48 101 100, check_968c326561c4_48 101 101, check_968c326561c4_48 101 202, check_968c326561c4_48 101 203, check_968c326561c4_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文
第二十一条　慈善组织应当按照募捐方案、捐赠协议约定的用途使用捐赠财产，不得擅自改变捐赠财产用途。
确需变更募捐方案规定的捐赠财产用途的，应当召开理事会作出决定，并在捐赠财产使用前报其登记的民政部门备案，同时向社会公开。
确需变更捐赠协议约定的捐赠财产用途的，应当事先征得捐赠人的同意；确实无法联系到捐赠人或者捐赠人死亡的，应当向社会公告，公告时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_43035e93b678_21 := floorMet 30
theorem rule_43035e93b678_21 (actual : Nat) : check_43035e93b678_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_43035e93b678_21 29, check_43035e93b678_21 30, check_43035e93b678_21 31) = (false, true, true) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第六条　村民委员会每届任期五年，届满应当及时举行换届选举。村民委员会成员可以连选连任。因特殊情况需要提前或者延期换届选举的，由村民委员会提出申请，村民会议或者村民代表会议讨论通过后，经乡镇人民政府报请县（市、区）人民政府批准。提前或者延期期限一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_1fce0984abe0_6 := ceilingMet 1
theorem rule_1fce0984abe0_6 (actual : Nat) : check_1fce0984abe0_6 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_1fce0984abe0_6 0, check_1fce0984abe0_6 1, check_1fce0984abe0_6 2) = (true, true, false) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第十四条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。村民年龄的计算时间，以选举日为准。村民出生日期以居民身份证为准；无居民身份证的，以户口登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_1fce0984abe0_14 := floorMet 18
theorem rule_1fce0984abe0_14 (actual : Nat) : check_1fce0984abe0_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_1fce0984abe0_14 17, check_1fce0984abe0_14 18, check_1fce0984abe0_14 19) = (false, true, true) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第二十三条　村民选举委员会应当在投票前做好下列准备工作：
（一）提前五日公布选举日投票的具体时间、地点、投票方式；
（二）准备投票箱、选票和选举结果报告单；
（三）布置选举大会会场或者投票站，设立选票发放处、秘密写票处、投票处、代写处、计票处等；
（四）向村民公布或者说明投票方法和其他选举注意事项；
（五）完成其他有关工作。
投票箱应当符合安全、保密的要求；每个投票箱应当至少有两名监票人。
选票由县（市、区）或者乡镇村民委员会选举工作指导组统一印制，加盖村民选举委员会印章并签封。
候选人及其近亲属不得担任选举工作人员。
提前量 · 「提前五日」
-/
def check_1fce0984abe0_23 := leadDifference 5
theorem rule_1fce0984abe0_23 (actual : Nat) : check_1fce0984abe0_23 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_1fce0984abe0_23 4, check_1fce0984abe0_23 5, check_1fce0984abe0_23 6) = (-1, 0, 1) := by decide

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文
第十一条　凡临时使用林地的，应报经县级以上林业主管部门批准，办理临时使用林地手续。
临时使用林地不得超过两年，并不得在临时使用的林地上修建永久性建筑物。
数量上限 · 「不得超过两年」
-/
def check_c5379a1fe1a7_11 := ceilingMet 2
theorem rule_c5379a1fe1a7_11 (actual : Nat) : check_c5379a1fe1a7_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c5379a1fe1a7_11 1, check_c5379a1fe1a7_11 2, check_c5379a1fe1a7_11 3) = (true, true, false) := by decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文
第十一条　森林资源流转的期限一般不得超过三十年，最长不得超过七十年；法律、行政法规另有规定的，从其规定。家庭承包经营的森林资源的流转期限不得超过承包期的剩余期限。流入方对森林资源进行再流转，流转合同有约定的，从其约定；没有约定的，应当征得原流出方同意。再流转期限不得超过上一次流转合同确定的剩余期限。
数量上限 · 「不得超过三十年」
-/
def check_e2a8a2e390c8_11 := ceilingMet 30
theorem rule_e2a8a2e390c8_11 (actual : Nat) : check_e2a8a2e390c8_11 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_e2a8a2e390c8_11 29, check_e2a8a2e390c8_11 30, check_e2a8a2e390c8_11 31) = (true, true, false) := by decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文
第三十一条　流入方进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，限期补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值二倍以上五倍以下罚款；拒不补种树木，或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门依法组织代为履行，代为履行所需费用由违法者承担。造成林地毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下罚款；拒不恢复植被和林业生产条件，或者恢复植被和林业生产条件不符合国家有关规定的，由县级以上人民政府林业主管部门依法组织代为履行，代为履行所需费用由违法者承担。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_e2a8a2e390c8_31 := scaledBand 2 5
theorem rule_e2a8a2e390c8_31 (base paid : Nat) :
    check_e2a8a2e390c8_31 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e2a8a2e390c8_31 101 201, check_e2a8a2e390c8_31 101 202, check_e2a8a2e390c8_31 101 505, check_e2a8a2e390c8_31 101 506, check_e2a8a2e390c8_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文
第十五条　民兵、预备役部队的教育，应当根据任务要求和人员特点，以提高民兵、预备役人员政治觉悟、增强国防观念和确保政治合格为目标，采取以连（分队）为单位集中教育与其他教育方式相结合的办法进行。基干民兵、预备役部队士兵每年集中教育的时间不少于16课时，普通民兵每年教育不少于2次。
数量下限 · 「不少于2次」
-/
def check_0a42eeb04ecb_15 := floorMet 2
theorem rule_0a42eeb04ecb_15 (actual : Nat) : check_0a42eeb04ecb_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0a42eeb04ecb_15 1, check_0a42eeb04ecb_15 2, check_0a42eeb04ecb_15 3) = (false, true, true) := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文
第三十一条　公民应当参加民兵、预备役组织而拒绝参加，民兵、预备役人员拒绝、逃避军事训练、战备执勤和军事机关组织的活动的，由其所在单位给予批评教育，责令改正；拒不改正的，由县级以上人民政府依照法律规定强制其履行兵役义务，并处以500元以下罚款。属于国家工作人员的，还可视情节给予行政处分。
专职人民武装干部和预备役部队预任军官玩忽职守、滥用职权，由主管部门给予批评教育、行政处分；情节严重触犯法律的，依法追究法律责任。
罚款上限 · 「500元以下罚款」
-/
def check_0a42eeb04ecb_31 := ceilingMet 50000
theorem rule_0a42eeb04ecb_31 (actual : Nat) : check_0a42eeb04ecb_31 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_0a42eeb04ecb_31 49999, check_0a42eeb04ecb_31 50000, check_0a42eeb04ecb_31 50001) = (true, true, false) := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第三十七条　违反本条例第二十五条第二款规定，气候可行性论证机构在气候可行性论证工作中不依法履行职责或者弄虚作假，致使气候可行性论证报告失实的，由县级以上气象主管机构责令改正，给予警告，并处所收费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_abc73e5515db_37 := scaledBand 1 3
theorem rule_abc73e5515db_37 (base paid : Nat) :
    check_abc73e5515db_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_abc73e5515db_37 101 100, check_abc73e5515db_37 101 101, check_abc73e5515db_37 101 303, check_abc73e5515db_37 101 304, check_abc73e5515db_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第二十一条　河道采砂许可证由省人民政府河道采砂主管部门统一印制，载明采砂单位或者个人的名称（姓名），采砂船舶（机具）名称、编号、功率，采砂地点、时限、开采范围、开采高程以及作业方式、现场清理方式、许可证有效期限等事项。
河道采砂许可证的有效期不得超过一年。河道采砂许可证的有效期届满或者累计采砂量达到规定开采量的，采砂单位和个人应当终止采砂行为，并按照规定对作业现场进行清理、修复；发证机关应当收回或者注销河道采砂许可证，并予以公告。
河道采砂许可证载明的事项发生变更的，被许可人应当及时向作出许可决定的河道采砂主管部门申请办理变更手续。
禁止伪造、涂改、买卖、出租、出借或者以其他方式非法转让河道采砂许可证。
数量上限 · 「不得超过一年」
-/
def check_4eae8bf072a2_21 := ceilingMet 1
theorem rule_4eae8bf072a2_21 (actual : Nat) : check_4eae8bf072a2_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4eae8bf072a2_21 0, check_4eae8bf072a2_21 1, check_4eae8bf072a2_21 2) = (true, true, false) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第三十八条　律师事务所拒绝法律援助机构的指派，不安排本所律师办理法律援助案件的，由司法行政部门给予警告、责令改正；情节严重的，责令停业整顿1个月以上3个月以下。
律师无正当理由拒绝接受、擅自终止法律援助案件或者办理法律援助案件收取财物的，由司法行政部门给予警告、责令改正，退还违法收取的财物，可并处所收财物价值1倍以上3倍以下的罚款；情节严重的，责令停止执业1个月以上3个月以下。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_09bf010a5a0e_38 := scaledBand 1 3
theorem rule_09bf010a5a0e_38 (base paid : Nat) :
    check_09bf010a5a0e_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_09bf010a5a0e_38 101 100, check_09bf010a5a0e_38 101 101, check_09bf010a5a0e_38 101 303, check_09bf010a5a0e_38 101 304, check_09bf010a5a0e_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十八条　违反本条例第五十一条规定，房屋出租人未依法报告承租的流动人口登记信息的，由公安机关给予警告，并责令限期改正；逾期不改正的，处500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_176346ce7c47_58 := ceilingMet 50000
theorem rule_176346ce7c47_58 (actual : Nat) : check_176346ce7c47_58 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_176346ce7c47_58 49999, check_176346ce7c47_58 50000, check_176346ce7c47_58 50001) = (true, true, false) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文
第三十九条　违反本条例规定，未办理测量标志使用许可手续擅自使用测量标志的，责令改正，并处1万元以下罚款。
罚款上限 · 「1万元以下罚款」
-/
def check_ee0d4604dfa3_39 := ceilingMet 1000000
theorem rule_ee0d4604dfa3_39 (actual : Nat) : check_ee0d4604dfa3_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_ee0d4604dfa3_39 999999, check_ee0d4604dfa3_39 1000000, check_ee0d4604dfa3_39 1000001) = (true, true, false) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第二十七条　从事开发建设商品房的经营者应当对商品房实行质量保修，屋面防水工程、下水道、有防水要求的卫生间、房间和外墙面的防渗漏保修期不得低于八年，保修期自房屋建筑工程竣工验收合格之日起计算，保修期内因维修产生的费用由经营者承担。在保修期内商品房因质量缺陷发生渗漏的，经营者应当在六个月内予以修复，并依法承担赔偿责任。
消费者在正式订立商品房买卖合同前改变购买意愿的，经营者应当全额退还收取的“订金”、“保证金”、“认筹金”等相关费用。收取定金的，经营者应当书面向消费者进行风险提示。
数量下限 · 「不得低于八年」
-/
def check_95bd2cc527c3_27 := floorMet 8
theorem rule_95bd2cc527c3_27 (actual : Nat) : check_95bd2cc527c3_27 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_95bd2cc527c3_27 7, check_95bd2cc527c3_27 8, check_95bd2cc527c3_27 9) = (false, true, true) := by decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文
第二十条　湖泊保护范围包括湖泊保护区和湖泊控制区。
湖泊保护区按照湖泊设计洪水位划定，包括湖堤、湖泊水体、湖盆、湖洲、湖滩、湖心岛屿等。湖泊设计洪水位以外区域对湖泊保护有重要作用的，划为湖泊保护区。城市规划区内的湖泊，湖泊设计洪水位以外不少于50米的区域划为湖泊保护区。
湖泊控制区在湖泊保护区外围根据湖泊保护的需要划定，原则上不少于保护区外围500米的范围。
数量下限 · 「不少于50米」
-/
def check_a6386d3bf255_20 := floorMet 50
theorem rule_a6386d3bf255_20 (actual : Nat) : check_a6386d3bf255_20 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_a6386d3bf255_20 49, check_a6386d3bf255_20 50, check_a6386d3bf255_20 51) = (false, true, true) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第二十条　燃气经营企业应当遵守下列规定：（一）向燃气用户持续、稳定、安全供应燃气，其气质、压力、计量、残液量等符合国家标准；（二）按照燃气服务标准公示服务项目、业务流程、收费标准、网上业务办理渠道、服务和抢修电话以及供用气条件、燃气气质等服务内容，并为燃气用户查询、缴费和其他活动提供便利；（三）与燃气用户签订供用气合同，建立燃气用户档案，制定安全用气规则，向燃气用户发放燃气安全使用手册，进行安全用气、节约用气知识宣传；（四）对燃气用户用气环境、燃气设施每年进行不少于一次的免费安全检查，做好记录并建立完整的检查档案，安全检查结果应当以书面或者数据电文方式告知燃气用户，督促、指导燃气用户及时消除安全隐患；（五）接到安装、改装、拆除、迁移用户燃气设施的申请后，符合条件的及时办理；（六）接到燃气用户报修，应当在二十四小时内现场维修；接到燃气泄漏报告时，提示燃气用户采取应对措施，并立即派人进行现场处置；（七）开展燃气管道等燃气设施运行状况检测检查及安全条件核查；（八）建立健全燃气安全管理制度、安全风险分级管控和隐患排查治理双重预防机制、事故隐患内部报告奖励制度等，定期对职工进行安全教育和技能培训；（九）定期评估本企业的安全生产条件，按照国家规定提取和使用安全生产费用，确保安全生产投入；（十）法律、法规的其他规定。燃气从业人员应当参加相应的职业培训，具备相应的职业技能；上门服务时应当文明、规范，佩戴统一标志，并出示有效工作证件。
数量下限 · 「不少于一次」
-/
def check_1b1bd60fbc4c_20 := floorMet 1
theorem rule_1b1bd60fbc4c_20 (actual : Nat) : check_1b1bd60fbc4c_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1b1bd60fbc4c_20 0, check_1b1bd60fbc4c_20 1, check_1b1bd60fbc4c_20 2) = (false, true, true) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第二十三条　因管道施工、检修等非突发原因确需临时调整供气量或者暂停供气的，管道燃气经营企业应当将作业时间、影响区域和恢复供气的时间提前四十八小时向燃气管理部门报告并通知燃气用户；非必要不在用气高峰时段暂停供气。暂停供气的时间一般不得超过二十四小时。因突发原因影响供气的，燃气经营企业应当在组织抢修的同时及时通知燃气用户，并尽快恢复供气。恢复供气的时间不得安排在二十二时至次日六时之间。
数量上限 · 「不得超过二十四小时」
-/
def check_1b1bd60fbc4c_23 := ceilingMet 24
theorem rule_1b1bd60fbc4c_23 (actual : Nat) : check_1b1bd60fbc4c_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_1b1bd60fbc4c_23 23, check_1b1bd60fbc4c_23 24, check_1b1bd60fbc4c_23 25) = (true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第二十七条　燃气经营企业停业、歇业的，应当提前九十个工作日向所在地燃气管理部门报告，经批准方可停业、歇业。燃气管理部门、燃气经营企业应当事先对燃气用户的正常用气作出妥善安排并告知燃气用户。
提前量 · 「提前九十个工作日」
-/
def check_1b1bd60fbc4c_27 := leadDifference 90
theorem rule_1b1bd60fbc4c_27 (actual : Nat) : check_1b1bd60fbc4c_27 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_1b1bd60fbc4c_27 89, check_1b1bd60fbc4c_27 90, check_1b1bd60fbc4c_27 91) = (-1, 0, 1) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二十七条　业主委员会由业主大会依法选举产生，对其负责、受其监督。业主委员会委员名单应当在物业区域内显著位置公告。
业主委员会由五至十一人单数组成，每届任期不超过五年，可以连选连任。业主委员会主任、副主任由业主委员会在业主委员会委员中推选产生。
业主委员会委员只能由业主担任并履行职责，不得由他人代理。业主委员会委员出现空缺时，应当按照规定及时补足；缺额人数超过委员总人数百分之五十的，应当重新选举业主委员会。
数量上限 · 「不超过五年」
-/
def check_298c3d502484_27 := ceilingMet 5
theorem rule_298c3d502484_27 (actual : Nat) : check_298c3d502484_27 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_298c3d502484_27 4, check_298c3d502484_27 5, check_298c3d502484_27 6) = (true, true, false) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第四十一条　住宅物业的建设单位在业主、业主大会首次选聘物业服务企业前，应当采取招标投标方式公开选聘前期物业服务企业。投标人少于三个或者住宅面积不超过三万平方米的，经房产行政主管部门批准，可以采取协议方式选聘前期物业服务企业。建设单位选聘前期物业服务企业应当接受街道办事处、乡镇人民政府监督。
业主购买住宅物业后，建设单位更换前期物业服务企业的，应当征得半数以上业主同意。
建设单位应当与选聘的物业服务企业签订前期物业服务合同，并报房产行政主管部门备案。
比例下限 · 「半数以上」
-/
def check_298c3d502484_41 := fractionMin 1 2
theorem rule_298c3d502484_41 (total part : Nat) :
    check_298c3d502484_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_298c3d502484_41 2 0, check_298c3d502484_41 2 1, check_298c3d502484_41 2 2, check_298c3d502484_41 0 0, check_298c3d502484_41 2 3) =
    (false, true, true, false, false) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第五十四条　物业区域内按照建设工程规划许可证确定且初始登记所有权人为建设单位的停车位、车库的归属，由当事人通过销售、附赠或者出租等方式约定，不得销售给业主以外的单位和个人。优先满足业主需要后对外出租的，每次租赁期限不得超过一年。
物业区域内占用业主共有道路或者场地用于停放车辆的车位，属于全体业主共有，其分配、使用及收费管理具体事项由业主大会决定；建设单位、物业服务企业不得销售或者变相销售。
数量上限 · 「不得超过一年」
-/
def check_298c3d502484_54 := ceilingMet 1
theorem rule_298c3d502484_54 (actual : Nat) : check_298c3d502484_54 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_298c3d502484_54 0, check_298c3d502484_54 1, check_298c3d502484_54 2) = (true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第十二条　电梯井道、底坑、机房等建设工程设计施工及电梯选型配置，应当符合法律、法规、建筑设计规范、特种设备安全技术规范及相关标准等规定，满足消防、防水、隔音、应急救援、无障碍通行等要求，确保电梯建设工程质量和安全。
建设单位应当按照规定将施工图设计文件送施工图审查机构审查；建设工程竣工验收后，建设单位应当将电梯相关资料移交城建档案管理机构。
施工单位应当保证电梯井道、底坑、机房等建（构）筑物、附属设施的防渗漏保修期限不少于五年，保修期限自工程竣工验收合格之日起计算。
数量下限 · 「不少于五年」
-/
def check_12ea15f0c5c4_12 := floorMet 5
theorem rule_12ea15f0c5c4_12 (actual : Nat) : check_12ea15f0c5c4_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_12ea15f0c5c4_12 4, check_12ea15f0c5c4_12 5, check_12ea15f0c5c4_12 6) = (false, true, true) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二十四条　电梯维护保养单位应当履行下列义务：
（一）按照一梯一档的要求建立维护保养档案，制定电梯维护保养计划、方案，明确维护保养重点；
（二）在维护保养现场做好安全警示和安全防护措施，通知电梯使用管理单位并接受其现场监督；
（三）在电梯轿厢等显著位置公示维护保养信息，公示内容应当包括维护保养单位、维护保养人员、维护保养签到信息、维护保养结果、下次维护保养时间等信息；
（四）建立二十四小时应急救援制度，保证应急救援电话畅通，接到电梯困人故障或者事故通知后，其维护保养人员应当立即赶赴现场实施救援，确保主城区抵达时间不超过三十分钟，其他区域一般不超过一小时；
（五）发现电梯存在严重事故隐患或者严重故障时，立即通知电梯使用管理单位停止使用电梯；
（六）法律、法规规定的其他义务。
数量上限 · 「不超过一小时」
-/
def check_12ea15f0c5c4_24 := ceilingMet 1
theorem rule_12ea15f0c5c4_24 (actual : Nat) : check_12ea15f0c5c4_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_12ea15f0c5c4_24 0, check_12ea15f0c5c4_24 1, check_12ea15f0c5c4_24 2) = (true, true, false) := by decide

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文
第三十六条　违反本条例第十七条第二款规定，擅自移动、刻划、涂污或者损毁遗址保护标志和界桩等文物保护设施的，由天门市人民政府文物行政部门给予警告，责令恢复原状，可以并处500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_a11a0060db5d_36 := ceilingMet 50000
theorem rule_a11a0060db5d_36 (actual : Nat) : check_a11a0060db5d_36 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_a11a0060db5d_36 49999, check_a11a0060db5d_36 50000, check_a11a0060db5d_36 50001) = (true, true, false) := by decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文
第七条　采矿权申请人应在矿区范围保留期内办理矿山建设项目立项和企业设立手续，编制可行性研究报告或者矿产资源开发利用方案。
矿区范围保留期：大型矿山为三年，中型矿山为二年，小型矿山为一年，在矿区范围保留期内不能完成规定的工作，可在期满前三个月内向地质矿产管理部门申请延长矿区范围保留期。保留期延长不得超过一年。
采矿权申请人逾期不申请延长矿区范围保留期，视为自动放弃。
数量上限 · 「不得超过一年」
-/
def check_5816917c217b_7 := ceilingMet 1
theorem rule_5816917c217b_7 (actual : Nat) : check_5816917c217b_7 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_5816917c217b_7 0, check_5816917c217b_7 1, check_5816917c217b_7 2) = (true, true, false) := by decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文
第十二条　采矿许可证有效期按矿山建设规模确定，大型以上的不超过三十年，中型的不超过二十年，小型的不超过十年。
数量上限 · 「不超过三十年」
-/
def check_5816917c217b_12 := ceilingMet 30
theorem rule_5816917c217b_12 (actual : Nat) : check_5816917c217b_12 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_5816917c217b_12 29, check_5816917c217b_12 30, check_5816917c217b_12 31) = (true, true, false) := by decide

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文
第十九条　推进职务科技成果权属改革，利用财政性资金设立的科学技术研究开发机构、高等学校等单位，在不损害国家安全、国家利益和重大社会公共利益的情况下，可以将职务科技成果所有权或者长期使用权赋予科技成果完成人或者团队。赋予科技成果完成人或者团队长期使用权的，许可使用期限不少于十年。
省人民政府财政、国有资产监督管理、科学技术主管部门应当探索国有科技成果类无形资产在国有资产管理中实行单列管理制度，在资产评估、入账、考核、处置等方面改革创新。
数量下限 · 「不少于十年」
-/
def check_b5e8166d7f08_19 := floorMet 10
theorem rule_b5e8166d7f08_19 (actual : Nat) : check_b5e8166d7f08_19 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b5e8166d7f08_19 9, check_b5e8166d7f08_19 10, check_b5e8166d7f08_19 11) = (false, true, true) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第十三条　生产药品和配制制剂必须有真实、完整和规范的生产（配制）记录、检验记录；各种记录应当保存至药品有效期满后一年，但不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_85d358200c7f_13 := floorMet 3
theorem rule_85d358200c7f_13 (actual : Nat) : check_85d358200c7f_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_85d358200c7f_13 2, check_85d358200c7f_13 3, check_85d358200c7f_13 4) = (false, true, true) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第三十七条　完善和实施药品储备制度，保障重大灾情、疫情等突发事件的药品供应。
接受捐赠或者赈灾药品的，应当报当地药品监督管理部门备案。药品监督管理部门应当对药品进行检查抽验。
捐赠和赈灾的药品实际有效期不得少于六个月。法律、法规另有规定的，从其规定。
数量下限 · 「不得少于六个月」
-/
def check_85d358200c7f_37 := floorMet 6
theorem rule_85d358200c7f_37 (actual : Nat) : check_85d358200c7f_37 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_85d358200c7f_37 5, check_85d358200c7f_37 6, check_85d358200c7f_37 7) = (false, true, true) := by decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文
第二十七条　各部门及其所属单位采用建设方式配置资产的，应当在建设项目竣工验收合格后及时办理资产交付手续，并在规定期限内办理竣工财务决算，期限最长不得超过一年。
各部门及其所属单位对已交付但未办理竣工财务决算的建设项目，应当按照会计制度估计价值入账，待办理竣工决算后再按照实际成本确认资产价值。
数量上限 · 「最长不得超过一年」
-/
def check_c95021a4b8fc_27 := ceilingMet 1
theorem rule_c95021a4b8fc_27 (actual : Nat) : check_c95021a4b8fc_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c95021a4b8fc_27 0, check_c95021a4b8fc_27 1, check_c95021a4b8fc_27 2) = (true, true, false) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文
第二十七条　违反本条例规定，制造、修理、销售或者进口计量器具的，责令其停止制造、修理、销售或者进口，没收违法所得，并按照以下规定执行：
（一）违反本条例第八条第一项和第二项、第九条第一项规定之一的，没收计量器具，可并处违法所得百分之十以上百分之五十以下的罚款；
（二）违反本条例第九条第四项规定的，没收计量器具，可并处违法所得一倍以上三倍以下的罚款；
（三）违反本条例第十条规定的，封存其计量器具，责令补办型式批准手续，可并处相当于进口或者销售额百分之十以上百分之三十以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_419863ec2cee_27 := scaledBand 1 3
theorem rule_419863ec2cee_27 (base paid : Nat) :
    check_419863ec2cee_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_419863ec2cee_27 101 100, check_419863ec2cee_27 101 101, check_419863ec2cee_27 101 303, check_419863ec2cee_27 101 304, check_419863ec2cee_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第四十四条　暂扣道路运输经营许可证件期限不得超过30日。被运管机构暂扣道路运输经营许可证件的，应当立即停止相关经营活动或者予以整改，拒不停止或者不予整改的，运管机构应当吊销其道路运输经营许可证件。
数量上限 · 「不得超过30日」
-/
def check_6c94a8a8a5c2_44 := ceilingMet 30
theorem rule_6c94a8a8a5c2_44 (actual : Nat) : check_6c94a8a8a5c2_44 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_6c94a8a8a5c2_44 29, check_6c94a8a8a5c2_44 30, check_6c94a8a8a5c2_44 31) = (true, true, false) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第三十三条　快递企业在经营许可期内不得擅自中断、停止经营快递业务。确需临时歇业的，应当提前15日向所在地的邮政管理部门书面报告，同时在营业场所及有关媒体上公告。终止经营快递业务的，还应当交回快递业务经营许可证并办理注销手续。
快递企业在中断、停止经营快递业务之前，对尚未投递的快件，应当按照国务院邮政管理部门的规定妥善处理。
提前量 · 「提前15日」
-/
def check_2c9507505cfe_33 := leadDifference 15
theorem rule_2c9507505cfe_33 (actual : Nat) : check_2c9507505cfe_33 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_2c9507505cfe_33 14, check_2c9507505cfe_33 15, check_2c9507505cfe_33 16) = (-1, 0, 1) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第十六条　本条例所称集体协商代表（以下统称协商代表），是指按照本条例规定的程序产生，有权代表本方利益进行集体协商的人员。
集体协商双方的代表人数应当对等，每方不少于三人，并各自确定一名首席代表。职工二百人以上的用人单位以及区域性、行业性集体协商的协商代表人数每方不少于五人。
职工一方协商代表中应当有相应比例的生产一线岗位职工代表；女性、残疾人职工较多的用人单位，职工一方的协商代表中应当有相应比例的代表。
使用被派遣劳动者较多的用工单位，应当有被派遣劳动者代表参加集体协商会议，听取其意见建议，保障被派遣劳动者合法权益。
数量下限 · 「不少于三人」
-/
def check_a22c73038ed0_16 := floorMet 3
theorem rule_a22c73038ed0_16 (actual : Nat) : check_a22c73038ed0_16 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_a22c73038ed0_16 2, check_a22c73038ed0_16 3, check_a22c73038ed0_16 4) = (false, true, true) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第十七条　职工一方的协商代表由本单位工会选派，首席代表由本单位工会负责人担任或者从协商代表中民主推举产生；尚未建立工会的，职工一方的协商代表可以在上一级工会指导下由职工民主推举产生，首席代表从协商代表中民主推举产生。职工一方的协商代表应当经本单位半数以上职工或者职工代表同意。
用人单位一方的协商代表由本单位法定代表人指派，首席代表由单位法定代表人担任或由其书面委托其他管理人员担任。
集体协商双方首席代表可以书面委托本单位以外的专业人员作为本方协商代表，委托人数不得超过本方协商代表的三分之一。
比例下限 · 「半数以上」
-/
def check_a22c73038ed0_17 := fractionMin 1 2
theorem rule_a22c73038ed0_17 (total part : Nat) :
    check_a22c73038ed0_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_a22c73038ed0_17 2 0, check_a22c73038ed0_17 2 1, check_a22c73038ed0_17 2 2, check_a22c73038ed0_17 0 0, check_a22c73038ed0_17 2 3) =
    (false, true, true, false, false) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第二十八条　集体协商双方意见达成一致的，应当形成集体合同草案；意见未达成一致的，经双方同意，可以中止协商，并应当商定下次协商的时间、地点等事项。协商中止期限累计不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_a22c73038ed0_28 := ceilingMet 30
theorem rule_a22c73038ed0_28 (actual : Nat) : check_a22c73038ed0_28 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_a22c73038ed0_28 29, check_a22c73038ed0_28 30, check_a22c73038ed0_28 31) = (true, true, false) := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第二十条　县级以上人民政府文化主管部门可以建立由较高学术水平和良好职业道德的专家组成的非物质文化遗产专家库。
专家评审小组和专家评审委员会从非物质文化遗产专家库中随机选择相关领域的专家组成。未建立非物质文化遗产专家库的，从相关领域选择专家组成。
专家评审小组成员一般不得同时担任专家评审委员会成员。县级专家评审委员会组成人数不足七人的，专家评审小组成员可以参加专家评审委员会，但不得超过三人。
数量上限 · 「不得超过三人」
-/
def check_2bdfbe7f95fd_20 := ceilingMet 3
theorem rule_2bdfbe7f95fd_20 (actual : Nat) : check_2bdfbe7f95fd_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2bdfbe7f95fd_20 2, check_2bdfbe7f95fd_20 3, check_2bdfbe7f95fd_20 4) = (true, true, false) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第十条　电力行政主管部门依法配备电力监督检查人员。电力监督检查人员有权向电力企业或者用户了解有关执行电力法律、法规的情况，查阅有关资料，并进入现场进行检查，发现窃电行为，有权制止和查处。
电力监督检查人员进行检查时不得少于2人，并应当出示行政执法证件。
数量下限 · 「不得少于2人」
-/
def check_a86c08691218_10 := floorMet 2
theorem rule_a86c08691218_10 (actual : Nat) : check_a86c08691218_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a86c08691218_10 1, check_a86c08691218_10 2, check_a86c08691218_10 3) = (false, true, true) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第二十四条　对本条例第二条规定的窃电行为，由电力行政主管部门责令停止违法行为，追缴电费并处以应交电费5倍以下罚款。
单位窃电的，除按照本条第一款规定处罚外，对实施窃电行为的单位予以公告；对单位直接负责的主管人员和其他直接责任人员处以警告，情节严重的，处以1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_a86c08691218_24 := ceilingMet 100000
theorem rule_a86c08691218_24 (actual : Nat) : check_a86c08691218_24 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_a86c08691218_24 99999, check_a86c08691218_24 100000, check_a86c08691218_24 100001) = (true, true, false) := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文
第十条　申请设立风景名胜区的人民政府应当组织有关部门对补偿方案进行论证并征求利益相关方意见，征求意见期限不得少于三十日；必要时应当组织财产的所有权人、使用权人和公众代表听证。
数量下限 · 「不得少于三十日」
-/
def check_bb41621a16cb_10 := floorMet 30
theorem rule_bb41621a16cb_10 (actual : Nat) : check_bb41621a16cb_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bb41621a16cb_10 29, check_bb41621a16cb_10 30, check_bb41621a16cb_10 31) = (false, true, true) := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文
第十六条　风景名胜区规划报送批准前，组织编制机关应当依法将规划草案予以公示。公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_bb41621a16cb_16 := floorMet 30
theorem rule_bb41621a16cb_16 (actual : Nat) : check_bb41621a16cb_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bb41621a16cb_16 29, check_bb41621a16cb_16 30, check_bb41621a16cb_16 31) = (false, true, true) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第十二条　食品生产经营者采购食品、食品添加剂、食品相关产品时应当按照规定向供货者索取可追溯的销售凭证和查验质量合格证明文件，并查验其营业执照、生产经营许可证，每年复核不少于一次。
采购婴幼儿配方乳粉应当按照批次查验质量合格证明文件。
实行统一配送经营方式的食品经营企业，其分支机构应当建立配送食品台账；采用电子化管理的，应当保证各分支机构可以在其经营场所查询食品台账。
数量下限 · 「不少于一次」
-/
def check_73230c315ebb_12 := floorMet 1
theorem rule_73230c315ebb_12 (actual : Nat) : check_73230c315ebb_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_73230c315ebb_12 0, check_73230c315ebb_12 1, check_73230c315ebb_12 2) = (false, true, true) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第十三条　食品生产经营者应当按照国家有关规定和食品安全标准使用食品添加剂，不得超范围、超限量使用。
食品生产经营者应当建立食品添加剂使用记录制度，如实记录使用食品添加剂的名称、使用范围、使用量、使用日期等事项，并在其生产经营场所进行公示。记录保存期限不得少于二年。
食品生产经营者贮存食品添加剂，应当使用专用贮存设施，并标示“食品添加剂”字样。
数量下限 · 「不得少于二年」
-/
def check_73230c315ebb_13 := floorMet 2
theorem rule_73230c315ebb_13 (actual : Nat) : check_73230c315ebb_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_73230c315ebb_13 1, check_73230c315ebb_13 2, check_73230c315ebb_13 3) = (false, true, true) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第三十七条　食品生产加工小作坊采购食品原料、食品添加剂、食品相关产品，应当查验供货者的许可证和产品合格证明，建立进货台账，如实记录供货者的名称、地址、联系方式、采购数量和时间等内容。
食品生产加工小作坊应当建立生产销售台账，如实记录生产销售食品的名称、规格、数量、生产日期、保质期、销售日期、销售去向等内容。
进货和生产销售台账保存期限不得少于食品保质期满后六个月；没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_73230c315ebb_37 := floorMet 1
theorem rule_73230c315ebb_37 (actual : Nat) : check_73230c315ebb_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_73230c315ebb_37 0, check_73230c315ebb_37 1, check_73230c315ebb_37 2) = (false, true, true) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第十七条　高速公路养护作业应当科学调度、统筹安排，确定合理的施工时间和工期，减少对车辆通行的影响。高速公路养护作业需要半幅封闭或者中断交通的，高速公路经营管理者应当报省人民政府交通运输主管部门和省公安机关交通管理部门同意，除紧急情况外，提前五天向社会公告，并在高速公路入口处设置公告牌，公告应当包含封闭或者中断交通的原因和施工的具体期限以及交通分流的线路。
高速公路养护作业，应当在作业地点设置规范的施工、限速和导向等交通标志，作业人员应当穿着统一的安全标志服，其车辆、机械应当安装示警灯，喷涂明显的标志图案，作业时应当开启示警灯和危险报警闪光灯。过往车辆应当按照设置的导向标志行驶，注意避让作业车辆、机械和人员。
提前量 · 「提前五天」
-/
def check_b3ba3e7c2f82_17 := leadDifference 5
theorem rule_b3ba3e7c2f82_17 (actual : Nat) : check_b3ba3e7c2f82_17 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_b3ba3e7c2f82_17 4, check_b3ba3e7c2f82_17 5, check_b3ba3e7c2f82_17 6) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
