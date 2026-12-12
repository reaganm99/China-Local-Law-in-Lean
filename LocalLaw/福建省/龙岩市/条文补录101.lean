import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文
第十一条　市、县（市、区）人民政府及其有关主管部门应当建立健全教育用地确权、登记和学校产权登记制度，保证教育用地不被挪用。
规划预留的中小学校、幼儿园建设用地，自然资源主管部门应当核定建设用地位置和界线，任何单位和个人不得擅自改变用途，不得侵占其界线范围内的土地。
因省以上重点工程、城市基础设施建设确需改变的，由自然资源主管部门会同教育主管部门按规定调整，并安排不少于原校园建设用地有效面积的土地予以调整，调整的土地位置应当符合国家和省规定的服务半径、选址等要求，并按照原审批程序报请批准、备案后向社会公布。
确需临时使用中小学校、幼儿园规划用地的，应当征得教育和自然资源主管部门同意，并依法办理有关手续。中小学校、幼儿园需要用地时，临时用地单位或者个人应当自行拆除临时建设并清理场地，无偿退还临时用地。临时使用中小学校、幼儿园规划用地一般不得超过两年。
数量上限 · 「不得超过两年」
-/
def check_7629b2acbbe3_11 := ceilingMet 2
theorem rule_7629b2acbbe3_11 (actual : Nat) : check_7629b2acbbe3_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7629b2acbbe3_11 1, check_7629b2acbbe3_11 2, check_7629b2acbbe3_11 3) = (true, true, false) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
交付市人民代表大会全体会议表决未获得通过的法规案，提案人修改后可以按照本条例规定的程序重新提出，由主席团决定是否列入会议议程。
过半数 · 「过半数」
-/
def check_b974e8d83f89_30 := moreThanHalf
theorem rule_b974e8d83f89_30 (total yes : Nat) :
    check_b974e8d83f89_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b974e8d83f89_30 6 3, check_b974e8d83f89_30 6 4, check_b974e8d83f89_30 5 3, check_b974e8d83f89_30 5 6, check_b974e8d83f89_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文
第四十四条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b974e8d83f89_44 := moreThanHalf
theorem rule_b974e8d83f89_44 (total yes : Nat) :
    check_b974e8d83f89_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b974e8d83f89_44 6 3, check_b974e8d83f89_44 6 4, check_b974e8d83f89_44 5 3, check_b974e8d83f89_44 5 6, check_b974e8d83f89_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第十六条　新建建设项目应当合理安排附属绿化用地，附属绿化用地面积占建设项目用地面积的比例应当符合下列标准：
（一）居住区类建设项目不低于百分之三十；
（二）公共管理与服务设施类建设项目不低于百分之三十五；
（三）主干道总体不低于百分之二十五，次干道总体不低于百分之二十；
（四）其他类建设项目由市、县人民政府按照不低于国家和本省有关标准确定具体比例。
改建、扩建建设项目不得减少附属绿化用地面积。
自然资源主管部门审批新建建设项目时，对有用地条件的，可以提高附属绿化用地面积占建设项目用地面积的比例。
苗圃、草圃、花圃等生产绿地的建设，应当适应城市绿化建设的需要。
比例下限 · 「不低于百分之三十五」
-/
def check_27b322dc3cb1_16 := fractionMin 35 100
theorem rule_27b322dc3cb1_16 (total part : Nat) :
    check_27b322dc3cb1_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_27b322dc3cb1_16 100 34, check_27b322dc3cb1_16 100 35, check_27b322dc3cb1_16 100 36, check_27b322dc3cb1_16 0 0, check_27b322dc3cb1_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十二条　违反本条例第二十九条第四款规定，按照下列规定处罚：
（一）不按照批准的位置、面积和期限占用城市绿化用地的，由城市绿化主管部门责令改正，处以所占用绿地面积每平方米每日三十元以下罚款。
（二）经批准临时占用城市绿化用地未设立告示牌的，由城市绿化主管部门责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
（三）临时占用期满后未及时清理现场的，由城市绿化主管部门责令改正，处以二千元以上一万元以下罚款。造成损失的，依法承担赔偿责任。
罚款上限 · 「三十元以下罚款」
-/
def check_27b322dc3cb1_42 := ceilingMet 3000
theorem rule_27b322dc3cb1_42 (actual : Nat) : check_27b322dc3cb1_42 actual = true ↔ actual - 3000 = 0 :=
  ceiling_excess 3000 actual
example : (check_27b322dc3cb1_42 2999, check_27b322dc3cb1_42 3000, check_27b322dc3cb1_42 3001) = (true, true, false) := by decide

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文
第十四条　市、县两级文化主管部门对建议对象进行初步筛选后，提出拟列入保护名录的对象名单，并组织召开专家委员会进行评审。评审结果应当向社会公示，公示的时间不少于二十日。
市、县两级文化主管部门应当会同相关主管部门根据专家委员会评审结果研究拟定保护名录，报本级人民政府批准并向社会公布。
保护名录可以根据实际情况适时更新调整。
任何单位和个人不得侵占、破坏已经列入保护名录的客家文化相关资料、实物和场所。
数量下限 · 「不少于二十日」
-/
def check_c731c0733e39_14 := floorMet 20
theorem rule_c731c0733e39_14 (actual : Nat) : check_c731c0733e39_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c731c0733e39_14 19, check_c731c0733e39_14 20, check_c731c0733e39_14 21) = (false, true, true) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第六条　市、县（市、区）城市管理主管部门应当会同同级自然资源、住房和城乡建设等有关部门，组织编制户外广告设置专项规划，报本级人民政府批准后公布实施。
市城市管理主管部门应当根据专项规划组织编制户外广告和招牌设置导则，经市人民政府批准后公布实施。
编制户外广告设置专项规划、户外广告和招牌设置导则，应当采取论证会、听证会或者其他方式征求相关不同利益群体、专家、有关部门、人大代表、政协委员的意见，并将专项规划、导则草案通过政府网站、新闻媒体予以公示。公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3da722b0da77_6 := floorMet 30
theorem rule_3da722b0da77_6 (actual : Nat) : check_3da722b0da77_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3da722b0da77_6 29, check_3da722b0da77_6 30, check_3da722b0da77_6 31) = (false, true, true) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第十八条　大型户外广告版面连续空置时间不得超过三十日。
鼓励设置人在商业户外广告空置期和招租期发布公益广告。
数量上限 · 「不得超过三十日」
-/
def check_3da722b0da77_18 := ceilingMet 30
theorem rule_3da722b0da77_18 (actual : Nat) : check_3da722b0da77_18 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_3da722b0da77_18 29, check_3da722b0da77_18 30, check_3da722b0da77_18 31) = (true, true, false) := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文
第四十四条　违反本条例规定，侵占、损毁或者擅自移动暴雨灾害监测和预警设施的，由县级以上气象主管机构或者其他有关主管部门按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下的罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_26d719a891ec_44 := ceilingMet 5000000
theorem rule_26d719a891ec_44 (actual : Nat) : check_26d719a891ec_44 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_26d719a891ec_44 4999999, check_26d719a891ec_44 5000000, check_26d719a891ec_44 5000001) = (true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第十七条　在道路上驾驶电动自行车，驾驶人应当年满十六周岁，且无妨碍安全驾驶的身体缺陷和疾病。
未满十六周岁的未成年人驾驶电动自行车的，由公安机关交通管理部门责令其改正并告知监护人。
未成年人驾驶电动自行车不得载人，成年人驾驶具备搭载条件的电动自行车可以搭载一名十六周岁以下未成年人。搭载时，乘坐人员应当在驾驶人后方正向骑坐。
年满周岁 · 「年满十六周岁」
-/
def check_0d4b833aeb67_17 := floorMet 16
theorem rule_0d4b833aeb67_17 (actual : Nat) : check_0d4b833aeb67_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0d4b833aeb67_17 15, check_0d4b833aeb67_17 16, check_0d4b833aeb67_17 17) = (false, true, true) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第二十七条　互联网租赁电动自行车运营企业应当依法规范经营，维护道路交通安全和市容环境秩序，并遵守下列规定：
（一）使用的电动自行车已依法办理登记；
（二）车辆投放区域按照要求设置电子围栏、蓝牙道钉等停车设施；
（三）运营信息接入政府监管平台，车辆投放、租赁和回收等信息按照规定提供给城市管理主管部门；
（四）建立投诉处理机制，及时受理、处理车辆性能、停放秩序等方面的投诉；
（五）启用实名认证，禁止向未满十六周岁未成年人提供车辆服务；
（六）配备必要的管理维护人员，规范车辆调度、停放、回收等管理；
（七）建立日常巡查制度，加强车辆检测和维护，及时清理占用道路、绿地等未在停放区停放的车辆，及时回收损坏、废弃车辆；
（八）随车配备安全头盔，及时检查、维护和清洁。
未满周岁 · 「未满十六周岁」
-/
def check_0d4b833aeb67_27 := younger 16
theorem rule_0d4b833aeb67_27 (actual : Nat) : check_0d4b833aeb67_27 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_0d4b833aeb67_27 15, check_0d4b833aeb67_27 16, check_0d4b833aeb67_27 17) = (true, false, false) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文
第四十一条　违反本条例规定，在水土流失区内进行非抚育性、更新性采伐或者破坏防护林的，依照森林法律、法规的有关规定处罚。
违反本条例规定，在水土流失区内有下列行为之一的，由水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，对个人并处每平方米二元以下罚款，对单位并处每平方米十元以下罚款：
（一）在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物的；
（二）进行全坡面开垦、顺坡开垦耕种等不合理开发生产活动的；
（三）开垦、开发、占用和破坏植物保护带的。
违反本条例规定，在水土流失区内破坏与水土保持相关的其他植被的，由水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处五万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_02ca895d971c_41 := scaledBand 1 5
theorem rule_02ca895d971c_41 (base paid : Nat) :
    check_02ca895d971c_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_02ca895d971c_41 101 100, check_02ca895d971c_41 101 101, check_02ca895d971c_41 101 505, check_02ca895d971c_41 101 506, check_02ca895d971c_41 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
