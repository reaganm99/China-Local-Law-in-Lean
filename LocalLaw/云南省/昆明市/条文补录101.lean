import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文
第二十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，印发会议，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ad2f08168a05_22 := moreThanHalf
theorem rule_ad2f08168a05_22 (total yes : Nat) :
    check_ad2f08168a05_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ad2f08168a05_22 6 3, check_ad2f08168a05_22 6 4, check_ad2f08168a05_22 5 3, check_ad2f08168a05_22 5 6, check_ad2f08168a05_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文
第四十二条　列入常务委员会会议议程的地方性法规案，有关委员会应当将法规草案通过昆明人大网、报刊或者其他媒体等多种形式向市人大代表、县（市、区）人民代表大会常务委员会、有关部门、专家和社会公开征求意见，主任会议决定不宜公布的除外。向社会公开征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_ad2f08168a05_42 := floorMet 30
theorem rule_ad2f08168a05_42 (actual : Nat) : check_ad2f08168a05_42 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ad2f08168a05_42 29, check_ad2f08168a05_42 30, check_ad2f08168a05_42 31) = (false, true, true) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ad2f08168a05_44 := moreThanHalf
theorem rule_ad2f08168a05_44 (total yes : Nat) :
    check_ad2f08168a05_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ad2f08168a05_44 6 3, check_ad2f08168a05_44 6 4, check_ad2f08168a05_44 5 3, check_ad2f08168a05_44 5 6, check_ad2f08168a05_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文
第八条　市人民代表大会会议必须有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_2a43a59234a9_8 := fractionMin 2 3
theorem rule_2a43a59234a9_8 (total part : Nat) :
    check_2a43a59234a9_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_2a43a59234a9_8 3 1, check_2a43a59234a9_8 3 2, check_2a43a59234a9_8 3 3, check_2a43a59234a9_8 0 0, check_2a43a59234a9_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文
第十七条　主席团主持市人民代表大会会议。
主席团会议应有三分之二以上的主席团成员出席，始得举行。
主席团的决定，应当以主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_2a43a59234a9_17 := moreThanHalf
theorem rule_2a43a59234a9_17 (total yes : Nat) :
    check_2a43a59234a9_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a43a59234a9_17 6 3, check_2a43a59234a9_17 6 4, check_2a43a59234a9_17 5 3, check_2a43a59234a9_17 5 6, check_2a43a59234a9_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文
第五十四条　市人民代表大会换届选举本级国家机关领导人员和省人民代表大会代表时，提名、酝酿候选人时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_2a43a59234a9_54 := floorMet 2
theorem rule_2a43a59234a9_54 (actual : Nat) : check_2a43a59234a9_54 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2a43a59234a9_54 1, check_2a43a59234a9_54 2, check_2a43a59234a9_54 3) = (false, true, true) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文
第七十五条　大会全体会议的表决，应当以全体代表的过半数通过。
会议表决的方式由主席团决定。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_2a43a59234a9_75 := moreThanHalf
theorem rule_2a43a59234a9_75 (total yes : Nat) :
    check_2a43a59234a9_75 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a43a59234a9_75 6 3, check_2a43a59234a9_75 6 4, check_2a43a59234a9_75 5 3, check_2a43a59234a9_75 5 6, check_2a43a59234a9_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第二十五条　再生资源回收经营者在收购生产性废旧金属时，应当查验、留存来源证明，对出售单位名称和个人姓名、住址、身份证号以及出售物品的名称、数量、规格、新旧程度等如实登记，登记资料保存期限不得少于2年，并按照有关规定及时录入治安管理信息系统。
数量下限 · 「不得少于2年」
-/
def check_95439ec4bd5f_25 := floorMet 2
theorem rule_95439ec4bd5f_25 (actual : Nat) : check_95439ec4bd5f_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95439ec4bd5f_25 1, check_95439ec4bd5f_25 2, check_95439ec4bd5f_25 3) = (false, true, true) := by decide

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文
第七条　人大街道工委会议每季度不少于一次。会议由人大街道工委主任召集，主任因故不能召集会议时可以委托副主任召集。
数量下限 · 「不少于一次」
-/
def check_40cac6144dfc_7 := floorMet 1
theorem rule_40cac6144dfc_7 (actual : Nat) : check_40cac6144dfc_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_40cac6144dfc_7 0, check_40cac6144dfc_7 1, check_40cac6144dfc_7 2) = (false, true, true) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第十三条　市级保护对象由所在地县（市、区）人民政府负责组织申报，经市自然资源规划行政主管部门和市文物行政主管部门组织专家论证并向社会公示后，由市人民政府批准公布。公示时间不得少于10个工作日。
市级保护对象的认定标准及申报材料参照国家、省的有关规定执行。
数量下限 · 「不得少于10个工作日」
-/
def check_1fb030bb8a9d_13 := floorMet 10
theorem rule_1fb030bb8a9d_13 (actual : Nat) : check_1fb030bb8a9d_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1fb030bb8a9d_13 9, check_1fb030bb8a9d_13 10, check_1fb030bb8a9d_13 11) = (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第三十六条　建设项目修建性详细规划、建设工程设计方案的总平面图，经城乡规划主管部门审查后，符合规划要求的，应当在批准前向社会公示，公示时间不得少于7个工作日。
建设工程施工前，建设单位或者个人应当将建设工程规划许可证和批准的总平面图，在施工现场和媒体上公布。
数量下限 · 「不得少于7个工作日」
-/
def check_56aa018d56cd_36 := floorMet 7
theorem rule_56aa018d56cd_36 (actual : Nat) : check_56aa018d56cd_36 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_56aa018d56cd_36 6, check_56aa018d56cd_36 7, check_56aa018d56cd_36 8) = (false, true, true) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第四十条　临时建筑物、构筑物批准使用期限不得超过二年。临时建筑物层数不得超过二层，高度不得超过六米，不得开发利用地下空间，并不得擅自改变使用性质。
临时建筑物、构筑物因城镇建设需要拆除或者使用期限届满的，建设单位应当无条件自行拆除，清场退地。
数量上限 · 「不得超过二年」
-/
def check_56aa018d56cd_40 := ceilingMet 2
theorem rule_56aa018d56cd_40 (actual : Nat) : check_56aa018d56cd_40 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_56aa018d56cd_40 1, check_56aa018d56cd_40 2, check_56aa018d56cd_40 3) = (true, true, false) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第五十六条　规划设计、勘测单位有下列行为之一的，由城管综合执法部门责令限期改正，分别处以合同约定的城乡规划编制费、建设工程设计和测量费一倍以上二倍以下罚款：
（一）未依法取得资质证书或者超越资质等级许可的范围承揽城乡规划编制工作、建设工程设计方案编制工作或者建设工程测量工作的；
（二）违反国家、省、市有关标准、规范、规定编制城乡规划、建设工程设计方案或者进行建设工程测量的；
（三）隐瞒真实情况，采取修改地形图和标注虚假尺寸等手段编制城乡规划、建设工程设计方案和进行建设工程测量的；
（四）提供虚假城乡规划编制成果、建设工程设计方案或者建设工程测量成果的；
（五）违反规划条件编制建设工程设计方案的；
（六）设计图纸内容与标明的技术经济指标不符的。
上列行为情节严重的，由城乡规划主管部门建议原发证机关降低资质等级或者吊销其资质证书；造成损失的，依法承担相应赔偿责任。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_56aa018d56cd_56 := scaledBand 1 2
theorem rule_56aa018d56cd_56 (base paid : Nat) :
    check_56aa018d56cd_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_56aa018d56cd_56 101 100, check_56aa018d56cd_56 101 101, check_56aa018d56cd_56 101 202, check_56aa018d56cd_56 101 203, check_56aa018d56cd_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第四十二条　再生水运营管理单位在经营过程中，应当做到装表计量，按量收费，不得擅自间断供水或者停止供水。因设施检修等原因需要停止供水的，应当提前二十四小时通知用水户。
提前量 · 「提前二十四小时」
-/
def check_07a174633bef_42 := leadDifference 24
theorem rule_07a174633bef_42 (actual : Nat) : check_07a174633bef_42 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_07a174633bef_42 23, check_07a174633bef_42 24, check_07a174633bef_42 25) = (-1, 0, 1) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第二十条　城市轨道交通工程完工后，城市轨道交通建设经营单位应当按照国家相关规定组织验收，开展不载客试运行，试运行期不得少于3个月。
数量下限 · 「不得少于3个月」
-/
def check_9fe057337e06_20 := floorMet 3
theorem rule_9fe057337e06_20 (actual : Nat) : check_9fe057337e06_20 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_9fe057337e06_20 2, check_9fe057337e06_20 3, check_9fe057337e06_20 4) = (false, true, true) := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文
第二十条　城市道路养护和维修工程应当遵守以下规定：
（一）养护和维修面积大于20平方米的，在开工7日前进行公示；
（二）在同一条道路两侧施工，分别进行；
（三）在作业区周围设置围栏，并在距来车方向不少于50米的地点设置危险警示标识；
（四）执行抢险任务时，施工车辆使用统一标志，在保证交通安全畅通的前提下，可以不受行驶线路、时限、行驶方向的限制；
（五）夜间作业时，施工人员穿戴反光工作服；
（六）在规定的时限内完工，并清除现场遗留物。
数量下限 · 「不少于50米」
-/
def check_683f3652a228_20 := floorMet 50
theorem rule_683f3652a228_20 (actual : Nat) : check_683f3652a228_20 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_683f3652a228_20 49, check_683f3652a228_20 50, check_683f3652a228_20 51) = (false, true, true) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文
第十五条　城市快速路两侧绿化宽度各不低于30米。城市轨道交通地面区间两侧绿化宽度各为15-30米，城市轨道交通高架下绿化宽度为15-30米。高压线走廊、污水处理厂、变电站等市政基础设施按照相关规定，应当建设10米以上的防护绿带。
数量下限 · 「不低于30米」
-/
def check_9068056a7dfd_15 := floorMet 30
theorem rule_9068056a7dfd_15 (actual : Nat) : check_9068056a7dfd_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9068056a7dfd_15 29, check_9068056a7dfd_15 30, check_9068056a7dfd_15 31) = (false, true, true) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十一条　巡游车车辆的经营许可期限为8年。新增巡游车车辆不得变更经营主体。现有巡游车车辆不得擅自变更经营主体，确需变更的，到客运出租汽车管理机构办理变更手续。
网约车车辆的经营许可期限自车辆注册登记之日起计算，最长不超过8年。
数量上限 · 「不超过8年」
-/
def check_b8e5cba23f30_11 := ceilingMet 8
theorem rule_b8e5cba23f30_11 (actual : Nat) : check_b8e5cba23f30_11 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_b8e5cba23f30_11 7, check_b8e5cba23f30_11 8, check_b8e5cba23f30_11 9) = (true, true, false) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第二十六条　劳动者因工作遭受事故伤害或者患职业病需要暂停工作接受工伤医疗的，在停工留薪期内，原工资不变，由用人单位按月支付。
停工留薪期一般不超过十二个月。伤情严重或者情况特殊的，经昆明市劳动能力鉴定委员会确认，可以适当延长，但延长期限不得超过十二个月。劳动者评定伤残等级后，停发原工资，按照有关规定享受伤残待遇。
数量上限 · 「不超过十二个月」
-/
def check_3aa9a383fe68_26 := ceilingMet 12
theorem rule_3aa9a383fe68_26 (actual : Nat) : check_3aa9a383fe68_26 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_3aa9a383fe68_26 11, check_3aa9a383fe68_26 12, check_3aa9a383fe68_26 13) = (true, true, false) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第二十二条　依法设置的户外广告设施和发布的户外广告受法律保护，任何单位和个人不得非法占用、擅自拆除、迁移、遮盖、损坏。因城市建设或者公共利益需要拆除户外广告设施的，应当提前三十日通知户外广告设施的经营者，并依法补偿。
提前量 · 「提前三十日」
-/
def check_9ba129a496f0_22 := leadDifference 30
theorem rule_9ba129a496f0_22 (actual : Nat) : check_9ba129a496f0_22 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_9ba129a496f0_22 29, check_9ba129a496f0_22 30, check_9ba129a496f0_22 31) = (-1, 0, 1) := by decide

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文
第十五条　村务公开监督小组的主要职责是列席村务公开工作会议；审查村务公开方案；监督村务公开方案的执行；征求村民对村务公开的意见和建议；每年至少一次向村民会议、村民小组会议报告监督情况。
数量下限 · 「至少一次」
-/
def check_b486ba50a4e7_15 := floorMet 1
theorem rule_b486ba50a4e7_15 (actual : Nat) : check_b486ba50a4e7_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b486ba50a4e7_15 0, check_b486ba50a4e7_15 1, check_b486ba50a4e7_15 2) = (false, true, true) := by decide

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文
第十六条　民主理财小组的主要职责是参与制定村民委员会、村民小组的财务计划和各项财务管理制度；参与重大财务事项的决策；监督村民委员会和村民小组的财务活动，否决不合理开支；每年至少一次向村民会议、村民小组会议报告民主理财情况。
数量下限 · 「至少一次」
-/
def check_b486ba50a4e7_16 := floorMet 1
theorem rule_b486ba50a4e7_16 (actual : Nat) : check_b486ba50a4e7_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b486ba50a4e7_16 0, check_b486ba50a4e7_16 1, check_b486ba50a4e7_16 2) = (false, true, true) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第五条　市、县（市、区）人民政府应当加强对流动人口服务管理工作的领导，协调解决流动人口服务管理工作中的重大问题，组织考核、奖惩，所需工作经费纳入财政预算予以保障。
市、县（市、区）人民政府应当设立流动人口服务管理机构，按照工作职责做好流动人口服务管理工作。
县（市、区）人民政府应当按照每500名流动人口不低于1名协管员的标准聘用专职协管员。专职协管员的聘用条件、程序及工作职责和管理办法由县（市、区）人民政府制定。
数量下限 · 「不低于1名」
-/
def check_3ea0235e0099_5 := floorMet 1
theorem rule_3ea0235e0099_5 (actual : Nat) : check_3ea0235e0099_5 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3ea0235e0099_5 0, check_3ea0235e0099_5 1, check_3ea0235e0099_5 2) = (false, true, true) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第十五条　按照国家消防技术标准设置火灾自动报警系统的，应当与城市消防远程监控系统的监控中心联网，联网设施不得擅自关闭或者拆除。
消防控制室实行二十四小时值班制度，每个班次的值班人员不得少于二人。
数量下限 · 「不得少于二人」
-/
def check_30b2145e9465_15 := floorMet 2
theorem rule_30b2145e9465_15 (actual : Nat) : check_30b2145e9465_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_30b2145e9465_15 1, check_30b2145e9465_15 2, check_30b2145e9465_15 3) = (false, true, true) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第三十二条　违反本条例第十六条第（六）、（七）、（八）、（十）项规定的，由清水海保护机构责令停止违法行为，可以处500元以下罚款。
罚款上限 · 「500元以下罚款」
-/
def check_09c65fb6cccb_32 := ceilingMet 50000
theorem rule_09c65fb6cccb_32 (actual : Nat) : check_09c65fb6cccb_32 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_09c65fb6cccb_32 49999, check_09c65fb6cccb_32 50000, check_09c65fb6cccb_32 50001) = (true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十七条　燃气经营者应当遵守下列规定：
（一）不得向无燃气经营许可证或者无燃气供应许可证的单位、个人提供用于燃气经营的气源；
（二）执行安全生产规章制度和安全操作规程，有完善的自检自查机制和完整的安全记录，建立健全设备、设施档案和用户档案；
（三）向社会公布业务流程、服务承诺、收费标准和全天24小时服务、抢修、投诉电话等信息，及时解决用户投诉，接受社会监督；
（四）每年对用户进行不少于一次的安全检查，记录检查情况，发现安全隐患的，及时告知用户并协助用户进行整改;
（五）按照燃气管理部门的要求报告安全生产情况；
（六）禁止伪造、涂改、抵押、出租、出借、转让燃气经营许可证和燃气供应许可证；
（七）法律、法规规定的其他要求。
数量下限 · 「不少于一次」
-/
def check_e1db376a4822_17 := floorMet 1
theorem rule_e1db376a4822_17 (actual : Nat) : check_e1db376a4822_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e1db376a4822_17 0, check_e1db376a4822_17 1, check_e1db376a4822_17 2) = (false, true, true) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十八条　经营管道燃气的，除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）向用户供应符合燃气安全、质量、压力和计量标准的燃气；
（二）建设调度、运行、维修和抢修控制指挥中心，建立燃气管网地理信息系统，及时更新并向燃气管理部门报送燃气管网设施现状等相关资料；
（三）因施工、检修等原因需要临时调整供气量或者暂停供气的，将作业时间和影响区域事先报告燃气管理部门，并提前48小时予以公告或者书面通知用户；
（四）恢复供气时，提前通知用户，不得在22时至凌晨6时期间通气。
提前量 · 「提前48小时」
-/
def check_e1db376a4822_18 := leadDifference 48
theorem rule_e1db376a4822_18 (actual : Nat) : check_e1db376a4822_18 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_e1db376a4822_18 47, check_e1db376a4822_18 48, check_e1db376a4822_18 49) = (-1, 0, 1) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第三十一条　前期物业服务合同期限最长不超过二年，具体期限在前期物业服务合同中约定。期限届满前三个月，由业主共同决定是否继续使用前期物业服务人。期限届满，业主与新物业服务人签订的物业服务合同生效之前，前期物业服务人继续提供服务；期限未满或者未约定前期物业服务期限，业主委员会与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
数量上限 · 「不超过二年」
-/
def check_d9b6de488bcc_31 := ceilingMet 2
theorem rule_d9b6de488bcc_31 (actual : Nat) : check_d9b6de488bcc_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d9b6de488bcc_31 1, check_d9b6de488bcc_31 2, check_d9b6de488bcc_31 3) = (true, true, false) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第四十三条　物业服务合同期限届满前六个月，业主委员会应当组织业主共同决定续聘或者另聘物业服务人，并将决定书面告知原物业服务人。原物业服务人接受续聘的，双方应当在物业服务合同届满前重新签订物业服务合同。物业服务人不接受续聘的，应当提前九十日书面告知业主委员会。
物业服务合同期限届满前、业主未共同作出续聘或者另聘物业服务人决定前，物业服务人应当按照原合同继续提供服务，任何一方提出终止合同的，应当提前六十日书面告知对方。
提前量 · 「提前九十日」
-/
def check_d9b6de488bcc_43 := leadDifference 90
theorem rule_d9b6de488bcc_43 (actual : Nat) : check_d9b6de488bcc_43 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_d9b6de488bcc_43 89, check_d9b6de488bcc_43 90, check_d9b6de488bcc_43 91) = (-1, 0, 1) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第四十五条　本市建立应急物业服务机制。物业管理区域突发失管状态时，乡（镇）人民政府、街道办事处应当组织有关单位确定应急物业服务人，提供水、电、气、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，乡（镇）人民政府、街道办事处应当将服务的内容、期限、费用等相关内容在物业管理区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，乡（镇）人民政府、街道办事处应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_d9b6de488bcc_45 := ceilingMet 6
theorem rule_d9b6de488bcc_45 (actual : Nat) : check_d9b6de488bcc_45 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d9b6de488bcc_45 5, check_d9b6de488bcc_45 6, check_d9b6de488bcc_45 7) = (true, true, false) := by decide

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文
第十二条　国家机关、企事业单位、村（居）民委员会应当每年动员和组织本单位或者本居住区的适龄健康公民参加献血。
大中专院校制定鼓励措施，每年组织在校学生率先献血。
工会、共青团、妇联和红十字会等人民团体应当宣传、推动无偿献血工作，每年组织献血活动不少于两次。
鼓励公民参加献血志愿服务；鼓励国家机关、企事业单位、社会团体和大中专院校组建献血志愿服务组织。
数量下限 · 「不少于两次」
-/
def check_3ec540925055_12 := floorMet 2
theorem rule_3ec540925055_12 (actual : Nat) : check_3ec540925055_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3ec540925055_12 1, check_3ec540925055_12 2, check_3ec540925055_12 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第十六条　生猪定点屠宰厂（场）应当建立生猪进厂（场）查验登记制度，依法查验检疫证明等文件，利用信息化手段核实相关信息，如实记录屠宰生猪的来源、数量、检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证。发现伪造、变造检疫证明的，应当及时报告当地人民政府农业农村主管部门。发生动物疫情时，还应当查验、记录运输车辆基本情况。记录、凭证保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_a2b58e7ec9d4_16 := floorMet 2
theorem rule_a2b58e7ec9d4_16 (actual : Nat) : check_a2b58e7ec9d4_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2b58e7ec9d4_16 1, check_a2b58e7ec9d4_16 2, check_a2b58e7ec9d4_16 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第十七条　生猪定点屠宰厂（场）接受委托屠宰的，应当与委托人签订委托屠宰协议，明确生猪产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_a2b58e7ec9d4_17 := floorMet 2
theorem rule_a2b58e7ec9d4_17 (actual : Nat) : check_a2b58e7ec9d4_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2b58e7ec9d4_17 1, check_a2b58e7ec9d4_17 2, check_a2b58e7ec9d4_17 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第二十二条　生猪定点屠宰厂（场）应当建立生猪产品出厂（场）记录制度，如实记录出厂（场）生猪产品的名称、规格、数量、检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（场）日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。记录、凭证保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_a2b58e7ec9d4_22 := floorMet 2
theorem rule_a2b58e7ec9d4_22 (actual : Nat) : check_a2b58e7ec9d4_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2b58e7ec9d4_22 1, check_a2b58e7ec9d4_22 2, check_a2b58e7ec9d4_22 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第二十五条　生猪定点屠宰厂（场）应当建立病死生猪及病害生猪产品无害化处理制度，对屠宰前确认的病死生猪、病害生猪、屠宰过程中经检疫或者肉品品质检验确认为不合格的生猪产品，以及其他应当进行无害化处理的生猪及其产品及时进行无害化处理。无害化处理记录保存期限不得少于2年。
生猪定点屠宰厂（场）对病害生猪及生猪产品进行无害化处理的费用和损失，由市、县（市、区）人民政府结合本地实际予以适当补贴。
数量下限 · 「不得少于2年」
-/
def check_a2b58e7ec9d4_25 := floorMet 2
theorem rule_a2b58e7ec9d4_25 (actual : Nat) : check_a2b58e7ec9d4_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2b58e7ec9d4_25 1, check_a2b58e7ec9d4_25 2, check_a2b58e7ec9d4_25 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第二十九条　从事生猪产品销售、肉食品生产加工的单位和个人以及餐饮服务经营者、集中用餐单位生产经营的生猪产品，必须是生猪定点屠宰厂（场）经检疫和肉品品质检验合格的生猪产品，并附有动物检疫合格证明和肉品品质检验合格证明。
从事生猪产品销售的单位和个人应当建立进货查验记录制度，如实记录生猪产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。登记记录和凭证保存期限不得少于6个月。
数量下限 · 「不得少于6个月」
-/
def check_a2b58e7ec9d4_29 := floorMet 6
theorem rule_a2b58e7ec9d4_29 (actual : Nat) : check_a2b58e7ec9d4_29 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_a2b58e7ec9d4_29 5, check_a2b58e7ec9d4_29 6, check_a2b58e7ec9d4_29 7) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第三十五条　市、县（市、区）人民政府农业农村主管部门进行监督检查时，监督检查人员不得少于2人，并应当出示有效的执法证件。
对市、县（市、区）人民政府农业农村主管部门依法进行的监督检查，有关单位和个人应当予以配合，不得拒绝和阻挠。
数量下限 · 「不得少于2人」
-/
def check_a2b58e7ec9d4_35 := floorMet 2
theorem rule_a2b58e7ec9d4_35 (actual : Nat) : check_a2b58e7ec9d4_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2b58e7ec9d4_35 1, check_a2b58e7ec9d4_35 2, check_a2b58e7ec9d4_35 3) = (false, true, true) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第三十七条　生猪定点屠宰厂（场）依照本条例规定应当召回生猪产品而不召回的，由市、县（市、区）人民政府农业农村主管部门责令召回，停止屠宰；拒不召回或者拒不停止屠宰的，责令停业整顿，没收生猪产品和违法所得；货值金额不足1万元的，并处5万元以上10万元以下的罚款；货值金额1万元以上的，并处货值金额10倍以上20倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下的罚款；情节严重的，由市人民政府吊销生猪定点屠宰证书，收回生猪定点屠宰标志牌。
委托人拒不执行召回规定的，依照前款规定处罚。
倍数罚款 · 「10倍以上20倍以下的罚款」
-/
def check_a2b58e7ec9d4_37 := scaledBand 10 20
theorem rule_a2b58e7ec9d4_37 (base paid : Nat) :
    check_a2b58e7ec9d4_37 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_a2b58e7ec9d4_37 101 1009, check_a2b58e7ec9d4_37 101 1010, check_a2b58e7ec9d4_37 101 2020, check_a2b58e7ec9d4_37 101 2021, check_a2b58e7ec9d4_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文
第十四条　参加本市职工基本医疗保险的人员达到法定退休年龄时，累计缴费年限男性不少于30年、女性不少于25年，且在本市的累计缴费年限不少于10年，退休后不再缴纳职工基本医疗保险费，继续享受职工基本医疗保险待遇；未达到缴费年限的，可以按照规定一次性补足基本医疗保险费后，享受退休职工基本医疗保险待遇；也可以选择按照在职职工缴费至规定年限后，再享受退休职工基本医疗保险待遇；属特殊人才引进的，按照有关规定执行。
职工跨统筹地区就业的，其职工基本医疗保险关系随本人转移，原职工基本医疗保险缴费年限累计计算。
数量下限 · 「不少于30年」
-/
def check_b32455d340b4_14 := floorMet 30
theorem rule_b32455d340b4_14 (actual : Nat) : check_b32455d340b4_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b32455d340b4_14 29, check_b32455d340b4_14 30, check_b32455d340b4_14 31) = (false, true, true) := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第三十二条　80周岁以上老年人持居民身份证或者老年优待证等有效证件进入公园、旅游景区（点）的，可以带1名陪护人员免费进入。
年满80周岁不满100周岁的老年人享受高龄保健补助；年满100周岁的老年人为寿星老人，享受长寿补助，由民政部门颁发百岁寿星荣誉证。
补助标准由民政、财政部门拟定，报市、县（市、区）人民政府批准实施，并根据经济社会发展状况逐步提高。
年满周岁 · 「年满80周岁」
-/
def check_5e3c948f57b0_32 := floorMet 80
theorem rule_5e3c948f57b0_32 (actual : Nat) : check_5e3c948f57b0_32 actual = true ↔ 80 - actual = 0 :=
  floor_gap 80 actual
example : (check_5e3c948f57b0_32 79, check_5e3c948f57b0_32 80, check_5e3c948f57b0_32 81) = (false, true, true) := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第四十五条　市、县（市、区）人民政府应当将老年医疗保健纳入基层医疗卫生服务内容。
基层医疗卫生服务机构应当建立老年人健康档案，提供家庭医生签约、家庭病床等服务，每年为老年人免费常规体检1次，为年满100周岁的老年人每半年免费体检1次，开展定点、巡回或者上门为老年人提供医疗护理、保健康复、心理咨询、安宁疗护等全生命周期服务。
有条件的二级以上综合医院应当开设老年医疗科，增加老年病床数量，开展老年慢性病防治和康复护理。
年满周岁 · 「年满100周岁」
-/
def check_5e3c948f57b0_45 := floorMet 100
theorem rule_5e3c948f57b0_45 (actual : Nat) : check_5e3c948f57b0_45 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_5e3c948f57b0_45 99, check_5e3c948f57b0_45 100, check_5e3c948f57b0_45 101) = (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十一条　上道路行驶的电动自行车应当符合下列要求：
（一）经本市公安机关交通管理部门办理注册登记；
（二）在规定位置悬挂号牌；
（三）驾驶人年满16周岁。
年满周岁 · 「年满16周岁」
-/
def check_fbea430a187b_41 := floorMet 16
theorem rule_fbea430a187b_41 (actual : Nat) : check_fbea430a187b_41 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_fbea430a187b_41 15, check_fbea430a187b_41 16, check_fbea430a187b_41 17) = (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十条　销售未列入产品目录电动自行车的，由工商行政管理部门责令停止销售，没收违法销售的车辆和违法所得，并处违法销售车辆货值金额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_fbea430a187b_70 := scaledBand 1 3
theorem rule_fbea430a187b_70 (base paid : Nat) :
    check_fbea430a187b_70 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fbea430a187b_70 101 100, check_fbea430a187b_70 101 101, check_fbea430a187b_70 101 303, check_fbea430a187b_70 101 304, check_fbea430a187b_70 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
