import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文
第八条　乡村绿化率应当符合下列标准：
（一）宜林宜草的荒山、荒沟、荒丘、荒滩绿化率不低于百分之九十；
（二）县道林木绿化率不低于百分之三十，乡道林木绿化率不低于百分之四十，村道林木绿化率不低于百分之五十；
（三）河道岸线内宜林宜草地绿化率不低于百分之九十五；
（四）水库保护区范围内宜林宜草地绿化率不低于百分之九十五；
（五）村庄建设区林木绿化率不低于百分之三十；
（六）机关、企业、学校、医院等单位的绿化参照《吕梁市城市绿化条例》执行；
（七）其他绿化参照国家和省有关规定执行。
比例下限 · 「不低于百分之四十」
-/
def check_9fe9c63433b4_8 := fractionMin 40 100
theorem rule_9fe9c63433b4_8 (total part : Nat) :
    check_9fe9c63433b4_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_9fe9c63433b4_8 100 39, check_9fe9c63433b4_8 100 40, check_9fe9c63433b4_8 100 41, check_9fe9c63433b4_8 0 0, check_9fe9c63433b4_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文
第二十条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿。表决稿由主席团提请大会全体会议表决，表决采用无记名方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d5f91d80b5c7_20 := moreThanHalf
theorem rule_d5f91d80b5c7_20 (total yes : Nat) :
    check_d5f91d80b5c7_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d5f91d80b5c7_20 6 3, check_d5f91d80b5c7_20 6 4, check_d5f91d80b5c7_20 5 3, check_d5f91d80b5c7_20 5 6, check_d5f91d80b5c7_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文
第二十八条　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议对法规草案修改稿进行审议。
法规草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出表决稿。表决由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d5f91d80b5c7_28 := moreThanHalf
theorem rule_d5f91d80b5c7_28 (total yes : Nat) :
    check_d5f91d80b5c7_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d5f91d80b5c7_28 6 3, check_d5f91d80b5c7_28 6 4, check_d5f91d80b5c7_28 5 3, check_d5f91d80b5c7_28 5 6, check_d5f91d80b5c7_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文
第三十三条　法规草案经常务委员会会议第一次审议后，应当在新闻媒体上公布、征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_d5f91d80b5c7_33 := floorMet 30
theorem rule_d5f91d80b5c7_33 (actual : Nat) : check_d5f91d80b5c7_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d5f91d80b5c7_33 29, check_d5f91d80b5c7_33 30, check_d5f91d80b5c7_33 31) = (false, true, true) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文
第四十二条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案，法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_d5f91d80b5c7_42 := moreThanHalf
theorem rule_d5f91d80b5c7_42 (total yes : Nat) :
    check_d5f91d80b5c7_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d5f91d80b5c7_42 6 3, check_d5f91d80b5c7_42 6 4, check_d5f91d80b5c7_42 5 3, check_d5f91d80b5c7_42 5 6, check_d5f91d80b5c7_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第三十条　机动车驾驶人在公共通行区域停放车辆，应当遵守下列规定：
（一）在允许停放的时段在停车泊位内停放；
（二）按照标识方向或者道路顺行方向停放；
（三）非电动新能源车辆不得占用充电专用泊位；
（四）在政府设置的免费停车设施车辆连续停放不得超过七十二小时；
按照规定缴纳停车服务费；
（六）法律、法规关于机动车停放的其他规定。
数量上限 · 「不得超过七十二小时」
-/
def check_c0ab153d938a_30 := ceilingMet 72
theorem rule_c0ab153d938a_30 (actual : Nat) : check_c0ab153d938a_30 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_c0ab153d938a_30 71, check_c0ab153d938a_30 72, check_c0ab153d938a_30 73) = (true, true, false) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第十一条　新建、改建、扩建工程项目按照城市绿化规划安排绿化用地。绿化用地标准按照下列规定执行：
（一）新建居住区绿地率不得低于百分之三十，改建的居住区绿地率不得低于百分之二十五；改建前绿地率超过百分之二十五的，改建时不得低于原有标准；
（二）新建学校、医院、休（疗）养院（所）、机关、团体、公共文化等单位的绿地率不得低于百分之三十五；改建的单位绿地率不低于百分之三十；
（三）城市道路主干道绿地率不得低于百分之二十，次干道绿地率不得低于百分之十五；
（四）工业企业、交通枢纽、仓储、商业中心等绿地率不得低于百分之二十；
（五）产生有害气体及污染物的工厂应根据国家标准设立不少于五十米的防护林带，其绿地率不低于百分之三十；
（六）公共绿地中绿化用地所占比率，按照有关规定执行；
（七）加油（气）站、民爆物品生产（销售）企业等特殊行业的工程建设项目绿化用地标准按照有关规定执行；
（八）其他工程建设项目绿地率不得低于百分之二十。
属于旧城改造的，前款规定的比率可以降低百分之五。
改建、扩建单体项目和老旧小区改造的，不得减少该项目原有绿地面积。
数量下限 · 「不少于五十米」
-/
def check_a7dab256e405_11 := floorMet 50
theorem rule_a7dab256e405_11 (actual : Nat) : check_a7dab256e405_11 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_a7dab256e405_11 49, check_a7dab256e405_11 50, check_a7dab256e405_11 51) = (false, true, true) := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十条　城市道路挖掘可能影响交通安全的，应当事先征得公安机关交通管理部门的同意。
公安机关交通管理部门应当加强对挖掘道路的交通安全监督检查。对未中断交通的施工作业道路,发生交通阻塞时,及时做好分流、疏导,维护交通秩序。需要封闭道路中断交通的,除紧急情况外,应当提前五日向社会公告。
提前量 · 「提前五日」
-/
def check_05e8330a2d58_10 := leadDifference 5
theorem rule_05e8330a2d58_10 (actual : Nat) : check_05e8330a2d58_10 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_05e8330a2d58_10 4, check_05e8330a2d58_10 5, check_05e8330a2d58_10 6) = (-1, 0, 1) := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十五条　违反本条例第九条规定，由市政管理部门责令停止违法行为，限期改正，恢复原状，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_05e8330a2d58_15 := ceilingMet 2000000
theorem rule_05e8330a2d58_15 (actual : Nat) : check_05e8330a2d58_15 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_05e8330a2d58_15 1999999, check_05e8330a2d58_15 2000000, check_05e8330a2d58_15 2000001) = (true, true, false) := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十六条　违反本条例第十一条第（一）项、第（二）项、第（三）项、第（四）项、第（五）项规定，由市政管理部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_05e8330a2d58_16 := ceilingMet 2000000
theorem rule_05e8330a2d58_16 (actual : Nat) : check_05e8330a2d58_16 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_05e8330a2d58_16 1999999, check_05e8330a2d58_16 2000000, check_05e8330a2d58_16 2000001) = (true, true, false) := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十七条　违反本条例第十一条第（八）项规定的，由市政管理部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_05e8330a2d58_17 := ceilingMet 2000000
theorem rule_05e8330a2d58_17 (actual : Nat) : check_05e8330a2d58_17 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_05e8330a2d58_17 1999999, check_05e8330a2d58_17 2000000, check_05e8330a2d58_17 2000001) = (true, true, false) := by decide

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文
第二十条　工业固体废物产生单位、利用单位在工业固体废物利用过程中，造成工业固体废物扬散、流失、渗漏或者其他环境污染的，由生态环境部门责令改正，没收违法所得，处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_f4bb120028fc_20 := scaledBand 1 3
theorem rule_f4bb120028fc_20 (base paid : Nat) :
    check_f4bb120028fc_20 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f4bb120028fc_20 101 100, check_f4bb120028fc_20 101 101, check_f4bb120028fc_20 101 303, check_f4bb120028fc_20 101 304, check_f4bb120028fc_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第二十四条　规划主管部门或者乡（镇）人民政府无法确定违法建设责任人的，应当通过在违法建设工程的显著位置张贴公告并且在所在地主要报刊、政府网站发布公告等形式，督促责任人依法接受处理，公告期不得少于六十日。
公告期届满仍无法确定责任人或者责任人拒不接受处理的，规划主管部门或者乡（镇）人民政府应当向市、县（市、区）人民政府报告，并根据市、县（市、区）人民政府作出的决定，依法实施强制拆除，不能拆除的，依法予以没收。
数量下限 · 「不得少于六十日」
-/
def check_100b8614b602_24 := floorMet 60
theorem rule_100b8614b602_24 (actual : Nat) : check_100b8614b602_24 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_100b8614b602_24 59, check_100b8614b602_24 60, check_100b8614b602_24 61) = (false, true, true) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第四十九条　违反本条例规定，驾驶人或者乘车人向车外抛洒物品，属驾驶人行为的，由公安机关交通管理部门给予警告或者处二百元以下罚款；属乘车人行为的，由公安机关交通管理部门给予警告或者处五十元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_bc072e6bf9dd_49 := ceilingMet 20000
theorem rule_bc072e6bf9dd_49 (actual : Nat) : check_bc072e6bf9dd_49 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_bc072e6bf9dd_49 19999, check_bc072e6bf9dd_49 20000, check_bc072e6bf9dd_49 20001) = (true, true, false) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第三十一条　市、县（市、区）人民政府应当建立和完善生态保护补偿制度。通过财政纵向补偿、地区间横向补偿等获得的生态保护补偿资金，由市、县（市、区）人民政府确定不低于百分之三十用于水土保持。
市、县（市、区）人民政府应当积极探索市场化生态补偿机制，为市场化生态补偿活动提供必要的支持，并依法建立健全相关激励机制和监督管理制度。
鼓励市场主体通过产权交易、产业协作、公益认领项目、购买生态产品和服务等方式参与水土保持。
比例下限 · 「不低于百分之三十」
-/
def check_c433522ff25f_31 := fractionMin 30 100
theorem rule_c433522ff25f_31 (total part : Nat) :
    check_c433522ff25f_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_c433522ff25f_31 100 29, check_c433522ff25f_31 100 30, check_c433522ff25f_31 100 31, check_c433522ff25f_31 0 0, check_c433522ff25f_31 100 101) =
    (false, true, true, false, false) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第四十一条　违反本条例规定，拒不缴纳水土保持补偿费的，由市、县（市、区）人民政府水行政主管部门责令限期缴纳；逾期不缴纳的，依照《中华人民共和国水土保持法》第五十七条的规定处理，可以按照下列规定予以罚款：
（一）逾期三十日以下的，处应缴水土保持补偿费一倍以下罚款；
（二）逾期超过三十日不满六十日的，处应缴水土保持补偿费一倍以上二倍以下罚款；
（三）逾期六十日以上的，处应缴水土保持补偿费二倍以上三倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_c433522ff25f_41 := scaledBand 1 2
theorem rule_c433522ff25f_41 (base paid : Nat) :
    check_c433522ff25f_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c433522ff25f_41 101 100, check_c433522ff25f_41 101 101, check_c433522ff25f_41 101 202, check_c433522ff25f_41 101 203, check_c433522ff25f_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第十三条　企业事业单位和其他生产经营者应当按照有关规定和监测规范对本单位排污情况自行监测，建立监测数据档案，向社会公开监测数据，并对监测数据的真实性和准确性负责，原始监测记录保存期限不得少于三年。
重点排污单位应当安装与生态环境主管部门监控设备联网的水污染物排放自动监测设备，对排放有毒有害水污染物的排污口和周边环境进行监测，并如实公开排污信息、水污染防治设施的建设和运行情况、突发水污染事故应急方案等信息。
数量下限 · 「不得少于三年」
-/
def check_f9920f949fbf_13 := floorMet 3
theorem rule_f9920f949fbf_13 (actual : Nat) : check_f9920f949fbf_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f9920f949fbf_13 2, check_f9920f949fbf_13 3, check_f9920f949fbf_13 4) = (false, true, true) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第二十三条　驾驶电动自行车上道路行驶，应当符合下列要求：
（一）驾驶人年满十六周岁，没有妨碍安全驾驶的身体缺陷和疾病;
（二）携带行驶证和悬挂号牌;
（三）驾乘人员应当规范佩戴符合相关国家标准（尚未出台国家标准的应当符合行业标准）的安全头盔。
（四）只能搭载一名十六周岁以下未成年人，搭载六周岁以下未成年人的使用安全座椅;
（五）在核定载重量范围内载物，载物的长、宽、高符合法定标准;
（六）法律法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_a5576143d476_23 := floorMet 16
theorem rule_a5576143d476_23 (actual : Nat) : check_a5576143d476_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_a5576143d476_23 15, check_a5576143d476_23 16, check_a5576143d476_23 17) = (false, true, true) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第二十七条　互联网租赁电动自行车企业应当依法规范经营，维护道路交通安全和市容环境秩序，履行企业安全管理主体责任，并遵守下列规定：
经营服务前三十日内向交通运输部门报备营业执照、经营许可证等相关材料；
按照落地经营协议投放车辆；
（三）运营信息接入交通运输部门监管平台；
（四）建立投诉处理机制，及时受理、处理车辆性能、停放秩序等方面的社会投诉举报；
（五）加强车辆安全管理，引导用户安全文明出行；
（六）建立健全骑行保险理赔机制，为使用者购买意外伤害保险，为车辆购买第三者责任保险；
（七）禁止向未满十六周岁未成年人提供车辆服务；
（八）配备必要的管理维护人员，规范车辆调度、停放、回收等管理，及时清理占用道路、绿地等公共场所的车辆；
（九）随车配备安全头盔。
未满周岁 · 「未满十六周岁」
-/
def check_a5576143d476_27 := younger 16
theorem rule_a5576143d476_27 (actual : Nat) : check_a5576143d476_27 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_a5576143d476_27 15, check_a5576143d476_27 16, check_a5576143d476_27 17) = (true, false, false) := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第十八条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
维护保养单位应当对电梯维护保养质量和安全性能负责，履行下列义务：
（一）制定安全管理制度、应急救援预案、维护保养计划；
（二）在电梯显著位置标明本单位的名称、救援电话，确保电话随时有效应答；
（三）在维护保养期间采取围蔽、警示等安全防护措施；
（四）维保作业时，现场作业人员不得少于二人，且至少一人持证；
实行二十四小时值班制度，接到电梯被困故障或者事故报告后，应当立即赶赴现场，并实施救援；
（六）发现电梯存在严重事故隐患的，通知使用单位暂停使用并报告电梯监督管理部门；
（七）对电梯维护保养人员培训考核合格后方可持证上岗，定期组织安全教育和专业技能培训；
（八）按照规定建立并保存电梯维护保养档案；
（九）维护保养记录、自检报告、试（校）验数据不得造假或者失实；
（十）法律法规或者安全技术规范规定的其他电梯维护保养义务。
数量下限 · 「不得少于二人」
-/
def check_b33ce7ed29b7_18 := floorMet 2
theorem rule_b33ce7ed29b7_18 (actual : Nat) : check_b33ce7ed29b7_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b33ce7ed29b7_18 1, check_b33ce7ed29b7_18 2, check_b33ce7ed29b7_18 3) = (false, true, true) := by decide

end LocalLaw.Supplement
