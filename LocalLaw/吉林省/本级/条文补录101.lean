import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第六条　乡镇人民代表大会会议一般每年举行两次，每次会议会期应当根据会议内容适当安排。
乡镇人民代表大会主席团认为必要，或者经五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议有三分之二以上代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_337714c0de42_6 := fractionMin 1 5
theorem rule_337714c0de42_6 (total part : Nat) :
    check_337714c0de42_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_337714c0de42_6 5 0, check_337714c0de42_6 5 1, check_337714c0de42_6 5 2, check_337714c0de42_6 0 0, check_337714c0de42_6 5 6) =
    (false, true, true, false, false) := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第十一条　乡镇人民代表大会进行选举和通过决议、决定，须经全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_337714c0de42_11 := moreThanHalf
theorem rule_337714c0de42_11 (total yes : Nat) :
    check_337714c0de42_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_337714c0de42_11 6 3, check_337714c0de42_11 6 4, check_337714c0de42_11 5 3, check_337714c0de42_11 5 6, check_337714c0de42_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第二十四条　乡镇人民代表大会闭会期间，主席团会议每季度至少召开一次。
主席团举行会议须有三分之二以上的主席团成员出席。主席团会议作出的决定，须由全体组成人员的过半数通过。
主席团举行会议时，可根据会议内容，通知乡镇人民政府和有关单位负责人列席会议，可以邀请本级人民代表大会代表列席会议。
过半数 · 「过半数」
-/
def check_337714c0de42_24 := moreThanHalf
theorem rule_337714c0de42_24 (total yes : Nat) :
    check_337714c0de42_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_337714c0de42_24 6 3, check_337714c0de42_24 6 4, check_337714c0de42_24 5 3, check_337714c0de42_24 5 6, check_337714c0de42_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第十九条　乡镇人民政府和街道办事处应当严格规范公正文明执法。
行政执法人员开展行政执法活动时，应当主动出示行政执法证件，执法人员不得少于两人，做到仪容严整、举止文明、行为规范。已统一执法服装、执法标识的，应当按照规定着装、佩戴标识。
数量下限 · 「不得少于两人」
-/
def check_d04c90d55be5_19 := floorMet 2
theorem rule_d04c90d55be5_19 (actual : Nat) : check_d04c90d55be5_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d04c90d55be5_19 1, check_d04c90d55be5_19 2, check_d04c90d55be5_19 3) = (false, true, true) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第十五条　人参种植者应当建立人参生产记录。人参生产记录自人参收获后保留期限不少于二年。
人参生产记录应当包括下列内容：
（一）种植者姓名或者企业名称以及住址等基本信息；
（二）种植地块位置和土壤检测报告；
（三）使用的种子、种苗、肥料、农药等农业投入品的名称、来源、用法、用量和使用日期；
（四）病、虫、鼠、草害和其他灾害发生和防治情况；
（五）种植日期和收获日期；
（六）质量安全检验情况；
（七）销售数量及销售去向。
数量下限 · 「不少于二年」
-/
def check_2e4d9cf7473b_15 := floorMet 2
theorem rule_2e4d9cf7473b_15 (actual : Nat) : check_2e4d9cf7473b_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2e4d9cf7473b_15 1, check_2e4d9cf7473b_15 2, check_2e4d9cf7473b_15 3) = (false, true, true) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第二十三条　人参加工者应当建立人参产品质量档案。人参产品质量档案的保留期限应当自产品售出后不少于三年。
人参产品质量档案应当包括下列内容：
（一）原料人参的来源、生长年限、数量和检验报告；
（二）产品名称、工艺流程和生产数量；
（三）使用的辅料、添加剂以及其他生物或者化学材料的名称、来源、数量、日期和使用方法等；
（四）产品标准；
（五）产品加工和售出日期、批次、检验报告，销售去向和数量。
数量下限 · 「不少于三年」
-/
def check_2e4d9cf7473b_23 := floorMet 3
theorem rule_2e4d9cf7473b_23 (actual : Nat) : check_2e4d9cf7473b_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_2e4d9cf7473b_23 2, check_2e4d9cf7473b_23 3, check_2e4d9cf7473b_23 4) = (false, true, true) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十一条　违反本条例第二十七条规定，加工和经营散装人参及其产品未按照规定标识的，由县级以上人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
加工和经营预包装人参及其产品无标签或者标签不符合规定的，由县级以上人民政府市场监督管理部门没收违法所得和违法加工经营的人参及其产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法加工经营的人参及其产品货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
加工和经营的人参及其产品的标识或者标签存在瑕疵但不影响质量安全且不会对消费者造成误导的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处二千元以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_2e4d9cf7473b_51 := scaledBand 5 10
theorem rule_2e4d9cf7473b_51 (base paid : Nat) :
    check_2e4d9cf7473b_51 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_2e4d9cf7473b_51 101 504, check_2e4d9cf7473b_51 101 505, check_2e4d9cf7473b_51 101 1010, check_2e4d9cf7473b_51 101 1011, check_2e4d9cf7473b_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文
第三十条　专门委员会会议必须有全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任委员或者副主任委员同意，专门委员会组成人员可以通过网络视频方式出席委员会会议。
专门委员会组成人员因故不能出席委员会会议时，必须请假。
过半数 · 「过半数」
-/
def check_3f7a809d3a08_30 := moreThanHalf
theorem rule_3f7a809d3a08_30 (total yes : Nat) :
    check_3f7a809d3a08_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f7a809d3a08_30 6 3, check_3f7a809d3a08_30 6 4, check_3f7a809d3a08_30 5 3, check_3f7a809d3a08_30 5 6, check_3f7a809d3a08_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文
第三十一条　专门委员会会议的日期、议题应当提前五天通知委员会的组成人员，同时送达有关材料。
提前量 · 「提前五天」
-/
def check_3f7a809d3a08_31 := leadDifference 5
theorem rule_3f7a809d3a08_31 (actual : Nat) : check_3f7a809d3a08_31 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_3f7a809d3a08_31 4, check_3f7a809d3a08_31 5, check_3f7a809d3a08_31 6) = (-1, 0, 1) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文
第三十三条　专门委员会作出决定和表决事项，由专门委员会组成人员的过半数通过。
表决采用举手方式。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_3f7a809d3a08_33 := moreThanHalf
theorem rule_3f7a809d3a08_33 (total yes : Nat) :
    check_3f7a809d3a08_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f7a809d3a08_33 6 3, check_3f7a809d3a08_33 6 4, check_3f7a809d3a08_33 5 3, check_3f7a809d3a08_33 5 6, check_3f7a809d3a08_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文
第十一条　代表建议、批评和意见可以由代表一人提出，可以由代表联名提出，也可以以代表团名义提出。由代表联名提出的，应当主要基于代表共同研究，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使参加联名的代表了解建议、批评和意见的内容；参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。以代表团名义提出的，应当经代表团全体代表的过半数同意通过。
过半数 · 「过半数」
-/
def check_94d34cf9a1e6_11 := moreThanHalf
theorem rule_94d34cf9a1e6_11 (total yes : Nat) :
    check_94d34cf9a1e6_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_94d34cf9a1e6_11 6 3, check_94d34cf9a1e6_11 6 4, check_94d34cf9a1e6_11 5 3, check_94d34cf9a1e6_11 5 6, check_94d34cf9a1e6_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文
第八条　主任会议有主任会议全体组成人员的过半数出席，始得召开。
主任会议组成人员除因病或者其他特殊原因请假的以外，应当按时出席会议。
过半数 · 「过半数」
-/
def check_896b435b3e96_8 := moreThanHalf
theorem rule_896b435b3e96_8 (total yes : Nat) :
    check_896b435b3e96_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_896b435b3e96_8 6 3, check_896b435b3e96_8 6 4, check_896b435b3e96_8 5 3, check_896b435b3e96_8 5 6, check_896b435b3e96_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文
第十二条　主任会议决定事项，以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_896b435b3e96_12 := moreThanHalf
theorem rule_896b435b3e96_12 (total yes : Nat) :
    check_896b435b3e96_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_896b435b3e96_12 6 3, check_896b435b3e96_12 6 4, check_896b435b3e96_12 5 3, check_896b435b3e96_12 5 6, check_896b435b3e96_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文
第四十二条　省人大常委会会议对人事任免案的表决，以省人大常委会全体组成人员的过半数赞成的通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_9dd387639822_42 := moreThanHalf
theorem rule_9dd387639822_42 (total yes : Nat) :
    check_9dd387639822_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9dd387639822_42 6 3, check_9dd387639822_42 6 4, check_9dd387639822_42 5 3, check_9dd387639822_42 5 6, check_9dd387639822_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文
第六条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_f38deb8c9401_6 := moreThanHalf
theorem rule_f38deb8c9401_6 (total yes : Nat) :
    check_f38deb8c9401_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f38deb8c9401_6 6 3, check_f38deb8c9401_6 6 4, check_f38deb8c9401_6 5 3, check_f38deb8c9401_6 5 6, check_f38deb8c9401_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文
第三十九条　表决议案以常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_f38deb8c9401_39 := moreThanHalf
theorem rule_f38deb8c9401_39 (total yes : Nat) :
    check_f38deb8c9401_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f38deb8c9401_39 6 3, check_f38deb8c9401_39 6 4, check_f38deb8c9401_39 5 3, check_f38deb8c9401_39 5 6, check_f38deb8c9401_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文
第七条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
省人民代表大会代表应当按时出席会议；因病或者其他特殊原因不能出席会议的，应当向会议秘书处书面请假。秘书处应当向主席团报告代表出席会议的情况和缺席原因。
代表应当勤勉尽责，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作。
比例下限 · 「三分之二以上」
-/
def check_d63fdf5fb53d_7 := fractionMin 2 3
theorem rule_d63fdf5fb53d_7 (total part : Nat) :
    check_d63fdf5fb53d_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_d63fdf5fb53d_7 3 1, check_d63fdf5fb53d_7 3 2, check_d63fdf5fb53d_7 3 3, check_d63fdf5fb53d_7 0 0, check_d63fdf5fb53d_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文
第十二条　省人民代表大会会议由主席团主持。
主席团的决定，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_d63fdf5fb53d_12 := moreThanHalf
theorem rule_d63fdf5fb53d_12 (total yes : Nat) :
    check_d63fdf5fb53d_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d63fdf5fb53d_12 6 3, check_d63fdf5fb53d_12 6 4, check_d63fdf5fb53d_12 5 3, check_d63fdf5fb53d_12 5 6, check_d63fdf5fb53d_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文
第三十五条　省人民代表大会代表向省人民代表大会提出的建议、批评和意见，由省人民代表大会常务委员会代表工作委员会交由有关机关、组织研究办理。各承办单位应当及时办理，并将办理情况自交办之日起三个月内，至迟不超过六个月予以答复代表。代表对答复不满意的，可以提出意见，由省人民代表大会常务委员会代表工作委员会交由有关承办单位再作研究办理，并负责答复。
数量上限 · 「不超过六个月」
-/
def check_d63fdf5fb53d_35 := ceilingMet 6
theorem rule_d63fdf5fb53d_35 (actual : Nat) : check_d63fdf5fb53d_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d63fdf5fb53d_35 5, check_d63fdf5fb53d_35 6, check_d63fdf5fb53d_35 7) = (true, true, false) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文
第四十四条　省人民代表大会常务委员会主任、秘书长，省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
省人民代表大会常务委员会副主任、省人民政府副省长的候选人数应比应选人数多一人至三人；省人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一；全国人民代表大会代表的候选人数应比应选人数多五分之一至二分之一，由省人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
如果提名的省人民代表大会常务委员会副主任、委员、省人民政府副省长的候选人数符合选举办法规定的差额数；提名的全国人民代表大会代表的候选人数符合选举法第三十一条规定的差额比例，由主席团提交代表酝酿、讨论后，进行选举。如果提名的省人民代表大会常务委员会副主任、委员、省人民政府副省长的候选人数超过选举办法规定的差额数；提名的全国人民代表大会代表的候选人数超过选举法第三十一条规定的最高差额比例，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
选举全国人民代表大会代表和换届选举省级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_d63fdf5fb53d_44 := floorMet 2
theorem rule_d63fdf5fb53d_44 (actual : Nat) : check_d63fdf5fb53d_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d63fdf5fb53d_44 1, check_d63fdf5fb53d_44 2, check_d63fdf5fb53d_44 3) = (false, true, true) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文
第六十八条　大会全体会议表决议案，以全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_d63fdf5fb53d_68 := moreThanHalf
theorem rule_d63fdf5fb53d_68 (total yes : Nat) :
    check_d63fdf5fb53d_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d63fdf5fb53d_68 6 3, check_d63fdf5fb53d_68 6 4, check_d63fdf5fb53d_68 5 3, check_d63fdf5fb53d_68 5 6, check_d63fdf5fb53d_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第十六条　职工方协商代表未依法履行职责或者因故不能履行职责的，职工代表大会或者职工大会有权进行更换，也可以由本企业工会组织职工民主推举更换。尚未建立职工代表大会或者职工大会的企业，经半数以上职工同意，可以更换职工方协商代表。
比例下限 · 「半数以上」
-/
def check_044effc70ce4_16 := fractionMin 1 2
theorem rule_044effc70ce4_16 (total part : Nat) :
    check_044effc70ce4_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_044effc70ce4_16 2 0, check_044effc70ce4_16 2 1, check_044effc70ce4_16 2 2, check_044effc70ce4_16 0 0, check_044effc70ce4_16 2 3) =
    (false, true, true, false, false) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第二十七条　协商代表就工资集体协商事项达成一致的，应当形成工资集体合同草案提交职工代表大会或者职工大会审议通过；尚未建立职工代表大会或者职工大会的，应当经企业半数以上职工同意。
工资集体合同草案通过的，由企业方制作工资集体合同文本，双方首席代表签字盖章。
工资集体合同草案未通过的，应当重新进行协商。
比例下限 · 「半数以上」
-/
def check_044effc70ce4_27 := fractionMin 1 2
theorem rule_044effc70ce4_27 (total part : Nat) :
    check_044effc70ce4_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_044effc70ce4_27 2 0, check_044effc70ce4_27 2 1, check_044effc70ce4_27 2 2, check_044effc70ce4_27 0 0, check_044effc70ce4_27 2 3) =
    (false, true, true, false, false) := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文
第四十三条　本省推行工程建设项目风险分级分类审批和监管制度。省住房和城乡建设等部门应当制定并公布各类工程建设项目的风险划分标准和风险等级，并会同省发展改革、自然资源等部门实行差异化审批、监督和管理。
在确保质量安全前提下，对社会投资的小型低风险工程建设项目，由有关部门发布统一的企业项目范围、开工条件。项目单位取得用地手续、规划许可，满足开工条件后作出相关承诺，有关部门直接发放相关证书，项目即可开工，从立项到不动产登记全流程审批时间累计不超过十五日；对其他社会投资工程建设项目，推行并联办理、限时办结。
数量上限 · 「不超过十五日」
-/
def check_f3f86511181f_43 := ceilingMet 15
theorem rule_f3f86511181f_43 (actual : Nat) : check_f3f86511181f_43 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_f3f86511181f_43 14, check_f3f86511181f_43 15, check_f3f86511181f_43 16) = (true, true, false) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第四十四条　科技成果完成单位实施科技成果转化时，应当保障科技成果完成人的知情权。
政府设立的研究开发机构、高等院校以及国有企业拟转让其持有的职务科技成果时，应当提前一个月书面通知科技成果完成人，完成人在同等条件下享有优先受让权。
提前量 · 「提前一个月」
-/
def check_4624ad00a18e_44 := leadDifference 1
theorem rule_4624ad00a18e_44 (actual : Nat) : check_4624ad00a18e_44 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_4624ad00a18e_44 0, check_4624ad00a18e_44 1, check_4624ad00a18e_44 2) = (-1, 0, 1) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第四十八条　政府设立的研究开发机构、高等院校未规定，也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对职务科技成果完成人以及对职务科技成果转化有重要贡献的人员或者团队给予奖励和报酬：
（一）以转让、许可等方式实施转化的，从转让或者许可净收入中提取不低于百分之七十的比例；
（二）以作价投资方式实施转化的，从该成果对应的股份或者出资比例中提取不低于百分之七十的比例；
（三）将该职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。期满后依据其他法律法规应当继续给予奖励和报酬的，从其规定；
（四）在研究开发和科技成果转化中作出主要贡献的人员，获得奖励的份额不低于奖励总额百分之六十的比例。
比例下限 · 「不低于百分之十」
-/
def check_4624ad00a18e_48 := fractionMin 10 100
theorem rule_4624ad00a18e_48 (total part : Nat) :
    check_4624ad00a18e_48 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_4624ad00a18e_48 100 9, check_4624ad00a18e_48 100 10, check_4624ad00a18e_48 100 11, check_4624ad00a18e_48 0 0, check_4624ad00a18e_48 100 101) =
    (false, true, true, false, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第二十六条　保健用品销售者应当建立真实完整的购销记录，保存期限不得少于二年。
购销记录应当注明保健用品的名称、规格、批号、有效期、生产企业、购销单位、购销数量、购销日期等内容。
数量下限 · 「不得少于二年」
-/
def check_ab354f853351_26 := floorMet 2
theorem rule_ab354f853351_26 (actual : Nat) : check_ab354f853351_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ab354f853351_26 1, check_ab354f853351_26 2, check_ab354f853351_26 3) = (false, true, true) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第三十九条　违反本条例规定，保健用品生产企业或者销售者应当召回而不召回产品或者继续销售的，由县级以上人民政府卫生主管部门责令停止生产销售，没收应当召回的产品和违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_ab354f853351_39 := scaledBand 1 3
theorem rule_ab354f853351_39 (base paid : Nat) :
    check_ab354f853351_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ab354f853351_39 101 100, check_ab354f853351_39 101 101, check_ab354f853351_39 101 303, check_ab354f853351_39 101 304, check_ab354f853351_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文
第二条　年满18周岁、具有完全行为能力、户籍在本省或者户籍不在本省但在本省居住满一年的公民，可以申请旁听省人大常委会会议。依法被限制人身自由或者被剥夺政治权利的人除外。
年满周岁 · 「年满18周岁」
-/
def check_e500dd9fbc16_2 := floorMet 18
theorem rule_e500dd9fbc16_2 (actual : Nat) : check_e500dd9fbc16_2 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_e500dd9fbc16_2 17, check_e500dd9fbc16_2 18, check_e500dd9fbc16_2 19) = (false, true, true) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文
第四十二条　公路建筑控制区的范围，从公路用地外缘起向外的距离标准为:
（一）国道不少于二十米；
（二）省道不少十五米；
（三）县道不少于十米；
（四）乡道不少于五米；
（五）村道不少于二米。
数量下限 · 「不少于二十米」
-/
def check_7a7bb120f123_42 := floorMet 20
theorem rule_7a7bb120f123_42 (actual : Nat) : check_7a7bb120f123_42 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_7a7bb120f123_42 19, check_7a7bb120f123_42 20, check_7a7bb120f123_42 21) = (false, true, true) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文
第四十七条　建设工程施工，确需占用、挖掘、跨越、穿越公路、公路用地及公路建筑控制区的，应当遵守下列规定:
（一）与公路管理机构协商一致，涉及交通安全的，还须征得公安机关交通管理部门同意；
（二）拟建设施与公路建设规划和计划相协调，符合公路工程技术标准和规范，不妨碍安全通行视距，不遮挡公路标志、信号灯；
（三）新建跨越公路电讯、广播、电力线路时，导线距离路面的垂直高度不低于七米；
（四）按照批准的施工方案施工，确保施工安全。
在公路、公路用地范围内设置非公路设施的，应当按省有关规定缴纳公路占用费。
数量下限 · 「不低于七米」
-/
def check_7a7bb120f123_47 := floorMet 7
theorem rule_7a7bb120f123_47 (actual : Nat) : check_7a7bb120f123_47 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7a7bb120f123_47 6, check_7a7bb120f123_47 7, check_7a7bb120f123_47 8) = (false, true, true) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文
第六十六条　违反本条例第四十三条规定，在公路建筑控制区内修建建筑物、地面构筑物的，由交通运输主管部门责令限期拆除，可以处以五万元以下罚款;逾期不拆除的，由交通运输主管部门拆除，拆除费用由建筑者、构筑者承担。
罚款上限 · 「五万元以下罚款」
-/
def check_7a7bb120f123_66 := ceilingMet 5000000
theorem rule_7a7bb120f123_66 (actual : Nat) : check_7a7bb120f123_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_7a7bb120f123_66 4999999, check_7a7bb120f123_66 5000000, check_7a7bb120f123_66 5000001) = (true, true, false) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第三十七条　养老机构暂停、终止养老服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知入住的老年人或者其代理人，老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜，并向备案的民政部门提交老年人安置计划。
安置计划应当明确需要安置的老年人数量、安置方式以及实施日期等内容。民政部门应当及时督促养老机构实施安置计划，并为其妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_7b8e5a0b6768_37 := leadDifference 60
theorem rule_7b8e5a0b6768_37 (actual : Nat) : check_7b8e5a0b6768_37 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_7b8e5a0b6768_37 59, check_7b8e5a0b6768_37 60, check_7b8e5a0b6768_37 61) = (-1, 0, 1) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第六十一条　机关、企业事业单位和社会组织职工年满六十周岁的父母或者赡养的老年人患病住院的，所在单位可以结合本单位的实际情况，依据医院开具的疾病证明，给予职工护理假。职工是独生子女的，每年护理假累计十五天；职工是非独生子女的，每年护理假累计七天。职工在护理假期间的工资、福利等待遇不变，不影响考勤、考核和晋级、晋职、提薪。
年满周岁 · 「年满六十周岁」
-/
def check_7b8e5a0b6768_61 := floorMet 60
theorem rule_7b8e5a0b6768_61 (actual : Nat) : check_7b8e5a0b6768_61 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_7b8e5a0b6768_61 59, check_7b8e5a0b6768_61 60, check_7b8e5a0b6768_61 61) = (false, true, true) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第七十条　违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴、奖励的，由县级以上人民政府有关部门责令退回，给予警告，并处骗取资金数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7b8e5a0b6768_70 := scaledBand 1 3
theorem rule_7b8e5a0b6768_70 (base paid : Nat) :
    check_7b8e5a0b6768_70 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7b8e5a0b6768_70 101 100, check_7b8e5a0b6768_70 101 101, check_7b8e5a0b6768_70 101 303, check_7b8e5a0b6768_70 101 304, check_7b8e5a0b6768_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第七十一条　违反本条例规定，建设单位未按照核准的规划要求配套建设社区养老服务设施，或者未经法定程序擅自改变养老服务设施建设用地用途的，由负有相关职责的部门依法查处。
建设单位未按照规定将配套社区养老服务设施移交所在地民政部门或者乡（镇）人民政府、街道办事处的，由县级以上人民政府住房城乡建设部门责令限期改正；逾期不改正的，处配套社区养老服务设施建设工程造价二倍以上五倍以下罚款。
侵占、损害、擅自拆除养老服务设施或者擅自改变养老服务设施使用性质的，依法予以处罚。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_7b8e5a0b6768_71 := scaledBand 2 5
theorem rule_7b8e5a0b6768_71 (base paid : Nat) :
    check_7b8e5a0b6768_71 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_7b8e5a0b6768_71 101 201, check_7b8e5a0b6768_71 101 202, check_7b8e5a0b6768_71 101 505, check_7b8e5a0b6768_71 101 506, check_7b8e5a0b6768_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第七十二条　违反本条例规定，养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正，给予警告；情节严重的，处三万元以下罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动的；
（二）未与老年人或者其代理人签订服务协议，或者未按照协议约定提供服务的；
（三）未按照规定的标准提供服务的；
（四）工作人员的资格不符合规定的；
（五）利用养老服务设施开展与养老服务宗旨无关的活动的；
（六）未按照规定预防和处置突发事件的；
（七）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（八）向负责监督检查的部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（九）暂停、终止养老服务时未按照规定安置入住老年人的；
（十）法律、法规、规章规定的其他违法行为。
养老机构从业人员违反本条例规定，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_7b8e5a0b6768_72 := ceilingMet 3000000
theorem rule_7b8e5a0b6768_72 (actual : Nat) : check_7b8e5a0b6768_72 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_7b8e5a0b6768_72 2999999, check_7b8e5a0b6768_72 3000000, check_7b8e5a0b6768_72 3000001) = (true, true, false) := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文
第二十五条　因工程施工、设备维修等确需停止供水或者降压供水的，供水单位应当提前二十四小时通知用户。
因紧急情况和突发事件不能正常供水的，供水单位应当在抢修的同时通知用户，尽快恢复正常供水。
预计连续四十八小时以上不能正常供水的，供水单位应当向县级人民政府水行政主管部门和所在地乡镇人民政府报告，并采取应急供水措施。
提前量 · 「提前二十四小时」
-/
def check_14a4fb4679e8_25 := leadDifference 24
theorem rule_14a4fb4679e8_25 (actual : Nat) : check_14a4fb4679e8_25 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_14a4fb4679e8_25 23, check_14a4fb4679e8_25 24, check_14a4fb4679e8_25 25) = (-1, 0, 1) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第三十二条　违反本条例第十条规定，未经批准擅自施工的，由县级以上人民政府交通运输主管部门责令停止施工，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_2bc483dbde76_32 := ceilingMet 5000000
theorem rule_2bc483dbde76_32 (actual : Nat) : check_2bc483dbde76_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_2bc483dbde76_32 4999999, check_2bc483dbde76_32 5000000, check_2bc483dbde76_32 5000001) = (true, true, false) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第三十三条　违反本条例第二十一条规定，擅自采伐农村公路护路林的，由县级人民政府交通运输主管部门责令补种，没收违法所得，并处采伐树木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_2bc483dbde76_33 := scaledBand 3 5
theorem rule_2bc483dbde76_33 (base paid : Nat) :
    check_2bc483dbde76_33 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_2bc483dbde76_33 101 302, check_2bc483dbde76_33 101 303, check_2bc483dbde76_33 101 505, check_2bc483dbde76_33 101 506, check_2bc483dbde76_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第三十四条　违反本条例第二十二条规定，造成农村公路路面损坏、污染或者影响农村公路安全畅通的，由县级人民政府交通运输主管部门责令停止违法行为，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_2bc483dbde76_34 := ceilingMet 500000
theorem rule_2bc483dbde76_34 (actual : Nat) : check_2bc483dbde76_34 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_2bc483dbde76_34 499999, check_2bc483dbde76_34 500000, check_2bc483dbde76_34 500001) = (true, true, false) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第三十六条　违反本条例第二十三条规定，超限车辆擅自在农村公路上行驶的，由县级人民政府交通运输主管部门责令停止违法行为，并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_2bc483dbde76_36 := ceilingMet 3000000
theorem rule_2bc483dbde76_36 (actual : Nat) : check_2bc483dbde76_36 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2bc483dbde76_36 2999999, check_2bc483dbde76_36 3000000, check_2bc483dbde76_36 3000001) = (true, true, false) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文
第十九条　通过招标、拍卖、公开协商等方式承包，其承包方案应当公示，公示时间不得少于15日。
承包方案应当包括下列内容：承包土地的名称、座落、面积、用途、承包方式、承包主体的范围、承包期限、起止时间以及其他应当注明的事项。
数量下限 · 「不得少于15日」
-/
def check_a225ee1f527c_19 := floorMet 15
theorem rule_a225ee1f527c_19 (actual : Nat) : check_a225ee1f527c_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a225ee1f527c_19 14, check_a225ee1f527c_19 15, check_a225ee1f527c_19 16) = (false, true, true) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文
第二十三条　机动地的发包期限一般为1年，最长不得超过3年。
本条例实施前依法发包的机动地，承包期限超过本条例限定最高年限的有效承包合同，不得强行调整。
数量上限 · 「最长不得超过3年」
-/
def check_a225ee1f527c_23 := ceilingMet 3
theorem rule_a225ee1f527c_23 (actual : Nat) : check_a225ee1f527c_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a225ee1f527c_23 2, check_a225ee1f527c_23 3, check_a225ee1f527c_23 4) = (true, true, false) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文
第三十条　"四荒"开发经营方式、收费标准等重大事项，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后确定。
\"四荒\"经营期限一般不超过50年。
数量上限 · 「不超过50年」
-/
def check_a225ee1f527c_30 := ceilingMet 50
theorem rule_a225ee1f527c_30 (actual : Nat) : check_a225ee1f527c_30 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_a225ee1f527c_30 49, check_a225ee1f527c_30 50, check_a225ee1f527c_30 51) = (true, true, false) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第三十六条　对被审计单位和个人违反国家和省有关规定的财务收支行为，农村审计机构对直接负责的主管人员和其他直接责任人员，可以处两万元以下罚款；构成犯罪的，依法追究刑事责任。
法律、行政法规对被审计的单位和个人违反国家规定的财务收支行为处理、处罚另有规定的，从其规定。
罚款上限 · 「两万元以下罚款」
-/
def check_533c0384460f_36 := ceilingMet 2000000
theorem rule_533c0384460f_36 (actual : Nat) : check_533c0384460f_36 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_533c0384460f_36 1999999, check_533c0384460f_36 2000000, check_533c0384460f_36 2000001) = (true, true, false) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第三十七条　被审计单位和个人违反本条例规定，拒绝、拖延报送或者提供与审计事项有关的资料，或者提供的资料不真实、不完整，或者拒绝、阻碍审计人员依法审计的，由农村审计机构责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员，可以处两万元以下罚款。
罚款上限 · 「两万元以下罚款」
-/
def check_533c0384460f_37 := ceilingMet 2000000
theorem rule_533c0384460f_37 (actual : Nat) : check_533c0384460f_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_533c0384460f_37 1999999, check_533c0384460f_37 2000000, check_533c0384460f_37 2000001) = (true, true, false) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第二十七条　有下列情况之一的，允许变更或者解除承包合同：
（一）承包方与发包的集体经济组织三分之二以上成员协商同意，并且不损害国家、集体和第三人利益的；
（二）订立承包合同所依据的国家计划或者价格发生重大变化，继续履行承包合同将严重影响一方利益的；
（三）由于自然灾害等不可抗力，使承包合同无法完全履行的；
（四）一方当事人不履行承包合同规定的义务，使承包合同不能完全履行的；
（五）承包方丧失承包能力的；
（六）承包人死亡无继承人继续承包的；
（七）承包的土地等生产资料被国家征用或者调整的。
比例下限 · 「三分之二以上」
-/
def check_4d9ebb1a4ac5_27 := fractionMin 2 3
theorem rule_4d9ebb1a4ac5_27 (total part : Nat) :
    check_4d9ebb1a4ac5_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_4d9ebb1a4ac5_27 3 1, check_4d9ebb1a4ac5_27 3 2, check_4d9ebb1a4ac5_27 3 3, check_4d9ebb1a4ac5_27 0 0, check_4d9ebb1a4ac5_27 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第四十三条　当事人双方发生承包合同纠纷，应当及时协商解决。协商不成的，可以向承包合同管理机关申请调解或者仲裁，也可以直接向人民法院提起诉讼。
仲裁实行二级仲裁制度，每次仲裁的时间不得超过三十日。逾期未作出仲裁的，当事人可以向人民法院提起诉讼。
数量上限 · 「不得超过三十日」
-/
def check_4d9ebb1a4ac5_43 := ceilingMet 30
theorem rule_4d9ebb1a4ac5_43 (actual : Nat) : check_4d9ebb1a4ac5_43 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_4d9ebb1a4ac5_43 29, check_4d9ebb1a4ac5_43 30, check_4d9ebb1a4ac5_43 31) = (true, true, false) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第十六条　劳动保障主管部门在监督检查时，监察人员不得少于二人，并应当向当事人出示监察证件，说明监督检查的目的、内容、要求和方法。
数量下限 · 「不得少于二人」
-/
def check_83574a9fca6b_16 := floorMet 2
theorem rule_83574a9fca6b_16 (actual : Nat) : check_83574a9fca6b_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_83574a9fca6b_16 1, check_83574a9fca6b_16 2, check_83574a9fca6b_16 3) = (false, true, true) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第十八条　劳动合同可以约定试用期，试用期按下列规定执行：
（一）劳动合同期限在三个月以上不满一年的，试用期不得超过一个月；
（二）劳动合同期限在一年以上不满三年的，试用期不得超过二个月；
（三）三年以上固定期限和无固定期限的劳动合同，试用期不得超过六个月；
（四）同一用人单位与同一劳动者只能约定一次试用期；
（五）以完成一定工作任务为期限的劳动合同或者劳动合同期限不满三个月的，不得约定试用期；
（六）试用期包含在劳动合同期限内。劳动合同仅约定试用期的，试用期不成立，该期限为劳动合同期限。
数量上限 · 「不得超过一个月」
-/
def check_3d8c3a79e706_18 := ceilingMet 1
theorem rule_3d8c3a79e706_18 (actual : Nat) : check_3d8c3a79e706_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3d8c3a79e706_18 0, check_3d8c3a79e706_18 1, check_3d8c3a79e706_18 2) = (true, true, false) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第二十八条　劳动合同期限届满前，用人单位应当提前三十日将终止或者续订劳动合同的意向以书面形式通知劳动者。
提前量 · 「提前三十日」
-/
def check_3d8c3a79e706_28 := leadDifference 30
theorem rule_3d8c3a79e706_28 (actual : Nat) : check_3d8c3a79e706_28 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_3d8c3a79e706_28 29, check_3d8c3a79e706_28 30, check_3d8c3a79e706_28 31) = (-1, 0, 1) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第三十七条　非全日制用工，是指以小时计酬为主，劳动者在同一用人单位一般平均每日工作时间不超过四小时，每周工作时间累计不超过二十四小时的用工形式。
数量上限 · 「不超过四小时」
-/
def check_3d8c3a79e706_37 := ceilingMet 4
theorem rule_3d8c3a79e706_37 (actual : Nat) : check_3d8c3a79e706_37 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_3d8c3a79e706_37 3, check_3d8c3a79e706_37 4, check_3d8c3a79e706_37 5) = (true, true, false) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第四十二条　非全日制用工的小时计酬标准由用人单位和劳动者协商确定，但不得低于省政府规定的当地最低小时工资标准。
非全日制用工工资具体结算方式由用人单位和劳动者协商确定，但结算支付周期最长不得超过十五日。
用人单位应当按时足额支付非全日制劳动者的劳动报酬。
数量上限 · 「最长不得超过十五日」
-/
def check_3d8c3a79e706_42 := ceilingMet 15
theorem rule_3d8c3a79e706_42 (actual : Nat) : check_3d8c3a79e706_42 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_3d8c3a79e706_42 14, check_3d8c3a79e706_42 15, check_3d8c3a79e706_42 16) = (true, true, false) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文
第十八条　产生、收集、贮存、利用、处置危险废物的单位应当按照国家有关规定建设符合国家标准的贮存场所，并按照国家环境保护标准贮存、利用、处置危险废物。
贮存危险废物应当采取符合国家环境保护标准的防护措施。
从事收集、贮存、利用、处置危险废物的单位，贮存危险废物不得超过一年；确需延长期限的，应当报经颁发许可证的生态环境主管部门批准。法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_d09ea93f6dae_18 := ceilingMet 1
theorem rule_d09ea93f6dae_18 (actual : Nat) : check_d09ea93f6dae_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d09ea93f6dae_18 0, check_d09ea93f6dae_18 1, check_d09ea93f6dae_18 2) = (true, true, false) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第二十一条　保护规划报送审批前，组织编制机关应当广泛征求有关部门、专家和公众的意见；必要时可以举行听证。报送保护规划审批文件时应当附具意见采纳情况和理由；经听证的，还应当附具听证笔录。
保护规划报送审批前，组织编制机关应当予以公示，公示时间不少于三十日。
保护规划报送审批前，组织编制机关应当按照国家和省有关规定报送保护主管部门审查。
数量下限 · 「不少于三十日」
-/
def check_cb72b751a051_21 := floorMet 30
theorem rule_cb72b751a051_21 (actual : Nat) : check_cb72b751a051_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_cb72b751a051_21 29, check_cb72b751a051_21 30, check_cb72b751a051_21 31) = (false, true, true) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文
第二条　中华人民共和国年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_b609e7393bec_2 := floorMet 18
theorem rule_b609e7393bec_2 (actual : Nat) : check_b609e7393bec_2 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b609e7393bec_2 17, check_b609e7393bec_2 18, check_b609e7393bec_2 19) = (false, true, true) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文
第十三条　不设区的市、市辖区、县、自治县人民代表大会代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名。
乡、民族乡、镇人民代表大会代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
数量上限 · 「不得超过四百五十名」
-/
def check_b609e7393bec_13 := ceilingMet 450
theorem rule_b609e7393bec_13 (actual : Nat) : check_b609e7393bec_13 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_b609e7393bec_13 449, check_b609e7393bec_13 450, check_b609e7393bec_13 451) = (true, true, false) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文
第三十八条　选举县乡两级人民代表大会代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。其投票形式要从实际出发，以方便选民参加选举为原则。选民工作、居住比较集中的，可以召开选举大会，进行选举。可以设立投票站，分别投票：农村以村或者村民小组设立中心投票站；城镇可以按照居民委员会或者社区设立投票站；县直各系统几个单位联合划分一个选区的，应当在各单位分别设立投票站。可以设立流动投票箱，分别到年老体弱、行动困难和不能离开生产、工作岗位的选民中组织投票。
选民在选举期间外出，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人。
数量上限 · 「不得超过三人」
-/
def check_b609e7393bec_38 := ceilingMet 3
theorem rule_b609e7393bec_38 (actual : Nat) : check_b609e7393bec_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b609e7393bec_38 2, check_b609e7393bec_38 3, check_b609e7393bec_38 4) = (true, true, false) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文
第四十九条　选民有权罢免自己选出的代表。
对于县级的人民代表大会代表，原选区选民五十人以上联名，对于乡级的人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出罢免要求，罢免要求应当写明罢免理由。受理机关应当及时调查并听取被提出罢免的代表的申辩意见。受理机关将选民的罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民，并派有关负责人员到原选区主持选民罢免表决会议。被提出罢免的代表有权在会议上提出申辩意见。罢免代表，以选区过半数选民通过。
罢免代表采用无记名的表决方式。
罢免代表的决议，须报上一级人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_b609e7393bec_49 := moreThanHalf
theorem rule_b609e7393bec_49 (total yes : Nat) :
    check_b609e7393bec_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b609e7393bec_49 6 3, check_b609e7393bec_49 6 4, check_b609e7393bec_49 5 3, check_b609e7393bec_49 5 6, check_b609e7393bec_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文
第十六条　对违反本条例的窃电行为，由电力行政管理部门处以应补交电费三倍以上五倍以下罚款；对未补交电费的，责令其向供电企业补交电费。构成犯罪的，依法追究刑事责任。
计算罚款时，应当扣除电费以外规定的应收费用。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_43d2f3050348_16 := scaledBand 3 5
theorem rule_43d2f3050348_16 (base paid : Nat) :
    check_43d2f3050348_16 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_43d2f3050348_16 101 302, check_43d2f3050348_16 101 303, check_43d2f3050348_16 101 505, check_43d2f3050348_16 101 506, check_43d2f3050348_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文
第二十九条　窃电日数和日窃电时间按实际查明的日数和时间计算。
实际窃电日数无法查明的，按照下列规定确定窃电日数：
（一）采用本条例第二条第三项、第四项、第五项所列方式窃电的，从上一次检定用电计量装置的日期开始计算窃电日数，最长不超过180日；
（二）采用本条例第二条第一项、第二项、第六项、第七项、第八项所列方式窃电的，窃电日数按180日计算。
日窃电时间无法查明的，居民用户按6小时计算，其他用户按12小时计算。
数量上限 · 「不超过180日」
-/
def check_43d2f3050348_29 := ceilingMet 180
theorem rule_43d2f3050348_29 (actual : Nat) : check_43d2f3050348_29 actual = true ↔ actual - 180 = 0 :=
  ceiling_excess 180 actual
example : (check_43d2f3050348_29 179, check_43d2f3050348_29 180, check_43d2f3050348_29 181) = (true, true, false) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第三十三条　经审查，备案审查工作机构、相关专工委认为规范性文件应当予以纠正的，备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止。
制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。书面处理计划包括处置方式、完成时限、责任单位等内容。
制定机关一般应当在六个月内完成规范性文件处置工作，最长处置期限不得超过一年。规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，或者立即停止执行其中明显违反法律、法规的规定。
数量上限 · 「不得超过一年」
-/
def check_cb0b626188a9_33 := ceilingMet 1
theorem rule_cb0b626188a9_33 (actual : Nat) : check_cb0b626188a9_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cb0b626188a9_33 0, check_cb0b626188a9_33 1, check_cb0b626188a9_33 2) = (true, true, false) := by decide

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文
第八条　人大常委会主任会议、人民政府、人大各专门委员会可以向人大常委会提出讨论、决定重大事项的议案或者报告。
省和设区的市、自治州人大常委会组成人员五人以上联名，县级人大常委会组成人员三人以上联名可以向人大常委会提出讨论、决定重大事项的议案。
监察委员会、人民法院、人民检察院可以向人大常委会提出讨论、决定重大事项的报告。
对需要人大常委会讨论、决定的重大事项，一般应当提前两个月向人大常委会提出。
提前量 · 「提前两个月」
-/
def check_f34db8474072_8 := leadDifference 2
theorem rule_f34db8474072_8 (actual : Nat) : check_f34db8474072_8 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_f34db8474072_8 1, check_f34db8474072_8 2, check_f34db8474072_8 3) = (-1, 0, 1) := by decide

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文
第二十一条　询问案件当事人和证人的监察人员不得少于二人。询问应当制作笔录，监察人员和被询问人应当在笔录上签名或者盖章。被询问人拒绝签名或者盖章的，应当在笔录上注明。
数量下限 · 「不得少于二人」
-/
def check_f912aa76fab2_21 := floorMet 2
theorem rule_f912aa76fab2_21 (actual : Nat) : check_f912aa76fab2_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f912aa76fab2_21 1, check_f912aa76fab2_21 2, check_f912aa76fab2_21 3) = (false, true, true) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第三十一条　土地征收前，县级以上人民政府应当组织开展土地现状调查，查明土地的位置、权属、地类、面积，以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况。
拟征收土地现状调查结果应当由被征收土地所有权人盖章确认；涉及被征地农民的，应当由三名以上被征地农民签字见证；涉及被征地农民不足三名的，应当由所有被征地农民签字见证；涉及被征收住宅、其他地上附着物和青苗的，应当由所有权人、使用权人签字确认。不同意签字或者因客观原因无法签字的，可以对调查结果予以公证或者采取摄影、摄像等方式留存证据。
拟征收土地现状调查结果公告时间不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_818527fe48c0_31 := floorMet 5
theorem rule_818527fe48c0_31 (actual : Nat) : check_818527fe48c0_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_818527fe48c0_31 4, check_818527fe48c0_31 5, check_818527fe48c0_31 6) = (false, true, true) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第三十三条　县级以上人民政府依据社会稳定风险评估结果，结合土地现状调查情况，依法组织自然资源、财政、农业农村、人力资源和社会保障等部门编制征地补偿安置方案。
征地补偿安置方案应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容，并在政府网站、拟征收土地所在的乡（镇）政务公开栏和村务公开栏以及村民小组显著位置进行公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。公告内容应当同时载明办理补偿登记的方式和期限、不办理补偿登记的后果以及异议反馈渠道等内容，公告时间不少于三十日。
拟征收土地的所有权人、使用权人应当在公告载明的办理补偿登记期限内，持不动产权属证明材料办理补偿登记。补偿登记办理过程，可以采用邀请公证机构现场公证等形式进行记录。未在规定期限内办理补偿登记的，以公示的土地现状调查结果作为征地补偿安置依据。
公告期满五个工作日内，半数以上被征地农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上人民政府应当组织召开听证会听取意见，根据法律、法规规定和听证会情况修改方案并公布，公布时间不少于十个工作日，并重新载明办理补偿登记期限，参照前款规定办理补偿登记。
数量下限 · 「不少于三十日」
-/
def check_818527fe48c0_33 := floorMet 30
theorem rule_818527fe48c0_33 (actual : Nat) : check_818527fe48c0_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_818527fe48c0_33 29, check_818527fe48c0_33 30, check_818527fe48c0_33 31) = (false, true, true) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第四十四条　建设项目施工、地质勘查需要临时使用土地的，应当尽量不占或者少占耕地，由市（州）、县（市）人民政府自然资源主管部门批准；其中占用耕地的，由市（州）人民政府自然资源主管部门批准。使用国有土地的，应当与自然资源主管部门签订临时使用土地合同；使用农民集体所有土地的，应当与农村集体经济组织或者村民委员会签订临时使用土地合同；并按照合同约定支付临时使用土地补偿费。
土地使用者应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建（构）筑物。临时使用土地期限届满之日起一年内，使用者应当按照规定完成土地复垦，使其达到可供利用状态。其中占用耕地的，应当恢复种植条件。
临时使用土地期限一般不超过二年。建设周期较长的交通、水利、能源等基础设施建设使用的临时用地，期限不超过四年。但是法律、行政法规另有规定的除外。
数量上限 · 「不超过二年」
-/
def check_818527fe48c0_44 := ceilingMet 2
theorem rule_818527fe48c0_44 (actual : Nat) : check_818527fe48c0_44 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_818527fe48c0_44 1, check_818527fe48c0_44 2, check_818527fe48c0_44 3) = (true, true, false) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第二十三条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_cd18224d19e5_23 := moreThanHalf
theorem rule_cd18224d19e5_23 (total yes : Nat) :
    check_cd18224d19e5_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd18224d19e5_23 6 3, check_cd18224d19e5_23 6 4, check_cd18224d19e5_23 5 3, check_cd18224d19e5_23 5 6, check_cd18224d19e5_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第二十四条　列入省人民代表大会会议议程的法规案，各代表团和有关的专门委员会的审议意见比较一致的，法制委员会根据本条例第十九条规定，向主席团提出审议结果报告时，可以提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_cd18224d19e5_24 := moreThanHalf
theorem rule_cd18224d19e5_24 (total yes : Nat) :
    check_cd18224d19e5_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd18224d19e5_24 6 3, check_cd18224d19e5_24 6 4, check_cd18224d19e5_24 5 3, check_cd18224d19e5_24 5 6, check_cd18224d19e5_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后，将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。机关、组织和公民提出的意见，由常务委员会工作机构整理并印发常务委员会会议。征求意见的情况应当通过吉林省人大常委会网站向社会通报。
数量下限 · 「不少于十五日」
-/
def check_cd18224d19e5_39 := floorMet 15
theorem rule_cd18224d19e5_39 (actual : Nat) : check_cd18224d19e5_39 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_cd18224d19e5_39 14, check_cd18224d19e5_39 15, check_cd18224d19e5_39 16) = (false, true, true) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第四十四条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_cd18224d19e5_44 := moreThanHalf
theorem rule_cd18224d19e5_44 (total yes : Nat) :
    check_cd18224d19e5_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd18224d19e5_44 6 3, check_cd18224d19e5_44 6 4, check_cd18224d19e5_44 5 3, check_cd18224d19e5_44 5 6, check_cd18224d19e5_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第五十六条　报请批准的地方性法规，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_cd18224d19e5_56 := moreThanHalf
theorem rule_cd18224d19e5_56 (total yes : Nat) :
    check_cd18224d19e5_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd18224d19e5_56 6 3, check_cd18224d19e5_56 6 4, check_cd18224d19e5_56 5 3, check_cd18224d19e5_56 5 6, check_cd18224d19e5_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第六十二条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_cd18224d19e5_62 := moreThanHalf
theorem rule_cd18224d19e5_62 (total yes : Nat) :
    check_cd18224d19e5_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd18224d19e5_62 6 3, check_cd18224d19e5_62 6 4, check_cd18224d19e5_62 5 3, check_cd18224d19e5_62 5 6, check_cd18224d19e5_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第二十七条　地方金融监督管理部门依法对地方金融组织的业务活动及其风险状况实施现场检查，可以采取下列措施：
（一）进入地方金融组织经营场所进行检查；
（二）询问地方金融组织及有关单位工作人员，要求其对有关检查事项作出说明；
（三）检查相关的业务数据管理系统；
（四）调取、查阅、复制地方金融组织与检查事项有关的文件、资料、电子数据等，对可能被转移、隐匿或者损毁的文件、资料、电子设备予以封存；
（五）法律法规规定可以采取的其他措施。
地方金融监督管理部门实施现场检查，应当经地方金融监督管理部门负责人批准，检查人员不得少于两人，并出示执法证件和检查通知书。地方金融监督管理部门可以根据监管需要聘请律师事务所、会计师事务所等第三方机构参与监督检查。
地方金融监督管理部门实施现场检查，有关单位和个人应当予以配合，如实说明有关情况并提供文件资料，不得拒绝、阻碍和隐瞒。
数量下限 · 「不得少于两人」
-/
def check_3654ed5b08b4_27 := floorMet 2
theorem rule_3654ed5b08b4_27 (actual : Nat) : check_3654ed5b08b4_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3654ed5b08b4_27 1, check_3654ed5b08b4_27 2, check_3654ed5b08b4_27 3) = (false, true, true) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十七条　地方金融监督管理部门根据本条例规定对地方金融组织作出行政处罚的，根据具体情形，可以同时对负有直接责任的董事、监事、高级管理人员等处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_3654ed5b08b4_47 := ceilingMet 5000000
theorem rule_3654ed5b08b4_47 (actual : Nat) : check_3654ed5b08b4_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_3654ed5b08b4_47 4999999, check_3654ed5b08b4_47 5000000, check_3654ed5b08b4_47 5000001) = (true, true, false) := by decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文
第三十八条　违反本条例第二十二条规定，地方铁路企业行车有关人员无证上岗的，由地方铁路管理机构责令立即调离现岗位，并对企业处以五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_3e23d8a78fae_38 := ceilingMet 500000
theorem rule_3e23d8a78fae_38 (actual : Nat) : check_3e23d8a78fae_38 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_3e23d8a78fae_38 499999, check_3e23d8a78fae_38 500000, check_3e23d8a78fae_38 500001) = (true, true, false) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第十四条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并征求专家和公众的意见，公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见处理情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_65f2c8c814b3_14 := floorMet 30
theorem rule_65f2c8c814b3_14 (actual : Nat) : check_65f2c8c814b3_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_65f2c8c814b3_14 29, check_65f2c8c814b3_14 30, check_65f2c8c814b3_14 31) = (false, true, true) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第五十一条　市、县人民政府城乡规划主管部门在核发建设工程规划许可证前，对涉及公共利益或者利害关系人权益的建设工程，应当将工程的基本情况、规划依据、方案图纸和有关经济技术指标等内容向社会公示，征求利害关系人意见，公示时间不少于七日，公示时间不计入审批时限。
数量下限 · 「不少于七日」
-/
def check_65f2c8c814b3_51 := floorMet 7
theorem rule_65f2c8c814b3_51 (actual : Nat) : check_65f2c8c814b3_51 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_65f2c8c814b3_51 6, check_65f2c8c814b3_51 7, check_65f2c8c814b3_51 8) = (false, true, true) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第五十六条　临时建设应当按照项目所在地市、县人民政府城乡规划主管部门批准的用途使用，不得擅自改变使用性质，不得建造永久性建筑物、构筑物。
在临时用地上的临时建设使用期限一般不超过二年。使用期满，建设单位或者个人应当自行拆除，恢复土地原状。确需延期的，建设单位或者个人应当向原批准机关申请延期。
数量上限 · 「不超过二年」
-/
def check_65f2c8c814b3_56 := ceilingMet 2
theorem rule_65f2c8c814b3_56 (actual : Nat) : check_65f2c8c814b3_56 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_65f2c8c814b3_56 1, check_65f2c8c814b3_56 2, check_65f2c8c814b3_56 3) = (true, true, false) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第三十三条　热经营企业违反本条例第十五条第一款规定，推迟开始供热或者提前停止供热的，由县级以上人民政府城市供热主管部门处以应当供热而未供热期间热费总额二倍以上十倍以下的罚款。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_1e8b5130c80e_33 := scaledBand 2 10
theorem rule_1e8b5130c80e_33 (base paid : Nat) :
    check_1e8b5130c80e_33 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_1e8b5130c80e_33 101 201, check_1e8b5130c80e_33 101 202, check_1e8b5130c80e_33 101 1010, check_1e8b5130c80e_33 101 1011, check_1e8b5130c80e_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第二十一条　城市公共汽电车客运线路经营许可期限最长不得超过10年。线路经营许可有效期届满两个月前，经营者可以向城市交通运输主管部门申请许可延续；对符合许可条件的，城市交通运输主管部门应当准予延续。
数量上限 · 「最长不得超过10年」
-/
def check_4f7b9d5e80c3_21 := ceilingMet 10
theorem rule_4f7b9d5e80c3_21 (actual : Nat) : check_4f7b9d5e80c3_21 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_4f7b9d5e80c3_21 9, check_4f7b9d5e80c3_21 10, check_4f7b9d5e80c3_21 11) = (true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第二十二条　城市公共汽电车客运线路经营者在经营期限内，不得擅自变更线路运营方案、中断或者终止经营服务。
确需变更线路运营方案、中断或者终止经营服务的，城市公共汽电车客运线路经营者应当提前两个月向城市交通运输主管部门提出申请。
城市公共汽电车客运线路经营者取得线路经营许可超过一个月无正当理由未投入运营，以及投入运营后无正当理由连续3日或者年度内累计7日停止运营的，城市交通运输主管部门经过告知后，可以注销其线路经营许可。
提前量 · 「提前两个月」
-/
def check_4f7b9d5e80c3_22 := leadDifference 2
theorem rule_4f7b9d5e80c3_22 (actual : Nat) : check_4f7b9d5e80c3_22 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_4f7b9d5e80c3_22 1, check_4f7b9d5e80c3_22 2, check_4f7b9d5e80c3_22 3) = (-1, 0, 1) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第三十六条　市、县（市）人民政府应当实行出租汽车总量控制，并根据出租汽车客运专项规划、市场供求状况，结合本地经济社会发展水平和城市规模等，合理确定出租汽车数量，并适时调整，保持市场供需基本平衡；在许可时不得承诺许可期限内不增加或者减少出租汽车数量。
出租汽车运营许可期限最长不得超过8年。
数量上限 · 「最长不得超过8年」
-/
def check_4f7b9d5e80c3_36 := ceilingMet 8
theorem rule_4f7b9d5e80c3_36 (actual : Nat) : check_4f7b9d5e80c3_36 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_4f7b9d5e80c3_36 7, check_4f7b9d5e80c3_36 8, check_4f7b9d5e80c3_36 9) = (true, true, false) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第三十五条　学前教育机构日常保育应当做好以下工作:
（一）制定科学合理的儿童一日生活作息制度，培养儿童良好的生活、卫生习惯；
（二）建立儿童健康检查制度和健康档案，每年体检一次，对儿童健康发展状况定期分析评价，并及时向家长反馈结果，保障儿童的身心健康发展；
（三）积极开展适合儿童的体育活动，增强儿童体质，户外活动时间在正常情况下每天不少于二小时，遇有极端天气状况可酌情调整；
（四）为儿童提供合理膳食，编制营养平衡的食谱并每周向家长公示；
（五）根据实际情况对室内外环境进行更新，并根据季节的变换和教学主题的变化进行必要的环境创设。
数量下限 · 「不少于二小时」
-/
def check_fa9cb7ce2361_35 := floorMet 2
theorem rule_fa9cb7ce2361_35 (actual : Nat) : check_fa9cb7ce2361_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fa9cb7ce2361_35 1, check_fa9cb7ce2361_35 2, check_fa9cb7ce2361_35 3) = (false, true, true) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第五十三条　违反本条例第四十一条第二款规定，以实验班、特色班以及其他名义向家长收取费用的，由县级价格主管部门责令学前教育机构退还违法收取的费用，并处违法所得二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_fa9cb7ce2361_53 := scaledBand 2 5
theorem rule_fa9cb7ce2361_53 (base paid : Nat) :
    check_fa9cb7ce2361_53 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_fa9cb7ce2361_53 101 201, check_fa9cb7ce2361_53 101 202, check_fa9cb7ce2361_53 101 505, check_fa9cb7ce2361_53 101 506, check_fa9cb7ce2361_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第十二条　宗教院校应当按照审批核定的招生对象、范围、学制和规模进行招生。
宗教院校应当在招生前制定招生简章，明确招生条件，经省宗教团体同意后，报省宗教事务部门备案。
宗教院校招生，应当由年满十八周岁的信教公民自愿报名，经考生户籍所在地宗教团体推荐和县（市、区）、设区的市、自治州宗教事务部门同意，通过考试，并征求省宗教事务部门意见后，择优录取。
年满周岁 · 「年满十八周岁」
-/
def check_60fdad97aa85_12 := floorMet 18
theorem rule_60fdad97aa85_12 (actual : Nat) : check_60fdad97aa85_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_60fdad97aa85_12 17, check_60fdad97aa85_12 18, check_60fdad97aa85_12 19) = (false, true, true) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第十七条　宗教事务部门批准设立宗教活动场所应当明确宗教活动场所的筹备设立期。筹备设立期由批准机关根据申请建设规模确定，寺观教堂一般不超过五年，其他固定宗教活动处所一般不超过三年。
宗教活动场所筹备设立事项，应当在筹备设立期内完成。未在筹备设立期完成的，报经筹备设立批准机关同意可以适当延长，延长期最长不得超过二年。
数量上限 · 「不超过五年」
-/
def check_60fdad97aa85_17 := ceilingMet 5
theorem rule_60fdad97aa85_17 (actual : Nat) : check_60fdad97aa85_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_60fdad97aa85_17 4, check_60fdad97aa85_17 5, check_60fdad97aa85_17 6) = (true, true, false) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第二十三条　宗教活动场所应当在有关宗教团体的指导下成立管理组织，实行民主管理。管理组织由宗教活动场所宗教教职人员或者符合该宗教规定的主持宗教活动的其他人员和所在地信教公民代表等组成。管理组织成员经民主协商推选产生，并报该宗教活动场所的登记管理机关备案。宗教活动场所管理组织每届任期不超过五年。
管理组织成员应当爱国爱教、遵纪守法、诚实守信、办事公道，并具备必要的宗教学识和管理能力。未按规定履行职责，造成不良后果的，应当进行调整。
管理组织应当根据国家和省有关规定，在宗教团体指导下，建立健全人员、财务、资产、会计、治安、消防、档案和环境保护、文物保护、卫生防疫等管理制度，处理宗教活动场所日常事务，教育信教公民爱国守法和遵守宗教活动场所的管理制度，维护宗教活动场所正常秩序和安全，接受所在地人民政府有关部门的指导、监督和检查。
数量上限 · 「不超过五年」
-/
def check_60fdad97aa85_23 := ceilingMet 5
theorem rule_60fdad97aa85_23 (actual : Nat) : check_60fdad97aa85_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_60fdad97aa85_23 4, check_60fdad97aa85_23 5, check_60fdad97aa85_23 6) = (true, true, false) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第二十七条　信教公民有进行经常性集体宗教活动需要，尚不具备条件申请设立宗教活动场所的，可以由信教公民推选二至三名代表向县（市、区）宗教事务部门申请宗教临时活动地点。县（市、区）宗教事务部门在指定宗教临时活动地点前，应当征求宗教团体和所在地的乡（镇）人民政府或者街道办事处意见；必要时，可以通过公告、听证会、座谈会等形式，听取周边居民、单位的意见后，按照国家有关规定为其指定宗教临时活动地点。
宗教临时活动地点有效期最长为三年，具备设立宗教活动场所条件后，可以办理宗教活动场所设立审批和登记手续；期满后仍不具备设立宗教活动场所条件且信教公民仍有举行经常性集体宗教活动需要的，应当重新申请。
在县（市、区）宗教事务部门指导下，所在地乡（镇）人民政府、街道办事处负责对宗教临时活动地点的活动进行监督管理，村民委员会、居民委员会应当予以协助。宗教临时活动地点负责人应当每半年向乡（镇）人民政府、街道办事处报告活动开展情况和财务管理情况。
数量上限 · 「最长为三年」
-/
def check_60fdad97aa85_27 := ceilingMet 3
theorem rule_60fdad97aa85_27 (actual : Nat) : check_60fdad97aa85_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_60fdad97aa85_27 2, check_60fdad97aa85_27 3, check_60fdad97aa85_27 4) = (true, true, false) := by decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文
第二十五条　县级以上地方各级人民代表大会常务委员会办事机构和乡、镇人民代表大会主席、副主席负责本级代表小组的组建工作，按照便于组织和开展活动的原则组成代表小组。代表三人以上可以单独编组，也可以按照原选举单位、行业系统、工作单位、居住区域组成代表小组。
代表小组组长、副组长由本小组代表推选产生，负责制定小组活动计划、召集和主持代表小组开展活动。
代表应当参加由本级人民代表大会代表组成的一个代表小组及其活动，也可以应邀参加下级人民代表大会代表的代表小组活动。省人民代表大会代表的代表小组活动一般每年不少于二次，设区的市、自治州和县（市、区）人民代表大会代表的代表小组活动一般每年不少于三次，乡、镇人民代表大会代表的代表小组活动一般每年不少于四次。
数量下限 · 「不少于二次」
-/
def check_1ff4c66268bc_25 := floorMet 2
theorem rule_1ff4c66268bc_25 (actual : Nat) : check_1ff4c66268bc_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1ff4c66268bc_25 1, check_1ff4c66268bc_25 2, check_1ff4c66268bc_25 3) = (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第八条　铁路、公路、水上、航空的货运运营单位和邮政、快递等物流运营单位应当实行安全查验制度，按照各自责任履行下列职责：
（一）按照相关规定配备安全检查人员和符合国家标准或者行业标准的安全检查设备；
（二）在业务操作场所建立视频图像监控和存储系统，对运输、寄递物品进行安全检查或者开封验视，收寄区域视频保存期限不少于三个月；
（三）对运输、寄递的客户身份、物品等进行查验并登记，登记信息的保存期限不少于十二个月；
（四）对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，不得运输、寄递。
数量下限 · 「不少于三个月」
-/
def check_78b7ebe0ec96_8 := floorMet 3
theorem rule_78b7ebe0ec96_8 (actual : Nat) : check_78b7ebe0ec96_8 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_78b7ebe0ec96_8 2, check_78b7ebe0ec96_8 3, check_78b7ebe0ec96_8 4) = (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第二十三条　重点目标的管理单位违反本办法第七条第一项至第四项规定的，由公安机关给予警告，并责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_78b7ebe0ec96_23 := ceilingMet 10000000
theorem rule_78b7ebe0ec96_23 (actual : Nat) : check_78b7ebe0ec96_23 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_78b7ebe0ec96_23 9999999, check_78b7ebe0ec96_23 10000000, check_78b7ebe0ec96_23 10000001) = (true, true, false) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第二十六条　成品油和燃气经营者违反本办法第十二条第二款规定的，由公安机关按照规定职责给予警告，并责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_78b7ebe0ec96_26 := ceilingMet 10000000
theorem rule_78b7ebe0ec96_26 (actual : Nat) : check_78b7ebe0ec96_26 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_78b7ebe0ec96_26 9999999, check_78b7ebe0ec96_26 10000000, check_78b7ebe0ec96_26 10000001) = (true, true, false) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第六十八条　撤职案的表决采用无记名投票方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8c311be551e7_68 := moreThanHalf
theorem rule_8c311be551e7_68 (total yes : Nat) :
    check_8c311be551e7_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8c311be551e7_68 6 3, check_8c311be551e7_68 6 4, check_8c311be551e7_68 5 3, check_8c311be551e7_68 5 6, check_8c311be551e7_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文
第九条　年满十八周岁户籍在本居住地区的居民，除依照法律被剥夺政治权利的人以外，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。
持有暂（寄）住户口、居住时间超过三年并履行居民义务的有选举权的居民，可以在居住地参加选举，也可以在户籍地参加选举，但不得在两地参加选举。
选民名单应当在正式选举五日前张榜公布。
年满周岁 · 「年满十八周岁」
-/
def check_7c539404dc9a_9 := floorMet 18
theorem rule_7c539404dc9a_9 (actual : Nat) : check_7c539404dc9a_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_7c539404dc9a_9 17, check_7c539404dc9a_9 18, check_7c539404dc9a_9 19) = (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第十条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十天通知村民，并告知会议主要事项。
提前量 · 「提前十天」
-/
def check_0b03233960e6_10 := leadDifference 10
theorem rule_0b03233960e6_10 (actual : Nat) : check_0b03233960e6_10 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0b03233960e6_10 9, check_0b03233960e6_10 10, check_0b03233960e6_10 11) = (-1, 0, 1) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第十一条　召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
比例下限 · 「三分之二以上」
-/
def check_0b03233960e6_11 := fractionMin 2 3
theorem rule_0b03233960e6_11 (total part : Nat) :
    check_0b03233960e6_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0b03233960e6_11 3 1, check_0b03233960e6_11 3 2, check_0b03233960e6_11 3 3, check_0b03233960e6_11 0 0, check_0b03233960e6_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第十四条　村民代表会议由村民委员会召集。村民代表会议每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_0b03233960e6_14 := moreThanHalf
theorem rule_0b03233960e6_14 (total yes : Nat) :
    check_0b03233960e6_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b03233960e6_14 6 3, check_0b03233960e6_14 6 4, check_0b03233960e6_14 5 3, check_0b03233960e6_14 5 6, check_0b03233960e6_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第十九条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况应当及时向本村民小组的村民公布，并报村民委员会备案。
村民小组会议由村民小组组长主持，讨论事项与村民小组组长有利害关系时，村民委员会应当派人主持。
过半数 · 「过半数」
-/
def check_0b03233960e6_19 := moreThanHalf
theorem rule_0b03233960e6_19 (total yes : Nat) :
    check_0b03233960e6_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b03233960e6_19 6 3, check_0b03233960e6_19 6 4, check_0b03233960e6_19 5 3, check_0b03233960e6_19 5 6, check_0b03233960e6_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第二十七条　村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议，并将评议结果当场向村民公布。
民主评议由乡、民族乡、镇的人民政府统一组织，村务监督委员会主持，每年至少开展一次，两次民主评议间隔时间不得少于六个月。
村民委员会成员连续两次被评议不称职的，其职务终止。由村民或者村集体承担误工补贴的聘用人员被评议不称职的，由村民委员会作出解聘决定。
数量下限 · 「不得少于六个月」
-/
def check_0b03233960e6_27 := floorMet 6
theorem rule_0b03233960e6_27 (actual : Nat) : check_0b03233960e6_27 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_0b03233960e6_27 5, check_0b03233960e6_27 6, check_0b03233960e6_27 7) = (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第三十四条　矿山发生重伤或者死亡事故，矿山企业和个体采矿者必须立即组织抢救，采取措施，防止事故扩大。立即按规定报告有关部门和组织，最迟不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_6661b50fcd3a_34 := ceilingMet 24
theorem rule_6661b50fcd3a_34 (actual : Nat) : check_6661b50fcd3a_34 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_6661b50fcd3a_34 23, check_6661b50fcd3a_34 24, check_6661b50fcd3a_34 25) = (true, true, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第四十五条　遇有大型群众性活动、大范围施工等情况，需要采取限制交通的措施，或者作出与公众的道路交通活动有重大影响的决定，公安机关交通管理部门应当提前7日向社会公告。
提前量 · 「提前7日」
-/
def check_cf489207f45e_45 := leadDifference 7
theorem rule_cf489207f45e_45 (actual : Nat) : check_cf489207f45e_45 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_cf489207f45e_45 6, check_cf489207f45e_45 7, check_cf489207f45e_45 8) = (-1, 0, 1) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第五十四条　机动车按照规定使用喇叭时，每次使用不得超过1秒钟，连续使用不得超过3次。机动车遇有交通阻塞、前方车辆停车排队等候或者缓慢行驶时不得使用喇叭。
数量上限 · 「不得超过3次」
-/
def check_cf489207f45e_54 := ceilingMet 3
theorem rule_cf489207f45e_54 (actual : Nat) : check_cf489207f45e_54 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_cf489207f45e_54 2, check_cf489207f45e_54 3, check_cf489207f45e_54 4) = (true, true, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第六十九条　机动车发生交通事故造成人身伤亡、财产损失的，由保险公司在机动车第三者责任强制保险责任限额范围内予以赔偿；不足的部分，按照下列规定承担赔偿责任:
（一）机动车之间发生交通事故的，由有过错的一方承担赔偿责任；双方都有过错的，按照各自过错的比例分担责任。
（二）机动车与非机动车驾驶人、行人之间发生交通事故，非机动车驾驶人、行人没有过错的，由机动车一方承担赔偿责任；有证据证明非机动车驾驶人、行人有过错的，根据过错程度适当减轻机动车一方的赔偿责任；机动车一方没有过错的，承担不超过百分之十的赔偿责任。
交通事故的损失是由非机动车驾驶人、行人故意碰撞机动车造成的，机动车一方不承担赔偿责任。
比例上限 · 「不超过百分之十」
-/
def check_cf489207f45e_69 := fractionMax 10 100
theorem rule_cf489207f45e_69 (total part : Nat) :
    check_cf489207f45e_69 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_cf489207f45e_69 100 9, check_cf489207f45e_69 100 10, check_cf489207f45e_69 100 11, check_cf489207f45e_69 0 0, check_cf489207f45e_69 100 101) =
    (true, true, false, false, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第七十八条　机动车驾驶人驾驶机动车上道路行驶，有下列行为之一的，处50元罚款:
（一）驾驶轻便摩托车载人的；
（二）驾驶摩托车后座载乘未满12周岁未成年人的；
（三）驾驶摩托车不按照规定戴安全头盔的；
（四）驾驶摩托车手离车把或者在车把上悬挂物品的；
（五）违反转向灯使用规定的；
（六）违反夜间没有路灯、照明不良或者低能见度情况下灯光使用规定的；
（七）违反交替使用远近光灯示意规定的；
（八）不按照规定鸣喇叭示意的；
（九）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（十）不按照规定使用安全带的；
（十一）驾驶的机动车驾驶室前后窗范围内悬挂、放置妨碍驾驶人视线物品的；
（十二）未随车携带行驶证的；
（十三）未随车携带驾驶证的；
（十四）未按照规定粘贴检验合格标志、保险标志的。
未满周岁 · 「未满12周岁」
-/
def check_cf489207f45e_78 := younger 12
theorem rule_cf489207f45e_78 (actual : Nat) : check_cf489207f45e_78 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_cf489207f45e_78 11, check_cf489207f45e_78 12, check_cf489207f45e_78 13) = (true, false, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第九十二条　本办法所称校车，是指运送不少于5名幼儿园、中小学等教育机构的学龄前儿童、学生及其照管人员上下学的客车和乘用车。
数量下限 · 「不少于5名」
-/
def check_cf489207f45e_92 := floorMet 5
theorem rule_cf489207f45e_92 (actual : Nat) : check_cf489207f45e_92 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cf489207f45e_92 4, check_cf489207f45e_92 5, check_cf489207f45e_92 6) = (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文
第二十五条　违反规定使用音响设备，不听制止的，处以50元以下罚款或警告。
罚款上限 · 「50元以下罚款」
-/
def check_2a25dc7ad2b1_25 := ceilingMet 5000
theorem rule_2a25dc7ad2b1_25 (actual : Nat) : check_2a25dc7ad2b1_25 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_2a25dc7ad2b1_25 4999, check_2a25dc7ad2b1_25 5000, check_2a25dc7ad2b1_25 5001) = (true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第十四条　在距离广播电视天线、馈线、传输线路及其塔桅（杆）、拉线五百米范围内，不得进行焚烧。
在天线、馈线五百米范围外进行焚烧等活动，可能危及广播电视设施安全的，应提前五日通知广播电视设施管理单位，并采取有效的防范措施后，方可进行。
提前量 · 「提前五日」
-/
def check_68763c07e918_14 := leadDifference 5
theorem rule_68763c07e918_14 (actual : Nat) : check_68763c07e918_14 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_68763c07e918_14 4, check_68763c07e918_14 5, check_68763c07e918_14 6) = (-1, 0, 1) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十四条　违反本条例第十六条第三项、第五项、第六项、第八项、第九项、第十项规定的，由县级以上人民政府广播电视行政管理部门责令改正，给予警告，对个人可处二千元以下的罚款，对单位可处二万元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_68763c07e918_24 := ceilingMet 200000
theorem rule_68763c07e918_24 (actual : Nat) : check_68763c07e918_24 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_68763c07e918_24 199999, check_68763c07e918_24 200000, check_68763c07e918_24 200001) = (true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十五条　违反本条例第十四条第二款和第十六条第十二项规定的，由县级以上人民政府广播电视行政管理部门责令改正，对个人可处二千元以下的罚款，对单位可处一万元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_68763c07e918_25 := ceilingMet 200000
theorem rule_68763c07e918_25 (actual : Nat) : check_68763c07e918_25 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_68763c07e918_25 199999, check_68763c07e918_25 200000, check_68763c07e918_25 200001) = (true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十六条　违反本条例第十六条第十一项的，由县级以上人民政府广播电视行政管理部门责令停止违法活动，给予警告，没收违法所得和从事违法活动的专用工具、设备，可以并处二万元以下的罚款；情节严重的，由原批准机关吊销许可证。
罚款上限 · 「二万元以下的罚款」
-/
def check_68763c07e918_26 := ceilingMet 2000000
theorem rule_68763c07e918_26 (actual : Nat) : check_68763c07e918_26 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_68763c07e918_26 1999999, check_68763c07e918_26 2000000, check_68763c07e918_26 2000001) = (true, true, false) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文
第三十一条　建设单位与施工总承包单位依法订立书面工程施工合同，应当约定工程款计量周期、工程款进度结算办法以及人工费用拨付周期，并按照保障农民工工资按时足额支付的要求约定人工费用。人工费用拨付周期不得超过一个月。
建设单位应当按照合同约定及时支付工程款，并将人工费用及时足额拨付至农民工工资专用账户，专项用于支付该工程建设项目劳务人员工资。
数量上限 · 「不得超过一个月」
-/
def check_251b2e9bf458_31 := ceilingMet 1
theorem rule_251b2e9bf458_31 (actual : Nat) : check_251b2e9bf458_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_251b2e9bf458_31 0, check_251b2e9bf458_31 1, check_251b2e9bf458_31 2) = (true, true, false) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第五十一条　勘察设计单位、施工图审查机构的注册执业人员和其他专业技术人员违反本条例规定，有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门责令停止违法行为，并予以处罚；给他人造成损失的，依法承担赔偿责任：
（一）同时受聘于两个以上勘察设计单位或者施工图审查机构从事相关专业技术业务活动的，没收违法所得，处违法所得二倍以上五倍以下罚款；情节严重的，可以责令停止执行业务或者依法吊销资格证书；
（二）涂改、出租、出借或者以其他非法形式转让执业资格证书、注册证书或者执业印章的，予以警告；没有违法所得的，处一万元以下罚款；有违法所得的，处违法所得三倍以下且不超过三万元罚款；构成犯罪的，依法追究刑事责任；
（三）未经注册的勘察设计人员，以注册执业人员的名义从事勘察设计活动的，没收违法所得，处违法所得二倍以上五倍以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_35b941641280_51 := ceilingMet 1000000
theorem rule_35b941641280_51 (actual : Nat) : check_35b941641280_51 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_35b941641280_51 999999, check_35b941641280_51 1000000, check_35b941641280_51 1000001) = (true, true, false) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第二十六条　慈善组织开展慈善活动，应当依照法律、法规、规章和章程的规定，按照募捐方案或者捐赠协议使用捐赠财产。
慈善组织确需变更募捐方案规定的捐赠财产用途的，应当在变更用途决定作出后、捐赠财产使用前报原备案的民政部门备案。
慈善组织确需变更捐赠协议约定的捐赠财产用途的，应当事先征得捐赠人的同意；无法联系到捐赠人的，应当将确需改变捐赠财产用途的信息予以公告，公告时间不得少于六十日，公告期满仍无法联系到的，视为捐赠人同意。
数量下限 · 「不得少于六十日」
-/
def check_5fa4f7e55716_26 := floorMet 60
theorem rule_5fa4f7e55716_26 (actual : Nat) : check_5fa4f7e55716_26 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_5fa4f7e55716_26 59, check_5fa4f7e55716_26 60, check_5fa4f7e55716_26 61) = (false, true, true) := by decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文
第三十八条　研究开发机构、高等院校应当依据国家和省有关规定，将职务科技成果转让的净收入，以不低于百分之七十的比例，对完成和转化科技成果做出重要贡献的人员或者团队进行奖励。单位对职务技术成果转移收益分配依法另有约定的从其约定。
比例下限 · 「不低于百分之七十」
-/
def check_aa89eb196cb2_38 := fractionMin 70 100
theorem rule_aa89eb196cb2_38 (total part : Nat) :
    check_aa89eb196cb2_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_aa89eb196cb2_38 100 69, check_aa89eb196cb2_38 100 70, check_aa89eb196cb2_38 100 71, check_aa89eb196cb2_38 0 0, check_aa89eb196cb2_38 100 101) =
    (false, true, true, false, false) := by decide

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文
第二十一条　对违反本条例第十一条规定乱收费的，价格、审计部门应按有关规定责令其退还或没收其全部违法所得，并视其情节，处以违法所得额百分之十至两倍的罚款。
对违反本条例第十条规定，不使用统一规定的票据收费或伪造收费票据的，由票据管理部门没收票据，并视其情节，处以五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_bc76a49b776c_21 := ceilingMet 500000
theorem rule_bc76a49b776c_21 (actual : Nat) : check_bc76a49b776c_21 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_bc76a49b776c_21 499999, check_bc76a49b776c_21 500000, check_bc76a49b776c_21 500001) = (true, true, false) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第十条　指配频率使用期限不超过十年。使用期满后仍需继续使用的，应当在使用期满前三十日内，向原指配机构申请办理续用或者招标、拍卖手续；使用期满未申请的，由原指配机构收回频率。
数量上限 · 「不超过十年」
-/
def check_f7d5f7ad694b_10 := ceilingMet 10
theorem rule_f7d5f7ad694b_10 (actual : Nat) : check_f7d5f7ad694b_10 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_f7d5f7ad694b_10 9, check_f7d5f7ad694b_10 10, check_f7d5f7ad694b_10 11) = (true, true, false) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第四十条　无线电管理机构依法进行监督检查时，执法人员不得少于两人，应当向当事人和有关人员出示执法证件并可以采取下列措施：
（一）进行现场检查、勘验、取证；
（二）要求被检查单位或者个人提供有关材料和文件；
（三）询问当事人和有关人员，制作询问笔录；
（四）制止非法发射无线电波。
数量下限 · 「不得少于两人」
-/
def check_f7d5f7ad694b_40 := floorMet 2
theorem rule_f7d5f7ad694b_40 (actual : Nat) : check_f7d5f7ad694b_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f7d5f7ad694b_40 1, check_f7d5f7ad694b_40 2, check_f7d5f7ad694b_40 3) = (false, true, true) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第四十五条　无害化处理场应当建立管理制度和操作规程，对病死动物和病害动物产品及时进行无害化处理，并建立台账，如实记录病死动物和病害动物产品的收集、登记、处理和处理后产品流向等信息，保存期限不少于2年。
数量下限 · 「不少于2年」
-/
def check_788e56ce49a4_45 := floorMet 2
theorem rule_788e56ce49a4_45 (actual : Nat) : check_788e56ce49a4_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_788e56ce49a4_45 1, check_788e56ce49a4_45 2, check_788e56ce49a4_45 3) = (false, true, true) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第十二条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；依照法律被剥夺政治权利的人除外。
参加选举村民的年龄计算以正式选举日为截止日期，出生日期以居民身份证记载的日期为准，无居民身份证的以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_7844bf58a150_12 := floorMet 18
theorem rule_7844bf58a150_12 (actual : Nat) : check_7844bf58a150_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_7844bf58a150_12 17, check_7844bf58a150_12 18, check_7844bf58a150_12 19) = (false, true, true) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第二十八条　临时占用林地的单位和个人，应当按照批准的时限、范围和用途使用林地，不得修建永久性建筑物。
临时占用林地期限不得超过两年。大型基础设施建设项目工期确需超过两年的，由临时占用林地的单位提出申请，报原批准机关办理延期手续。
临时占用林地期满后，用地单位或者个人应当恢复林业生产条件。
数量上限 · 「不得超过两年」
-/
def check_ab302f4a14e9_28 := ceilingMet 2
theorem rule_ab302f4a14e9_28 (actual : Nat) : check_ab302f4a14e9_28 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ab302f4a14e9_28 1, check_ab302f4a14e9_28 2, check_ab302f4a14e9_28 3) = (true, true, false) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第三十六条　违反本条例第十八条规定，擅自开垦、蚕食林地的，由县级以上人民政府林业和草原主管部门责令停止违法行为，限期恢复原状，并处非法开垦林地每平方米十元以下的罚款。
罚款上限 · 「十元以下的罚款」
-/
def check_ab302f4a14e9_36 := ceilingMet 1000
theorem rule_ab302f4a14e9_36 (actual : Nat) : check_ab302f4a14e9_36 actual = true ↔ actual - 1000 = 0 :=
  ceiling_excess 1000 actual
example : (check_ab302f4a14e9_36 999, check_ab302f4a14e9_36 1000, check_ab302f4a14e9_36 1001) = (true, true, false) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第三十八条　违反本条例第二十九条规定，造成所占林地及周边林地植被破坏、滑坡、塌陷和水土流失的，责令限期恢复原状，可以处每平方米十元以下的罚款。
罚款上限 · 「十元以下的罚款」
-/
def check_ab302f4a14e9_38 := ceilingMet 1000
theorem rule_ab302f4a14e9_38 (actual : Nat) : check_ab302f4a14e9_38 actual = true ↔ actual - 1000 = 0 :=
  ceiling_excess 1000 actual
example : (check_ab302f4a14e9_38 999, check_ab302f4a14e9_38 1000, check_ab302f4a14e9_38 1001) = (true, true, false) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文
第二十条　地方标准从立项到报送报批材料的期限一般不超过十八个月。确有必要延期的，由起草单位于期限届满三十日前向立项的标准化主管部门提出申请，延期一般不超过六个月。逾期未完成或者因情势变更不需要继续制定地方标准的，由立项的标准化主管部门终止该地方标准项目。
数量上限 · 「不超过十八个月」
-/
def check_ba6f621dd53e_20 := ceilingMet 18
theorem rule_ba6f621dd53e_20 (actual : Nat) : check_ba6f621dd53e_20 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_ba6f621dd53e_20 17, check_ba6f621dd53e_20 18, check_ba6f621dd53e_20 19) = (true, true, false) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文
第三十五条　实行地方标准动态管理制度，对地方标准适时进行复审清理。
省、市（州）人民政府标准化主管部门应当建立地方标准实施信息反馈和评估机制，及时收集和处理标准实施中的问题以及相关技术建议，根据需要对标准实施效果组织评估，并根据反馈和评估情况对其制定的地方标准进行复审，复审周期一般不超过五年。
省、市（州）人民政府标准化主管部门应当会同有关部门在复审周期届满六个月前，组织地方标准复审，但有下列情形之一的，应当及时复审：
（一）法律、法规、规章或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准、地方标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）应当及时复审的其他情形。
地方标准复审结论分为继续有效、修订或者废止。复审结论为修订地方标准的，应当按照制定程序予以修订。复审结论为废止地方标准的，应当由省、市（州）人民政府标准化主管部门向社会公告废止。
数量上限 · 「不超过五年」
-/
def check_ba6f621dd53e_35 := ceilingMet 5
theorem rule_ba6f621dd53e_35 (actual : Nat) : check_ba6f621dd53e_35 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_ba6f621dd53e_35 4, check_ba6f621dd53e_35 5, check_ba6f621dd53e_35 6) = (true, true, false) := by decide

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文
第四条　将房屋租借给学校作教室使用的单位和个人，如欲收回该房屋，其交接手续须在新学期开始前的假期内办理完毕。如确因收回房屋而影响学生就读，学校可以延缓归还，但延缓期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_de1b0fa35d92_4 := ceilingMet 1
theorem rule_de1b0fa35d92_4 (actual : Nat) : check_de1b0fa35d92_4 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_de1b0fa35d92_4 0, check_de1b0fa35d92_4 1, check_de1b0fa35d92_4 2) = (true, true, false) := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文
第二十条　放养柞蚕应首先利用旧蚕场。凡有未利用的旧蚕场的地方，不准开辟新柞蚕场。开辟新柞蚕场必须经县林业和草原主管部门或其委托的国营林业局批准。新柞蚕场只准选用坡度在三十度以下和林龄不超过十年的柞树林地（柞树占百分之八十以上）。柞蚕场必须用于养蚕，不准改作它用。连续三年不养蚕的柞蚕场，由林业和草原主管部门收回，实行封山育林。
数量上限 · 「不超过十年」
-/
def check_686679d1da66_20 := ceilingMet 10
theorem rule_686679d1da66_20 (actual : Nat) : check_686679d1da66_20 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_686679d1da66_20 9, check_686679d1da66_20 10, check_686679d1da66_20 11) = (true, true, false) := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文
第四十七条　对违反本条例行为的行政处罚规定如下：
（一）对违反第十九条、第二十条、第二十一条规定，擅自砍伐林木的，以立木材积计算不足二立方米或者幼树不足五十株的，责令补种砍伐株数五倍的树木，并处砍伐林木价值二倍至三倍的罚款;以立木材积计算二立方米以上或者幼树五十株以上的，责令补种砍伐株数五倍的树木，并处砍伐林木价值三倍至五倍的罚款。
（二）对违反第二十五条第二款规定，在森林防火期内，在林区野外吸烟、用火的，处十元至二十元的罚款；对违反规定在林区野外吸烟、用火引起山火，达到荒火或者森林火警程度的，责令其赔偿经济损失，并处二十元至五十元的罚款；烧毁面积达到森林火灾程度的，责令其限期补种树木，赔偿经济损失，并处五十元至五百元的罚款。
（三）对违反第二十六条规定的主要责任者，依法给予处分。
（四）对违反第二十八条规定的，按植物检疫的有关法律和规定处罚。
（五）对违反第二十九条、第三十一条规定，随意砍树、毁林的，依法赔偿损失，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款；在幼林地和特种用途林内砍柴、放牧致使森林、林木受到毁坏的，依法赔偿损失，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木；拒不补种树木或者补种不符合国家有关规定的，由林业主管部门代为补种，所需费用由违法者支付。
（六）对违反第二十九条第二款规定，擅自移动或者损坏林业标志的，责令赔偿经济损失，并处五元以内的罚款。
（七）对违反第三十条规定的，按有关自然保护区的法律和规定处罚。
（八）对违反第三十一条规定，乱采乱挖国家重点保护野生植物的，没收所采集的野生植物和违法所得，可以并处违法所得十倍以下的罚款；有采集证的，并可以吊销采集证。
（九）对违反第三十五条规定，在规定的期限内未完成造林任务的，按用地面积每公顷七十五元至一百二十元核收荒芜费，并收回自留山。
（十）对违反第三十六条规定，长期荒芜闲置宜林地的主要责任者，依法给予处分。
（十一）对违反第四十二条规定，在规定的期限内未完成更新造林任务的，每公顷核收一百五十元至三百元林木补植费。
（十二）对涂改、伪造或者倒卖林木采伐许可证、木材运输证件的，没收违法买卖的证件和违法所得，并处违法买卖证件的价款一倍以上三倍以下的罚款。
伪造检木号印、林权证件的，比照前款的规定处罚。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_686679d1da66_47 := scaledBand 1 5
theorem rule_686679d1da66_47 (base paid : Nat) :
    check_686679d1da66_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_686679d1da66_47 101 100, check_686679d1da66_47 101 101, check_686679d1da66_47 101 505, check_686679d1da66_47 101 506, check_686679d1da66_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文
第十一条　迁移气象台站的，应当按照国务院气象主管机构的规定，在新址与旧址之间进行至少一年的对比观测。新址经批准正式投入使用后，方可改变旧址用途。
迁移和拆迁重建气象台站的费用由建设单位承担。
数量下限 · 「至少一年」
-/
def check_9f629c603d43_11 := floorMet 1
theorem rule_9f629c603d43_11 (actual : Nat) : check_9f629c603d43_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9f629c603d43_11 0, check_9f629c603d43_11 1, check_9f629c603d43_11 2) = (false, true, true) := by decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第二十三条　经国务院气象主管机构或者省气象主管机构批准迁移的气象台站，应当按照国务院气象主管机构的规定，在新、旧站址之间进行至少一年的对比观测，对比观测的开始时间为1月1日。
新站址经批准和决定迁移的气象主管机构验收合格，正式投入使用前，旧站址气象设施和气象探测环境依法受到保护，任何单位和个人不得对其影响、破坏或者改变其用途。旧站址的观测记录必须持续到12月31日，新站址启用时间为1月1日。
数量下限 · 「至少一年」
-/
def check_0821c50c221d_23 := floorMet 1
theorem rule_0821c50c221d_23 (actual : Nat) : check_0821c50c221d_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0821c50c221d_23 0, check_0821c50c221d_23 1, check_0821c50c221d_23 2) = (false, true, true) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十六条　违反本条例规定，在水土流失重点预防区和重点治理区铲草皮、挖树兜的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以对个人处一万元以下的罚款，对单位处五万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_090c60e210c8_56 := scaledBand 1 5
theorem rule_090c60e210c8_56 (base paid : Nat) :
    check_090c60e210c8_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_090c60e210c8_56 101 100, check_090c60e210c8_56 101 101, check_090c60e210c8_56 101 505, check_090c60e210c8_56 101 506, check_090c60e210c8_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文
第二十九条　违反本条例规定，侵占、毁坏水文监测设施或者未经批准擅自移动、擅自使用水文监测设施的，责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处五万元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下罚款」
-/
def check_fdf66984b7a3_29 := ceilingMet 5000000
theorem rule_fdf66984b7a3_29 (actual : Nat) : check_fdf66984b7a3_29 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_fdf66984b7a3_29 4999999, check_fdf66984b7a3_29 5000000, check_fdf66984b7a3_29 5000001) = (true, true, false) := by decide

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文
第三十条　违反本条例第二十五条第三款规定，在水文监测环境保护范围内从事违法活动的，责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一万元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下罚款」
-/
def check_fdf66984b7a3_30 := ceilingMet 1000000
theorem rule_fdf66984b7a3_30 (actual : Nat) : check_fdf66984b7a3_30 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_fdf66984b7a3_30 999999, check_fdf66984b7a3_30 1000000, check_fdf66984b7a3_30 1000001) = (true, true, false) := by decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文
第十一条　水能资源开发利用权实行有偿出让制度。有偿出让水能资源开发利用权的年限不得超过50年。
数量上限 · 「不得超过50年」
-/
def check_a85a2dc4d327_11 := ceilingMet 50
theorem rule_a85a2dc4d327_11 (actual : Nat) : check_a85a2dc4d327_11 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_a85a2dc4d327_11 49, check_a85a2dc4d327_11 50, check_a85a2dc4d327_11 51) = (true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十六条　违反本条例第四十一条规定，不按照要求悬挂河道采砂许可证的，由县级以上人民政府水行政主管部门责令其悬挂，拒不悬挂的，可以处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_01dab53e3469_56 := ceilingMet 3000000
theorem rule_01dab53e3469_56 (actual : Nat) : check_01dab53e3469_56 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_01dab53e3469_56 2999999, check_01dab53e3469_56 3000000, check_01dab53e3469_56 3000001) = (true, true, false) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文
第九条　县级以上人民政府测绘地理信息主管部门负责组织实施本行政区域内的基础测绘项目，基础测绘成果按照下列规定定期更新：
（一）全省统一布设的平面控制网、高程控制网和空间定位
网复测改造周期不超过10年；其他省级基础测绘成果更新周期不超过3年；
（二）市、州和县级基础测绘成果更新周期不超过2年，其中城市建成区基础测绘成果更新周期不超过1年，行政区划、道路等核心要素应当及时更新;
（三）基础地理信息应当及时补充现势性资料。
数量上限 · 「不超过10年」
-/
def check_6d08c8f9923f_9 := ceilingMet 10
theorem rule_6d08c8f9923f_9 (actual : Nat) : check_6d08c8f9923f_9 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_6d08c8f9923f_9 9, check_6d08c8f9923f_9 10, check_6d08c8f9923f_9 11) = (true, true, false) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第六十六条　违反本条例第三十二条规定，市场开办者未审查入场经营者主体资格，对损害消费者合法权益的违法行为不制止、不报告的，由市场监督管理部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下的罚款，没有违法所得或者违法所得无法计算的，处十万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e9cd50e8c94a_66 := scaledBand 1 5
theorem rule_e9cd50e8c94a_66 (base paid : Nat) :
    check_e9cd50e8c94a_66 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e9cd50e8c94a_66 101 100, check_e9cd50e8c94a_66 101 101, check_e9cd50e8c94a_66 101 505, check_e9cd50e8c94a_66 101 506, check_e9cd50e8c94a_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第十三条　消防安全重点单位除应当履行消防法第十七条和本条例第十二条规定的职责外，还应当履行下列消防安全责任：
（一）落实职工岗位消防安全责任，定期开展防火检查；
（二）将每日防火巡查记录存档，期限不得少于一年；
（三）立即消除巡查、检查发现的火灾隐患，确实不能立即消除的，应当制定整改方案，明确整改时限和措施；
（四）按规定组织开展消防安全教育培训和消防演练，提高职工火场自救和组织引导人员疏散的基本技能。
数量下限 · 「不得少于一年」
-/
def check_25a3e998ed82_13 := floorMet 1
theorem rule_25a3e998ed82_13 (actual : Nat) : check_25a3e998ed82_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_25a3e998ed82_13 0, check_25a3e998ed82_13 1, check_25a3e998ed82_13 2) = (false, true, true) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第十六条　使用管道供应燃气的经营企业在经营中应当遵守下列规定：
（一）保证正常、稳定、持续供气，因维修燃气设施确需停止供气时，应当提前二十四小时公告停止供气和恢复供气的区域与时间；
（二）燃气热值、嗅味、压力等指标符合国家规定的标准；
（三）按法定计量单位计量，并公开价格；
（四）制定和公示服务标准；
（五）不得拒绝向符合供气和用气条件的用户提供气源；
（六）依照有关规定对燃气设施进行安全检查，并建立健全用户档案；
（七）设置咨询、抢修、抢险公开电话，并设专人二十四小时值班。
提前量 · 「提前二十四小时」
-/
def check_9211ee88d043_16 := leadDifference 24
theorem rule_9211ee88d043_16 (actual : Nat) : check_9211ee88d043_16 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_9211ee88d043_16 23, check_9211ee88d043_16 24, check_9211ee88d043_16 25) = (-1, 0, 1) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第十四条　已投入使用但尚未划分物业管理区域，或者需要调整物业管理区域的，物业所在地的县（市、区）人民政府物业主管部门应当会同街道办事处、乡镇人民政府，在征求业主意见后予以划分或者调整，并在相应区域内显著位置进行不少于七日的公告。
数量下限 · 「不少于七日」
-/
def check_98bb4f2a7df6_14 := floorMet 7
theorem rule_98bb4f2a7df6_14 (actual : Nat) : check_98bb4f2a7df6_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_98bb4f2a7df6_14 6, check_98bb4f2a7df6_14 7, check_98bb4f2a7df6_14 8) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十八条　首次业主大会会议筹备组履行下列职责：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）制定召开首次业主大会会议方案，确定首次业主大会会议召开的时间、地点、形式和内容；
（三）拟定业主大会议事规则草案和管理规约草案；
（四）确定首次业主大会会议表决规则；
（五）制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款内容所涉相关事项，应当在首次业主大会会议召开十五日前，以书面形式在物业管理区域内显著位置进行不少于七日的公示。业主对公示内容有异议的，筹备组应当记录并作出答复。
数量下限 · 「不少于七日」
-/
def check_98bb4f2a7df6_28 := floorMet 7
theorem rule_98bb4f2a7df6_28 (actual : Nat) : check_98bb4f2a7df6_28 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_98bb4f2a7df6_28 6, check_98bb4f2a7df6_28 7, check_98bb4f2a7df6_28 8) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第四十五条　业主委员会成员按照业主委员会成员候选人得票多少当选，所得票数相等的，抽签确定人选。
业主大会在选举业主委员会成员的同时，可以按照第三十一条第一款和第三款规定选举出业主委员会候补成员，候补成员人数按照不超过业主委员会成员人数确定。候补成员可以列席业主委员会会议，不具有表决权。在个别业主委员会成员资格终止时，经业主委员会决定，从候补成员中按照得票排名顺序依次递补，并在物业管理区域内显著位置进行不少于七日的公告。
数量下限 · 「不少于七日」
-/
def check_98bb4f2a7df6_45 := floorMet 7
theorem rule_98bb4f2a7df6_45 (actual : Nat) : check_98bb4f2a7df6_45 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_98bb4f2a7df6_45 6, check_98bb4f2a7df6_45 7, check_98bb4f2a7df6_45 8) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十六条　物业管理委员会由物业所在地的街道办事处、乡镇人民政府组织社区党组织、居（村）民委员会代表，业主代表等七人以上单数组成。其中业主代表应当不少于物业管理委员会成员人数的二分之一，由街道办事处、乡镇人民政府通过听取业主意见、召开座谈会等方式，在自愿参加的业主中确定。业主代表适用本条例第四十三条关于业主委员会成员候选人条件的规定。
物业管理委员会主任由社区党组织、居（村）民委员会代表担任；副主任由社区党组织、居（村）民委员会指定一名业主代表担任。物业管理委员会成员名单应当在物业管理区域内显著位置进行不少于七日的公告。
数量下限 · 「不少于七日」
-/
def check_98bb4f2a7df6_56 := floorMet 7
theorem rule_98bb4f2a7df6_56 (actual : Nat) : check_98bb4f2a7df6_56 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_98bb4f2a7df6_56 6, check_98bb4f2a7df6_56 7, check_98bb4f2a7df6_56 8) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十八条　物业管理委员会的任期一般不超过三年。任期届满仍未推动成立业主大会并选举产生业主委员会的，由物业所在地的街道办事处、乡镇人民政府重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_98bb4f2a7df6_58 := ceilingMet 3
theorem rule_98bb4f2a7df6_58 (actual : Nat) : check_98bb4f2a7df6_58 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_98bb4f2a7df6_58 2, check_98bb4f2a7df6_58 3, check_98bb4f2a7df6_58 4) = (true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第九十三条　物业管理区域内规划用于停放汽车的车位、车库的归属，由当事人通过出售、附赠或者出租等方式约定，并应当首先满足本物业管理区域内业主的需要。
在满足本物业管理区域内业主的购买和承租需要后，还有剩余规划车位、车库的，应当将剩余规划车位、车库的数量、位置等信息在物业管理区域内显著位置进行不少于七日的公告，公告期满后可以出租给本物业管理区域外的其他使用人，每次租赁期限不得超过一年。
数量下限 · 「不少于七日」
-/
def check_98bb4f2a7df6_93 := floorMet 7
theorem rule_98bb4f2a7df6_93 (actual : Nat) : check_98bb4f2a7df6_93 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_98bb4f2a7df6_93 6, check_98bb4f2a7df6_93 7, check_98bb4f2a7df6_93 8) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第九十四条　建设单位、物业服务企业或者其他管理人等利用业主共有部分产生的收入，在扣除合理成本之后，属于业主共有。属于业主共有的经营收益，应当按照业主大会决定或者业主共同决定使用，可以用于补充专项维修资金，也可以用于业主大会和业主委员会工作经费、业主委员会成员工作津贴或者物业管理等方面的其他需要。
任何单位和个人不得挪用、侵占属于业主共有的经营收益。经营收益由建设单位、物业服务企业或者其他管理人等代管的，应当单独列账，接受业主、业主委员会的监督。由业主委员会自行管理的，应当接受业主、居（村）民委员会的监督。
利用业主共有部分进行经营以及经营收益的分配与使用情况，应当向业主公开，且每年不得少于一次。
数量下限 · 「不得少于一次」
-/
def check_98bb4f2a7df6_94 := floorMet 1
theorem rule_98bb4f2a7df6_94 (actual : Nat) : check_98bb4f2a7df6_94 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_98bb4f2a7df6_94 0, check_98bb4f2a7df6_94 1, check_98bb4f2a7df6_94 2) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零三条　县级以上人民政府相关部门按照各自职责，负责物业管理区域内的下列工作，依法处理违法违规行为：
（一）建设部门负责建设工程竣工验收备案，监督建设单位履行建筑工程质量保修责任，监督检查房屋装饰装修活动；
（二）城乡规划部门负责监督检查建设活动，开展定期巡查和重点巡查，认定违法建筑、违法建设行为，城市管理综合执法部门负责查处；
（三）市场监督管理部门负责监督检查无照经营活动，检查价格公示、违规收费活动，监督管理电梯等特种设备安全；
（四）公安机关负责监督检查治安、技防、保安服务等活动；
（五）应急管理部门负责监督管理消防工作，消防救援机构负责实施；
（六）人防部门负责监督检查人防工程维护管理；
（七）城市绿化部门负责查处侵占、毁坏公共绿地、树木和绿化设施的行为；
（八）其他部门按照各自职责，依法进行监督管理。
街道办事处、乡镇人民政府应当组织居（村）民委员会、物业服务人对物业管理区域进行定期巡查。发现违法违规行为的，应当及时劝阻、制止；劝阻、制止无效的，应当及时报告相关部门。定期巡查每年不得少于一次。
相关部门应当建立违法违规行为投诉和举报处理制度，并在物业管理区域内显著位置公布联系单位、投诉和举报电话。相关部门应当自收到投诉、举报之日起，按照规定时限进行调查、处理，并将调查、处理结果答复投诉人、举报人。
已实行城市管理综合执法体制改革，对相关部门职责分工另有规定的，从其规定。
数量下限 · 「不得少于一次」
-/
def check_98bb4f2a7df6_103 := floorMet 1
theorem rule_98bb4f2a7df6_103 (actual : Nat) : check_98bb4f2a7df6_103 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_98bb4f2a7df6_103 0, check_98bb4f2a7df6_103 1, check_98bb4f2a7df6_103 2) = (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十条　违反本条例第六十三条规定，住宅物业的建设单位未通过招投标的方式选聘前期物业服务人，或者未经批准擅自采用协议方式选聘前期物业服务人的，由县级以上人民政府物业主管部门责令限期改正，给予警告，可以处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_98bb4f2a7df6_110 := ceilingMet 10000000
theorem rule_98bb4f2a7df6_110 (actual : Nat) : check_98bb4f2a7df6_110 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_98bb4f2a7df6_110 9999999, check_98bb4f2a7df6_110 10000000, check_98bb4f2a7df6_110 10000001) = (true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百二十二条　违反本条例第九十四条第二款规定，挪用、侵占属于业主共有的经营收益的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期退还，处挪用、侵占金额一倍以上两倍以下的罚款。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_98bb4f2a7df6_122 := scaledBand 1 2
theorem rule_98bb4f2a7df6_122 (base paid : Nat) :
    check_98bb4f2a7df6_122 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_98bb4f2a7df6_122 101 100, check_98bb4f2a7df6_122 101 101, check_98bb4f2a7df6_122 101 202, check_98bb4f2a7df6_122 101 203, check_98bb4f2a7df6_122 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第四十条　违反本条例第十七条第一款、第十八条第一款、第十九条第一款规定，危害发电设施、变电设施和电力线路设施的，由电力管理部门责令改正；拒不改正的，处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_d70b7ebaa6e2_40 := ceilingMet 1000000
theorem rule_d70b7ebaa6e2_40 (actual : Nat) : check_d70b7ebaa6e2_40 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_d70b7ebaa6e2_40 999999, check_d70b7ebaa6e2_40 1000000, check_d70b7ebaa6e2_40 1000001) = (true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第十九条　畜禽屠宰厂应当建立畜禽进厂查验登记制度，查验动物检疫合格证明、畜禽标识、健康状态，如实记录查验结果，并保存相关凭证。记录、凭证保存期限不得少于二年。
没有动物检疫合格证明或者动物检疫合格证明与畜禽不符的，不得进厂屠宰。
数量下限 · 「不得少于二年」
-/
def check_4345d502c9a6_19 := floorMet 2
theorem rule_4345d502c9a6_19 (actual : Nat) : check_4345d502c9a6_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4345d502c9a6_19 1, check_4345d502c9a6_19 2, check_4345d502c9a6_19 3) = (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第二十二条　畜禽屠宰厂应当建立严格的肉品品质检验管理制度，按照国家和省规定的检验规程和标准开展肉品品质检验，并与畜禽屠宰同步进行，如实记录检验结果，记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_4345d502c9a6_22 := floorMet 2
theorem rule_4345d502c9a6_22 (actual : Nat) : check_4345d502c9a6_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4345d502c9a6_22 1, check_4345d502c9a6_22 2, check_4345d502c9a6_22 3) = (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第二十五条　畜禽屠宰厂应当建立畜禽产品出厂记录制度，如实记录出厂畜禽产品的名称、规格、数量、检疫证明号、肉品品质检验合格证号、屠宰日期、出厂日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_4345d502c9a6_25 := floorMet 2
theorem rule_4345d502c9a6_25 (actual : Nat) : check_4345d502c9a6_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4345d502c9a6_25 1, check_4345d502c9a6_25 2, check_4345d502c9a6_25 3) = (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第二十六条　畜禽产品未经检验、检疫或者经检验、检疫不合格的，不得出厂销售。
经检验、检疫不合格的畜禽产品，按照国家有关规定进行无害化处理并如实记录处理情况，处理记录资料保存期限不得少于二年。
各级人民政府应当按照规定对无害化处理的费用和损失给予补助。
数量下限 · 「不得少于二年」
-/
def check_4345d502c9a6_26 := floorMet 2
theorem rule_4345d502c9a6_26 (actual : Nat) : check_4345d502c9a6_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4345d502c9a6_26 1, check_4345d502c9a6_26 2, check_4345d502c9a6_26 3) = (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第二十七条　畜禽屠宰厂发现其生产的畜禽产品不符合食品安全标准、有证据证明可能危害人体健康、染疫或者疑似染疫的，应当立即停止屠宰，通知销售者，召回已经销售的畜禽产品，并报告畜禽屠宰主管部门。
畜禽屠宰厂应当对召回的畜禽产品采取无害化处理等措施，防止其再次流入市场。
召回及处理情况应当如实记录，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_4345d502c9a6_27 := floorMet 2
theorem rule_4345d502c9a6_27 (actual : Nat) : check_4345d502c9a6_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4345d502c9a6_27 1, check_4345d502c9a6_27 2, check_4345d502c9a6_27 3) = (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十二条　违反本条例第三条规定，未经定点或者许可从事畜禽屠宰活动的，由县级以上人民政府畜禽屠宰主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得，货值金额不足一万元的，并处以五万元以上十万元以下的罚款；货值金额一万元以上的，并处以货值金额十倍以上二十倍以下的罚款。
违反本条例第十三条第二款规定，冒用或者使用伪造畜禽屠宰证书的，依照前款规定处罚；畜禽屠宰厂出借、转让畜禽屠宰证书的，由发证机关吊销畜禽屠宰证书，有违法所得的由县级以上人民政府畜禽屠宰主管部门没收违法所得，并处以五万元以上十万元以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_4345d502c9a6_42 := scaledBand 10 20
theorem rule_4345d502c9a6_42 (base paid : Nat) :
    check_4345d502c9a6_42 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_4345d502c9a6_42 101 1009, check_4345d502c9a6_42 101 1010, check_4345d502c9a6_42 101 2020, check_4345d502c9a6_42 101 2021, check_4345d502c9a6_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十六条　违反本条例第二十条第四项规定，畜禽屠宰厂屠宰注水或者注入其他物质的畜禽的，由县级以上人民政府畜禽屠宰主管部门责令停业整顿，没收注水或者注入其他物质的畜禽、畜禽产品和违法所得；货值金额不足一万元的，并处以五万元以上十万元以下的罚款；货值金额一万元以上的，并处以货值金额十倍以上二十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处以五万元以上十万元以下的罚款；情节严重的，由发证机关吊销其畜禽屠宰证书。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_4345d502c9a6_46 := scaledBand 10 20
theorem rule_4345d502c9a6_46 (base paid : Nat) :
    check_4345d502c9a6_46 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_4345d502c9a6_46 101 1009, check_4345d502c9a6_46 101 1010, check_4345d502c9a6_46 101 2020, check_4345d502c9a6_46 101 2021, check_4345d502c9a6_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十九条　违反本条例第二十八条规定，畜禽屠宰厂、其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府畜禽屠宰主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处以五万元以上十万元以下的罚款；货值金额一万元以上的，并处以货值金额十倍以上二十倍以下的罚款；对畜禽屠宰厂或者其他单位的直接负责的主管人员和其他直接责任人员处以五万元以上十万元以下的罚款。
畜禽屠宰厂对畜禽、畜禽产品注水或者注入其他物质的，除依照前款的规定处罚外，还应当由县级以上人民政府畜禽屠宰主管部门责令停业整顿；情节严重的，由发证机关吊销其畜禽屠宰证书。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_4345d502c9a6_49 := scaledBand 10 20
theorem rule_4345d502c9a6_49 (base paid : Nat) :
    check_4345d502c9a6_49 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_4345d502c9a6_49 101 1009, check_4345d502c9a6_49 101 1010, check_4345d502c9a6_49 101 2020, check_4345d502c9a6_49 101 2021, check_4345d502c9a6_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文
第八条　下列矿产资源储量由评审机构评审:
（一）申请采矿权所依据的矿产资源储量；
（二）转让探矿权、采矿权所依据的矿产资源储量；
（三）以发行证券等方式筹资、融资的矿产资源勘查、开发项目所依据的矿产资源储量；
（四）矿山停办或闭坑时提交的尚未采尽的和准备注销的矿产资源储量；
（五）矿区内因生产性勘探或其他原因引起重大变化的矿产资源储量。
前款规定外的矿产资源储量的评审，由取得相应资格的专家评审，评审专家不得少于3人。
数量下限 · 「不得少于3人」
-/
def check_958672ca2485_8 := floorMet 3
theorem rule_958672ca2485_8 (actual : Nat) : check_958672ca2485_8 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_958672ca2485_8 2, check_958672ca2485_8 3, check_958672ca2485_8 4) = (false, true, true) := by decide

end LocalLaw.Supplement
