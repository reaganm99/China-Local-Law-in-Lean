import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文
第十二条　政府设立的高等学校、科研机构按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将专利转让、许可给他人实施的，从该项专利转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）将专利作价投资的，从该项专利形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将专利自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项专利的营业利润中提取不低于百分之十的比例。
鼓励高等学校、科研机构、符合条件的企业等通过赋予职务发明创造的发明人、设计人所有权或者长期使用权等方式实施激励。
比例下限 · 「不低于百分之十」
-/
def check_e0c05f06098e_12 := fractionMin 10 100
theorem rule_e0c05f06098e_12 (total part : Nat) :
    check_e0c05f06098e_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_e0c05f06098e_12 100 9, check_e0c05f06098e_12 100 10, check_e0c05f06098e_12 100 11, check_e0c05f06098e_12 0 0, check_e0c05f06098e_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文
第十一条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当向学校提出申请，并附具县(市、区)人民政府教育行政部门指定的医疗机构的检查证明，报当地乡镇人民政府或者县（市、区）人民政府教育行政部门批准。延缓入学、休学的期限一般不得超过一年。期满后仍不能就学的，应当重新提出申请。
年满周岁 · 「年满六周岁」
-/
def check_98ff8c4e68c3_11 := floorMet 6
theorem rule_98ff8c4e68c3_11 (actual : Nat) : check_98ff8c4e68c3_11 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_98ff8c4e68c3_11 5, check_98ff8c4e68c3_11 6, check_98ff8c4e68c3_11 7) = (false, true, true) := by decide

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文
第四条　乡镇人民代表大会会议**一**般每年举行两次。
遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，乡镇人民代表大会主席团可以另行决定，并予以公布。
乡镇人民代表大会主席团认为必要，或者经过五分之一以上的代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议会期不少于一天，有选举事项时可以适当延长。临时举行的乡镇人民代表大会会议会期，不受上述时间限制。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
数量下限 · 「不少于一天」
-/
def check_f76d631a3164_4 := floorMet 1
theorem rule_f76d631a3164_4 (actual : Nat) : check_f76d631a3164_4 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f76d631a3164_4 0, check_f76d631a3164_4 1, check_f76d631a3164_4 2) = (false, true, true) := by decide

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文
第八条　乡镇人民代表大会举行会议的时候，由主席团主持会议并负责召集下一次的本级人民代表大会会议。
主席团一般由七人至十一人组成。代表人数在九十人以上的乡镇，主席团成员不超过十三人。
乡镇人民代表大会主席、副主席为主席团的成员。
主席团的决定，以主席团成员的过半数通过。
数量上限 · 「不超过十三人」
-/
def check_f76d631a3164_8 := ceilingMet 13
theorem rule_f76d631a3164_8 (actual : Nat) : check_f76d631a3164_8 actual = true ↔ actual - 13 = 0 :=
  ceiling_excess 13 actual
example : (check_f76d631a3164_8 12, check_f76d631a3164_8 13, check_f76d631a3164_8 14) = (true, true, false) := by decide

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文
第十五条　乡镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由本级人民代表大会主席团交有关机关和组织研究办理，能够在会议期间答复的，应及时答复；需要进一步研究办理的，有关机关和组织应负责在大会闭会之日起两个月内，遇有特殊情况至迟不超过四个月，予以答复。办理情况由乡镇人民代表大会主席团向人民代表大会报告，并予以公开。
数量上限 · 「不超过四个月」
-/
def check_f76d631a3164_15 := ceilingMet 4
theorem rule_f76d631a3164_15 (actual : Nat) : check_f76d631a3164_15 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_f76d631a3164_15 3, check_f76d631a3164_15 4, check_f76d631a3164_15 5) = (true, true, false) := by decide

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文
第二十五条　大会全体会议表决议案，由全体代表的过半数通过。
会议表决议案采用投票方式、举手方式或者其他方式，由主席团决定。
表决结果由会议执行主席当场宣布。
过半数 · 「过半数」
-/
def check_f76d631a3164_25 := moreThanHalf
theorem rule_f76d631a3164_25 (total yes : Nat) :
    check_f76d631a3164_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f76d631a3164_25 6 3, check_f76d631a3164_25 6 4, check_f76d631a3164_25 5 3, check_f76d631a3164_25 5 6, check_f76d631a3164_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文
第十八条　建立健全县（市、区）人民政府工作部门与乡镇人民政府之间履职双向考核评议制度。
对县（市、区）人民政府工作部门及其派出机构的考核，应当将乡镇人民政府的意见作为重要依据。乡镇人民政府对县（市、区）人民政府工作部门的评价结果，占被考核部门考核权重的比例不低于百分之三十；对部门派出机构的评价结果，占被考核派出机构考核权重的比例不低于百分之六十。
对乡镇人民政府的考核，应当征求县（市、区）人民政府工作部门和该乡镇辖区内基层群众性自治组织、居民、企业事业单位等各方意见。
比例下限 · 「不低于百分之三十」
-/
def check_4b1bbe0b176b_18 := fractionMin 30 100
theorem rule_4b1bbe0b176b_18 (total part : Nat) :
    check_4b1bbe0b176b_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_4b1bbe0b176b_18 100 29, check_4b1bbe0b176b_18 100 30, check_4b1bbe0b176b_18 100 31, check_4b1bbe0b176b_18 0 0, check_4b1bbe0b176b_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第二十九条　劳动者年满十六周岁，可以通过人力资源服务机构、人力资源招聘活动、人力资源信息网络等求职。
年满周岁 · 「年满十六周岁」
-/
def check_f5bceec54f28_29 := floorMet 16
theorem rule_f5bceec54f28_29 (actual : Nat) : check_f5bceec54f28_29 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_f5bceec54f28_29 15, check_f5bceec54f28_29 16, check_f5bceec54f28_29 17) = (false, true, true) := by decide

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文
第十八条　省人民代表大会常务委员会对重大事项作出的决议、决定，有关机关应当认真执行，并在决议、决定规定的期限内向省人民代表大会常务委员会报告执行情况。执行情况可以在年度工作报告中集中报告，或者在有关专项工作报告中报告，对需要较长时间办理的，可以分阶段报告。
省人民代表大会常务委员会讨论重大事项的报告，不需要作出相应决议、决定的，经主任会议决定，由省人民代表大会常务委员会有关工作机构将审议意见转送报告机关。报告机关应当自收到审议意见之日起三个月内，遇有特殊情况的至迟不超过六个月向省人民代表大会常务委员会报告办理结果。
数量上限 · 「不超过六个月」
-/
def check_015d39ae1895_18 := ceilingMet 6
theorem rule_015d39ae1895_18 (actual : Nat) : check_015d39ae1895_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_015d39ae1895_18 5, check_015d39ae1895_18 6, check_015d39ae1895_18 7) = (true, true, false) := by decide

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文
第六条　常务委员会举行会议时，常务委员会组成人员应当出席会议；因病或者其他特殊原因不能出席会议的，应当在会议召开前履行书面请假手续，通过常务委员会办公厅按照程序办理。
常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经常务委员会主任会议研究决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_0328901fc30f_6 := moreThanHalf
theorem rule_0328901fc30f_6 (total yes : Nat) :
    check_0328901fc30f_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0328901fc30f_6 6 3, check_0328901fc30f_6 6 4, check_0328901fc30f_6 5 3, check_0328901fc30f_6 5 6, check_0328901fc30f_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文
第三十五条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_0328901fc30f_35 := moreThanHalf
theorem rule_0328901fc30f_35 (total yes : Nat) :
    check_0328901fc30f_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0328901fc30f_35 6 3, check_0328901fc30f_35 6 4, check_0328901fc30f_35 5 3, check_0328901fc30f_35 5 6, check_0328901fc30f_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第七条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_54d1c01650ec_7 := fractionMin 2 3
theorem rule_54d1c01650ec_7 (total part : Nat) :
    check_54d1c01650ec_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_54d1c01650ec_7 3 1, check_54d1c01650ec_7 3 2, check_54d1c01650ec_7 3 3, check_54d1c01650ec_7 0 0, check_54d1c01650ec_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第十四条　主席团主持省人民代表大会会议。
主席团的决定，由主席团全体成员的过半数赞成通过。
过半数 · 「过半数」
-/
def check_54d1c01650ec_14 := moreThanHalf
theorem rule_54d1c01650ec_14 (total yes : Nat) :
    check_54d1c01650ec_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_54d1c01650ec_14 6 3, check_54d1c01650ec_14 6 4, check_54d1c01650ec_14 5 3, check_54d1c01650ec_14 5 6, check_54d1c01650ec_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第三十条　列入会议议程的地方性法规案，大会全体会议听取关于该地方性法规草案的说明后，由各代表团进行审议。
列入会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
列入会议议程的地方性法规案，由省人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
地方性法规草案修改稿经各代表团审议，由省人民代表大会法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数赞成通过。
过半数 · 「过半数」
-/
def check_54d1c01650ec_30 := moreThanHalf
theorem rule_54d1c01650ec_30 (total yes : Nat) :
    check_54d1c01650ec_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_54d1c01650ec_30 6 3, check_54d1c01650ec_30 6 4, check_54d1c01650ec_30 5 3, check_54d1c01650ec_30 5 6, check_54d1c01650ec_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第三十一条　在省人民代表大会闭会期间，向省人民代表大会提出地方性法规案，可以先向省人民代表大会常务委员会提出，经省人民代表大会常务委员会会议依照有关程序审议后，决定提请省人民代表大会审议。
省人民代表大会常务委员会对准备提请省人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_54d1c01650ec_31 := floorMet 30
theorem rule_54d1c01650ec_31 (actual : Nat) : check_54d1c01650ec_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_54d1c01650ec_31 29, check_54d1c01650ec_31 30, check_54d1c01650ec_31 31) = (false, true, true) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第四十五条　省人民代表大会常务委员会主任、秘书长，省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
省人民代表大会常务委员会副主任、副省长的候选人人数应当比应选人数多一人至三人，省人民代表大会常务委员会委员的候选人人数应当比应选人数多十分之一至五分之一，由省人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举本级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_54d1c01650ec_45 := floorMet 2
theorem rule_54d1c01650ec_45 (actual : Nat) : check_54d1c01650ec_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_54d1c01650ec_45 1, check_54d1c01650ec_45 2, check_54d1c01650ec_45 3) = (false, true, true) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文
第七十条　大会全体会议表决议案，由全体代表的过半数赞成通过。
表决结果由大会执行主席或者大会执行主席指定的人员当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
省人民代表大会通过的地方性法规，须报全国人民代表大会常务委员会和国务院备案。
过半数 · 「过半数」
-/
def check_54d1c01650ec_70 := moreThanHalf
theorem rule_54d1c01650ec_70 (total yes : Nat) :
    check_54d1c01650ec_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_54d1c01650ec_70 6 3, check_54d1c01650ec_70 6 4, check_54d1c01650ec_70 5 3, check_54d1c01650ec_70 5 6, check_54d1c01650ec_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第十四条　100人以上的企业应当建立职工代表大会。100人以上不足1000人的企业，职工代表人数按照20人至50人确定；1000人以上不足1万人的企业，职工代表人数按照50人至100人确定；1万人以上的企业，职工代表人数不少于100人。
不足100人的企业应当建立职工大会。
数量下限 · 「不少于100人」
-/
def check_fcd91a0acfee_14 := floorMet 100
theorem rule_fcd91a0acfee_14 (actual : Nat) : check_fcd91a0acfee_14 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_fcd91a0acfee_14 99, check_fcd91a0acfee_14 100, check_fcd91a0acfee_14 101) = (false, true, true) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第十五条　职工代表大会每届任期3年或者5年，每年至少召开1次会议，每次会议必须有三分之二以上的职工代表出席。
职工代表大会由会议选举的主席团主持。
职工代表大会闭会期间，遇有重大事项，经企业管理机构、工会或者三分之一以上职工代表提议，应当召开职工代表大会临时会议。
比例下限 · 「三分之二以上」
-/
def check_fcd91a0acfee_15 := fractionMin 2 3
theorem rule_fcd91a0acfee_15 (total part : Nat) :
    check_fcd91a0acfee_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_fcd91a0acfee_15 3 1, check_fcd91a0acfee_15 3 2, check_fcd91a0acfee_15 3 3, check_fcd91a0acfee_15 0 0, check_fcd91a0acfee_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第十八条　职工代表大会选举和审议通过重大事项，采用无记名投票方式表决，一般事项也可以采用其他方式表决，均须经企业全体职工代表半数以上通过。
比例下限 · 「半数以上」
-/
def check_fcd91a0acfee_18 := fractionMin 1 2
theorem rule_fcd91a0acfee_18 (total part : Nat) :
    check_fcd91a0acfee_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_fcd91a0acfee_18 2 0, check_fcd91a0acfee_18 2 1, check_fcd91a0acfee_18 2 2, check_fcd91a0acfee_18 0 0, check_fcd91a0acfee_18 2 3) =
    (false, true, true, false, false) := by decide

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文
第四十二条　省、设区的市人民代表大会及其常务委员会和县级以上人民政府，应当根据优化营商环境需要，依照法定权限和程序及时制定或者修改、废止有关地方性法规、地方政府规章和行政规范性文件。
制定与市场主体生产经营活动密切相关的地方性法规、地方政府规章和行政规范性文件，应当按照规定充分听取市场主体和行业协会商会意见；除依法需要保密外，应当向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
起草涉及市场主体生产经营活动的地方性法规、地方政府规章、行政规范性文件以及具体政策措施，应当按照规定开展公平竞争审查。
没有法律、法规或者国务院决定和命令的依据，地方政府规章、行政规范性文件以及具体政策措施不得减损市场主体合法权益或者增加其义务，不得设置市场准入和退出条件，不得干预市场主体正常生产经营活动。
数量下限 · 「不少于三十日」
-/
def check_6c39065599ce_42 := floorMet 30
theorem rule_6c39065599ce_42 (actual : Nat) : check_6c39065599ce_42 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6c39065599ce_42 29, check_6c39065599ce_42 30, check_6c39065599ce_42 31) = (false, true, true) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第二十九条　供热企业应当按照供用热合同约定，连续稳定供热，不得擅自中断或者停止供热。
在采暖供热期内，因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日通知用户；因突发事故不能正常供热的，供热企业应当立即组织抢修并报告供热主管部门，及时通知受影响区域的用户。连续停止供热二十四小时以上的，供热企业应当依据停供时间减收相应热费。
提前量 · 「提前二日」
-/
def check_a01acc47c94e_29 := leadDifference 2
theorem rule_a01acc47c94e_29 (actual : Nat) : check_a01acc47c94e_29 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_a01acc47c94e_29 1, check_a01acc47c94e_29 2, check_a01acc47c94e_29 3) = (-1, 0, 1) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第十四条　政府设立的科学技术研究开发机构、高等学校应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果价格。通过协议定价的，应当在本单位公示科技成果名称和拟交易价格等相关信息，公开异议处理程序和处理结果，公示时间不得少于十五日；通过在技术交易市场挂牌交易、拍卖方式确定价格的，可以采取公开询价或者其他合理方式确定基准价格。
政府设立的科学技术研究开发机构、高等学校负责人已经依照有关法律、法规和本单位规定，履行了民主决策、合理注意和监督管理等勤勉尽责义务，并且没有牟取非法利益的，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
数量下限 · 「不得少于十五日」
-/
def check_e048484a5eee_14 := floorMet 15
theorem rule_e048484a5eee_14 (actual : Nat) : check_e048484a5eee_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e048484a5eee_14 14, check_e048484a5eee_14 15, check_e048484a5eee_14 16) = (false, true, true) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第三十四条　政府设立的科学技术研究开发机构、高等学校按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
(一)将职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
(二)将职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
(三)将职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
比例下限 · 「不低于百分之十」
-/
def check_e048484a5eee_34 := fractionMin 10 100
theorem rule_e048484a5eee_34 (total part : Nat) :
    check_e048484a5eee_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_e048484a5eee_34 100 9, check_e048484a5eee_34 100 10, check_e048484a5eee_34 100 11, check_e048484a5eee_34 0 0, check_e048484a5eee_34 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第三十六条　政府设立的科学技术研究开发机构、高等学校可以从科技成果转让净收入中，提取不低于百分之十的比例用于本单位专业化技术转移机构绩效奖励。
比例下限 · 「不低于百分之十」
-/
def check_e048484a5eee_36 := fractionMin 10 100
theorem rule_e048484a5eee_36 (total part : Nat) :
    check_e048484a5eee_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_e048484a5eee_36 100 9, check_e048484a5eee_36 100 10, check_e048484a5eee_36 100 11, check_e048484a5eee_36 0 0, check_e048484a5eee_36 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文
第四十一条　公共体育设施应当全年向公众开放，并在公休日、法定节假日和学校寒假暑假期间延长开放时间。公共体育设施因维修等原因需要暂时停止开放的，应当提前七日向社会公告。
公共体育设施管理单位应当免费或者低收费开放公共体育设施；实行收费的，收费项目和标准由设区的市、县（市、区）人民政府有关部门批准，并应当对学生、老年人、残疾人和现役军人给予优惠。
公共体育设施应当在全民健身日向公众免费开放；实行低收费的公共体育设施应当在全民健身月向公众优惠开放。
免费或者优惠开放的公共体育设施的管理单位，按照国家规定享受补助。
提前量 · 「提前七日」
-/
def check_e295a5e49ce0_41 := leadDifference 7
theorem rule_e295a5e49ce0_41 (actual : Nat) : check_e295a5e49ce0_41 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_e295a5e49ce0_41 6, check_e295a5e49ce0_41 7, check_e295a5e49ce0_41 8) = (-1, 0, 1) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第八条　公路用地范围由县级以上人民政府按照下列标准确定：
（一）公路两侧有边沟（坡顶截水沟、坡脚护坡道、隔离栅，下同）的，其用地范围为边沟外缘起不少于一米的区域；
（二）公路两侧无边沟的，其用地范围为公路路缘石外缘或者坡脚线向外不少于三米的区域。
实际征收土地超过前款规定标准的，其公路用地范围以实际征收土地的范围为准。
数量下限 · 「不少于一米」
-/
def check_2dc39b38b2df_8 := floorMet 1
theorem rule_2dc39b38b2df_8 (actual : Nat) : check_2dc39b38b2df_8 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2dc39b38b2df_8 0, check_2dc39b38b2df_8 1, check_2dc39b38b2df_8 2) = (false, true, true) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第六十七条　违反本条例规定，建设单位未按照规定建设配套社区养老服务设施将城镇居住区建设项目交付使用的，或者未按照规定将配套社区养老服务设施以及有关建设资料全部无偿移交所在地县（市、区）人民政府民政部门的，由县级以上人民政府住房城乡建设部门责令限期改正；逾期不改正的，处配套社区养老服务设施建设工程造价二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_04240c5e77a3_67 := scaledBand 2 5
theorem rule_04240c5e77a3_67 (base paid : Nat) :
    check_04240c5e77a3_67 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_04240c5e77a3_67 101 201, check_04240c5e77a3_67 101 202, check_04240c5e77a3_67 101 505, check_04240c5e77a3_67 101 506, check_04240c5e77a3_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文
第十四条　农业技术推广机构的人员构成，应以专业技术人员为主体，其比例应不少于百分之七十。
比例下限 · 「不少于百分之七十」
-/
def check_207bebde888f_14 := fractionMin 70 100
theorem rule_207bebde888f_14 (total part : Nat) :
    check_207bebde888f_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_207bebde888f_14 100 69, check_207bebde888f_14 100 70, check_207bebde888f_14 100 71, check_207bebde888f_14 0 0, check_207bebde888f_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文
第三十八条　违反本条例规定，有下列行为之一的，由县级人民政府农业机械化主管部门责令改正，没收违法所得，并处违法经营额一倍以上二倍以下罚款；拒不改正的，处违法经营额二倍以上五倍以下罚款：
（一）使用不符合农业机械安全技术标准的零配件的；
（二）拼装、改装农业机械整机的；
（三）承揽维修已经达到报废条件的农业机械的。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_5717aae8232a_38 := scaledBand 1 2
theorem rule_5717aae8232a_38 (base paid : Nat) :
    check_5717aae8232a_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_5717aae8232a_38 101 100, check_5717aae8232a_38 101 101, check_5717aae8232a_38 101 202, check_5717aae8232a_38 101 203, check_5717aae8232a_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第十四条　农村供水工程的管理范围为工程本身及其依法使用的土地。
农村供水工程的保护范围由县级以上人民政府按照下列标准划定：
（一）水厂厂区管理范围边线向外延伸不超过三十米的区域；
（二）单独设立的蓄水、净水和输配水等附属设施管理范围边线向外延伸不超过十米的区域；
（三）地下输配水管道中心线两侧水平方向不超过五米的区域。
农村供水工程的管理范围和保护范围，应当按照国家和省有关规定设立明显的标识、界桩或者安全防护网等保护设施。
数量上限 · 「不超过三十米」
-/
def check_dc4831d2befc_14 := ceilingMet 30
theorem rule_dc4831d2befc_14 (actual : Nat) : check_dc4831d2befc_14 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_dc4831d2befc_14 29, check_dc4831d2befc_14 30, check_dc4831d2befc_14 31) = (true, true, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第二十八条　供水单位应当保证供水设施的正常运转，保持不间断供水，不得擅自歇业、停业或者改变工程用途。
因工程施工、设备检修和工程维护等原因确需临时停止供水的，供水单位应当提前二十四小时将停水时间、恢复供水时间和注意事项等告知用水户；因发生自然灾害或者其他突发事件不能正常供水的，供水单位应当立即报告县级人民政府水行政主管部门，采取应急供水措施，并及时通知用水户。
提前量 · 「提前二十四小时」
-/
def check_dc4831d2befc_28 := leadDifference 24
theorem rule_dc4831d2befc_28 (actual : Nat) : check_dc4831d2befc_28 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_dc4831d2befc_28 23, check_dc4831d2befc_28 24, check_dc4831d2befc_28 25) = (-1, 0, 1) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第十条　农村公路建设应当根据当地实际需要和经济条件确定技术等级。县道、乡道建设一般不低于三级公路技术等级要求；村道建设一般不低于四级公路技术等级要求，新（扩）建村道的路面宽度一般不低于六米。已建成的不符合最低技术等级要求的农村公路，应当采取措施逐步改造为符合技术等级要求的公路。
县级人民政府应当采取措施，按照分类有序、片区化推进乡村振兴的要求，推动农村公路互联互通。有条件的地区在农村公路设计时可以结合旅游、产业发展等需求设置休息区、停车区、观景台等设施。
农村公路客运站点和物流网点应当与农村公路统筹建设并符合规定标准。
农村公路安全设施和排水设施应当按照国家和省有关技术标准和规范进行设计，并与主体工程同时设计、同时施工、同时投入使用。
数量下限 · 「不低于六米」
-/
def check_c8ff79c0c7bf_10 := floorMet 6
theorem rule_c8ff79c0c7bf_10 (actual : Nat) : check_c8ff79c0c7bf_10 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_c8ff79c0c7bf_10 5, check_c8ff79c0c7bf_10 6, check_c8ff79c0c7bf_10 7) = (false, true, true) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第十二条　农村公路用地范围由县级人民政府按照下列标准确定并向社会公布：
（一）公路两侧有边沟（坡顶截水沟、坡脚护坡道、隔离栅）的，其用地范围为边沟外缘起不少于一米的区域；
（二）公路两侧无边沟（坡顶截水沟、坡脚护坡道、隔离栅）的，其用地范围为公路路缘石外缘或者坡脚线向外不少于三米的区域。
实际征收土地超过前款规定标准的，其公路用地范围以实际征收土地的范围为准。
村道的用地范围因客观原因不能符合第一款规定标准的，由乡镇人民政府征求有关方面意见后提出方案，并报县级人民政府确定。
数量下限 · 「不少于一米」
-/
def check_c8ff79c0c7bf_12 := floorMet 1
theorem rule_c8ff79c0c7bf_12 (actual : Nat) : check_c8ff79c0c7bf_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c8ff79c0c7bf_12 0, check_c8ff79c0c7bf_12 1, check_c8ff79c0c7bf_12 2) = (false, true, true) := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文
第五十三条　提交虚假材料或者采取其他欺诈手段取得农民专业合作社登记的，由市场监督管理部门责令改正，可以处五千元以下罚款；情节严重的，撤销登记或者吊销营业执照。
罚款上限 · 「五千元以下罚款」
-/
def check_902dd3cdc014_53 := ceilingMet 500000
theorem rule_902dd3cdc014_53 (actual : Nat) : check_902dd3cdc014_53 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_902dd3cdc014_53 499999, check_902dd3cdc014_53 500000, check_902dd3cdc014_53 500001) = (true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十三条　违反本条例规定，出售或者收购未经布鲁氏菌病、结核病等动物疫病检测或者检测不合格的乳用动物及其产品的，由县级以上人民政府动物防疫主管部门责令改正，采取补救措施，没收违法所得和乳用动物及其产品，并处同类检测合格乳用动物及其产品货值金额一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_25adf47f94ad_53 := scaledBand 1 5
theorem rule_25adf47f94ad_53 (base paid : Nat) :
    check_25adf47f94ad_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_25adf47f94ad_53 101 100, check_25adf47f94ad_53 101 101, check_25adf47f94ad_53 101 505, check_25adf47f94ad_53 101 506, check_25adf47f94ad_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十四条　违反本条例规定，动物、动物产品的检疫信息，与动物检疫合格证明标注的数量、种类、标识、用途、生产单位、启运地、到达地等信息不一致的，由县级以上人民政府动物防疫主管部门责令改正，处同类检疫合格动物、动物产品货值金额一倍以下罚款；对货主以外的承运人处运输费用三倍以上五倍以下罚款，情节严重的，处五倍以上十倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_25adf47f94ad_54 := scaledBand 3 5
theorem rule_25adf47f94ad_54 (base paid : Nat) :
    check_25adf47f94ad_54 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_25adf47f94ad_54 101 302, check_25adf47f94ad_54 101 303, check_25adf47f94ad_54 101 505, check_25adf47f94ad_54 101 506, check_25adf47f94ad_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第五十六条　违反本条例规定，调运动物运抵目的地后跨县级行政区域再调运，货主未重新申报检疫的，由县级以上人民政府动物防疫主管部门责令改正，处同类检疫合格动物货值金额一倍以下罚款；对货主以外的承运人处运输费用三倍以上五倍以下罚款，情节严重的，处五倍以上十倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_25adf47f94ad_56 := scaledBand 3 5
theorem rule_25adf47f94ad_56 (base paid : Nat) :
    check_25adf47f94ad_56 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_25adf47f94ad_56 101 302, check_25adf47f94ad_56 101 303, check_25adf47f94ad_56 101 505, check_25adf47f94ad_56 101 506, check_25adf47f94ad_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第二十七条　有下列情形之一的，劳动人事争议仲裁委员会可以依法调查取证，也可以委托其他劳动人事争议仲裁委员会或者其他单位调查取证：
（一）当事人因客观原因不能自行收集证据，提出申请的；
（二）劳动人事争议仲裁委员会认为裁决案件需要的。
劳动人事争议仲裁委员会调查取证时，不得少于两人，并应当向当事人或者有关人员出示工作证件。
劳动人事争议仲裁委员会调查取证时，具有市场监督管理职能的部门、金融机构、社会保险经办机构等有关单位应当予以协助配合，不得收取费用。
数量下限 · 「不得少于两人」
-/
def check_ad20becafe1b_27 := floorMet 2
theorem rule_ad20becafe1b_27 (actual : Nat) : check_ad20becafe1b_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ad20becafe1b_27 1, check_ad20becafe1b_27 2, check_ad20becafe1b_27 3) = (false, true, true) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第四十条　职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上职工代表或者职工出席，且须经全体职工代表半数以上或者全体职工半数以上同意，集体合同草案方获通过。
集体合同草案经职工代表大会或者职工大会通过后，由集体协商双方首席代表签字，订立集体合同；未获通过的，双方代表应当重新协商修改。
区域性、行业性集体合同草案，应当以适当的方式征求有关企业和职工的意见。
比例下限 · 「三分之二以上」
-/
def check_7912c8cb29ce_40 := fractionMin 2 3
theorem rule_7912c8cb29ce_40 (total part : Nat) :
    check_7912c8cb29ce_40 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7912c8cb29ce_40 3 1, check_7912c8cb29ce_40 3 2, check_7912c8cb29ce_40 3 3, check_7912c8cb29ce_40 0 0, check_7912c8cb29ce_40 3 4) =
    (false, true, true, false, false) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第四十八条　劳务派遣用工是劳动合同用工的补充形式，只能在临时性、辅助性或者替代性的工作岗位上实施。
前款规定的临时性工作岗位是指存续时间不超过六个月的岗位；辅助性工作岗位是指为主营业务岗位提供服务的非主营业务岗位；替代性工作岗位是指用工单位的劳动者因脱产学习、休假等原因无法工作，一年之内可以由其他劳动者替代工作的岗位。
用工单位应当严格控制劳务派遣用工数量，不得超过国家规定的比例。
数量上限 · 「不超过六个月」
-/
def check_7912c8cb29ce_48 := ceilingMet 6
theorem rule_7912c8cb29ce_48 (actual : Nat) : check_7912c8cb29ce_48 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7912c8cb29ce_48 5, check_7912c8cb29ce_48 6, check_7912c8cb29ce_48 7) = (true, true, false) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第六十一条　用人单位招用已享受基本养老保险待遇人员或者达到法定退休年龄人员，以及年满十六周岁的在校学生的，应当与被招用人员订立书面劳务协议，明确双方的权利义务。
年满周岁 · 「年满十六周岁」
-/
def check_7912c8cb29ce_61 := floorMet 16
theorem rule_7912c8cb29ce_61 (actual : Nat) : check_7912c8cb29ce_61 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_7912c8cb29ce_61 15, check_7912c8cb29ce_61 16, check_7912c8cb29ce_61 17) = (false, true, true) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第十一条　南水北调干线工程保护范围按照下列原则划定并予以公告：
（一）明渠输水工程为自堤防背水侧的护堤地边线向外延伸至五十米以内的区域；
（二）暗涵、隧洞、管道等地下输水工程为工程设施上方地面以及自其边线向外延伸至五十米以内的区域；
（三）倒虹吸、渡槽、暗渠等交叉工程为自管理范围边线向交叉河道上游延伸至不少于五百米不超过一千米，向交叉河道下游延伸至不少于一千米不超过三千米以内的区域；
（四）泵站、水闸、管理站、取水口等其他工程设施为自管理范围边线向外延伸至不少于五十米不超过二百米以内的区域；
（五）水库调蓄工程为自管理范围边线向外延伸至二百米以内的区域。
南水北调配套工程保护范围划定标准，参照南水北调干线工程保护范围划定原则合理确定。
南水北调工程通信光缆、电力线路以及交通等设施的保护范围依照有关规定执行。
数量下限 · 「不少于五百米」
-/
def check_fc34e37477a7_11 := floorMet 500
theorem rule_fc34e37477a7_11 (actual : Nat) : check_fc34e37477a7_11 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_fc34e37477a7_11 499, check_fc34e37477a7_11 500, check_fc34e37477a7_11 501) = (false, true, true) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第二十四条　保护规划的组织编制机关应当将保护规划草案予以公告，并且采取论证会、听证会等方式广泛征求专家和公众意见，公告时间不得少于三十日。
组织编制机关应当在报送审批的材料中附具专家和公众意见采纳情况及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不得少于三十日」
-/
def check_0e7762a63ea7_24 := floorMet 30
theorem rule_0e7762a63ea7_24 (actual : Nat) : check_0e7762a63ea7_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e7762a63ea7_24 29, check_0e7762a63ea7_24 30, check_0e7762a63ea7_24 31) = (false, true, true) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文
第十条　县乡两级人民代表大会代表名额，按照下列规定确定：
（一）不设区的市、市辖区、县的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；
（二）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的不设区的市、市辖区、县、乡、民族乡、镇的人民代表大会的代表名额基数与按人口数增加的代表数相加，即为本级人民代表大会的代表总名额。
本行政区域内的总人口数，按常住户口人口数统计。
聚居的少数民族多或者人口居住分散的县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_1e09e07284c3_10 := ceilingMet 450
theorem rule_1e09e07284c3_10 (actual : Nat) : check_1e09e07284c3_10 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_1e09e07284c3_10 449, check_1e09e07284c3_10 450, check_1e09e07284c3_10 451) = (true, true, false) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文
第四十四条　选民在选举期间外出的，经选举委员会或者其派出机构同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_1e09e07284c3_44 := ceilingMet 3
theorem rule_1e09e07284c3_44 (actual : Nat) : check_1e09e07284c3_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1e09e07284c3_44 2, check_1e09e07284c3_44 3, check_1e09e07284c3_44 4) = (true, true, false) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文
第五十三条　县乡两级人民代表大会代表受选民的监督。选民有权罢免自己选出的代表。
罢免代表的程序如下：
（一）对于县级的人民代表大会代表，原选区选民五十人以上联名，对于乡级的人民代表大会代表，原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求，并应当写明罢免理由；
（二）不设区的市、市辖区、县人民代表大会常务委员会接到选民罢免代表的要求，应及时组织调查，并听取被提出罢免的代表的申辩意见；
（三）不设区的市、市辖区、县人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民；
（四）表决罢免要求，由不设区的市、市辖区、县人民代表大会常务委员会派有关负责人员主持；
（五）罢免代表，采用无记名投票方式，并经原选区过半数的选民通过；被提出罢免的代表有权在选民会议上提出申辩意见；
（六）罢免不设区的市、市辖区、县人民代表大会代表的决议，须向本级人民代表大会常务委员会备案；罢免乡、民族乡、镇人民代表大会代表的决议，须向本级人民代表大会备案。
过半数 · 「过半数」
-/
def check_1e09e07284c3_53 := moreThanHalf
theorem rule_1e09e07284c3_53 (total yes : Nat) :
    check_1e09e07284c3_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1e09e07284c3_53 6 3, check_1e09e07284c3_53 6 4, check_1e09e07284c3_53 5 3, check_1e09e07284c3_53 5 6, check_1e09e07284c3_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第四十五条　人身安全保护令自作出之日起生效，其有效期不超过六个月；在其失效前，人民法院可以根据申请人的申请撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_056e36bc6b07_45 := ceilingMet 6
theorem rule_056e36bc6b07_45 (actual : Nat) : check_056e36bc6b07_45 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_056e36bc6b07_45 5, check_056e36bc6b07_45 6, check_056e36bc6b07_45 7) = (true, true, false) := by decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文
第二十九条　违反本条例规定，有下列行为之一的，由口岸综合管理机构责令限期改正，赔偿直接经济损失，并可以视情节轻重处十万元以下罚款；构成犯罪的，由司法机关依法追究刑事责任。
（一）未经验收或者验收不合格擅自对外开放口岸的；
（二）拒不执行当地人民政府下达的疏港命令及拒不接受口岸综合管理机构的督促检查的；
（三）未经批准擅自经营口岸仓储、熏蒸、外轮供应等项业务的。
罚款上限 · 「十万元以下罚款」
-/
def check_f9bad2dc8c42_29 := ceilingMet 10000000
theorem rule_f9bad2dc8c42_29 (actual : Nat) : check_f9bad2dc8c42_29 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_f9bad2dc8c42_29 9999999, check_f9bad2dc8c42_29 10000000, check_f9bad2dc8c42_29 10000001) = (true, true, false) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第五十八条　违反本条例，未经省人民政府司法行政部门登记的组织和人员从事司法鉴定业务，由所在地县（市、区）人民政府司法行政部门责令停止违法活动；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_980f8451f170_58 := scaledBand 1 3
theorem rule_980f8451f170_58 (base paid : Nat) :
    check_980f8451f170_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_980f8451f170_58 101 100, check_980f8451f170_58 101 101, check_980f8451f170_58 101 303, check_980f8451f170_58 101 304, check_980f8451f170_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第十一条　房屋征收范围确定并公布后，不得在房屋征收范围内实施新建、扩建、改建房屋和改变房屋用途等不当增加补偿费用的行为；违反规定实施的，不予补偿。
房屋征收部门应当将前款规定限制事项书面通知自然资源等有关部门暂停办理相关手续。暂停期限最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_344b89e5164a_11 := ceilingMet 1
theorem rule_344b89e5164a_11 (actual : Nat) : check_344b89e5164a_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_344b89e5164a_11 0, check_344b89e5164a_11 1, check_344b89e5164a_11 2) = (true, true, false) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第十四条　市、县级人民政府应当组织有关部门对征收补偿方案进行论证，并在房屋征收范围内予以公示。公示期限不得少于三十日。
因旧城区改建需要征收房屋，超过半数的被征收人认为征收补偿方案不符合本条例规定的，市、县级人民政府应当组织由被征收人代表和公众代表参加的听证会，并根据听证会情况修改方案。听证工作由市、县级人民政府确定的部门或者机构组织实施。
市、县级人民政府应当将征收补偿方案征求意见情况和根据公众意见修改情况及时公布。
数量下限 · 「不得少于三十日」
-/
def check_344b89e5164a_14 := floorMet 30
theorem rule_344b89e5164a_14 (actual : Nat) : check_344b89e5164a_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_344b89e5164a_14 29, check_344b89e5164a_14 30, check_344b89e5164a_14 31) = (false, true, true) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第二十五条　征收个人住宅，被征收人只有一套住宅房屋，且该房屋建筑面积低于四十五平方米的，房屋征收部门应当对被征收人进行最低面积补偿，最低面积补偿标准不得少于四十五平方米建筑面积，具体标准由设区的市人民政府确定并向社会公布。
按照最低面积进行补偿所增加的费用，由作出房屋征收决定的人民政府承担。
房屋征收部门应当将符合本条第一款规定条件的被征收人，在房屋征收范围内进行公示。公示期限不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_344b89e5164a_25 := floorMet 10
theorem rule_344b89e5164a_25 (actual : Nat) : check_344b89e5164a_25 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_344b89e5164a_25 9, check_344b89e5164a_25 10, check_344b89e5164a_25 11) = (false, true, true) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文
第九条　土地整治规划报送批准前，县级以上人民政府国土资源主管部门应当将土地整治规划草案予以公示，并采取论证会、听证会等形式征求社会公众和有关专家的意见。公示时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_e93f5c3223c4_9 := floorMet 15
theorem rule_e93f5c3223c4_9 (actual : Nat) : check_e93f5c3223c4_9 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e93f5c3223c4_9 14, check_e93f5c3223c4_9 15, check_e93f5c3223c4_9 16) = (false, true, true) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第三十二条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0a3ad8d73c99_32 := moreThanHalf
theorem rule_0a3ad8d73c99_32 (total yes : Nat) :
    check_0a3ad8d73c99_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0a3ad8d73c99_32 6 3, check_0a3ad8d73c99_32 6 4, check_0a3ad8d73c99_32 5 3, check_0a3ad8d73c99_32 5 6, check_0a3ad8d73c99_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第四十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_0a3ad8d73c99_46 := floorMet 30
theorem rule_0a3ad8d73c99_46 (actual : Nat) : check_0a3ad8d73c99_46 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0a3ad8d73c99_46 29, check_0a3ad8d73c99_46 30, check_0a3ad8d73c99_46 31) = (false, true, true) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第四十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_0a3ad8d73c99_49 := moreThanHalf
theorem rule_0a3ad8d73c99_49 (total yes : Nat) :
    check_0a3ad8d73c99_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0a3ad8d73c99_49 6 3, check_0a3ad8d73c99_49 6 4, check_0a3ad8d73c99_49 5 3, check_0a3ad8d73c99_49 5 6, check_0a3ad8d73c99_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第六十二条　省人民代表大会常务委员会批准设区的市的地方性法规，经常务委员会会议审查后，应当就批准该法规的决定草案进行表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0a3ad8d73c99_62 := moreThanHalf
theorem rule_0a3ad8d73c99_62 (total yes : Nat) :
    check_0a3ad8d73c99_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0a3ad8d73c99_62 6 3, check_0a3ad8d73c99_62 6 4, check_0a3ad8d73c99_62 5 3, check_0a3ad8d73c99_62 5 6, check_0a3ad8d73c99_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第七十一条　地方性法规解释草案表决稿由省人民代表大会常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_0a3ad8d73c99_71 := moreThanHalf
theorem rule_0a3ad8d73c99_71 (total yes : Nat) :
    check_0a3ad8d73c99_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0a3ad8d73c99_71 6 3, check_0a3ad8d73c99_71 6 4, check_0a3ad8d73c99_71 5 3, check_0a3ad8d73c99_71 5 6, check_0a3ad8d73c99_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第三十三条　民间融资机构开展民间资本管理业务的，应当具备下列条件，并经省人民政府地方金融监管机构批准：
（一）已经依法办理工商注册登记手续，且具有法人资格；
（二）一次性实缴货币资本不低于人民币三千万元；
（三）出资人的出资为自有资金；
（四）主要出资人的出资占注册资本的比例不低于百分之二十、不高于百分之五十一；
（五）董事、监事、高级管理人员应当具备履行职责所需的专业能力和良好诚信记录；
（六）有健全的业务操作规范和内部控制、风险管理制度；
（七）法律、行政法规规定的其他条件。
民间融资机构开展民间融资登记服务业务的，应当符合前款规定的第一项、第三项、第五项、第六项和第七项条件，并经省人民政府地方金融监管机构批准。
比例下限 · 「不低于百分之二十」
-/
def check_071ecaa0feff_33 := fractionMin 20 100
theorem rule_071ecaa0feff_33 (total part : Nat) :
    check_071ecaa0feff_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_071ecaa0feff_33 100 19, check_071ecaa0feff_33 100 20, check_071ecaa0feff_33 100 21, check_071ecaa0feff_33 0 0, check_071ecaa0feff_33 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第三十四条　交易场所开展权益类交易或者介于现货与期货之间的大宗商品交易业务的，应当具备下列条件，并经省人民政府地方金融监管机构批准：
（一）已经依法办理工商注册登记手续，且具有法人资格；
（二）一次性实缴货币资本不低于人民币三千万元；
（三）主要出资人为法人，经营相关业务三年以上且无重大违法违规行为；
（四）出资人财务状况良好，主要出资人资产负债率不超过百分之七十且净资产不低于五千万元；
（五）交易品种明确；
（六）董事、监事、高级管理人员应当具备履行职责所需的专业能力和良好诚信记录；
（七）有健全的业务操作规范和内部控制、风险管理制度；
（八）法律、行政法规规定的其他条件。
比例上限 · 「不超过百分之七十」
-/
def check_071ecaa0feff_34 := fractionMax 70 100
theorem rule_071ecaa0feff_34 (total part : Nat) :
    check_071ecaa0feff_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 70 * total = 0 :=
  fraction_max_excess 70 100 total part
example : (check_071ecaa0feff_34 100 69, check_071ecaa0feff_34 100 70, check_071ecaa0feff_34 100 71, check_071ecaa0feff_34 0 0, check_071ecaa0feff_34 100 101) =
    (true, true, false, false, false) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文
第五十一条　在国有土地上进行临时建设的，应当取得城市、县城乡规划主管部门核发的临时建设工程规划许可证。
临时建设工程使用期限不得超过两年。确需延期使用的，应当在使用期满三十日前，向城乡规划主管部门申请办理延期使用手续。延期不得超过两次，每次延期使用期限不得超过一年。
临时建设不得擅自改变经批准的使用性质，不得办理房屋产权登记。
数量上限 · 「不得超过两年」
-/
def check_7633544400d9_51 := ceilingMet 2
theorem rule_7633544400d9_51 (actual : Nat) : check_7633544400d9_51 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7633544400d9_51 1, check_7633544400d9_51 2, check_7633544400d9_51 3) = (true, true, false) := by decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文
第三十九条　违反本条例规定，未办理有关手续向城市排水管网及其他设施排放污水的，由城市建设主管部门责令其停止排放，采取补救措施，可以处五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五十万元以下罚款」
-/
def check_64e2ab4459f9_39 := ceilingMet 50000000
theorem rule_64e2ab4459f9_39 (actual : Nat) : check_64e2ab4459f9_39 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_64e2ab4459f9_39 49999999, check_64e2ab4459f9_39 50000000, check_64e2ab4459f9_39 50000001) = (true, true, false) := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文
第十五条　排放工业废气或者有毒有害大气污染物的排污单位，应当按照规定和监测规范设置监测点位和采样监测平台，进行自行监测或者委托具有相应条件的单位进行监测。原始监测记录保存期限不得少于五年。
实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照相关技术规范安装、使用、维护大气污染物排放自动监测设备，与生态环境主管部门的监控设备联网，保证监测设备正常运行，保存原始监测记录，并对监测数据的真实性、准确性负责。
数量下限 · 「不得少于五年」
-/
def check_3a96df763123_15 := floorMet 5
theorem rule_3a96df763123_15 (actual : Nat) : check_3a96df763123_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3a96df763123_15 4, check_3a96df763123_15 5, check_3a96df763123_15 6) = (false, true, true) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第四十条　幼儿园应当遵循儿童身心发展规律，按照国家和省有关规定科学组织儿童在园一日生活，以游戏为基本活动。正常情况下，儿童在园期间每天户外活动时间不得少于两小时。
幼儿园应当创造满足儿童感知、体验、探索需求的成长环境，启发保护儿童的兴趣和想象力，关注儿童心理健康，培养儿童良好的道德品质和学习、生活习惯，保障儿童健康快乐成长。
数量下限 · 「不得少于两小时」
-/
def check_1aa457435d95_40 := floorMet 2
theorem rule_1aa457435d95_40 (actual : Nat) : check_1aa457435d95_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1aa457435d95_40 1, check_1aa457435d95_40 2, check_1aa457435d95_40 3) = (false, true, true) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第五十条　幼儿园教师与其他工作人员上岗前应当取得健康合格证明。幼儿园教师与其他工作人员在岗期间患有传染性疾病、精神障碍等不适宜继续工作的，应当立即离岗治疗。幼儿园应当组织教师与其他工作人员每年进行至少一次健康检查。
幼儿园不得招用有以下情形的人员：
（一）有吸毒、犯罪记录的；
（二）有精神病史和其他不适合从事幼儿园工作疾病的；
（三）有虐待儿童等不良记录的；
（四）有严重违反师德行为的；
（五）其他不宜从事幼儿园工作的情形。
数量下限 · 「至少一次」
-/
def check_1aa457435d95_50 := floorMet 1
theorem rule_1aa457435d95_50 (actual : Nat) : check_1aa457435d95_50 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1aa457435d95_50 0, check_1aa457435d95_50 1, check_1aa457435d95_50 2) = (false, true, true) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第七十一条　违反本条例规定，建设单位未按照规定建设配套幼儿园将城镇居住区建设项目交付使用的，或者未按照规定将配套幼儿园园舍、场地、附属配套设施全部无偿移交所在地县(市、区)人民政府教育行政部门的，由县级以上人民政府住房城乡建设部门责令限期改正；逾期不改正的，处配套幼儿园建设工程造价二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_1aa457435d95_71 := scaledBand 2 5
theorem rule_1aa457435d95_71 (base paid : Nat) :
    check_1aa457435d95_71 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_1aa457435d95_71 101 201, check_1aa457435d95_71 101 202, check_1aa457435d95_71 101 505, check_1aa457435d95_71 101 506, check_1aa457435d95_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第七十二条　违反本条例规定，擅自举办民办幼儿园的，由所在地县级以上人民政府有关部门责令停止办园、退还所收费用，并对举办者处违法所得一倍以上五倍以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_1aa457435d95_72 := scaledBand 1 5
theorem rule_1aa457435d95_72 (base paid : Nat) :
    check_1aa457435d95_72 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1aa457435d95_72 101 100, check_1aa457435d95_72 101 101, check_1aa457435d95_72 101 505, check_1aa457435d95_72 101 506, check_1aa457435d95_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第七十六条　对不满三周岁婴幼儿的照护服务，按照国家和省有关规定执行。
未满周岁 · 「不满三周岁」
-/
def check_1aa457435d95_76 := younger 3
theorem rule_1aa457435d95_76 (actual : Nat) : check_1aa457435d95_76 actual = true ↔ 0 < 3 - actual :=
  younger_gap 3 actual
example : (check_1aa457435d95_76 2, check_1aa457435d95_76 3, check_1aa457435d95_76 4) = (true, false, false) := by decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文
第三十三条　中小学校应当合理安排学生的学习时间，减轻学生课业负担；每天在校课堂学习时间，小学不得超过六小时，中学不得超过八小时，布置的课后作业不得超出本省中小学教学基本规范限定的作业量，保证学生有充足的体育活动和休息睡眠时间。
中小学校应当每学期初公开课程设置，接受学生家长监督。
数量上限 · 「不得超过六小时」
-/
def check_a63d5fe1ef8c_33 := ceilingMet 6
theorem rule_a63d5fe1ef8c_33 (actual : Nat) : check_a63d5fe1ef8c_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a63d5fe1ef8c_33 5, check_a63d5fe1ef8c_33 6, check_a63d5fe1ef8c_33 7) = (true, true, false) := by decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文
第三十四条　未成年学生的父母或者其他监护人应当培养学生良好的饮食卫生和作息习惯，保障学生营养均衡、睡眠时间每天不少于八小时，促进其健康成长。
数量下限 · 「不少于八小时」
-/
def check_a63d5fe1ef8c_34 := floorMet 8
theorem rule_a63d5fe1ef8c_34 (actual : Nat) : check_a63d5fe1ef8c_34 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_a63d5fe1ef8c_34 7, check_a63d5fe1ef8c_34 8, check_a63d5fe1ef8c_34 9) = (false, true, true) := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文
第十八条　宗教团体和寺院、宫观、清真寺、教堂（以下简称寺观教堂）开展宗教教职人员教育培训，学习时间三个月以上的，应当按照规定报设区的市宗教事务部门审批；学习时间不超过三个月的，应当在培训前将培训内容、人数、地点、授课人员等情况报送相应的宗教事务部门。
非宗教团体、非宗教院校、非寺观教堂不得开展宗教教育培训。
数量上限 · 「不超过三个月」
-/
def check_7c497a7af6eb_18 := ceilingMet 3
theorem rule_7c497a7af6eb_18 (actual : Nat) : check_7c497a7af6eb_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7c497a7af6eb_18 2, check_7c497a7af6eb_18 3, check_7c497a7af6eb_18 4) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文
第四十条　违反本办法第十六条第一款规定的，由人民防空主管部门对当事人给予警告，并责令限期修建，可以并处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_ff7f1656ee46_40 := ceilingMet 10000000
theorem rule_ff7f1656ee46_40 (actual : Nat) : check_ff7f1656ee46_40 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ff7f1656ee46_40 9999999, check_ff7f1656ee46_40 10000000, check_ff7f1656ee46_40 10000001) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文
第四十一条　违反本办法第二十四条第一、二、三、四项规定的，由人民防空主管部门对当事人给予警告，并责令限期改正，可以对个人并处五千元以下的罚款，对单位并处一万元至五万元的罚款；造成损失的，当事人应当依法赔偿损失。
违反本办法第二十四条第五项规定，尚不构成犯罪的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下的罚款」
-/
def check_ff7f1656ee46_41 := ceilingMet 500000
theorem rule_ff7f1656ee46_41 (actual : Nat) : check_ff7f1656ee46_41 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ff7f1656ee46_41 499999, check_ff7f1656ee46_41 500000, check_ff7f1656ee46_41 500001) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文
第二十六条　县级以上的地方各级人民代表大会代表，在本级或者下级人民代表大会常务委员会协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。每个代表小组推选一至二名召集人，负责组织代表小组活动。
县级以上的各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
代表小组可以根据需要确定活动内容，主要包括：
（一）组织履职学习；
（二）开展就地视察；
（三）进行调查研究；
（四）了解各项法律法规的贯彻实施情况；
（五）采取多种方式密切联系群众，听取群众的意见和要求；
（六）开展代表履职经验交流；
（七）其他履职活动。
省、设区的市的人民代表大会代表小组每年活动不少于两次；不设区的市、市辖区、县、乡、民族乡、镇的人民代表大会代表小组每年活动不少于四次。
数量下限 · 「不少于两次」
-/
def check_23bea56af515_26 := floorMet 2
theorem rule_23bea56af515_26 (actual : Nat) : check_23bea56af515_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_23bea56af515_26 1, check_23bea56af515_26 2, check_23bea56af515_26 3) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第十四条　下列土地应当用于调整承包土地或者承包给新增人口：
（一）集体经济组织依法预留的机动地；
（二）集体经济组织通过依法开垦、复垦等方式增加的；
（三）承包方依法、自愿交回的；
（四）发包方依法收回的。
前款所列土地的调整，必须经过本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意。
本条第一款所列土地在未用于调整之前，应当采取招标、拍卖、公开协商等方式承包，承包期不得超过三年。本集体经济组织成员在同等条件下有权优先承包。
数量上限 · 「不得超过三年」
-/
def check_8d42223c7d3d_14 := ceilingMet 3
theorem rule_8d42223c7d3d_14 (actual : Nat) : check_8d42223c7d3d_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8d42223c7d3d_14 2, check_8d42223c7d3d_14 3, check_8d42223c7d3d_14 4) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第二十条　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩和因工程建设、自然灾害毁损的农村土地，可以直接通过招标、拍卖、公开协商等方式承包，也可以将土地经营权折股量化给本集体经济组织成员后，再实行承包经营或者股份合作经营。
承包经营方案应当包括下列内容：承包土地的名称、坐落、面积、用途、承包方式、承包主体范围、承包期限、起止日期、双方权利义务、违约责任、支付方式以及其他应当注明的事项。采取公开协商方式承包的，其承包方案还应当包括承包底价。承包经营方案应当向本集体经济组织全体成员公示，公示时间不得少于十五日。
承包本条第一款规定的农村土地的，承包方与发包方签订书面合同后，取得土地经营权。
数量下限 · 「不得少于十五日」
-/
def check_8d42223c7d3d_20 := floorMet 15
theorem rule_8d42223c7d3d_20 (actual : Nat) : check_8d42223c7d3d_20 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_8d42223c7d3d_20 14, check_8d42223c7d3d_20 15, check_8d42223c7d3d_20 16) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文
第三十八条　建设项目施工和地质勘查需要临时使用国家或者农民集体所有土地的，应当按照土地管理法第五十七条的规定办理临时用地审批手续，支付临时使用土地补偿费。
临时使用土地期限一般不超过二年；确需超过二年的，应当重新办理临时用地使用审批手续。
数量上限 · 「不超过二年」
-/
def check_feb9c044a4c4_38 := ceilingMet 2
theorem rule_feb9c044a4c4_38 (actual : Nat) : check_feb9c044a4c4_38 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_feb9c044a4c4_38 1, check_feb9c044a4c4_38 2, check_feb9c044a4c4_38 3) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十二条　居民委员会设立若干居民小组。居民小组在居民委员会的组织下开展活动。
居民代表由居民小组一般按每二十户至五十户推选一人产生，也可以根据实际需要在适当范围内推选产生，总数不少于六十人。居民小组组长由居民小组从居民代表中推选。居民小组组长和居民代表的任期与居民委员会的任期相同，可以连选连任。居民代表出缺的，应当由原推选单位补选。
居民代表应当向所在居民小组负责，接受居民监督。
数量下限 · 「不少于六十人」
-/
def check_4af06e34dada_12 := floorMet 60
theorem rule_4af06e34dada_12 (actual : Nat) : check_4af06e34dada_12 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_4af06e34dada_12 59, check_4af06e34dada_12 60, check_4af06e34dada_12 61) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十三条　居民委员会主任、副主任和委员，由本社区全体有选举权的居民或者由每户派代表选举产生；根据居民意见，也可以由居民代表选举产生。
居民委员会每届任期五年，届满应当及时举行换届选举，其成员可以连选连任。
居民委员会的换届选举工作由省人民政府统一部署，设区的市、县（市、区）人民政府和街道办事处、乡镇人民政府组织实施。各居民委员会的具体选举日期，由街道办事处、乡镇人民政府根据省人民政府的要求确定。在省人民政府确定的换届选举期间内，因特殊情况需要延期换届选举的社区，应当由所在地的街道办事处、乡镇人民政府报县（市、区）人民政府批准；延期的时间不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_4af06e34dada_13 := ceilingMet 1
theorem rule_4af06e34dada_13 (actual : Nat) : check_4af06e34dada_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4af06e34dada_13 0, check_4af06e34dada_13 1, check_4af06e34dada_13 2) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十五条　居民选举委员会应当对年满十八周岁未被剥夺政治权利并表示参加选举的下列人员进行登记，并在选举日的二十日前公布选民名单：
（一）户籍在本社区的居民；
（二）户籍不在本社区但在本社区居住六个月以上的居民；
（三）户籍不在本社区，在本社区工作六个月以上，本人申请参加选举，并且经居民选举委员会确认的社区工作者。
采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
已登记参加居民委员会选举的人员，不得再参加其他地方居民委员会、村民委员会的选举。
居民选举委员会办理选民登记时，需要公安、民政、司法行政、卫生健康、人民法院、人民检察院等相关单位提供协助的，上述单位应当提供必要的协助。
年满周岁 · 「年满十八周岁」
-/
def check_4af06e34dada_15 := floorMet 18
theorem rule_4af06e34dada_15 (actual : Nat) : check_4af06e34dada_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4af06e34dada_15 17, check_4af06e34dada_15 18, check_4af06e34dada_15 19) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十七条　选举居民委员会，采取全体有选举权的居民选举方式的，有选民的过半数参加投票，选举有效；采取每户派代表选举方式的，有户的代表的过半数参加投票，选举有效；采取居民代表选举方式的，有超过三分之二的居民代表参加投票，选举有效。
采取全体有选举权的居民或者每户派代表选举方式的，可以由居民选举委员会召开选举大会，组织选民当日进行投票；也可以由居民选举委员会设立中心投票站和若干投票分站进行投票。对患有疾病等原因行动不便的选民，可以设立流动票箱。采取设立投票站方式进行投票的，居民选举委员会可以确定连续的多个日期为选举日，一般不超过三天，计算选民的年龄以第一日为截止日期。
采取居民代表方式选举的，应当召开选举大会，当日进行投票选举，不得设立流动票箱。
选举大会会场布置应当规范、庄严，选举时奏唱国歌，有条件的应当升挂国旗。
选举实行无记名投票、公开计票的方法，选举结果应当当场公布。选举时，应当设立投票箱和秘密写票处。选民对候选人可以投赞成票，可以投反对票，可以弃权，也可以另选其他选民。
数量上限 · 「不超过三天」
-/
def check_4af06e34dada_17 := ceilingMet 3
theorem rule_4af06e34dada_17 (actual : Nat) : check_4af06e34dada_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4af06e34dada_17 2, check_4af06e34dada_17 3, check_4af06e34dada_17 4) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十八条　选举期间外出的选民，可以书面委托本社区其他选民代为投票。每一选民接受的委托不得超过三人。候选人和居民选举委员会成员不得接受委托投票。委托投票或者接受委托投票的，应当在选举日的五日前到居民选举委员会办理。居民选举委员会应当在选举日的三日前公布委托人和受托人的名单。采取居民代表选举方式的，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_4af06e34dada_18 := ceilingMet 3
theorem rule_4af06e34dada_18 (actual : Nat) : check_4af06e34dada_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4af06e34dada_18 2, check_4af06e34dada_18 3, check_4af06e34dada_18 4) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第二十六条　居民会议由本社区十八周岁以上的居民组成。
居民会议由居民委员会召集。有十分之一以上的年满十八周岁居民、户的代表或者三分之一以上的居民代表提议，应当召集居民会议。召集居民会议，应当提前十日通知居民；遇有特殊情况的，可以临时通知。居民会议可以采用集体讨论、书面征求意见等形式。
居民会议应当有全体十八周岁以上的本社区居民或者户的代表的过半数参加。居民会议所作决定，应当经到会人员的过半数通过。
年满周岁 · 「年满十八周岁」
-/
def check_4af06e34dada_26 := floorMet 18
theorem rule_4af06e34dada_26 (actual : Nat) : check_4af06e34dada_26 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4af06e34dada_26 17, check_4af06e34dada_26 18, check_4af06e34dada_26 19) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第二十八条　居民代表会议由居民委员会成员和居民代表组成。居民代表应当占居民代表会议组成人员的五分之四以上。
居民代表会议由居民委员会召集，每半年至少召开一次。有五分之一以上的居民代表提议，应当召集居民代表会议。召开居民代表会议，其他居民可以列席会议并发表意见。召集居民代表会议，应当提前五日通知居民代表会议组成人员；遇有特殊情况的，可以临时通知。
居民代表会议应当有三分之二以上的组成人员参加方可召开。居民代表会议所作决定，应当经到会组成人员的过半数通过。
提前量 · 「提前五日」
-/
def check_4af06e34dada_28 := leadDifference 5
theorem rule_4af06e34dada_28 (actual : Nat) : check_4af06e34dada_28 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_4af06e34dada_28 4, check_4af06e34dada_28 5, check_4af06e34dada_28 6) = (-1, 0, 1) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第三十三条　居民委员会依法开展居务公开，及时公布相关信息，接受居民监督。
居民委员会应当设立居务公开栏，可以采用现代信息技术进行居务公开。公布的期限不得少于十五日。居民委员会应当保证公布事项的真实性，并接受居民的查询。
居民委员会不及时公布应当公布的事项或者公布的事项不真实的，居民有权向县（市、区）人民政府及其有关主管部门或者街道办事处、乡镇人民政府反映，有关单位应当负责调查核实，责令依法公布；经查证确有违法行为的，有关人员应当依法承担责任。
数量下限 · 「不得少于十五日」
-/
def check_4af06e34dada_33 := floorMet 15
theorem rule_4af06e34dada_33 (actual : Nat) : check_4af06e34dada_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_4af06e34dada_33 14, check_4af06e34dada_33 15, check_4af06e34dada_33 16) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第三十五条　居民委员会成员接受居民会议或者居民代表会议对其履行职责情况的民主评议。民主评议由居务监督委员会主持，每年至少进行一次，且评议间隔时间不少于六个月，民主评议结果应当及时向居民公布。
居民委员会成员连续两次被评议不称职的，其职务终止。
数量下限 · 「不少于六个月」
-/
def check_4af06e34dada_35 := floorMet 6
theorem rule_4af06e34dada_35 (actual : Nat) : check_4af06e34dada_35 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_4af06e34dada_35 5, check_4af06e34dada_35 6, check_4af06e34dada_35 7) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文
第十八条　工会主席、副主席任期未满时，不得随意调动其工作。确因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
罢免工会主席、副主席必须召开工会会员大会或者会员代表大会讨论，非经工会会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。
过半数 · 「过半数」
-/
def check_b99f33e7e036_18 := moreThanHalf
theorem rule_b99f33e7e036_18 (total yes : Nat) :
    check_b99f33e7e036_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b99f33e7e036_18 6 3, check_b99f33e7e036_18 6 4, check_b99f33e7e036_18 5 3, check_b99f33e7e036_18 5 6, check_b99f33e7e036_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文
第十九条　招标公告或者投标邀请书规定的投标人报名的时间，自招标公告刊登之日或者投标邀请书发出之日起计算，不得少于五日。
数量下限 · 「不得少于五日」
-/
def check_6abcebca8cd5_19 := floorMet 5
theorem rule_6abcebca8cd5_19 (actual : Nat) : check_6abcebca8cd5_19 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6abcebca8cd5_19 4, check_6abcebca8cd5_19 5, check_6abcebca8cd5_19 6) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文
第九条　师范类毕业生必须按照国家规定分配其从事教育工作，实行师范类毕业生服务期制度。中等师范学校毕业生服务期不低于五年；高等师范院校毕业生（含研究生）和非师范院校师资班毕业生服务期不低于八年。
师范类毕业生服务期内不得脱离教师岗位；达到规定的最低服务期要求调离教师岗位的，须经教育行政部门批准。
数量下限 · 「不低于五年」
-/
def check_cf515eb8c550_9 := floorMet 5
theorem rule_cf515eb8c550_9 (actual : Nat) : check_cf515eb8c550_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cf515eb8c550_9 4, check_cf515eb8c550_9 5, check_cf515eb8c550_9 6) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十三条　村民委员会主任、副主任和委员由村民直接选举产生。任何组织或者个人不得指定、委派或者撤换村民委员会成员。
村民委员会每届任期五年，届满应当及时举行换届选举。村民委员会成员可以连选连任。
村民委员会的换届选举工作由省人民政府统一部署，设区的市、县（市、区）人民政府和乡镇人民政府、街道办事处组织实施。各村民委员会的具体选举日期，由乡镇人民政府、街道办事处根据省人民政府的要求确定。在省人民政府确定的换届选举期间内，因特殊情况需要延期换届选举的村，应当由所在地的乡镇人民政府、街道办事处报县（市、区）人民政府批准；延期的时间不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_6b19ac689f38_13 := ceilingMet 1
theorem rule_6b19ac689f38_13 (actual : Nat) : check_6b19ac689f38_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_6b19ac689f38_13 0, check_6b19ac689f38_13 1, check_6b19ac689f38_13 2) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十七条　村民选举委员会应当对年满十八周岁未被剥夺政治权利的下列人员进行登记，列入参加选举的村民名单，并在选举日的二十日前公布：
（一）户籍在本村并且在本村居住的村民；
（二）户籍在本村，不在本村居住，本人表示参加选举的村民；
（三）户籍不在本村，在本村居住或者从事村务工作一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民。
已登记参加村民委员会选举的人员，不得再参加其他地方村民委员会、居民委员会的选举。
村民选举委员会办理登记时，需要公安、民政、司法行政、卫生健康、人民法院、人民检察院等相关单位提供协助的，上述单位应当提供必要的协助。
年满周岁 · 「年满十八周岁」
-/
def check_6b19ac689f38_17 := floorMet 18
theorem rule_6b19ac689f38_17 (actual : Nat) : check_6b19ac689f38_17 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_6b19ac689f38_17 17, check_6b19ac689f38_17 18, check_6b19ac689f38_17 19) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十九条　登记参加选举的村民，选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。每一村民接受委托不得超过三人。候选人和村民选举委员会成员不得接受委托投票。委托投票或者接受委托投票的，应当在选举日的五日前到村民选举委员会办理。村民选举委员会应当在选举日的三日前公布委托人和受委托人的名单。对名单有异议的，应当在选举日的二日前提出，村民选举委员会应当及时复核并作出处理。
数量上限 · 「不得超过三人」
-/
def check_6b19ac689f38_19 := ceilingMet 3
theorem rule_6b19ac689f38_19 (actual : Nat) : check_6b19ac689f38_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6b19ac689f38_19 2, check_6b19ac689f38_19 3, check_6b19ac689f38_19 4) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第三十三条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民；遇有特殊情况的，可以临时通知。
村民会议每年至少召开一次。
提前量 · 「提前十日」
-/
def check_6b19ac689f38_33 := leadDifference 10
theorem rule_6b19ac689f38_33 (actual : Nat) : check_6b19ac689f38_33 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_6b19ac689f38_33 9, check_6b19ac689f38_33 10, check_6b19ac689f38_33 11) = (-1, 0, 1) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第三十四条　召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
比例下限 · 「三分之二以上」
-/
def check_6b19ac689f38_34 := fractionMin 2 3
theorem rule_6b19ac689f38_34 (total part : Nat) :
    check_6b19ac689f38_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_6b19ac689f38_34 3 1, check_6b19ac689f38_34 3 2, check_6b19ac689f38_34 3 3, check_6b19ac689f38_34 0 0, check_6b19ac689f38_34 3 4) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第三十八条　人数较多或者居住分散的村，可以设立村民代表会议。村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表总数由村民委员会确定，不得少于三十人。村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人，每户最多产生一名村民代表。
村民代表应当向其推选户或者村民小组负责，接受村民监督。
数量下限 · 「不得少于三十人」
-/
def check_6b19ac689f38_38 := floorMet 30
theorem rule_6b19ac689f38_38 (actual : Nat) : check_6b19ac689f38_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6b19ac689f38_38 29, check_6b19ac689f38_38 30, check_6b19ac689f38_38 31) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第三十九条　村民代表丧失行为能力或者被判处刑罚的，其资格自行终止。村民代表严重违反村民自治章程、村规民约，或者无正当理由连续三次不参加村民代表会议的，由原推选单位终止其资格。
原推选单位三分之一以上年满十八周岁的村民或者户的代表联名，可以向村民委员会书面提出取消其推选的村民代表资格。村民委员会在接到符合条件的取消资格要求三十日内，应当召集原推选单位三分之二以上年满十八周岁的村民或者户的代表进行表决。表决应当经到会人数的过半数通过。
村民代表出缺的，应当由原推选单位补选。
过半数 · 「过半数」
-/
def check_6b19ac689f38_39 := moreThanHalf
theorem rule_6b19ac689f38_39 (total yes : Nat) :
    check_6b19ac689f38_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6b19ac689f38_39 6 3, check_6b19ac689f38_39 6 4, check_6b19ac689f38_39 5 3, check_6b19ac689f38_39 5 6, check_6b19ac689f38_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第四十条　村民代表会议由村民委员会召集。村民代表会议每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。召集村民代表会议，应当提前五日通知村民代表会议组成人员；遇有特殊情况的，可以临时通知。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
法律、法规另有规定的，依照其规定。
提前量 · 「提前五日」
-/
def check_6b19ac689f38_40 := leadDifference 5
theorem rule_6b19ac689f38_40 (actual : Nat) : check_6b19ac689f38_40 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_6b19ac689f38_40 4, check_6b19ac689f38_40 5, check_6b19ac689f38_40 6) = (-1, 0, 1) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第四十二条　村民小组在村民委员会的组织下开展活动。村民小组会议讨论决定本村民小组的重要事项。村民小组组长由村民小组会议推选。
村民小组会议由村民小组组长召集和主持。本村民小组有十分之一以上年满十八周岁的村民或者三分之一以上的户的代表提议，应当召集村民小组会议。召集村民小组会议，应当提前十日通知本村民小组的村民；遇有特殊情况的，可以临时通知。
召开村民小组会议，应当由本村民小组三分之二以上的年满十八周岁的村民，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
提前量 · 「提前十日」
-/
def check_6b19ac689f38_42 := leadDifference 10
theorem rule_6b19ac689f38_42 (actual : Nat) : check_6b19ac689f38_42 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_6b19ac689f38_42 9, check_6b19ac689f38_42 10, check_6b19ac689f38_42 11) = (-1, 0, 1) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第四十五条　村民委员会依法开展村务公开，及时公布相关信息，接受村民监督。
村民委员会应当设立村务公开栏，可以采用现代信息技术进行村务公开。公布的期限不得少于十五日。村民委员会应当保证公布事项的真实性，并接受村民的查询。
村民委员会不及时公布应当公布的事项或者公布的事项不真实的，村民有权向乡镇人民政府、街道办事处或者县（市、区）人民政府及其有关主管部门反映，有关单位应当负责调查核实，责令依法公布；经查证确有违法行为的，有关人员应当依法承担责任。
数量下限 · 「不得少于十五日」
-/
def check_6b19ac689f38_45 := floorMet 15
theorem rule_6b19ac689f38_45 (actual : Nat) : check_6b19ac689f38_45 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_6b19ac689f38_45 14, check_6b19ac689f38_45 15, check_6b19ac689f38_45 16) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第四十七条　村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。民主评议由村务监督委员会主持，每年至少进行一次，且评议间隔时间不少于六个月，民主评议结果应当及时向村民公布。
村民委员会成员连续两次被评议不称职的，其职务终止。
数量下限 · 「不少于六个月」
-/
def check_6b19ac689f38_47 := floorMet 6
theorem rule_6b19ac689f38_47 (actual : Nat) : check_6b19ac689f38_47 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_6b19ac689f38_47 5, check_6b19ac689f38_47 6, check_6b19ac689f38_47 7) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文
第三十六条　各级人民政府开发的适合残疾人就业的公益性岗位，应当按照不低于百分之十的比例专项用于安排残疾人就业。
乡镇、县（市、区）人民政府应当将残疾人专职干事纳入社会工作者队伍和公益性岗位规范管理，保障其工资、福利、社会保险待遇；对基层群众性自治组织和社区残疾人专职委员按照规定给予补贴，所需经费由本级财政负担。
比例下限 · 「不低于百分之十」
-/
def check_e6aa27b1e2a6_36 := fractionMin 10 100
theorem rule_e6aa27b1e2a6_36 (total part : Nat) :
    check_e6aa27b1e2a6_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_e6aa27b1e2a6_36 100 9, check_e6aa27b1e2a6_36 100 10, check_e6aa27b1e2a6_36 100 11, check_e6aa27b1e2a6_36 0 0, check_e6aa27b1e2a6_36 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文
第三十五条　违反本办法规定，在规定的采摘期前采摘列入保护的水生野生经济植物的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构责令改正，给予警告，没收采摘物，可以并处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_18009cbf8e22_35 := ceilingMet 100000
theorem rule_18009cbf8e22_35 (actual : Nat) : check_18009cbf8e22_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_18009cbf8e22_35 99999, check_18009cbf8e22_35 100000, check_18009cbf8e22_35 100001) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文
第三十三条　违反本办法第二十条规定，在煤炭产品中掺杂、掺假，以次充好的，责令停止销售，没收违法所得，并处违法所得一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_f44f060c38a5_33 := scaledBand 1 5
theorem rule_f44f060c38a5_33 (base paid : Nat) :
    check_f44f060c38a5_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f44f060c38a5_33 101 100, check_f44f060c38a5_33 101 101, check_f44f060c38a5_33 101 505, check_f44f060c38a5_33 101 506, check_f44f060c38a5_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文
第二十九条　违反《矿山安全法》规定有下列行为之一的，由劳动行政主管部门责令限期改正，可以并处罚款；情节严重的，提请县级以上人民政府决定责令停业整顿。劳动行政主管部门并处罚款的按以下标准执行：
（一）未对职工进行安全教育、培训，分配职工上岗作业的，处以矿山企业（含个体采矿者，下同）1000元罚款；对矿长未取得安全资格证书和特种作业人员未经培训上岗的，处以矿山企业3000元至5000元罚款。
（二）使用不符合国家安全标准或者行业安全标准的设备、器材、防护用品、安全检测仪器的，处以矿山企业5000元以下罚款；
（三）未按照国家规定提取或者使用安全技术措施专项费用的，处以矿山企业5000元至１万元罚款；
（四）拒绝矿山安全监督人员现场检查或者在被检查时隐瞒事故隐患、不如实反映情况的，处以矿山企业3000元罚款；
（五）未按照规定及时、如实报告矿山事故的，处以矿山企业3000元至１万元罚款；
（六）矿山建设工程的安全设施未经验收或者验收不合格，擅自投入生产的，处以矿山企业5000元至10万元罚款。拒不停止生产的，由劳动行政主管部门提请县级以上人民政府决定由矿产资源主管部门吊销《采矿许可证》。
对有上述六种情况之一的企业法定代表人和责任人员应当按照对企业罚款额度的10％给予罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_79f283f17670_29 := ceilingMet 500000
theorem rule_79f283f17670_29 (actual : Nat) : check_79f283f17670_29 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_79f283f17670_29 499999, check_79f283f17670_29 500000, check_79f283f17670_29 500001) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文
第三十条　违反本办法第十九条、第二十一条规定，未按照规定进行检查监测或未按照国家标准设置安全标志的，由管理矿山企业的主管部门或劳动行政主管部门责令限期改正。逾期不改的，由劳动行政主管部门处以矿山企业1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_79f283f17670_30 := ceilingMet 100000
theorem rule_79f283f17670_30 (actual : Nat) : check_79f283f17670_30 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_79f283f17670_30 99999, check_79f283f17670_30 100000, check_79f283f17670_30 100001) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第四十一条　除应急施工作业外，经批准占用道路施工作业的，施工单位应当提前五日向社会公告，并遵守下列规定：
（一）在批准的路段和期限内进行；
（二）在作业区周围设置围挡，夜间在围挡设施上设置并开启照明设备；
（三）在距来车方向不少于五十米的地点设置施工标志或者注意危险警告标志，夜间在距来车方向不少于一百米的地点设置反光的施工标志或者注意危险警告标志；
（四）施工作业人员按照规定穿戴反光服饰，注意避让来往车辆。
道路管理部门和公安机关交通管理部门应当加强监督管理，督促工程按时完工；符合通行条件的，立即恢复通行。
数量下限 · 「不少于五十米」
-/
def check_f8d99323e4e3_41 := floorMet 50
theorem rule_f8d99323e4e3_41 (actual : Nat) : check_f8d99323e4e3_41 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_f8d99323e4e3_41 49, check_f8d99323e4e3_41 50, check_f8d99323e4e3_41 51) = (false, true, true) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第五十六条　驾驶非机动车应当符合道路交通安全法律、法规的要求，并遵守下列规定：
（一）驾驶或者乘坐电动自行车时，规范佩戴安全头盔；
（二）不得驾驶有加装座位等影响行驶安全的装置的非机动车；
（三）不得驾驶非法拼装的非机动车或者改装动力装置、速度装置的非机动车；
（四）通过有交通信号灯控制的交叉路口，遇有放行信号时及时通过，不得在路口内逗留、缓行；
（五）不得在车行道内停车滞留或者三人以上并排骑行；
（六）转弯前，设有转向灯的，应当开启转向灯；没有转向灯的，伸手示意；
（七）制动器失效的，不得在道路上骑行；
（八）自行车、燃油助力车、电动自行车在城市市区道路上不得载人，其中安装有固定安全座椅的，可以附载一名十二周岁以下的儿童；在其他道路上载人不得超过一人；
（九）未成年人驾驶自行车、电动自行车，不得搭载人员；
（十）人力客运三轮车按照核定的人数载人，人力货运三轮车不得载人；
（十一）不得进入高速公路、城市快速路或者其他封闭的机动车专用道。
数量上限 · 「不得超过一人」
-/
def check_f8d99323e4e3_56 := ceilingMet 1
theorem rule_f8d99323e4e3_56 (actual : Nat) : check_f8d99323e4e3_56 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f8d99323e4e3_56 0, check_f8d99323e4e3_56 1, check_f8d99323e4e3_56 2) = (true, true, false) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第六十五条　机动车发生交通事故造成人身伤亡、财产损失，超过机动车强制保险责任限额部分，机动车与机动车之间发生交通事故的，由有过错的一方承担赔偿责任；双方都有过错的，按照各自过错的比例分担责任。机动车与非机动车、行人之间发生交通事故的，非机动车驾驶人、行人没有过错的，由机动车一方承担赔偿责任，但是有证据证明非机动车驾驶人、行人有过错的，机动车一方参照下列规定承担赔偿责任：
（一）非机动车驾驶人、行人负事故全部责任的，承担不超过百分之十的赔偿责任；
（二）非机动车驾驶人、行人负事故主要责任的，承担百分之三十至四十的赔偿责任；
（三）非机动车驾驶人、行人负事故同等责任的，承担百分之六十至七十的赔偿责任；
（四）非机动车驾驶人、行人负事故次要责任的，承担百分之八十至九十的赔偿责任。
交通事故的损失是由非机动车驾驶人、行人故意碰撞机动车造成的，机动车一方不承担赔偿责任。
比例上限 · 「不超过百分之十」
-/
def check_f8d99323e4e3_65 := fractionMax 10 100
theorem rule_f8d99323e4e3_65 (total part : Nat) :
    check_f8d99323e4e3_65 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_f8d99323e4e3_65 100 9, check_f8d99323e4e3_65 100 10, check_f8d99323e4e3_65 100 11, check_f8d99323e4e3_65 0 0, check_f8d99323e4e3_65 100 101) =
    (true, true, false, false, false) := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文
第三十条　违反本办法规定，未取得人工繁育许可证繁育省重点保护野生动物的，由县级人民政府野生动物保护主管部门没收野生动物和违法所得，并处野生动物价值一倍以上十倍以下罚款。
倍数罚款 · 「一倍以上十倍以下罚款」
-/
def check_4f44749c8740_30 := scaledBand 1 10
theorem rule_4f44749c8740_30 (base paid : Nat) :
    check_4f44749c8740_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_4f44749c8740_30 101 100, check_4f44749c8740_30 101 101, check_4f44749c8740_30 101 1010, check_4f44749c8740_30 101 1011, check_4f44749c8740_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文
第三十一条　违反本办法规定，出售、购买、利用省重点保护野生动物及其制品的，由县级人民政府野生动物保护主管部门和市场监督管理部门按照职责分工没收野生动物及其制品和违法所得，责令关闭违法经营场所，并处野生动物及其制品价值二倍以上二十倍以下罚款。
倍数罚款 · 「二倍以上二十倍以下罚款」
-/
def check_4f44749c8740_31 := scaledBand 2 20
theorem rule_4f44749c8740_31 (base paid : Nat) :
    check_4f44749c8740_31 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 18 * base :=
  scaled_offset 2 20 base paid (by decide)
example : (check_4f44749c8740_31 101 201, check_4f44749c8740_31 101 202, check_4f44749c8740_31 101 2020, check_4f44749c8740_31 101 2021, check_4f44749c8740_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第四十六条　就业困难人员享受社会保险补贴和岗位补贴的期限最长不超过三年。距法定退休年龄不足五年的就业困难人员享受社会保险补贴和岗位补贴的期限，可以延长至退休。
数量上限 · 「不超过三年」
-/
def check_b44000a27e24_46 := ceilingMet 3
theorem rule_b44000a27e24_46 (actual : Nat) : check_b44000a27e24_46 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b44000a27e24_46 2, check_b44000a27e24_46 3, check_b44000a27e24_46 4) = (true, true, false) := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第六十九条　职业中介机构违反本条例第三十七条第一至四项的，依照《中华人民共和国就业促进法》予以处罚；违反本条例第三十七条第六项的，依照《禁止使用童工规定》予以处罚；违反本条例第三十七条其他各项的，由人力资源社会保障部门责令限期改正，没有违法所得的，可以处一万元以下的罚款，有违法所得的，可以处不超过违法所得三倍的罚款，但是，最高不得超过三万元，情节严重的，提请工商行政管理部门依法吊销营业执照。
罚款上限 · 「一万元以下的罚款」
-/
def check_b44000a27e24_69 := ceilingMet 1000000
theorem rule_b44000a27e24_69 (actual : Nat) : check_b44000a27e24_69 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b44000a27e24_69 999999, check_b44000a27e24_69 1000000, check_b44000a27e24_69 1000001) = (true, true, false) := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第十六条　工会劳动法律监督委员会对用人单位违反劳动法律、法规，侵犯职工合法权益的行为，可以进行必要的调查，充分听取职工和用人单位的意见，查阅、复制有关资料，核查事实，如实记录。调查记录经用人单位核阅后，由调查人员和用人单位有关人员共同签名或者盖章。用人单位有关人员拒绝签名或者盖章的，应当在记录上注明。
工会劳动法律监督员对用人单位进行调查时，应当不少于两人；工会劳动法律监督员只有一人的，由上一级工会劳动法律监督委员会指派工会劳动法律监督员参加调查。
工会劳动法律监督员应当认真履职、遵纪守法，不得徇私舞弊、牟取不正当利益，不得泄露在履职过程中知悉的个人信息和用人单位的商业秘密。
数量下限 · 「不少于两人」
-/
def check_6d6846166020_16 := floorMet 2
theorem rule_6d6846166020_16 (actual : Nat) : check_6d6846166020_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6d6846166020_16 1, check_6d6846166020_16 2, check_6d6846166020_16 3) = (false, true, true) := by decide

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文
第六条　凡常住户口在本省的当年12月31日前年满18周岁的男性公民，应当持本人身份证、户口簿和学历证明，到户口所在地的乡（镇）、街道人民武装部进行兵役登记。年满17周岁的应届高中（含相当高中学历的学校）毕业生，本人自愿或者根据需要也可以进行兵役登记。他人不得代为登记。
普通高中应届毕业生的兵役登记，可以由县级兵役机关在毕业前到学校实施，有关学校应当积极配合。
年满周岁 · 「年满18周岁」
-/
def check_75da99fbd1ba_6 := floorMet 18
theorem rule_75da99fbd1ba_6 (actual : Nat) : check_75da99fbd1ba_6 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_75da99fbd1ba_6 17, check_75da99fbd1ba_6 18, check_75da99fbd1ba_6 19) = (false, true, true) := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文
第二十二条　快递经营企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人。对约定上门投递的快件，快递经营企业应当按照快递服务国家标准提供至少两次免费投递，与用户另有约定的除外。
快递经营企业未经用户同意，不得代为确认收到快件，不得将快件放置在无人保管的地方。收件人或者寄件人要求将快件放置在无人保管地方的，快递经营企业应当告知用户快件遗失或者损毁的风险；快件遗失或者损毁的，赔偿责任适用民事法律的规定。
鼓励快递经营企业在快递运单或者网络订单应用程序中为寄件人提供投递时间、投递方式等个性化、差异化的快递服务选择。
数量下限 · 「至少两次」
-/
def check_95a1acd2776b_22 := floorMet 2
theorem rule_95a1acd2776b_22 (actual : Nat) : check_95a1acd2776b_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95a1acd2776b_22 1, check_95a1acd2776b_22 2, check_95a1acd2776b_22 3) = (false, true, true) := by decide

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文
第二十五条　经认定登记的技术合同，属于职务技术成果的，卖方应当从技术交易的净收入中提取不低于百分之二十五的比例，奖励对技术研究、开发做出重要贡献的人员。经认定登记的技术合同，买方可以在实施该项技术成果的新增收益中提取一定比例，奖励为实施技术成果做出重要贡献的人员。奖励费用按照国家和省有关规定列支，凭认定登记证明和本单位出具的证明到单位基本账户银行提取现金。技术交易奖酬金不计入本单位的奖金总额。
企业、事业单位和其他组织支付的技术合同价款、报酬、使用费或者佣金，按照国家有关规定列支。
比例下限 · 「不低于百分之二十五」
-/
def check_65ecae6791f3_25 := fractionMin 25 100
theorem rule_65ecae6791f3_25 (total part : Nat) :
    check_65ecae6791f3_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_65ecae6791f3_25 100 24, check_65ecae6791f3_25 100 25, check_65ecae6791f3_25 100 26, check_65ecae6791f3_25 0 0, check_65ecae6791f3_25 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文
第二十九条　提供虚假技术信息或者骗取技术合同认定登记证明的，由原技术合同认定登记机构撤销认定登记证明；由科学技术行政部门没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_65ecae6791f3_29 := scaledBand 1 3
theorem rule_65ecae6791f3_29 (base paid : Nat) :
    check_65ecae6791f3_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_65ecae6791f3_29 101 100, check_65ecae6791f3_29 101 101, check_65ecae6791f3_29 101 303, check_65ecae6791f3_29 101 304, check_65ecae6791f3_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文
第五十条　利用公共资源建设的景区的门票以及景区内的游览场所、交通工具等另行收费项目，实行政府定价或者政府指导价；收费项目已收回投资成本的，应当相应降低价格或者取消收费。
景区应当在景区入口显著位置，公告门票价格、另行收费项目以及免收或者优惠门票的对象、条件和标准。
调整政府定价、政府指导价的门票价格，应当提前六个月公布；提高同一门票价格的间隔不得低于三年，提高幅度不得超过国家规定的限额。
政府投资的景区应当按照有关规定对残疾人、老年人、现役军人、未成年人和全日制在校学生等旅游者优惠或者免费开放。鼓励社会投资的景区向上述旅游者优惠或者免费开放。
数量下限 · 「不得低于三年」
-/
def check_09bd5585ebde_50 := floorMet 3
theorem rule_09bd5585ebde_50 (actual : Nat) : check_09bd5585ebde_50 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_09bd5585ebde_50 2, check_09bd5585ebde_50 3, check_09bd5585ebde_50 4) = (false, true, true) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第十二条　无线电频率使用许可的期限不得超过十年。无线电频率使用许可期限届满后，继续或者终止使用无线电频率的，应当按照国家有关规定办理相关手续。
举办国际会议、体育比赛、科学实验或者其他重大社会活动，需要临时使用无线电频率的，由活动主办单位或者承办单位向省无线电管理机构提出临时使用许可申请。无线电频率临时使用许可的期限最长不得超过一年。
数量上限 · 「不得超过十年」
-/
def check_64bbfdf49564_12 := ceilingMet 10
theorem rule_64bbfdf49564_12 (actual : Nat) : check_64bbfdf49564_12 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_64bbfdf49564_12 9, check_64bbfdf49564_12 10, check_64bbfdf49564_12 11) = (true, true, false) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第四十三条　无线电管理机构进行监督检查时，执法人员不得少于二人，并应当向当事人和有关人员出示执法证件。当事人或者相关人员应当配合，并如实提供与检查相关的资料，不得妨碍、阻挠无线电监督检查。
数量下限 · 「不得少于二人」
-/
def check_64bbfdf49564_43 := floorMet 2
theorem rule_64bbfdf49564_43 (actual : Nat) : check_64bbfdf49564_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_64bbfdf49564_43 1, check_64bbfdf49564_43 2, check_64bbfdf49564_43 3) = (false, true, true) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第二条　本省行政区域内未成年人保护适用本条例。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_bb709dcc5de3_2 := younger 18
theorem rule_bb709dcc5de3_2 (actual : Nat) : check_bb709dcc5de3_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_bb709dcc5de3_2 17, check_bb709dcc5de3_2 18, check_bb709dcc5de3_2 19) = (true, false, false) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第十七条　学校、幼儿园应当建立未成年人体质监测制度，发现未成年人出现营养不良、近视、肥胖、龋齿等倾向或者有影响体质的不良行为习惯的，应当进行必要的干预，并督促、指导其父母或者其他监护人及时给予健康保障。
学校应当保障未成年学生在校期间每天体育锻炼活动时间不少于一小时；学校体育设施应当在国家法定节假日、休息日和寒暑假期按照有关规定向未成年学生和周边未成年人免费或者优惠开放。
数量下限 · 「不少于一小时」
-/
def check_bb709dcc5de3_17 := floorMet 1
theorem rule_bb709dcc5de3_17 (actual : Nat) : check_bb709dcc5de3_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bb709dcc5de3_17 0, check_bb709dcc5de3_17 1, check_bb709dcc5de3_17 2) = (false, true, true) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第四十二条　网络产品和服务提供者应当依法履行下列未成年人保护义务：
建立便捷、合理、有效的投诉和举报渠道，公开投诉、举报方式等信息，及时受理并处理涉及未成年人的投诉、举报；
建立涉及未成年人的信息审查、评估机制，对产品和服务内容定期检查，发现存在可能影响、危害未成年人身心健康或者利用网络对未成年人实施违法犯罪行为的，应当及时采取提示、删除、屏蔽、断开链接等处置措施，保存有关记录，并依法向网信、公安等部门报告；
（三）落实网络游戏用户账号实名注册和登录要求，采取人脸验证、身份证核验等有效技术措施，识别参与网络游戏的未成年人身份，对未实名注册和登录的未成年人不得提供游戏服务；
（四）不得为未满十六周岁的未成年人提供网络直播发布者账号注册服务；为年满十六周岁的未成年人提供网络直播发布者账号注册服务时，应当对其身份信息进行认证，并征得其父母或者其他监护人同意；
（五）不得违反规定为未成年人提供现金充值、礼物购买、在线支付等网络直播打赏服务，不得诱导未成年人参与应援集资、投票打榜、刷量控评等网络活动；
（六）发现未成年人通过网络发布私密信息的，应当及时提示，并采取必要的保护措施；
（七）法律法规规定的其他未成年人保护义务。
未满周岁 · 「未满十六周岁」
-/
def check_bb709dcc5de3_42 := younger 16
theorem rule_bb709dcc5de3_42 (actual : Nat) : check_bb709dcc5de3_42 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_bb709dcc5de3_42 15, check_bb709dcc5de3_42 16, check_bb709dcc5de3_42 17) = (true, false, false) := by decide

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文
第二十八条　省、设区的市人民政府标准化行政主管部门应当建立健全地方标准实施信息反馈和评估机制，根据信息反馈和评估情况对其制定的标准进行复审。地方标准的复审周期一般不超过五年。对不适应经济社会发展需要和技术进步的应当及时修订或者废止。
数量上限 · 「不超过五年」
-/
def check_9a2c971c9263_28 := ceilingMet 5
theorem rule_9a2c971c9263_28 (actual : Nat) : check_9a2c971c9263_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_9a2c971c9263_28 4, check_9a2c971c9263_28 5, check_9a2c971c9263_28 6) = (true, true, false) := by decide

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文
第五十一条　在新建城镇居住区配建的社区养老服务设施内，从事社区养老服务的组织应当统筹考虑本社区残疾人数量、实际需求等因素，按照面积不低于百分之十的比例设置具有康复功能的设施，保障本社区老年残疾人的康复需求。
已建成的城镇居住区不能满足残疾人康复服务需求的，所在地县（市、区）人民政府应当通过新建、改建、购置、置换、租赁等方式配置康复服务设施。
比例下限 · 「不低于百分之十」
-/
def check_3fb46c567450_51 := fractionMin 10 100
theorem rule_3fb46c567450_51 (total part : Nat) :
    check_3fb46c567450_51 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_3fb46c567450_51 100 9, check_3fb46c567450_51 100 10, check_3fb46c567450_51 100 11, check_3fb46c567450_51 0 0, check_3fb46c567450_51 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文
第四十九条　制定、修改涉及民营经济的地方性法规、地方政府规章、行政规范性文件，应当广泛听取民营经济组织以及行业协会商会等社会组织的意见建议，并按照国家和省有关规定开展公平竞争审查、宏观政策取向一致性评估，保持政策的连续性、稳定性。除依法需要保密外，地方性法规、地方政府规章、行政规范性文件，应当向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_84990a8038d7_49 := floorMet 30
theorem rule_84990a8038d7_49 (actual : Nat) : check_84990a8038d7_49 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_84990a8038d7_49 29, check_84990a8038d7_49 30, check_84990a8038d7_49 31) = (false, true, true) := by decide

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文
第二十八条　违反本条例规定，开展气候可行性论证使用不符合国家气象技术标准的气象资料，或者向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源探测资料的，由县级以上气象主管机构责令改正，给予警告，可以并处三万元以下的罚款；构成犯罪的，依法追究刑事责任。
县级以上人民政府以及有关部门在气候资源保护和开发利用工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_a4432ed75afa_28 := ceilingMet 3000000
theorem rule_a4432ed75afa_28 (actual : Nat) : check_a4432ed75afa_28 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_a4432ed75afa_28 2999999, check_a4432ed75afa_28 3000000, check_a4432ed75afa_28 3000001) = (true, true, false) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文
第三十一条　违反本条例规定，侵占、损毁或者擅自移动气象灾害防御设施，由气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施的，可以处五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_be091daf549b_31 := ceilingMet 5000000
theorem rule_be091daf549b_31 (actual : Nat) : check_be091daf549b_31 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_be091daf549b_31 4999999, check_be091daf549b_31 5000000, check_be091daf549b_31 5000001) = (true, true, false) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文
第三十二条　违反本条例规定，非法向社会发布、传播或者拒绝与延迟按正常途径发布、传播天气、气候灾害预报、警报、预警信号及天气、气候实况的，由气象主管机构按照权限责令改正，给予警告，可以并处五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款上限 · 「五万元以下的罚款」
-/
def check_be091daf549b_32 := ceilingMet 5000000
theorem rule_be091daf549b_32 (actual : Nat) : check_be091daf549b_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_be091daf549b_32 4999999, check_be091daf549b_32 5000000, check_be091daf549b_32 5000001) = (true, true, false) := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文
第三十三条　违反本条例规定，有下列行为之一的，由气象主管机构或者其他有关部门责令限期改正，可以处三万元以下的罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装雷电灾害防护装置不安装的；
（二）拒绝雷电灾害防护装置检测或者检测不合格又不整改的。
罚款上限 · 「三万元以下的罚款」
-/
def check_be091daf549b_33 := ceilingMet 3000000
theorem rule_be091daf549b_33 (actual : Nat) : check_be091daf549b_33 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_be091daf549b_33 2999999, check_be091daf549b_33 3000000, check_be091daf549b_33 3000001) = (true, true, false) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文
第五十三条　违反本条例规定，破堰种植造成水土流失的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_30cb59a90895_53 := ceilingMet 5000000
theorem rule_30cb59a90895_53 (actual : Nat) : check_30cb59a90895_53 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_30cb59a90895_53 4999999, check_30cb59a90895_53 5000000, check_30cb59a90895_53 5000001) = (true, true, false) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文
第五十五条　违反本条例规定，水土保持技术服务单位有下列行为之一的，由县级以上人民政府水行政主管部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处五万元以下的罚款；情节严重的，由省人民政府水行政主管部门列入不良行为记录名单，并向社会公布：
（一）弄虚作假，谋取不正当利益的；
（二）伪造、虚报、瞒报数据的；
（三）拒绝接受监督检查或者在监督检查中隐瞒有关情况、提供虚假材料的。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_30cb59a90895_55 := scaledBand 1 3
theorem rule_30cb59a90895_55 (base paid : Nat) :
    check_30cb59a90895_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_30cb59a90895_55 101 100, check_30cb59a90895_55 101 101, check_30cb59a90895_55 101 303, check_30cb59a90895_55 101 304, check_30cb59a90895_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第二十四条　实行排污许可管理的企业事业单位和其他生产经营者，应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，建立管理台账，并保存原始监测记录和管理台账，对监测数据的真实性和准确性负责。原始监测记录和管理台账保存期限不得少于五年。
实行排污许可重点管理的企业事业单位和其他生产经营者应当安装、使用、维护水污染物排放自动监测设备，开展监控、自动监测，与生态环境主管部门的监控设备联网，并保证监测设备正常运行。生态环境主管部门发现自动监测设备传输数据异常的，应当及时调查处理。
数量下限 · 「不得少于五年」
-/
def check_8979e7549857_24 := floorMet 5
theorem rule_8979e7549857_24 (actual : Nat) : check_8979e7549857_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_8979e7549857_24 4, check_8979e7549857_24 5, check_8979e7549857_24 6) = (false, true, true) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第三十二条　旅客班轮运输应当按照公布的班期、班次运行；变更班期、班次的，应当提前十五日向社会公布。
因不可抗力等原因临时变更、取消旅客班轮运输班期、班次的，应当及时公告，并按照有关规定做好退票、换票等服务工作，不得另行加收费用。
提前量 · 「提前十五日」
-/
def check_be691cf34257_32 := leadDifference 15
theorem rule_be691cf34257_32 (actual : Nat) : check_be691cf34257_32 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_be691cf34257_32 14, check_be691cf34257_32 15, check_be691cf34257_32 16) = (-1, 0, 1) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第十五条　货物装载、配载源头单位应当遵守下列规定：
（一）明确本单位有关从业人员职责，建立并落实责任追究制度；
（二）建立货物装载、配载制度，公示法定装载、配载标准；
（三）安装符合标准的称重设备和监控设备并保持正常运行；
（四）对驶离装载、配载地点的货物运输车辆如实计重、检测，出具装载、配载证明；
（五）建立货物装载、配载台账，对货物运输车辆的证件、驾驶人和货物名称、重量、尺寸等货物装载、配载信息如实登记，并保存至少六个月；
（六）接受并配合有关部门的监督检查。
数量下限 · 「至少六个月」
-/
def check_766ff4c17d8e_15 := floorMet 6
theorem rule_766ff4c17d8e_15 (actual : Nat) : check_766ff4c17d8e_15 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_766ff4c17d8e_15 5, check_766ff4c17d8e_15 6, check_766ff4c17d8e_15 7) = (false, true, true) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第二十四条　县级以上人民政府交通运输主管部门可以在主要货物运输通道、重要桥梁入口、省界出入口以及货物运输流量较大的路段和节点，设置超限检测技术监控设施以及明显标志；同步、同址设置交通技术监控设备的，应当征得同级公安机关同意。
超限检测技术监控设施投入使用的，县级以上人民政府交通运输主管部门应当提前三十日在当地主要媒体或者官方网站等进行公告。
提前量 · 「提前三十日」
-/
def check_766ff4c17d8e_24 := leadDifference 30
theorem rule_766ff4c17d8e_24 (actual : Nat) : check_766ff4c17d8e_24 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_766ff4c17d8e_24 29, check_766ff4c17d8e_24 30, check_766ff4c17d8e_24 31) = (-1, 0, 1) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第三十条　对违反本条例的出海船舶或者人员，当场不能按照法定程序作出处罚决定且事后难以执行的，公安边防机关可以暂扣船舶。
决定暂扣船舶的，经县级以上公安边防机关主要负责人批准后实施；处罚决定执行后，公安边防机关应当立即解除暂扣措施。暂扣船舶最长不得超过三十日。
数量上限 · 「最长不得超过三十日」
-/
def check_a3551adf0959_30 := ceilingMet 30
theorem rule_a3551adf0959_30 (actual : Nat) : check_a3551adf0959_30 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_a3551adf0959_30 29, check_a3551adf0959_30 30, check_a3551adf0959_30 31) = (true, true, false) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文
第十七条　基础测绘成果实行定期更新制度。
国家基本比例尺地图、影像图、数字化产品、时空信息数据库、地理信息公共服务平台等基础测绘成果，更新周期不超过二年，其他基础测绘成果的更新周期不超过五年。
县级以上人民政府有关部门和单位应当按照国家规定，及时向同级自然资源主管部门提供或者共享有关行政区域界线、地名地址、水系、交通、居民点、植被等地理信息的变化情况。
数量上限 · 「不超过二年」
-/
def check_c01ec17fe3ce_17 := ceilingMet 2
theorem rule_c01ec17fe3ce_17 (actual : Nat) : check_c01ec17fe3ce_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c01ec17fe3ce_17 1, check_c01ec17fe3ce_17 2, check_c01ec17fe3ce_17 3) = (true, true, false) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文
第五十四条　违反本条例规定，编制行政区划地图标载地理要素收取费用的，由设区的市、县（市）人民政府自然资源主管部门责令改正，给予警告，并可以处违法所得一倍以上两倍以下的罚款。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_c01ec17fe3ce_54 := scaledBand 1 2
theorem rule_c01ec17fe3ce_54 (base paid : Nat) :
    check_c01ec17fe3ce_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c01ec17fe3ce_54 101 100, check_c01ec17fe3ce_54 101 101, check_c01ec17fe3ce_54 101 202, check_c01ec17fe3ce_54 101 203, check_c01ec17fe3ce_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文
第三十六条　违反本条例规定，未经批准或者骗取批准，非法占用海域的，由海洋行政主管部门或者其所属的海洋监察机构责令退还非法占用的海域，限期恢复海域原状，没收违法所得，并按下列规定处以罚款：
（一）非法占用海域进行围海、填海活动的，并处非法占用海域期间内该海域面积应缴纳的海域使用金十倍以上二十倍以下的罚款；
（二）非法占用海域进行其他活动的，并处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_26f07fd0c6c7_36 := scaledBand 10 20
theorem rule_26f07fd0c6c7_36 (base paid : Nat) :
    check_26f07fd0c6c7_36 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_26f07fd0c6c7_36 101 1009, check_26f07fd0c6c7_36 101 1010, check_26f07fd0c6c7_36 101 2020, check_26f07fd0c6c7_36 101 2021, check_26f07fd0c6c7_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文
第三十八条　违反本条例规定，海域使用权人未按规定合理使用海域，闲置海域超过一年的，由县级以上人民政府海洋行政主管部门或者其所属的海洋监察机构处闲置期间内该海域面积应缴纳的海域使用金一倍以上三倍以下的罚款；连续闲置海域超过二年的，处闲置期间内该海域面积应缴纳的海域使用金三倍以上十倍以下的罚款；情节严重的，由颁发海域使用权证书的人民政府吊销海域使用权证书。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_26f07fd0c6c7_38 := scaledBand 1 3
theorem rule_26f07fd0c6c7_38 (base paid : Nat) :
    check_26f07fd0c6c7_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_26f07fd0c6c7_38 101 100, check_26f07fd0c6c7_38 101 101, check_26f07fd0c6c7_38 101 303, check_26f07fd0c6c7_38 101 304, check_26f07fd0c6c7_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文
第三十九条　违反本条例规定，擅自改变海域用途的，由海洋行政主管部门或者其所属的海洋监察机构责令限期改正，没收违法所得，并处罚款；逾期不改正的，由颁发海域使用权证书的人民政府注销海域使用权证书，收回海域使用权。罚款按照下列规定执行：
（一）将海域用途改为填海型项目用海的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金十倍以上十五倍以下的罚款；
（二）将海域用途改为围海型项目用海的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金八倍以上十二倍以下的罚款；
（三）其他擅自改变海域用途的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金五倍以上十倍以下的罚款。
倍数罚款 · 「十倍以上十五倍以下的罚款」
-/
def check_26f07fd0c6c7_39 := scaledBand 10 15
theorem rule_26f07fd0c6c7_39 (base paid : Nat) :
    check_26f07fd0c6c7_39 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 5 * base :=
  scaled_offset 10 15 base paid (by decide)
example : (check_26f07fd0c6c7_39 101 1009, check_26f07fd0c6c7_39 101 1010, check_26f07fd0c6c7_39 101 1515, check_26f07fd0c6c7_39 101 1516, check_26f07fd0c6c7_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第四十三条　修理加工业经营者应当在修理、加工前告知消费者所需要的零部件、材料性能、期限、费用等真实情况，不得擅自更换或者故意损毁零部件，不得虚列修理、加工项目；使用的零部件和材料不得以次充好、以假充真。
经营者对修理的部位应当予以包修，包修期不得少于三十日；经营者承诺包修期多于三十日的，依照其承诺。包修期自商品修复并交付消费者之日起计算。国家另有规定的，从其规定。
数量下限 · 「不得少于三十日」
-/
def check_4ff885f9e29d_43 := floorMet 30
theorem rule_4ff885f9e29d_43 (actual : Nat) : check_4ff885f9e29d_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4ff885f9e29d_43 29, check_4ff885f9e29d_43 30, check_4ff885f9e29d_43 31) = (false, true, true) := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第十六条　价格认定机构办理价格认定业务时，不得少于二人。
价格认定人员在价格认定工作中，可以查阅与价格认定事项有关的账目、文件等资料；需要价格认定提出机关配合的，价格认定提出机关应当给予配合。
数量下限 · 「不得少于二人」
-/
def check_34e1f9b0d3fe_16 := floorMet 2
theorem rule_34e1f9b0d3fe_16 (actual : Nat) : check_34e1f9b0d3fe_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_34e1f9b0d3fe_16 1, check_34e1f9b0d3fe_16 2, check_34e1f9b0d3fe_16 3) = (false, true, true) := by decide

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文
第十九条　临时使用内河港口岸线的期限不得超过一年；临时使用沿海港口岸线的期限不得超过二年。期限届满确需继续使用的，应当在期限届满三十日前向设区的市人民政府交通港口管理部门提出续期申请。续期期限最长不得超过一年。续期期满后不得再行申请续期。\
临时使用港口岸线，不得建设永久性的建筑物、构筑物及其他设施。建设的临时性设施，岸线使用人应当自使用期满后三个月内自行拆除，恢复岸线原貌。
数量上限 · 「不得超过二年」
-/
def check_4d5da570eeed_19 := ceilingMet 2
theorem rule_4d5da570eeed_19 (actual : Nat) : check_4d5da570eeed_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4d5da570eeed_19 1, check_4d5da570eeed_19 2, check_4d5da570eeed_19 3) = (true, true, false) := by decide

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文
第五十八条　违反本条例规定，有下列行为之一的，由交通港口管理部门责令限期改正；逾期不改正的，由交通港口管理部门申请人民法院强制拆除违法建设的设施；可以处五万元以下的罚款：\
（一）未经依法批准，建设港口设施使用港口岸线的；\
（二）不符合港口总体规划和港区控制性详细规划建设建筑物、构筑物及其他设施的；\
（三）在港口陆域和水域规划控制区内新建、改建或者扩建永久性建筑物、构筑物及其他设施的；\
（四）临时使用港口岸线建设永久性建筑物、构筑物及其他设施的。
罚款上限 · 「五万元以下的罚款」
-/
def check_4d5da570eeed_58 := ceilingMet 5000000
theorem rule_4d5da570eeed_58 (actual : Nat) : check_4d5da570eeed_58 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_4d5da570eeed_58 4999999, check_4d5da570eeed_58 5000000, check_4d5da570eeed_58 5000001) = (true, true, false) := by decide

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域。但是，水田以及用于养殖的人工的水域和滩涂除外。
河流、湖泊、海域等的湿地保护、利用、修复以及相关管理活动，还应当适用有关法律、法规的规定。
数量上限 · 「不超过六米」
-/
def check_e416b85a7b66_3 := ceilingMet 6
theorem rule_e416b85a7b66_3 (actual : Nat) : check_e416b85a7b66_3 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e416b85a7b66_3 5, check_e416b85a7b66_3 6, check_e416b85a7b66_3 7) = (true, true, false) := by decide

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文
第二十条　建设项目确需临时占用湿地的，用地单位或者个人应当按照有关法律、法规的规定办理相关手续。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
用地单位或者个人临时占用湿地，应当制定临时占用湿地恢复方案，明确湿地修复的具体措施。临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
用地单位或者个人临时占用湿地，应当制定临时占用湿地恢复方案，明确湿地修复的具体措施。临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_e416b85a7b66_20 := ceilingMet 2
theorem rule_e416b85a7b66_20 (actual : Nat) : check_e416b85a7b66_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e416b85a7b66_20 1, check_e416b85a7b66_20 2, check_e416b85a7b66_20 3) = (true, true, false) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第二十条　燃气经营企业应当建立燃气设施日常巡查制度，每年对用户安全用气进行定期入户安全检查；发现事故隐患的，应当及时消除。
农村燃气安全管理实行村（居）燃气安全协管员和燃气经营企业驻村（居）安全员制度，对农村燃气居民用户每年进行不少于二次入户安全检查。
燃气经营企业巡查人员进行入户安全检查时，应当主动出示有效证件；乡镇人民政府、街道办事处应当协调村民委员会、居民委员会和物业服务企业等单位配合巡查人员进行入户安全检查。
数量下限 · 「不少于二次」
-/
def check_ed4cfe40233d_20 := floorMet 2
theorem rule_ed4cfe40233d_20 (actual : Nat) : check_ed4cfe40233d_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ed4cfe40233d_20 1, check_ed4cfe40233d_20 2, check_ed4cfe40233d_20 3) = (false, true, true) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第四十二条　违反本条例规定，有第二十八条规定行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对个人用户可处一千元以下罚款，对单位用户可处十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
盗用燃气的，依照有关治安管理处罚的法律规定进行处罚。
罚款上限 · 「一千元以下罚款」
-/
def check_ed4cfe40233d_42 := ceilingMet 100000
theorem rule_ed4cfe40233d_42 (actual : Nat) : check_ed4cfe40233d_42 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_ed4cfe40233d_42 99999, check_ed4cfe40233d_42 100000, check_ed4cfe40233d_42 100001) = (true, true, false) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文
第二十九条　违反本条例第二十一条规定的，由卫生行政部门或者有关行政部门对负有管理责任的单位处以五百元至三千元罚款，对个人处以二十元以下罚款。
罚款上限 · 「二十元以下罚款」
-/
def check_ed99be269c28_29 := ceilingMet 2000
theorem rule_ed99be269c28_29 (actual : Nat) : check_ed99be269c28_29 actual = true ↔ actual - 2000 = 0 :=
  ceiling_excess 2000 actual
example : (check_ed99be269c28_29 1999, check_ed99be269c28_29 2000, check_ed99be269c28_29 2001) = (true, true, false) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第四十二条　车库应当优先满足业主、物业使用人停车需要。业主、物业使用人要求承租车库的，建设单位不得以只售不租为由拒绝，车库租赁费的标准按照有关部门发布的指导价格确定。在满足业主、物业使用人需要后，建设单位将车库出租给物业服务区域外的单位和个人的，其每次租赁合同期限最长不得超过六个月。
物业服务区域内规划用于停放汽车的车库应当优先投入使用；车库尚未充分利用的，不得在物业服务区域内占用业主共有的道路或者其他场地设置规划以外的车位。
数量上限 · 「最长不得超过六个月」
-/
def check_4a45af942e52_42 := ceilingMet 6
theorem rule_4a45af942e52_42 (actual : Nat) : check_4a45af942e52_42 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_4a45af942e52_42 5, check_4a45af942e52_42 6, check_4a45af942e52_42 7) = (true, true, false) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第十九条　禁止非法出售、收购废旧电力设施器材设备。
单位出售废旧电力设施器材设备的，经办人应当出具单位证明和本人身份证件；个人出售废旧电力设施器材设备的，应当出示本人身份证件。
再生资源回收经营者应当查验废旧电力设施器材设备出售人出具的相关证明材料，建立收购台账，如实登记经办人或者出售人身份证号码以及所售物品的名称、数量、规格和来源，收购台账的保存期不得少于两年；发现有赃物嫌疑的，应当立即报告当地公安机关。
数量下限 · 「不得少于两年」
-/
def check_eb386d22c9e8_19 := floorMet 2
theorem rule_eb386d22c9e8_19 (actual : Nat) : check_eb386d22c9e8_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_eb386d22c9e8_19 1, check_eb386d22c9e8_19 2, check_eb386d22c9e8_19 3) = (false, true, true) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第三十七条　供电企业因检修等原因需要中断供电或者限电的，应当按照下列规定事先通知用户或者进行公告：
（一）因供电设施计划检修的，应当提前七日通知用户或者公告；
（二）因供电设施临时检修的，应当提前二十四小时公告，并通知关系公共安全、公共利益的重要用户；
（三）因发电、供电系统发生故障的，应当按照有序用电方案确定的限电序位中断供电或者限电。
提前量 · 「提前七日」
-/
def check_eb386d22c9e8_37 := leadDifference 7
theorem rule_eb386d22c9e8_37 (actual : Nat) : check_eb386d22c9e8_37 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_eb386d22c9e8_37 6, check_eb386d22c9e8_37 7, check_eb386d22c9e8_37 8) = (-1, 0, 1) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第三十八条　信用主体失信信息披露期限最长不得超过五年，自失信行为终止之日起计算，法律、行政法规另有规定的除外。
失信信息披露期限届满，公共信用信息机构和公共信用信息提供单位应当将该信息从相关网站删除，不得继续提供查询，不再作为失信惩戒依据。
数量上限 · 「最长不得超过五年」
-/
def check_f9a29fdd18d4_38 := ceilingMet 5
theorem rule_f9a29fdd18d4_38 (actual : Nat) : check_f9a29fdd18d4_38 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f9a29fdd18d4_38 4, check_f9a29fdd18d4_38 5, check_f9a29fdd18d4_38 6) = (true, true, false) := by decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文
第十九条　社区矫正机构或者受委托的司法所应当依法为社区矫正对象制定有针对性的矫正方案，按照有利于社区矫正对象监督管理和教育帮扶的原则确定矫正小组，并与矫正小组签订矫正责任书，明确矫正小组成员的责任和义务。
矫正小组成员不得少于三人，组长由社区矫正机构、受委托的司法所工作人员担任，其他成员可以由居民委员会、村民委员会的人员，社区矫正对象的监护人、家庭成员，社区矫正执行地公安派出所、社区矫正对象所在单位或者就读学校的人员以及网格员、社会工作者、志愿者等组成。社区矫正对象为女性的，矫正小组中应当有女性成员；社区矫正对象为未成年人的，矫正小组中应当有熟悉未成年人身心特点、善于与未成年人沟通的社会工作者、教师等人员。
数量下限 · 「不得少于三人」
-/
def check_510e976a94a3_19 := floorMet 3
theorem rule_510e976a94a3_19 (actual : Nat) : check_510e976a94a3_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_510e976a94a3_19 2, check_510e976a94a3_19 3, check_510e976a94a3_19 4) = (false, true, true) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第六十一条　违反本条例，广播影视、文艺表演团体以及相关单位，邀请因吸毒行为被公安机关查处未满三年或者尚未戒除毒瘾的人员作为主创人员参与制作广播电视节目、参与文艺演出，或者播出其作为主创人员参与制作的电影、电视剧、广播电视节目的，由文化综合执法机构依法责令改正，并对邀请方、播出方处十万元以上二十万元以下的罚款。
播出上述人员代言的商业广告的，由工商行政管理部门责令停止发布广告；对知道或者应当知道代言人属于上述人员仍然播出商业广告的，由工商行政管理部门没收广告费用，并处广告费用一倍以上三倍以下的罚款，广告费用无法计算或者明显偏低的，处十万元以上二十万元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_6858842852fa_61 := scaledBand 1 3
theorem rule_6858842852fa_61 (base paid : Nat) :
    check_6858842852fa_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6858842852fa_61 101 100, check_6858842852fa_61 101 101, check_6858842852fa_61 101 303, check_6858842852fa_61 101 304, check_6858842852fa_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文
第二十四条　国有企业应当持续加大研究开发投入，研究开发投入增幅应当高于营业收入增幅。制造类省属国有企业研究开发经费支出占营业收入比重应当不低于百分之三，并逐步增长至百分之四以上，重点企业应当达到百分之五以上。
县级以上人民政府国有资产监督管理部门应当完善国有企业科技创新考核机制，对国有企业负责人的业绩考核，应当将企业创新投入、创新能力建设、创新成效等作为重要考核指标。
比例下限 · 「不低于百分之三」
-/
def check_4b91f803c4ce_24 := fractionMin 3 100
theorem rule_4b91f803c4ce_24 (total part : Nat) :
    check_4b91f803c4ce_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 100 * part = 0 :=
  fraction_min_gap 3 100 total part
example : (check_4b91f803c4ce_24 100 2, check_4b91f803c4ce_24 100 3, check_4b91f803c4ce_24 100 4, check_4b91f803c4ce_24 0 0, check_4b91f803c4ce_24 100 101) =
    (false, true, true, false, false) := by decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文
第三十四条　县级以上人民政府应当为青年科学技术人员成长创造环境和条件，在承担科学技术研究开发项目、专家遴选、表彰奖励等方面向青年科学技术人员倾斜，并合理提高对青年科学技术人员的支持比例，政府财政支持的本级科学技术人才工程中青年科学技术人才领衔的项目比例一般不低于百分之三十，省自然科学基金对青年科学技术人员的支持比例应当不低于百分之六十。
在省科学技术奖中设立科学技术青年奖，发现和激励优秀青年科学技术人才。
比例下限 · 「不低于百分之三十」
-/
def check_4b91f803c4ce_34 := fractionMin 30 100
theorem rule_4b91f803c4ce_34 (total part : Nat) :
    check_4b91f803c4ce_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_4b91f803c4ce_34 100 29, check_4b91f803c4ce_34 100 30, check_4b91f803c4ce_34 100 31, check_4b91f803c4ce_34 0 0, check_4b91f803c4ce_34 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
