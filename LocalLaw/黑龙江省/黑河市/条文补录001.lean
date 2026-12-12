import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第五十八条　市人民代表大会及其常务委员会通过的地方性法规，应当在通过之日起15日内报省人民代表大会常务委员会批准。
报请批准地方性法规，应当提交报请批准的书面报告、地方性法规文本及其说明、必要的参阅资料。列入省人民代表大会常务委员会会议议程的，常务委员会指派有关负责人在省人民代表大会常务委员会全体会议上作说明。
省人民代表大会常务委员会会议审议后退回修改的，依照本条例第四章、第五章的规定对修改内容进行审议和表决后，再报请省人民代表大会常务委员会批准。
日数余量 · 「15日内」
-/
def check_d1e809aaf680_58 := remaining .day 15
theorem rule_d1e809aaf680_58 (used : Nat) :
    (∃ r : Int, check_d1e809aaf680_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d1e809aaf680_58 .day 14, check_d1e809aaf680_58 .day 15, check_d1e809aaf680_58 .day 16, check_d1e809aaf680_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第六十六条　常务委员会应当在地方性法规批准后7个工作日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会备案，并同时报送相关电子文本。
工作日数余量 · 「7个工作日内」
-/
def check_d1e809aaf680_66 := remaining .workday 7
theorem rule_d1e809aaf680_66 (used : Nat) :
    (∃ r : Int, check_d1e809aaf680_66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_d1e809aaf680_66 .workday 6, check_d1e809aaf680_66 .workday 7, check_d1e809aaf680_66 .workday 8, check_d1e809aaf680_66 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文
第三十六条　常务委员会组成人员对各项报告的审议意见由有关专门委员会或者常务委员会工作机构及时进行汇总整理，并在常务委员会会议结束后的十日内，由常务委员会办公室转交市人民政府、市监察委员会、市中级人民法院、市人民检察院研究处理。除另有规定外，市人民政府、市监察委员会、市中级人民法院、市人民检察院应当将研究处理情况在三个月内向常务委员会提出书面报告。
有关专门委员会或者常务委员会工作机构应当与报告涉及的机关或者部门就审议意见进行沟通，了解掌握其主要负责人研究处理常务委员会组成人员审议意见的情况。
常务委员会办公室对审议意见研究处理情况适时督办。
日数余量 · 「十日内」
-/
def check_b1cd00625b3f_36 := remaining .day 10
theorem rule_b1cd00625b3f_36 (used : Nat) :
    (∃ r : Int, check_b1cd00625b3f_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b1cd00625b3f_36 .day 9, check_b1cd00625b3f_36 .day 10, check_b1cd00625b3f_36 .day 11, check_b1cd00625b3f_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文
第二十六条　违反本条例规定，有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：
（一）餐饮服务经营者未主动对消费者进行反餐饮浪费提示提醒的，责令改正，给予警告。
（二）餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
（三）设有食堂的单位未制定或者未实施防止餐饮浪费措施的，责令改正，给予警告。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4bab1cb1801d_26 := inBand 100000 1000000
theorem rule_4bab1cb1801d_26 (fen : Nat) :
    check_4bab1cb1801d_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4bab1cb1801d_26 99999, check_4bab1cb1801d_26 100000, check_4bab1cb1801d_26 1000000, check_4bab1cb1801d_26 1000001) =
    (false, true, true, false) := by decide

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文
第三十条　有关部门及其工作人员有下列情形之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行或者不正确履行工作职责，给试车单位、试车服务机构造成损失或者不良影响的；
（二）工作中态度蛮横、推诿扯皮、效率低下的；
（三）干预试车单位自主选择试车服务机构或者相关服务单位的；
（四）泄露或者非法向他人提供在履行职责过程中知悉的试车单位、试车服务机构测试数据等商业秘密和保密商务信息的；
（五）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「有关部门及其工作人员有下列情形之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_886aef6abb1e_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_886aef6abb1e_30 (x1 x2 x3 x4 x5 : Bool) :
    check_886aef6abb1e_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_886aef6abb1e_30, and_assoc]
example : (check_886aef6abb1e_30 false false false false false, check_886aef6abb1e_30 false false false false true, check_886aef6abb1e_30 true false false false false) =
    (false, true, true) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第四十八条　公民应当自觉维护公共环境卫生，不得有下列行为：
（一）随地吐痰、便溺；
（二）乱扔果皮（核）、纸屑、烟蒂、口香糖残渣、包装纸（袋、盒）、饮料罐（瓶、盒）、塑料袋等废弃物；
（三）乱倒污水、粪便，乱扔动物尸体；
（四）从建筑物、车辆内向外抛掷垃圾等废弃物；
（五）在露天场所、垃圾收集容器内焚烧枝叶杂草、垃圾或者其他废弃物；
（六）从临街门店向店外清扫垃圾；
（七）在城市道路和公共场地清洗车辆；
（八）在公共场所屠宰畜禽；
（九）翻扒垃圾箱致使垃圾外溢；
（十）法律、法规规定的其他损害环境卫生的行为。
禁止行为 · 「公民应当自觉维护公共环境卫生，不得有下列行为：」
-/
def check_0667f4dd3dec_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0667f4dd3dec_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0667f4dd3dec_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0667f4dd3dec_48, and_assoc]
example : (check_0667f4dd3dec_48 false false false false false false false false false false, check_0667f4dd3dec_48 false false false false false false false false false true, check_0667f4dd3dec_48 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第五十八条　违反本条例规定，对不符合城市容貌标准、环境卫生标准的建（构）筑物或者设施，由市容环境卫生主管部门责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经市、县（市、区）人民政府批准，由市容环境卫生主管部门组织强制拆除，并可以处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0667f4dd3dec_58 := inBand 200000 2000000
theorem rule_0667f4dd3dec_58 (fen : Nat) :
    check_0667f4dd3dec_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0667f4dd3dec_58 199999, check_0667f4dd3dec_58 200000, check_0667f4dd3dec_58 2000000, check_0667f4dd3dec_58 2000001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第五十九条　违反本条例规定，有下列行为之一的，责令限期改正（清理）；逾期未改正（清理）的，由市容环境卫生主管部门按照以下规定予以处罚：
（一）违反第十四条第二款规定的，处以一千元以上一万元以下的罚款。
（二）违反第十七条第二款规定，临时堆放未苫盖的，处以二千元以上五千元以下的罚款。
（三）违反第二十三条第一款规定的，可以暂扣其经营器具，并处以二百元以上五百元以下的罚款。
（四）违反第二十六条、第三十四条第二款、第五十一条第三款和第五十二条第二款规定，随意倾倒、抛撒或者堆放生活垃圾、建筑垃圾的，对单位处以五千元以上五万元以下的罚款，对个人处以五十元以上二百元以下的罚款；违反第五十二条第一款规定，建筑垃圾混入生活垃圾的，对单位处以五百元以上三千元以下的罚款，对个人处以二十元以上二百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_0667f4dd3dec_59 := inBand 100000 1000000
theorem rule_0667f4dd3dec_59 (fen : Nat) :
    check_0667f4dd3dec_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0667f4dd3dec_59 99999, check_0667f4dd3dec_59 100000, check_0667f4dd3dec_59 1000000, check_0667f4dd3dec_59 1000001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第六十条　违反本条例规定，有下列行为之一的，责令立即改正（清理）；拒不改正（清理）的，由市容环境卫生主管部门按照以下规定予以处罚：
（一）违反第十二条第二款规定，堆放、吊挂或者晾晒有碍市容物品的，处以一百元以上二百元以下的罚款。
（二）违反第十九条和第三十五条第二项规定擅自堆放物料或者物品的，违反第二十条第一款、第三款和第三十五条第二项规定擅自从事摆摊设点、兜售、揽工等经营活动或者未按照规定地点、时间经营的，处以五十元以上二百元以下的罚款，并可以暂扣其经营器具。
（三）违反第三十四条第二款规定清洗车辆或者衣物的，违反第四十三条规定污染路面的，处以五十元以上二百元以下的罚款。
（四）违反第四十八条第四项规定的，处以二十元以上一百元以下的罚款；违反第六项、第七项和第九项规定之一的，处以一百元以上二百元以下的罚款。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_0667f4dd3dec_60 := inBand 2000 10000
theorem rule_0667f4dd3dec_60 (fen : Nat) :
    check_0667f4dd3dec_60 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_0667f4dd3dec_60 1999, check_0667f4dd3dec_60 2000, check_0667f4dd3dec_60 10000, check_0667f4dd3dec_60 10001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第六十一条　违反本条例规定，有下列行为之一的，由市容环境卫生主管部门按照以下规定处理：
（一）违反第十三条规定的，责令停止违法行为、恢复原状，并处以二千元以上五千元以下的罚款。
（二）违反第十八条第二款规定，依附城市道路和公共场地的设施出现破损、松动、移位、丢失、污秽，未及时进行维修、更换、清洗或者油饰的，责令限期改正，可以处以一千元以上一万元以下的罚款；违反第三款规定的，责令限期改正，并处以一千元以上五千元以下的罚款。
（三）违反第二十条第二款规定，未经批准擅自占用城市道路和公共场地的，责令限期改正，并处以一千元以上二千元以下的罚款；未及时清除废弃物或者临时设施的，责令限期清除，并处以五百元以上二千元以下的罚款。违反第二十一条规定，未经批准擅自挖掘城市道路和公共场地的，责令限期改正，并处以每平方米二百元以上五百元以下且不超过二万元的罚款。
（四）违反第二十八条第四款规定的，责令限期改正，对单位处以一千元以上三万元以下的罚款，对个人处以二百元以上一千元以下的罚款；造成损失的，依法赔偿损失。
（五）违反第三十二条第一款规定，乱喷涂、乱刻画、乱张贴的或者指使他人乱喷涂、乱刻画、乱张贴的，处以每处二百元以上五百元以下的罚款。
（六）违反第三十三条第三款和第三十五条第五项规定，擅自占用城市绿化用地的，责令恢复原状，用于非经营活动的，处以五百元以上一千元以下的罚款；用于经营活动，有违法所得的，处以三万元以上五万元以下的罚款，没有违法所得的，处以五千元以上二万元以下的罚款。
（七）违反第四十五条规定，未使用无烟烧烤炉具或者油烟净化设施的，处以二百元以上一千元以下的罚款。
（八）违反第四十七条规定，排放噪声干扰他人正常生活的，处以警告，警告后不改正的，处以二百元以上五百元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_0667f4dd3dec_61 := inBand 200000 500000
theorem rule_0667f4dd3dec_61 (fen : Nat) :
    check_0667f4dd3dec_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0667f4dd3dec_61 199999, check_0667f4dd3dec_61 200000, check_0667f4dd3dec_61 500000, check_0667f4dd3dec_61 500001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第六十二条　市容环境卫生责任人未按照规定履行市容环境卫生责任区责任的，由市容环境卫生主管部门责令限期履行；逾期未履行的，处以五百元以上一千元以下的罚款。
市容环境卫生主管部门未履行市容环境卫生责任区责任的，由有权机关对主要领导、主管领导和直接责任人给予行政处分。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_0667f4dd3dec_62 := inBand 50000 100000
theorem rule_0667f4dd3dec_62 (fen : Nat) :
    check_0667f4dd3dec_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_0667f4dd3dec_62 49999, check_0667f4dd3dec_62 50000, check_0667f4dd3dec_62 100000, check_0667f4dd3dec_62 100001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第六十七条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_0667f4dd3dec_67 := reached 20180101
theorem rule_0667f4dd3dec_67 (d : Nat) (h : check_0667f4dd3dec_67 d) (later : Nat) (le : d ≤ later) :
    check_0667f4dd3dec_67 later := reached_later h le
example : ¬ check_0667f4dd3dec_67 20171231 ∧ check_0667f4dd3dec_67 20180101 := by
  unfold check_0667f4dd3dec_67 reached
  decide

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文
第四十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_b6d9d8eb846f_41 := reached 20201001
theorem rule_b6d9d8eb846f_41 (d : Nat) (h : check_b6d9d8eb846f_41 d) (later : Nat) (le : d ≤ later) :
    check_b6d9d8eb846f_41 later := reached_later h le
example : ¬ check_b6d9d8eb846f_41 20200930 ∧ check_b6d9d8eb846f_41 20201001 := by
  unfold check_b6d9d8eb846f_41 reached
  decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第十二条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建制药、化工、造纸、农药等对水体污染严重的建设项目，或者改建增加排污量的建设项目；
（二）破坏水源涵养林、水土保持林以及与水源保护相关的植被；
（三）堆放或者储存化工原料、危险化学品、油类、放射性物质以及其他有毒有害的物品；
（四）使用高毒、高残留农药；
（五）向水体排放或者倾倒工业废渣、生活垃圾、农作物秸秆和其他废弃物，建设或者利用渗井、渗坑排放或者倾倒含有毒污染物的废水、含病原体的污水和其他水污染物；
（六）使用电力、炸药、毒药和其他化学物品捕捞；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_a86f8e2c5bfa_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a86f8e2c5bfa_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a86f8e2c5bfa_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a86f8e2c5bfa_12, and_assoc]
example : (check_a86f8e2c5bfa_12 false false false false false false false, check_a86f8e2c5bfa_12 false false false false false false true, check_a86f8e2c5bfa_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第十三条　在饮用水水源二级保护区内，除遵守本条例第十二条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放工业废渣、生活垃圾、农作物秸秆和其他废弃物；
（四）建设畜禽养殖场、养殖小区；
（五）修建墓地；
（六）采石（砂）、取土等活动；
（七）丢弃或者掩埋动物尸体；
（八）使用农药，丢弃农药、农药包装物；
（九）在水体清洗车辆、农药施用器械和其他污染水体水质的物品；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，除遵守本条例第十二条的规定外，还禁止下列行为：」
-/
def check_a86f8e2c5bfa_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a86f8e2c5bfa_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a86f8e2c5bfa_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a86f8e2c5bfa_13, and_assoc]
example : (check_a86f8e2c5bfa_13 false false false false false false false false false false, check_a86f8e2c5bfa_13 false false false false false false false false false true, check_a86f8e2c5bfa_13 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第十四条　在饮用水水源一级保护区内，除遵守本条例第十二条、第十三条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、畜禽养殖、耕种以及旅游、游泳、垂钓、水上训练、露营、野炊、放牧等可能污染饮用水水体的行为；
（三）在水体停靠与保护水源无关的船舶；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除遵守本条例第十二条、第十三条的规定外，还禁止下列行为：」
-/
def check_a86f8e2c5bfa_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a86f8e2c5bfa_14 (x1 x2 x3 x4 : Bool) :
    check_a86f8e2c5bfa_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a86f8e2c5bfa_14, and_assoc]
example : (check_a86f8e2c5bfa_14 false false false false, check_a86f8e2c5bfa_14 false false false true, check_a86f8e2c5bfa_14 true false false false) =
    (false, true, true) := by decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第二十四条　违反本条例规定有下列行为的，按照下列规定予以处罚：
（一）使用高毒、高残留农药的，由农业农村主管部门责令改正，使用者为单位的，处以五万元以上十万元以下的罚款，使用者为个人的，处以一千元以上一万元以下的罚款。
（二）使用电力、炸药、毒药或者其他化学物品捕捞的，由农业农村主管部门没收渔获物和违法所得，处以一千元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
（三）丢弃或者掩埋动物尸体的，由农业农村主管部门责令无害化处理，所需处理费用由违法行为人承担，可以处以一千元以上三千元以下的罚款。
（四）在水体清洗车辆和其他物品污染水源水质的，由生态环境主管部门责令停止违法行为，采取补救措施，对单位处以二千元以上一万元以下的罚款，对个人处以二百元以上五百元以下的罚款。
（五）在水体停靠与保护水源无关船舶的，由交通运输主管部门或者海事管理机构责令驶离；拒不驶离的，处以二千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a86f8e2c5bfa_24 := inBand 5000000 10000000
theorem rule_a86f8e2c5bfa_24 (fen : Nat) :
    check_a86f8e2c5bfa_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a86f8e2c5bfa_24 4999999, check_a86f8e2c5bfa_24 5000000, check_a86f8e2c5bfa_24 10000000, check_a86f8e2c5bfa_24 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
