import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第二十七条　供热企业应当连续、稳定供热，不得擅自中断或者停止供热。
供热企业进行年度供热设施检修，应当避开采暖供热期，并提前十五日通知相关用户。
在采暖供热期内，因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日通知用户；因突发事故不能正常供热的，供热企业应当立即组织抢修，通知受影响区域的用户，并向供热主管部门报告。
提前量 · 「提前十五日」
-/
def check_4e48627bf47d_27 := leadDifference 15
theorem rule_4e48627bf47d_27 (actual : Nat) : check_4e48627bf47d_27 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_4e48627bf47d_27 14, check_4e48627bf47d_27 15, check_4e48627bf47d_27 16) = (-1, 0, 1) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文
第二十一条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8cc1596624e5_21 := moreThanHalf
theorem rule_8cc1596624e5_21 (total yes : Nat) :
    check_8cc1596624e5_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8cc1596624e5_21 6 3, check_8cc1596624e5_21 6 4, check_8cc1596624e5_21 5 3, check_8cc1596624e5_21 5 6, check_8cc1596624e5_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文
第三十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8cc1596624e5_38 := moreThanHalf
theorem rule_8cc1596624e5_38 (total yes : Nat) :
    check_8cc1596624e5_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8cc1596624e5_38 6 3, check_8cc1596624e5_38 6 4, check_8cc1596624e5_38 5 3, check_8cc1596624e5_38 5 6, check_8cc1596624e5_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文
第四十六条　地方性法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8cc1596624e5_46 := moreThanHalf
theorem rule_8cc1596624e5_46 (total yes : Nat) :
    check_8cc1596624e5_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8cc1596624e5_46 6 3, check_8cc1596624e5_46 6 4, check_8cc1596624e5_46 5 3, check_8cc1596624e5_46 5 6, check_8cc1596624e5_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文
第十六条　贮存危险废物应当采取符合国家生态环境保护标准的防护措施，并加强贮存期间的环境风险管理。禁止将危险废物混入非危险废物中贮存。
危险废物产生单位对贮存的危险废物应当及时处置，防止污染环境，消除安全隐患。
从事收集、贮存、利用、处置危险废物经营活动的单位，贮存危险废物不得超过一年；确需延长期限的，应当报经市人民政府生态环境主管部门批准；法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_3bbf19720111_16 := ceilingMet 1
theorem rule_3bbf19720111_16 (actual : Nat) : check_3bbf19720111_16 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3bbf19720111_16 0, check_3bbf19720111_16 1, check_3bbf19720111_16 2) = (true, true, false) := by decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文
第十条　网格应当配备网格员。网格员的配备由乡镇人民政府、街道办事处按照有关规定，结合本辖区网格化服务管理的需要确定。
每个网格配备专职网格员不少于一名，但是农村社区、行政村网格暂时不具备配备专职网格员条件的，可以配备兼职网格员。
城市社区网格根据工作需要，可以另行配备兼职网格员。
数量下限 · 「不少于一名」
-/
def check_2e5a840703cc_10 := floorMet 1
theorem rule_2e5a840703cc_10 (actual : Nat) : check_2e5a840703cc_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2e5a840703cc_10 0, check_2e5a840703cc_10 1, check_2e5a840703cc_10 2) = (false, true, true) := by decide

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文
第十条　乡镇人民政府、街道办事处应当通过政府购买服务、组织志愿服务等方式，或者委托居民委员会、村民委员会，对本辖区居家照护的失能老年人进行定期巡访，提供精神慰藉、心理咨询、心理辅导等关爱服务。定期巡访每月不少于一次。
特困失能老年人自愿选择居家照护，由政府承担基本生活费和照料护理费的，乡镇人民政府、街道办事处应当定期开展家庭照护质量评价，听取失能老年人对家庭照护的意见，可以根据实际情况及时调整照护方式。家庭照护质量评价每年至少开展一次。
数量下限 · 「不少于一次」
-/
def check_ce119d5a9910_10 := floorMet 1
theorem rule_ce119d5a9910_10 (actual : Nat) : check_ce119d5a9910_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ce119d5a9910_10 0, check_ce119d5a9910_10 1, check_ce119d5a9910_10 2) = (false, true, true) := by decide

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文
第二十九条　县（市、区）人民政府民政部门应当对辖区内照护服务机构的服务安全和服务质量每年进行不少于两次的现场检查。
数量下限 · 「不少于两次」
-/
def check_ce119d5a9910_29 := floorMet 2
theorem rule_ce119d5a9910_29 (actual : Nat) : check_ce119d5a9910_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ce119d5a9910_29 1, check_ce119d5a9910_29 2, check_ce119d5a9910_29 3) = (false, true, true) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第九条　编制专项规划，应当采取论证会、座谈会、听证会等形式，广泛听取人大代表、政协委员、各有关部门、广告业行业协会、专家和相关不同利益群体的意见，并向社会公众公开征求意见。征求意见的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_6686af0e959d_9 := floorMet 30
theorem rule_6686af0e959d_9 (actual : Nat) : check_6686af0e959d_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6686af0e959d_9 29, check_6686af0e959d_9 30, check_6686af0e959d_9 31) = (false, true, true) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第二十条　大型户外广告设施中的电子显示屏许可期限最长不得超过五年，其他大型户外广告设施许可期限最长不得超过三年。许可期限届满申请延续的，应当在许可期限届满三十日前向原审批机关提出申请。经批准延续的，一次延续不超过三年。设置人提出延续申请的，审批机关应当在许可期限届满前作出是否准予延续的决定；逾期未作出决定的，视为准予延续。法律、法规另有规定的，依照其规定。
临时大型户外广告设施许可期限应当与活动期限一致，但最长不得超过三十日。
数量上限 · 「最长不得超过五年」
-/
def check_6686af0e959d_20 := ceilingMet 5
theorem rule_6686af0e959d_20 (actual : Nat) : check_6686af0e959d_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6686af0e959d_20 4, check_6686af0e959d_20 5, check_6686af0e959d_20 6) = (true, true, false) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文
第十五条　市、县（市、区）消防救援部门应当按照国家、省有关规定，将发生火灾可能性较大以及发生火灾可能造成重大人身伤亡或者财产损失的单位，确定为消防安全重点单位。消防安全重点单位应当依法报同级人民政府备案。
消防安全重点单位除应当履行本条例第十四条规定的职责外，还应当履行下列消防安全职责：
（一）确定消防安全管理人，落实岗位消防安全责任；
（二）建立消防档案，将每日防火巡查记录存档，保存期限不少于一年；
（三）对员工进行岗前消防安全培训，每年至少开展一次消防安全培训，每半年至少组织一次消防演练；
（四）依照法律、法规应当履行的其他消防安全职责。
消防安全重点单位的消防安全责任人、消防安全管理人应当依法向当地消防救援部门备案；人员发生变更的，应当及时书面报告当地消防救援部门。
市、县（市、区）消防救援部门应当建立消防安全重点单位名录，并根据情况每年进行一次调整。
数量下限 · 「不少于一年」
-/
def check_3c46f8904565_15 := floorMet 1
theorem rule_3c46f8904565_15 (actual : Nat) : check_3c46f8904565_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3c46f8904565_15 0, check_3c46f8904565_15 1, check_3c46f8904565_15 2) = (false, true, true) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文
第二十九条　按照国家消防技术标准设有消防控制室的单位，应当实行消防控制室二十四小时值守制度，值守人员不得少于两人。值守人员应当持相应等级的消防行业特有工种职业资格证书上岗，并做好消防控制室的火警、故障记录和值守记录。
数量下限 · 「不得少于两人」
-/
def check_3c46f8904565_29 := floorMet 2
theorem rule_3c46f8904565_29 (actual : Nat) : check_3c46f8904565_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3c46f8904565_29 1, check_3c46f8904565_29 2, check_3c46f8904565_29 3) = (false, true, true) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十四条　业主委员会委员、候补委员实行任期制，每届任期不超过五年，可以连选连任。
业主委员会到期未进行换届的，街道办事处、乡镇人民政府应当督促其限期组织换届选举；逾期仍不组织的，由街道办事处、乡镇人民政府组织换届选举工作，原业主委员会不再履行职责。
数量上限 · 「不超过五年」
-/
def check_1d5ed61d42c6_24 := ceilingMet 5
theorem rule_1d5ed61d42c6_24 (actual : Nat) : check_1d5ed61d42c6_24 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_1d5ed61d42c6_24 4, check_1d5ed61d42c6_24 5, check_1d5ed61d42c6_24 6) = (true, true, false) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第五十一条　利用物业服务区域内业主共有部分设置广告、进行租赁或者从事其他经营活动产生的收益，在扣除合理成本之后，属于业主共有。业主共有收益资金的处分由业主共同决定。
物业服务人代为收取、保管前款规定的收益资金的，不得挪作他用。物业服务人对前款所列各项收益，应当单独列账，独立核算，接受业主委员会的监督。收益资金由业主委员会管理的，应当接受居民委员会、村民委员会的监督。收益资金收支账目应当接受业主监督，每季度在物业服务区域内显著位置公示一次，第四季度应当将本年度收支账目一并公示，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_1d5ed61d42c6_51 := floorMet 30
theorem rule_1d5ed61d42c6_51 (actual : Nat) : check_1d5ed61d42c6_51 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1d5ed61d42c6_51 29, check_1d5ed61d42c6_51 30, check_1d5ed61d42c6_51 31) = (false, true, true) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第三十七条　驾驶机动车从事道路旅客运输的，在二十四小时内累计驾驶时间不得超过八小时，日间连续驾驶机动车不得超过四小时，夜间连续驾驶机动车不得超过二小时。
禁止长途客车和旅游客车凌晨二时至五时运行，按照规定进行接驳运输的车辆除外。
数量上限 · 「不得超过八小时」
-/
def check_c558358b5288_37 := ceilingMet 8
theorem rule_c558358b5288_37 (actual : Nat) : check_c558358b5288_37 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_c558358b5288_37 7, check_c558358b5288_37 8, check_c558358b5288_37 9) = (true, true, false) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第四十六条　未满十二周岁的未成年人乘车，不得安排其乘坐前排座椅。未满四周岁的未成年人乘坐家庭乘用车，应当为其配备并正确使用儿童安全座椅。
未满周岁 · 「未满十二周岁」
-/
def check_c558358b5288_46 := younger 12
theorem rule_c558358b5288_46 (actual : Nat) : check_c558358b5288_46 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_c558358b5288_46 11, check_c558358b5288_46 12, check_c558358b5288_46 13) = (true, false, false) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第七十二条　违反本条例第二十七条第一款规定，未经公安机关交通管理部门同意，擅自进行道路作业的，责令施工单位停止作业，限期整改。
违反本条例第二十八条规定的，由市政工程行政主管部门或者其他有关部门责令限期整改，未按照规定设置标志或者不及时清理现场的，可以处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_c558358b5288_72 := ceilingMet 2000000
theorem rule_c558358b5288_72 (actual : Nat) : check_c558358b5288_72 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_c558358b5288_72 1999999, check_c558358b5288_72 2000000, check_c558358b5288_72 2000001) = (true, true, false) := by decide

end LocalLaw.Supplement
