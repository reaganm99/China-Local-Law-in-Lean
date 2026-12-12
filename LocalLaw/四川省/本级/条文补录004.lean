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

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第二十九条　邮政企业及其从业人员不得有下列行为：
（一）擅自改变由政府定价的邮政业务资费标准或者设立收费项目；
（二）延付、截留、挪用邮政汇款；
（三）私拆、隐匿、毁弃邮件；
（四）其他违反法律、法规的行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_128215ca4c03_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_128215ca4c03_29 (x1 x2 x3 x4 : Bool) :
    check_128215ca4c03_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_128215ca4c03_29, and_assoc]
example : (check_128215ca4c03_29 false false false false, check_128215ca4c03_29 false false false true, check_128215ca4c03_29 true false false false) =
    (false, true, true) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第四十二条　任何单位或者个人不得有下列行为：
（一）经营伪造、变造的邮资凭证；
（二）经营国家禁止流通的邮票、集邮品；
（三）先于发行日期出售邮资凭证；
（四）非法从事集邮票品进出口业务；
（五）走私或者经营走私进口的其他国家（地区）发行的邮票及其制品。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_128215ca4c03_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_128215ca4c03_42 (x1 x2 x3 x4 x5 : Bool) :
    check_128215ca4c03_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_128215ca4c03_42, and_assoc]
example : (check_128215ca4c03_42 false false false false false, check_128215ca4c03_42 false false false false true, check_128215ca4c03_42 true false false false false) =
    (false, true, true) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第四十六条　违反本条例第三十七条规定的，由邮政管理部门责令改正，没收违法所得，并处一万元以上三万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_128215ca4c03_46 := inBand 1000000 3000000
theorem rule_128215ca4c03_46 (fen : Nat) :
    check_128215ca4c03_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_128215ca4c03_46 999999, check_128215ca4c03_46 1000000, check_128215ca4c03_46 3000000, check_128215ca4c03_46 3000001) =
    (false, true, true, false) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第四十八条　违反本条例第四十二条第二项至第五项规定的，由邮政管理部门没收违法经营物品和违法所得，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_128215ca4c03_48 := inBand 1000000 5000000
theorem rule_128215ca4c03_48 (fen : Nat) :
    check_128215ca4c03_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_128215ca4c03_48 999999, check_128215ca4c03_48 1000000, check_128215ca4c03_48 5000000, check_128215ca4c03_48 5000001) =
    (false, true, true, false) := by decide

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文
第四十五条　违反本条例第三十五条规定，拦截、抢占水源或者擅自放水，扰乱供水秩序的，由县级以上地方人民政府水行政主管部门责令限期改正，并可以对实施违法行为的单位处二万元以上十万元以下罚款，对实施违法行为的个人处五百元以上五千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5cd03b01ac95_45 := inBand 2000000 10000000
theorem rule_5cd03b01ac95_45 (fen : Nat) :
    check_5cd03b01ac95_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5cd03b01ac95_45 1999999, check_5cd03b01ac95_45 2000000, check_5cd03b01ac95_45 10000000, check_5cd03b01ac95_45 10000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第十九条　酒类生产经营禁止下列行为：
（一）用甲醇、非食用酒精等其他非食用物质或者超过保质期的食品原料、食品添加剂生产酒类食品；
（二）超范围、超限量使用食品添加剂，或者经营超范围、超限量使用食品添加剂的酒类食品；
（三）以假充真，以次充好，掺杂、掺假，或者以不合格酒类食品冒充合格酒类食品；
（四）使用有毒、有害容器、工具和设备生产、包装、运输、储存酒类食品；
（五）销售未经检验或者检验不合格的酒类食品；
（六）销售未取得食品生产许可证生产的预包装酒类食品；
（七）法律、法规禁止的其他行为。
禁止行为 · 「酒类生产经营禁止下列行为：」
-/
def check_c970b2b2d406_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c970b2b2d406_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c970b2b2d406_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c970b2b2d406_19, and_assoc]
example : (check_c970b2b2d406_19 false false false false false false false, check_c970b2b2d406_19 false false false false false false true, check_c970b2b2d406_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第三十七条　违反本条例第九条第三款规定，个人及家庭酿造的酒类进行销售的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，给予警告；逾期不改正的，没收违法所得和违法生产经营的酒类，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c970b2b2d406_37 := inBand 100000 1000000
theorem rule_c970b2b2d406_37 (fen : Nat) :
    check_c970b2b2d406_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c970b2b2d406_37 99999, check_c970b2b2d406_37 100000, check_c970b2b2d406_37 1000000, check_c970b2b2d406_37 1000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第三十八条　违反本条例第十三条第三款规定，未在配料表中标注各类基础酒、调味酒贮存年份及量比，并留存追溯、查验材料的，由县级以上地方人民政府食品安全监督管理部门责令改正，给予警告；违法生产经营的酒类货值金额不足一万元的，可并处五千元以上五万元以下罚款；货值金额一万元以上的，可并处货值金额五倍以上十倍以下罚款；情节严重的，没收违法生产经营的酒类。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c970b2b2d406_38 := inBand 500000 5000000
theorem rule_c970b2b2d406_38 (fen : Nat) :
    check_c970b2b2d406_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c970b2b2d406_38 499999, check_c970b2b2d406_38 500000, check_c970b2b2d406_38 5000000, check_c970b2b2d406_38 5000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第三十九条　违反本条例第十四条规定，使用食用酒精加工生产酒类、生产预包装酒类的，由县级以上地方人民政府食品安全监督管理部门没收违法所得和违法生产经营的酒类，没收用于违法生产经营的工具、设备、原料等物品；违法生产的酒类货值金额不足一万元的，可并处五千元以上五万元以下罚款；货值金额一万元以上的，可并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c970b2b2d406_39 := inBand 500000 5000000
theorem rule_c970b2b2d406_39 (fen : Nat) :
    check_c970b2b2d406_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c970b2b2d406_39 499999, check_c970b2b2d406_39 500000, check_c970b2b2d406_39 5000000, check_c970b2b2d406_39 5000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第四十一条　违反本条例第十八条规定，未按要求进行酒类储运的，由县级以上地方人民政府食品安全监督管理等部门按照各自职责分工责令改正，给予警告；拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c970b2b2d406_41 := inBand 1000000 5000000
theorem rule_c970b2b2d406_41 (fen : Nat) :
    check_c970b2b2d406_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c970b2b2d406_41 999999, check_c970b2b2d406_41 1000000, check_c970b2b2d406_41 5000000, check_c970b2b2d406_41 5000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第四十三条　违反本条例第二十条第一款规定，向未成年人销售酒类的，由县级以上地方人民政府食品监督管理部门责令改正，并处一千元以上一万元以下罚款。
违反本条例第二十条第二款规定，未在显著位置设置不向未成年人销售酒类的标志的，由县级以上地方人民政府食品安全监督管理部门责令改正；逾期不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c970b2b2d406_43 := inBand 100000 1000000
theorem rule_c970b2b2d406_43 (fen : Nat) :
    check_c970b2b2d406_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c970b2b2d406_43 99999, check_c970b2b2d406_43 100000, check_c970b2b2d406_43 1000000, check_c970b2b2d406_43 1000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第四十六条　本条例自2015年10月1日起施行。
施行日 · 「本条例自2015年10月1日起施行。」
-/
def check_c970b2b2d406_46 := reached 20151001
theorem rule_c970b2b2d406_46 (d : Nat) (h : check_c970b2b2d406_46 d) (later : Nat) (le : d ≤ later) :
    check_c970b2b2d406_46 later := reached_later h le
example : ¬ check_c970b2b2d406_46 20150930 ∧ check_c970b2b2d406_46 20151001 := by
  unfold check_c970b2b2d406_46 reached
  decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文
第十五条　有下列情形之一的，不予发放采集证：
（一）申请人有条件以其他方式获取野生植物的；
（二）采集种类、方法、时间、地点、数量、部位不当的；
（三）根据野生植物资源现状不宜采集的；
（四）未按照本条例第十二条的规定对野生植物影响作评价的。
任一情形 · 「有下列情形之一的，不予发放采集证：」
-/
def check_8672e15a2269_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8672e15a2269_15 (x1 x2 x3 x4 : Bool) :
    check_8672e15a2269_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8672e15a2269_15, and_assoc]
example : (check_8672e15a2269_15 false false false false, check_8672e15a2269_15 false false false true, check_8672e15a2269_15 true false false false) =
    (false, true, true) := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文
第五十条　违反本条例第二十二条第一款规定，向铁路线路安全保护区排水，危害铁路安全的，由铁路监督管理机构责令改正，对单位可以处五万元以下的罚款，对个人可以处二千元以下的罚款。
违反本条例第二十二条第二款规定，在铁路电力线路导线两侧各五百米范围内放飞鸟类，升放孔明灯等低空飘浮物体，擅自升放民用无人驾驶航空器、动力伞等低空飞行物体的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_48c372b2187b_50 := inBand 1000000 5000000
theorem rule_48c372b2187b_50 (fen : Nat) :
    check_48c372b2187b_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48c372b2187b_50 999999, check_48c372b2187b_50 1000000, check_48c372b2187b_50 5000000, check_48c372b2187b_50 5000001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第二十九条　阆中古城保护区内禁止下列行为：
（一）损坏或者擅自拆除不可移动文物、历史建筑；
（二）破坏或者擅自占用古井、古牌坊、古石刻、古水利工程、古城墙及有关遗址、遗迹；
（三）破坏或者擅自占用工业遗存；
（四）擅自挖掘、拓宽、裁弯取直街巷、道路，擅自下挖及开掘地下空间，擅自升高建筑物空间、占用公共空间；
（五）在不可移动文物、历史建筑、古树名木上涂污、刻划或者擅自移动、拆除其保护标志；
（六）擅自砍伐、迁移古树名木；
（七）焚烧沥青、油毡、橡胶、塑料、皮革以及其他产生有毒有害烟尘和恶臭气体的物质；
（八）在非指定地点倾倒垃圾、粪便等废弃物，随意排放生活污水和生产废水；
（九）擅自挖山、采石、采砂、取土等造成山体、水域破坏的；
（十）法律、法规规定的其他禁止性行为。
禁止行为 · 「阆中古城保护区内禁止下列行为：」
-/
def check_0ee331bcb530_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0ee331bcb530_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0ee331bcb530_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0ee331bcb530_29, and_assoc]
example : (check_0ee331bcb530_29 false false false false false false false false false false, check_0ee331bcb530_29 false false false false false false false false false true, check_0ee331bcb530_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第三十条　阆中古城核心保护区内禁止下列行为：
（一）生产、储存、运输、销售、使用、销毁易燃易爆危险物品；
（二）违反技术标准和规范敷设、改造、延伸水、电、气、网络通信等管道、设施；
（三）燃放烟花爆竹和孔明灯；
（四）燃烧原煤、柴禾、杠碳等；
（五）饲养、屠宰家禽、家畜，放养犬只等宠物；
（六）安装、堆放、悬挂影响古城风貌的设施、物品；
（七）擅自占道经营、流动经营；
（八）使用高噪音设施设备招揽顾客、举行活动；
（九）开设产生噪声、粉尘、有毒、有害气体等污染环境的作坊；
（十）法律、法规规定的其他禁止性行为。
禁止行为 · 「阆中古城核心保护区内禁止下列行为：」
-/
def check_0ee331bcb530_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0ee331bcb530_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0ee331bcb530_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0ee331bcb530_30, and_assoc]
example : (check_0ee331bcb530_30 false false false false false false false false false false, check_0ee331bcb530_30 false false false false false false false false false true, check_0ee331bcb530_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第三十六条　违反本条例第十九条规定，不按照阆中古城维修规范开展修缮活动的，由阆中古城保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0ee331bcb530_36 := inBand 1000000 10000000
theorem rule_0ee331bcb530_36 (fen : Nat) :
    check_0ee331bcb530_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0ee331bcb530_36 999999, check_0ee331bcb530_36 1000000, check_0ee331bcb530_36 10000000, check_0ee331bcb530_36 10000001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第三十七条　违反本条例第二十九条第二项、第三项规定的，由阆中古城保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；可以对单位并处十万元以上五十万元以下的罚款，对个人并处五万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_0ee331bcb530_37 := inBand 10000000 50000000
theorem rule_0ee331bcb530_37 (fen : Nat) :
    check_0ee331bcb530_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0ee331bcb530_37 9999999, check_0ee331bcb530_37 10000000, check_0ee331bcb530_37 50000000, check_0ee331bcb530_37 50000001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第三十九条　违反本条例第三十条第三项、第四项规定的，由阆中市有关部门责令改正；拒不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_0ee331bcb530_39 := inBand 10000 50000
theorem rule_0ee331bcb530_39 (fen : Nat) :
    check_0ee331bcb530_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0ee331bcb530_39 9999, check_0ee331bcb530_39 10000, check_0ee331bcb530_39 50000, check_0ee331bcb530_39 50001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第四十一条　违反本条例第三十条第六项规定的，由阆中古城保护管理机构责令限期拆除，可以并处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_0ee331bcb530_41 := inBand 10000 50000
theorem rule_0ee331bcb530_41 (fen : Nat) :
    check_0ee331bcb530_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0ee331bcb530_41 9999, check_0ee331bcb530_41 10000, check_0ee331bcb530_41 50000, check_0ee331bcb530_41 50001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第四十二条　违反本条例第三十条第九项规定的，由阆中市有关部门责令改正；拒不改正的，责令停业，可以并处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0ee331bcb530_42 := inBand 200000 2000000
theorem rule_0ee331bcb530_42 (fen : Nat) :
    check_0ee331bcb530_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0ee331bcb530_42 199999, check_0ee331bcb530_42 200000, check_0ee331bcb530_42 2000000, check_0ee331bcb530_42 2000001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第四十三条　违反本条例第三十二条规定，店招（牌）、旗幌、门面装修、室外灯具款式的长度、高度、材质、色泽、字体等与古城风貌不协调的，由阆中古城保护管理机构责令限期改正或者拆除，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_0ee331bcb530_43 := inBand 50000 200000
theorem rule_0ee331bcb530_43 (fen : Nat) :
    check_0ee331bcb530_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0ee331bcb530_43 49999, check_0ee331bcb530_43 50000, check_0ee331bcb530_43 200000, check_0ee331bcb530_43 200001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第四十五条　本条例自2019年7月30日起施行。
施行日 · 「本条例自2019年7月30日起施行。」
-/
def check_0ee331bcb530_45 := reached 20190730
theorem rule_0ee331bcb530_45 (d : Nat) (h : check_0ee331bcb530_45 d) (later : Nat) (le : d ≤ later) :
    check_0ee331bcb530_45 later := reached_later h le
example : ¬ check_0ee331bcb530_45 20190729 ∧ check_0ee331bcb530_45 20190730 := by
  unfold check_0ee331bcb530_45 reached
  decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文
第三十三条　建设工程的抗震设防要求应当纳入基本建设管理程序。
设计单位应当按照抗震设防要求和抗震设计规范对建设工程进行设计。施工、工程监理单位应当按照抗震设计进行施工、监理。
重大建设工程和可能发生严重次生灾害的建设工程，有关项目审批部门应当将省以上防震减灾工作主管部门审定的地震安全性评价报告作为建设工程可行性论证、项目选址、工程设计、施工审批、施工监理和竣工验收的必备内容。
一般工业和民用建设工程，有关项目审批部门在进行立项申请、项目选址和施工图审批时，应当将项目有关文件抄送同级人民政府防震减灾工作主管部门或者机构备案。防震减灾工作主管部门或者机构应当在收到备案文件之日起10日内提出意见。
不符合抗震设防要求的，有关项目审批部门不予批复、核准或者备案。
日数余量 · 「10日内」
-/
def check_e6dde9287e30_33 := remaining .day 10
theorem rule_e6dde9287e30_33 (used : Nat) :
    (∃ r : Int, check_e6dde9287e30_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e6dde9287e30_33 .day 9, check_e6dde9287e30_33 .day 10, check_e6dde9287e30_33 .day 11, check_e6dde9287e30_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第二十二条　集体合同草案通过后，双方首席代表应当在五日内签字。
日数余量 · 「五日内」
-/
def check_88b13df21348_22 := remaining .day 5
theorem rule_88b13df21348_22 (used : Nat) :
    (∃ r : Int, check_88b13df21348_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_88b13df21348_22 .day 4, check_88b13df21348_22 .day 5, check_88b13df21348_22 .day 6, check_88b13df21348_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第二十三条　集体合同签字后，企业应当自签字之日起七日内将集体合同文本及附件一式三份报送有管辖权的劳动保障部门审查，同时报送上级工会。
劳动保障部门在收到集体合同文本之日起十五日内审查完毕，未提出异议的，集体合同即行生效。
日数余量 · 「自签字之日起七日内」
-/
def check_88b13df21348_23 := remaining .day 7
theorem rule_88b13df21348_23 (used : Nat) :
    (∃ r : Int, check_88b13df21348_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_88b13df21348_23 .day 6, check_88b13df21348_23 .day 7, check_88b13df21348_23 .day 8, check_88b13df21348_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第二十七条　劳动保障部门认为集体合同签订程序、内容、协商代表的产生违反法律法规规定的，应当提出异议，并制作《集体合同审查意见书》送达签订集体合同的双方。
签订集体合同的双方收到《集体合同审查意见书》，应当按照本条例规定的程序对提出异议的条款进行修改或者作出进一步说明，并于十五日内重新报送。
对《集体合同审查意见书》提出的异议不服的，可以依照行政复议程序申请复议。
日数余量 · 「十五日内」
-/
def check_88b13df21348_27 := remaining .day 15
theorem rule_88b13df21348_27 (used : Nat) :
    (∃ r : Int, check_88b13df21348_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_88b13df21348_27 .day 14, check_88b13df21348_27 .day 15, check_88b13df21348_27 .day 16, check_88b13df21348_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第三十一条　在集体合同有效期限内，有下列情形之一的，可以变更或解除集体合同：
（一）签订集体合同所依据的法律法规被修改或者废止的；
（二）因不可抗力致使集体合同部分不能履行或者全部不能履行的；
（三）企业资产发生重大变动或者企业组织形式发生重大变化的；
（四）法律法规规定的其他情形。
任一情形 · 「在集体合同有效期限内，有下列情形之一的，可以变更或解除集体合同：」
-/
def check_88b13df21348_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88b13df21348_31 (x1 x2 x3 x4 : Bool) :
    check_88b13df21348_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88b13df21348_31, and_assoc]
example : (check_88b13df21348_31 false false false false, check_88b13df21348_31 false false false true, check_88b13df21348_31 true false false false) =
    (false, true, true) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第三十六条　因签订集体合同发生争议，双方协商解决不成的，由主管的劳动保障部门组织有关各方协调处理。
劳动保障部门协调处理争议，应当自受理之日起三十日内结案。因特殊情况需要延期的，经主要负责人批准可以延长十五日，并向争议双方书面说明延期理由。
日数余量 · 「自受理之日起三十日内」
-/
def check_88b13df21348_36 := remaining .day 30
theorem rule_88b13df21348_36 (used : Nat) :
    (∃ r : Int, check_88b13df21348_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_88b13df21348_36 .day 29, check_88b13df21348_36 .day 30, check_88b13df21348_36 .day 31, check_88b13df21348_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第三十八条　违反本条例规定，有下列情形之一的，由劳动保障部门责令限期改正，逾期不改的，给予通报批评或者处以五千元以上五万元以下罚款：
（一）拒绝或者拖延签订集体合同的；
（二）不提供或者不如实提供签订、履行集体合同所需资料的；
（三）劳动合同中的劳动标准低于集体合同规定的；
（四）企业制定的规章制度与集体合同相抵触的；
（五）集体合同文本不按时报送劳动保障部门审查的；
（六）其他违反本条例的行为。
对有前款行为的企业，并可以处以其法定代表人一万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_88b13df21348_38 := inBand 500000 5000000
theorem rule_88b13df21348_38 (fen : Nat) :
    check_88b13df21348_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_88b13df21348_38 499999, check_88b13df21348_38 500000, check_88b13df21348_38 5000000, check_88b13df21348_38 5000001) =
    (false, true, true, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第十五条　县级以上地方人民政府文化主管部门应当采用文字、录音、录像、数字化多媒体等多种方式对非物质文化遗产进行真实、系统和全面的记录，建立非物质文化遗产档案和相关数据库，并妥善保存相关实物和资料。
文化主管部门和其他有关部门应当建立健全非物质文化遗产调查信息共享机制。其他有关部门应当在非物质文化遗产调查结束后六十日内，将实物图片、资料复制件汇总提交同级文化主管部门。
除依法应当保密的外，非物质文化遗产档案及相关数据信息应当公开，便于公众查阅。
日数余量 · 「六十日内」
-/
def check_250e377c926c_15 := remaining .day 60
theorem rule_250e377c926c_15 (used : Nat) :
    (∃ r : Int, check_250e377c926c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_250e377c926c_15 .day 59, check_250e377c926c_15 .day 60, check_250e377c926c_15 .day 61, check_250e377c926c_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第二十四条　公民、法人和其他组织对拟列入代表性项目名录的项目有异议的，应当在公示期间提出书面意见。文化主管部门经调查核实，认为异议不成立的，应当在收到书面意见之日起三十日内书面告知异议人并说明理由；认为异议成立的，应当按照规定程序重新组织评审。
日数余量 · 「三十日内」
-/
def check_250e377c926c_24 := remaining .day 30
theorem rule_250e377c926c_24 (used : Nat) :
    (∃ r : Int, check_250e377c926c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_250e377c926c_24 .day 29, check_250e377c926c_24 .day 30, check_250e377c926c_24 .day 31, check_250e377c926c_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第二十六条　代表性项目保护单位（以下简称保护单位）应当具备下列条件：
（一）经依法登记，并有专人负责该项目保护工作；
（二）具有该项目代表性传承人或者该项目相对完整的原始资料；
（三）具有编制并实施该项目保护计划的能力；
（四）具备开展传承、传播活动的场所及其他条件。
全部条件 · 「代表性项目保护单位（以下简称保护单位）应当具备下列条件：」
-/
def check_250e377c926c_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_250e377c926c_26 (x1 x2 x3 x4 : Bool) :
    check_250e377c926c_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_250e377c926c_26, and_assoc]
example : (check_250e377c926c_26 true true true true, check_250e377c926c_26 true true true false, check_250e377c926c_26 false true true true) =
    (true, false, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第二十八条　代表性项目代表性传承人（以下简称传承人）应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）具有传承谱系，在特定领域和一定区域具有代表性、影响力；
（三）积极开展传承活动。
全部条件 · 「代表性项目代表性传承人（以下简称传承人）应当符合下列条件：」
-/
def check_250e377c926c_28 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_250e377c926c_28 (x1 x2 x3 : Bool) :
    check_250e377c926c_28 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_250e377c926c_28, and_assoc]
example : (check_250e377c926c_28 true true true, check_250e377c926c_28 true true false, check_250e377c926c_28 false true true) =
    (true, false, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第五十八条　违反本条例规定，境外组织或者个人擅自进行非物质文化遗产调查的，由文化主管部门责令改正，给予警告，没收违法所得及调查中取得的资料、实物；情节严重的，对境外组织并处十万元以上五十万元以下罚款，对境外个人并处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_250e377c926c_58 := inBand 10000000 50000000
theorem rule_250e377c926c_58 (fen : Nat) :
    check_250e377c926c_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_250e377c926c_58 9999999, check_250e377c926c_58 10000000, check_250e377c926c_58 50000000, check_250e377c926c_58 50000001) =
    (false, true, true, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第六十条　违反本条例规定，文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）进行非物质文化遗产调查时不尊重风俗习惯和宗教信仰，造成严重后果的；
（二）违反法定条件和程序认定代表性项目及其保护单位和传承人的；
（三）截留、挪用、挤占非物质文化遗产保护、保存经费的；
（四）玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「违反本条例规定，文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_250e377c926c_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_250e377c926c_60 (x1 x2 x3 x4 : Bool) :
    check_250e377c926c_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_250e377c926c_60, and_assoc]
example : (check_250e377c926c_60 false false false false, check_250e377c926c_60 false false false true, check_250e377c926c_60 true false false false) =
    (false, true, true) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第六十一条　侵占、破坏代表性项目相关资料、实物、建（构）筑物、场所的，尚不构成犯罪的，由文化主管部门责令改正，给予警告，可并处二千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_250e377c926c_61 := inBand 200000 2000000
theorem rule_250e377c926c_61 (fen : Nat) :
    check_250e377c926c_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_250e377c926c_61 199999, check_250e377c926c_61 200000, check_250e377c926c_61 2000000, check_250e377c926c_61 2000001) =
    (false, true, true, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第六十三条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_250e377c926c_63 := reached 20170901
theorem rule_250e377c926c_63 (d : Nat) (h : check_250e377c926c_63 d) (later : Nat) (le : d ≤ later) :
    check_250e377c926c_63 later := reached_later h le
example : ¬ check_250e377c926c_63 20170831 ∧ check_250e377c926c_63 20170901 := by
  unfold check_250e377c926c_63 reached
  decide

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文
第三十八条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府财政部门或者法律、法规规定的有关部门责令改正，对单位给予警告或者通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定设立非税收入项目的；
（二）违反规定擅自改变非税收入项目的范围、标准、对象、期限的；
（三）对已明令取消、暂停执行或者降低标准的非税收入项目，仍然依照原定项目、标准征收或者变换名称征收的；
（四）违反规定多征、缓征、减征、免征、漏征、少征非税收入的；
（五）违反规定委托征收非税收入的；
（六）违反规定确定非税收入代收银行的；
（七）擅自开设非税收入过渡账户，或者隐匿、转移、截留、坐支、挪用和私分非税收入的；
（八）擅自在执收单位之间上解和下拨非税收入，或者擅自集中下级部门和单位的非税收入的；
（九）违反非税收入管理规定的其他行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上地方人民政府财政部门或者法律、法规规定的有关部门责令改正，对单位给予警告或者通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9285a0a8458d_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9285a0a8458d_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9285a0a8458d_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9285a0a8458d_38, and_assoc]
example : (check_9285a0a8458d_38 false false false false false false false false false, check_9285a0a8458d_38 false false false false false false false false true, check_9285a0a8458d_38 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府财政部门或者法律、法规规定的有关部门收缴并销毁非法印制的票据，没收违法所得和作案工具，并按照《财政违法行为处罚处分条例》的规定进行处理：
（一）违反规定印制财政票据的；
（二）转借、代开、串用财政票据的；
（三）伪造、变造、买卖、擅自销毁财政票据的；
（四）伪造、使用伪造的财政票据监（印）制章的；
（五）违反财政票据管理规定的其他行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上地方人民政府财政部门或者法律、法规规定的有关部门收缴并销毁非法印制的票据，没收违法所得和作案工具，并按照《财政违法行为处罚处分条例》的规定进行处理：」
-/
def check_9285a0a8458d_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9285a0a8458d_39 (x1 x2 x3 x4 x5 : Bool) :
    check_9285a0a8458d_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9285a0a8458d_39, and_assoc]
example : (check_9285a0a8458d_39 false false false false false, check_9285a0a8458d_39 false false false false true, check_9285a0a8458d_39 true false false false false) =
    (false, true, true) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第十六条　省、市、州人民代表大会有关专门委员会或者常务委员会有关工作机构和县级人民代表大会常务委员会，应当在收到本级预算草案初步方案之日起十五日内进行初步审查或者研究，提出初步审查意见或者研究意见，及时印送本级人民政府财政部门研究处理。本级人民政府财政部门应当及时反馈研究处理情况。
依照前款规定提出的意见建议以及本级人民政府或者财政部门反馈的处理情况报告，应当印发本级人民代表大会代表。
日数余量 · 「十五日内」
-/
def check_d224da2c6165_16 := remaining .day 15
theorem rule_d224da2c6165_16 (used : Nat) :
    (∃ r : Int, check_d224da2c6165_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d224da2c6165_16 .day 14, check_d224da2c6165_16 .day 15, check_d224da2c6165_16 .day 16, check_d224da2c6165_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第三十二条　县级以上地方人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构进行初步审查或者征求意见。
县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构，应当在收到预算调整初步方案之日起十五日内进行初步审查或者研究，提出初步审查意见或者研究意见。
日数余量 · 「十五日内」
-/
def check_d224da2c6165_32 := remaining .day 15
theorem rule_d224da2c6165_32 (used : Nat) :
    (∃ r : Int, check_d224da2c6165_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d224da2c6165_32 .day 14, check_d224da2c6165_32 .day 15, check_d224da2c6165_32 .day 16, check_d224da2c6165_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第三十九条　县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构，应当在收到本级决算草案初步方案之日起十五日内进行初步审查或者研究，提出初步审查意见或者研究意见，并及时印送本级人民政府财政部门研究处理。本级人民政府财政部门应当及时反馈研究处理情况。
初步审查意见或者研究意见及其研究处理情况的报告，应当在本级人民代表大会常务委员会会议期间，印发常务委员会组成人员。
日数余量 · 「十五日内」
-/
def check_d224da2c6165_39 := remaining .day 15
theorem rule_d224da2c6165_39 (used : Nat) :
    (∃ r : Int, check_d224da2c6165_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d224da2c6165_39 .day 14, check_d224da2c6165_39 .day 15, check_d224da2c6165_39 .day 16, check_d224da2c6165_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第五十条　县级以上地方人民代表大会常务委员会组成人员对审计工作报告、审计查出问题整改情况报告和专项审计工作报告的审议意见，由本级人民代表大会有关专门委员会或者常务委员会有关工作机构在本级人民代表大会常务委员会会议结束后十日内汇总整理，经常务委员会主任会议决定，由常务委员会办事机构交本级人民政府研究处理。本级人民政府应当在规定的期限内向本级人民代表大会常务委员会提出研究处理情况报告。
日数余量 · 「十日内」
-/
def check_d224da2c6165_50 := remaining .day 10
theorem rule_d224da2c6165_50 (used : Nat) :
    (∃ r : Int, check_d224da2c6165_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d224da2c6165_50 .day 9, check_d224da2c6165_50 .day 10, check_d224da2c6165_50 .day 11, check_d224da2c6165_50 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第六十条　县级以上地方人民政府在本级人民代表大会常务委员会会议结束后三十日内，应当将经审议的有关预算管理的专项工作报告依法向社会公开。 
县级以上地方人民政府财政部门在本级人民代表大会或者常务委员会批准预算、预算调整方案、决算、预算执行情况的报告后二十日内，应当将上述报告及报表依法向社会公开。
县级以上地方人民政府各部门在本级人民政府财政部门批复部门预算、决算后二十日内，应当将批复的预算、决算及报表依法向社会公开，并对部门预算、决算中的机关运行经费以及重点支出和重大投资项目的绩效情况作出说明。
日数余量 · 「三十日内」
-/
def check_d224da2c6165_60 := remaining .day 30
theorem rule_d224da2c6165_60 (used : Nat) :
    (∃ r : Int, check_d224da2c6165_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d224da2c6165_60 .day 29, check_d224da2c6165_60 .day 30, check_d224da2c6165_60 .day 31, check_d224da2c6165_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第六十四条　县级以上地方人民政府及其有关部门违反本条例规定，有下列行为之一的，由有关职权机关依法作出处理：
（一）未按照规定编制预算绩效目标、实施预算绩效管理以及预算绩效管理中隐瞒情况、弄虚作假的；
（二）未按照规定对本级人民代表大会常务委员会就决算、预算执行、预算调整、审计工作报告、审计查出问题整改情况报告提出的审议意见进行研究处理的；
（三）未按照规定对审计工作报告中提出问题进行整改的；
（四）未按照规定对预算联网监督中发现问题进行整改的；
（五）其他违反预算审查监督规定的行为。
任一情形 · 「县级以上地方人民政府及其有关部门违反本条例规定，有下列行为之一的，由有关职权机关依法作出处理：」
-/
def check_d224da2c6165_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d224da2c6165_64 (x1 x2 x3 x4 x5 : Bool) :
    check_d224da2c6165_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d224da2c6165_64, and_assoc]
example : (check_d224da2c6165_64 false false false false false, check_d224da2c6165_64 false false false false true, check_d224da2c6165_64 true false false false false) =
    (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第二十七条　接受食品生产经营者委托贮存、运输食品的，应当查验食品生产经营者的许可或者备案证明、营业执照或者身份证件等材料并保存相关凭证，如实记录委托方和收货方的名称、地址、联系方式等内容。记录和凭证的保存期限不得少于贮存、运输结束后二年。
从事冷藏、冷冻食品贮存业务的非食品生产经营者，应当自取得营业执照之日起三十个工作日内向所在地县级人民政府市场监督管理部门备案，备案信息包括冷藏冷冻库名称、地址、贮存能力以及法定代表人或者负责人姓名、社会信用代码、联系方式等信息。县级人民政府市场监督管理部门应当及时将相关备案信息在政府网站公布。
工作日数余量 · 「自取得营业执照之日起三十个工作日内」
-/
def check_d040942681ff_27 := remaining .workday 30
theorem rule_d040942681ff_27 (used : Nat) :
    (∃ r : Int, check_d040942681ff_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_d040942681ff_27 .workday 29, check_d040942681ff_27 .workday 30, check_d040942681ff_27 .workday 31, check_d040942681ff_27 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第四十二条　食品小作坊应当具备下列条件：
（一）具有与生产加工的食品品种、数量相适应的生产加工场所，环境整洁，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）具有与生产加工的食品品种、数量相适应的生产设备、设施以及消毒、防腐、防尘、防蝇、防鼠、防虫、洗涤等卫生防护设施；
（三）具有合理的设备布局和工艺流程，防止待加工食品与直接入口食品、原料与成品交叉污染，避免食品接触有毒物、不洁物；
（四）具有食品安全管理人员和健全的食品安全管理制度；
（五）法律、法规规定的其他要求。
全部条件 · 「食品小作坊应当具备下列条件：」
-/
def check_d040942681ff_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d040942681ff_42 (x1 x2 x3 x4 x5 : Bool) :
    check_d040942681ff_42 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d040942681ff_42, and_assoc]
example : (check_d040942681ff_42 true true true true true, check_d040942681ff_42 true true true true false, check_d040942681ff_42 false true true true true) =
    (true, false, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第四十四条　生产的食品未列入小作坊重点监管食品目录的，县级人民政府市场监督管理部门应当自收到食品小作坊生产许可申请之日起三个工作日内完成形式审查。符合条件的，予以许可，颁发食品小作坊生产许可证；不符合条件的，不予许可，并书面说明理由。
生产的食品列入小作坊重点监管食品目录的，县级人民政府市场监督管理部门应当对其进行现场核查，在收到食品小作坊生产许可申请之日起十个工作日内完成审查。符合条件的，予以许可，颁发食品小作坊生产许可证；不符合条件的，不予许可，并书面说明理由。
颁发许可证时，县级人民政府市场监督管理部门应当书面告知所从事食品生产经营的风险控制要点及注意事项。
小作坊重点监管食品目录由省人民政府市场监督管理部门在征求各市（州）人民政府市场监督管理部门意见的基础上制定，并向社会公布。
工作日数余量 · 「自收到食品小作坊生产许可申请之日起三个工作日内」
-/
def check_d040942681ff_44 := remaining .workday 3
theorem rule_d040942681ff_44 (used : Nat) :
    (∃ r : Int, check_d040942681ff_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d040942681ff_44 .workday 2, check_d040942681ff_44 .workday 3, check_d040942681ff_44 .workday 4, check_d040942681ff_44 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第四十五条　食品小经营店应当具备下列条件：
（一）具有与经营规模相适应的固定门店，并与有毒、有害场所和其他污染源保持规定的距离；
（二）各功能区合理布局，能有效防止食品存放、操作过程中产生交叉污染；
（三）配备有效的冷藏、洗涤、消毒、防尘、防蝇、防鼠、防虫设施，以及存放餐厨废弃物的容器或者设施；
（四）厨房操作间与就餐场所、卫生间有效隔离；
（五）具有食品安全管理人员；
（六）法律、法规规定的其他要求。
全部条件 · 「食品小经营店应当具备下列条件：」
-/
def check_d040942681ff_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_d040942681ff_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d040942681ff_45 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_d040942681ff_45, and_assoc]
example : (check_d040942681ff_45 true true true true true true, check_d040942681ff_45 true true true true true false, check_d040942681ff_45 false true true true true true) =
    (true, false, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第四十八条　食品小作坊生产许可证有效期为五年。有效期届满，需要继续生产经营的，应当在有效期届满前三十日向原发证机关提出申请。
食品小作坊、小经营店生产经营的主要食品类别、主体业态或者经营项目发生变更时，应当自变更之日起十个工作日内向原发证机关提出申请，符合条件的，原发证机关应当依法办理变更手续。
食品小作坊、小经营店终止生产经营的，应当自终止生产经营之日起三十日内向原发证机关申请注销许可证或者备案证。
工作日数余量 · 「自变更之日起十个工作日内」
-/
def check_d040942681ff_48 := remaining .workday 10
theorem rule_d040942681ff_48 (used : Nat) :
    (∃ r : Int, check_d040942681ff_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d040942681ff_48 .workday 9, check_d040942681ff_48 .workday 10, check_d040942681ff_48 .workday 11, check_d040942681ff_48 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第四十九条　有下列情形之一，食品小作坊、小经营店未按规定申请办理注销手续的，县级人民政府市场监督管理部门应当依法注销食品小作坊、小经营店生产经营许可证或者备案证并进行公告：
（一）生产许可有效期届满未申请延续的；
（二）食品小作坊、小经营店主体资格依法终止的；
（三）生产许可依法被撤回、撤销或者生产许可证依法被吊销的；
（四）食品小作坊、小经营店终止生产经营的；
（五）因不可抗力导致无法实施生产经营的；
（六）法律法规规定的应当注销生产经营许可证或者备案证的其他情形。
任一情形 · 「有下列情形之一，食品小作坊、小经营店未按规定申请办理注销手续的，县级人民政府市场监督管理部门应当依法注销食品小作坊、小经营店生产经营许可证或者备案证并进行公告：」
-/
def check_d040942681ff_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d040942681ff_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d040942681ff_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d040942681ff_49, and_assoc]
example : (check_d040942681ff_49 false false false false false false, check_d040942681ff_49 false false false false false true, check_d040942681ff_49 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第六十条　入网食品经营者应当按照规定在自建网站或者网络食品交易第三方平台的首页显著位置或者经营活动主页面醒目位置，公示其营业执照、许可证或者备案证、食品安全风险等级等信息。相关信息应当完整、真实、清晰，发生变化的，应当在十日内更新。
日数余量 · 「十日内」
-/
def check_d040942681ff_60 := remaining .day 10
theorem rule_d040942681ff_60 (used : Nat) :
    (∃ r : Int, check_d040942681ff_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d040942681ff_60 .day 9, check_d040942681ff_60 .day 10, check_d040942681ff_60 .day 11, check_d040942681ff_60 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第六十五条　入网服务提供者应当自开展入网服务活动之日起三十日内向所在地县级人民政府市场监督管理部门备案，接受其监督管理。
入网服务提供者应当承担相应的食品安全责任，留存入网食品经营者的许可或者备案信息等资质证明文件，如实记录并及时更新入网食品经营者的名称、地址、联系方式等内容，配合市场监督管理部门查处网络食品经营违法行为。
入网服务提供者发现入网食品经营者有食品安全违法行为的，应当及时制止，并向所在地县级人民政府市场监督管理部门报告。
日数余量 · 「自开展入网服务活动之日起三十日内」
-/
def check_d040942681ff_65 := remaining .day 30
theorem rule_d040942681ff_65 (used : Nat) :
    (∃ r : Int, check_d040942681ff_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d040942681ff_65 .day 29, check_d040942681ff_65 .day 30, check_d040942681ff_65 .day 31, check_d040942681ff_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第七十六条　县级以上地方人民政府市场监督管理部门收到监督抽检不合格检验结论后，应当及时进行核查处置，并且依法向社会公开食品安全监督抽检结果和不合格食品核查处置的相关信息。任何单位和个人不得擅自发布、泄露。
县级以上地方人民政府市场监督管理部门实施监督抽检发现的不合格食用农产品，产地在本省的，应当在收到不合格检验结论后五个工作日内，将抽样检验结论以及相关可追溯信息向产地同级市场监督管理、农业农村部门通报。
工作日数余量 · 「五个工作日内」
-/
def check_d040942681ff_76 := remaining .workday 5
theorem rule_d040942681ff_76 (used : Nat) :
    (∃ r : Int, check_d040942681ff_76 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d040942681ff_76 .workday 4, check_d040942681ff_76 .workday 5, check_d040942681ff_76 .workday 6, check_d040942681ff_76 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第九十七条　违反本条例规定，有下列情形之一的，由县级以上地方人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食品生产经营企业未建立食品安全自查制度并定期开展食品安全状况自查评价，或者未按规定报告自查结果；
（二）食品生产者未按规定记录并保存使用食品添加剂的名称、使用量、使用日期等事项；
（三）食品生产企业、食品添加剂生产者和从事批发业务的经营企业向其他食品生产经营者销售食品、食品添加剂时，未向购货者出具销售凭证或者出具的销售凭证载明的信息不符合本条例规定；
（四）餐饮服务提供者未按照食品安全标准要求，保持餐饮服务场所环境清洁；
（五）餐饮服务提供者贮存亚硝酸钠、亚硝酸钾等亚硝酸盐；
（六）餐饮服务提供者使用不符合食品安全标准的餐具、饮具、容器和包装材料，或者使用超过使用期的集中消毒餐具、饮具；
（七）餐饮服务提供者使用工业酒精、醇基液体燃料，未着色警示，或者未按本条例规定对储存容器进行标识；
（八）生产经营纳入食品溯源公共服务平台重点监管品种食品的企业，未按规定对接上传数据的，或者对接上传虚假数据的。
食品小作坊、小经营店违反本条例规定，有本条第一款情形之一的，由县级人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五百元以上五千元以下罚款，情节严重的，责令停产停业，直至吊销许可证、注销备案证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d040942681ff_97 := inBand 500000 5000000
theorem rule_d040942681ff_97 (fen : Nat) :
    check_d040942681ff_97 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d040942681ff_97 499999, check_d040942681ff_97 500000, check_d040942681ff_97 5000000, check_d040942681ff_97 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第九十八条　食品配送服务者违反本条例第二十八条规定的，由县级以上地方人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d040942681ff_98 := inBand 1000000 5000000
theorem rule_d040942681ff_98 (fen : Nat) :
    check_d040942681ff_98 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d040942681ff_98 999999, check_d040942681ff_98 1000000, check_d040942681ff_98 5000000, check_d040942681ff_98 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第九十九条　食品交易会和展销会的举办者违反本条例第二十二条第二款规定的，由县级人民政府市场监督管理部门责令限期改正，给予警告；逾期不改正的，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d040942681ff_99 := inBand 500000 5000000
theorem rule_d040942681ff_99 (fen : Nat) :
    check_d040942681ff_99 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d040942681ff_99 499999, check_d040942681ff_99 500000, check_d040942681ff_99 5000000, check_d040942681ff_99 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百条　违反本条例第二十三条第二款规定的，由县级人民政府市场监督管理部门给予警告，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d040942681ff_100 := inBand 500000 5000000
theorem rule_d040942681ff_100 (fen : Nat) :
    check_d040942681ff_100 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d040942681ff_100 499999, check_d040942681ff_100 500000, check_d040942681ff_100 5000000, check_d040942681ff_100 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零一条　违反本条例规定，食品小作坊未按规定取得食品小作坊生产许可的、食品小经营店未按规定备案的，由县级人民政府市场监督管理部门责令改正，给予警告；拒不改正的，对食品小作坊、小经营店处一千元以上一万元以下罚款。
违反本条例规定，食品摊贩未按规定备案的，由乡镇人民政府或者街道办事处责令改正，给予警告；拒不改正的，处五十元以上五百元以下罚款。
违反本条例规定，食品小作坊、小经营店转让、出租、出借、伪造、涂改许可证或者备案证的，由县级人民政府市场监督管理部门对食品小作坊、小经营店处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_d040942681ff_101 := inBand 5000 50000
theorem rule_d040942681ff_101 (fen : Nat) :
    check_d040942681ff_101 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_d040942681ff_101 4999, check_d040942681ff_101 5000, check_d040942681ff_101 50000, check_d040942681ff_101 50001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零二条　食品小作坊、小经营店及摊贩违反本条例第五十条规定的，由县级人民政府市场监督管理部门责令改正，给予警告；拒不改正的，对食品小作坊、小经营店处五百元以上五千元以下罚款，对食品摊贩处二百元以上二千元以下罚款；情节严重的，由县级人民政府市场监督管理部门吊销许可证、注销备案证或者由乡镇人民政府、街道办事处注销备案证。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d040942681ff_102 := inBand 50000 500000
theorem rule_d040942681ff_102 (fen : Nat) :
    check_d040942681ff_102 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d040942681ff_102 49999, check_d040942681ff_102 50000, check_d040942681ff_102 500000, check_d040942681ff_102 500001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零三条　食品小作坊、小经营店及摊贩在食品生产经营中，违反食品安全法第三十四条第一项、第七项、第八项、第十二项和第三十八条规定的，由县级人民政府市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足五千元的，并处二万元以上五万元以下罚款；货值金额五千元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，由县级人民政府市场监督管理部门吊销许可证、注销备案证或者由乡镇人民政府、街道办事处注销备案证，食品生产经营者、直接负责的主管人员和直接责任人员五年内不得从事食品生产经营工作。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d040942681ff_103 := inBand 2000000 5000000
theorem rule_d040942681ff_103 (fen : Nat) :
    check_d040942681ff_103 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d040942681ff_103 1999999, check_d040942681ff_103 2000000, check_d040942681ff_103 5000000, check_d040942681ff_103 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零四条　食品小作坊、小经营店及摊贩在食品生产经营中，违反食品安全法第三十四条第二项、第三项、第四项、第六项、第十项规定的，由县级人民政府市场监督管理部门责令改正，给予警告，并处五百元以上五千元以下罚款，可以没收违法生产经营的食品；拒不改正的，处五千元以上三万元以下罚款，没收违法生产经营的食品；情节严重的，由县级人民政府市场监督管理部门吊销许可证、注销备案证或者由乡镇人民政府、街道办事处注销备案证，食品生产经营者、直接负责的主管人员和直接责任人员五年内不得从事食品生产经营工作。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d040942681ff_104 := inBand 50000 500000
theorem rule_d040942681ff_104 (fen : Nat) :
    check_d040942681ff_104 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d040942681ff_104 49999, check_d040942681ff_104 50000, check_d040942681ff_104 500000, check_d040942681ff_104 500001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零五条　食品小作坊、小经营店及摊贩违反本条例第五十一条、第五十六条规定的，由县级人民政府市场监督管理部门责令改正，给予警告；逾期不改正的，对食品小作坊、小经营店处五百元以上三千元以下罚款，对食品摊贩处一百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_d040942681ff_105 := inBand 50000 300000
theorem rule_d040942681ff_105 (fen : Nat) :
    check_d040942681ff_105 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_d040942681ff_105 49999, check_d040942681ff_105 50000, check_d040942681ff_105 300000, check_d040942681ff_105 300001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零六条　食品小作坊、小经营店及摊贩违反本条例第五十二条规定的，由县级人民政府市场监督管理部门责令改正，没收违法生产经营的食品，对食品小作坊并处一万元以上五万元以下罚款，对食品小经营店并处二千元以上一万元以下罚款，对食品摊贩并处三百元以上二千元以下罚款；情节严重的，由县级人民政府市场监督管理部门吊销许可证、注销备案证或者由乡镇人民政府、街道办事处注销备案证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d040942681ff_106 := inBand 1000000 5000000
theorem rule_d040942681ff_106 (fen : Nat) :
    check_d040942681ff_106 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d040942681ff_106 999999, check_d040942681ff_106 1000000, check_d040942681ff_106 5000000, check_d040942681ff_106 5000001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第一百零七条　食品小作坊违反本条例第五十三条规定的，由县级人民政府市场监督管理部门责令改正，给予警告；逾期不改正的，处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_d040942681ff_107 := inBand 30000 300000
theorem rule_d040942681ff_107 (fen : Nat) :
    check_d040942681ff_107 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_d040942681ff_107 29999, check_d040942681ff_107 30000, check_d040942681ff_107 300000, check_d040942681ff_107 300001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第三十八条　违反本条例第十七条第十项规定，进行可能严重影响饮用水水源水质的矿产勘查、开采等活动的，由地方人民政府生态环境主管部门会同有关部门责令停止违法行为，依法没收违法所得，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_9a7ad601dfb4_38 := inBand 1000000 10000000
theorem rule_9a7ad601dfb4_38 (fen : Nat) :
    check_9a7ad601dfb4_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a7ad601dfb4_38 999999, check_9a7ad601dfb4_38 1000000, check_9a7ad601dfb4_38 10000000, check_9a7ad601dfb4_38 10000001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第三十九条　违反本条例第十八条第二项规定，从事经营性取土和采石（砂）等活动的，由地方人民政府生态环境主管部门会同有关部门责令停止违法行为，依法没收违法所得，并处一万元以上十万元以下的罚款。
违反本条例第十八条第四项、第二十二条第三项规定，使用农药的，丢弃农药、农药包装物或者清洗施药器械的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处一万元以上十万元以下的罚款，农药使用者为个人的，可以处二百元以上二千元以下的罚款。
违反本条例第十八条第四项规定，使用化肥的，由县级以上地方人民政府农业农村主管部门责令改正；情节严重的，处五千元以上二万元以下的罚款。违反本条例第十九条第二项规定，使用化肥的，由县级以上地方人民政府农业农村主管部门责令改正，处一万元以上五万元以下的罚款。
违反本条例第十八条第五项、第二十二条第四项规定，修建坟墓的，按照殡葬管理相关法律法规处理；违反本条例第十八条第六项、第二十二条第五项规定，丢弃及掩埋动物尸体的，由地方人民政府生态环境主管部门责令改正，处五千元以上二万元以下的罚款。
违反本条例第十八条第九项规定，道路、桥梁、码头及其他可能威胁饮用水水源安全的设施或者装置，未设置独立的污染物收集、排放和处理系统及隔离设施的，由地方人民政府生态环境主管部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_9a7ad601dfb4_39 := inBand 20000 200000
theorem rule_9a7ad601dfb4_39 (fen : Nat) :
    check_9a7ad601dfb4_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9a7ad601dfb4_39 19999, check_9a7ad601dfb4_39 20000, check_9a7ad601dfb4_39 200000, check_9a7ad601dfb4_39 200001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第四十一条　违反本条例第二十一条第三项规定，利用透水层孔隙、裂隙、溶洞和废弃矿坑储存油类、放射性物质、有毒有害化工物品、农药等的，由地方人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，可处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_9a7ad601dfb4_41 := inBand 2000000 20000000
theorem rule_9a7ad601dfb4_41 (fen : Nat) :
    check_9a7ad601dfb4_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9a7ad601dfb4_41 1999999, check_9a7ad601dfb4_41 2000000, check_9a7ad601dfb4_41 20000000, check_9a7ad601dfb4_41 20000001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第四十二条　违反本条例第三十一条第二款规定，饮用水供水单位供水水质不符合国家有关标准的，由所在地市（州）、县（市、区）人民政府供水主管部门责令改正，处五万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9a7ad601dfb4_42 := inBand 5000000 20000000
theorem rule_9a7ad601dfb4_42 (fen : Nat) :
    check_9a7ad601dfb4_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9a7ad601dfb4_42 4999999, check_9a7ad601dfb4_42 5000000, check_9a7ad601dfb4_42 20000000, check_9a7ad601dfb4_42 20000001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第四十三条　违反本条例第三十四条第一款规定，企业事业单位发生事故或者其他突发性事件，造成或者可能造成饮用水水源污染事故，存在迟报、谎报、瞒报、漏报情形的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处五万元以上五十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款，并可以暂扣或者吊销相关任职资格许可。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_9a7ad601dfb4_43 := inBand 5000000 50000000
theorem rule_9a7ad601dfb4_43 (fen : Nat) :
    check_9a7ad601dfb4_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9a7ad601dfb4_43 4999999, check_9a7ad601dfb4_43 5000000, check_9a7ad601dfb4_43 50000000, check_9a7ad601dfb4_43 50000001) =
    (false, true, true, false) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第四十四条　违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予行政处理：
（一）未依法划定或者调整饮用水水源保护区的；
（二）对饮用水水源保护区内的不能确定责任人的污染源，不采取措施及时处理的；
（三）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（四）对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未及时按照国家和省有关规定采取应急措施的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予行政处理：」
-/
def check_9a7ad601dfb4_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9a7ad601dfb4_44 (x1 x2 x3 x4 x5 : Bool) :
    check_9a7ad601dfb4_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9a7ad601dfb4_44, and_assoc]
example : (check_9a7ad601dfb4_44 false false false false false, check_9a7ad601dfb4_44 false false false false true, check_9a7ad601dfb4_44 true false false false false) =
    (false, true, true) := by decide

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文
第三十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_fb28649ae4bb_38 := reached 20250301
theorem rule_fb28649ae4bb_38 (d : Nat) (h : check_fb28649ae4bb_38 d) (later : Nat) (le : d ≤ later) :
    check_fb28649ae4bb_38 later := reached_later h le
example : ¬ check_fb28649ae4bb_38 20250228 ∧ check_fb28649ae4bb_38 20250301 := by
  unfold check_fb28649ae4bb_38 reached
  decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第二十八条　车辆通行高速公路有下列情形之一的，按照国家收费公路联网收费运营和服务有关规定收取车辆通行费：
（一）无通行卡的；
（二）持调换或者伪造的通行卡的；
（三）故意损坏、屏蔽通行卡，或者干扰收费设施的；
（四）采取其他方式偷逃通行费的。
任一情形 · 「车辆通行高速公路有下列情形之一的，按照国家收费公路联网收费运营和服务有关规定收取车辆通行费：」
-/
def check_e5669cdbddaf_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5669cdbddaf_28 (x1 x2 x3 x4 : Bool) :
    check_e5669cdbddaf_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5669cdbddaf_28, and_assoc]
example : (check_e5669cdbddaf_28 false false false false, check_e5669cdbddaf_28 false false false true, check_e5669cdbddaf_28 true false false false) =
    (false, true, true) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第三十七条　新建、改建高速公路初步设计文件批准之日起三十日内，沿线县级以上地方人民政府应当依法划定高速公路建筑控制区的范围。
在高速公路建筑控制区域内，除公路养护、防护需要以外，不得新建、扩建建筑物或者构筑物。
高速公路建成通车前，沿线县级以上地方人民政府相关部门应当依法查处在高速公路用地、建筑控制区内违规新建、改建建筑物、构筑物的行为。高速公路建成通车后，由高速公路管理机构依法实施路政管理，沿线县级以上地方人民政府相关部门应当协助和配合。
日数余量 · 「三十日内」
-/
def check_e5669cdbddaf_37 := remaining .day 30
theorem rule_e5669cdbddaf_37 (used : Nat) :
    (∃ r : Int, check_e5669cdbddaf_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5669cdbddaf_37 .day 29, check_e5669cdbddaf_37 .day 30, check_e5669cdbddaf_37 .day 31, check_e5669cdbddaf_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第四十五条　驶入高速公路的车辆有下列情形之一的，驾驶人应当立即开启危险报警闪光灯，将车辆移至应急车道或者路肩，在来车方向一百五十米外设置故障车警告标志牌：
（一）车辆发生交通事故或者故障，无法及时移至服务区或者收费站外的；
（二）驾驶人突发疾病影响驾驶安全的；
（三）发生危及交通安全的其他突发情形的。
任一情形 · 「驶入高速公路的车辆有下列情形之一的，驾驶人应当立即开启危险报警闪光灯，将车辆移至应急车道或者路肩，在来车方向一百五十米外设置故障车警告标志牌：」
-/
def check_e5669cdbddaf_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e5669cdbddaf_45 (x1 x2 x3 : Bool) :
    check_e5669cdbddaf_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e5669cdbddaf_45, and_assoc]
example : (check_e5669cdbddaf_45 false false false, check_e5669cdbddaf_45 false false true, check_e5669cdbddaf_45 true false false) =
    (false, true, true) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十二条　违反本条例第十九条规定，未经批准或者未按照规定要求进行高速公路大修、中修工程施工的，由高速公路管理机构责令改正，拒不改正的，处以一万元以上三万元以下罚款；情节严重的，处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e5669cdbddaf_52 := inBand 1000000 3000000
theorem rule_e5669cdbddaf_52 (fen : Nat) :
    check_e5669cdbddaf_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e5669cdbddaf_52 999999, check_e5669cdbddaf_52 1000000, check_e5669cdbddaf_52 3000000, check_e5669cdbddaf_52 3000001) =
    (false, true, true, false) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十五条　违反本条例第三十一条规定，高速公路经营者擅自关闭高速公路收费站、服务区和互通立交匝道的，由高速公路管理机构责令改正，拒不改正的，处以五万元以上七万元以下罚款；情节严重的，处以七万元以上十万元以下罚款。
罚款区间 · 「五万元以上七万元以下罚款」
-/
def check_e5669cdbddaf_55 := inBand 5000000 7000000
theorem rule_e5669cdbddaf_55 (fen : Nat) :
    check_e5669cdbddaf_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 2000000 :=
  offset_iff 5000000 7000000 fen (by decide)
example : (check_e5669cdbddaf_55 4999999, check_e5669cdbddaf_55 5000000, check_e5669cdbddaf_55 7000000, check_e5669cdbddaf_55 7000001) =
    (false, true, true, false) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十六条　违反本条例第三十二条规定，高速公路经营者未采取应急管理措施，导致收费站车辆拥堵的，由高速公路管理机构责令改正，拒不改正的，处以一万元以上三万元以下罚款；情节严重的，处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e5669cdbddaf_56 := inBand 1000000 3000000
theorem rule_e5669cdbddaf_56 (fen : Nat) :
    check_e5669cdbddaf_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e5669cdbddaf_56 999999, check_e5669cdbddaf_56 1000000, check_e5669cdbddaf_56 3000000, check_e5669cdbddaf_56 3000001) =
    (false, true, true, false) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十八条　驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以二百元罚款：
（一）非紧急情况下在应急车道行驶或者停车的；
（二）违反车道行驶规定，占用小型客车道行驶的；
（三）违反规定超车的；
（四）发生交通事故不按照规定撤离现场的。
任一情形 · 「驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以二百元罚款：」
-/
def check_e5669cdbddaf_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5669cdbddaf_58 (x1 x2 x3 x4 : Bool) :
    check_e5669cdbddaf_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5669cdbddaf_58, and_assoc]
example : (check_e5669cdbddaf_58 false false false false, check_e5669cdbddaf_58 false false false true, check_e5669cdbddaf_58 true false false false) =
    (false, true, true) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十九条　驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以五百元以上一千元以下罚款：
（一）在高速公路车道上下人员或者装卸货物的；
（二）驾驶禁止驶入高速公路的车辆驶入高速公路的。
任一情形 · 「驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以五百元以上一千元以下罚款：」
-/
def check_e5669cdbddaf_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e5669cdbddaf_59 (x1 x2 : Bool) :
    check_e5669cdbddaf_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e5669cdbddaf_59]
example : (check_e5669cdbddaf_59 false false, check_e5669cdbddaf_59 false true, check_e5669cdbddaf_59 true false) =
    (false, true, true) := by decide

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文
第五十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_98d30541d00d_56 := reached 20190101
theorem rule_98d30541d00d_56 (d : Nat) (h : check_98d30541d00d_56 d) (later : Nat) (le : d ≤ later) :
    check_98d30541d00d_56 later := reached_later h le
example : ¬ check_98d30541d00d_56 20181231 ∧ check_98d30541d00d_56 20190101 := by
  unfold check_98d30541d00d_56 reached
  decide

end LocalLaw.Supplement
