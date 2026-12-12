import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文
第八条　中小学校、幼儿园专项规划在报送审批前，市、县人民政府教育部门应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并将规划的编制依据、主要内容等予以公示，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_2e9d104412a2_8 := floorMet 30
theorem rule_2e9d104412a2_8 (actual : Nat) : check_2e9d104412a2_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2e9d104412a2_8 29, check_2e9d104412a2_8 30, check_2e9d104412a2_8 31) = (false, true, true) := by decide

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文
第二十六条　供餐单位应当建立安全保卫制度，采取措施禁止非从业人员未经允许进入食品处理区。
供餐单位应当在食品库房、烹饪间、备餐间、专间、留样间、餐饮具清洗消毒间等场所安装视频监控系统，实现视频监控全覆盖，保障设施有效运行，视频保存时间不少于三十天。
数量下限 · 「不少于三十天」
-/
def check_1074fba9df06_26 := floorMet 30
theorem rule_1074fba9df06_26 (actual : Nat) : check_1074fba9df06_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1074fba9df06_26 29, check_1074fba9df06_26 30, check_1074fba9df06_26 31) = (false, true, true) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文
第四十六条　违反本条例第三十八条规定的，由城市综合执法部门责令限期改正，处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_065526bfbc6a_46 := scaledBand 1 3
theorem rule_065526bfbc6a_46 (base paid : Nat) :
    check_065526bfbc6a_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_065526bfbc6a_46 101 100, check_065526bfbc6a_46 101 101, check_065526bfbc6a_46 101 303, check_065526bfbc6a_46 101 304, check_065526bfbc6a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第十七条　因城市基础设施施工、举办大型公共活动影响城市公共汽车客运正常运营，确需临时变更线路的，相关单位应当提前十五日通知交通运输主管部门。交通运输主管部门会同公安机关交通管理部门对线路进行变更。
城市公共汽车客运经营者应当提前五日将线路临时变更方案向社会公告。
提前量 · 「提前十五日」
-/
def check_a33f5a33cc2b_17 := leadDifference 15
theorem rule_a33f5a33cc2b_17 (actual : Nat) : check_a33f5a33cc2b_17 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_a33f5a33cc2b_17 14, check_a33f5a33cc2b_17 15, check_a33f5a33cc2b_17 16) = (-1, 0, 1) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第十条　城市规划和建设应当预留绿化用地，城市绿化覆盖率不低于百分之四十，城市绿地率不低于百分之三十五；应当在三百米半径内规划建设一处二千平方米以上的绿地，五百米半径内规划建设一处五千平方米以上的游园，二千米半径内规划建设一处综合性公园。
比例下限 · 「不低于百分之四十」
-/
def check_7b62e7946981_10 := fractionMin 40 100
theorem rule_7b62e7946981_10 (total part : Nat) :
    check_7b62e7946981_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_7b62e7946981_10 100 39, check_7b62e7946981_10 100 40, check_7b62e7946981_10 100 41, check_7b62e7946981_10 0 0, check_7b62e7946981_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第十五条　城市绿化应当坚持生态、景观和文化相协调，注重层次、色彩和景观效果，应用先进技术，提升城市园林设计水平。
城市绿地建设应当选用适应本市自然条件、经济合理、节水耐旱的植物种类，注重植物生态习性、种植形式和植物群落的合理性、多样性，遵循生态要求，体现地方特色，提高市树、市花的种植比例。限制种植易产生飞絮的林木、花草，已经种植的应当逐步改良或者更替。
绿化工程项目，乔木和灌木的覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之五十。
重大节日期间，在城市主干道、公园、游园、广场和车站等重点区域，配置植物景观，根据季节栽植不同种类的花卉，提升城市园林艺术水平。
比例下限 · 「不得低于百分之五十」
-/
def check_7b62e7946981_15 := fractionMin 50 100
theorem rule_7b62e7946981_15 (total part : Nat) :
    check_7b62e7946981_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_7b62e7946981_15 100 49, check_7b62e7946981_15 100 50, check_7b62e7946981_15 100 51, check_7b62e7946981_15 0 0, check_7b62e7946981_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第三十五条　违反本条例第十八条第一款规定，附属绿化工程未按时完成的，责令限期完成；逾期未完成的，处未完成绿地建设预算费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7b62e7946981_35 := scaledBand 1 3
theorem rule_7b62e7946981_35 (base paid : Nat) :
    check_7b62e7946981_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7b62e7946981_35 101 100, check_7b62e7946981_35 101 101, check_7b62e7946981_35 101 303, check_7b62e7946981_35 101 304, check_7b62e7946981_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第三十九条　违反本条例第三十条第一款规定，生产、销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_814908832c88_39 := scaledBand 1 5
theorem rule_814908832c88_39 (base paid : Nat) :
    check_814908832c88_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_814908832c88_39 101 100, check_814908832c88_39 101 101, check_814908832c88_39 101 505, check_814908832c88_39 101 506, check_814908832c88_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第十八条　燃气经营者应当遵守下列规定：
（一）建立并落实企业安全管理制度，安全生产所需资金的投入比例不得低于国家规定的标准；
（二）建立健全燃气用户服务档案，按照国家有关燃气服务标准向用户提供高效便捷服务，在服务营业场所公告业务流程、服务承诺、服务项目、收费标准、服务热线和监督举报电话等信息；
（三）供应的燃气符合国家质量标准；
（四）停业或者歇业的，应当事先对其供气范围内的用户的正常用气作出妥善安排，并提前九十个工作日向所在地的燃气主管部门提出申请，经批准后，方可停业或者歇业；
（五）法律、法规作出的其他规定。
提前量 · 「提前九十个工作日」
-/
def check_7a125f218c58_18 := leadDifference 90
theorem rule_7a125f218c58_18 (actual : Nat) : check_7a125f218c58_18 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_7a125f218c58_18 89, check_7a125f218c58_18 90, check_7a125f218c58_18 91) = (-1, 0, 1) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第十九条　管道燃气经营者除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）制定中长期发展计划，每年向燃气主管部门报告发展计划和实施情况；
（二）向燃气用户持续、安全、稳定供气，每季度向燃气主管部门报送燃气种类、气质成分及其他统计数据；
（三）建立燃气管网地理信息系统，每年向燃气主管部门和相关部门报送燃气管网设施现状图；
（四）公布管道燃气报装、改装条件和期限，不得拒绝供气区域内符合用气条件的单位和个人的报装、改装申请；
（五）设立并公布二十四小时用户服务电话，并将服务电话号码张贴于燃气计量装置等明显位置；
（六）因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知用户；
（七）气源紧张时，优先保障居民生活用气；确需限制用户用气量的，应当向燃气主管部门报告，并提前告知用户；
（八）使用符合国家标准，经计量检定合格的计量装置。
提前量 · 「提前四十八小时」
-/
def check_7a125f218c58_19 := leadDifference 48
theorem rule_7a125f218c58_19 (actual : Nat) : check_7a125f218c58_19 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_7a125f218c58_19 47, check_7a125f218c58_19 48, check_7a125f218c58_19 49) = (-1, 0, 1) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十九条　管道燃气经营者应当每年对居民用户不得少于一次燃气安全检查，对非居民用户不得少于两次燃气安全检查，入户检查前，应当事先告知检查日期，在约定的时间上门检查，并主动出示有关证件。
燃气用户不得拒绝管道燃气经营者入户检查。燃气用户无正当理由连续两次拒绝管道燃气经营者入户检查，经书面告知后仍拒绝检查的，可以暂停供气；经检查合格后，应当及时恢复供气。
瓶装燃气经营者每次配送时应当进行用户用气安全现场检查。
数量下限 · 「不得少于一次」
-/
def check_7a125f218c58_29 := floorMet 1
theorem rule_7a125f218c58_29 (actual : Nat) : check_7a125f218c58_29 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7a125f218c58_29 0, check_7a125f218c58_29 1, check_7a125f218c58_29 2) = (false, true, true) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第八条　电梯安装前，建设单位应当组织工程施工、监理、制造、安装等单位对涉及电梯安装施工的工程进行检查，符合要求后方可进行电梯安装施工。
建设单位、施工单位应当对电梯土建工程承担防渗漏保修责任，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_a070b3695fb3_8 := floorMet 5
theorem rule_a070b3695fb3_8 (actual : Nat) : check_a070b3695fb3_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a070b3695fb3_8 4, check_a070b3695fb3_8 5, check_a070b3695fb3_8 6) = (false, true, true) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第十二条　学校、幼儿园、医院、车站、商场、体育场馆、展览馆、公园等公众聚集场所使用的电梯，以及住宅等其他建筑新配置的电梯，应当配置具有运行参数采集功能和图像采集功能的电梯安全运行监控系统和停电应急设施设备，并保持安全运行。
电梯安全运行监控系统的监控数据保存期限不少于三十日。采集、保管、调取和使用监控数据应当依法进行，不得泄露国家秘密、商业秘密，不得侵犯公民个人隐私。
数量下限 · 「不少于三十日」
-/
def check_a070b3695fb3_12 := floorMet 30
theorem rule_a070b3695fb3_12 (actual : Nat) : check_a070b3695fb3_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a070b3695fb3_12 29, check_a070b3695fb3_12 30, check_a070b3695fb3_12 31) = (false, true, true) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第十六条　电梯维护保养单位开展电梯维护保养业务，应当将资质证书、办公地点以及负责人联系电话、作业人员资格证书、仪器设备、应急救援电话等内容书面告知县、区市场监督管理部门并接受现场确认。
推行维护保养过程无纸化记录，并实时传输至电梯信息监管平台，建立电梯维护保养档案，真实记录维护保养情况，电梯维护保养档案保存期限不少于四年。
电梯维护保养单位变更时，应当及时将维护保养档案移交使用单位。
数量下限 · 「不少于四年」
-/
def check_a070b3695fb3_16 := floorMet 4
theorem rule_a070b3695fb3_16 (actual : Nat) : check_a070b3695fb3_16 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_a070b3695fb3_16 3, check_a070b3695fb3_16 4, check_a070b3695fb3_16 5) = (false, true, true) := by decide

end LocalLaw.Supplement
