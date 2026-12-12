import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文
第六条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_7088bbed4a44_6 := fractionMin 2 3
theorem rule_7088bbed4a44_6 (total part : Nat) :
    check_7088bbed4a44_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7088bbed4a44_6 3 1, check_7088bbed4a44_6 3 2, check_7088bbed4a44_6 3 3, check_7088bbed4a44_6 0 0, check_7088bbed4a44_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文
第十二条　市人民代表大会每次会议举行预备会议，选举本次会议的主席团和秘书长，通过本次会议的议程和其他准备事项的决定。
预备会议通过议案审查委员会名单。委员会由主任委员一人、副主任委员若干人和委员若干人组成。委员会组成人员由常务委员会在代表中提名。
预备会议选举和决定事项，由全体代表的过半数通过。
预备会议由常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届常务委员会主持。
过半数 · 「过半数」
-/
def check_7088bbed4a44_12 := moreThanHalf
theorem rule_7088bbed4a44_12 (total yes : Nat) :
    check_7088bbed4a44_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7088bbed4a44_12 6 3, check_7088bbed4a44_12 6 4, check_7088bbed4a44_12 5 3, check_7088bbed4a44_12 5 6, check_7088bbed4a44_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文
第十四条　主席团会议有三分之二以上的主席团成员出席，始得举行。主席团作出的决定，以获得主席团全体成员的过半数赞成为通过。
过半数 · 「过半数」
-/
def check_7088bbed4a44_14 := moreThanHalf
theorem rule_7088bbed4a44_14 (total yes : Nat) :
    check_7088bbed4a44_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7088bbed4a44_14 6 3, check_7088bbed4a44_14 6 4, check_7088bbed4a44_14 5 3, check_7088bbed4a44_14 5 6, check_7088bbed4a44_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文
第六十二条　会议各项表决，由主席团决定采用无记名按表决器、投票或者其他方式进行，以获得全体代表的过半数赞成为通过。
表决时，代表可以表示赞成，可以表示反对，也可以弃权。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_7088bbed4a44_62 := moreThanHalf
theorem rule_7088bbed4a44_62 (total yes : Nat) :
    check_7088bbed4a44_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7088bbed4a44_62 6 3, check_7088bbed4a44_62 6 4, check_7088bbed4a44_62 5 3, check_7088bbed4a44_62 5 6, check_7088bbed4a44_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第十一条　公园应当合理布局，服务半径一般不超过五百米。
新建居住区按照每人平均不少于一平方米的标准规划建设社区公园；旧城改造区规划建设社区公园的面积可酌情降低，但不得低于相应标准的百分之五十。
数量上限 · 「不超过五百米」
-/
def check_91a3e2e534f7_11 := ceilingMet 500
theorem rule_91a3e2e534f7_11 (actual : Nat) : check_91a3e2e534f7_11 actual = true ↔ actual - 500 = 0 :=
  ceiling_excess 500 actual
example : (check_91a3e2e534f7_11 499, check_91a3e2e534f7_11 500, check_91a3e2e534f7_11 501) = (true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第三十九条　公园应当实行免费开放，但依照规定实行收费的除外。
公园应当每日开放，因故不能开放的，应当提前三天公告。
公园每日的开放时间以及对老年人、残疾人、军人、儿童、学生等的优惠办法应当公示。
提前量 · 「提前三天」
-/
def check_91a3e2e534f7_39 := leadDifference 3
theorem rule_91a3e2e534f7_39 (actual : Nat) : check_91a3e2e534f7_39 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_91a3e2e534f7_39 2, check_91a3e2e534f7_39 3, check_91a3e2e534f7_39 4) = (-1, 0, 1) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十八条　出租汽车客运经营权许可期限最长为10年。经营权期限届满，经营者应当终止运营，并办理车辆运营注销手续。
本条例施行前合法取得的出租汽车经营权许可，在原批准期限内继续有效。
在出租汽车客运经营权期限内，按照国家有关规定应当报废的出租汽车应当报废，并由市交通部门注销其车辆运营证。经营者更新车辆的，可以申请核发更新车辆的运营证，但新的车辆运营证的有效期限不得超过出租汽车客运经营权的剩余年限。
出租汽车客运经营权招标书有车辆更新要求的，经营者应当按照要求更新车辆，但确有充分证据证明未达到国家汽车报废标准，且符合本条例第十二条规定条件的除外。
数量上限 · 「最长为10年」
-/
def check_eb2336caf7cb_18 := ceilingMet 10
theorem rule_eb2336caf7cb_18 (actual : Nat) : check_eb2336caf7cb_18 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_eb2336caf7cb_18 9, check_eb2336caf7cb_18 10, check_eb2336caf7cb_18 11) = (true, true, false) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文
第二十八条　法规草案修改稿由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8857ef91bd5b_28 := moreThanHalf
theorem rule_8857ef91bd5b_28 (total yes : Nat) :
    check_8857ef91bd5b_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8857ef91bd5b_28 6 3, check_8857ef91bd5b_28 6 4, check_8857ef91bd5b_28 5 3, check_8857ef91bd5b_28 5 6, check_8857ef91bd5b_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文
第四十一条　列入市人大常委会会议议程的地方性法规案，应当在市人大常委会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当予以反馈。
数量下限 · 「不少于二十日」
-/
def check_8857ef91bd5b_41 := floorMet 20
theorem rule_8857ef91bd5b_41 (actual : Nat) : check_8857ef91bd5b_41 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8857ef91bd5b_41 19, check_8857ef91bd5b_41 20, check_8857ef91bd5b_41 21) = (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第二十四条　城乡规划报送审批前，组织编制机关应当依法开展规划的环境影响评价，评价结论作为审批城市规划的重要依据。
城乡规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于30日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具采纳意见情况及理由。
数量下限 · 「不得少于30日」
-/
def check_bfbbf9ab7d58_24 := floorMet 30
theorem rule_bfbbf9ab7d58_24 (actual : Nat) : check_bfbbf9ab7d58_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bfbbf9ab7d58_24 29, check_bfbbf9ab7d58_24 30, check_bfbbf9ab7d58_24 31) = (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第四十八条　建设单位应当在取得选址意见书后2年内取得建设用地规划许可证；需要延期的，应当在期限届满前30日内向城乡规划主管部门提出申请，经批准可以延期1次，最长期限不得超过2年。未申请延期、申请延期未获得批准或者在规定的期限内未取得建设用地规划许可证的，选址意见书失效。
建设单位应当在取得建设用地规划许可证后1年内取得土地行政主管部门批准用地文件；需要延期的，应当在期限届满前30日内向城乡规划主管部门提出申请，经批准可以延期1次，最长期限不得超过1年。未申请延期、申请延期未获得批准或者在规定的期限内未取得批准用地文件的，建设用地规划许可证失效。
建设单位应当在取得建设工程规划许可证后1年内取得建筑工程施工许可证；需要延期的，应当在期限届满前30日内向城乡规划主管部门提出申请，经批准可以延期1次，最长期限不得超过1年。未申请延期、申请延期未获得批准或者在规定的期限内未取得建筑工程施工许可证的，建设工程规划许可证失效。
数量上限 · 「不得超过2年」
-/
def check_bfbbf9ab7d58_48 := ceilingMet 2
theorem rule_bfbbf9ab7d58_48 (actual : Nat) : check_bfbbf9ab7d58_48 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bfbbf9ab7d58_48 1, check_bfbbf9ab7d58_48 2, check_bfbbf9ab7d58_48 3) = (true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第四十九条　建设单位或者个人应当在取得乡村建设规划许可证后1年内取得批准用地文件；需要延期的，应当在期限届满前30日内，向乡村建设规划许可证核发机关提出申请，经批准可以延期1次，最长期限不得超过1年。未申请延期、申请延期未获得批准或者在规定的期限内未取得批准用地文件的，乡村建设规划许可证失效。
数量上限 · 「不得超过1年」
-/
def check_bfbbf9ab7d58_49 := ceilingMet 1
theorem rule_bfbbf9ab7d58_49 (actual : Nat) : check_bfbbf9ab7d58_49 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bfbbf9ab7d58_49 0, check_bfbbf9ab7d58_49 1, check_bfbbf9ab7d58_49 2) = (true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第七十二条　城乡规划编制单位有下列行为之一的，由市城乡规划主管部门责令限期改正，处以合同约定的规划编制费一倍以上两倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家有关标准编制城乡规划的。
未依法取得资质证书承揽城乡规划编制工作的，由城乡规划主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。
以欺骗手段取得资质证书承揽城乡规划编制工作的，由原发证机关吊销资质证书，依照本条第一款规定处以罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_bfbbf9ab7d58_72 := scaledBand 1 2
theorem rule_bfbbf9ab7d58_72 (base paid : Nat) :
    check_bfbbf9ab7d58_72 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_bfbbf9ab7d58_72 101 100, check_bfbbf9ab7d58_72 101 101, check_bfbbf9ab7d58_72 101 202, check_bfbbf9ab7d58_72 101 203, check_bfbbf9ab7d58_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第八十六条　本条例下列用语的含义：
（一）主城区是指本市的中心区域，包括城市建成区和府城、长流、灵山、海秀、城西、西秀等镇所辖行政区域，其规划范围由市人民政府公布；
（二）控制性详细规划是指以城市总体规划、主城区以外镇的总体规划和特定地区的总体规划为依据，确定建设地区的土地使用性质和使用强度的控制指标，道路和工程管线控制性位置以及空间环境控制等要求的规划；
（三）修建性详细规划是指以控制性详细规划为依据所制定的，用以指导各项建筑和工程设施的设计和施工的规划设计；
（四）临时建设是指因建设主体工程或者建设城乡基础设施、公共服务设施和公共安全设施等需要所进行的临时工程建设。临时建设的建筑物、构筑物和其他设施使用期限一般不超过2年，高度不超过9米，层数不超过3层。
数量上限 · 「不超过2年」
-/
def check_bfbbf9ab7d58_86 := ceilingMet 2
theorem rule_bfbbf9ab7d58_86 (actual : Nat) : check_bfbbf9ab7d58_86 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bfbbf9ab7d58_86 1, check_bfbbf9ab7d58_86 2, check_bfbbf9ab7d58_86 3) = (true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第二十七条　公交客运线路经营权期限最长为8年。
经营者拟在经营权期限内终止经营的，应当提前3个月向市交通部门提交终止经营的书面申请，经批准后方可停止运营。
线路经营权期满，市交通部门应当根据本条例的规定，重新确定该线路经营者，原经营者在同等条件下享有优先权。
数量上限 · 「最长为8年」
-/
def check_11d0d8697cc2_27 := ceilingMet 8
theorem rule_11d0d8697cc2_27 (actual : Nat) : check_11d0d8697cc2_27 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_11d0d8697cc2_27 7, check_11d0d8697cc2_27 8, check_11d0d8697cc2_27 9) = (true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第二十八条　经营者违反本条例规定被依法吊销公交客运线路经营许可证的，或者因其他特殊原因不能维持公交客运线路正常运营的，市交通部门可以指定其他取得许可证的公交客运经营者对该线路实行临时经营，但临时经营期限最长不得超过6个月。
数量上限 · 「最长不得超过6个月」
-/
def check_11d0d8697cc2_28 := ceilingMet 6
theorem rule_11d0d8697cc2_28 (actual : Nat) : check_11d0d8697cc2_28 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_11d0d8697cc2_28 5, check_11d0d8697cc2_28 6, check_11d0d8697cc2_28 7) = (true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第三十三条　乘客享有获得安全、便捷客运服务的权利。
离休干部、70周岁以上的老年人、身高1.2米以下的儿童及持有全国统一印发的《残疾人证》的残疾人享有免费乘车待遇；小学生以及65周岁以上不满70周岁的老年人享有半票乘车待遇。
残疾人搭乘公共交通工具，依法享有免费携带随身必备的辅助器具的权利。
未满周岁 · 「不满70周岁」
-/
def check_11d0d8697cc2_33 := younger 70
theorem rule_11d0d8697cc2_33 (actual : Nat) : check_11d0d8697cc2_33 actual = true ↔ 0 < 70 - actual :=
  younger_gap 70 actual
example : (check_11d0d8697cc2_33 69, check_11d0d8697cc2_33 70, check_11d0d8697cc2_33 71) = (true, false, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第三十八条　经营者停业或者因道路改造等情况确需歇业的，应当提前20日提请市交通部门批准，并于10日前在线路站牌上公告。未经批准，经营者不得擅自停业、歇业。
提前量 · 「提前20日」
-/
def check_11d0d8697cc2_38 := leadDifference 20
theorem rule_11d0d8697cc2_38 (actual : Nat) : check_11d0d8697cc2_38 actual = 0 ↔ actual = 20 :=
  lead_exact 20 actual
example : (check_11d0d8697cc2_38 19, check_11d0d8697cc2_38 20, check_11d0d8697cc2_38 21) = (-1, 0, 1) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第十六条　综合执法人员在执法活动中应当穿着综合执法制式服装，佩戴标志标识。执法时不得少于两人，并应当向当事人或者有关人员出示行政执法证件。
综合执法人员应当对现场执法活动进行记录。
数量下限 · 「不得少于两人」
-/
def check_d98fb19957b8_16 := floorMet 2
theorem rule_d98fb19957b8_16 (actual : Nat) : check_d98fb19957b8_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d98fb19957b8_16 1, check_d98fb19957b8_16 2, check_d98fb19957b8_16 3) = (false, true, true) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第十三条　新建建设项目的绿地率，应当达到下列标准：
（一）新建居住区或者成片建设区绿地率不得低于百分之四十，市政公用设施齐全、布局完整、环境良好、以低层住宅为主的一类居住用地不得低于百分之四十五；
（二）工业园区不得低于百分之二十，工业园区内各项目的具体绿地比例，由工业园区管理机构确定；
（三）城镇主干道绿地率不得低于百分之三十，次干道不得低于百分之二十；
（四）其他新建建设项目的绿地率按照《海南省城镇园林绿化条例》的规定或者控制性详细规划规定的指标执行。
改建、扩建的建设项目的绿地率可以比照前款规定的绿地率标准降低百分之五。
棚户区改造工程项目的绿地率，由市人民政府有关部门参照有关规定确定。
比例下限 · 「不得低于百分之四十五」
-/
def check_3b0caa63b752_13 := fractionMin 45 100
theorem rule_3b0caa63b752_13 (total part : Nat) :
    check_3b0caa63b752_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 45 * total - 100 * part = 0 :=
  fraction_min_gap 45 100 total part
example : (check_3b0caa63b752_13 100 44, check_3b0caa63b752_13 100 45, check_3b0caa63b752_13 100 46, check_3b0caa63b752_13 0 0, check_3b0caa63b752_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第二十五条　严格限制移植树木。因城市建设需要或者严重影响居住安全确需移植树木的，应当按照本条例第二十六条的规定报经园林绿化行政主管部门批准。园林绿化行政主管部门审批前，应当将移植原因和株数在移植现场公示，接受公众监督；现场公示的时间，应当不少于五个工作日；必要时，应当组织专家进行论证或者召开听证会，听取社会公众意见。
移植树木应当按照有关技术规范操作，加强养护管理，确保树木成活。
数量下限 · 「不少于五个工作日」
-/
def check_3b0caa63b752_25 := floorMet 5
theorem rule_3b0caa63b752_25 (actual : Nat) : check_3b0caa63b752_25 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3b0caa63b752_25 4, check_3b0caa63b752_25 5, check_3b0caa63b752_25 6) = (false, true, true) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第二十八条　申请砍伐树木的，按照下列规定审批：
（一）一处一次砍伐五十株以下的，由市园林绿化行政主管部门批准；
（二）一处一次砍伐五十株以上一百株以下的，由市人民政府批准，并报省建设行政主管部门备案；
（三）一处一次砍伐一百株以上的，由市人民政府报省建设行政主管部门批准。
园林绿化行政主管部门审批或报批前，应当将砍伐原因和株数在砍伐现场公示，接受公众监督；现场公示的时间，应当不少于五个工作日；必要时，应当组织专家进行论证或者召开听证会，听取社会公众意见。
数量下限 · 「不少于五个工作日」
-/
def check_3b0caa63b752_28 := floorMet 5
theorem rule_3b0caa63b752_28 (actual : Nat) : check_3b0caa63b752_28 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3b0caa63b752_28 4, check_3b0caa63b752_28 5, check_3b0caa63b752_28 6) = (false, true, true) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十五条　违反本条例第二十八条第六项规定，擅自拆卸、移动窨井盖的，由城市管理部门责令其停止违法行为，恢复原状，并处一千元以下罚款；造成人身伤害或者财产损失的，应当依法承担赔偿责任。
盗窃、收购道路井盖等市政设施，尚未构成犯罪的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一千元以下罚款」
-/
def check_49e1a0e23cd7_55 := ceilingMet 100000
theorem rule_49e1a0e23cd7_55 (actual : Nat) : check_49e1a0e23cd7_55 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_49e1a0e23cd7_55 99999, check_49e1a0e23cd7_55 100000, check_49e1a0e23cd7_55 100001) = (true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第三十九条　白蚁预防合同中应当载明防治范围、防治费用、质量标准、验收方法、包治期限、定期回访及双方的违约责任等内容。
白蚁预防包治期限不得低于十五年，包治期限自工程交付使用之日起计算。
已实施白蚁预防处理的房屋，在包治期限内发生蚁害的，由实施白蚁防治单位免费承担白蚁灭治责任。
数量下限 · 「不得低于十五年」
-/
def check_60382a2061a4_39 := floorMet 15
theorem rule_60382a2061a4_39 (actual : Nat) : check_60382a2061a4_39 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_60382a2061a4_39 14, check_60382a2061a4_39 15, check_60382a2061a4_39 16) = (false, true, true) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第三十一条　违反本条例第十条的规定，将禁止出租的房屋用于出租的，由房屋行政管理部门责令限期改正，没有违法所得的，处五千元以下的罚款；有违法所得的，除依法应当退赔的外，应当予以没收，并处违法所得一倍以上三倍以下，但不超过三万元的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_817aa7a2d896_31 := ceilingMet 500000
theorem rule_817aa7a2d896_31 (actual : Nat) : check_817aa7a2d896_31 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_817aa7a2d896_31 499999, check_817aa7a2d896_31 500000, check_817aa7a2d896_31 500001) = (true, true, false) := by decide

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文
第八条　申请正式设立的民办学校，应当具备下列基本条件和基本设置标准：
（一）基本办学规模。培训教育机构不低于60人；幼儿园不低于30人；小学不低于150人；初级中学不低于200人；普通高级中学和中等职业技术学校不低于300人。
（二）办学场所。民办学校租用场所办学的，实施学历教育的学校租赁期应不少于6年，其他学校租赁期应不少于3年；校舍面积：培训教育机构150平方米以上，幼儿园200平方米以上，小学生均4平方米以上，初级中学生均5平方米以上，普通高级中学和中等职业技术学校生均6平方米以上；幼儿园和实施学历教育的民办学校，应当具备一定面积的学生户外活动场所。
（三）教学设施设备。应当按照省、市教育行政部门的规定配置必要的教学仪器、电教设备、图书资料、器械及生活、卫生等设施设备。
（四）办学资金。有与办学规模相适应的办学资金。
（五）教职工队伍。教师必须是取得国家认可的资格证书的合格教师，教职工与学生的比例参照国家规定的编制比例配备。
不具备相应的办学条件、未达到相应的设置标准的，审批机关不予批准，并书面说明理由。
数量下限 · 「不低于60人」
-/
def check_039f9bb9df6c_8 := floorMet 60
theorem rule_039f9bb9df6c_8 (actual : Nat) : check_039f9bb9df6c_8 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_039f9bb9df6c_8 59, check_039f9bb9df6c_8 60, check_039f9bb9df6c_8 61) = (false, true, true) := by decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文
第三条　本规定所称湿地指常年或者季节性积水地带、水域和低潮时水深不超过六米的海域，包括滨海湿地、库塘湿地、河流湿地、湖泊湿地、沼泽湿地、重点保护野生动物栖息地、重点保护野生植物原生地等自然湿地和人工湿地。
数量上限 · 「不超过六米」
-/
def check_0ce9a4b9a5e4_3 := ceilingMet 6
theorem rule_0ce9a4b9a5e4_3 (actual : Nat) : check_0ce9a4b9a5e4_3 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0ce9a4b9a5e4_3 5, check_0ce9a4b9a5e4_3 6, check_0ce9a4b9a5e4_3 7) = (true, true, false) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第十四条　管道燃气经营企业应当保证安全、稳定供气，不得无故停气。因供气设施计划检修需要停止供气时，应当提前七日告知或者书面通知燃气用户；因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以告知或者书面通知燃气用户；但因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
管道燃气经营企业应当按照有关规定及时恢复正常供气，恢复供气时间必须事先通知燃气用户。
管道燃气经营企业计划停气、临时停气未事先通知燃气用户，造成燃气用户损失的，应当承担损害赔偿责任。
提前量 · 「提前七日」
-/
def check_a85441047056_14 := leadDifference 7
theorem rule_a85441047056_14 (actual : Nat) : check_a85441047056_14 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_a85441047056_14 6, check_a85441047056_14 7, check_a85441047056_14 8) = (-1, 0, 1) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第二十八条　 市、区人民政府水行政管理部门应当加强对二次供水的水质监测及管理，市、区人民政府卫生行政管理部门依法对二次供水进行卫生监督监测。
二次供水设施的产权人或者其委托、授权的其他单位负责对供水设施进行清洗消毒和水质检测，每半年不得少于一次。
数量下限 · 「不得少于一次」
-/
def check_6b5b02c7cf71_28 := floorMet 1
theorem rule_6b5b02c7cf71_28 (actual : Nat) : check_6b5b02c7cf71_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6b5b02c7cf71_28 0, check_6b5b02c7cf71_28 1, check_6b5b02c7cf71_28 2) = (false, true, true) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文
第二十四条　 从事生活垃圾分类收集、运输的单位应当执行相关技术规范和操作规程，并遵守以下规定：
（一）按照规定的时间、地点以及相关要求，实施分类收集、运输作业，完成作业后及时将垃圾收集容器复位并清理作业场地；
（二）运输工具密闭、整洁、完好，不得飞扬、撒漏、吊挂生活垃圾；
（三）需经转运站转运的生活垃圾密闭存放，且存放时间不超过十二小时；
（四）建立管理台账，记录生活垃圾来源、类别、数量、去向等，并定期向环境卫生行政主管部门备案；
（五）制定生活垃圾分类收集、运输突发事件和污染防范应急方案，并报环境卫生行政主管部门备案；
（六）不得擅自停业、歇业；
（七）国家、本省和本市的其他规定。
数量上限 · 「不超过十二小时」
-/
def check_3275fa3ccb9d_24 := ceilingMet 12
theorem rule_3275fa3ccb9d_24 (actual : Nat) : check_3275fa3ccb9d_24 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_3275fa3ccb9d_24 11, check_3275fa3ccb9d_24 12, check_3275fa3ccb9d_24 13) = (true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第三十七条　在道路上驾驶电动自行车、超标电动自行车应当遵守下列规定：
（一）驾驶人应当接受市公安机关交通管理部门组织的道路交通安全法律、法规宣传教育；
（二）驾驶人应当年满16周岁；
（三）驾驶人应当随车携带行驶证；
（四）不得故意遮挡、污损或者不按照规定安装号牌；
（五）在非机动车道上最高时速不得超过15千米（公里），在非机动车行驶范围引导线内最高时速不得超过20千米（公里）；
（六）不得饮酒后驾驶；
（七）搭载人数不得超过1人，乘坐人应当在驾驶人后方正向骑坐；
（八）载物高度从地面算起不得超过1.5米，宽度左右各不得超出车把15厘米，长度前端不得超出车轮，后端不得超出车身30厘米；
（九）驾驶人和乘坐人应当佩戴安全头盔；
（十）其他非机动车通行管理的规定。
年满周岁 · 「年满16周岁」
-/
def check_c6156c519629_37 := floorMet 16
theorem rule_c6156c519629_37 (actual : Nat) : check_c6156c519629_37 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_c6156c519629_37 15, check_c6156c519629_37 16, check_c6156c519629_37 17) = (false, true, true) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第十一条　电梯使用管理单位应当履行下列职责：
（一）建立岗位责任、隐患治理、应急救援等电梯安全管理制度，并定期进行应急演练；
（二）依法设置电梯安全管理机构或者配备电梯安全管理人员，并每年至少对电梯安全管理人员进行一次安全教育和技能培训；
（三）将电梯使用登记标志、定期检验标志、警示标志、安全使用说明、安全注意事项以及服务、投诉、救援电话号码等置于电梯轿厢内的显著位置，并配合通信运营企业做好电梯轿厢内移动通信信号覆盖工作；
（四）保证电梯紧急报警装置能够有效使用、救援电话有人接听和电梯运行期间值班人员在岗；
（五）对电梯进行经常性维护保养，每月至少进行一次自行检查，作出记录并由有关人员签字；
（六）安排电梯安全管理人员对电梯维护保养单位的维护保养情况进行现场监督、确认，配合做好现场安全工作；
（七）对使用电梯运载建筑材料、建筑垃圾以及大型家具、家电等易造成电梯损坏的物品的，采取有效的安全防护措施或者安排有关人员进行现场管理；
（八）电梯出现故障或者发生异常情况时，立即停止使用电梯，在电梯的显著位置设置停用标志，并及时组织对电梯进行全面检查，消除事故隐患；
（九）电梯发生故障导致乘客被困时，立即通知电梯维护保养单位，按照电梯安全技术规范的要求及时组织专业人员实施救援，做好被困人员的安抚、安置等工作，并按照规定报告质监部门；
（十）对电梯使用情况进行巡查，及时制止违反电梯安全、文明乘用要求的行为；
（十一）对学校、幼儿园、医院、车站、机场、客运码头、酒店、商场、体育场馆、展览馆、公园等公众聚集场所和人员密集场所使用的电梯实施实时监控，监控数据保存不少于四个月；
（十二）法律、法规规定的其他职责。
数量下限 · 「不少于四个月」
-/
def check_fd313632330b_11 := floorMet 4
theorem rule_fd313632330b_11 (actual : Nat) : check_fd313632330b_11 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_fd313632330b_11 3, check_fd313632330b_11 4, check_fd313632330b_11 5) = (false, true, true) := by decide

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文
第十九条　职务科技成果转化后，由科技成果完成单位对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。
科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将该项职务科技成果转让、许可给他人实施的，从转让净收入或者许可净收入中提取不低于百分之八十的比例；
（二）利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之五十的比例；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例。
比例下限 · 「不低于百分之八十」
-/
def check_199af14e04bf_19 := fractionMin 80 100
theorem rule_199af14e04bf_19 (total part : Nat) :
    check_199af14e04bf_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_199af14e04bf_19 100 79, check_199af14e04bf_19 100 80, check_199af14e04bf_19 100 81, check_199af14e04bf_19 0 0, check_199af14e04bf_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第十九条　对城镇违法建筑依法需要强制拆除的，城管执法部门应当向市或者区人民政府报告，由市或者区人民政府组织强制拆除。城管执法部门应当提前5个工作日在现场予以公告，告知实施强制拆除的时间、相关依据、当事人的权利和义务等。
依法强制拆除城镇违法建筑时，违法建筑所在地的街道办事处、镇人民政府、居（村）民委员会、物业服务企业应当予以配合。
城管执法部门实施强制拆除，应当对违法建筑建设单位或者个人的合法财产依法予以保护。
提前量 · 「提前5个工作日」
-/
def check_8ed4966f512e_19 := leadDifference 5
theorem rule_8ed4966f512e_19 (actual : Nat) : check_8ed4966f512e_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_8ed4966f512e_19 4, check_8ed4966f512e_19 5, check_8ed4966f512e_19 6) = (-1, 0, 1) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第二十三条　违法建筑无法确定建设单位或者个人的，城管执法部门或者主城区以外的镇人民政府应当通过在该违法建筑显著位置张贴公告并且在本地主要报刊、本部门网站发布公告等形式督促建设单位或者个人依法接受处理，公告期不得少于15日。公告期满，仍无法确定建设单位或者个人的，由城管执法部门或者主城区以外的镇人民政府向公证机关办理证据保全手续后将违法建筑依照法律规定的程序予以拆除或者没收。
数量下限 · 「不得少于15日」
-/
def check_8ed4966f512e_23 := floorMet 15
theorem rule_8ed4966f512e_23 (actual : Nat) : check_8ed4966f512e_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_8ed4966f512e_23 14, check_8ed4966f512e_23 15, check_8ed4966f512e_23 16) = (false, true, true) := by decide

end LocalLaw.Supplement
