import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第十六条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8ec3d3110e81_16 := moreThanHalf
theorem rule_8ec3d3110e81_16 (total yes : Nat) :
    check_8ec3d3110e81_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8ec3d3110e81_16 6 3, check_8ec3d3110e81_16 6 4, check_8ec3d3110e81_16 5 3, check_8ec3d3110e81_16 5 6, check_8ec3d3110e81_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第二十条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_8ec3d3110e81_20 := moreThanHalf
theorem rule_8ec3d3110e81_20 (total yes : Nat) :
    check_8ec3d3110e81_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8ec3d3110e81_20 6 3, check_8ec3d3110e81_20 6 4, check_8ec3d3110e81_20 5 3, check_8ec3d3110e81_20 5 6, check_8ec3d3110e81_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第三十二条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_8ec3d3110e81_32 := moreThanHalf
theorem rule_8ec3d3110e81_32 (total yes : Nat) :
    check_8ec3d3110e81_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8ec3d3110e81_32 6 3, check_8ec3d3110e81_32 6 4, check_8ec3d3110e81_32 5 3, check_8ec3d3110e81_32 5 6, check_8ec3d3110e81_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第十七条　业主委员会应当在物业管理区域内显著位置和智慧物业管理公共服务平台公开，并及时更新下列事项：
（一）管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；
（二）业主大会和业主委员会的决定；
（三）业主委员会成员名单；
（四）物业服务合同；
（五）专项维修资金的筹集、使用情况；
（六）业主共有部分的使用和经营收益情况；
（七）占用业主共有的道路或者其他场地用于停放车辆的车位处分情况；
（八）业主大会、业主委员会工作经费收支情况；
（九）法律、法规规定应当公开的其他事项。
前款第五项至第八项应当每年至少公布一次，公布期限不少于一个月。业主委员会未公布前款事项的，街道办事处、乡镇人民政府应当责令其公布。
数量下限 · 「不少于一个月」
-/
def check_95f0f617c283_17 := floorMet 1
theorem rule_95f0f617c283_17 (actual : Nat) : check_95f0f617c283_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_95f0f617c283_17 0, check_95f0f617c283_17 1, check_95f0f617c283_17 2) = (false, true, true) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第二十条　业主委员会每届任期一般不超过五年。任期届满五个月前，应当向街道办事处、乡镇人民政府书面告知换届事宜。街道办事处、乡镇人民政府应当在业主委员会任期届满三个月前，指导成立业主委员会换届工作小组，并在任期届满前，由换届工作小组组织召开业主大会会议，选举产生新一届业主委员会。
换届工作小组由街道办事处、乡镇人民政府、居民委员会、村民委员会、现业主委员会代表和业主代表组成，人数为五至九人单数，其中业主代表由街道办事处、乡镇人民政府或者居民委员会、村民委员会组织业主推荐。换届工作小组组长由街道办事处、乡镇人民政府确定。
数量上限 · 「不超过五年」
-/
def check_95f0f617c283_20 := ceilingMet 5
theorem rule_95f0f617c283_20 (actual : Nat) : check_95f0f617c283_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_95f0f617c283_20 4, check_95f0f617c283_20 5, check_95f0f617c283_20 6) = (true, true, false) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第二十二条　物业管理区域内有下列情形之一的，街道办事处、乡镇人民政府应当在充分征求业主意见基础上，协调成立物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会可以由街道办事处、乡镇人民政府、居民委员会、村民委员会、公安派出所、建设单位、业主代表等七至十一人单数组成，其中业主代表不少于二分之一。
物业管理委员会负责人由街道办事处、乡镇人民政府确定。业主委员会选举产生后，物业管理委员会自行解散。
物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。物业管理委员会任期一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_95f0f617c283_22 := ceilingMet 3
theorem rule_95f0f617c283_22 (actual : Nat) : check_95f0f617c283_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_95f0f617c283_22 2, check_95f0f617c283_22 3, check_95f0f617c283_22 4) = (true, true, false) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第四十八条　违反本条例第二十四条规定，建设单位未通过政府公共资源交易平台或者其他公开招投标的方式选聘物业服务企业或者未经批准，擅自采用协议方式选聘物业服务企业的，由县级人民政府城市管理部门责令限期改正，给予警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_95f0f617c283_48 := ceilingMet 10000000
theorem rule_95f0f617c283_48 (actual : Nat) : check_95f0f617c283_48 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_95f0f617c283_48 9999999, check_95f0f617c283_48 10000000, check_95f0f617c283_48 10000001) = (true, true, false) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二十八条　在尚未实行收费管理的公共停车设施和路内停车泊位上，车辆持续停放时间不得超过七十二小时。
违反前款规定的，由城市管理行政执法部门、公安机关交通管理部门按照管理职责，通知机动车所有人或者驾驶人二十四小时内驶离。无法通知到机动车所有人、驾驶人或者机动车所有人、驾驶人收到通知后二十四小时内未驶离的，城市管理行政执法部门、公安机关交通管理部门可以将机动车拖移至指定地点停放，对机动车所有人或者驾驶人处二百元罚款。
数量上限 · 「不得超过七十二小时」
-/
def check_ee42c72bc1f9_28 := ceilingMet 72
theorem rule_ee42c72bc1f9_28 (actual : Nat) : check_ee42c72bc1f9_28 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_ee42c72bc1f9_28 71, check_ee42c72bc1f9_28 72, check_ee42c72bc1f9_28 73) = (true, true, false) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第二十四条　犬只收留场所应当遵守下列规定：
（一）对收留的犬只登记造册；
（二）采取免疫和必要的治疗措施；
（三）能确定养犬人的应当通知七日内认领，不能确定养犬人的应当通过网站、微信公众号等媒体发布招领公告且公告期不少于二十日；
（四）不得利用收留的犬只从事营利性活动；
（五）建立病死犬只处理台账和记录，并至少保存两年。
对逾期不认领和公告期满无人认领的犬只，犬只收留场所可以允许领养，或者按照有关规定处理。
领养人放弃饲养领养的犬只，应当送回犬只收留场所。
数量下限 · 「不少于二十日」
-/
def check_43cdc5e12ee2_24 := floorMet 20
theorem rule_43cdc5e12ee2_24 (actual : Nat) : check_43cdc5e12ee2_24 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_43cdc5e12ee2_24 19, check_43cdc5e12ee2_24 20, check_43cdc5e12ee2_24 21) = (false, true, true) := by decide

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文
第十二条　农药经营者和农药包装废弃物村级回收点、集中贮存点应当加强回收装置、贮存场所的管理和维护，不得擅自拆除或者关闭回收装置、贮存场所。
回收点设置、回收装置的数量和容量应当满足回收需要。回收装置、贮存场所应当设置统一的醒目标识。
农药包装废弃物应当妥善贮存，有防扬散、防流失、防渗漏等措施，不得露天存放。贮存时间不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_2746e1b58431_12 := ceilingMet 1
theorem rule_2746e1b58431_12 (actual : Nat) : check_2746e1b58431_12 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2746e1b58431_12 0, check_2746e1b58431_12 1, check_2746e1b58431_12 2) = (true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第二十七条　市、县城市管理行政执法部门应当加强对生活垃圾转运设施的管理，合理划分转运范围，优化资源配置。生活垃圾转运设施的设置和运行应当遵守下列规定：
（一）设置生活垃圾转运设施应当符合环境保护要求和技术规范；
（二）生活垃圾转运产生的渗滤液，应当按照国家、省水污染物排放标准处理后排放；
（三）生活垃圾在转运设施内应当密闭存放，存放时间不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_d3ef94b8b963_27 := ceilingMet 24
theorem rule_d3ef94b8b963_27 (actual : Nat) : check_d3ef94b8b963_27 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_d3ef94b8b963_27 23, check_d3ef94b8b963_27 24, check_d3ef94b8b963_27 25) = (true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第三十条　生活垃圾收集、运输、处置企业不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向城市管理行政执法部门提出申请，经同意后方可停业或者歇业。
城市管理行政执法部门应当在生活垃圾收集、运输、处置企业停业或者歇业前，落实保障及时收集、运输、处置生活垃圾的措施。
提前量 · 「提前六个月」
-/
def check_d3ef94b8b963_30 := leadDifference 6
theorem rule_d3ef94b8b963_30 (actual : Nat) : check_d3ef94b8b963_30 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_d3ef94b8b963_30 5, check_d3ef94b8b963_30 6, check_d3ef94b8b963_30 7) = (-1, 0, 1) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第十三条　各类建设项目，应当配套规划绿化用地，其绿地率应当达到下列标准：
（一）新建居住区不低于百分之四十；因旧城区改建，被征收人选择在改建地段进行房屋产权调换较多的居住区，不低于国家相关标准；
（二）城镇园林景观道路不低于百分之四十；道路红线宽度超过五十米的，不低于百分之三十；道路红线宽度在四十米以上、五十米以下的，不低于百分之二十五；道路红线宽度不满四十米的，不低于百分之二十；
（三）机关、团体、学校、医院、卫生疗养院、科研院所等单位和公共文化设施不低于百分之三十五，其中，传染病医院还应当建设宽度不少于五十米的防护绿地；
（四）商业中心、金融中心、仓储、交通枢纽、市政公用设施不低于百分之二十；工业建设项目不低于百分之十；有大气、噪声污染的厂矿企业单位不低于百分之三十；产生有毒有害气体等污染的工作场所，除符合国家环保标准外，还应当建设防护林带。
铁路、高速公路、河道两侧以及水工程周围应当按照国家规定配套建设防护林带。
城镇高压电线下适宜绿化的空地，应当按照规范要求实施绿化。
建设项目绿化用地面积达不到本条例规定比例的，城乡规划主管部门不得审定建设项目修建性详细规划。
数量下限 · 「不少于五十米」
-/
def check_28538618fb8a_13 := floorMet 50
theorem rule_28538618fb8a_13 (actual : Nat) : check_28538618fb8a_13 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_28538618fb8a_13 49, check_28538618fb8a_13 50, check_28538618fb8a_13 51) = (false, true, true) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第十五条　城镇道路应当栽植行道树。主干道行道树胸径不得小于十二厘米，其他道路行道树胸径不得小于八厘米。人行道的乔木覆盖率不得低于百分之七十。
行道树栽植应当符合行车视线、行车净空和行人通行的要求，不得影响道路交通安全、畅通。
城镇道路两侧红线外零星空地，由县（区）人民政府、开发区管理机构负责实施绿化建设。
比例下限 · 「不得低于百分之七十」
-/
def check_28538618fb8a_15 := fractionMin 70 100
theorem rule_28538618fb8a_15 (total part : Nat) :
    check_28538618fb8a_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_28538618fb8a_15 100 69, check_28538618fb8a_15 100 70, check_28538618fb8a_15 100 71, check_28538618fb8a_15 0 0, check_28538618fb8a_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第十六条　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化。
政府投资新建的平屋顶公共建筑，高度不超过五十米的，应当实施屋顶绿化。
室外公共停车场、停车位，具备绿化条件的，应当配植庇荫乔木、绿化隔离带、铺设植草地坪，建成林荫停车场。
城镇高架道路、轨道交通等市政公用设施应当实施垂直绿化。
城镇主干道两侧的实体围墙，应当拆除或者改造为透景围墙。
发展屋顶绿化、垂直绿化不得侵害他人合法权益或者影响建筑物安全和公共安全。屋顶绿化、垂直绿化工程应当按照有关规定报批。
数量上限 · 「不超过五十米」
-/
def check_28538618fb8a_16 := ceilingMet 50
theorem rule_28538618fb8a_16 (actual : Nat) : check_28538618fb8a_16 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_28538618fb8a_16 49, check_28538618fb8a_16 50, check_28538618fb8a_16 51) = (true, true, false) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第十九条　绿化工程的设计，应当选择抗逆性强、节水耐旱、抗污染、耐水湿的树种，优先选择符合本地自然条件的适生植物，推广种植市花、市树，体现生态要求和地方特色。
限制易产生飞絮的林木、花草大面积种植，已经种植的应当逐步更替。
乔木和灌木的覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之五十。
居住区内新栽植的乔木应当满足住宅建筑对通风、采光的要求，栽植中心点距离住宅建筑有窗立面不小于五米。
比例下限 · 「不得低于百分之五十」
-/
def check_28538618fb8a_19 := fractionMin 50 100
theorem rule_28538618fb8a_19 (total part : Nat) :
    check_28538618fb8a_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_28538618fb8a_19 100 49, check_28538618fb8a_19 100 50, check_28538618fb8a_19 100 51, check_28538618fb8a_19 0 0, check_28538618fb8a_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文
第三十条　违反本条例第二十六条第三款规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴、奖励的，由市、县（区）人民政府民政等部门责令退回，给予警告，并处骗取资金数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6bc60f43a4a2_30 := scaledBand 1 3
theorem rule_6bc60f43a4a2_30 (base paid : Nat) :
    check_6bc60f43a4a2_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6bc60f43a4a2_30 101 100, check_6bc60f43a4a2_30 101 101, check_6bc60f43a4a2_30 101 303, check_6bc60f43a4a2_30 101 304, check_6bc60f43a4a2_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第十八条　电梯维护保养单位应当履行下列义务：
（一）按照安全技术规范要求，定期对电梯进行维护保养，现场持证维护保养人员不得少于一人，并落实安全防护措施，保证作业安全。
（二）发现电梯不符合安全技术规范、存在事故隐患的，应当及时书面告知电梯使用单位并提出整改建议；发现使用未经定期检验、检验不合格、已报停报废以及存在其他严重事故隐患电梯的，应当及时向所在地市场监督管理部门报告。
（三）建立维护保养记录档案并保存四年以上。
（四）对电梯故障等情况及时详细记录。
（五）定期组织电梯维护保养人员安全教育和技能培训，培训记录存档备查。
（六）维护保养合同终止时应当向电梯使用单位出具电梯情况报告。
（七）法律、法规规定的其他义务。
数量下限 · 「不得少于一人」
-/
def check_ec22b26bd359_18 := floorMet 1
theorem rule_ec22b26bd359_18 (actual : Nat) : check_ec22b26bd359_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ec22b26bd359_18 0, check_ec22b26bd359_18 1, check_ec22b26bd359_18 2) = (false, true, true) := by decide

end LocalLaw.Supplement
