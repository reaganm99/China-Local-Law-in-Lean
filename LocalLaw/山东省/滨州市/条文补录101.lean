import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第十八条　中小学校、校外配餐机构、校外托管机构使用直接接触食品的包装材料、容器等食品相关产品，应当建立进货查验记录制度，查验供货者的资质证明、产品合格证明等文件，并保存相关凭证。记录和凭证保存期限不得少于食品相关产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_04e56690c44c_18 := floorMet 2
theorem rule_04e56690c44c_18 (actual : Nat) : check_04e56690c44c_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_04e56690c44c_18 1, check_04e56690c44c_18 2, check_04e56690c44c_18 3) = (false, true, true) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文
第十九条　供热企业对供热设施充水试压，应当提前五日通知热用户。充水试压时，出现室内供热设施漏水等异常情况，热用户应当及时通知供热企业。
供热企业应当在采暖期开始七日前进行预供热，做好调试、排气等工作。
提前量 · 「提前五日」
-/
def check_5d7cb166ef77_19 := leadDifference 5
theorem rule_5d7cb166ef77_19 (actual : Nat) : check_5d7cb166ef77_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_5d7cb166ef77_19 4, check_5d7cb166ef77_19 5, check_5d7cb166ef77_19 6) = (-1, 0, 1) := by decide

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文
第二十四条　在本市行政区域内生产经营冬枣苗木的，应当依法办理农作物种子生产经营许可证。
冬枣苗木生产经营者应当建立生产经营档案，记载产地、品种、繁殖材料来源、苗木流向等内容，保存期不得少于五年，保证可追溯。
数量下限 · 「不得少于五年」
-/
def check_e613b7ffa3e3_24 := floorMet 5
theorem rule_e613b7ffa3e3_24 (actual : Nat) : check_e613b7ffa3e3_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e613b7ffa3e3_24 4, check_e613b7ffa3e3_24 5, check_e613b7ffa3e3_24 6) = (false, true, true) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文
第三十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_de3dc0281809_36 := moreThanHalf
theorem rule_de3dc0281809_36 (total yes : Nat) :
    check_de3dc0281809_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de3dc0281809_36 6 3, check_de3dc0281809_36 6 4, check_de3dc0281809_36 5 3, check_de3dc0281809_36 5 6, check_de3dc0281809_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文
第五十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
地方性法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_de3dc0281809_53 := moreThanHalf
theorem rule_de3dc0281809_53 (total yes : Nat) :
    check_de3dc0281809_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de3dc0281809_53 6 3, check_de3dc0281809_53 6 4, check_de3dc0281809_53 5 3, check_de3dc0281809_53 5 6, check_de3dc0281809_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文
第六十六条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_de3dc0281809_66 := moreThanHalf
theorem rule_de3dc0281809_66 (total yes : Nat) :
    check_de3dc0281809_66 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de3dc0281809_66 6 3, check_de3dc0281809_66 6 4, check_de3dc0281809_66 5 3, check_de3dc0281809_66 5 6, check_de3dc0281809_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第十九条　任何单位和个人不得擅自占用城区道路，确需临时占用的，应当经行政主管部门批准。
临时占用城区道路的期限一般不得超过6个月。占用期满后需要继续占用的，占道单位或者个人应当在使用期届满30日前办理延期占用手续。
临时占用期满，占道单位或者个人应当及时清理占用现场，恢复原状。
数量上限 · 「不得超过6个月」
-/
def check_ab4a4b09ee0a_19 := ceilingMet 6
theorem rule_ab4a4b09ee0a_19 (actual : Nat) : check_ab4a4b09ee0a_19 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ab4a4b09ee0a_19 5, check_ab4a4b09ee0a_19 6, check_ab4a4b09ee0a_19 7) = (true, true, false) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第十二条　新建、改建、扩建工程建设项目绿地率应当达到下列标准：
（一）居住区符合国家城市居住区规划设计标准；
（二）行政办公、体育、教育科研项目不低于百分之三十五；
（三）医疗、卫生项目不低于百分之四十；
（四）城市主干道不低于百分之三十，次干道不低于百分之二十五；
（五）城市公园不低于百分之七十，以植物造景为主，园林建筑及小品占地面积不得超过总面积的百分之三十；
（六）其他建设项目符合国家和山东省有关建设用地控制标准。
比例下限 · 「不低于百分之三十五」
-/
def check_2047fc9d98bc_12 := fractionMin 35 100
theorem rule_2047fc9d98bc_12 (total part : Nat) :
    check_2047fc9d98bc_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_2047fc9d98bc_12 100 34, check_2047fc9d98bc_12 100 35, check_2047fc9d98bc_12 100 36, check_2047fc9d98bc_12 0 0, check_2047fc9d98bc_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第二十六条　建设工程或者其他特殊情况需要临时占用城市公共绿地的，应当报行政审批服务主管部门审批。
申请人应当提供以下材料：
（一）临时占用城市绿地审批申请表；
（二）建设用地规划许可证；
（三）标明临时占用城市绿地的1:500地形图；
（四）权属人的意见及临时占用城市绿地方案和技术措施；
（五）申请人身份证明、授权委托书和受委托代理人身份证明。
（六）其他特殊需要申请临时占用城市公共绿地的，应当提供相关证明文件。
因抢险救灾急需临时占用绿地的，可以先行占用，事后补办审批手续。
临时占用城市公共绿地的期限不得超过两年。占用期满后，占用单位应当清场退地，恢复原状。
数量上限 · 「不得超过两年」
-/
def check_2047fc9d98bc_26 := ceilingMet 2
theorem rule_2047fc9d98bc_26 (actual : Nat) : check_2047fc9d98bc_26 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2047fc9d98bc_26 1, check_2047fc9d98bc_26 2, check_2047fc9d98bc_26 3) = (true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第七条　公民在公共场所应当自觉遵守公共秩序，爱护公共设施，维护公共环境卫生，并遵守以下规定：
（一）衣着得体，举止端庄，用语礼貌，不袒胸露背，不大声喧哗，不说脏话；
（二）购买商品和等候服务时依次排队，不加塞，不拥挤，不捎带，不越黄线;
（三）使用电梯时先下后上，搭乘自动扶梯时靠右侧站立，上下楼梯时靠右侧行走；
（四）组织广场舞、文艺汇演等文体娱乐活动时，合理使用场地、设施和音响器材，不影响他人的生活、学习和工作；
（五）减少吸烟行为，不在室内公共场所、室内工作场所和其他禁止吸烟的场所吸烟；
（六）不随地便溺、吐痰，不乱扔果皮、纸屑、烟蒂、口香糖、塑料瓶（袋）等废弃物，不随意焚烧抛撒丧葬祭奠物品；
（七）不损坏公共设施设备，不踩踏绿地，不折摘花木果实；
（八）禁止在居民生活区饲养烈性犬，禁止携带烈性犬、大型犬出入公共场所以及其他人员密集场所；携犬出户由成年人使用不超过两米的牵引带牵领，并及时清理犬只排泄物；
（九）不在禁止区域摆摊设点、露天烧烤；
（十）使用公共卫生间后应当即时冲水，维护卫生清洁，不占用残障人士专用卫生间；
（十一）停放车辆或者放置其他物品不占用、堵塞、封闭疏散通道、安全出口、消防通道。不堵塞他人车库门、不占用他人停车位。不占用公共空间、绿地，不妨碍他人通行；
（十二）不在市、县（区）规定的禁止燃放烟花爆竹的时间或区域燃放烟花爆竹；
（十三）不在建筑物、构筑物的外墙、楼道、楼梯和人行道、树木、电线杆、户外管线及其他户外设施上乱涂乱画或者非法张贴、挂置宣传物品；
（十四）不在城区道路、交通路口向过往车辆驾驶员发放小广告、小卡片等宣传品；
（十五）友善待人，为他人提供力所能及的帮助。热情为他人指引道路；当他人处于伤病或者危难时，在能力范围内予以救助；
（十六）法律、法规和文明公约确定的其他文明行为规范。
前款第八项规定的烈性犬、大型犬的体型标准及种类由市公安机关会同畜牧主管部门确定并公布。
数量上限 · 「不超过两米」
-/
def check_381d90849260_7 := ceilingMet 2
theorem rule_381d90849260_7 (actual : Nat) : check_381d90849260_7 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_381d90849260_7 1, check_381d90849260_7 2, check_381d90849260_7 3) = (true, true, false) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第十九条　维护保养单位应当对其维护保养电梯的安全性能负责，履行下列义务：
（一）按照电梯安全技术规范、相关标准和电梯产品安装使用维护保养说明的要求，实施维护保养；
（二）现场作业不得少于二人，作业现场应当设置警示标志，采取安全防护措施；
（三）设立二十四小时值班电话，受理故障报告；
（四）实施或者配合应急救援；
（五）建立维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
（六）在电梯的显著位置明示维护保养标识；
（七）对作业人员进行技能培训和安全教育；
（八）指导和协助使用管理单位完善电梯安全技术档案，健全安全管理制度；
（九）法律法规规定的其他义务。
数量下限 · 「不得少于二人」
-/
def check_292afea25931_19 := floorMet 2
theorem rule_292afea25931_19 (actual : Nat) : check_292afea25931_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_292afea25931_19 1, check_292afea25931_19 2, check_292afea25931_19 3) = (false, true, true) := by decide

end LocalLaw.Supplement
