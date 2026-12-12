import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第二十三条　运送外来犬只经过本行政区的，承运人应当将犬只装入犬笼并携带原地农业农村部门的检疫证明，犬只停留时间不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_01e2342ef382_23 := ceilingMet 24
theorem rule_01e2342ef382_23 (actual : Nat) : check_01e2342ef382_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_01e2342ef382_23 23, check_01e2342ef382_23 24, check_01e2342ef382_23 25) = (true, true, false) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体市人大代表的过半数通过。
过半数 · 「过半数」
-/
def check_fdd75db03942_29 := moreThanHalf
theorem rule_fdd75db03942_29 (total yes : Nat) :
    check_fdd75db03942_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fdd75db03942_29 6 3, check_fdd75db03942_29 6 4, check_fdd75db03942_29 5 3, check_fdd75db03942_29 5 6, check_fdd75db03942_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文
第三十九条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_fdd75db03942_39 := moreThanHalf
theorem rule_fdd75db03942_39 (total yes : Nat) :
    check_fdd75db03942_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fdd75db03942_39 6 3, check_fdd75db03942_39 6 4, check_fdd75db03942_39 5 3, check_fdd75db03942_39 5 6, check_fdd75db03942_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文
第四十三条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会审议后将地方性法规草案和起草、修改的说明等，通过本市范围内发行的报纸或者其他媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日，征求到的意见由常务委员会法制工作委员会研究处理。
数量下限 · 「不少于三十日」
-/
def check_fdd75db03942_43 := floorMet 30
theorem rule_fdd75db03942_43 (actual : Nat) : check_fdd75db03942_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fdd75db03942_43 29, check_fdd75db03942_43 30, check_fdd75db03942_43 31) = (false, true, true) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第十一条　本市绿化规划建设指标应当不低于国家和自治区规定的标准，其中城市建成区绿化覆盖率不低于百分之四十，绿地率不低于百分之三十五，人均公园绿地面积不低于十二平方米。
新建建设工程项目应当安排配套绿化用地，配套绿化用地占新建建设工程项目用地面积的比例不低于国家、自治区标准。改建、扩建建设工程项目不得降低原配套绿化用地标准。
城市公园绿化用地面积应当占总用地面积的百分之六十五以上，游览、休憩、服务性的建筑面积不得超过陆地总面积的百分之五。
城乡规划行政主管部门应当在规划编制及实施过程中，确保本条例规定的绿化建设指标实现。
比例下限 · 「不低于百分之四十」
-/
def check_745aa61d92a0_11 := fractionMin 40 100
theorem rule_745aa61d92a0_11 (total part : Nat) :
    check_745aa61d92a0_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_745aa61d92a0_11 100 39, check_745aa61d92a0_11 100 40, check_745aa61d92a0_11 100 41, check_745aa61d92a0_11 0 0, check_745aa61d92a0_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第三十八条　违反本条例第十一条第三款规定，擅自移动、拆除、损毁石刻保护标志和界碑界桩的，由石刻所在地的市、县级人民政府文物行政主管部门予以警告，可以并处二百元以下罚款，造成损失的，责令赔偿。
罚款上限 · 「二百元以下罚款」
-/
def check_3054a57c1cae_38 := ceilingMet 20000
theorem rule_3054a57c1cae_38 (actual : Nat) : check_3054a57c1cae_38 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_3054a57c1cae_38 19999, check_3054a57c1cae_38 20000, check_3054a57c1cae_38 20001) = (true, true, false) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十四条　城乡规划主管部门或者乡（镇）人民政府经现场调查和向建设项目所在地村（居）民委员会等基层组织调查，无法确定违法建设单位、所有人、管理人的，应当在违法建筑物、构筑物上发布公告，同时在城乡规划主管部门、乡（镇）人民政府网站或者市级公开发行的报刊上刊登公告，督促建设单位或者所有人、管理人依法接受调查，公告期不少于十五日。公告期间届满，仍无法确定建设单位、所有人、管理人或者建设单位、所有人、管理人拒不接受处理的，报经县级以上人民政府批准后强制拆除或者没收。
数量下限 · 「不少于十五日」
-/
def check_7dd1fb7a5705_14 := floorMet 15
theorem rule_7dd1fb7a5705_14 (actual : Nat) : check_7dd1fb7a5705_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7dd1fb7a5705_14 14, check_7dd1fb7a5705_14 15, check_7dd1fb7a5705_14 16) = (false, true, true) := by decide

end LocalLaw.Supplement
