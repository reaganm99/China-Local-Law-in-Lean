import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十七条　业主大会可以决定成立业主代表大会。业主代表大会根据业主大会授权履行职责。
业主代表由业主按幢、单元或者楼层等为单位推选产生，总人数不少于五十人。
业主代表大会议事规则由业主大会制定。
数量下限 · 「不少于五十人」
-/
def check_1a4ffbbdf7ea_17 := floorMet 50
theorem rule_1a4ffbbdf7ea_17 (actual : Nat) : check_1a4ffbbdf7ea_17 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_1a4ffbbdf7ea_17 49, check_1a4ffbbdf7ea_17 50, check_1a4ffbbdf7ea_17 51) = (false, true, true) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第二十八条　新建、改建、扩建的人民防空工程依法出租用于平时利用的，租赁期限不得超过三年，可以连续出租。出租收益应当优先用于人民防空工程的维护管理。
数量上限 · 「不得超过三年」
-/
def check_1a4ffbbdf7ea_28 := ceilingMet 3
theorem rule_1a4ffbbdf7ea_28 (actual : Nat) : check_1a4ffbbdf7ea_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1a4ffbbdf7ea_28 2, check_1a4ffbbdf7ea_28 3, check_1a4ffbbdf7ea_28 4) = (true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第二十三条　违反本条例第十四条规定，有下列行为之一的，由综合行政执法部门责令改正或者限期改正，可以处二百元以下罚款；拒不改正的，没收犬只：
（一）未采取有效措施造成犬只自行出户的；
（二）在小区楼道、楼顶、房顶、绿化带等公共区域以及单位集体宿舍、开放式阳台、城市绿地饲养犬只的；
（三）遗弃、虐待犬只的。
罚款上限 · 「二百元以下罚款」
-/
def check_9afbb6882797_23 := ceilingMet 20000
theorem rule_9afbb6882797_23 (actual : Nat) : check_9afbb6882797_23 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_9afbb6882797_23 19999, check_9afbb6882797_23 20000, check_9afbb6882797_23 20001) = (true, true, false) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文
第二十二条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_75f964af02f9_22 := moreThanHalf
theorem rule_75f964af02f9_22 (total yes : Nat) :
    check_75f964af02f9_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f964af02f9_22 6 3, check_75f964af02f9_22 6 4, check_75f964af02f9_22 5 3, check_75f964af02f9_22 5 6, check_75f964af02f9_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文
第三十五条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当及时将地方性法规草案及其说明通过立法数字化应用等途径发送市人民代表大会代表，各县（市、区）人民代表大会常务委员会，有关机关、组织、基层立法联系点、代表联络站和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明通过中国嘉兴网、嘉兴人大网向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_75f964af02f9_35 := floorMet 20
theorem rule_75f964af02f9_35 (actual : Nat) : check_75f964af02f9_35 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_75f964af02f9_35 19, check_75f964af02f9_35 20, check_75f964af02f9_35 21) = (false, true, true) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文
第四十条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_75f964af02f9_40 := moreThanHalf
theorem rule_75f964af02f9_40 (total yes : Nat) :
    check_75f964af02f9_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f964af02f9_40 6 3, check_75f964af02f9_40 6 4, check_75f964af02f9_40 5 3, check_75f964af02f9_40 5 6, check_75f964af02f9_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
市人民代表大会法制委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会组成人员过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会批准。
在省人民代表大会常务委员会批准后，市人民代表大会常务委员会应当及时公布地方性法规解释，并在嘉兴市人民代表大会常务委员会公报和中国嘉兴网、嘉兴人大网以及《嘉兴日报》上刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_75f964af02f9_61 := moreThanHalf
theorem rule_75f964af02f9_61 (total yes : Nat) :
    check_75f964af02f9_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f964af02f9_61 6 3, check_75f964af02f9_61 6 4, check_75f964af02f9_61 5 3, check_75f964af02f9_61 5 6, check_75f964af02f9_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第二十六条　违反本条例第十六条规定，携带宠物进入嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护控制范围的，由南湖区综合行政执法机构责令改正，可以处二百元以下罚款；拒不改正的，没收宠物。
罚款上限 · 「二百元以下罚款」
-/
def check_44e3c0022ed4_26 := ceilingMet 20000
theorem rule_44e3c0022ed4_26 (actual : Nat) : check_44e3c0022ed4_26 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_44e3c0022ed4_26 19999, check_44e3c0022ed4_26 20000, check_44e3c0022ed4_26 20001) = (true, true, false) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第十一条　禁止擅自占用绿地。
确需临时占用绿地的，应当报经建设主管部门批准，占用时间最长不得超过两年。
占用期满，占用人应当恢复原状并归还。
数量上限 · 「最长不得超过两年」
-/
def check_410af4dcbffe_11 := ceilingMet 2
theorem rule_410af4dcbffe_11 (actual : Nat) : check_410af4dcbffe_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_410af4dcbffe_11 1, check_410af4dcbffe_11 2, check_410af4dcbffe_11 3) = (true, true, false) := by decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第十二条　每日二十二时至次日六时，禁止在城市市区噪声敏感建筑物集中区域内进行产生环境噪声污染的建筑施工作业，但抢修、抢险作业和因生产工艺上要求或者特殊需要必须连续作业的除外。
因特殊需要必须连续作业的，必须有县级以上人民政府或者其有关主管部门的证明。
前款规定的夜间作业，应当提前三日向附近居民公告。
中考、高考期间，市、县（市）人民政府应当对产生环境噪声污染的建筑施工作业、装修活动作出时间和区域的限制性规定，并提前七日向社会公告。
提前量 · 「提前三日」
-/
def check_93a09c89a283_12 := leadDifference 3
theorem rule_93a09c89a283_12 (actual : Nat) : check_93a09c89a283_12 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_93a09c89a283_12 2, check_93a09c89a283_12 3, check_93a09c89a283_12 4) = (-1, 0, 1) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第八条　产生油烟的餐饮服务项目，应当按照国家餐饮业油烟污染物排放标准，经过油烟净化设施处理排放油烟。
餐饮业经营者应当及时清洗维护油烟净化设施、烟道，保持正常使用，如实记录清洗维护信息，信息保存期限不少于两年。
数量下限 · 「不少于两年」
-/
def check_b6c7f9a13011_8 := floorMet 2
theorem rule_b6c7f9a13011_8 (actual : Nat) : check_b6c7f9a13011_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b6c7f9a13011_8 1, check_b6c7f9a13011_8 2, check_b6c7f9a13011_8 3) = (false, true, true) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第十二条　违反本办法第五条第二款规定，未履行告知义务的，由综合行政执法部门给予警告，可以并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_b6c7f9a13011_12 := ceilingMet 1000000
theorem rule_b6c7f9a13011_12 (actual : Nat) : check_b6c7f9a13011_12 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b6c7f9a13011_12 999999, check_b6c7f9a13011_12 1000000, check_b6c7f9a13011_12 1000001) = (true, true, false) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第十三条　违反本办法第七条第二款规定,未依法向生态环境部门备案的，由生态环境部门责令改正，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_b6c7f9a13011_13 := ceilingMet 5000000
theorem rule_b6c7f9a13011_13 (actual : Nat) : check_b6c7f9a13011_13 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b6c7f9a13011_13 4999999, check_b6c7f9a13011_13 5000000, check_b6c7f9a13011_13 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
