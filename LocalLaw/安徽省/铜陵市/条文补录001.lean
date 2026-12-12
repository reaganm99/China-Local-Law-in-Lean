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

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《铜陵日报》上全文公布，并在《铜陵市人民代表大会常务委员会公报》上全文刊登。
在《铜陵市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_18a350655311_25 := remaining .day 20
theorem rule_18a350655311_25 (used : Nat) :
    (∃ r : Int, check_18a350655311_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_18a350655311_25 .day 19, check_18a350655311_25 .day 20, check_18a350655311_25 .day 21, check_18a350655311_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文
第三十二条　本规定自2016年7月1日起施行。
施行日 · 「本规定自2016年7月1日起施行。」
-/
def check_18a350655311_32 := reached 20160701
theorem rule_18a350655311_32 (d : Nat) (h : check_18a350655311_32 d) (later : Nat) (le : d ≤ later) :
    check_18a350655311_32 later := reached_later h le
example : ¬ check_18a350655311_32 20160630 ∧ check_18a350655311_32 20160701 := by
  unfold check_18a350655311_32 reached
  decide

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文
第二十五条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_6de6d2071930_25 := reached 20230701
theorem rule_6de6d2071930_25 (d : Nat) (h : check_6de6d2071930_25 d) (later : Nat) (le : d ≤ later) :
    check_6de6d2071930_25 later := reached_later h le
example : ¬ check_6de6d2071930_25 20230630 ∧ check_6de6d2071930_25 20230701 := by
  unfold check_6de6d2071930_25 reached
  decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第十六条　住宅电梯使用单位应当遵守下列规定：
（一）按照规定建立安全管理制度和安全技术档案；
（二）应当委托电梯制造单位或者委托取得相应资质的单位实施维护保养；
（三）按照规定设置住宅电梯安全管理机构或者配备取得相应资格的电梯安全管理人员。同一住宅电梯使用单位管理的住宅电梯分布在不同区域的，应当按区域分别配备电梯安全管理人员；
（四）住宅电梯使用单位的电梯安全管理人员负责住宅电梯运行的日常巡查，记录日常使用状况，发现故障或者安全隐患的，应当立即处理，情况紧急时，可以作出停止使用决定，立即报告本单位负责人；并负责对住宅电梯维护保养记录签字确认；
（五）非电梯故障等安全原因，不得擅自停用住宅电梯或者限制业主乘用电梯；
（六）住宅电梯停用的，电梯使用单位应当在显著位置设置停用标识，切断电梯主电源，落实必要的防护措施，并将电梯停用的原因、期限和相关处理措施进行公示；
（七）对住宅电梯轿厢进行内部装修，应当符合电梯安全技术规范及相关标准的要求，不得影响住宅电梯的性能；
（八）住宅电梯使用单位发生变更的，新的住宅电梯使用单位应当自变更之日起三十日内到特种设备安全监督管理部门办理变更登记；
（九）维护保养单位发生变更的，住宅电梯使用单位应当自维护保养单位变更之日起十五日内更换电梯内维护保养单位相关标志；
（十）法律、法规、安全技术规范的其他规定。
日数余量 · 「自变更之日起三十日内」
-/
def check_4863eca0bb04_16 := remaining .day 30
theorem rule_4863eca0bb04_16 (used : Nat) :
    (∃ r : Int, check_4863eca0bb04_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4863eca0bb04_16 .day 29, check_4863eca0bb04_16 .day 30, check_4863eca0bb04_16 .day 31, check_4863eca0bb04_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第十七条　住宅电梯的拆除应当由取得相应资质的电梯制造、安装、改造或者修理单位进行，并在拆除后三十日内向特种设备安全监督管理部门办理注销登记手续。
日数余量 · 「三十日内」
-/
def check_4863eca0bb04_17 := remaining .day 30
theorem rule_4863eca0bb04_17 (used : Nat) :
    (∃ r : Int, check_4863eca0bb04_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4863eca0bb04_17 .day 29, check_4863eca0bb04_17 .day 30, check_4863eca0bb04_17 .day 31, check_4863eca0bb04_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第二十九条　违反本条例第九条第一款规定，建设单位采购电梯不符合建设工程设计单位设计要求的，由特种设备安全监督管理部门责令限期改正；造成损失的，依法承担赔偿责任。
违反本条例第九条第二款规定，未按要求在电梯机房内安装空气调节器的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4863eca0bb04_29 := inBand 1000000 5000000
theorem rule_4863eca0bb04_29 (fen : Nat) :
    check_4863eca0bb04_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4863eca0bb04_29 999999, check_4863eca0bb04_29 1000000, check_4863eca0bb04_29 5000000, check_4863eca0bb04_29 5000001) =
    (false, true, true, false) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第三十条　住宅电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）违反本条例第十六条第一项规定，未建立安全技术档案或者安全技术档案不符合规定要求的；
（二）违反本条例第十六条第五项规定，非电梯故障等安全原因，擅自停用住宅电梯的；
（三）违反本条例第十六条第八项规定，住宅电梯使用单位发生变更，新的住宅电梯使用单位未按规定办理变更登记的；
（四）违反本条例第十六条第九项规定，维护保养单位发生变更，未按规定更换电梯内新的维护保养单位相关标志的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4863eca0bb04_30 := inBand 1000000 3000000
theorem rule_4863eca0bb04_30 (fen : Nat) :
    check_4863eca0bb04_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4863eca0bb04_30 999999, check_4863eca0bb04_30 1000000, check_4863eca0bb04_30 3000000, check_4863eca0bb04_30 3000001) =
    (false, true, true, false) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第三十一条　住宅电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款：
（一）违反本条例第十六条第二项规定，未将住宅电梯的维护保养委托给电梯制造单位或者委托取得相应资质的单位实施的；
（二）违反本条例第十六条第三项规定，未按要求设置安全管理机构或者配备安全管理人员的；
（三）违反本条例第十六条第四项规定，未对住宅电梯进行日常巡查，记录使用状况，发现故障或者安全隐患，不采取措施、不报告本单位负责人，对住宅电梯维护保养工作未进行签字确认的；
（四）违反本条例第十六条第六项规定，停用住宅电梯未按规定设置停用标志、未切断电梯主电源、采取防护措施和公示的；
（五）违反本条例第十六条第七项规定，对住宅电梯轿厢进行内部装修不符合安全技术规范及相关标准要求，影响住宅电梯性能的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_4863eca0bb04_31 := inBand 2000000 5000000
theorem rule_4863eca0bb04_31 (fen : Nat) :
    check_4863eca0bb04_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4863eca0bb04_31 1999999, check_4863eca0bb04_31 2000000, check_4863eca0bb04_31 5000000, check_4863eca0bb04_31 5000001) =
    (false, true, true, false) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第三十二条　违反本条例第十一条第一款规定，电梯安装、改造、修理单位转委托或者变相转委托电梯安装、改造、修理业务的，由特种设备安全管理部门责令改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
违反本条例第二十条第五项规定，维护保养单位转包、分包或者变相转包、分包维护保养业务的，由特种设备安全管理部门责令改正，处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4863eca0bb04_32 := inBand 2000000 10000000
theorem rule_4863eca0bb04_32 (fen : Nat) :
    check_4863eca0bb04_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4863eca0bb04_32 1999999, check_4863eca0bb04_32 2000000, check_4863eca0bb04_32 10000000, check_4863eca0bb04_32 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文
第三十三条　维护保养单位有下列情形之一的，由特种设备安全监督管理部门责令改正，处二万元以上五万元以下罚款：
（一）违反本条例第二十条第二项规定，维护保养现场具有相应资格的作业人员少于一人的；
（二）违反本条例第二十条第三项规定，未按要求维护保养和建立维护保养记录并主动送签的；
（三）违反本条例第二十条第四项规定，发现事故隐患未书面通知使用单位暂停使用电梯或者发现严重事故隐患未向特种设备安全监督管理部门报告的；
（四）违反本条例第二十条第六项规定，未在规定时间内抵达现场实施救援的。
任一情形 · 「维护保养单位有下列情形之一的，由特种设备安全监督管理部门责令改正，处二万元以上五万元以下罚款：」
-/
def check_4863eca0bb04_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4863eca0bb04_33 (x1 x2 x3 x4 : Bool) :
    check_4863eca0bb04_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4863eca0bb04_33, and_assoc]
example : (check_4863eca0bb04_33 false false false false, check_4863eca0bb04_33 false false false true, check_4863eca0bb04_33 true false false false) =
    (false, true, true) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第十一条　本市实行养犬登记和年检制度。养犬人取得犬只免疫证明后十日内，应当携带犬只到公安机关指定地点办理养犬登记。
本条例实施前已经饲养的犬只，养犬人应当持犬只免疫证明，在本条例实施后三十日内到公安机关指定地点办理养犬登记。
公安机关应当利用在线政务服务平台为办理养犬登记、年检、变更、注销等手续提供便利。
日数余量 · 「三十日内」
-/
def check_50f446337642_11 := remaining .day 30
theorem rule_50f446337642_11 (used : Nat) :
    (∃ r : Int, check_50f446337642_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_50f446337642_11 .day 29, check_50f446337642_11 .day 30, check_50f446337642_11 .day 31, check_50f446337642_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第十三条　重点管理区不得饲养禁养犬。
禁养犬的品种目录，由农业农村部门会同公安机关根据国家有关规定和实际情况确定，并在本条例公布之日起三十日内向社会公布。
本条例实施前在重点管理区已经饲养的禁养犬，养犬人应当在本条例实施之日起六十日内合理处置。
日数余量 · 「三十日内」
-/
def check_50f446337642_13 := remaining .day 30
theorem rule_50f446337642_13 (used : Nat) :
    (∃ r : Int, check_50f446337642_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_50f446337642_13 .day 29, check_50f446337642_13 .day 30, check_50f446337642_13 .day 31, check_50f446337642_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第十六条　养犬登记证、犬牌、电子标识损毁或者遗失的，养犬人应当在十五日内申请补发、补植。
日数余量 · 「十五日内」
-/
def check_50f446337642_16 := remaining .day 15
theorem rule_50f446337642_16 (used : Nat) :
    (∃ r : Int, check_50f446337642_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_50f446337642_16 .day 14, check_50f446337642_16 .day 15, check_50f446337642_16 .day 16, check_50f446337642_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第二十九条　违反本条例第十条第一款规定，养犬人对饲养的犬只未按照规定进行狂犬病免疫接种的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_50f446337642_29 := inBand 100000 500000
theorem rule_50f446337642_29 (fen : Nat) :
    check_50f446337642_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_50f446337642_29 99999, check_50f446337642_29 100000, check_50f446337642_29 500000, check_50f446337642_29 500001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十条　违反本条例第十一条规定，养犬人未按照规定办理养犬登记的，由公安机关责令养犬人在十日内补办登记；逾期未补办的，对个人处五百元以上一千元以下罚款，对单位处三千元以上五千元以下罚款。
违反本条例第十五条第一款、第三款、第四款规定，养犬人未按照规定办理养犬登记年检、变更、注销登记的，由公安机关责令养犬人在十日内改正；逾期未改正的，对个人处一百元以上三百元以下罚款，对单位处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_50f446337642_30 := inBand 50000 100000
theorem rule_50f446337642_30 (fen : Nat) :
    check_50f446337642_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_50f446337642_30 49999, check_50f446337642_30 50000, check_50f446337642_30 100000, check_50f446337642_30 100001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十一条　违反本条例第十三条第一款规定，养犬人在重点管理区内饲养禁养犬的，由公安机关责令养犬人在十日内依法处置；逾期不处置的，没收犬只，并处每只一千元以上三千元以下罚款。
违反本条例第二十二条第二款规定，养犬人违规携带禁养犬进入重点管理区的，由公安机关责令改正，拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_50f446337642_31 := inBand 100000 300000
theorem rule_50f446337642_31 (fen : Nat) :
    check_50f446337642_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_50f446337642_31 99999, check_50f446337642_31 100000, check_50f446337642_31 300000, check_50f446337642_31 300001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十二条　违反本条例第十八条第一款规定，养犬人占用物业共用部位和共用设施饲养犬只的，由城市管理行政执法部门责令改正、恢复原状，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_50f446337642_32 := inBand 10000 50000
theorem rule_50f446337642_32 (fen : Nat) :
    check_50f446337642_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_50f446337642_32 9999, check_50f446337642_32 10000, check_50f446337642_32 50000, check_50f446337642_32 50001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十三条　违反本条例规定，遗弃、虐待犬只造成不良社会影响的，由公安机关责令改正；拒不改正的，对个人处一千元以上二千元以下罚款，对单位处二千元以上五千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_50f446337642_33 := inBand 100000 200000
theorem rule_50f446337642_33 (fen : Nat) :
    check_50f446337642_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_50f446337642_33 99999, check_50f446337642_33 100000, check_50f446337642_33 200000, check_50f446337642_33 200001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十四条　违反本条例第十九条第一项规定，养犬人携带犬只外出未佩戴犬牌或者未用犬绳牵引的，由公安机关责令改正，拒不改正的，处五十元以上一百元以下罚款。
违反本条例第十九条第五项规定，重点管理区内养犬人未即时清除犬只粪便，影响环境卫生的，由城市管理行政执法部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_50f446337642_34 := inBand 5000 10000
theorem rule_50f446337642_34 (fen : Nat) :
    check_50f446337642_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_50f446337642_34 4999, check_50f446337642_34 5000, check_50f446337642_34 10000, check_50f446337642_34 10001) =
    (false, true, true, false) := by decide

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文
第三十九条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_50f446337642_39 := reached 20230301
theorem rule_50f446337642_39 (d : Nat) (h : check_50f446337642_39 d) (later : Nat) (le : d ≤ later) :
    check_50f446337642_39 later := reached_later h le
example : ¬ check_50f446337642_39 20230228 ∧ check_50f446337642_39 20230301 := by
  unfold check_50f446337642_39 reached
  decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第十八条　禁止下列扰乱城市公共汽车客运运营秩序的行为：
（一）携带危及他人人身安全或者引起心理不适的宠物乘车；
（二）在车厢内吸烟、饮酒、吃食、随地吐痰、乞讨、乱扔废弃物，向车外抛撒废弃物，从事营销活动；
（三）不听劝阻，恶意争吵，影响车辆正常运营；
（四）将身体任何部位及物品伸出公共汽车车外；
（五）非法拦截或者强登、扒乘公共汽车；
（六）社会车辆在公共汽车站点及距离站点三十米以内的路段内停靠；
（七）其他影响城市公共汽车客运运营秩序的行为。
禁止行为 · 「禁止下列扰乱城市公共汽车客运运营秩序的行为：」
-/
def check_aac4e6e41bc1_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_aac4e6e41bc1_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_aac4e6e41bc1_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_aac4e6e41bc1_18, and_assoc]
example : (check_aac4e6e41bc1_18 false false false false false false false, check_aac4e6e41bc1_18 false false false false false false true, check_aac4e6e41bc1_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第十九条　禁止下列影响车辆正常运营，危害公共安全的行为：
（一）擅自驾驶公共汽车，抢夺方向盘、变速杆等操纵装置，殴打、拉拽、辱骂城市公共汽车客运司乘人员；
（二）携带管制刀具或者易爆性、易燃性、放射性、毒害性、腐蚀性以及其它容易危及乘客和车辆设施的物品乘车；
（三）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（四）其他影响车辆正常运营，危害公共安全的行为。
禁止行为 · 「禁止下列影响车辆正常运营，危害公共安全的行为：」
-/
def check_aac4e6e41bc1_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aac4e6e41bc1_19 (x1 x2 x3 x4 : Bool) :
    check_aac4e6e41bc1_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aac4e6e41bc1_19, and_assoc]
example : (check_aac4e6e41bc1_19 false false false false, check_aac4e6e41bc1_19 false false false true, check_aac4e6e41bc1_19 true false false false) =
    (false, true, true) := by decide

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文
第二十六条　本规定自2024年12月1日起施行。
施行日 · 「本规定自2024年12月1日起施行。」
-/
def check_aac4e6e41bc1_26 := reached 20241201
theorem rule_aac4e6e41bc1_26 (d : Nat) (h : check_aac4e6e41bc1_26 d) (later : Nat) (le : d ≤ later) :
    check_aac4e6e41bc1_26 later := reached_later h le
example : ¬ check_aac4e6e41bc1_26 20241130 ∧ check_aac4e6e41bc1_26 20241201 := by
  unfold check_aac4e6e41bc1_26 reached
  decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第十八条　禁止下列危及城市生活污水排放设施安全的行为：
（一）损毁、盗窃城市生活污水排放设施；
（二）穿凿、堵塞城市生活污水排放设施；
（三）向城市生活污水排放设施排放或者倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（四）向城市生活污水排放设施排放和倾倒垃圾、渣土、施工泥浆、油脂、污泥等易堵塞物；
（五）建设占压城市生活污水排放设施的建筑物、构筑物或者其他设施；
（六）向城市生活污水排放设施排放有害气体和烹饪油烟；
（七）擅自向城市生活污水排放设施加压排放污水；
（八）法律、法规规定的其他危及城市生活污水排放设施安全的行为。
禁止行为 · 「禁止下列危及城市生活污水排放设施安全的行为：」
-/
def check_0ab94f3eed60_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0ab94f3eed60_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0ab94f3eed60_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0ab94f3eed60_18, and_assoc]
example : (check_0ab94f3eed60_18 false false false false false false false false, check_0ab94f3eed60_18 false false false false false false false true, check_0ab94f3eed60_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第十九条　违反本条例第五条规定，在雨水、污水分流地区，排水户将生活污水通过穿凿、设置管道等方式排入雨水管网的，由城市生活污水排放主管部门责令改正、给予警告，逾期不改正或者造成严重后果的，由城市管理行政执法部门对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；建设单位、施工单位将雨水管网、污水管网相互混接的，由城市生活污水排放主管部门责令改正，由城市管理行政执法部门处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0ab94f3eed60_19 := inBand 10000000 20000000
theorem rule_0ab94f3eed60_19 (fen : Nat) :
    check_0ab94f3eed60_19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0ab94f3eed60_19 9999999, check_0ab94f3eed60_19 10000000, check_0ab94f3eed60_19 20000000, check_0ab94f3eed60_19 20000001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十二条　违反本条例第九条第二款规定，排水户未按照排水许可证的要求，向城市生活污水排放设施排放生活污水的，由城市生活污水排放主管部门责令停止违法行为，限期改正，城市管理行政执法部门可以处五万元以下罚款；造成严重后果的，由城市管理行政执法部门吊销排水许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_0ab94f3eed60_22 := inBand 5000000 50000000
theorem rule_0ab94f3eed60_22 (fen : Nat) :
    check_0ab94f3eed60_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0ab94f3eed60_22 4999999, check_0ab94f3eed60_22 5000000, check_0ab94f3eed60_22 50000000, check_0ab94f3eed60_22 50000001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十四条　违反本条例第十六条规定，由产权人管理的城市生活污水排放设施的维护运营单位有下列情形之一的，由城市生活污水排放主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，由城市管理行政执法部门处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按照国家有关规定履行日常巡查、维修和养护责任，保障设施安全运行的；
（二）未定期清淤，导致管道堵塞、污水漫溢，造成恶劣影响的；
（三）未及时采取防护措施、组织事故抢修的；
（四）因巡查、维护不到位，导致窨井盖丢失、损毁，造成人员伤亡和财产损失的；
（五）法律、法规规定的其他情形。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0ab94f3eed60_24 := inBand 10000000 50000000
theorem rule_0ab94f3eed60_24 (fen : Nat) :
    check_0ab94f3eed60_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0ab94f3eed60_24 9999999, check_0ab94f3eed60_24 10000000, check_0ab94f3eed60_24 50000000, check_0ab94f3eed60_24 50000001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十五条　违反本条例第十八条规定，从事危及城市生活污水排放设施安全的活动的，由城市生活污水排放主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，由城市管理行政执法部门对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_0ab94f3eed60_25 := inBand 10000000 30000000
theorem rule_0ab94f3eed60_25 (fen : Nat) :
    check_0ab94f3eed60_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_0ab94f3eed60_25 9999999, check_0ab94f3eed60_25 10000000, check_0ab94f3eed60_25 30000000, check_0ab94f3eed60_25 30000001) =
    (false, true, true, false) := by decide

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文
第二十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0ab94f3eed60_29 := reached 20240301
theorem rule_0ab94f3eed60_29 (d : Nat) (h : check_0ab94f3eed60_29 d) (later : Nat) (le : d ≤ later) :
    check_0ab94f3eed60_29 later := reached_later h le
example : ¬ check_0ab94f3eed60_29 20240229 ∧ check_0ab94f3eed60_29 20240301 := by
  unfold check_0ab94f3eed60_29 reached
  decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文
第二十八条　禁止下列损坏城市绿化及设施的行为：
（一）钉栓刻划树木、攀折偷盗花木、损毁草坪；
（二）损坏花坛、座椅、栏杆、园灯、雕塑小品、园路铺装、水电等绿化设施；
（三）围圈树木或者晾晒衣物、悬挂标牌；
（四）在绿地内拦河截溪、挖沙、取土、采石、筑坟、排污；
（五）在绿地内焚烧物品、堆放物料或者倾倒废弃物；
（六）在绿地内饲养家畜家禽、捕猎、耕种；
（七）擅自在绿地内设摊经营、设置广告设施；
（八）擅自在绿地内搭棚建房或者停放车辆；
（九）其他损害城市绿化及设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及设施的行为：」
-/
def check_118ab32d3244_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_118ab32d3244_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_118ab32d3244_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_118ab32d3244_28, and_assoc]
example : (check_118ab32d3244_28 false false false false false false false false false, check_118ab32d3244_28 false false false false false false false false true, check_118ab32d3244_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文
第二十四条　禁止下列破坏或者危害工业遗产的行为：
（一）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀登等；
（三）违规倾倒、堆放垃圾或者排放污水；
（四）违规取土、打井、挖建沟渠池塘、深翻土地等改变地形地貌的行为；
（五）其他有损于工业遗产保护的行为。
禁止行为 · 「禁止下列破坏或者危害工业遗产的行为：」
-/
def check_6215f8bd69db_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6215f8bd69db_24 (x1 x2 x3 x4 x5 : Bool) :
    check_6215f8bd69db_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6215f8bd69db_24, and_assoc]
example : (check_6215f8bd69db_24 false false false false false, check_6215f8bd69db_24 false false false false true, check_6215f8bd69db_24 true false false false false) =
    (false, true, true) := by decide

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文
第三十条　违反本条例规定，有下列情形之一的，由文物行政主管部门责令改正，造成严重后果的，处五万元以上二十万元以下的罚款：
（一）擅自在工业遗产保护单位保护范围内实施建设工程的；
（二）在工业遗产保护单位的建设控制地带实施建设工程，其建设工程设计方案未经城乡规划行政主管部门批准，对工业遗产保护单位的历史风貌造成破坏的；
（三）擅自迁移或者拆除工业遗产的；
（四）擅自修缮、改造工业遗产，不符合工业遗产保护要求的。
任一情形 · 「违反本条例规定，有下列情形之一的，由文物行政主管部门责令改正，造成严重后果的，处五万元以上二十万元以下的罚款：」
-/
def check_6215f8bd69db_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6215f8bd69db_30 (x1 x2 x3 x4 : Bool) :
    check_6215f8bd69db_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6215f8bd69db_30, and_assoc]
example : (check_6215f8bd69db_30 false false false false, check_6215f8bd69db_30 false false false true, check_6215f8bd69db_30 true false false false) =
    (false, true, true) := by decide

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文
第三十二条　违反本办法第十条、第二十条规定，物料贮存过程中未采取扬尘污染防治措施的，由县级以上人民政府生态环境等主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_94eb813a40e6_32 := inBand 2000000 10000000
theorem rule_94eb813a40e6_32 (fen : Nat) :
    check_94eb813a40e6_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_94eb813a40e6_32 1999999, check_94eb813a40e6_32 2000000, check_94eb813a40e6_32 10000000, check_94eb813a40e6_32 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文
第三十四条　违反本办法第十条、第二十四条规定，非煤矿山企业未采取扬尘污染防治措施的，由县级以上人民政府经济和信息化部门责令限期改正，处二万元以上十万元以下罚款；逾期未改正或者经改正仍达不到要求的，责令停产整顿。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_94eb813a40e6_34 := inBand 2000000 10000000
theorem rule_94eb813a40e6_34 (fen : Nat) :
    check_94eb813a40e6_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_94eb813a40e6_34 1999999, check_94eb813a40e6_34 2000000, check_94eb813a40e6_34 10000000, check_94eb813a40e6_34 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文
第二十二条　单位和个人具有下列情形之一的，由有关部门按照规定予以表彰奖励：
（一）见义勇为或者紧急救助中做出突出贡献的；
（二）做出显著成绩和贡献的无偿献血者和造血干细胞、人体（遗体）组织及器官捐献者；
（三）慈善公益活动中表现突出的；
（四）在志愿服务事业发展中作出突出贡献的；
（五）其他应当予以表彰、奖励的情形。
任一情形 · 「单位和个人具有下列情形之一的，由有关部门按照规定予以表彰奖励：」
-/
def check_96e99a09e514_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_96e99a09e514_22 (x1 x2 x3 x4 x5 : Bool) :
    check_96e99a09e514_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_96e99a09e514_22, and_assoc]
example : (check_96e99a09e514_22 false false false false false, check_96e99a09e514_22 false false false false true, check_96e99a09e514_22 true false false false false) =
    (false, true, true) := by decide

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文
第三十四条　违反本条例第九条第五项规定，在建筑物、构筑物以及树木、户外设施上涂写、刻画或者未经批准悬挂、张贴宣传品的，由城管执法部门责令纠正违法行为、采取补救措施，给予警告，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_96e99a09e514_34 := inBand 10000 50000
theorem rule_96e99a09e514_34 (fen : Nat) :
    check_96e99a09e514_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_96e99a09e514_34 9999, check_96e99a09e514_34 10000, check_96e99a09e514_34 50000, check_96e99a09e514_34 50001) =
    (false, true, true, false) := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文
第十三条　业主表决通过后，申请人应当通过乡镇人民政府、区政府派出机构、社区公共服务中心向县、区住房和城乡建设部门提出加装电梯申请，由县、区住房和城乡建设部门在收到申请之日起十个工作日内，组织消防救援、城管、相关公用企事业单位等进行现场踏勘，按照有关技术标准提出可行性意见。
工作日数余量 · 「十个工作日内」
-/
def check_39a349172ede_13 := remaining .workday 10
theorem rule_39a349172ede_13 (used : Nat) :
    (∃ r : Int, check_39a349172ede_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_39a349172ede_13 .workday 9, check_39a349172ede_13 .workday 10, check_39a349172ede_13 .workday 11, check_39a349172ede_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文
第二十四条　业主是加装电梯的所有权人，电梯交付后，业主应当明确使用单位。委托物业服务企业或者其他管理人管理电梯的，受托方为使用单位；未委托他人管理的，共有人应当约定电梯管理的实际负责人，承担具体管理工作。
电梯使用单位应当在电梯投入使用前或者使用后三十日内，向市场监督管理部门办理使用登记，取得使用登记证书。
加装后的电梯使用、维护保养应当按照《铜陵市住宅电梯安全管理条例》的相关规定执行。
日数余量 · 「三十日内」
-/
def check_39a349172ede_24 := remaining .day 30
theorem rule_39a349172ede_24 (used : Nat) :
    (∃ r : Int, check_39a349172ede_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_39a349172ede_24 .day 29, check_39a349172ede_24 .day 30, check_39a349172ede_24 .day 31, check_39a349172ede_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_39a349172ede_29 := reached 20250501
theorem rule_39a349172ede_29 (d : Nat) (h : check_39a349172ede_29 d) (later : Nat) (le : d ≤ later) :
    check_39a349172ede_29 later := reached_later h le
example : ¬ check_39a349172ede_29 20250430 ∧ check_39a349172ede_29 20250501 := by
  unfold check_39a349172ede_29 reached
  decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第九条　在本市使用的非道路移动机械，应当在新购置或者转入之日起三十日内按照国家有关规定，向所在地生态环境主管部门进行编码登记。本条例实施前，未登记的在用非道路移动机械由生态环境主管部门摸底调查和补办登记。
生态环境主管部门对完成信息登记的非道路移动机械按照统一编码规则发放环保标牌。
生态环境主管部门应当会同市场监管部门引导非道路移动机械销售单位提供销售端编码登记服务。
日数余量 · 「三十日内」
-/
def check_d9ed3b481b33_9 := remaining .day 30
theorem rule_d9ed3b481b33_9 (used : Nat) :
    (∃ r : Int, check_d9ed3b481b33_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9ed3b481b33_9 .day 29, check_d9ed3b481b33_9 .day 30, check_d9ed3b481b33_9 .day 31, check_d9ed3b481b33_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第二十一条　违反本条例第九条第一款规定，非道路移动机械未按规定进行编码登记的，由生态环境主管部门责令改正；逾期未改正的，处每台非道路移动机械二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d9ed3b481b33_21 := inBand 20000 50000
theorem rule_d9ed3b481b33_21 (fen : Nat) :
    check_d9ed3b481b33_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d9ed3b481b33_21 19999, check_d9ed3b481b33_21 20000, check_d9ed3b481b33_21 50000, check_d9ed3b481b33_21 50001) =
    (false, true, true, false) := by decide

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文
第二十六条　违反本条例第二十条第一款第（一）项至第（五）项规定，排放检验机构弄虚作假、出具虚假排放检验报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事上述业务，报经有批准权的人民政府批准，责令停业、关闭。对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事机动车、非道路移动机械排放检测相关业务；情节严重的，十年内禁止从事机动车、非道路移动机械排放检测相关业务。
机动车、非道路移动机械所有人、维修单位以弄虚作假等方式通过排放检验的，由生态环境主管部门责令改正，对所有人处每辆五千元罚款，对维修单位处每辆五千元罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d9ed3b481b33_26 := inBand 10000000 50000000
theorem rule_d9ed3b481b33_26 (fen : Nat) :
    check_d9ed3b481b33_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d9ed3b481b33_26 9999999, check_d9ed3b481b33_26 10000000, check_d9ed3b481b33_26 50000000, check_d9ed3b481b33_26 50000001) =
    (false, true, true, false) := by decide

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文
第十五条　违反本规定第八条第一款规定的，由应急管理部门没收非法储存的烟花爆竹及违法所得，处两万元以上十万元以下罚款。
对批发企业违反本规定第八条第二款规定的，由应急管理部门责令其限期改正，处五千元以上三万元以下罚款。
对零售经营者违反本规定第八条第二款、第三款规定的，由应急管理部门责令其限期改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_349555d1f05d_15 := inBand 2000000 10000000
theorem rule_349555d1f05d_15 (fen : Nat) :
    check_349555d1f05d_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_349555d1f05d_15 1999999, check_349555d1f05d_15 2000000, check_349555d1f05d_15 10000000, check_349555d1f05d_15 10000001) =
    (false, true, true, false) := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第四十一条　生活垃圾分类收集、运输单位不遵守相关规定的，由市容环境卫生主管部门按照下列规定处罚：
（一）违反第二十六条第二项规定，未按照环境卫生作业标准和作业规范，在规定的时间内收集、运输生活垃圾的，责令立即改正；拒不改正的，处以五千元以上三万元以下的罚款。
（二）违反第二十六条第三项规定，未实行密闭运输的，由市容环境卫生主管部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。在运输途中，丢弃、遗撒生活垃圾的，由市容环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治。
（三）违反第二十六条第四项规定，未及时复位收集设施，清理作业场地，保持收集设施、运输车辆和周边环境干净整洁的，责令立即改正；拒不改正的，处以五千元以上三万元以下的罚款。
（四）违反第二十六条第七项规定，未经批准擅自停业、歇业的，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
（五）违反第二十七条规定，混合收集、运输生活垃圾的，责令立即改正；拒不改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_31ab88d00845_41 := inBand 500000 2000000
theorem rule_31ab88d00845_41 (fen : Nat) :
    check_31ab88d00845_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_31ab88d00845_41 499999, check_31ab88d00845_41 500000, check_31ab88d00845_41 2000000, check_31ab88d00845_41 2000001) =
    (false, true, true, false) := by decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文
第四十二条　生活垃圾分类处置单位不遵守相关规定的，由市容环境卫生主管部门按照下列规定处罚：
（一）违反第三十二条第一项规定，未按照国家有关规定和技术标准处置生活垃圾的，责令限期改正；逾期不改正的，处以三万元以上十万元以下的罚款。
（二）违反第三十二条第二项规定，未按照要求配备城市生活垃圾处置设施，保证设施、设备运行良好的，责令限期改正；逾期不改正的，处以三万元以上十万元以下的罚款。
（三）违反第三十二条第六项规定，未经批准擅自停业、歇业的，由市容环境卫生主管部门责令限期改正，处十万元以上一百万元以下的罚款，并没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_31ab88d00845_42 := inBand 10000000 100000000
theorem rule_31ab88d00845_42 (fen : Nat) :
    check_31ab88d00845_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_31ab88d00845_42 9999999, check_31ab88d00845_42 10000000, check_31ab88d00845_42 100000000, check_31ab88d00845_42 100000001) =
    (false, true, true, false) := by decide

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_474061609a1e_23 := reached 20260101
theorem rule_474061609a1e_23 (d : Nat) (h : check_474061609a1e_23 d) (later : Nat) (le : d ≤ later) :
    check_474061609a1e_23 later := reached_later h le
example : ¬ check_474061609a1e_23 20251231 ∧ check_474061609a1e_23 20260101 := by
  unfold check_474061609a1e_23 reached
  decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第十七条　违反本条例第六条规定，不具备条件，擅自从事餐厨垃圾经营性收集、运输、处置活动的，由城市管理部门责令停止违法行为，对单位处三万元罚款，对个人处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0a50ec50996c_17 := inBand 100000 300000
theorem rule_0a50ec50996c_17 (fen : Nat) :
    check_0a50ec50996c_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0a50ec50996c_17 99999, check_0a50ec50996c_17 100000, check_0a50ec50996c_17 300000, check_0a50ec50996c_17 300001) =
    (false, true, true, false) := by decide

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文
第二十一条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_0a50ec50996c_21 := reached 20250201
theorem rule_0a50ec50996c_21 (d : Nat) (h : check_0a50ec50996c_21 d) (later : Nat) (le : d ≤ later) :
    check_0a50ec50996c_21 later := reached_later h le
example : ¬ check_0a50ec50996c_21 20250131 ∧ check_0a50ec50996c_21 20250201 := by
  unfold check_0a50ec50996c_21 reached
  decide

end LocalLaw.Supplement
