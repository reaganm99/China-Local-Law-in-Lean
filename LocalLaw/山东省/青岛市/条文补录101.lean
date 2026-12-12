import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文
第二十五条　承办单位应当自代表建议、批评和意见交办之日起三个月内答复代表；涉及面广、办理难度大需要延长答复期限的，经市人民代表大会常务委员会代表工作机构同意，承办单位可以延期答复，但自交办之日起最长不得超过六个月，并及时向代表说明情况。
数量上限 · 「最长不得超过六个月」
-/
def check_7c242b95790f_25 := ceilingMet 6
theorem rule_7c242b95790f_25 (actual : Nat) : check_7c242b95790f_25 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7c242b95790f_25 5, check_7c242b95790f_25 6, check_7c242b95790f_25 7) = (true, true, false) := by decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文
第二十三条　价格行政执法人员在执法过程中，应当遵守下列规定:
（一）执法人员不得少于两人；
（二）规范着装，佩戴执法标志，出示有效执法证件；
（三）不得泄露国家秘密、商业秘密和个人隐私；
（四）法律、法规的其他规定。
数量下限 · 「不得少于两人」
-/
def check_236e3f1c5b66_23 := floorMet 2
theorem rule_236e3f1c5b66_23 (actual : Nat) : check_236e3f1c5b66_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_236e3f1c5b66_23 1, check_236e3f1c5b66_23 2, check_236e3f1c5b66_23 3) = (false, true, true) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第三十条　供热单位对供热设施充水试压，必须明确充水试压时间，并提前七日通知用户。充水试压时，出现室内供热设施漏水等异常情况，用户可以要求供热单位进行检修，供热单位应当及时进行检修。
提前量 · 「提前七日」
-/
def check_9ebeece0cf03_30 := leadDifference 7
theorem rule_9ebeece0cf03_30 (actual : Nat) : check_9ebeece0cf03_30 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_9ebeece0cf03_30 6, check_9ebeece0cf03_30 7, check_9ebeece0cf03_30 8) = (-1, 0, 1) := by decide

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文
第十二条　单位义务植树的当年成活率不得低于百分之八十五。义务植树任务的完成情况，由绿化委员会组织义务植树行政主管部门检查验收。
比例下限 · 「不得低于百分之八十五」
-/
def check_b79f90264988_12 := fractionMin 85 100
theorem rule_b79f90264988_12 (total part : Nat) :
    check_b79f90264988_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_b79f90264988_12 100 84, check_b79f90264988_12 100 85, check_b79f90264988_12 100 86, check_b79f90264988_12 0 0, check_b79f90264988_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文
第二十条　公共体育场地设施应当向公众开放，开放时间应当符合国家、省有关规定，与当地公众的工作、学习时间适当错开，并在公休日、国家法定节假日、学校寒暑假延长开放时间。
因维修、保养等原因需要暂时停止开放的，应当提前七日向社会公告，涉及重大安全隐患等紧急情况除外。
提前量 · 「提前七日」
-/
def check_ee8c890a4a03_20 := leadDifference 7
theorem rule_ee8c890a4a03_20 (actual : Nat) : check_ee8c890a4a03_20 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_ee8c890a4a03_20 6, check_ee8c890a4a03_20 7, check_ee8c890a4a03_20 8) = (-1, 0, 1) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文
第四十六条　违反本条例规定，擅自改变公共体育场地设施用途的，由体育行政部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得二倍以上五倍以下罚款；没有违法所得或者违法所得不足五千元的，可以处一万元以下罚款；对负有责任的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_ee8c890a4a03_46 := scaledBand 2 5
theorem rule_ee8c890a4a03_46 (base paid : Nat) :
    check_ee8c890a4a03_46 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ee8c890a4a03_46 101 201, check_ee8c890a4a03_46 101 202, check_ee8c890a4a03_46 101 505, check_ee8c890a4a03_46 101 506, check_ee8c890a4a03_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第二十九条　违反本条例第八条有关规定的,由公路管理机构责令停止违法行为,可以处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_f40cfcc2e551_29 := ceilingMet 500000
theorem rule_f40cfcc2e551_29 (actual : Nat) : check_f40cfcc2e551_29 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_f40cfcc2e551_29 499999, check_f40cfcc2e551_29 500000, check_f40cfcc2e551_29 500001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十条　有下列行为之一的,由公路管理机构责令停止违法行为
,可以处三万元以下的罚款:
(一)违反本条例第九条、第十条规定,从事危及公路安全的作业的;
(二)违反本条例第十二条规定,铁轮车、履带车和其他可能损害路面的机具擅自在公路上行驶的;
(三)违反本条例第十三条规定,未经同意或者未按照公路工程技术标准要求修建桥梁、渡槽或者架设、埋设管线、电缆等设施的;
(四)违反本条例第十四条规定 ,擅自占用、挖掘公路的。
罚款上限 · 「三万元以下的罚款」
-/
def check_f40cfcc2e551_30 := ceilingMet 3000000
theorem rule_f40cfcc2e551_30 (actual : Nat) : check_f40cfcc2e551_30 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_f40cfcc2e551_30 2999999, check_f40cfcc2e551_30 3000000, check_f40cfcc2e551_30 3000001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十二条　违反本条例第十六条规定,擅自在公路用地内设置非公路标志或者广告设施的,由公路管理机构责令拆除,可以处二万元以下的罚款。逾期不拆除的,由公路管理机构组织拆除,所需费用由设置者承担。
罚款上限 · 「二万元以下的罚款」
-/
def check_f40cfcc2e551_32 := ceilingMet 2000000
theorem rule_f40cfcc2e551_32 (actual : Nat) : check_f40cfcc2e551_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f40cfcc2e551_32 1999999, check_f40cfcc2e551_32 2000000, check_f40cfcc2e551_32 2000001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十三条　违反本条例第十七条规定,未经批准在公路上增设平交道口的,由公路管理机构责令恢复原状,可以处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_f40cfcc2e551_33 := ceilingMet 5000000
theorem rule_f40cfcc2e551_33 (actual : Nat) : check_f40cfcc2e551_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f40cfcc2e551_33 4999999, check_f40cfcc2e551_33 5000000, check_f40cfcc2e551_33 5000001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十四条　违反本条例第二十条规定,造成公路损坏未报告的,公路管理机构可以处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_f40cfcc2e551_34 := ceilingMet 100000
theorem rule_f40cfcc2e551_34 (actual : Nat) : check_f40cfcc2e551_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f40cfcc2e551_34 99999, check_f40cfcc2e551_34 100000, check_f40cfcc2e551_34 100001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十五条　违反本条例第二十四条、第二十五条规定,擅自在公路建筑控制区范围内修建建筑物、地面构筑物或者擅自埋设管线、电缆设施或者擅自翻建、改建原有建筑物及地面构筑物的,由公路管理机构责令其限期拆除,可以处五万元以下的罚款。逾期不拆除的,由公路管理机构组织拆除,所需费用由建筑者、构筑者承担。
罚款上限 · 「五万元以下的罚款」
-/
def check_f40cfcc2e551_35 := ceilingMet 5000000
theorem rule_f40cfcc2e551_35 (actual : Nat) : check_f40cfcc2e551_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f40cfcc2e551_35 4999999, check_f40cfcc2e551_35 5000000, check_f40cfcc2e551_35 5000001) = (true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第三十六条　违反本条例第二十六条、第二十七条有关规定的,由公路管理机构责令停止违法行为,可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_f40cfcc2e551_36 := ceilingMet 3000000
theorem rule_f40cfcc2e551_36 (actual : Nat) : check_f40cfcc2e551_36 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_f40cfcc2e551_36 2999999, check_f40cfcc2e551_36 3000000, check_f40cfcc2e551_36 3000001) = (true, true, false) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文
第十四条　地方性法规草案表决稿由主席团提请大会全体会议表决，全体代表的过半数通过。表决前，法制委员会向全体会议作审议结果的报告。
过半数 · 「过半数」
-/
def check_031b63057dbd_14 := moreThanHalf
theorem rule_031b63057dbd_14 (total yes : Nat) :
    check_031b63057dbd_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_031b63057dbd_14 6 3, check_031b63057dbd_14 6 4, check_031b63057dbd_14 5 3, check_031b63057dbd_14 5 6, check_031b63057dbd_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文
第二十五条　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议对地方性法规草案修改稿进行审议。
地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过。表决前，法制委员会向全体会议作草案修改稿修改情况的说明。
过半数 · 「过半数」
-/
def check_031b63057dbd_25 := moreThanHalf
theorem rule_031b63057dbd_25 (total yes : Nat) :
    check_031b63057dbd_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_031b63057dbd_25 6 3, check_031b63057dbd_25 6 4, check_031b63057dbd_25 5 3, check_031b63057dbd_25 5 6, check_031b63057dbd_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文
第三十九条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_031b63057dbd_39 := moreThanHalf
theorem rule_031b63057dbd_39 (total yes : Nat) :
    check_031b63057dbd_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_031b63057dbd_39 6 3, check_031b63057dbd_39 6 4, check_031b63057dbd_39 5 3, check_031b63057dbd_39 5 6, check_031b63057dbd_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第十一条　人力资源和社会保障行政部门对职业中介机构遵守职业中介规定的情况实施监察，依法纠正和查处下列行为：
（一）未经许可从事职业中介活动的；
（二）提供虚假就业信息的；
（三）为无合法证照的用人单位提供职业中介服务的；
（四）介绍未满十六周岁的未成年人就业的；
（五）扣押劳动者居民身份证和其他证件，或者向劳动者收取押金的；
（六）违法收取职业中介服务费用的；
（七）其他违反法律、法规、规章关于职业中介规定的行为。
未满周岁 · 「未满十六周岁」
-/
def check_fd76a97fb452_11 := younger 16
theorem rule_fd76a97fb452_11 (actual : Nat) : check_fd76a97fb452_11 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_fd76a97fb452_11 15, check_fd76a97fb452_11 16, check_fd76a97fb452_11 17) = (true, false, false) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第十五条　对列入历史建筑和传统风貌建筑初选名单的建筑物、构筑物实行预保护。市、区（市）保护主管部门应当书面通知建筑物、构筑物的所有权人、管理人、使用人。
预保护期限最长为一年。在预保护期内，任何单位和个人不得破坏、拆除预保护对象。预保护期满后，预保护措施自行失效。
数量上限 · 「最长为一年」
-/
def check_be1e75f810e4_15 := ceilingMet 1
theorem rule_be1e75f810e4_15 (actual : Nat) : check_be1e75f810e4_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_be1e75f810e4_15 0, check_be1e75f810e4_15 1, check_be1e75f810e4_15 2) = (true, true, false) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第三十二条　国有历史建筑和传统风貌建筑通过出租方式进行合理利用的，应当按照有关规定实行公开招租，租赁期限最长为二十年。对于特殊情况不适宜公开招租的，经市、区（市）人民政府批准，可以直接协议出租。作为公益类使用的，可以按照规定减免租金。
数量上限 · 「最长为二十年」
-/
def check_be1e75f810e4_32 := ceilingMet 20
theorem rule_be1e75f810e4_32 (actual : Nat) : check_be1e75f810e4_32 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_be1e75f810e4_32 19, check_be1e75f810e4_32 20, check_be1e75f810e4_32 21) = (true, true, false) := by decide

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文
第十五条　对违反本办法第九条、第十条或第十一条规定的,由市和区（市）古树名木管理部门视不同情节,予以处罚:
(一)未造成古树名木损伤的,给予警告或五十元以下罚款;
 (二)已造成古树名木损伤的,对单位罚款五百元至二千元;对个人罚款五十元至二百元;
(三)致古树名木死亡的,除责令其按一般树木价值的十五倍至二十倍赔偿损失外,并对单位罚款五千元至一万元;对个人罚款一千元至二千元。
罚款上限 · 「五十元以下罚款」
-/
def check_1a04b8594d5d_15 := ceilingMet 5000
theorem rule_1a04b8594d5d_15 (actual : Nat) : check_1a04b8594d5d_15 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_1a04b8594d5d_15 4999, check_1a04b8594d5d_15 5000, check_1a04b8594d5d_15 5001) = (true, true, false) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第九条　拟征收房屋范围公布后，有关部门应当暂停办理该范围内的以下手续：
（一）新建、改建房屋;
（二）改变房屋和土地用途;
（三）房屋权属分割和抵押；
（四）新增工商营业登记或者其他社会组织登记；
（五）分立公有房屋承租关系；
（六）其他可能导致不当增加补偿费用的行为。
房屋征收部门应当将前款所列事项在拟征收房屋范围内公告，并书面通知相关部门。公告和书面通知应当载明暂停期限。暂停期限最长不得超过一年。
相关部门违反本条规定的，应当依法撤销相关手续。因房屋征收范围内的单位、个人或者相关部门违反本条规定而不当增加的补偿费用，不予补偿。
数量上限 · 「最长不得超过一年」
-/
def check_a5073362bb07_9 := ceilingMet 1
theorem rule_a5073362bb07_9 (actual : Nat) : check_a5073362bb07_9 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a5073362bb07_9 0, check_a5073362bb07_9 1, check_a5073362bb07_9 2) = (true, true, false) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第十一条　市或者区（市）人民政府应当组织发展改革、建设、规划、国土资源、房管、财政、政府法制等有关部门对征收补偿方案进行论证，并在拟征收房屋范围内公布，征求公众意见。征求意见期限不得少于三十日。
区人民政府应当将经过论证的征收补偿方案在公布前报市房屋征收部门审查。
数量下限 · 「不得少于三十日」
-/
def check_a5073362bb07_11 := floorMet 30
theorem rule_a5073362bb07_11 (actual : Nat) : check_a5073362bb07_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a5073362bb07_11 29, check_a5073362bb07_11 30, check_a5073362bb07_11 31) = (false, true, true) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第五十一条　本条例规定在拟征收范围内或者征收范围内公布、公告、公示相关事项的，应当采用资料发放、信息张贴、信息资料查询等便于被征收人以及其他利害关系人知晓的方式；采用张贴方式的，张贴期限不得少于五日。
数量下限 · 「不得少于五日」
-/
def check_a5073362bb07_51 := floorMet 5
theorem rule_a5073362bb07_51 (actual : Nat) : check_a5073362bb07_51 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a5073362bb07_51 4, check_a5073362bb07_51 5, check_a5073362bb07_51 6) = (false, true, true) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第十五条　城乡规划报送审批前，应当将城乡规划草案予以公告，并采取论证会、听证会或者其他方式，征求有关单位、专家和公众的意见。公告的时间不得少于三十日，公告的场所和时间应当提前三日在政府网站、报纸等媒体发布。
数量下限 · 「不得少于三十日」
-/
def check_01de1bcc0d36_15 := floorMet 30
theorem rule_01de1bcc0d36_15 (actual : Nat) : check_01de1bcc0d36_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_01de1bcc0d36_15 29, check_01de1bcc0d36_15 30, check_01de1bcc0d36_15 31) = (false, true, true) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第三十四条　严格控制临时建设。因工程建设、公共服务确需进行临时建设的，应当经城乡规划主管部门批准。临时建设影响近期建设规划或者控制性详细规划的实施以及影响公共安全、公共卫生和公共交通的，不得批准。
临时建筑的使用期限不得超过二年，历史城区和风景名胜区保护范围内临时建筑的使用期限不得超过一年。
临时建筑期满需要继续使用的，可以申请延长使用期限一次。延长期限不得超过一年。
数量上限 · 「不得超过二年」
-/
def check_01de1bcc0d36_34 := ceilingMet 2
theorem rule_01de1bcc0d36_34 (actual : Nat) : check_01de1bcc0d36_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_01de1bcc0d36_34 1, check_01de1bcc0d36_34 2, check_01de1bcc0d36_34 3) = (true, true, false) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第三十九条　建设项目可能影响相邻居住环境、公共利益或者与较大范围公众利益密切相关的，城乡规划主管部门应当在作出规划许可决定前，将建设项目的规划选址、设计方案等内容，在规划展示固定场所和政府网站进行公示，并提前二日在建设项目所在地及其周边对公示的场所和时间进行公告。
公示期限不得少于七日。公示时间不计入许可期限。
数量下限 · 「不得少于七日」
-/
def check_01de1bcc0d36_39 := floorMet 7
theorem rule_01de1bcc0d36_39 (actual : Nat) : check_01de1bcc0d36_39 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_01de1bcc0d36_39 6, check_01de1bcc0d36_39 7, check_01de1bcc0d36_39 8) = (false, true, true) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第五十六条　对历史城区、历史文化街区内的建设项目，市城乡规划主管部门在作出规划许可决定前，应当向社会公示，组织专家论证，并提请历史文化名城保护委员会审议。公示期限不得少于二十日。公示时间、专家论证时间和历史文化名城保护委员会的审议时间不计入许可期限。
对历史城区、历史文化街区内的危旧房屋进行改造，不得破坏其原有风貌、格局和形态。建设单位或者个人在办理规划许可前，应当委托具有甲级规划编制资质的单位，对建设项目进行传统格局和历史风貌影响的评估，并向市城乡规划主管部门提交评估报告。
数量下限 · 「不得少于二十日」
-/
def check_01de1bcc0d36_56 := floorMet 20
theorem rule_01de1bcc0d36_56 (actual : Nat) : check_01de1bcc0d36_56 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_01de1bcc0d36_56 19, check_01de1bcc0d36_56 20, check_01de1bcc0d36_56 21) = (false, true, true) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第四十九条　违反本条例规定，居民用户未按照规定交纳水费的，由市供水管理机构或者区（市）城市供水行政主管部门责令限期改正；情节严重的，经市、区（市）人民政府批准，可以在一定时间内停止供水。单位用户在接到水费催交通知后超过十五日无正当理由仍未交纳水费的,供水企业可以按照合同约定停止供水。供水企业按照合同约定停止供水的,应当报市供水管理机构或者区（市）城市供水行政主管部门备案。
停止供水的，供水企业应当提前四十八小时通知用户。用户交纳水费和违约金后,供水企业应当于二十四小时内恢复对其供水。
提前量 · 「提前四十八小时」
-/
def check_4b925ffb6665_49 := leadDifference 48
theorem rule_4b925ffb6665_49 (actual : Nat) : check_4b925ffb6665_49 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_4b925ffb6665_49 47, check_4b925ffb6665_49 48, check_4b925ffb6665_49 49) = (-1, 0, 1) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第二十条　城市公共汽车客运线路经营权期限最长为八年。
客运经营者在经营权期限内拟终止经营的,应当提前三个月报市道路运输管理机构或者县级市城市公共汽车客运管理部门批准;未经批准,不得停运。
数量上限 · 「最长为八年」
-/
def check_aad1d9883f2f_20 := ceilingMet 8
theorem rule_aad1d9883f2f_20 (actual : Nat) : check_aad1d9883f2f_20 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_aad1d9883f2f_20 7, check_aad1d9883f2f_20 8, check_aad1d9883f2f_20 9) = (true, true, false) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第二十一条　客运经营者有下列情形之一的,由市道路运输管理机构、县级市城市公共汽车客运管理部门终止城市公共汽车客运线路经营合同,注销其线路经营权:
（一）领取城市公共汽车客运线路经营权证书满三个月尚未开展经营活动的;
（二）擅自停运或者终止经营的;
（三）达不到合同规定的各项营运服务指标,经整改仍达不到要求的;
（四）丧失本条例第十四条规定的条件之一的。
城市公共汽车客运线路经营权依照前款规定被注销的,市道路运输管理机构、县级市城市公共汽车客运管理部门可以指定其他客运经营者对该线路实行临时经营,但临时经营期限最长不得超过六个月。
数量上限 · 「最长不得超过六个月」
-/
def check_aad1d9883f2f_21 := ceilingMet 6
theorem rule_aad1d9883f2f_21 (actual : Nat) : check_aad1d9883f2f_21 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_aad1d9883f2f_21 5, check_aad1d9883f2f_21 6, check_aad1d9883f2f_21 7) = (true, true, false) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第二十八条　乘客应当按照规定支付乘车费。
下列乘客按照规定免费乘车:
（一）身高一点二米以下（含一点二米）的儿童;
（二）离休干部;
（三）革命伤残军人;
（四）现役义务兵;
（五）年满七十周岁的老年人;
（六）盲人。\
下列乘客按照规定优惠乘车:
（一）身高超过一点二米的学龄前儿童;
（二）在校中、小学生;
（三）年满六十五周岁、不满七十周岁的老年人。
年满周岁 · 「年满七十周岁」
-/
def check_aad1d9883f2f_28 := floorMet 70
theorem rule_aad1d9883f2f_28 (actual : Nat) : check_aad1d9883f2f_28 actual = true ↔ 70 - actual = 0 :=
  floor_gap 70 actual
example : (check_aad1d9883f2f_28 69, check_aad1d9883f2f_28 70, check_aad1d9883f2f_28 71) = (false, true, true) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第二十四条　房地产开发项目验收合格后，方可交付使用；未经验收或者验收不合格的，不得交付使用。
房地产开发企业应当将开发项目各项验收合格和投入使用的证明材料于项目交付使用前五日在交房现场醒目位置公示，公示期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3758a3a7b6e2_24 := floorMet 30
theorem rule_3758a3a7b6e2_24 (actual : Nat) : check_3758a3a7b6e2_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3758a3a7b6e2_24 29, check_3758a3a7b6e2_24 30, check_3758a3a7b6e2_24 31) = (false, true, true) := by decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文
第二十三条　城市管理综合行政执法人员应当按照有关规定参加培训考试，取得行政执法证件。实施行政处罚、行政强制措施，执法人员不得少于两人；法律另有规定的，从其规定。
城市管理综合行政执法人员开展执法活动，应当按照规定穿着执法制式服装，规范佩戴执法标志标识，主动向当事人或者有关人员出示行政执法证件，做到仪容严整、举止端庄、语言文明、行为规范。
综合行政执法部门应当定期组织开展城市管理综合行政执法业务培训，促进执法水平提升。
数量下限 · 「不得少于两人」
-/
def check_606dcbaa7d03_23 := floorMet 2
theorem rule_606dcbaa7d03_23 (actual : Nat) : check_606dcbaa7d03_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_606dcbaa7d03_23 1, check_606dcbaa7d03_23 2, check_606dcbaa7d03_23 3) = (false, true, true) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第十三条　建设项目应当按照规定的标准规划、建设城市绿地。建设项目绿地面积占建设项目用地总面积的比例，应当符合下列标准：
（一）新建住宅建设项目不低于百分之三十，并按照规划人口居住区人均不低于二平方米、居住小区人均不低于一平方米的标准建设公共绿地；
（二）城市旧区改建住宅建设项目不低于百分之二十五，并按照规划人口居住区人均不低于一点零五平方米、居住小区人均不低于零点七平方米的标准建设公共绿地；
（三）城市风貌保护区、风景名胜区内不低于百分之四十;
（四）新建学校、医疗机构和公共文化、体育设施不低于百分之三十五。
工业、商业、城市道路以及其他建设项目的绿地面积标准按照国家有关规定执行。
建设项目属于兼容用地性质的，其绿地面积标准按照所含类别的最高比例确定。
比例下限 · 「不低于百分之二十五」
-/
def check_12abdb80a507_13 := fractionMin 25 100
theorem rule_12abdb80a507_13 (total part : Nat) :
    check_12abdb80a507_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_12abdb80a507_13 100 24, check_12abdb80a507_13 100 25, check_12abdb80a507_13 100 26, check_12abdb80a507_13 0 0, check_12abdb80a507_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第十四条　 
公路、铁路、高压输电线走廊、河道等两侧的防护绿地，由相关单位按照国家规定的标准建设。
产生有毒、有害物质的单位，应当按照国家规定设立不少于五十米的防护林带。
数量下限 · 「不少于五十米」
-/
def check_12abdb80a507_14 := floorMet 50
theorem rule_12abdb80a507_14 (actual : Nat) : check_12abdb80a507_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_12abdb80a507_14 49, check_12abdb80a507_14 50, check_12abdb80a507_14 51) = (false, true, true) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十八条　 
违反本条例第三十条规定，擅自迁移树木的，由城市园林绿化行政主管部门责令补植相应的树木，处树木补偿费三倍以上五倍以下罚款；擅自砍伐树木的，责令补植相应的树木，处树木补偿费六倍以上十倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_12abdb80a507_48 := scaledBand 3 5
theorem rule_12abdb80a507_48 (base paid : Nat) :
    check_12abdb80a507_48 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_12abdb80a507_48 101 302, check_12abdb80a507_48 101 303, check_12abdb80a507_48 101 505, check_12abdb80a507_48 101 506, check_12abdb80a507_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第十七条　城市规划区内的建设工程审批，应当符合城市风貌保护规划、专项规划、控制性详细规划、城市设计导则的要求。
在城市风貌保护项目的保护范围内进行建设的，建设单位应当按照保护要求，组织专业设计，按照规定征求相关部门意见后，依法向城乡规划主管部门办理规划许可。城乡规划主管部门在作出规划许可决定前，应当组织专家论证、向社会公示，并提请城乡规划委员会审议。公示期限不得少于二十日。
数量下限 · 「不得少于二十日」
-/
def check_f8e0212388ad_17 := floorMet 20
theorem rule_f8e0212388ad_17 (actual : Nat) : check_f8e0212388ad_17 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_f8e0212388ad_17 19, check_f8e0212388ad_17 20, check_f8e0212388ad_17 21) = (false, true, true) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第五十四条　违反本条例第二十三条第二款规定的，由海洋与渔业部门责令改正、恢复原状，处非法占用海域期间内该海域面积应缴纳的海域使用金十五倍以上二十倍以下罚款。
倍数罚款 · 「十五倍以上二十倍以下罚款」
-/
def check_f8e0212388ad_54 := scaledBand 15 20
theorem rule_f8e0212388ad_54 (base paid : Nat) :
    check_f8e0212388ad_54 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 5 * base :=
  scaled_offset 15 20 base paid (by decide)
example : (check_f8e0212388ad_54 101 1514, check_f8e0212388ad_54 101 1515, check_f8e0212388ad_54 101 2020, check_f8e0212388ad_54 101 2021, check_f8e0212388ad_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第二十七条　污水处理设施维护运营单位不得擅自降低排放标准，不得擅自停止污水处理。
因设施检修等原因需要部分或者全部停止污水处理的，应当提前九十个工作日向排水、生态环境主管部门报告。
进水水质和水量发生重大变化可能导致出水水质超标，或者发生设施故障以及其他影响污水处理设施安全运行的突发情况时，维护运营单位应当立即采取应急处理措施，并向排水、生态环境主管部门报告。
排水、生态环境主管部门接到报告后，应当及时核查处理。
提前量 · 「提前九十个工作日」
-/
def check_4b3429cc2146_27 := leadDifference 90
theorem rule_4b3429cc2146_27 (actual : Nat) : check_4b3429cc2146_27 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_4b3429cc2146_27 89, check_4b3429cc2146_27 90, check_4b3429cc2146_27 91) = (-1, 0, 1) := by decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文
第二十九条　违反本条例第二十二条规定的，由生态环境主管部门责令停止违法行为，限期改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_1f8d1c09cb9c_29 := ceilingMet 1000000
theorem rule_1f8d1c09cb9c_29 (actual : Nat) : check_1f8d1c09cb9c_29 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_1f8d1c09cb9c_29 999999, check_1f8d1c09cb9c_29 1000000, check_1f8d1c09cb9c_29 1000001) = (true, true, false) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第二条　本条例适用于本市行政区域内对三周岁以上学龄前幼儿实施的保育和教育。
对不满三周岁婴幼儿及其家长提供早期教育指导，依照本条例有关规定执行。
未满周岁 · 「不满三周岁」
-/
def check_a2ace94286c2_2 := younger 3
theorem rule_a2ace94286c2_2 (actual : Nat) : check_a2ace94286c2_2 actual = true ↔ 0 < 3 - actual :=
  younger_gap 3 actual
example : (check_a2ace94286c2_2 2, check_a2ace94286c2_2 3, check_a2ace94286c2_2 4) = (true, false, false) := by decide

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文
第十一条　各级人民代表大会在换届选举时，经过提名、推荐、酝酿、协商，正式代表候选人中妇女的比例不低于百分之三十。本市采取措施，逐步提高妇女代表的比例。
居民委员会、村民委员会成员中，妇女应当有适当的名额。居民选举委员会成员、居民代表、村民选举委员会成员、村民代表中，妇女应当占适当比例。
单位职工代表大会和工会委员会中女代表、女委员的比例应当与本单位女职工的比例相适应。
比例下限 · 「不低于百分之三十」
-/
def check_aecad8dee743_11 := fractionMin 30 100
theorem rule_aecad8dee743_11 (total part : Nat) :
    check_aecad8dee743_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_aecad8dee743_11 100 29, check_aecad8dee743_11 100 30, check_aecad8dee743_11 100 31, check_aecad8dee743_11 0 0, check_aecad8dee743_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第十九条　民办学校对学生收取费用的项目和标准依照国家和省有关规定执行，并使用规定的票据。民办学校应当公示收费项目、收费标准。
实施学前教育的民办学校，按月收取费用；实施学历教育的民办学校，按学期或者学年收取费用；实施非学历教育的民办学校，学习期限在一年以上的，按学期或者学年收取费用，学习期限不超过一年的，按培训周期收取费用。民办学校不得向学生和家长收取储备金、抵押金、赞助费等。
数量上限 · 「不超过一年」
-/
def check_05729b110018_19 := ceilingMet 1
theorem rule_05729b110018_19 (actual : Nat) : check_05729b110018_19 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_05729b110018_19 0, check_05729b110018_19 1, check_05729b110018_19 2) = (true, true, false) := by decide

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文
第十六条　取得烟草专卖零售许可证的单位和个人不在核定地点从事烟草制品零售业务的,由烟草专卖行政主管部门责令改正,处以二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_0c68bfe09d54_16 := ceilingMet 20000
theorem rule_0c68bfe09d54_16 (actual : Nat) : check_0c68bfe09d54_16 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_0c68bfe09d54_16 19999, check_0c68bfe09d54_16 20000, check_0c68bfe09d54_16 20001) = (true, true, false) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第十九条　风景区管理机构在建设项目审核过程中，应当将建设项目规划选址、意向性设计方案等内容，在风景区相关社区（村庄）以及通过网络等媒体向社会公示。公示期限不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_2825c2053589_19 := floorMet 15
theorem rule_2825c2053589_19 (actual : Nat) : check_2825c2053589_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_2825c2053589_19 14, check_2825c2053589_19 15, check_2825c2053589_19 16) = (false, true, true) := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文
第三十四条　景区应当在入口处显著位置公示门票价格、另行收费项目以及免收门票或者实行优惠票价的对象、条件和标准。景区提高门票价格应当提前六个月向社会公布。
实行政府定价、政府指导价管理的景区应当按照国家、省、市有关规定，对未成年人、老年人、残疾人、现役军人、退役军人、烈士遗属、消防救援人员、全日制学校在校学生等旅游者实行门票减免优惠。
鼓励实行市场调节价管理的景区对前款规定的旅游者实行门票减免优惠。
提前量 · 「提前六个月」
-/
def check_bf7935d78eee_34 := leadDifference 6
theorem rule_bf7935d78eee_34 (actual : Nat) : check_bf7935d78eee_34 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_bf7935d78eee_34 5, check_bf7935d78eee_34 6, check_bf7935d78eee_34 7) = (-1, 0, 1) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十五条　违反本条例规定，在无居民海岛采石、挖海砂、采伐林木或者采集生物、非生物样本或者烧山、烧荒、垦荒、炸鱼或者捕猎、采拾鸟蛋、损毁鸟巢的，由海洋主管部门责令停止违法行为，没收违法所得，可以并处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_73d64131dfb5_25 := ceilingMet 2000000
theorem rule_73d64131dfb5_25 (actual : Nat) : check_73d64131dfb5_25 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_73d64131dfb5_25 1999999, check_73d64131dfb5_25 2000000, check_73d64131dfb5_25 2000001) = (true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第三十一条　违反本条例规定，拒绝海洋主管部门监督检查，在接受监督检查时弄虚作假，或者不提供有关文件和资料的，由海洋主管部门责令改正，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_73d64131dfb5_31 := ceilingMet 2000000
theorem rule_73d64131dfb5_31 (actual : Nat) : check_73d64131dfb5_31 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_73d64131dfb5_31 1999999, check_73d64131dfb5_31 2000000, check_73d64131dfb5_31 2000001) = (true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第四十条　违反本条例第三十三条第二款规定，从疫区、受威胁区调入与所发生动物疫病有关的动物以及动物产品的，由动物卫生监督机构给予警告，监督销毁相关货物，并处同类动物、动物产品的货值金额三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_628777519e11_40 := scaledBand 3 5
theorem rule_628777519e11_40 (base paid : Nat) :
    check_628777519e11_40 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_628777519e11_40 101 302, check_628777519e11_40 101 303, check_628777519e11_40 101 505, check_628777519e11_40 101 506, check_628777519e11_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第二十一条　机动车驾驶员培训实行学时制。培训经营者应当建立、使用统一的培训计时管理系统，准确记录学员培训过程。
培训经营者应当建立学时预约制度，合理安排学员培训时间。每部教学车辆安排同时参加驾驶操作培训的学员不得超过六人。
数量上限 · 「不得超过六人」
-/
def check_9b9ed1827e16_21 := ceilingMet 6
theorem rule_9b9ed1827e16_21 (actual : Nat) : check_9b9ed1827e16_21 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_9b9ed1827e16_21 5, check_9b9ed1827e16_21 6, check_9b9ed1827e16_21 7) = (true, true, false) := by decide

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文
第三十九条　违反本条例规定，有下列行为之一的，由气象主管机构责令改正，给予警告，可以处5万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布气象灾害预警信息的；
（二）广播、电视、报纸、网站等媒体或者电信运营商未按照要求播发、刊登、发送气象灾害预警信息的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「5万元以下的罚款」
-/
def check_b8060134f688_39 := ceilingMet 5000000
theorem rule_b8060134f688_39 (actual : Nat) : check_b8060134f688_39 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b8060134f688_39 4999999, check_b8060134f688_39 5000000, check_b8060134f688_39 5000001) = (true, true, false) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文
第六条　有堤防的河道，其管理范围为两岸堤防之间、两岸堤防及护堤地。其中，大沽河、小沽河护堤地为堤防外坡脚向外不超过十米，其他河道护堤地为堤防外坡脚向外不超过五米。无堤防河道的管理范围根据两岸历史最高洪水位或者设计洪水位确定。
对有堤防河道划定堤防安全保护区。其中，大沽河、小沽河堤防安全保护区为护堤地外相连五十米至一百米范围内，其他河道堤防安全保护区为护堤地外相连三十米至五十米范围内。
河道的具体管理范围和堤防安全保护区，由市、区（市）人民政府按照国家、省以及本条例规定划定并设立界桩。
数量上限 · 「不超过十米」
-/
def check_a4849ce809c9_6 := ceilingMet 10
theorem rule_a4849ce809c9_6 (actual : Nat) : check_a4849ce809c9_6 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_a4849ce809c9_6 9, check_a4849ce809c9_6 10, check_a4849ce809c9_6 11) = (true, true, false) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文
第十五条　浮山绿线外扩八百米（其中徐家东山外扩五百米）、太平山绿线外扩五百米区域划为浮山和太平山公园的建设控制地带。
建设控制地带内，新建、扩建建（构）筑物退让浮山绿线、太平山绿线不少于十米。建设项目施工不得侵占浮山绿线和太平山绿线。
在浮山绿线外扩一百米范围内新建、扩建公共服务设施、市政基础设施等的，建（构）筑物最高点海拔高度不得突破相邻山峰海拔高度的三分之二；新建、扩建其他建（构）筑物的，其最高点海拔高度不得突破相邻山峰海拔高度的二分之一。在浮山森林公园建设控制地带内的其他区域新建、扩建建（构）筑物的，其最高点海拔高度不得突破相邻山峰海拔高度的三分之二。市自然资源和规划主管部门应当按照分段控制的原则，分别确定浮山九座山峰以及徐家东山的周边建（构）筑物高度控制线并纳入国土空间详细规划。
在太平山中央公园建设控制地带内新建、扩建建（构）筑物的，其最高点海拔高度不得突破八十米。
数量下限 · 「不少于十米」
-/
def check_a10912f5ae98_15 := floorMet 10
theorem rule_a10912f5ae98_15 (actual : Nat) : check_a10912f5ae98_15 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a10912f5ae98_15 9, check_a10912f5ae98_15 10, check_a10912f5ae98_15 11) = (false, true, true) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第五十四条　违反本条例第二十三条规定围填海的，由海洋行政主管部门责令限期改正，恢复原状，处非法占用海域期间内该海域面积应缴纳的海域使用金十五倍以上二十倍以下罚款。
倍数罚款 · 「十五倍以上二十倍以下罚款」
-/
def check_c4af96de9cfd_54 := scaledBand 15 20
theorem rule_c4af96de9cfd_54 (base paid : Nat) :
    check_c4af96de9cfd_54 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 5 * base :=
  scaled_offset 15 20 base paid (by decide)
example : (check_c4af96de9cfd_54 101 1514, check_c4af96de9cfd_54 101 1515, check_c4af96de9cfd_54 101 2020, check_c4af96de9cfd_54 101 2021, check_c4af96de9cfd_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十四条　业主委员会由业主大会会议选举产生，由五人以上单数组成，每届任期不超过五年，成员可以连选连任。业主委员会的具体人数和任期由业主大会议事规则确定。
物业管理区域分期开发的，可以在分期开发期间成立业主大会、选举产生业主委员会。后期开发物业交付使用后，应当调整业主委员会成员。
数量上限 · 「不超过五年」
-/
def check_8eaa158c8689_34 := ceilingMet 5
theorem rule_8eaa158c8689_34 (actual : Nat) : check_8eaa158c8689_34 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_8eaa158c8689_34 4, check_8eaa158c8689_34 5, check_8eaa158c8689_34 6) = (true, true, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第六十四条　物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。
当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_8eaa158c8689_64 := leadDifference 60
theorem rule_8eaa158c8689_64 (actual : Nat) : check_8eaa158c8689_64 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_8eaa158c8689_64 59, check_8eaa158c8689_64 60, check_8eaa158c8689_64 61) = (-1, 0, 1) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第六十七条　物业管理区域突发失管状态时，街道办事处（镇人民政府）应当组织确定应急物业服务人，提供垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处（镇人民政府）应当将服务事项、服务期限、服务费用等相关内容在物业管理区域内公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处（镇人民政府）应当组织业主共同决定选聘新物业服务人，协调新选聘物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_8eaa158c8689_67 := ceilingMet 6
theorem rule_8eaa158c8689_67 (actual : Nat) : check_8eaa158c8689_67 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_8eaa158c8689_67 5, check_8eaa158c8689_67 6, check_8eaa158c8689_67 7) = (true, true, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第九十一条　本条例规定的公示，应当在物业管理区域内显著位置公开张贴，也可以同时通过互联网信息平台发布，时间不少于三日。
数量下限 · 「不少于三日」
-/
def check_8eaa158c8689_91 := floorMet 3
theorem rule_8eaa158c8689_91 (actual : Nat) : check_8eaa158c8689_91 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8eaa158c8689_91 2, check_8eaa158c8689_91 3, check_8eaa158c8689_91 4) = (false, true, true) := by decide

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文
第二十一条　从事批发、零售畜禽产品的单位和个人采购畜禽产品，应当查验相关验讫标志，索取并保存畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）,及时登记进货台账。
餐饮经营单位、集体用餐服务单位以及现场加工销售畜禽产品的单位和个人采购用于加工销售的畜禽产品，应当索取并保存销售发票，及时登记进货台账。
畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）在畜禽产品销售后保存期限应当不少于十五日，进货台账保存期限应当不少于两年。
数量下限 · 「不少于十五日」
-/
def check_9e90c60df0fb_21 := floorMet 15
theorem rule_9e90c60df0fb_21 (actual : Nat) : check_9e90c60df0fb_21 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_9e90c60df0fb_21 14, check_9e90c60df0fb_21 15, check_9e90c60df0fb_21 16) = (false, true, true) := by decide

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文
第七条　禁止销售封建迷信丧葬祭奠物品。违反规定的，由市场监管部门责令改正，没收封建迷信丧葬祭奠物品，可以并处销售金额一倍以上三倍以下的罚款。
前款规定的封建迷信丧葬祭奠物品，是指用于丧葬祭奠活动的冥纸、冥币和以纸、绢以及其他材料仿制的金银锭、动物、家电、家具等实物。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c6e3c9b6baa3_7 := scaledBand 1 3
theorem rule_c6e3c9b6baa3_7 (base paid : Nat) :
    check_c6e3c9b6baa3_7 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c6e3c9b6baa3_7 101 100, check_c6e3c9b6baa3_7 101 101, check_c6e3c9b6baa3_7 101 303, check_c6e3c9b6baa3_7 101 304, check_c6e3c9b6baa3_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文
第四十五条　市、区（市）教育费附加和地方教育附加按照不低于百分之三十的比例，统筹用于职业学校发展。
不举办职业教育的区（市），应当将教育费附加和地方教育附加的百分之三十上缴市本级财政；当年教育费附加和地方教育附加用于职业教育的比例达不到百分之三十的区（市），差额部分应当上缴市本级财政，统筹用于全市职业教育。
比例下限 · 「不低于百分之三十」
-/
def check_7b4a8b7eb0a5_45 := fractionMin 30 100
theorem rule_7b4a8b7eb0a5_45 (total part : Nat) :
    check_7b4a8b7eb0a5_45 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_7b4a8b7eb0a5_45 100 29, check_7b4a8b7eb0a5_45 100 30, check_7b4a8b7eb0a5_45 100 31, check_7b4a8b7eb0a5_45 0 0, check_7b4a8b7eb0a5_45 100 101) =
    (false, true, true, false, false) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第二十七条　对违法建设处理决定以及其他查处有关法律文书，查处机关应当依法送达当事人。
对因历史原因无法确定当事人的违法建设，查处机关应当在本市行政区域内公开发行的报纸、查处机关网站和违法建设现场发布公告，要求限期处理，公告期限不少于三十日；公告期满后仍无法确定当事人的，查处机关可以经公证机构办理证据保全手续后，依法予以处理。
数量下限 · 「不少于三十日」
-/
def check_c24146af72c0_27 := floorMet 30
theorem rule_c24146af72c0_27 (actual : Nat) : check_c24146af72c0_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c24146af72c0_27 29, check_c24146af72c0_27 30, check_c24146af72c0_27 31) = (false, true, true) := by decide

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文
第十七条　游行、示威队伍在道路上行进时，除经主管机关批准的外，纵队不得超过四路，横排宽度不得超过四米(包括车辆)，必须靠道路右侧行进；未经人民警察现场负责人许可，不得停留。
数量上限 · 「不得超过四米」
-/
def check_17611a428358_17 := ceilingMet 4
theorem rule_17611a428358_17 (actual : Nat) : check_17611a428358_17 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_17611a428358_17 3, check_17611a428358_17 4, check_17611a428358_17 5) = (true, true, false) := by decide

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文
第十二条　预算部门编报的年度预算涉及设立专项资金的，应当向财政部门提出申请，并提供本部门以及相关部门三年事业发展中期规划、资金绩效目标和可行性研究报告。
设立专项资金应当符合以下条件：
（一）符合财政资金投入方向，符合本市经济和社会发展规划，有法律、法规、规章以及规范性文件为依据；
（二）使用范围清晰、主体确定、方式可行，预期绩效目标明确，符合客观实际；
（三）除法律、法规另有规定外，专项资金预算安排不得与财政收支增幅或者生产总值挂钩；
（四）除法律、法规另有规定外，应当设定执行期限且一般不超过五年。
数量上限 · 「不超过五年」
-/
def check_a4cb8e30f921_12 := ceilingMet 5
theorem rule_a4cb8e30f921_12 (actual : Nat) : check_a4cb8e30f921_12 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_a4cb8e30f921_12 4, check_a4cb8e30f921_12 5, check_a4cb8e30f921_12 6) = (true, true, false) := by decide

end LocalLaw.Supplement
