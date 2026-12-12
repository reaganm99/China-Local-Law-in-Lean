import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第二十二条　法规草案修改稿经各代表团审议，由监察和法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5618bb46c001_22 := moreThanHalf
theorem rule_5618bb46c001_22 (total yes : Nat) :
    check_5618bb46c001_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5618bb46c001_22 6 3, check_5618bb46c001_22 6 4, check_5618bb46c001_22 5 3, check_5618bb46c001_22 5 6, check_5618bb46c001_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第三十二条　交付常务委员会会议表决的法规案，由常务委员会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5618bb46c001_32 := moreThanHalf
theorem rule_5618bb46c001_32 (total yes : Nat) :
    check_5618bb46c001_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5618bb46c001_32 6 3, check_5618bb46c001_32 6 4, check_5618bb46c001_32 5 3, check_5618bb46c001_32 5 6, check_5618bb46c001_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第八条　自治州人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_6c7a4130b23d_8 := fractionMin 2 3
theorem rule_6c7a4130b23d_8 (total part : Nat) :
    check_6c7a4130b23d_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_6c7a4130b23d_8 3 1, check_6c7a4130b23d_8 3 2, check_6c7a4130b23d_8 3 3, check_6c7a4130b23d_8 0 0, check_6c7a4130b23d_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第十五条　自治州人民代表大会会议举行前，召开预备会议，选举本次会议主席团和秘书长，通过会议议程和其他准备事项的决定。
根据各代表团提出的意见，自治州人民代表大会常务委员会主任会议可以对会议议程草案、主席团和秘书长名单草案以及其他事项提出调整意见，提请预备会议表决。
预备会议由自治州人民代表大会常务委员会主持。每届自治州人民代表大会第一次会议的预备会议，由上届自治州人民代表大会常务委员会主持。
预备会议选举和决定事项，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6c7a4130b23d_15 := moreThanHalf
theorem rule_6c7a4130b23d_15 (total yes : Nat) :
    check_6c7a4130b23d_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c7a4130b23d_15 6 3, check_6c7a4130b23d_15 6 4, check_6c7a4130b23d_15 5 3, check_6c7a4130b23d_15 5 6, check_6c7a4130b23d_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第十七条　主席团的主要职责：
（一）主持自治州人民代表大会会议；
（二）领导自治州人民代表大会秘书处和各专门委员会的工作；
（三）向会议提出议案和各项决议草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法提出自治州国家机关领导人员和出席自治区人民代表大会代表的人选；
（六）提出选举和通过表决的具体办法草案；
（七）决定会议日程；
（八）决定副秘书长的人选；
（九）决定会议期间代表提出议案的截止时间；
（十）决定议案、质询案、罢免案的审议程序和处理意见；
（十一）组织宪法宣誓；
（十二）发布公告；
（十三）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席，始得举行；主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_6c7a4130b23d_17 := moreThanHalf
theorem rule_6c7a4130b23d_17 (total yes : Nat) :
    check_6c7a4130b23d_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c7a4130b23d_17 6 3, check_6c7a4130b23d_17 6 4, check_6c7a4130b23d_17 5 3, check_6c7a4130b23d_17 5 6, check_6c7a4130b23d_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第十九条　主席团常务主席召集并主持主席团会议。主席团第一次会议第一阶段会议由自治州人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。
主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整。
主席团常务主席决定事项，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_6c7a4130b23d_19 := moreThanHalf
theorem rule_6c7a4130b23d_19 (total yes : Nat) :
    check_6c7a4130b23d_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c7a4130b23d_19 6 3, check_6c7a4130b23d_19 6 4, check_6c7a4130b23d_19 5 3, check_6c7a4130b23d_19 5 6, check_6c7a4130b23d_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第五十二条　自治州人民代表大会会议选举前，候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。主席团应当将候选人的基本情况印发代表。
自治州人民代表大会换届选举本级国家机关领导人员，选举自治州出席自治区人民代表大会代表时，提名、酝酿候选人时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_6c7a4130b23d_52 := floorMet 2
theorem rule_6c7a4130b23d_52 (actual : Nat) : check_6c7a4130b23d_52 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6c7a4130b23d_52 1, check_6c7a4130b23d_52 2, check_6c7a4130b23d_52 3) = (false, true, true) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第七十五条　代表在审议中对议案和决议、决定草案有重要不同意见的，经主席团提出，由出席会议的代表过半数同意，可以暂不交付表决。
较多的代表对提请表决的议案、决议、决定草案中的部分条款有不同意见的，经主席团决定，可以将部分条款分别交大会全体会议表决。
过半数 · 「过半数」
-/
def check_6c7a4130b23d_75 := moreThanHalf
theorem rule_6c7a4130b23d_75 (total yes : Nat) :
    check_6c7a4130b23d_75 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c7a4130b23d_75 6 3, check_6c7a4130b23d_75 6 4, check_6c7a4130b23d_75 5 3, check_6c7a4130b23d_75 5 6, check_6c7a4130b23d_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第七十八条　大会全体会议表决议案，采用无记名按表决器或举手方式，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_6c7a4130b23d_78 := moreThanHalf
theorem rule_6c7a4130b23d_78 (total yes : Nat) :
    check_6c7a4130b23d_78 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6c7a4130b23d_78 6 3, check_6c7a4130b23d_78 6 4, check_6c7a4130b23d_78 5 3, check_6c7a4130b23d_78 5 6, check_6c7a4130b23d_78 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第四十八条　对无法确定当事人的违法建（构）筑物，县（市）人民政府城乡规划主管部门可以通过公共媒体和在违法建设所在地公告违法事实及处理意见，督促违法建设当事人依法接受处理。公告期限不得少于60日。期限届满仍然无法确定当事人的，违法建设所在地的县（市）人民政府可以责成有关部门拆除或者没收。
数量下限 · 「不得少于60日」
-/
def check_da8b8b846083_48 := floorMet 60
theorem rule_da8b8b846083_48 (actual : Nat) : check_da8b8b846083_48 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_da8b8b846083_48 59, check_da8b8b846083_48 60, check_da8b8b846083_48 61) = (false, true, true) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第四十九条　建设单位不按照规划要求进行配套设施建设的，由县（市）人民政府城乡规划主管部门责令限期建设；逾期未建设的，处应建配套工程总造价2倍以上3倍以下的罚款，由项目所在地县（市）人民政府组织相关配套设施建设。
倍数罚款 · 「2倍以上3倍以下的罚款」
-/
def check_da8b8b846083_49 := scaledBand 2 3
theorem rule_da8b8b846083_49 (base paid : Nat) :
    check_da8b8b846083_49 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 1 * base :=
  scaled_offset 2 3 base paid (by decide)
example : (check_da8b8b846083_49 101 201, check_da8b8b846083_49 101 202, check_da8b8b846083_49 101 303, check_da8b8b846083_49 101 304, check_da8b8b846083_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第五十三条　规划编制、建筑设计、勘测单位有下列行为之一的，由项目所在地的县（市）人民政府城乡规划主管部门责令限期改正，分别处以合同约定的城乡规划编制费、建设工程设计和测量费1倍以上2倍以下的罚款：
（一）未依法取得资质证书或者超越资质等级许可的范围，承揽城乡规划编制工作、建设工程设计方案编制工作或者建设工程测量工作的；
（二）违反国家和自治区有关标准、规范、规定，编制城乡规划、建设工程设计方案或者进行建设工程测量的；
（三）采取修改地形图和标注虚假尺寸及其它隐瞒真实情况，编制城乡规划、建设工程设计方案和进行建设工程测量的；
（四）对未取得规划条件或者违反规划条件内容编制规划方案、建设工程设计方案和进行规划放线的；
（五）设计图纸内容与标明的技术经济指标不符的。
前款所列行为情节严重的，已依法取得资质证书的，由城乡规划主管部门建议原发证机关降低资质等级或者吊销其资质证书；造成损失的，依法承担相应赔偿责任。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_da8b8b846083_53 := scaledBand 1 2
theorem rule_da8b8b846083_53 (base paid : Nat) :
    check_da8b8b846083_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_da8b8b846083_53 101 100, check_da8b8b846083_53 101 101, check_da8b8b846083_53 101 202, check_da8b8b846083_53 101 203, check_da8b8b846083_53 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
