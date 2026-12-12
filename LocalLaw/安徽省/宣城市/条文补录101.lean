import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_abeffa6fad7c_15 := moreThanHalf
theorem rule_abeffa6fad7c_15 (total yes : Nat) :
    check_abeffa6fad7c_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abeffa6fad7c_15 6 3, check_abeffa6fad7c_15 6 4, check_abeffa6fad7c_15 5 3, check_abeffa6fad7c_15 5 6, check_abeffa6fad7c_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应当根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_abeffa6fad7c_18 := moreThanHalf
theorem rule_abeffa6fad7c_18 (total yes : Nat) :
    check_abeffa6fad7c_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abeffa6fad7c_18 6 3, check_abeffa6fad7c_18 6 4, check_abeffa6fad7c_18 5 3, check_abeffa6fad7c_18 5 6, check_abeffa6fad7c_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_abeffa6fad7c_29 := moreThanHalf
theorem rule_abeffa6fad7c_29 (total yes : Nat) :
    check_abeffa6fad7c_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_abeffa6fad7c_29 6 3, check_abeffa6fad7c_29 6 4, check_abeffa6fad7c_29 5 3, check_abeffa6fad7c_29 5 6, check_abeffa6fad7c_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第三十六条　实行物业服务项目责任制，物业服务企业应当向受托管理服务的住宅小区委派项目负责人。建筑面积超过十万平方米的小区，应配备至少一名项目负责人；地理位置上相毗邻的若干个小区，可以委派同一名项目负责人进行管理，但同时管理的小区数不得超过三个，且建筑面积合计不超过十五万平方米。
物业服务企业应当按照投标文件或者物业服务合同约定指派项目负责人，项目负责人不得随意更换。更换项目负责人的，应当征求业主委员会的意见，并在物业管理区域内显著位置公示。
数量下限 · 「至少一名」
-/
def check_dab41733de86_36 := floorMet 1
theorem rule_dab41733de86_36 (actual : Nat) : check_dab41733de86_36 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_dab41733de86_36 0, check_dab41733de86_36 1, check_dab41733de86_36 2) = (false, true, true) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第四十六条　物业管理区域内依法配建的地下人民防空工程平时用作停车位的，应当向全体业主开放，建设单位不得将停车位出售、附赠；出租的，租赁期限不得超过三年。
地下人民防空工程平时用作停车位收取的停车费、租金，应当按照有关规定，用于人民防空工程设施的日常维护管理和停车管理的必要支出。
物业管理区域内地下人防工程平时可以委托物业服务企业维护管理，受委托单位应当按照相关维护管理规定，确保人民防空工程设施处于良好状态。
数量上限 · 「不得超过三年」
-/
def check_dab41733de86_46 := ceilingMet 3
theorem rule_dab41733de86_46 (actual : Nat) : check_dab41733de86_46 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_dab41733de86_46 2, check_dab41733de86_46 3, check_dab41733de86_46 4) = (true, true, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十条　业主交存的物业专项维修资金属于业主所有，专项用于物业保修期满后物业共用部位和共用设施设备的维修、更新、改造，不得挪作他用。县（市、区）人民政府物业管理行政主管部门应当建立物业专项维修资金记录和查询系统，记载物业专项维修资金交存、使用和管理等情况，向业主提供免费查询服务。
物业专项维修资金应当自存入专户之日起记账到户，结息到户。物业专项维修资金的增值收益部分纳入物业专项维修资金账户，在物业管理区域内统筹使用。
县（市、区）人民政府物业管理行政主管部门、业主委员会应当按照国家规定每年至少一次向业主公布物业专项维修资金的交存、使用、增值、结存等情况。
数量下限 · 「至少一次」
-/
def check_dab41733de86_50 := floorMet 1
theorem rule_dab41733de86_50 (actual : Nat) : check_dab41733de86_50 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_dab41733de86_50 0, check_dab41733de86_50 1, check_dab41733de86_50 2) = (false, true, true) := by decide

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文
第五条　市、县（市、区）人民政府按照规定提供下列服务：
（一）为低收入家庭（不含低保家庭）中的八十周岁以上老年人，特困供养人员、低保对象、重点优抚对象、重度残疾人、计划生育特殊家庭中的七十周岁以上老年人，未满七十周岁但生活基本不能自理的老年人提供每月不少于五小时的免费居家养老服务；
（二）为八十周岁以上老年人发放高龄津贴；
（三）为老年人定期免费体检；
（四）为最低生活保障家庭、分散供养的特困人员中的老年人购买意外伤害保险；
（五）开展居家养老服务和护理需求评估，分类提供适宜服务；
（六）为七十周岁以上老年人免费提供市内公共交通服务；
（七）为老年人提供紧急呼叫、安全应急服务；
（八）为老年人提供助餐服务；
（九）国家、省和市规定的其他服务。
市、县（市、区）人民政府应当根据老年人口自然增长和经济社会发展水平，调整居家养老基本公共服务内容，扩大服务对象范围，提高政府承担费用标准。
未满周岁 · 「未满七十周岁」
-/
def check_045075261cb0_5 := younger 70
theorem rule_045075261cb0_5 (actual : Nat) : check_045075261cb0_5 actual = true ↔ 0 < 70 - actual :=
  younger_gap 70 actual
example : (check_045075261cb0_5 69, check_045075261cb0_5 70, check_045075261cb0_5 71) = (true, false, false) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第七条　电梯制造单位应当保证电梯生产符合法律法规和安全技术规范，对制造的电梯质量和安全性能负责，并遵守下列规定：
（一）提供电梯施工、使用管理、维护保养、故障处理和应急救援等技术指导；
（二）保证电梯的配件供应和电梯及其主要部件、安全保护装置可溯源，明示电梯保修期；
（三）不得设置控制密码等技术障碍影响电梯正常运行、维护保养、检验、检测；
（四）法律法规、安全技术规范和相关标准的其他规定。
鼓励电梯制造单位为电梯预留安全运行智能化装置接口，推进电梯运行、维护保养智能化、数字化。
电梯的主要部件和安全保护装置的质量保证期限自安装监督检验合格之日起不得少于五年。国家、省另有规定的，从其规定。
数量下限 · 「不得少于五年」
-/
def check_4bb4480c8135_7 := floorMet 5
theorem rule_4bb4480c8135_7 (actual : Nat) : check_4bb4480c8135_7 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4bb4480c8135_7 4, check_4bb4480c8135_7 5, check_4bb4480c8135_7 6) = (false, true, true) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第九条　新安装电梯，建设单位应当遵守下列规定：
（一）井道、底坑、机房等工程应当符合国家标准和建设工程设计要求，且防渗漏保修期限自工程竣工验收合格之日起计算，不得少于五年；
（二）电梯选型配置应当与建筑结构、使用需求相适应，满足急救、消防、无障碍通行等要求；
（三）机房应当安装空气调节器等通风、降温设施；
（四）配置电梯应急电源或者电梯自动救援操作装置；
（五）实现电梯轿厢、井道公共移动通信网络信号覆盖，安装电梯故障监测系统；
（六）法律法规和安全技术规范的其他规定。
数量下限 · 「不得少于五年」
-/
def check_4bb4480c8135_9 := floorMet 5
theorem rule_4bb4480c8135_9 (actual : Nat) : check_4bb4480c8135_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4bb4480c8135_9 4, check_4bb4480c8135_9 5, check_4bb4480c8135_9 6) = (false, true, true) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第十条　推行电梯安全管理智能化系统建设，逐步纳入智慧城市建设范围。
新安装的载人电梯，建设单位应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置，并接入统一的电梯应急救援平台；公众聚集场所和住宅小区使用的载人电梯还应当配备视频监控设施，视频监控数据保存时间不少于三十日。
本条例实施前已投入使用的载人电梯，没有安装智能化装置或者视频监控设施的，使用单位可以自行安装；没有自行安装的，在改造、重大修理时应当安装。
鼓励使用单位加装智能阻车系统。
数量下限 · 「不少于三十日」
-/
def check_4bb4480c8135_10 := floorMet 30
theorem rule_4bb4480c8135_10 (actual : Nat) : check_4bb4480c8135_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4bb4480c8135_10 29, check_4bb4480c8135_10 30, check_4bb4480c8135_10 31) = (false, true, true) := by decide

end LocalLaw.Supplement
