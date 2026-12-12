import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文
第三十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_72594047bd5b_31 := moreThanHalf
theorem rule_72594047bd5b_31 (total yes : Nat) :
    check_72594047bd5b_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_72594047bd5b_31 6 3, check_72594047bd5b_31 6 4, check_72594047bd5b_31 5 3, check_72594047bd5b_31 5 6, check_72594047bd5b_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第二十五条　重点管理区内携带犬只出户应当遵守下列规定：
（一）佩戴犬牌；
（二）使用犬绳牵领犬只且犬绳不超过两米；
（三）无民事行为能力人不得单独携带犬只出户；
（四）主动避让行人，不得放任犬只在公共道路上活动，影响交通秩序和安全；
（五）在楼道、电梯及其他人员密集场所，采取怀抱、佩戴嘴套、装入犬袋等约束措施；
（六）即时清理犬只粪便；
（七）单位饲养的犬只，非因免疫、诊疗需要，禁止外出。
鼓励为出户犬只佩戴嘴套。
数量上限 · 「不超过两米」
-/
def check_f16a70cecd1a_25 := ceilingMet 2
theorem rule_f16a70cecd1a_25 (actual : Nat) : check_f16a70cecd1a_25 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f16a70cecd1a_25 1, check_f16a70cecd1a_25 2, check_f16a70cecd1a_25 3) = (true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十四条　车辆维修、装饰或者清洗场所的设置和管理，应当符合市容和环境卫生、环境保护、城市供水、排水等相关要求。
禁止任何单位和个人占用城市道路从事经营性车辆维修、装饰或者清洗。
违反本条第二款规定的，责令改正；拒不改正的，可处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_76429ab315e3_24 := ceilingMet 2000000
theorem rule_76429ab315e3_24 (actual : Nat) : check_76429ab315e3_24 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_76429ab315e3_24 1999999, check_76429ab315e3_24 2000000, check_76429ab315e3_24 2000001) = (true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第三十七条　按照城市照明专项规划，应当设置城市照明设施的新建、改建、扩建等工程项目，建设单位应当将城市照明设施列入设计方案，与主体工程同步设计、施工、验收和使用，所需资金应当纳入建设项目总投资。
城市照明设施的设计方案应当征求市容环卫行政主管部门意见。市容环卫行政主管部门负责照明设施的竣工验收。
违反本条第一款规定，未将城市照明设施列入设计方案，未与主体工程同步设计、施工和投入使用的，责令改正；拒不改正的，处城市照明设施设计造价一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_76429ab315e3_37 := scaledBand 1 2
theorem rule_76429ab315e3_37 (base paid : Nat) :
    check_76429ab315e3_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_76429ab315e3_37 101 100, check_76429ab315e3_37 101 101, check_76429ab315e3_37 101 202, check_76429ab315e3_37 101 203, check_76429ab315e3_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第十九条　新建物业实行物业交付承接查验制度。
物业交付承接查验应当邀请买受人代表以及物业所在地县（市、区）人民政府住房城乡建设主管部门、街道办事处（乡镇人民政府）代表参加，可以聘请有关专业机构协助进行。
建设单位应当在开展物业交付承接查验十五个工作日前，向物业所在地县（市、区）人民政府住房城乡建设主管部门提出确定买受人代表的书面请求。买受人代表人数一般不少于三人。
县（市、区）人民政府住房城乡建设主管部门受理书面请求三个工作日内，在市人民政府住房城乡建设主管部门网站公开买受人代表的报名通知，并通过房屋交易网签系统向买受人手机短信发送报名信息。买受人代表由县（市、区）人民政府住房城乡建设主管部门从公开报名的买受人中确定。未有买受人报名或者报名人数不足的，县（市、区）人民政府住房城乡建设主管部门可以通过邀请方式确定买受人代表。
县（市、区）人民政府住房城乡建设主管部门应当在承接查验开展三个工作日前，确定买受人代表名单，并在市人民政府住房城乡建设主管部门网站进行公示。
数量下限 · 「不少于三人」
-/
def check_f64256987074_19 := floorMet 3
theorem rule_f64256987074_19 (actual : Nat) : check_f64256987074_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f64256987074_19 2, check_f64256987074_19 3, check_f64256987074_19 4) = (false, true, true) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第二十三条　物业服务收费标准应当保持相对稳定。
因物业服务成本、服务内容和服务标准变动等原因，需要调整物业服务收费标准的，物业服务人或者业主委员会应当制定物业费调整方案并在物业服务区域内显著位置公示不少于三十日。双方共同委托第三方评估机构评估的，评估结果也应一并予以公示。
调整物业服务收费标准应当经业主共同决定。
数量下限 · 「不少于三十日」
-/
def check_f64256987074_23 := floorMet 30
theorem rule_f64256987074_23 (actual : Nat) : check_f64256987074_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f64256987074_23 29, check_f64256987074_23 30, check_f64256987074_23 31) = (false, true, true) := by decide

end LocalLaw.Supplement
