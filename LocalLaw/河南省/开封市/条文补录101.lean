import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第十六条　开封古城内新建建筑高度应当符合下列要求：
（一）历史文化街区核心保护范围、开封城墙二类建设控制地带内，新建建筑檐口高度不得超过七米；
（二）开封城墙三类建设控制地带、河湖水系沿岸五十米范围，新建建筑檐口高度不得超过十二米；
（三）龙亭大殿至祐国寺塔（铁塔）之间二百米宽视线通廊范围内，新建建筑屋脊高度不得超过十二米；
（四）除一、二、三项范围外，开封城墙内其他区域新建建筑檐口高度不得超过十五米；开封古城保护范围其他区域建筑高度按照文物保护单位的控制要求执行。
文物保护单位、历史文化街区的保护规划对建筑高度有控制要求的，应当符合其控制要求。
数量上限 · 「不得超过七米」
-/
def check_fdace2a45291_16 := ceilingMet 7
theorem rule_fdace2a45291_16 (actual : Nat) : check_fdace2a45291_16 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_fdace2a45291_16 6, check_fdace2a45291_16 7, check_fdace2a45291_16 8) = (true, true, false) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文
第七条　中小学校、幼儿园布局专项规划在报送审批前，市、县教育主管部门应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并将规划编制的依据、规划文本的主要内容和图纸等予以公告，公告时间不得少于三十日。市、县教育主管部门应当充分考虑相关单位、专家学者和公众的意见，并在报送审批的材料中附具意见采纳情况和理由。
数量下限 · 「不得少于三十日」
-/
def check_07ae270b0e0c_7 := floorMet 30
theorem rule_07ae270b0e0c_7 (actual : Nat) : check_07ae270b0e0c_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_07ae270b0e0c_7 29, check_07ae270b0e0c_7 30, check_07ae270b0e0c_7 31) = (false, true, true) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第十五条　在不影响行人、车辆通行的情况下，公安机关可以会同城市管理等部门根据交通运行状况和停车需求，在城市道路范围内施划停车泊位。
道路停车泊位投入使用的，公安机关应当提前十日向社会公告施划路段、停车时段、停车种类、是否收费等事项，并在该路段以显著标志公示。
公安机关应当对道路停车泊位的设置和使用情况定期组织评估，并根据评估情况动态调整，调整结果向社会公示。
施划道路停车泊位的，应当规范设置交通标线；撤销道路停车泊位的，应当及时清除交通标线。
提前量 · 「提前十日」
-/
def check_222aa06450e5_15 := leadDifference 10
theorem rule_222aa06450e5_15 (actual : Nat) : check_222aa06450e5_15 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_222aa06450e5_15 9, check_222aa06450e5_15 10, check_222aa06450e5_15 11) = (-1, 0, 1) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第三十四条　在公共停车场、向社会开放的专用停车场、道路停车泊位停放机动车应当遵守下列规定：
（一）按照允许停放的车辆类型停放车辆；
（二）停车入位，按道路顺行方向或者指定方向停放；
（三）不得违规占用无障碍停车泊位、电动汽车专用充电泊位；
（四）不得故意损坏停车设施、设备；
（五）时段性临时公共停车泊位按规定时段停车；
（六）免费公共停车场持续停车不得超过七日，在道路停车免费泊位持续停车不得超过四十八小时；
（七）服从管理人员指挥，按规定缴纳停车费；
（八）法律、法规的其他规定。
数量上限 · 「不得超过七日」
-/
def check_222aa06450e5_34 := ceilingMet 7
theorem rule_222aa06450e5_34 (actual : Nat) : check_222aa06450e5_34 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_222aa06450e5_34 6, check_222aa06450e5_34 7, check_222aa06450e5_34 8) = (true, true, false) := by decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文
第三十一条　城市供水单位应当保持不间断供水，不得擅自停止供水。
由于工程施工、设备维修、水质安全等原因确需停止供水或者降压供水的，城市供水单位应当报经当地人民政府城市供水行政主管部门同意，并提前二十四小时通知相关区域内用户，严格控制时长及范围。因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时通知用户，尽快恢复正常供水，并报告城市供水行政主管部门。在停止供水时有可能影响消防救援的，城市供水单位应当事先通知当地消防救援机构。
连续超过十二小时不能正常供水的，城市供水单位应当启动供水应急方案，保障居民基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_d585e90fe0a9_31 := leadDifference 24
theorem rule_d585e90fe0a9_31 (actual : Nat) : check_d585e90fe0a9_31 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_d585e90fe0a9_31 23, check_d585e90fe0a9_31 24, check_d585e90fe0a9_31 25) = (-1, 0, 1) := by decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文
第四十条　违反本条例第二十九条第三款规定的，由城市供水行政主管部门责令改正，可以处违法所得一倍以上三倍以下罚款；造成损失的，依法赔偿损失。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d585e90fe0a9_40 := scaledBand 1 3
theorem rule_d585e90fe0a9_40 (base paid : Nat) :
    check_d585e90fe0a9_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d585e90fe0a9_40 101 100, check_d585e90fe0a9_40 101 101, check_d585e90fe0a9_40 101 303, check_d585e90fe0a9_40 101 304, check_d585e90fe0a9_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第十二条　城市规划和建设，应当按照下列规定留足绿化用地：
（一）新建区内，每十平方公里应当规划预留至少一处占地面积十万平方米以上的综合性公园用地，每一平方公里应当规划预留至少一处占地面积五千平方米以上的公园绿地用地；
（二）新建区的绿地率不低于百分之三十五，人均公园绿地面积不少于九平方米；
（三）园林景观路绿地率不低于百分之四十，城市主干道不低于百分之二十，次干道不低于百分之十五；
（四）新建居住区（含居住小区、居住组团）的绿地率不低于百分之三十，其中集中绿地面积应占总用地面积的比率不低于百分之十；
（五）新建单位绿地率不低于百分之三十五；
（六）新建铁路、河渠两侧和湖泊沿岸的防护绿地宽度不少于三十米。
属于旧城改造区的，本条第一款第三、四、五项规定的指标可以降低五个百分点。
本条第一款第四、五项规定的工程建设用地范围内，无地下建筑物、构筑物的绿化用地面积达到其规划确定附属绿化用地面积百分之五十以上的，所建林荫停车场、屋顶花园可按一定比例计入该工程的附属绿化用地面积，具体标准由市人民政府制定。
数量下限 · 「不少于三十米」
-/
def check_025ff1eca78b_12 := floorMet 30
theorem rule_025ff1eca78b_12 (actual : Nat) : check_025ff1eca78b_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_025ff1eca78b_12 29, check_025ff1eca78b_12 30, check_025ff1eca78b_12 31) = (false, true, true) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第三十八条　建设单位违反本条例第十四条第二款规定，建设工程项目附属绿化工程未按照规定时间完成的，责令限期完成；逾期未完成的，对建设单位处以未完成绿地建设预算费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_025ff1eca78b_38 := scaledBand 1 3
theorem rule_025ff1eca78b_38 (base paid : Nat) :
    check_025ff1eca78b_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_025ff1eca78b_38 101 100, check_025ff1eca78b_38 101 101, check_025ff1eca78b_38 101 303, check_025ff1eca78b_38 101 304, check_025ff1eca78b_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第三十九条　违反本条例第十九条第一款规定，建设单位委托未取得相应资格证书的设计单位从事绿化工程设计的，对设计单位处以工程设计合同价款一倍以上二倍以下罚款，对建设单位处以工程合同价款百分之二以上百分之四以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_025ff1eca78b_39 := scaledBand 1 2
theorem rule_025ff1eca78b_39 (base paid : Nat) :
    check_025ff1eca78b_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_025ff1eca78b_39 101 100, check_025ff1eca78b_39 101 101, check_025ff1eca78b_39 101 202, check_025ff1eca78b_39 101 203, check_025ff1eca78b_39 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
