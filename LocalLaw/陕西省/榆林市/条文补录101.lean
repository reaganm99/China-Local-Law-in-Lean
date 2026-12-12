import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ddab9aed31ca_20 := moreThanHalf
theorem rule_ddab9aed31ca_20 (total yes : Nat) :
    check_ddab9aed31ca_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ddab9aed31ca_20 6 3, check_ddab9aed31ca_20 6 4, check_ddab9aed31ca_20 5 3, check_ddab9aed31ca_20 5 6, check_ddab9aed31ca_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第三十六条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_ddab9aed31ca_36 := moreThanHalf
theorem rule_ddab9aed31ca_36 (total yes : Nat) :
    check_ddab9aed31ca_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ddab9aed31ca_36 6 3, check_ddab9aed31ca_36 6 4, check_ddab9aed31ca_36 5 3, check_ddab9aed31ca_36 5 6, check_ddab9aed31ca_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第四十六条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_ddab9aed31ca_46 := moreThanHalf
theorem rule_ddab9aed31ca_46 (total yes : Nat) :
    check_ddab9aed31ca_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ddab9aed31ca_46 6 3, check_ddab9aed31ca_46 6 4, check_ddab9aed31ca_46 5 3, check_ddab9aed31ca_46 5 6, check_ddab9aed31ca_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第五十五条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_ddab9aed31ca_55 := floorMet 3
theorem rule_ddab9aed31ca_55 (actual : Nat) : check_ddab9aed31ca_55 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_ddab9aed31ca_55 2, check_ddab9aed31ca_55 3, check_ddab9aed31ca_55 4) = (false, true, true) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文
第七十二条　依照本条例第七十一条第二款的规定，提请市人民代表大会常务委员会裁决的，由市人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ddab9aed31ca_72 := moreThanHalf
theorem rule_ddab9aed31ca_72 (total yes : Nat) :
    check_ddab9aed31ca_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ddab9aed31ca_72 6 3, check_ddab9aed31ca_72 6 4, check_ddab9aed31ca_72 5 3, check_ddab9aed31ca_72 5 6, check_ddab9aed31ca_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第十六条　二次供水设施管理单位应当建立健全运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
（一）配备专（兼）职人员；
（二）定期巡检，保障二次供水设施正常运行，发生故障及时抢修；
（三）定期对供水设施清洗消毒，每半年不得少于一次，并按照规定进行水质检测或者委托有资质的单位对水质进行检测；
（四）建立运行维护管理档案，对运行情况、故障处理、清洗、消毒、检测、更新改造等记录归档；
（五）制定二次供水突发事件应急预案并组织演练，严格落实人防、技防、物防措施，发现涉恐等异常情况，及时向有关部门报告；
（六）负责处理二次供水设施管理与服务的投诉；
（七）法律、法规和规章规定的其他要求。
数量下限 · 「不得少于一次」
-/
def check_294fc514050a_16 := floorMet 1
theorem rule_294fc514050a_16 (actual : Nat) : check_294fc514050a_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_294fc514050a_16 0, check_294fc514050a_16 1, check_294fc514050a_16 2) = (false, true, true) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十条　发现二次供水水质安全隐患或者安全事故后，供水行政主管部门应当会同有关部门立即启动应急预案，采取措施防止事故发生或者扩大，并保障居民家庭用水；二次供水设施管理单位应当立即组织人员查明情况，组织抢险抢修。
供水单位发现供水水质不能达到标准，确需停止供水的，应当报经所在地人民政府供水行政主管部门批准，并提前二十四小时通知用户；因发生灾害或者紧急事故，不能提前通知的，应当在采取应急措施的同时，通知用户，并向所在地人民政府供水行政主管部门报告。
禁止隐瞒、缓报、谎报水质突发事件或者水质信息。
提前量 · 「提前二十四小时」
-/
def check_294fc514050a_20 := leadDifference 24
theorem rule_294fc514050a_20 (actual : Nat) : check_294fc514050a_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_294fc514050a_20 23, check_294fc514050a_20 24, check_294fc514050a_20 25) = (-1, 0, 1) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第十八条　直接或者间接向无定河流域水体排放工业废水和医疗污水以及其他按照规定应当取得排污许可证方可排放的废水、污水的企业事业单位和其他生产经营者，应当取得排污许可证；城镇污水集中处理设施的运营单位，也应当取得排污许可证。排污许可证应当明确排放水污染物的种类、许可排放浓度、许可排放量或者许可排放限值、排放方式和排放去向等要求。
禁止企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放前款规定的废水、污水。
榆林市人民政府生态环境主管部门按照管理职责与权限，负责排污许可证核发。
实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，对所排放的水污染物自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。
实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护水污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录。
数量下限 · 「不得少于五年」
-/
def check_4454751c6179_18 := floorMet 5
theorem rule_4454751c6179_18 (actual : Nat) : check_4454751c6179_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4454751c6179_18 4, check_4454751c6179_18 5, check_4454751c6179_18 6) = (false, true, true) := by decide

end LocalLaw.Supplement
