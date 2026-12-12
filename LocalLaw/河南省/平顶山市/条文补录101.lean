import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文
第十五条　电梯维护保养单位开展电梯日常维护保养应当遵守下列规定：
（一）根据法律、法规规定和安全技术规范、相关标准等规定以及维护保养合同约定对电梯进行维护保养；
（二）进行现场作业时，持证作业人员不得少于二人，作业现场应当设立警示标志，采取安全防护措施，保证作业安全；
（三）建立维护保养和故障处置记录，及时归入电梯安全技术档案，并至少保存四年；
（四）不得出租、出借电梯维护保养资质；
（五）不得将电梯日常维护保养业务转包、分包，或者变相转包、分包；
（六）不得在电梯控制系统中设置或者变相设置技术障碍；
（七）其他法律、法规规定和安全技术规范、相关标准等规定。
鼓励电梯维护保养单位采用现代信息管理技术，对电梯维护保养质量和维护保养行为进行实时监控。
数量下限 · 「不得少于二人」
-/
def check_9e69ad47517e_15 := floorMet 2
theorem rule_9e69ad47517e_15 (actual : Nat) : check_9e69ad47517e_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9e69ad47517e_15 1, check_9e69ad47517e_15 2, check_9e69ad47517e_15 3) = (false, true, true) := by decide

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文
第十三条　村民自建住房应当向所在村民小组提出申请，村民小组会议讨论通过后，提交村民委员会审查；没有分设村民小组的，直接向村民委员会提出申请。
经村民委员会审查后，提交村民会议或者村民代表会议讨论。会议讨论通过，符合建房条件的，由村民委员会公示，公示日不少于三日。公示期满无异议或者异议不成立的，由村民委员会将相关资料报乡镇人民政府。
数量下限 · 「不少于三日」
-/
def check_c797a636dfcc_13 := floorMet 3
theorem rule_c797a636dfcc_13 (actual : Nat) : check_c797a636dfcc_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c797a636dfcc_13 2, check_c797a636dfcc_13 3, check_c797a636dfcc_13 4) = (false, true, true) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第二十三条　市、县（市）、石龙区交通运输主管部门应当定期开展客流量调查，适时开辟或者调整公共汽车客运线路、站点和运营时间，并向社会公布。
城市公共汽车客运的线路、站点和运营时间确定后，任何单位和个人不得擅自变更。因市政工程建设等原因确需临时调整的，有关单位应当提前七日通知交通运输主管部门；交通运输主管部门应当会同公安机关交通管理部门、城市公共汽车客运经营者制定公共汽车客运线路临时调整方案并向社会公告，同时做好对有关临时调整事项的随车提示。
提前量 · 「提前七日」
-/
def check_010104d99d63_23 := leadDifference 7
theorem rule_010104d99d63_23 (actual : Nat) : check_010104d99d63_23 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_010104d99d63_23 6, check_010104d99d63_23 7, check_010104d99d63_23 8) = (-1, 0, 1) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第十一条　新建建设工程项目应当规划配套附属绿化用地，其绿地率应当达到下列标准：
（一）居住区（含居住小区、居住组团）绿地率不低于百分之三十五，其中集中绿地面积应当不低于建设工程项目用地总面积的百分之十；
（二）交通枢纽绿地率不低于百分之二十，宾馆、饭店、大中型商业设施、体育馆和市政公用设施的绿地率不低于百分之三十；其他单位附属绿地率不低于百分之三十五；
（三）园林景观路绿地率不低于百分之四十，红线宽度大于四十五米的道路绿地率不低于百分之二十五，红线宽度大于三十米小于等于四十五米的道路绿地率不低于百分之二十，红线宽度大于十五米小于等于三十米的道路绿地率不低于百分之十五；
（四）其他建设项目的绿地率标准按照国家有关规定执行。
本条第一款第一项至第三项规定属于旧城区改造的，其绿地率可以降低五个百分点。
建设工程项目兼具商住等多种功能的，以其建筑面积占总建筑面积比例最大部分的使用性质确定绿地率标准。
比例下限 · 「不低于百分之四十」
-/
def check_64d87ce544c6_11 := fractionMin 40 100
theorem rule_64d87ce544c6_11 (total part : Nat) :
    check_64d87ce544c6_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_64d87ce544c6_11 100 39, check_64d87ce544c6_11 100 40, check_64d87ce544c6_11 100 41, check_64d87ce544c6_11 0 0, check_64d87ce544c6_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第二十二条　居民住宅区按照规定设置消防控制室的，应当按照国家标准配备值班操作人员，实行二十四小时值班制度，每班不少于二名值班人员。
消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。
数量下限 · 「不少于二名」
-/
def check_9665922ead78_22 := floorMet 2
theorem rule_9665922ead78_22 (actual : Nat) : check_9665922ead78_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9665922ead78_22 1, check_9665922ead78_22 2, check_9665922ead78_22 3) = (false, true, true) := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第十四条　建筑物、构筑物拆除工程施工除应当遵守本条例第十二条的规定外，还应当遵守下列规定：
（一）采取湿法作业；
（二）人口密集区以及临街区域拆除作业应当设置防护排架并外挂密目防尘安全网；
（三）建筑物、构筑物拆除后形成的建筑垃圾应当进行全部覆盖并在十日内清运完毕；十日内不能清运完毕的，应当到当地城市管理主管部门说明原因，并报请延期，延期时间不得超过十日。
数量上限 · 「不得超过十日」
-/
def check_a44181cdb2bd_14 := ceilingMet 10
theorem rule_a44181cdb2bd_14 (actual : Nat) : check_a44181cdb2bd_14 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_a44181cdb2bd_14 9, check_a44181cdb2bd_14 10, check_a44181cdb2bd_14 11) = (true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第二十五条　根据堤防的重要程度、堤基土质条件等，经报本级人民政府批准，市、县（市、区）水行政主管部门可以在河道管理范围的相连地域划定堤防安全保护区。
沙河、北汝河、澧河、甘江河的防洪堤防安全保护区为五十米，其他河流的堤防安全保护区不少于三十米。
在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
数量下限 · 「不少于三十米」
-/
def check_64c74ade5b74_25 := floorMet 30
theorem rule_64c74ade5b74_25 (actual : Nat) : check_64c74ade5b74_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_64c74ade5b74_25 29, check_64c74ade5b74_25 30, check_64c74ade5b74_25 31) = (false, true, true) := by decide

end LocalLaw.Supplement
