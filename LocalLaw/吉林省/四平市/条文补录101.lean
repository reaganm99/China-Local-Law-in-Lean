import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第十七条　村容村貌应当符合下列规定：
（一）建筑物、构筑物及其附属设施应当保持墙面完整，主要道路临街建筑物的外立面应当保持清洁美观；
（二）空闲、废旧的校舍、厂房、住宅等建筑物、构筑物及其附属设施可以通过依法盘活等方式重新投入使用；不能投入使用的，经所有权人同意，可以由乡（镇）人民政府、街道办事处组织维修或清理；
（三）集贸市场应当合理设置垃圾收集容器,保持环境清洁；
（四）乡村道路实施硬化工程，主要道路应当配套建设排水设施及路堤边坡防护设施，并做好道路养护维修工作；
（五）架空线缆和杆架应当按照规划逐步改造入地埋设或者采取隐蔽措施；
（六）村旁、宅旁、路旁、水旁及其他公共区域和闲置土地应当种植树木或者栽种花草，确保村庄绿化覆盖率不得低于百分之三十。
比例下限 · 「不得低于百分之三十」
-/
def check_89e75b2d1ba3_17 := fractionMin 30 100
theorem rule_89e75b2d1ba3_17 (total part : Nat) :
    check_89e75b2d1ba3_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_89e75b2d1ba3_17 100 29, check_89e75b2d1ba3_17 100 30, check_89e75b2d1ba3_17 100 31, check_89e75b2d1ba3_17 0 0, check_89e75b2d1ba3_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第二十二条　违反本条例第十八条第三至四项规定的，由乡（镇）人民政府予以处罚：
（一）在村庄内公共区域堆放秸秆、柴草或者其他杂物，严重影响村容村貌的，责令停止侵害，处二百元以下罚款；造成损失的，应当赔偿；
（二）擅自损毁村庄公共绿植、园林景观、垃圾收集及其他公共设施的，责令停止侵害，处五百元以下罚款；造成损失的，应当赔偿。
罚款上限 · 「二百元以下罚款」
-/
def check_89e75b2d1ba3_22 := ceilingMet 20000
theorem rule_89e75b2d1ba3_22 (actual : Nat) : check_89e75b2d1ba3_22 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_89e75b2d1ba3_22 19999, check_89e75b2d1ba3_22 20000, check_89e75b2d1ba3_22 20001) = (true, true, false) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第二十三条　法规案经常务委员会第一次审议后，法制工作委员会应当将法规草案或者草案修改稿印发市人大代表、各县（市）区人大常务委员会、立法咨询专家以及有关机关、组织，并在新闻媒体上公布，广泛征求意见。主任会议决定不予公布的除外。
向社会征求意见的时间应当不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_3315e9bdf69c_23 := floorMet 30
theorem rule_3315e9bdf69c_23 (actual : Nat) : check_3315e9bdf69c_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3315e9bdf69c_23 29, check_3315e9bdf69c_23 30, check_3315e9bdf69c_23 31) = (false, true, true) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第二十七条　常务委员会会议对法规草案修改稿提出修改意见的，由法制委员会进行修改，提出法规草案表决稿，由主任会议提请常务委员会会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会对法规草案修改情况进行说明。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交由法制委员会和其他有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_3315e9bdf69c_27 := moreThanHalf
theorem rule_3315e9bdf69c_27 (total yes : Nat) :
    check_3315e9bdf69c_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3315e9bdf69c_27 6 3, check_3315e9bdf69c_27 6 4, check_3315e9bdf69c_27 5 3, check_3315e9bdf69c_27 5 6, check_3315e9bdf69c_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第八条　建设单位或者个人进行临时建设的，应当向市自然资源部门申请办理临时用地规划审批手续、临时用地批准手续和临时建设工程规划审批手续，并按照批准内容进行建设。
建设单位或者个人应当按照批准的用途使用临时建筑，不得擅自改变使用性质。
临时建筑使用期限一般不超过二年。使用期届满的，建设单位或者个人应当自行拆除，恢复土地原状。确需延期的，应当向原批准机关申请延期。
数量上限 · 「不超过二年」
-/
def check_238cbec332b4_8 := ceilingMet 2
theorem rule_238cbec332b4_8 (actual : Nat) : check_238cbec332b4_8 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_238cbec332b4_8 1, check_238cbec332b4_8 2, check_238cbec332b4_8 3) = (true, true, false) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十条　热用户室内温度低于二十摄氏度的，可以向热经营企业提出测温申请。经两次（间隔不少于五天）检测低于标准的视为供热不达标。具体测温方法按照《吉林省采暖室内空气温度检测方法》的规定执行。
经实际检测居民热用户温度不达标的，热经营企业应当按下列规定向热用户退还当月热费：
（一）温度为二十至十八摄氏度（不含二十摄氏度），退还百分之十五；
（二）温度为十八至十六摄氏度（不含十八摄氏度），退还百分之四十；
（三）温度为十六至十四摄氏度（不含十六摄氏度），退还百分之七十；
（四）温度为十四摄氏度以下（不含十四摄氏度），退还百分之百。
数量下限 · 「不少于五天」
-/
def check_efd72403a056_20 := floorMet 5
theorem rule_efd72403a056_20 (actual : Nat) : check_efd72403a056_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_efd72403a056_20 4, check_efd72403a056_20 5, check_efd72403a056_20 6) = (false, true, true) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第三十条　违反本条例第二十条第二款规定，热经营企业不按规定标准向热用户退还热费的，由城市管理行政执法部门责令限期改正；逾期未改正的，处应退还热费二倍以上十倍以下罚款。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_efd72403a056_30 := scaledBand 2 10
theorem rule_efd72403a056_30 (base paid : Nat) :
    check_efd72403a056_30 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_efd72403a056_30 101 201, check_efd72403a056_30 101 202, check_efd72403a056_30 101 1010, check_efd72403a056_30 101 1011, check_efd72403a056_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第十条　新建绿化工程的绿地率指标按照下列规定执行:
（一）公园绿地参照《公园设计规范》执行；
（二）广场用地不得低于百分之三十五；
（三）南河、北河及铁路旁的防护绿化带每侧不得低于三十米；
（四）居住区附属绿地不得低于百分之三十，旧城改造的居住区附属绿地不得低于百分之二十五;
（五）城市道路主干道的附属绿地不得低于百分之二十五，次干道的附属绿地不得低于百分之二十，城市外环路的附属绿化带每侧宽度不得低于二十米；
（六）工业用地附属绿地参照国家和省有关工业项目建设用地指标的规定执行；
（七）商业服务业设施、物流仓储、交通枢纽等附属绿地不得低于百分之二十；
（八）学校、医院、机关团体等附属绿地不得低于百分之三十五；
（九）其他绿化工程不得低于百分之三十。
改建绿化工程不得减少原有的绿地面积。
数量下限 · 「不得低于三十米」
-/
def check_3161adc50523_10 := floorMet 30
theorem rule_3161adc50523_10 (actual : Nat) : check_3161adc50523_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3161adc50523_10 29, check_3161adc50523_10 30, check_3161adc50523_10 31) = (false, true, true) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第二十六条　违反本条例第十八条第二款规定，擅自修剪树木的，由城市绿化行政主管部门责令停止侵害，可以处树木基准价值二倍以下罚款；造成树木死亡的，处树木基准价值二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_3161adc50523_26 := scaledBand 2 5
theorem rule_3161adc50523_26 (base paid : Nat) :
    check_3161adc50523_26 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_3161adc50523_26 101 201, check_3161adc50523_26 101 202, check_3161adc50523_26 101 505, check_3161adc50523_26 101 506, check_3161adc50523_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第二十七条　违反本条例第十九条第一款规定，擅自移植树木的，由城市绿化行政主管部门处树木基准价值二倍以下罚款；造成树木死亡的，处树木基准价值二倍以上五倍以下罚款。擅自砍伐树木的，处树木基准价值五倍以上十倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_3161adc50523_27 := scaledBand 2 5
theorem rule_3161adc50523_27 (base paid : Nat) :
    check_3161adc50523_27 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_3161adc50523_27 101 201, check_3161adc50523_27 101 202, check_3161adc50523_27 101 505, check_3161adc50523_27 101 506, check_3161adc50523_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第二十二条　违反本条例第十条规定，在水库淹没区土地上耕种的，由市水行政主管部门责令停止违法行为，限期恢复原状；逾期不恢复的，依据《中华人民共和国行政强制法》有关规定执行，并按照耕种面积处每平方米一元以下罚款。
罚款上限 · 「一元以下罚款」
-/
def check_5058bfab234b_22 := ceilingMet 100
theorem rule_5058bfab234b_22 (actual : Nat) : check_5058bfab234b_22 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_5058bfab234b_22 99, check_5058bfab234b_22 100, check_5058bfab234b_22 101) = (true, true, false) := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第十条　单位或者个人可以利用待建土地、空闲厂区、边角空地、未移交道路或者其他闲置场所建设临时停车场。
住宅小区专用停车场不能满足业主停车需求的，由住宅小区专有部分面积占比和人数占比均为三分之二以上的业主参与表决，并经参与表决专有部分面积和参与表决人数四分之三以上的业主同意，物业服务企业或者居民委员会可以利用业主共有道路或者场地建设临时停车场。
依据前两款规定建设临时停车场的，应当向城市管理行政执法部门提出申请，由城市管理行政执法部门征求住建、自然资源、公安机关交通管理、应急管理等主管部门意见后，在五个工作日内作出批准或者不予批准决定。
比例下限 · 「三分之二以上」
-/
def check_c5f4d9d4e108_10 := fractionMin 2 3
theorem rule_c5f4d9d4e108_10 (total part : Nat) :
    check_c5f4d9d4e108_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c5f4d9d4e108_10 3 1, check_c5f4d9d4e108_10 3 2, check_c5f4d9d4e108_10 3 3, check_c5f4d9d4e108_10 0 0, check_c5f4d9d4e108_10 3 4) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
