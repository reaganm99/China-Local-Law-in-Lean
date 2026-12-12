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

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文
第二十三条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_6d38f7a3b3a0_23 := reached 20240101
theorem rule_6d38f7a3b3a0_23 (d : Nat) (h : check_6d38f7a3b3a0_23 d) (later : Nat) (le : d ≤ later) :
    check_6d38f7a3b3a0_23 later := reached_later h le
example : ¬ check_6d38f7a3b3a0_23 20231231 ∧ check_6d38f7a3b3a0_23 20240101 := by
  unfold check_6d38f7a3b3a0_23 reached
  decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文
第六十条　有下列情形之一的，地方性法规制定机关应当根据维护法制统一的原则和改革发展的需要组织进行法规清理：
（一）全国人民代表大会常务委员会、国务院、省人大常委会或者法律、行政法规、省级地方性法规要求进行清理的；
（二）因法律、行政法规、省级地方性法规、本市地方性法规制定、修改或者废止，需要对法规进行清理的；
（三）法规不适应经济社会发展需要的；
（四）其他需要进行清理的情形。
任一情形 · 「有下列情形之一的，地方性法规制定机关应当根据维护法制统一的原则和改革发展的需要组织进行法规清理：」
-/
def check_31c058ae6067_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_31c058ae6067_60 (x1 x2 x3 x4 : Bool) :
    check_31c058ae6067_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_31c058ae6067_60, and_assoc]
example : (check_31c058ae6067_60 false false false false, check_31c058ae6067_60 false false false true, check_31c058ae6067_60 true false false false) =
    (false, true, true) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第二十三条　违反本规定第十六条规定，建设项目的集水、节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由市人民政府水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_625b6affa2c4_23 := inBand 5000000 10000000
theorem rule_625b6affa2c4_23 (fen : Nat) :
    check_625b6affa2c4_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_625b6affa2c4_23 4999999, check_625b6affa2c4_23 5000000, check_625b6affa2c4_23 10000000, check_625b6affa2c4_23 10000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第二十四条　违反本规定第十八条规定，未依法取得排污许可证排放水污染物，或者超过水污染物排放标准排放水污染物的，由市人民政府水行政主管部门责令限期改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经市人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_625b6affa2c4_24 := inBand 10000000 100000000
theorem rule_625b6affa2c4_24 (fen : Nat) :
    check_625b6affa2c4_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_625b6affa2c4_24 9999999, check_625b6affa2c4_24 10000000, check_625b6affa2c4_24 100000000, check_625b6affa2c4_24 100000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第二十七条　违反本规定第二十一条第二项规定，在海水淡化水源保护区内设置排污口的，由市人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_625b6affa2c4_27 := inBand 10000000 50000000
theorem rule_625b6affa2c4_27 (fen : Nat) :
    check_625b6affa2c4_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_625b6affa2c4_27 9999999, check_625b6affa2c4_27 10000000, check_625b6affa2c4_27 50000000, check_625b6affa2c4_27 50000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第二十八条　违反本规定第二十一条第三项规定，在海水淡化水源保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的，由市人民政府水行政主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经市人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_625b6affa2c4_28 := inBand 10000000 50000000
theorem rule_625b6affa2c4_28 (fen : Nat) :
    check_625b6affa2c4_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_625b6affa2c4_28 9999999, check_625b6affa2c4_28 10000000, check_625b6affa2c4_28 50000000, check_625b6affa2c4_28 50000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第二十九条　违反本规定第二十一条第四项和第五项规定，在海水淡化水源保护区内进行网箱养殖或者组织进行旅游、游泳、潜水、垂钓或者其他可能污染水体的活动的，由市人民政府水行政主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在海水淡化水源保护区内游泳、潜水、垂钓或者从事其他可能污染水体的活动的，由市人民政府水行政主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_625b6affa2c4_29 := inBand 2000000 10000000
theorem rule_625b6affa2c4_29 (fen : Nat) :
    check_625b6affa2c4_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_625b6affa2c4_29 1999999, check_625b6affa2c4_29 2000000, check_625b6affa2c4_29 10000000, check_625b6affa2c4_29 10000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文
第三十四条　本规定自2019年11月30日起施行。
施行日 · 「本规定自2019年11月30日起施行。」
-/
def check_625b6affa2c4_34 := reached 20191130
theorem rule_625b6affa2c4_34 (d : Nat) (h : check_625b6affa2c4_34 d) (later : Nat) (le : d ≤ later) :
    check_625b6affa2c4_34 later := reached_later h le
example : ¬ check_625b6affa2c4_34 20191129 ∧ check_625b6affa2c4_34 20191130 := by
  unfold check_625b6affa2c4_34 reached
  decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第十二条　因科学研究、教学实习、标本采集、参观考察等需要必须进入海龟产卵保护区域的，应当事先向生态环境行政主管部门提交申请和活动计划。因对海龟进行科学考察、标本采集、拍摄电影、录像等，有关法律、法规另有规定的，从其规定。
生态环境行政主管部门收到申请后，应当在二十个工作日内作出是否准予的决定，不予批准的，应当作出书面决定，说明理由。
经批准进入海龟产卵保护区域的组织和个人应当服从生态环境行政主管部门的统一管理。进行科学研究、教学实习、标本采集活动的，应当将其活动成果的副本提交生态环境行政主管部门。
工作日数余量 · 「二十个工作日内」
-/
def check_3158c292a873_12 := remaining .workday 20
theorem rule_3158c292a873_12 (used : Nat) :
    (∃ r : Int, check_3158c292a873_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_3158c292a873_12 .workday 19, check_3158c292a873_12 .workday 20, check_3158c292a873_12 .workday 21, check_3158c292a873_12 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第二十三条　违反本规定第十六条的规定，捕捉、杀害海龟、采挖海龟卵的，由综合执法行政主管部门没收猎获物、猎捕工具和违法所得，吊销许可证，并处猎获物价值二倍以上十倍以下的罚款；没有猎获物的，并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3158c292a873_23 := inBand 1000000 5000000
theorem rule_3158c292a873_23 (fen : Nat) :
    check_3158c292a873_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3158c292a873_23 999999, check_3158c292a873_23 1000000, check_3158c292a873_23 5000000, check_3158c292a873_23 5000001) =
    (false, true, true, false) := by decide

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文
第十八条　公民应当遵守爱国卫生行为规范，维护公共场所环境卫生，不得有下列行为：
（一）随地吐痰、吐槟榔渣汁、吐口香糖、便溺；
（二）乱扔瓜果皮、椰子壳、纸屑、烟蒂等废弃物；
（三）乱倒污水、粪便，随意丢弃动物尸体；
（四）其他影响公共场所环境卫生的行为。
禁止行为 · 「公民应当遵守爱国卫生行为规范，维护公共场所环境卫生，不得有下列行为：」
-/
def check_42d0ff8b8187_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_42d0ff8b8187_18 (x1 x2 x3 x4 : Bool) :
    check_42d0ff8b8187_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_42d0ff8b8187_18, and_assoc]
example : (check_42d0ff8b8187_18 false false false false, check_42d0ff8b8187_18 false false false true, check_42d0ff8b8187_18 true false false false) =
    (false, true, true) := by decide

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文
第三十条　本办法自2020年9月30日起施行。
施行日 · 「本办法自2020年9月30日起施行。」
-/
def check_42d0ff8b8187_30 := reached 20200930
theorem rule_42d0ff8b8187_30 (d : Nat) (h : check_42d0ff8b8187_30 d) (later : Nat) (le : d ≤ later) :
    check_42d0ff8b8187_30 later := reached_later h le
example : ¬ check_42d0ff8b8187_30 20200929 ∧ check_42d0ff8b8187_30 20200930 := by
  unfold check_42d0ff8b8187_30 reached
  decide

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文
第二十八条　生活垃圾收集、运输单位违反本办法第十九条第四项规定，未按时分类收集或者运输生活垃圾，混装混运生活垃圾或者将工业废物、建筑垃圾混入生活垃圾的，由市综合行政执法部门责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；将危险废物、医疗废物混入生活垃圾的，依照国家有关法律、行政法规的规定进行处罚。
违反本办法第十九条第五项规定，在运输生活垃圾过程中随意倾倒、丢弃、遗撒、滴漏生活垃圾的，由市综合行政执法部门责令停止违法行为，限期改正，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1ce80707bce2_28 := inBand 1000000 5000000
theorem rule_1ce80707bce2_28 (fen : Nat) :
    check_1ce80707bce2_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1ce80707bce2_28 999999, check_1ce80707bce2_28 1000000, check_1ce80707bce2_28 5000000, check_1ce80707bce2_28 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
