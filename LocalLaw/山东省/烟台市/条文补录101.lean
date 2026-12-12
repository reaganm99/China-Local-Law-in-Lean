import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文
第五十九条　违反本条例规定，养老机构利用其场地、建筑物、设施开展与养老服务无关的活动的，由民政部门责令改正；情节严重的，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_bd1639866ec0_59 := ceilingMet 3000000
theorem rule_bd1639866ec0_59 (actual : Nat) : check_bd1639866ec0_59 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_bd1639866ec0_59 2999999, check_bd1639866ec0_59 3000000, check_bd1639866ec0_59 3000001) = (true, true, false) := by decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_77fa3048e858_25 := moreThanHalf
theorem rule_77fa3048e858_25 (total yes : Nat) :
    check_77fa3048e858_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77fa3048e858_25 6 3, check_77fa3048e858_25 6 4, check_77fa3048e858_25 5 3, check_77fa3048e858_25 5 6, check_77fa3048e858_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文
第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_77fa3048e858_37 := floorMet 30
theorem rule_77fa3048e858_37 (actual : Nat) : check_77fa3048e858_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_77fa3048e858_37 29, check_77fa3048e858_37 30, check_77fa3048e858_37 31) = (false, true, true) := by decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文
第四十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_77fa3048e858_41 := moreThanHalf
theorem rule_77fa3048e858_41 (total yes : Nat) :
    check_77fa3048e858_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77fa3048e858_41 6 3, check_77fa3048e858_41 6 4, check_77fa3048e858_41 5 3, check_77fa3048e858_41 5 6, check_77fa3048e858_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文
第六十五条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本条例第四章的有关规定。
过半数 · 「过半数」
-/
def check_77fa3048e858_65 := moreThanHalf
theorem rule_77fa3048e858_65 (total yes : Nat) :
    check_77fa3048e858_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_77fa3048e858_65 6 3, check_77fa3048e858_65 6 4, check_77fa3048e858_65 5 3, check_77fa3048e858_65 5 6, check_77fa3048e858_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第二十条　供水单位应当保持不间断供水，不得擅自停止供水。
因工程施工、设施维修等原因需要停止供水的，供水单位应当报告城市供水行政主管部门，并提前二十四小时通知用户和公安消防部门。因自然灾害、突发事故等原因造成停止供水的，供水单位应当在抢修的同时通知用户和公安消防部门，尽快恢复供水，并报告城市供水行政主管部门。
连续停止供水超过二十四小时的，供水单位应当采取应急供水措施，为居民提供基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_331ac3496683_20 := leadDifference 24
theorem rule_331ac3496683_20 (actual : Nat) : check_331ac3496683_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_331ac3496683_20 23, check_331ac3496683_20 24, check_331ac3496683_20 25) = (-1, 0, 1) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第三十七条　二次供水设施管理单位应当保证二次供水设施正常运行，保证水压符合国家规定标准，在设施发生故障时，应当立即进行抢修。
因计划检修、清洗消毒或者工程施工等原因需停止供水时，二次供水设施管理单位应当提前二十四小时通知用户。因突发事故不能提前通知的，应当在抢修的同时通知用户。
提前量 · 「提前二十四小时」
-/
def check_331ac3496683_37 := leadDifference 24
theorem rule_331ac3496683_37 (actual : Nat) : check_331ac3496683_37 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_331ac3496683_37 23, check_331ac3496683_37 24, check_331ac3496683_37 25) = (-1, 0, 1) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第十五条　生产经营单位进行爆破、吊装、悬挂、挖掘、动火、临时用电、危险装置设备试生产、有限空间、有毒有害、建筑物和构筑物拆除，以及临近油气管道、高压输电线路等危险作业的，应当严格遵守有关安全生产的法律、法规、规章和国家标准、行业标准的规定。
实施危险作业的相关票证、台账等书面记录应当建档备查，保存期限不少于五年。
数量下限 · 「不少于五年」
-/
def check_a3518b1c0700_15 := floorMet 5
theorem rule_a3518b1c0700_15 (actual : Nat) : check_a3518b1c0700_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a3518b1c0700_15 4, check_a3518b1c0700_15 5, check_a3518b1c0700_15 6) = (false, true, true) := by decide

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文
第二十九条　市、沿海县（市、区）人民政府应当加强海岸防护设施、沿海防护林、沿海城镇园林和绿地的建设，防治海水入侵和海岸侵蚀。
任何单位和个人不得毁坏海岸防护设施、沿海防护林、沿海城镇园林和绿地。
违反前款规定，毁坏沿海防护林、沿海城镇园林和绿地林木的，依法赔偿损失；由自然资源和规划部门责令停止违法行为，补种毁坏株数三倍的树木，可以处毁坏林木价值三倍以上五倍以下的罚款；拒不补种或者补种不符合国家有关规定的，由自然资源和规划部门代为补种，所需费用由违法者支付。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_3b89890049c7_29 := scaledBand 3 5
theorem rule_3b89890049c7_29 (base paid : Nat) :
    check_3b89890049c7_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_3b89890049c7_29 101 302, check_3b89890049c7_29 101 303, check_3b89890049c7_29 101 505, check_3b89890049c7_29 101 506, check_3b89890049c7_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第十三条　酿酒葡萄种植者应当建立种植档案，记录酿酒葡萄品种、产量、农业投入品使用情况、病虫害防治、采收日期等，并保存二年。
烟台葡萄酒生产者应当建立健全葡萄酒安全追溯体系，确保烟台葡萄酒品质，建立记录原料采购、加工、销售的相关纸质档案或者电子档案，档案保存期限不得少于葡萄酒保质期满后六个月，没有明确保质期的，档案保存期限不得少于十年。
数量下限 · 「不得少于十年」
-/
def check_20a4169b798d_13 := floorMet 10
theorem rule_20a4169b798d_13 (actual : Nat) : check_20a4169b798d_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_20a4169b798d_13 9, check_20a4169b798d_13 10, check_20a4169b798d_13 11) = (false, true, true) := by decide

end LocalLaw.Supplement
