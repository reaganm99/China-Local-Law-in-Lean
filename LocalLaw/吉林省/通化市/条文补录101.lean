import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文
第三十四条　人参生产经营者应当建立种植、采收、加工、仓储档案和销售台账，档案、台账的保存期限不得少于3年，并依法向相关主管部门报告生产经营情况。
数量下限 · 「不得少于3年」
-/
def check_85df2b7f3237_34 := floorMet 3
theorem rule_85df2b7f3237_34 (actual : Nat) : check_85df2b7f3237_34 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_85df2b7f3237_34 2, check_85df2b7f3237_34 3, check_85df2b7f3237_34 4) = (false, true, true) := by decide

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文
第四条　主任会议讨论决定事项，实行民主集中制的原则，充分发扬民主，集体行使职权。
主任会议决定事项，以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9b4706e3e2e7_4 := moreThanHalf
theorem rule_9b4706e3e2e7_4 (total yes : Nat) :
    check_9b4706e3e2e7_4 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b4706e3e2e7_4 6 3, check_9b4706e3e2e7_4 6 4, check_9b4706e3e2e7_4 5 3, check_9b4706e3e2e7_4 5 6, check_9b4706e3e2e7_4 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文
第六条　主任会议有主任会议全体组成人员的过半数出席，始得召开。
主任会议由常务委员会主任召集并主持。主任可以委托副主任召集并主持会议。
过半数 · 「过半数」
-/
def check_9b4706e3e2e7_6 := moreThanHalf
theorem rule_9b4706e3e2e7_6 (total yes : Nat) :
    check_9b4706e3e2e7_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b4706e3e2e7_6 6 3, check_9b4706e3e2e7_6 6 4, check_9b4706e3e2e7_6 5 3, check_9b4706e3e2e7_6 5 6, check_9b4706e3e2e7_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文
第六条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_f389d2a4726d_6 := moreThanHalf
theorem rule_f389d2a4726d_6 (total yes : Nat) :
    check_f389d2a4726d_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f389d2a4726d_6 6 3, check_f389d2a4726d_6 6 4, check_f389d2a4726d_6 5 3, check_f389d2a4726d_6 5 6, check_f389d2a4726d_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文
第三十六条　表决议案以常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_f389d2a4726d_36 := moreThanHalf
theorem rule_f389d2a4726d_36 (total yes : Nat) :
    check_f389d2a4726d_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f389d2a4726d_36 6 3, check_f389d2a4726d_36 6 4, check_f389d2a4726d_36 5 3, check_f389d2a4726d_36 5 6, check_f389d2a4726d_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
市人民代表大会代表应当出席会议；因病或者其他特殊原因不能出席会议的，应当向会议秘书处书面请假，秘书处应当向主席团报告代表出席会议的情况和缺席原因。未经批准两次不出席市人民代表大会会议的，其代表资格终止。
代表应当勤勉尽责，认真审议各项议案和报告，严格遵守会议纪律。
比例下限 · 「三分之二以上」
-/
def check_cad2e06e1f75_8 := fractionMin 2 3
theorem rule_cad2e06e1f75_8 (total part : Nat) :
    check_cad2e06e1f75_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_cad2e06e1f75_8 3 1, check_cad2e06e1f75_8 3 2, check_cad2e06e1f75_8 3 3, check_cad2e06e1f75_8 0 0, check_cad2e06e1f75_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文
第十四条　市人民代表大会会议由主席团主持。
主席团的决定，以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_cad2e06e1f75_14 := moreThanHalf
theorem rule_cad2e06e1f75_14 (total yes : Nat) :
    check_cad2e06e1f75_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cad2e06e1f75_14 6 3, check_cad2e06e1f75_14 6 4, check_cad2e06e1f75_14 5 3, check_cad2e06e1f75_14 5 6, check_cad2e06e1f75_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文
第二十九条　市人民代表大会代表向市人民代表大会提出的建议、批评和意见，由市人民代表大会人事代表选举委员会交由有关机关、组织研究办理。各承办单位应当及时办理，并将办理情况自交办之日起三个月内，至迟不超过六个月予以答复代表。代表对办理情况仍有意见时，由市人民代表大会人事代表选举委员会交由有关承办单位重新办理和答复。
数量上限 · 「不超过六个月」
-/
def check_cad2e06e1f75_29 := ceilingMet 6
theorem rule_cad2e06e1f75_29 (actual : Nat) : check_cad2e06e1f75_29 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_cad2e06e1f75_29 5, check_cad2e06e1f75_29 6, check_cad2e06e1f75_29 7) = (true, true, false) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文
第三十七条　市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
市人民代表大会常务委员会副主任、市人民政府副市长的候选人数应比应选人数多一人至三人；市人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一；省人民代表大会代表的候选人数应比应选人数多五分之一至二分之一，由市人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
如果提名的市人民代表大会常务委员会副主任、委员、市人民政府副市长的候选人数符合选举办法规定的差额数；提名的省人民代表大会代表的候选人数符合选举法第三十一条规定的差额比例，由主席团提交代表酝酿、讨论后，进行选举。如果提名的市人民代表大会常务委员会副主任、委员、市人民政府副市长的候选人数超过选举办法规定的差额数；提名的省人民代表大会代表的候选人数超过选举法第三十一条规定的最高差额比例，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
选举省人民代表大会代表和换届选举市级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_cad2e06e1f75_37 := floorMet 2
theorem rule_cad2e06e1f75_37 (actual : Nat) : check_cad2e06e1f75_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cad2e06e1f75_37 1, check_cad2e06e1f75_37 2, check_cad2e06e1f75_37 3) = (false, true, true) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文
第五十八条　大会全体会议表决议案，以全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_cad2e06e1f75_58 := moreThanHalf
theorem rule_cad2e06e1f75_58 (total yes : Nat) :
    check_cad2e06e1f75_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cad2e06e1f75_58 6 3, check_cad2e06e1f75_58 6 4, check_cad2e06e1f75_58 5 3, check_cad2e06e1f75_58 5 6, check_cad2e06e1f75_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第十一条　物业管理区域的划分以有利于实施物业管理为原则，综合考虑物业的共用设施设备、建筑物规模、社区布局、业主人数、土地使用权属范围、自然界限等因素确定。
已投入使用但尚未划分物业管理区域，或者需要调整物业管理区域的，县级人民政府物业主管部门应当会同街道办事处、乡镇人民政府，在征求业主意见后予以划分或者调整，并在相应区域内显著位置进行不少于七日的公告。
数量下限 · 「不少于七日」
-/
def check_60b93c32470a_11 := floorMet 7
theorem rule_60b93c32470a_11 (actual : Nat) : check_60b93c32470a_11 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_60b93c32470a_11 6, check_60b93c32470a_11 7, check_60b93c32470a_11 8) = (false, true, true) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第十九条　首次业主大会会议筹备组成员由业主代表，街道办事处、乡镇人民政府代表，社区党组织、辖区公安派出所、居（村）民委员会代表和建设单位代表组成。筹备组成员人数应当为单数，其中业主代表人数不低于筹备组总人数的二分之一。业主代表由物业所在地的街道办事处、乡镇人民政府组织业主推荐后确定。在确定业主代表的同时，可以确定一定数量的候补代表，候补代表人数按照不超过业主代表人数确定。
建设单位未派员参加筹备组的，不影响筹备组的成立。物业服务人应当协助筹备组开展筹备工作。
筹备组成员每人享有一票表决权，作出的决定应当经全体成员过半数同意。筹备组组长由街道办事处、乡镇人民政府指派的代表担任。
过半数 · 「过半数」
-/
def check_60b93c32470a_19 := moreThanHalf
theorem rule_60b93c32470a_19 (total yes : Nat) :
    check_60b93c32470a_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_60b93c32470a_19 6 3, check_60b93c32470a_19 6 4, check_60b93c32470a_19 5 3, check_60b93c32470a_19 5 6, check_60b93c32470a_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第二十九条　业主委员会由五至十一人单数组成。户数一百户以下的住宅小区，业主委员会可以由三人组成。业主委员会每届任期不超过五年，可以连选连任。业主委员会成员具有同等表决权。
鼓励和支持符合条件的社区（村）党组织、居（村）民委员会成员通过法定程序兼任业主委员会成员。
数量上限 · 「不超过五年」
-/
def check_60b93c32470a_29 := ceilingMet 5
theorem rule_60b93c32470a_29 (actual : Nat) : check_60b93c32470a_29 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_60b93c32470a_29 4, check_60b93c32470a_29 5, check_60b93c32470a_29 6) = (true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第三十条　业主委员会成员候选人通过下列方式产生：
（一）社区（村）党组织推荐；
（二）居（村）民委员会推荐；
（三）业主自荐或者联名推荐。
引导和支持业主中的中国共产党党员积极参选业主委员会，通过法定程序担任业主委员会成员。
业主委员会成员候选人名单应当于业主大会召开前，在物业管理区域内显著位置进行不少于七日的公示。
数量下限 · 「不少于七日」
-/
def check_60b93c32470a_30 := floorMet 7
theorem rule_60b93c32470a_30 (actual : Nat) : check_60b93c32470a_30 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_60b93c32470a_30 6, check_60b93c32470a_30 7, check_60b93c32470a_30 8) = (false, true, true) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第六十九条　违反本条例第三十六条第一款、第二款规定，住宅物业的建设单位未通过招投标的方式选聘前期物业服务人，或者未经批准擅自采用协议方式选聘前期物业服务人的，由市、县（市）人民政府物业主管部门责令限期改正，给予警告，可以处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_60b93c32470a_69 := ceilingMet 10000000
theorem rule_60b93c32470a_69 (actual : Nat) : check_60b93c32470a_69 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_60b93c32470a_69 9999999, check_60b93c32470a_69 10000000, check_60b93c32470a_69 10000001) = (true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第七十六条　开发建设单位违反本条例第六十六条规定将房屋交付买受人的，由市、县（市）人民政府物业主管部门责令限期改正；逾期不改正的，处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_60b93c32470a_76 := ceilingMet 3000000
theorem rule_60b93c32470a_76 (actual : Nat) : check_60b93c32470a_76 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_60b93c32470a_76 2999999, check_60b93c32470a_76 3000000, check_60b93c32470a_76 3000001) = (true, true, false) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第三十四条　违反本条例第十八条、第十九条规定携带犬只进入禁入场所的、违反本条例第二十条第一款第一项至第五项、第二十条第二款规定携带犬只出户的，由城市管理行政执法部门责令改正，可以处二百元以下罚款。
违反本条例第二十条第一款第六项规定，未即时清理犬只粪便、呕吐物和梳剪毛发的，由城市管理行政执法部门责令改正，处一百元罚款。
间隔不满一年累计处罚三次的，由城市管理行政执法部门没收犬只，注销养犬登记，三年内不予办理养犬登记。
罚款上限 · 「二百元以下罚款」
-/
def check_d1a1f976935f_34 := ceilingMet 20000
theorem rule_d1a1f976935f_34 (actual : Nat) : check_d1a1f976935f_34 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_d1a1f976935f_34 19999, check_d1a1f976935f_34 20000, check_d1a1f976935f_34 20001) = (true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十四条　违反本条例第十七条第八项规定，由渔政渔港监督管理机构没收渔获物和违法所得；处五万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款上限 · 「五万元以下罚款」
-/
def check_b376b9c9558a_44 := ceilingMet 5000000
theorem rule_b376b9c9558a_44 (actual : Nat) : check_b376b9c9558a_44 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b376b9c9558a_44 4999999, check_b376b9c9558a_44 5000000, check_b376b9c9558a_44 5000001) = (true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第五十三条　违反本条例第二十条第一款第五项规定，由市人民政府农业农村部门责令停止违法行为，限期改正；逾期未改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_b376b9c9558a_53 := ceilingMet 50000
theorem rule_b376b9c9558a_53 (actual : Nat) : check_b376b9c9558a_53 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_b376b9c9558a_53 49999, check_b376b9c9558a_53 50000, check_b376b9c9558a_53 50001) = (true, true, false) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第十三条　房屋征收范围确定并公布后，不得在房屋征收范围内实施新建、扩建、改建房屋和改变房屋用途，以及抢栽抢种等不当增加补偿费用的行为；违反规定实施的，不予补偿。
房屋征收部门应当将前款所列事项书面通知有关部门暂停办理相关手续，书面通知应当载明暂停期限，暂停期限最长不得超过1年。
市、区人民政府应当在暂停期限内作出房屋征收决定，未按期作出的，暂停期限届满后，暂停事项自动解除。
数量上限 · 「最长不得超过1年」
-/
def check_bd5c2bb2fe08_13 := ceilingMet 1
theorem rule_bd5c2bb2fe08_13 (actual : Nat) : check_bd5c2bb2fe08_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bd5c2bb2fe08_13 0, check_bd5c2bb2fe08_13 1, check_bd5c2bb2fe08_13 2) = (true, true, false) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第十五条　房屋征收部门拟定征收补偿方案，报送同级人民政府。
市、区人民政府应当组织住房和城乡建设、发展和改革、财政、自然资源、市场监督管理、税务等有关部门对征收补偿方案的合法性、可行性进行论证并予以公布，征求公众意见。征求意见期限不得少于30日。
征收补偿方案应当包括以下主要内容：
（一）房屋征收的目的；
（二）房屋征收范围与实施时间；
（三）征收补偿费用筹集情况；
（四）被征收房屋的基本情况；
（五）房屋征收补偿方式、补偿标准和计算方法，补助、奖励标准和计算方法，产权调换房屋的基本情况和交付时间，停产停业损失补偿标准和计算方法，搬迁期限、过渡方式和过渡期限等；
（六）征收补偿协议的签约期限；
（七）其他需要明确的内容。
数量下限 · 「不得少于30日」
-/
def check_bd5c2bb2fe08_15 := floorMet 30
theorem rule_bd5c2bb2fe08_15 (actual : Nat) : check_bd5c2bb2fe08_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bd5c2bb2fe08_15 29, check_bd5c2bb2fe08_15 30, check_bd5c2bb2fe08_15 31) = (false, true, true) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第二十三条　被征收房屋及用于产权调换房屋的价值，应当由评估机构评估确定。被征收房屋价值评估时点为房屋征收决定公告之日。
被选定的评估机构应当确定至少2名注册房地产估价师负责该房屋征收评估项目，注册房地产估价师确定后无特殊原因不得更换。
注册房地产估价师应当对被征收房屋进行实地查勘，调查被征收房屋状况，拍摄反映被征收房屋内外部状况的照片等影像资料，做好实地查勘记录，并妥善保管。
被征收人应当配合注册房地产估价师对被征收房屋进行实地查勘，提供或者协助搜集被征收房屋价值评估所必需的情况和资料。
房屋征收部门、被征收人和注册房地产估价师应当在实地查勘记录上签字或者盖章确认。被征收人拒绝在实地查勘记录上签字或者盖章的，应当由房屋征收部门、注册房地产估价师和无利害关系的街道（社区）工作人员签字见证，有关情况应当在评估报告中说明。
数量下限 · 「至少2名」
-/
def check_bd5c2bb2fe08_23 := floorMet 2
theorem rule_bd5c2bb2fe08_23 (actual : Nat) : check_bd5c2bb2fe08_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bd5c2bb2fe08_23 1, check_bd5c2bb2fe08_23 2, check_bd5c2bb2fe08_23 3) = (false, true, true) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第三十八条　住宅房屋被征收人选择产权调换，临时安置费按照下列规定执行：
（一）安置多层楼房的过渡期限不超过18个月，安置高层楼房的过渡期限不超过30个月；
（二）临时安置费按照评估机构确定的每月每平方米评估金额和被征收房屋不动产权证书、不动产登记簿记载的建筑面积计算，被征收房屋不足50平方米，按50平方米计算；
（三）需要越冬的，每户每冬季按照评估机构确定的评估结果发放越冬补助费；
（四）过渡期限内的临时安置费按签订补偿协议日期结算，安置多层楼房的结算时间为12个月、安置高层楼房的结算时间为24个月，后6个月在办理安置房屋手续时结算。过渡期限不足半个月按半个月计算，超过半个月但不足1个月按1个月计算。过渡期限内安置房屋的不再支付临时安置费。
因房屋征收部门的责任，超出过渡期限尚未安置房屋的，自逾期之日起，逾期安置费按临时安置费的1.5倍计算。
房屋征收部门提供周转用房的，不向被征收人支付临时安置费。
数量上限 · 「不超过18个月」
-/
def check_bd5c2bb2fe08_38 := ceilingMet 18
theorem rule_bd5c2bb2fe08_38 (actual : Nat) : check_bd5c2bb2fe08_38 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_bd5c2bb2fe08_38 17, check_bd5c2bb2fe08_38 18, check_bd5c2bb2fe08_38 19) = (true, true, false) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1eeca84e8c15_29 := moreThanHalf
theorem rule_1eeca84e8c15_29 (total yes : Nat) :
    check_1eeca84e8c15_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1eeca84e8c15_29 6 3, check_1eeca84e8c15_29 6 4, check_1eeca84e8c15_29 5 3, check_1eeca84e8c15_29 5 6, check_1eeca84e8c15_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第三十条　列入市人民代表大会会议议程的法规案，各代表团和有关的专门委员会的审议意见比较一致的，法制委员会根据本条例第二十五条规定，向主席团提出审议结果报告时，可以提出法规案草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1eeca84e8c15_30 := moreThanHalf
theorem rule_1eeca84e8c15_30 (total yes : Nat) :
    check_1eeca84e8c15_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1eeca84e8c15_30 6 3, check_1eeca84e8c15_30 6 4, check_1eeca84e8c15_30 5 3, check_1eeca84e8c15_30 5 6, check_1eeca84e8c15_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第四十三条　法规案经常务委员会会议第一次审议后，常务委员会工作机构应当将法规草案及时发送市人民代表大会代表、各县（市、区）人民代表大会常务委员会、有关机关和组织、基层立法联系点、专家等征求意见；并通过通化市人民政府网站、《通化日报》等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的情况应当向社会通报。
数量下限 · 「不少于十五日」
-/
def check_1eeca84e8c15_43 := floorMet 15
theorem rule_1eeca84e8c15_43 (actual : Nat) : check_1eeca84e8c15_43 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1eeca84e8c15_43 14, check_1eeca84e8c15_43 15, check_1eeca84e8c15_43 16) = (false, true, true) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第四十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_1eeca84e8c15_46 := moreThanHalf
theorem rule_1eeca84e8c15_46 (total yes : Nat) :
    check_1eeca84e8c15_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1eeca84e8c15_46 6 3, check_1eeca84e8c15_46 6 4, check_1eeca84e8c15_46 5 3, check_1eeca84e8c15_46 5 6, check_1eeca84e8c15_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第五十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
市人民代表大会常务委员会的法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_1eeca84e8c15_58 := moreThanHalf
theorem rule_1eeca84e8c15_58 (total yes : Nat) :
    check_1eeca84e8c15_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1eeca84e8c15_58 6 3, check_1eeca84e8c15_58 6 4, check_1eeca84e8c15_58 5 3, check_1eeca84e8c15_58 5 6, check_1eeca84e8c15_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第四十三条　城乡规划编制单位违反《中华人民共和国城乡规划法》、《吉林省城乡规划条例》及国家、省有关技术规范编制城乡规划的，由城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_b6e1b55a61ba_43 := scaledBand 1 2
theorem rule_b6e1b55a61ba_43 (base paid : Nat) :
    check_b6e1b55a61ba_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_b6e1b55a61ba_43 101 100, check_b6e1b55a61ba_43 101 101, check_b6e1b55a61ba_43 101 202, check_b6e1b55a61ba_43 101 203, check_b6e1b55a61ba_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第五十条　城乡规划主管部门作出限期拆除的决定后，当事人逾期不拆除的，建设工程所在地县级以上人民政府可以责成有关部门采取查封、强制拆除等措施。违法建筑的强制拆除费用由所有人、管理人承担。
对没有单位或者个人主张权属的建设工程，负有查处职责的机关应当查封现场，并通过公共媒体或者在违法建设所在地公告处理决定，公告期限不得少于10日。公告期限届满，仍没有单位或者个人主张其权属的，可以采取强制拆除等措施。
数量下限 · 「不得少于10日」
-/
def check_b6e1b55a61ba_50 := floorMet 10
theorem rule_b6e1b55a61ba_50 (actual : Nat) : check_b6e1b55a61ba_50 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b6e1b55a61ba_50 9, check_b6e1b55a61ba_50 10, check_b6e1b55a61ba_50 11) = (false, true, true) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第四十七条　热经营企业违反本条例第二十二条第二款规定，擅自推迟供热或者提前停止供热的，由市、区城市供热主管部门处以应当供热而未供热期间热费总额二倍以上十倍以下罚款。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_46eb281add11_47 := scaledBand 2 10
theorem rule_46eb281add11_47 (base paid : Nat) :
    check_46eb281add11_47 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_46eb281add11_47 101 201, check_46eb281add11_47 101 202, check_46eb281add11_47 101 1010, check_46eb281add11_47 101 1011, check_46eb281add11_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第十九条　实行排污许可管理的企业事业单位和其他生产经营者应当按照有关规定和监测规范，对所排放的水污染物自行监测，对监测数据的真实性和准确性负责，原始监测记录保存期限不得少于五年。
重点排污单位应当安装水污染物排放自动监测设备，并与生态环境主管部门的监控设备联网，保证监测设备正常运行。
数量下限 · 「不得少于五年」
-/
def check_8f5c0d76b74b_19 := floorMet 5
theorem rule_8f5c0d76b74b_19 (actual : Nat) : check_8f5c0d76b74b_19 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_8f5c0d76b74b_19 4, check_8f5c0d76b74b_19 5, check_8f5c0d76b74b_19 6) = (false, true, true) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第三十七条　违反本条例第二十四条第二款规定，从事畜禽规模养殖未及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物的，由生态环境主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_8f5c0d76b74b_37 := ceilingMet 10000000
theorem rule_8f5c0d76b74b_37 (actual : Nat) : check_8f5c0d76b74b_37 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_8f5c0d76b74b_37 9999999, check_8f5c0d76b74b_37 10000000, check_8f5c0d76b74b_37 10000001) = (true, true, false) := by decide

end LocalLaw.Supplement
