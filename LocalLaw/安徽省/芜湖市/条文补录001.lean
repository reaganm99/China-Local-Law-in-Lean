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

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《芜湖日报》、市人民代表大会网站全文公布，并在《芜湖市人民代表大会常务委员会公报》上全文刊登。
在《芜湖市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_abaac634bcf3_25 := remaining .day 20
theorem rule_abaac634bcf3_25 (used : Nat) :
    (∃ r : Int, check_abaac634bcf3_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_abaac634bcf3_25 .day 19, check_abaac634bcf3_25 .day 20, check_abaac634bcf3_25 .day 21, check_abaac634bcf3_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第三十二条　本规定自2016年5月1日起施行。
施行日 · 「本规定自2016年5月1日起施行。」
-/
def check_abaac634bcf3_32 := reached 20160501
theorem rule_abaac634bcf3_32 (d : Nat) (h : check_abaac634bcf3_32 d) (later : Nat) (le : d ≤ later) :
    check_abaac634bcf3_32 later := reached_later h le
example : ¬ check_abaac634bcf3_32 20160430 ∧ check_abaac634bcf3_32 20160501 := by
  unfold check_abaac634bcf3_32 reached
  decide

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文
第三十四条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_8ab36ce845a7_34 := reached 20230701
theorem rule_8ab36ce845a7_34 (d : Nat) (h : check_8ab36ce845a7_34 d) (later : Nat) (le : d ≤ later) :
    check_8ab36ce845a7_34 later := reached_later h le
example : ¬ check_8ab36ce845a7_34 20230630 ∧ check_8ab36ce845a7_34 20230701 := by
  unfold check_8ab36ce845a7_34 reached
  decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第十四条　申请养犬登记的个人和单位应当按照要求提供相关材料。
公安机关应当自收到养犬登记申请材料之日起三个工作日内完成审核。符合条件的，准予登记，发放养犬登记证和犬牌；不符合条件的，不予登记，并告知申请人十日内将犬只自行处理或者送交犬只收留所。
养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前三十日内持犬只狂犬病免疫证明和养犬登记证办理养犬登记延续手续。
工作日数余量 · 「自收到养犬登记申请材料之日起三个工作日内」
-/
def check_4442d830991b_14 := remaining .workday 3
theorem rule_4442d830991b_14 (used : Nat) :
    (∃ r : Int, check_4442d830991b_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4442d830991b_14 .workday 2, check_4442d830991b_14 .workday 3, check_4442d830991b_14 .workday 4, check_4442d830991b_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第二十八条　违反本条例第十条第一款规定，每户或者每个单位饲养犬只超过一只的，由公安机关责令限期改正；逾期未改正的，按照超养犬只数量处以每只五百元以上一千元以下罚款。
违反本条例第十条第二款规定，在重点管理区内饲养烈性犬的，由公安机关予以没收。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4442d830991b_28 := inBand 50000 100000
theorem rule_4442d830991b_28 (fen : Nat) :
    check_4442d830991b_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4442d830991b_28 49999, check_4442d830991b_28 50000, check_4442d830991b_28 100000, check_4442d830991b_28 100001) =
    (false, true, true, false) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第二十九条　违反本条例第十一条规定，有下列行为之一的，由公安机关责令改正，处二百元以上一千元以下罚款：
（一）未对烈性犬实行圈养的；
（二）非因免疫、诊疗等合理事由携带烈性犬外出的；
（三）携带烈性犬外出未装入犬笼的。
任一情形 · 「违反本条例第十一条规定，有下列行为之一的，由公安机关责令改正，处二百元以上一千元以下罚款：」
-/
def check_4442d830991b_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4442d830991b_29 (x1 x2 x3 : Bool) :
    check_4442d830991b_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4442d830991b_29, and_assoc]
example : (check_4442d830991b_29 false false false, check_4442d830991b_29 false false true, check_4442d830991b_29 true false false) =
    (false, true, true) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第三十条　违反本条例第十三条第一款规定，在重点管理区内饲养犬只未办理养犬登记的，由公安机关责令限期改正；逾期未改正的，对个人处以五百元以上一千元以下罚款，对单位处以一千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4442d830991b_30 := inBand 50000 100000
theorem rule_4442d830991b_30 (fen : Nat) :
    check_4442d830991b_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4442d830991b_30 49999, check_4442d830991b_30 50000, check_4442d830991b_30 100000, check_4442d830991b_30 100001) =
    (false, true, true, false) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第三十一条　违反本条例第十七条第一项、第二项、第七项规定，有下列行为之一的，由城市管理部门责令改正，处五十元以上二百元以下罚款：
（一）未为犬只佩戴犬牌的；
（二）未为犬只束犬绳的；
（三）未即时清除犬只排泄物，影响环境卫生的。
任一情形 · 「违反本条例第十七条第一项、第二项、第七项规定，有下列行为之一的，由城市管理部门责令改正，处五十元以上二百元以下罚款：」
-/
def check_4442d830991b_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4442d830991b_31 (x1 x2 x3 : Bool) :
    check_4442d830991b_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4442d830991b_31, and_assoc]
example : (check_4442d830991b_31 false false false, check_4442d830991b_31 false false true, check_4442d830991b_31 true false false) =
    (false, true, true) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第三十三条　违反本条例第十九条第二款规定，占用楼顶、楼道、电梯间等建筑物共有部分饲养犬只的，由城市管理部门责令限期改正；逾期未改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4442d830991b_33 := inBand 10000 50000
theorem rule_4442d830991b_33 (fen : Nat) :
    check_4442d830991b_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4442d830991b_33 9999, check_4442d830991b_33 10000, check_4442d830991b_33 50000, check_4442d830991b_33 50001) =
    (false, true, true, false) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第三十一条　违反本条例第十三条第一款规定，擅自占用城市绿化用地的，由城市管理部门责令限期退还、恢复原状，处所占绿地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_f4b7ae0af577_31 := inBand 50000 100000
theorem rule_f4b7ae0af577_31 (fen : Nat) :
    check_f4b7ae0af577_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f4b7ae0af577_31 49999, check_f4b7ae0af577_31 50000, check_f4b7ae0af577_31 100000, check_f4b7ae0af577_31 100001) =
    (false, true, true, false) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第三十二条　违反本条例第十四条第一款规定，损坏城市树木花草或者绿化设施的，由城市管理部门责令停止侵害，处二百元以上一千元以下的罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
违反本条例第十四条第二款规定，擅自砍伐城市树木的，由城市管理部门责令停止侵害，处绿化补偿标准五至十倍的罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
法律、法规对损坏或者砍伐林木、古树名木以及重点保护的野生植物另有处罚规定的，依照其规定执行。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_f4b7ae0af577_32 := inBand 20000 100000
theorem rule_f4b7ae0af577_32 (fen : Nat) :
    check_f4b7ae0af577_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f4b7ae0af577_32 19999, check_f4b7ae0af577_32 20000, check_f4b7ae0af577_32 100000, check_f4b7ae0af577_32 100001) =
    (false, true, true, false) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第三十三条　违反本条例第二十一条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理部门责令改正，处一万元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第二十一条第三款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理部门责令改正；拒不改正的，予以关闭，并处二万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f4b7ae0af577_33 := inBand 1000000 5000000
theorem rule_f4b7ae0af577_33 (fen : Nat) :
    check_f4b7ae0af577_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f4b7ae0af577_33 999999, check_f4b7ae0af577_33 1000000, check_f4b7ae0af577_33 5000000, check_f4b7ae0af577_33 5000001) =
    (false, true, true, false) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第三十六条　互联网租赁共享单车运营企业违反本条例第二十七条第一款规定，未及时清理违法停放的共享单车的，由城市管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f4b7ae0af577_36 := inBand 100000 1000000
theorem rule_f4b7ae0af577_36 (fen : Nat) :
    check_f4b7ae0af577_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f4b7ae0af577_36 99999, check_f4b7ae0af577_36 100000, check_f4b7ae0af577_36 1000000, check_f4b7ae0af577_36 1000001) =
    (false, true, true, false) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第四十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f4b7ae0af577_40 := reached 20260501
theorem rule_f4b7ae0af577_40 (d : Nat) (h : check_f4b7ae0af577_40 d) (later : Nat) (le : d ≤ later) :
    check_f4b7ae0af577_40 later := reached_later h le
example : ¬ check_f4b7ae0af577_40 20260430 ∧ check_f4b7ae0af577_40 20260501 := by
  unfold check_f4b7ae0af577_40 reached
  decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第十四条　建筑垃圾运输单位不得有下列行为：
（一）超过运输车辆的核定载重量运输建筑垃圾；
（二）在运输途中丢弃、遗撒建筑垃圾；
（三）法律、法规禁止的其他行为。
禁止行为 · 「建筑垃圾运输单位不得有下列行为：」
-/
def check_307eb7b3cb39_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_307eb7b3cb39_14 (x1 x2 x3 : Bool) :
    check_307eb7b3cb39_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_307eb7b3cb39_14, and_assoc]
example : (check_307eb7b3cb39_14 false false false, check_307eb7b3cb39_14 false false true, check_307eb7b3cb39_14 true false false) =
    (false, true, true) := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第十八条　建筑垃圾消纳场的运营单位不得有下列行为：
（一）消纳建筑垃圾以外的其他垃圾；
（二）擅自闲置、关闭或者拆除消纳场；
（三）法律、法规禁止的其他行为。
禁止行为 · 「建筑垃圾消纳场的运营单位不得有下列行为：」
-/
def check_307eb7b3cb39_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_307eb7b3cb39_18 (x1 x2 x3 : Bool) :
    check_307eb7b3cb39_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_307eb7b3cb39_18, and_assoc]
example : (check_307eb7b3cb39_18 false false false, check_307eb7b3cb39_18 false false true, check_307eb7b3cb39_18 true false false) =
    (false, true, true) := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第二十六条　工程施工单位违反本条例第九条第一款规定，未编制建筑垃圾处理方案报备案的，由城市管理部门责令改正，处十万元以上二十万元以下罚款，并没收违法所得。
工程施工单位违反本条例第九条第二款规定，未及时清运施工过程中产生的建筑垃圾等固体废物，或者未按照规定对施工过程中产生的建筑垃圾等固体废物进行利用或者处置的，由城市管理部门责令改正，处二十万元以上五十万元以下罚款，并没收违法所得。
工程施工单位违反本条例第九条第三款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧工程施工过程中产生的建筑垃圾的，由城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_307eb7b3cb39_26 := inBand 10000000 20000000
theorem rule_307eb7b3cb39_26 (fen : Nat) :
    check_307eb7b3cb39_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_307eb7b3cb39_26 9999999, check_307eb7b3cb39_26 10000000, check_307eb7b3cb39_26 20000000, check_307eb7b3cb39_26 20000001) =
    (false, true, true, false) := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第二十八条　建筑垃圾消纳场的运营单位违反本条例第十八条第一项规定，消纳建筑垃圾以外的其他垃圾的，由城市管理部门责令限期改正，给予警告，处五千元以上一万元以下罚款。
建筑垃圾消纳场的运营单位违反本条例第十八条第二项规定，擅自闲置建筑垃圾消纳场的，由城市管理部门责令停止违法行为，限期改正，处十万元以上二十万元以下罚款；擅自关闭建筑垃圾消纳场的，由城市管理部门责令停止违法行为，限期改正，处二十万元以上五十万元以下罚款；擅自拆除建筑垃圾消纳场的，由城市管理部门责令停止违法行为，限期改正，处五十万元以上一百万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_307eb7b3cb39_28 := inBand 500000 1000000
theorem rule_307eb7b3cb39_28 (fen : Nat) :
    check_307eb7b3cb39_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_307eb7b3cb39_28 499999, check_307eb7b3cb39_28 500000, check_307eb7b3cb39_28 1000000, check_307eb7b3cb39_28 1000001) =
    (false, true, true, false) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文
第二十二条　违反本条例第十一条第一项规定，在装修过程中擅自拆除、变动房屋屋盖、楼盖、支撑、基础等建筑主体或者梁、柱、楼板、承重墙体等承重结构的，由房屋使用安全主管部门或者其他负有监督管理职责的部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十一条第二项规定，在装修过程中擅自超过设计标准或者规范增加楼面荷载的，由房屋使用安全主管部门或者其他负有监督管理职责的部门责令改正，处五百元以上一千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c2db54eb4bf2_22 := inBand 5000000 10000000
theorem rule_c2db54eb4bf2_22 (fen : Nat) :
    check_c2db54eb4bf2_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c2db54eb4bf2_22 4999999, check_c2db54eb4bf2_22 5000000, check_c2db54eb4bf2_22 10000000, check_c2db54eb4bf2_22 10000001) =
    (false, true, true, false) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文
第二十三条　房屋安全鉴定机构违反本条例第十六条第一款规定，出具虚假鉴定报告的，由房屋使用安全主管部门责令改正，处五万元以上十万元以下罚款；造成危害后果的，处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c2db54eb4bf2_23 := inBand 5000000 10000000
theorem rule_c2db54eb4bf2_23 (fen : Nat) :
    check_c2db54eb4bf2_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c2db54eb4bf2_23 4999999, check_c2db54eb4bf2_23 5000000, check_c2db54eb4bf2_23 10000000, check_c2db54eb4bf2_23 10000001) =
    (false, true, true, false) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文
第二十四条　房屋使用安全责任人违反本条例第十八条第一款规定，未按照危险房屋治理通知书提出的治理要求对危险房屋进行分类治理，危及公共安全的，由房屋使用安全主管部门或者其他负有监督管理职责的部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c2db54eb4bf2_24 := inBand 200000 2000000
theorem rule_c2db54eb4bf2_24 (fen : Nat) :
    check_c2db54eb4bf2_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c2db54eb4bf2_24 199999, check_c2db54eb4bf2_24 200000, check_c2db54eb4bf2_24 2000000, check_c2db54eb4bf2_24 2000001) =
    (false, true, true, false) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文
第二十五条　违反本条例第二十条第一款规定，出租危险房屋或者将危险房屋用于生产经营、公益事业及其他涉及公共安全的活动的，由房屋使用安全主管部门或者其他负有监督管理职责的部门责令改正；拒不改正的，责令停产停业整顿，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c2db54eb4bf2_25 := inBand 1000000 5000000
theorem rule_c2db54eb4bf2_25 (fen : Nat) :
    check_c2db54eb4bf2_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c2db54eb4bf2_25 999999, check_c2db54eb4bf2_25 1000000, check_c2db54eb4bf2_25 5000000, check_c2db54eb4bf2_25 5000001) =
    (false, true, true, false) := by decide

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文
第二十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_f9994dfa1545_25 := reached 20240501
theorem rule_f9994dfa1545_25 (d : Nat) (h : check_f9994dfa1545_25 d) (later : Nat) (le : d ≤ later) :
    check_f9994dfa1545_25 later := reached_later h le
example : ¬ check_f9994dfa1545_25 20240430 ∧ check_f9994dfa1545_25 20240501 := by
  unfold check_f9994dfa1545_25 reached
  decide

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文
第二十一条　建设单位违反本条例第十七条第一款规定，有下列行为之一的，由城市管理部门或者其他有关部门责令改正，并按照下列规定处罚：
（一）未组织竣工验收，擅自交付使用的，处工程合同价款百分之二以上百分之四以下罚款；
（二）未将竣工验收报告依法报备的，处二十万元以上五十万元以下罚款。
依照前款规定给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_20a3838f59d5_21 := inBand 20000000 50000000
theorem rule_20a3838f59d5_21 (fen : Nat) :
    check_20a3838f59d5_21 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_20a3838f59d5_21 19999999, check_20a3838f59d5_21 20000000, check_20a3838f59d5_21 50000000, check_20a3838f59d5_21 50000001) =
    (false, true, true, false) := by decide

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文
第二十六条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_20a3838f59d5_26 := reached 20241201
theorem rule_20a3838f59d5_26 (d : Nat) (h : check_20a3838f59d5_26 d) (later : Nat) (le : d ≤ later) :
    check_20a3838f59d5_26 later := reached_later h le
example : ¬ check_20a3838f59d5_26 20241130 ∧ check_20a3838f59d5_26 20241201 := by
  unfold check_20a3838f59d5_26 reached
  decide

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文
第二十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_01d12d6e9bbe_23 := reached 20250101
theorem rule_01d12d6e9bbe_23 (d : Nat) (h : check_01d12d6e9bbe_23 d) (later : Nat) (le : d ≤ later) :
    check_01d12d6e9bbe_23 later := reached_later h le
example : ¬ check_01d12d6e9bbe_23 20241231 ∧ check_01d12d6e9bbe_23 20250101 := by
  unfold check_01d12d6e9bbe_23 reached
  decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第十五条　瓶装燃气经营企业不得有下列行为：
（一）超出经营许可证规定的经营区域从事瓶装燃气经营活动；
（二）向未取得燃气经营许可证的单位或者个人提供用于经营的瓶装燃气；
（三）向不具备安全条件的场所供应瓶装燃气；
（四）充装未经定期检验合格、非法改装、翻新以及报废的气瓶；
（五）擅自为非自有气瓶充装燃气；
（六）将移动式压力容器内的气体直接对气瓶进行倒装或者进行气瓶间相互倒灌；
（七）向气瓶内添加可能对气瓶安全造成危害或者损伤气瓶的物质；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）在不具备安全条件的场所储存瓶装燃气；
（十）配送非本企业瓶装燃气；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「瓶装燃气经营企业不得有下列行为：」
-/
def check_ad0bf28ba75d_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ad0bf28ba75d_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ad0bf28ba75d_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ad0bf28ba75d_15, and_assoc]
example : (check_ad0bf28ba75d_15 false false false false false false false false false false false, check_ad0bf28ba75d_15 false false false false false false false false false false true, check_ad0bf28ba75d_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第十八条　瓶装燃气用户应当遵守安全用气规则和供用气合同约定，不得有下列行为：
（一）安装、使用不符合气源要求的燃气燃烧器具；
（二）在不具备安全条件的场所使用、储存瓶装燃气；
（三）摔、砸、滚动、倒置、加热气瓶，倾倒瓶内残液或者拆修瓶阀等附件；
（四）进行气瓶间相互倒灌；
（五）无正当理由拒绝安全检查，或者拒不整改用气安全隐患；
（六）法律、法规禁止的其他行为。
禁止行为 · 「瓶装燃气用户应当遵守安全用气规则和供用气合同约定，不得有下列行为：」
-/
def check_ad0bf28ba75d_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ad0bf28ba75d_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ad0bf28ba75d_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ad0bf28ba75d_18, and_assoc]
example : (check_ad0bf28ba75d_18 false false false false false false, check_ad0bf28ba75d_18 false false false false false true, check_ad0bf28ba75d_18 true false false false false false) =
    (false, true, true) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第三十一条　从事餐饮服务活动的瓶装燃气用户违反本条例第十九条第三款第一项规定，未安装可燃气体报警装置的，责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿。
前款规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ad0bf28ba75d_31 := inBand 5000000 20000000
theorem rule_ad0bf28ba75d_31 (fen : Nat) :
    check_ad0bf28ba75d_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ad0bf28ba75d_31 4999999, check_ad0bf28ba75d_31 5000000, check_ad0bf28ba75d_31 20000000, check_ad0bf28ba75d_31 20000001) =
    (false, true, true, false) := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第十八条　违反本条例第十条第一款规定，未在指定的地点分类投放生活垃圾的，由城市管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_2488ea1ba969_18 := inBand 5000000 50000000
theorem rule_2488ea1ba969_18 (fen : Nat) :
    check_2488ea1ba969_18 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2488ea1ba969_18 4999999, check_2488ea1ba969_18 5000000, check_2488ea1ba969_18 50000000, check_2488ea1ba969_18 50000001) =
    (false, true, true, false) := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第十九条　生活垃圾分类收集、运输单位违反本条例第十四条规定，有下列情形之一的，由城市管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶：
（一）未使用符合规定的标有生活垃圾类别标志、标识的密闭化运输车辆的；
（二）未按照规定的时间、频次将分类收集的生活垃圾运输至规定的地点的；
（三）将分类投放的生活垃圾混合收集、运输的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2488ea1ba969_19 := inBand 200000 2000000
theorem rule_2488ea1ba969_19 (fen : Nat) :
    check_2488ea1ba969_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2488ea1ba969_19 199999, check_2488ea1ba969_19 200000, check_2488ea1ba969_19 2000000, check_2488ea1ba969_19 2000001) =
    (false, true, true, false) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第十六条　乘客乘用电梯，不得有下列行为：
（一）乘坐明示处于停用或者施工状态的电梯；
（二）乘坐超过核定载重量或者核定载客人数的电梯；
（三）将电动自行车、摩托车、三轮车带入乘客电梯、自动扶梯或者自动人行道；
（四）采用非安全手段开启电梯层门、轿厢门；
（五）用钥匙尖或者其他尖锐物体点击电梯按钮；
（六）在电梯内吸烟、蹦跳、打闹；
（七）在运行的自动扶梯、自动人行道上逆行或者在其出口处滞留；
（八）损坏、拆除电梯部件或者电梯附属设施；
（九）涂改、污损电梯安全标识或者应急救援电话号码；
（十）扰乱电梯乘用秩序、危及电梯运行安全的其他行为。
禁止行为 · 「乘客乘用电梯，不得有下列行为：」
-/
def check_6ff06faa899d_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_6ff06faa899d_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_6ff06faa899d_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_6ff06faa899d_16, and_assoc]
example : (check_6ff06faa899d_16 false false false false false false false false false false, check_6ff06faa899d_16 false false false false false false false false false true, check_6ff06faa899d_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第二十八条　建设单位违反本条例第十一条第一款规定，在本条例实施后新安装的乘客电梯机房内未安装满足电梯安全运行需要的空气调节器的，由负责特种设备安全监管执法的机构责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6ff06faa899d_28 := inBand 1000000 5000000
theorem rule_6ff06faa899d_28 (fen : Nat) :
    check_6ff06faa899d_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6ff06faa899d_28 999999, check_6ff06faa899d_28 1000000, check_6ff06faa899d_28 5000000, check_6ff06faa899d_28 5000001) =
    (false, true, true, false) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第三十一条　电梯维护保养单位违反本条例第十八条第一款第一项至第六项规定的，由负责特种设备安全监管执法的机构责令改正，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6ff06faa899d_31 := inBand 1000000 10000000
theorem rule_6ff06faa899d_31 (fen : Nat) :
    check_6ff06faa899d_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6ff06faa899d_31 999999, check_6ff06faa899d_31 1000000, check_6ff06faa899d_31 10000000, check_6ff06faa899d_31 10000001) =
    (false, true, true, false) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第三十二条　电梯维护保养单位违反本条例第二十二条规定，接到乘客被困电梯报告后，未到达现场实施救援的，由负责特种设备安全监管执法的机构责令改正，处以五万元以上十万元以下罚款；未在规定时间内到达现场实施救援的，由负责特种设备安全监管执法的机构责令改正，处以一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ff06faa899d_32 := inBand 5000000 10000000
theorem rule_6ff06faa899d_32 (fen : Nat) :
    check_6ff06faa899d_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ff06faa899d_32 4999999, check_6ff06faa899d_32 5000000, check_6ff06faa899d_32 10000000, check_6ff06faa899d_32 10000001) =
    (false, true, true, false) := by decide

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文
第三十三条　芜湖铁画生产、经营活动中禁止下列行为：
（一）侵犯芜湖铁画相关权利人的知识产权；
（二）侵害芜湖铁画经营者权益的不正当竞争行为；
（三）妨害芜湖铁画创新与发展的其他行为。
禁止行为 · 「芜湖铁画生产、经营活动中禁止下列行为：」
-/
def check_6c5f913967a1_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6c5f913967a1_33 (x1 x2 x3 : Bool) :
    check_6c5f913967a1_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6c5f913967a1_33, and_assoc]
example : (check_6c5f913967a1_33 false false false, check_6c5f913967a1_33 false false true, check_6c5f913967a1_33 true false false) =
    (false, true, true) := by decide

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文
第四十条　本条例自2017年1月1日起施行。
施行日 · 「本条例自2017年1月1日起施行。」
-/
def check_6c5f913967a1_40 := reached 20170101
theorem rule_6c5f913967a1_40 (d : Nat) (h : check_6c5f913967a1_40 d) (later : Nat) (le : d ≤ later) :
    check_6c5f913967a1_40 later := reached_later h le
example : ¬ check_6c5f913967a1_40 20161231 ∧ check_6c5f913967a1_40 20170101 := by
  unfold check_6c5f913967a1_40 reached
  decide

end LocalLaw.Supplement
