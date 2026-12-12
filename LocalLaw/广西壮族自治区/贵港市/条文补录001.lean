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

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文
第二十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_7701f799edc0_25 := reached 20250501
theorem rule_7701f799edc0_25 (d : Nat) (h : check_7701f799edc0_25 d) (later : Nat) (le : d ≤ later) :
    check_7701f799edc0_25 later := reached_later h le
example : ¬ check_7701f799edc0_25 20250430 ∧ check_7701f799edc0_25 20250501 := by
  unfold check_7701f799edc0_25 reached
  decide

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文
第二十三条　在古码头保护范围内禁止下列行为：
（一）盗窃古码头构件；
（二）损坏或者擅自迁移、拆除古码头及其伴生的建（构）筑物；
（三）擅自砍伐或者迁移树木；
（四）损毁或者擅自移动、拆除古码头标志碑（牌）、界碑、界桩等保护标志；
（五）倾倒、堆放垃圾或者排放污染物；
（六）在古码头、建（构）筑物和保护标志上刻划、涂画、张贴；
（七）储存、使用易燃、易爆、腐蚀性等危及古码头安全的危险物品；
（八）建设与古码头保护无关的建（构）筑物；
（九）其他危及古码头安全或者影响古码头风貌的行为。
禁止行为 · 「在古码头保护范围内禁止下列行为：」
-/
def check_1956de628438_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1956de628438_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1956de628438_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1956de628438_23, and_assoc]
example : (check_1956de628438_23 false false false false false false false false false, check_1956de628438_23 false false false false false false false false true, check_1956de628438_23 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文
第二十九条　违反本条例第二十条、第二十三条第二项规定，擅自在古码头保护范围内进行与古码头保护利用无关的建设工程或者爆破、钻探、挖掘等作业的，擅自迁移、拆除古码头及其伴生的建（构）筑物的，由市、县（市、区）文化旅游行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1956de628438_29 := inBand 5000000 50000000
theorem rule_1956de628438_29 (fen : Nat) :
    check_1956de628438_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1956de628438_29 4999999, check_1956de628438_29 5000000, check_1956de628438_29 50000000, check_1956de628438_29 50000001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十一条　违反本条例第十五条规定，有下列行为之一的，由城市市容和环境卫生行政主管部门责令限期纠正违法行为，采取补救措施；拒不改正的，处二百元以上二千元以下罚款：
（一）临街建（构）筑物外立面未按照城市容貌标准定期清洗、粉刷、油饰的；
（二）在临街建筑物的顶部、阳台外、外走廊以及窗外设置有碍市容的设施，堆放、吊挂有碍市容的物品，擅自设置遮雨（阳）棚，设置安全网超出墙体的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_cb7414ef6d48_41 := inBand 20000 200000
theorem rule_cb7414ef6d48_41 (fen : Nat) :
    check_cb7414ef6d48_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_cb7414ef6d48_41 19999, check_cb7414ef6d48_41 20000, check_cb7414ef6d48_41 200000, check_cb7414ef6d48_41 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十二条　违反本条例第十六条第一款规定，有下列行为之一的，由城市市容和环境卫生行政主管部门责令停止违法行为，限期清理、拆除；拒不改正的，处被占用面积每平方米十元以上三十元以下罚款，但最高罚款不得超过一万元：
（一）在城市道路两侧或者公共场地堆放物料，搭建建（构）筑物及其他设施的；
（二）封闭建筑物临街立面一楼的敞开式走廊的。
违反本条例第十六条第一款规定，占压城市道路增设户外电梯或者步梯的，由城市市容和环境卫生行政主管部门责令限期改正，可以处五百元以上二千元以下罚款；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_cb7414ef6d48_42 := inBand 1000 3000
theorem rule_cb7414ef6d48_42 (fen : Nat) :
    check_cb7414ef6d48_42 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_cb7414ef6d48_42 999, check_cb7414ef6d48_42 1000, check_cb7414ef6d48_42 3000, check_cb7414ef6d48_42 3001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十三条　违反本条例第十七条第一款规定，擅自占用城市道路、公共场地从事经营活动的，由城市市容和环境卫生行政主管部门责令立即改正；拒不改正的，可以扣押经营的物品和与违法行为有关的工具，处五十元以上五百元以下罚款。
违反本条例第十七条第二款规定，经营者擅自超出经营场地的门、窗、外墙进行店外经营、作业、展示商品或者放置其他物品的，由城市市容和环境卫生行政主管部门责令立即改正；拒不改正的，可以扣押经营的物品和与违法行为有关的工具，处五十元以上二百元以下罚款。
违反本条例第十七条第三款规定，临时摆摊经营者有下列行为之一的，由城市市容和环境卫生行政主管部门责令立即改正；拒不改正的，处二百元以上一千元以下罚款：
（一）未按照规定的时段和地点经营的；
（二）经营期间未采取措施防止油污、污水和垃圾污染地面的；
（三）经营结束时未清理垃圾、污渍的。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_cb7414ef6d48_43 := inBand 5000 50000
theorem rule_cb7414ef6d48_43 (fen : Nat) :
    check_cb7414ef6d48_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_cb7414ef6d48_43 4999, check_cb7414ef6d48_43 5000, check_cb7414ef6d48_43 50000, check_cb7414ef6d48_43 50001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十六条　违反本条例第二十六条规定，侵占、损坏城市环境卫生设施的，由城市市容和环境卫生行政主管部门责令恢复原状，可以处一百元以上一千元以下罚款；擅自拆除、移动、关闭环境卫生设施或者改变其用途以及未按照许可拆迁方案进行拆迁的，处该设施建设费用百分之三十以下罚款，但最高罚款不得超过一万元。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_cb7414ef6d48_46 := inBand 10000 100000
theorem rule_cb7414ef6d48_46 (fen : Nat) :
    check_cb7414ef6d48_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_cb7414ef6d48_46 9999, check_cb7414ef6d48_46 10000, check_cb7414ef6d48_46 100000, check_cb7414ef6d48_46 100001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十七条　违反本条例第二十七条规定，有下列行为之一的，由城市市容和环境卫生行政主管部门责令停止违法行为，采取补救措施；拒不改正的，按照下列规定处以罚款：
（一）随地吐痰、便溺或者乱丢烟头、果皮（核）、纸皮（屑）、口香糖、餐饮用具、饮料罐(瓶、盒)、塑料袋、电池、荧光管、显示屏等生活垃圾的，处二十元以上二百元以下罚款；
（二）乱倒污水、污油、粪便等废弃物的或者在城市道路、绿地、广场、垃圾收集器内焚烧各种废弃物的，处一百元以上一千元以下罚款；
（三）向花坛、绿化带、检查井、雨水通道、湖泊、河道、水库、池塘、公共排水渠倾倒废弃物的，处二百元以上二千元以下罚款；
（四）占用城市道路、公共场所冲洗车辆的或者在室内清洗车辆向公共区域排放污水的，从楼上向地面或者从车内向车外抛撒各种废弃物的，处二百元以上一千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_cb7414ef6d48_47 := inBand 2000 20000
theorem rule_cb7414ef6d48_47 (fen : Nat) :
    check_cb7414ef6d48_47 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_cb7414ef6d48_47 1999, check_cb7414ef6d48_47 2000, check_cb7414ef6d48_47 20000, check_cb7414ef6d48_47 20001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十八条　违反本条例第二十八条规定，活动举办者未设置临时环境卫生设施，或者设置临时环境卫生设施但未按要求做好垃圾分类收集、清运，或者活动结束后未及时清除临时设施及废弃物的，由城市市容和环境卫生行政主管部门责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_cb7414ef6d48_48 := inBand 50000 500000
theorem rule_cb7414ef6d48_48 (fen : Nat) :
    check_cb7414ef6d48_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_cb7414ef6d48_48 49999, check_cb7414ef6d48_48 50000, check_cb7414ef6d48_48 500000, check_cb7414ef6d48_48 500001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十九条　违反本条例第三十一条第一款规定，在禁止的时段或者区域内进行露天烧烤或者为露天烧烤提供场地的，由城市市容和环境卫生行政主管部门没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
违反本条例第三十一条第二款规定，封堵、改变专用烟道或者直接向大气、城市地下管道排放油烟的，由城市市容和环境卫生行政主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_cb7414ef6d48_49 := inBand 50000 2000000
theorem rule_cb7414ef6d48_49 (fen : Nat) :
    check_cb7414ef6d48_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_cb7414ef6d48_49 49999, check_cb7414ef6d48_49 50000, check_cb7414ef6d48_49 2000000, check_cb7414ef6d48_49 2000001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第五十条　违反本条例第三十三条第一款规定，未设置符合标准的垃圾分类收集容器或者未每日清理垃圾的，由城市市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第三十三条第二款规定，乱扔垃圾、乱排污水的，由城市市容和环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_cb7414ef6d48_50 := inBand 20000 200000
theorem rule_cb7414ef6d48_50 (fen : Nat) :
    check_cb7414ef6d48_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_cb7414ef6d48_50 19999, check_cb7414ef6d48_50 20000, check_cb7414ef6d48_50 200000, check_cb7414ef6d48_50 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第五十一条　违反本条例第三十八条规定，货运车辆带泥运行，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门责令停止违法行为，采取补救措施；拒不改正的，可以扣押车辆，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_cb7414ef6d48_51 := inBand 20000 200000
theorem rule_cb7414ef6d48_51 (fen : Nat) :
    check_cb7414ef6d48_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_cb7414ef6d48_51 19999, check_cb7414ef6d48_51 20000, check_cb7414ef6d48_51 200000, check_cb7414ef6d48_51 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第五十四条　城市市容和环境卫生行政主管部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定程序执法的；
（二）对依法应当受理的许可申请、投诉、举报不受理或者不依法处理的；
（三）对依法应当予以制止或者处罚的违法行为不予制止、处罚或者不依法处理的；
（四）包庇、纵容违法行为人的；
（五）其他滥用职权、玩忽职守或者徇私舞弊的。
任一情形 · 「城市市容和环境卫生行政主管部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_cb7414ef6d48_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cb7414ef6d48_54 (x1 x2 x3 x4 x5 : Bool) :
    check_cb7414ef6d48_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cb7414ef6d48_54, and_assoc]
example : (check_cb7414ef6d48_54 false false false false false, check_cb7414ef6d48_54 false false false false true, check_cb7414ef6d48_54 true false false false false) =
    (false, true, true) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第五十五条　本条例自2021年4月1日起施行。
施行日 · 「本条例自2021年4月1日起施行。」
-/
def check_cb7414ef6d48_55 := reached 20210401
theorem rule_cb7414ef6d48_55 (d : Nat) (h : check_cb7414ef6d48_55 d) (later : Nat) (le : d ≤ later) :
    check_cb7414ef6d48_55 later := reached_later h le
example : ¬ check_cb7414ef6d48_55 20210331 ∧ check_cb7414ef6d48_55 20210401 := by
  unfold check_cb7414ef6d48_55 reached
  decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第二十三条　在城市道路范围内禁止下列行为：
（一）在道路、路肩和道路两侧倾倒垃圾的；
（二）在道路上进行焊接或者搅拌水泥砂浆、混凝土等作业的；
（三）占用无障碍设施停放车辆或者堆放杂物的；
（四）在路面、路肩或者道路两侧边沟放置障碍物的；
（五）其他损害、占用道路及其附属设施的行为。
禁止行为 · 「在城市道路范围内禁止下列行为：」
-/
def check_64044345efd6_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64044345efd6_23 (x1 x2 x3 x4 x5 : Bool) :
    check_64044345efd6_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64044345efd6_23, and_assoc]
example : (check_64044345efd6_23 false false false false false, check_64044345efd6_23 false false false false true, check_64044345efd6_23 true false false false false) =
    (false, true, true) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第三十二条　有下列情形之一的，不得挖掘城市道路：
（一）未列入年度道路挖掘计划的；
（二）同一道路地下相同管线建设竣工后未满三年的；
（三）已建有地下综合管廊的城市道路下敷设同类管线的；
（四）法律、法规规定的其他不得挖掘的情形。
任一情形 · 「有下列情形之一的，不得挖掘城市道路：」
-/
def check_64044345efd6_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_64044345efd6_32 (x1 x2 x3 x4 : Bool) :
    check_64044345efd6_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_64044345efd6_32, and_assoc]
example : (check_64044345efd6_32 false false false false, check_64044345efd6_32 false false false true, check_64044345efd6_32 true false false false) =
    (false, true, true) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第三十七条　违反本条例第二十二条第二款规定，未对设在城市道路上的各类管线的检查井、箱盖等设施的破损、缺失及时补缺或者修复的，由城市道路行政主管部门责令管护责任单位限期改正，可以处五百元以上五千元以下罚款；逾期不改正的，可以处五千元以上两万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_64044345efd6_37 := inBand 50000 500000
theorem rule_64044345efd6_37 (fen : Nat) :
    check_64044345efd6_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_64044345efd6_37 49999, check_64044345efd6_37 50000, check_64044345efd6_37 500000, check_64044345efd6_37 500001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第三十八条　违反第二十三条规定，有下列行为之一的，由城市道路行政主管部门责令限期改正，可以处五百元以上两千元以下罚款；逾期不改正的，可以处两千元以上两万元以下罚款：
（一）在道路、路肩和道路两侧倾倒垃圾造成路面损坏的；
（二）在道路上进行焊接或者搅拌水泥砂浆、混凝土等作业造成损坏道路及其附属设施损坏的；
（三）占用无障碍设施停放车辆或者堆放杂物的；
（四）在路面、路肩或者道路两侧边沟放置障碍物的。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_64044345efd6_38 := inBand 50000 200000
theorem rule_64044345efd6_38 (fen : Nat) :
    check_64044345efd6_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_64044345efd6_38 49999, check_64044345efd6_38 50000, check_64044345efd6_38 200000, check_64044345efd6_38 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第三十九条　违反本条例第二十六条、第二十七条、第二十八条规定，有下列行为之一的，由城市道路行政主管部门责令限期改正，可以处五百元以上两千元以下罚款；逾期不改正的，可以处两千元以上两万元以下罚款：
（一）临时占用城市道路堆放物品的场地或者在城市道路上施工作业的现场未按照规定设置围挡的；
（二）临时占用城市道路堆放物品期满或者建筑工程竣工后不及时清理现场的；
（三）未按照许可的位置、面积、期限占用城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更许可手续的。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_64044345efd6_39 := inBand 50000 200000
theorem rule_64044345efd6_39 (fen : Nat) :
    check_64044345efd6_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_64044345efd6_39 49999, check_64044345efd6_39 50000, check_64044345efd6_39 200000, check_64044345efd6_39 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第四十条　违反本条例第三十三条第一款规定，紧急抢修埋设在城市道路下的管线不按照规定补办许可手续的，由城市道路行政主管部门责令限期改正；逾期不改正的，可以处两千元以上两万元以下罚款。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def check_64044345efd6_40 := inBand 200000 2000000
theorem rule_64044345efd6_40 (fen : Nat) :
    check_64044345efd6_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_64044345efd6_40 199999, check_64044345efd6_40 200000, check_64044345efd6_40 2000000, check_64044345efd6_40 2000001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第四十一条　违反本条例第二十六条、第三十四条规定，有下列行为之一的，由城市道路行政主管部门责令限期改正，可以处两千元以上五千元以下罚款；逾期不改正的，可以处五千元以上两万元以下罚款：
（一）挖掘城市道路后不及时清理现场的；
（二）未按照许可的位置、面积、期限挖掘城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更许可手续的；
（三）未在挖掘施工现场设置警示标志、围挡等安全防围设施的。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def check_64044345efd6_41 := inBand 200000 500000
theorem rule_64044345efd6_41 (fen : Nat) :
    check_64044345efd6_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_64044345efd6_41 199999, check_64044345efd6_41 200000, check_64044345efd6_41 500000, check_64044345efd6_41 500001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第四十二条　违反本条例第三十五条规定，擅自施划、涂改、撤除停车泊位的，由公安机关交通管理部门处五百元以上两千元以下罚款；将停车泊位据为单位及个人专用、改作其他用途，或者设置围挡、堆放障碍物等方式阻碍影响停车泊位正常使用的，由公安机关交通管理部门处两百元以上一千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_64044345efd6_42 := inBand 50000 200000
theorem rule_64044345efd6_42 (fen : Nat) :
    check_64044345efd6_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_64044345efd6_42 49999, check_64044345efd6_42 50000, check_64044345efd6_42 200000, check_64044345efd6_42 200001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第四十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_64044345efd6_45 := reached 20200501
theorem rule_64044345efd6_45 (d : Nat) (h : check_64044345efd6_45 d) (later : Nat) (le : d ≤ later) :
    check_64044345efd6_45 later := reached_later h le
example : ¬ check_64044345efd6_45 20200430 ∧ check_64044345efd6_45 20200501 := by
  unfold check_64044345efd6_45 reached
  decide

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文
第十三条　在金田起义遗址保护范围内禁止下列行为：
（一）葬坟、建窑、取土、采石、捞沙、开矿、毁林等改变遗址环境、地形地貌现状；
（二）倾倒或者堆放垃圾、废弃物，排放污染物等破坏遗址环境风貌；
（三）设置户外广告设施；
（四）燃放烟花爆竹；
（五）损毁或者擅自迁移、拆除界桩、标志碑；
（六）在界桩、标志碑上刻划、涂污、张贴；
（七）其他危害、破坏遗址的行为。
禁止行为 · 「在金田起义遗址保护范围内禁止下列行为：」
-/
def check_39860db91a69_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_39860db91a69_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_39860db91a69_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_39860db91a69_13, and_assoc]
example : (check_39860db91a69_13 false false false false false false false, check_39860db91a69_13 false false false false false false true, check_39860db91a69_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文
第二十八条　本条例自2017年11月1日起施行。
施行日 · 「本条例自2017年11月1日起施行。」
-/
def check_39860db91a69_28 := reached 20171101
theorem rule_39860db91a69_28 (d : Nat) (h : check_39860db91a69_28 d) (later : Nat) (le : d ≤ later) :
    check_39860db91a69_28 later := reached_later h le
example : ¬ check_39860db91a69_28 20171031 ∧ check_39860db91a69_28 20171101 := by
  unfold check_39860db91a69_28 reached
  decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文
第二十条　任何单位和个人在生态园内不得有下列行为：
（一）损坏游览、服务等公共设施和其他设施；
（二）从事经营性养殖、屠宰活动；
（三）焚烧树枝树叶及其他杂物；
（四）在非指定地点乱扔、堆放生活垃圾；
（五）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人在生态园内不得有下列行为：」
-/
def check_75bb43cd6416_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75bb43cd6416_20 (x1 x2 x3 x4 x5 : Bool) :
    check_75bb43cd6416_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75bb43cd6416_20, and_assoc]
example : (check_75bb43cd6416_20 false false false false false, check_75bb43cd6416_20 false false false false true, check_75bb43cd6416_20 true false false false false) =
    (false, true, true) := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文
第三十二条　违反本条例第十六条第一款第一项、第二项规定，在生态园内损坏绿地草坪，擅自采摘花草、果实，擅自采挖植物的，由园林行政主管部门责令停止侵害，可以处五十元以上二千元以下罚款。
罚款区间 · 「五十元以上二千元以下罚款」
-/
def check_75bb43cd6416_32 := inBand 5000 200000
theorem rule_75bb43cd6416_32 (fen : Nat) :
    check_75bb43cd6416_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (check_75bb43cd6416_32 4999, check_75bb43cd6416_32 5000, check_75bb43cd6416_32 200000, check_75bb43cd6416_32 200001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第五条　广告行业组织应当完善行业自律机制，加强行业规范引导，推动户外广告行业诚信建设、健康发展。
任何单位和个人都有权对违反户外广告和招牌管理规定的行为进行举报和投诉。城市市容和环境卫生行政主管部门应当牵头建立户外广告和招牌设置投诉举报制度，公布投诉举报受理方式。
受理投诉举报后，有关部门应当依法调查处理，并在规定期限内将处理结果告知投诉举报人。对不属于本部门管辖的，应当在五个工作日内移送有管辖权的部门，并将移送情况告知投诉举报人。
工作日数余量 · 「五个工作日内」
-/
def check_25818a237a10_5 := remaining .workday 5
theorem rule_25818a237a10_5 (used : Nat) :
    (∃ r : Int, check_25818a237a10_5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_25818a237a10_5 .workday 4, check_25818a237a10_5 .workday 5, check_25818a237a10_5 .workday 6, check_25818a237a10_5 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第十七条　设置大型户外广告设施的，应当经城市市容和环境卫生行政主管部门同意后，按照有关法律法规办理审批手续。
设置非大型户外广告设施的，应当依照设置的详细规划、技术规范和有关法律、法规进行。
设置人应当在非大型户外广告设施竣工之日起十日内，将具体位置、设置效果图及其联系方式等报送县级城市市容和环境卫生行政主管部门。
日数余量 · 「十日内」
-/
def check_25818a237a10_17 := remaining .day 10
theorem rule_25818a237a10_17 (used : Nat) :
    (∃ r : Int, check_25818a237a10_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25818a237a10_17 .day 9, check_25818a237a10_17 .day 10, check_25818a237a10_17 .day 11, check_25818a237a10_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第十八条　自然人、法人及非法人组织申请办理大型户外广告设置行政许可的，市、县（市、区）城市市容和环境卫生行政主管部门应当一次性告知所需提交的材料。
举办文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等活动，需要设置临时性大型户外广告设施的，广告设置人还应当在活动举办的十五日前向活动所在地的城市市容和环境卫生行政主管部门提出申请。城市市容和环境卫生行政主管部门应当在受理申请后进行审核，并在受理之日起五个工作日内作出准予许可或者不予许可的决定。
工作日数余量 · 「五个工作日内」
-/
def check_25818a237a10_18 := remaining .workday 5
theorem rule_25818a237a10_18 (used : Nat) :
    (∃ r : Int, check_25818a237a10_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_25818a237a10_18 .workday 4, check_25818a237a10_18 .workday 5, check_25818a237a10_18 .workday 6, check_25818a237a10_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第二十一条　设置或者更新招牌设施的，设置人应当在招牌设施完工之日起十日内，向有管辖权的市、县（市、区）城市市容和环境卫生行政主管部门或者乡（镇）人民政府、街道办事处办理备案手续。
日数余量 · 「十日内」
-/
def check_25818a237a10_21 := remaining .day 10
theorem rule_25818a237a10_21 (used : Nat) :
    (∃ r : Int, check_25818a237a10_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25818a237a10_21 .day 9, check_25818a237a10_21 .day 10, check_25818a237a10_21 .day 11, check_25818a237a10_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第二十四条　有下列情形之一的，大型户外广告设置人应当按照规定处理：
（一）大型户外广告设施设置许可期限届满或者申请延续未获批准的，应当自设置许可期限届满之日起十日内拆除；
（二）大型户外广告设施设置许可被撤销、注销的，户外广告设施应当自被撤销、注销之日起十日内拆除；
（三）举办文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等活动设置的临时性大型户外广告设施，应当自许可期限届满之日起三日内拆除。
任一情形 · 「有下列情形之一的，大型户外广告设置人应当按照规定处理：」
-/
def check_25818a237a10_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_25818a237a10_24 (x1 x2 x3 : Bool) :
    check_25818a237a10_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_25818a237a10_24, and_assoc]
example : (check_25818a237a10_24 false false false, check_25818a237a10_24 false false true, check_25818a237a10_24 true false false) =
    (false, true, true) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十一条　违反本条例第八条第二款规定，未按照批准的地点、位置、形式、规格、数量等要求设置户外广告的，由城市市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_25818a237a10_31 := inBand 100000 1000000
theorem rule_25818a237a10_31 (fen : Nat) :
    check_25818a237a10_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_25818a237a10_31 99999, check_25818a237a10_31 100000, check_25818a237a10_31 1000000, check_25818a237a10_31 1000001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十二条　违反本条例第十一条规定，在禁设区位设置户外广告的，由城市市容和环境卫生行政主管部门责令限期改正，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_25818a237a10_32 := inBand 100000 1000000
theorem rule_25818a237a10_32 (fen : Nat) :
    check_25818a237a10_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_25818a237a10_32 99999, check_25818a237a10_32 100000, check_25818a237a10_32 1000000, check_25818a237a10_32 1000001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十三条　违反本条例第十七条第一款规定，未经批准擅自设置大型户外广告设施的，由城市市容和环境卫生行政主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，处一千元以上一万元以下的罚款。
违反本条例第十七条第二款规定，未依照详细规划、技术规范和有关法律、法规设置非大型户外广告的，由城市市容和环境卫生行政主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，处五百元以上五千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_25818a237a10_33 := inBand 100000 1000000
theorem rule_25818a237a10_33 (fen : Nat) :
    check_25818a237a10_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_25818a237a10_33 99999, check_25818a237a10_33 100000, check_25818a237a10_33 1000000, check_25818a237a10_33 1000001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十四条　违反本条例第二十二条第二款，户外广告出现画面污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形，广告设置人未及时更新维护的，或者违反第二十五条规定，招牌残缺破损、污渍明显、用字不规范，招牌设置人未及时更换、修复的，由城市市容和环境卫生行政主管部门责令设置人限期改正；逾期不改正的，由城市市容和环境卫生行政主管部门处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_25818a237a10_34 := inBand 50000 200000
theorem rule_25818a237a10_34 (fen : Nat) :
    check_25818a237a10_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_25818a237a10_34 49999, check_25818a237a10_34 50000, check_25818a237a10_34 200000, check_25818a237a10_34 200001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十五条　违反本条例第二十三条第二款规定，广告设置人未及时维修或者拆除经安全检测不合格的大型户外广告设施的，由城市市容和环境卫生行政主管部门责令限期拆除，逾期未拆除的，可以处一千元以上一万元以下的罚款。
违反本条例第二十六条规定，招牌设置人自变更经营地点、注销或者被吊销营业执照等情形发生之日起，超过十日未拆除招牌并恢复附着建（构）筑物原状的，由城市市容和环境卫生行政主管部门责令限期拆除，逾期未拆除的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_25818a237a10_35 := inBand 100000 1000000
theorem rule_25818a237a10_35 (fen : Nat) :
    check_25818a237a10_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_25818a237a10_35 99999, check_25818a237a10_35 100000, check_25818a237a10_35 1000000, check_25818a237a10_35 1000001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十六条　违反本条例第二十七条规定，户外广告设施和招牌存在安全隐患，设置人逾期不整修或者拆除的，由城市市容和环境卫生行政主管部门处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_25818a237a10_36 := inBand 200000 2000000
theorem rule_25818a237a10_36 (fen : Nat) :
    check_25818a237a10_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_25818a237a10_36 199999, check_25818a237a10_36 200000, check_25818a237a10_36 2000000, check_25818a237a10_36 2000001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第三十七条　负有户外广告和招牌设置管理、监督职责的行政主管部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定实施行政许可的；
（二）未依法履行监督管理职责的；
（三）未依法处理举报、投诉的；
（四）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「负有户外广告和招牌设置管理、监督职责的行政主管部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_25818a237a10_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_25818a237a10_37 (x1 x2 x3 x4 : Bool) :
    check_25818a237a10_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_25818a237a10_37, and_assoc]
example : (check_25818a237a10_37 false false false false, check_25818a237a10_37 false false false true, check_25818a237a10_37 true false false false) =
    (false, true, true) := by decide

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文
第二十二条　违反本规定第十六条规定，有下列行为之一的，由城市管理部门责令改正；拒不改正的，处二千元以上二万元以下罚款：
（一）栽植行道树所挖树穴在四十八小时内不能栽植，未对树穴和种植土采取覆盖、洒水等防尘措施的；
（二）对道路中心隔离带、分车带以及路边进行绿化，回填土边缘未低于路缘石，造成回填土遗撒污染城市道路的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_796a87682c36_22 := inBand 200000 2000000
theorem rule_796a87682c36_22 (fen : Nat) :
    check_796a87682c36_22 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_796a87682c36_22 199999, check_796a87682c36_22 200000, check_796a87682c36_22 2000000, check_796a87682c36_22 2000001) =
    (false, true, true, false) := by decide

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文
第十四条　本规定自2024年5月1日起施行。
施行日 · 「本规定自2024年5月1日起施行。」
-/
def check_5defb0597a9a_14 := reached 20240501
theorem rule_5defb0597a9a_14 (d : Nat) (h : check_5defb0597a9a_14 d) (later : Nat) (le : d ≤ later) :
    check_5defb0597a9a_14 later := reached_later h le
example : ¬ check_5defb0597a9a_14 20240430 ∧ check_5defb0597a9a_14 20240501 := by
  unfold check_5defb0597a9a_14 reached
  decide

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文
第十七条　违反本条例第八条、第九条、第十条、第十一条规定，在禁止燃放烟花爆竹的区域、地点、时段燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_40c5c9fb2cc4_17 := inBand 10000 50000
theorem rule_40c5c9fb2cc4_17 (fen : Nat) :
    check_40c5c9fb2cc4_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_40c5c9fb2cc4_17 9999, check_40c5c9fb2cc4_17 10000, check_40c5c9fb2cc4_17 50000, check_40c5c9fb2cc4_17 50001) =
    (false, true, true, false) := by decide

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文
第十九条　违反本条例第十五条规定，提供宴席服务的经营者在其管理范围内未履行告知、劝阻、报告义务造成违法燃放烟花爆竹事实的，由公安机关处一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_40c5c9fb2cc4_19 := inBand 10000 30000
theorem rule_40c5c9fb2cc4_19 (fen : Nat) :
    check_40c5c9fb2cc4_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_40c5c9fb2cc4_19 9999, check_40c5c9fb2cc4_19 10000, check_40c5c9fb2cc4_19 30000, check_40c5c9fb2cc4_19 30001) =
    (false, true, true, false) := by decide

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文
第十五条　从事畜禽养殖，不得有下列行为：
（一）通过暗管、渗井、渗坑、裂隙、溶洞，或者不正常运行污染防治设施等逃避监管的方式排放畜禽养殖废弃物；
（二）随意倾倒、堆放、丢弃、遗撒畜禽养殖废弃物；
（三）在公共场所、乡村通道两旁堆放和露天发酵畜禽粪便；
（四）通过沼气池直接排放超标气体污染物；
（五）法律、法规规定的其他危害人和畜禽健康的行为。
禁止行为 · 「从事畜禽养殖，不得有下列行为：」
-/
def check_f912e94e4d4f_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f912e94e4d4f_15 (x1 x2 x3 x4 x5 : Bool) :
    check_f912e94e4d4f_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f912e94e4d4f_15, and_assoc]
example : (check_f912e94e4d4f_15 false false false false false, check_f912e94e4d4f_15 false false false false true, check_f912e94e4d4f_15 true false false false false) =
    (false, true, true) := by decide

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文
第二十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_f912e94e4d4f_24 := reached 20240501
theorem rule_f912e94e4d4f_24 (d : Nat) (h : check_f912e94e4d4f_24 d) (later : Nat) (le : d ≤ later) :
    check_f912e94e4d4f_24 later := reached_later h le
example : ¬ check_f912e94e4d4f_24 20240430 ∧ check_f912e94e4d4f_24 20240501 := by
  unfold check_f912e94e4d4f_24 reached
  decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第五十五条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的书面报告、法规文本及其说明、有关资料的准备和报送工作，由常务委员会法制工作机构办理。
日数余量 · 「自通过之日起三十日内」
-/
def check_220289818c48_55 := remaining .day 30
theorem rule_220289818c48_55 (used : Nat) :
    (∃ r : Int, check_220289818c48_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_220289818c48_55 .day 29, check_220289818c48_55 .day 30, check_220289818c48_55 .day 31, check_220289818c48_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第六十二条　地方性法规解释草案表决稿，由市人民代表大会常务委员会主任会议决定提请常务委员会会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_220289818c48_62 := remaining .day 30
theorem rule_220289818c48_62 (used : Nat) :
    (∃ r : Int, check_220289818c48_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_220289818c48_62 .day 29, check_220289818c48_62 .day 30, check_220289818c48_62 .day 31, check_220289818c48_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第六十五条　市人民政府制定的规章，自公布之日起三十日内，应当报本级人民代表大会常务委员会备案，同时报国务院、自治区人民代表大会常务委员会和自治区人民政府备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_220289818c48_65 := remaining .day 30
theorem rule_220289818c48_65 (used : Nat) :
    (∃ r : Int, check_220289818c48_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_220289818c48_65 .day 29, check_220289818c48_65 .day 30, check_220289818c48_65 .day 31, check_220289818c48_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第七十二条　地方性法规规定明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起一年内作出规定，并在公布之日起三十日内报市人民代表大会常务委员会备案。地方性法规对配套的具体规定制定期限另有规定的，从其规定。
有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
日数余量 · 「三十日内」
-/
def check_220289818c48_72 := remaining .day 30
theorem rule_220289818c48_72 (used : Nat) :
    (∃ r : Int, check_220289818c48_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_220289818c48_72 .day 29, check_220289818c48_72 .day 30, check_220289818c48_72 .day 31, check_220289818c48_72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文
第三十六条　违反本条例第三十条规定，在鹏山旅游景区内，修建破坏景观、妨碍游览的建（构）筑物或者与景观和游览无关的工程项目的，由县人民政府规划主管部门责令限期拆除，恢复原状；不能恢复原状的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9010004980d3_36 := inBand 100000 1000000
theorem rule_9010004980d3_36 (fen : Nat) :
    check_9010004980d3_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9010004980d3_36 99999, check_9010004980d3_36 100000, check_9010004980d3_36 1000000, check_9010004980d3_36 1000001) =
    (false, true, true, false) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文
第三十七条　违反本条例第三十二条第二款规定，从事经营、服务的单位和个人乱搭建、乱摆放的，由县人民政府文化旅游主管部门责令限期改正，逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_9010004980d3_37 := inBand 50000 300000
theorem rule_9010004980d3_37 (fen : Nat) :
    check_9010004980d3_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_9010004980d3_37 49999, check_9010004980d3_37 50000, check_9010004980d3_37 300000, check_9010004980d3_37 300001) =
    (false, true, true, false) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文
第三十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_9010004980d3_39 := reached 20230101
theorem rule_9010004980d3_39 (d : Nat) (h : check_9010004980d3_39 d) (later : Nat) (le : d ≤ later) :
    check_9010004980d3_39 later := reached_later h le
example : ¬ check_9010004980d3_39 20221231 ∧ check_9010004980d3_39 20230101 := by
  unfold check_9010004980d3_39 reached
  decide

end LocalLaw.Supplement
