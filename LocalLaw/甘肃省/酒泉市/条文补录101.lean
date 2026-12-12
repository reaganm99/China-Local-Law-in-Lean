import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第二十四条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c3732a083d8c_24 := moreThanHalf
theorem rule_c3732a083d8c_24 (total yes : Nat) :
    check_c3732a083d8c_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c3732a083d8c_24 6 3, check_c3732a083d8c_24 6 4, check_c3732a083d8c_24 5 3, check_c3732a083d8c_24 5 6, check_c3732a083d8c_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第四十四条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c3732a083d8c_44 := moreThanHalf
theorem rule_c3732a083d8c_44 (total yes : Nat) :
    check_c3732a083d8c_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c3732a083d8c_44 6 3, check_c3732a083d8c_44 6 4, check_c3732a083d8c_44 5 3, check_c3732a083d8c_44 5 6, check_c3732a083d8c_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第五十六条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_c3732a083d8c_56 := moreThanHalf
theorem rule_c3732a083d8c_56 (total yes : Nat) :
    check_c3732a083d8c_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c3732a083d8c_56 6 3, check_c3732a083d8c_56 6 4, check_c3732a083d8c_56 5 3, check_c3732a083d8c_56 5 6, check_c3732a083d8c_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第十九条　物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当组织成立物业管理委员会：
（一）老旧小区不具备成立业主大会条件的；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会可以由街道办事处、乡镇人民政府、居民委员会、村民委员会、公安派出所、建设单位、业主代表等七至十一人单数组成，其中业主代表不少于二分之一。
物业管理委员会负责人由街道办事处、乡镇人民政府确定。业主委员会选举产生后，物业管理委员会自行解散。
物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。物业管理委员会任期一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_a0ee6a018fa7_19 := ceilingMet 3
theorem rule_a0ee6a018fa7_19 (actual : Nat) : check_a0ee6a018fa7_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a0ee6a018fa7_19 2, check_a0ee6a018fa7_19 3, check_a0ee6a018fa7_19 4) = (true, true, false) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第三十六条　违反本条例第二十一条第一款规定，住宅物业的建设单位未通过招投标方式选聘物业服务人或者未经批准，擅自采用协议方式选聘物业服务人的，由县级以上人民政府住房和城乡建设部门责令限期改正，给予警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_a0ee6a018fa7_36 := ceilingMet 10000000
theorem rule_a0ee6a018fa7_36 (actual : Nat) : check_a0ee6a018fa7_36 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_a0ee6a018fa7_36 9999999, check_a0ee6a018fa7_36 10000000, check_a0ee6a018fa7_36 10000001) = (true, true, false) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第二十七条　建筑垃圾消纳场在运营期间不得擅自关闭或者拒绝消纳建筑垃圾。
建筑垃圾消纳场容量即将达到原设计容量或者因其他原因无法继续消纳建筑垃圾的，建筑垃圾消纳场业主应当提前三个月书面告知住房和城乡建设主管部门，由住房和城乡建设主管部门依法办理注销手续并向社会公告。
提前量 · 「提前三个月」
-/
def check_331d1c6e4aec_27 := leadDifference 3
theorem rule_331d1c6e4aec_27 (actual : Nat) : check_331d1c6e4aec_27 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_331d1c6e4aec_27 2, check_331d1c6e4aec_27 3, check_331d1c6e4aec_27 4) = (-1, 0, 1) := by decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文
第二十三条　驾驶电动自行车，必须年满十六周岁。驾驶其他电动车，应当依法取得机动车驾驶证。
年满周岁 · 「年满十六周岁」
-/
def check_dd769864939c_23 := floorMet 16
theorem rule_dd769864939c_23 (actual : Nat) : check_dd769864939c_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_dd769864939c_23 15, check_dd769864939c_23 16, check_dd769864939c_23 17) = (false, true, true) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第三十五条　违反本条例第十四条第四款的规定，擅自移动、改变饮用水水源保护区地理界标、警示标志和隔离防护设施的，由市人民政府生态环境行政主管部门或者其派出机构责令限期改正，并处五千元以下的罚款；盗窃、损毁饮用水水源保护区地理界标、警示标志和隔离防护设施的，由县级以上人民政府公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下的罚款」
-/
def check_0d34ae0a35ec_35 := ceilingMet 500000
theorem rule_0d34ae0a35ec_35 (actual : Nat) : check_0d34ae0a35ec_35 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_0d34ae0a35ec_35 499999, check_0d34ae0a35ec_35 500000, check_0d34ae0a35ec_35 500001) = (true, true, false) := by decide

end LocalLaw.Supplement
