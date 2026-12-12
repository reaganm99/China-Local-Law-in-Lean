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

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_27540e950a77_39 := reached 20240101
theorem rule_27540e950a77_39 (d : Nat) (h : check_27540e950a77_39 d) (later : Nat) (le : d ≤ later) :
    check_27540e950a77_39 later := reached_later h le
example : ¬ check_27540e950a77_39 20231231 ∧ check_27540e950a77_39 20240101 := by
  unfold check_27540e950a77_39 reached
  decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第三十八条　违反本条例第三十条第一项、第二项、第三项规定的，由公安机关责令改正；拒不改正的，处五百元罚款。
违反本条例第三十条第四项规定，擅自利用公共场地收取停车费用的，由公安机关责令停止违法行为，没收违法所得；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第三十条第五项规定，违规占用无障碍停车泊位、新能源专用停车泊位的，由公安机关责令立即改正；拒不改正的，处一百元罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7ae6a03363fe_38 := inBand 20000 200000
theorem rule_7ae6a03363fe_38 (fen : Nat) :
    check_7ae6a03363fe_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ae6a03363fe_38 19999, check_7ae6a03363fe_38 20000, check_7ae6a03363fe_38 200000, check_7ae6a03363fe_38 200001) =
    (false, true, true, false) := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第三十九条　违反本条例第三十四条第二款规定，互联网租赁非机动车经营者未及时清理违法停放车辆和故障车辆的，由城市管理部门责令限期改正；逾期不改正的，可以将违法停放的互联网租赁非机动车搬离现场，对经营者处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7ae6a03363fe_39 := inBand 500000 1000000
theorem rule_7ae6a03363fe_39 (fen : Nat) :
    check_7ae6a03363fe_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7ae6a03363fe_39 499999, check_7ae6a03363fe_39 500000, check_7ae6a03363fe_39 1000000, check_7ae6a03363fe_39 1000001) =
    (false, true, true, false) := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第四十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_7ae6a03363fe_42 := reached 20250701
theorem rule_7ae6a03363fe_42 (d : Nat) (h : check_7ae6a03363fe_42 d) (later : Nat) (le : d ≤ later) :
    check_7ae6a03363fe_42 later := reached_later h le
example : ¬ check_7ae6a03363fe_42 20250630 ∧ check_7ae6a03363fe_42 20250701 := by
  unfold check_7ae6a03363fe_42 reached
  decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第十三条　依法应当进入公共资源交易平台交易的项目，必须进入公共资源交易平台进行交易。
进入公共资源交易平台的交易项目，应当符合法律、法规规定的交易条件。项目具备法定条件的，公共资源交易项目单位应当在公共资源交易平台办理项目登记手续，公共资源交易平台应当及时受理。
有下列情形之一的，不得受理：
（一）依法需要审批、核准而未获审批、核准的；
（二）权属有争议或者权属不明的；
（三）被依法采取限制措施的；
（四）法律、法规以及国家、省规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得受理：」
-/
def check_93f837e9c1b0_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93f837e9c1b0_13 (x1 x2 x3 x4 : Bool) :
    check_93f837e9c1b0_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93f837e9c1b0_13, and_assoc]
example : (check_93f837e9c1b0_13 false false false false, check_93f837e9c1b0_13 false false false true, check_93f837e9c1b0_13 true false false false) =
    (false, true, true) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第二十三条　公共资源交易项目单位，对于应当进入公共资源交易平台进行交易的项目，不得有下列行为：
（一）采取化整为零或者以其他任何方式予以规避；
（二）与竞争主体或者评标评审委员会成员恶意串通；
（三）擅自拒绝签订合同或者提出额外附加条件；
（四）擅自中止、终止交易；
（五）其他违反法律、法规规定的行为。
禁止行为 · 「公共资源交易项目单位，对于应当进入公共资源交易平台进行交易的项目，不得有下列行为：」
-/
def check_93f837e9c1b0_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_93f837e9c1b0_23 (x1 x2 x3 x4 x5 : Bool) :
    check_93f837e9c1b0_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_93f837e9c1b0_23, and_assoc]
example : (check_93f837e9c1b0_23 false false false false false, check_93f837e9c1b0_23 false false false false true, check_93f837e9c1b0_23 true false false false false) =
    (false, true, true) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第二十四条　公共资源交易竞争主体应当遵守交易活动的程序与规则，不得有下列行为：
（一）以他人名义交易或者以其他方式弄虚作假骗取项目竞得；
（二）恶意串通或者通过行贿等违法手段谋取项目竞得；
（三）捏造事实、伪造材料，或者以非法手段获取证明材料进行异议、质疑或者投诉；
（四）擅自放弃项目竞得资格、不签订交易合同、不按照规定提交履约保证金或者其他担保、在项目实施中降低技术标准；
（五）其他违反法律、法规规定的行为。
禁止行为 · 「公共资源交易竞争主体应当遵守交易活动的程序与规则，不得有下列行为：」
-/
def check_93f837e9c1b0_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_93f837e9c1b0_24 (x1 x2 x3 x4 x5 : Bool) :
    check_93f837e9c1b0_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_93f837e9c1b0_24, and_assoc]
example : (check_93f837e9c1b0_24 false false false false false, check_93f837e9c1b0_24 false false false false true, check_93f837e9c1b0_24 true false false false false) =
    (false, true, true) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第二十五条　公共资源交易中介机构应当遵守交易活动的程序与规则，不得有下列行为：
（一）泄露应当保密的与公共资源交易有关的情况和资料；
（二）与项目单位、竞争主体串通损害国家利益、社会公共利益或者他人合法权益；
（三）在交易过程中接受贿赂或者获取其他不正当利益；
（四）在有关行政监督部门依法实施的监督检查中提供虚假情况；
（五）隐匿、销毁应当保存的交易文件或者伪造、变造交易文件；
（六）其他违反法律、法规规定的行为。
禁止行为 · 「公共资源交易中介机构应当遵守交易活动的程序与规则，不得有下列行为：」
-/
def check_93f837e9c1b0_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_93f837e9c1b0_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_93f837e9c1b0_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_93f837e9c1b0_25, and_assoc]
example : (check_93f837e9c1b0_25 false false false false false false, check_93f837e9c1b0_25 false false false false false true, check_93f837e9c1b0_25 true false false false false false) =
    (false, true, true) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第三十二条　公共资源交易竞争主体或者其他利害关系人对交易活动提出投诉的，有关行政监督部门应当在三个工作日内作出受理或者不予受理、移交等决定。作出受理或者移交的，负责承办的行政监督部门应当根据调查和取证情况，对投诉事项进行审查，并在受理投诉之日起三十个工作日内作出书面处理决定，需要检验、检测、鉴定、专家评审的，所需时间不计算在内。
有关行政监督部门处理投诉时，有权查阅、复制有关文件、资料，调查有关情况，有关单位和人员应当予以配合。必要时，可以责令暂停相关的公共资源交易活动。
公共资源交易综合监督管理部门接到投诉后，应当及时转交有关行政监督部门处理，并做好协调督办工作。有关行政监督部门应当将办理结果抄送公共资源交易综合监督管理部门。
工作日数余量 · 「三个工作日内」
-/
def check_93f837e9c1b0_32 := remaining .workday 3
theorem rule_93f837e9c1b0_32 (used : Nat) :
    (∃ r : Int, check_93f837e9c1b0_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_93f837e9c1b0_32 .workday 2, check_93f837e9c1b0_32 .workday 3, check_93f837e9c1b0_32 .workday 4, check_93f837e9c1b0_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第三十四条　违反本条例第十三条规定，在公共资源交易平台外进行交易的，由有关行政监督部门责令改正，可以处一万元以上五万元以下罚款；情节严重的，可以处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_93f837e9c1b0_34 := inBand 1000000 5000000
theorem rule_93f837e9c1b0_34 (fen : Nat) :
    check_93f837e9c1b0_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_93f837e9c1b0_34 999999, check_93f837e9c1b0_34 1000000, check_93f837e9c1b0_34 5000000, check_93f837e9c1b0_34 5000001) =
    (false, true, true, false) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第三十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_93f837e9c1b0_39 := reached 20211001
theorem rule_93f837e9c1b0_39 (d : Nat) (h : check_93f837e9c1b0_39 d) (later : Nat) (le : d ≤ later) :
    check_93f837e9c1b0_39 later := reached_later h le
example : ¬ check_93f837e9c1b0_39 20210930 ∧ check_93f837e9c1b0_39 20211001 := by
  unfold check_93f837e9c1b0_39 reached
  decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第二十四条　违反本条例第十五条第二款规定，擅自关闭、闲置或者拆除农村生活垃圾处置设施、场所的，由县（区）人民政府农村生活垃圾治理主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款。
违反本条例第十五条第三款规定，非法侵占、毁损农村生活垃圾桶（箱）的，应当依法赔偿损失，由县（区）人民政府农村生活垃圾治理主管部门处五百元罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_409e03e541f8_24 := inBand 10000000 100000000
theorem rule_409e03e541f8_24 (fen : Nat) :
    check_409e03e541f8_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_409e03e541f8_24 9999999, check_409e03e541f8_24 10000000, check_409e03e541f8_24 100000000, check_409e03e541f8_24 100000001) =
    (false, true, true, false) := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第二十五条　违反本条例第十六条第一款、第二款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧农村生活垃圾的，由县（区）人民政府农村生活垃圾治理主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的农村生活垃圾的，由县（区）人民政府农村生活垃圾治理主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_409e03e541f8_25 := inBand 10000000 100000000
theorem rule_409e03e541f8_25 (fen : Nat) :
    check_409e03e541f8_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_409e03e541f8_25 9999999, check_409e03e541f8_25 10000000, check_409e03e541f8_25 100000000, check_409e03e541f8_25 100000001) =
    (false, true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第二十条　违反本规定，有下列情形之一的，由公安机关责令改正，处五万元以上十万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）超过运输车辆的核定载质量装载危险化学品；
（二）使用安全技术条件不符合国家标准要求的车辆运输危险化学品；
（三）运输危险化学品的车辆未经公安机关批准进入危险化学品运输车辆限制通行的区域；
（四）未取得剧毒化学品道路运输通行证，通过道路运输剧毒化学品。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0af0aa08bbe7_20 := inBand 5000000 10000000
theorem rule_0af0aa08bbe7_20 (fen : Nat) :
    check_0af0aa08bbe7_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0af0aa08bbe7_20 4999999, check_0af0aa08bbe7_20 5000000, check_0af0aa08bbe7_20 10000000, check_0af0aa08bbe7_20 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第二十一条　违反本规定，有下列情形之一的，由公安机关责令改正，处一万元以上五万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）危险化学品运输车辆未悬挂或者喷涂警示标志，或者悬挂或者喷涂的警示标志不符合国家标准要求；
（二）运输危险化学品，不配备押运人员；
（三）运输剧毒化学品或者易制爆危险化学品途中需要较长时间停车，驾驶人员、押运人员不向当地公安机关报告；
（四）剧毒化学品、易制爆危险化学品在道路运输途中丢失、被盗、被抢或者发生流散、泄露等情况，驾驶人员、押运人员不采取必要的警示措施和安全措施，或者不向当地公安机关报告。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0af0aa08bbe7_21 := inBand 1000000 5000000
theorem rule_0af0aa08bbe7_21 (fen : Nat) :
    check_0af0aa08bbe7_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0af0aa08bbe7_21 999999, check_0af0aa08bbe7_21 1000000, check_0af0aa08bbe7_21 5000000, check_0af0aa08bbe7_21 5000001) =
    (false, true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第二十二条　违反本规定，危险化学品运输企业或者单位的驾驶人员、装卸管理人员、押运人员未取得相应从业资格证件或者超越从业资格证件核定范围从事危险化学品运输活动的，由市交通运输主管部门责令改正，处五万元以上十万元以下的罚款；拒不改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0af0aa08bbe7_22 := inBand 5000000 10000000
theorem rule_0af0aa08bbe7_22 (fen : Nat) :
    check_0af0aa08bbe7_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0af0aa08bbe7_22 4999999, check_0af0aa08bbe7_22 5000000, check_0af0aa08bbe7_22 10000000, check_0af0aa08bbe7_22 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第二十六条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_0af0aa08bbe7_26 := reached 20251001
theorem rule_0af0aa08bbe7_26 (d : Nat) (h : check_0af0aa08bbe7_26 d) (later : Nat) (le : d ≤ later) :
    check_0af0aa08bbe7_26 later := reached_later h le
example : ¬ check_0af0aa08bbe7_26 20250930 ∧ check_0af0aa08bbe7_26 20251001 := by
  unfold check_0af0aa08bbe7_26 reached
  decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文
第二十七条　禁止任何单位和个人实施下列行为：
（一）在历史建筑上刻划、涂污；
（二）擅自改变历史建筑外立面、在建筑内违规装修、擅自增设附属设施；
（三）在历史建筑内生产、储存、堆放、经营爆炸性、易燃性、放射性、毒害性、腐蚀性等物品，影响历史建筑安全；
（四）损坏或者擅自迁移、拆除历史建筑；
（五）其他危害或者影响历史建筑安全和风貌的行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_453af2a7422d_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_453af2a7422d_27 (x1 x2 x3 x4 x5 : Bool) :
    check_453af2a7422d_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_453af2a7422d_27, and_assoc]
example : (check_453af2a7422d_27 false false false false false, check_453af2a7422d_27 false false false false true, check_453af2a7422d_27 true false false false false) =
    (false, true, true) := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文
第三十四条　违反本条例规定，未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由城市管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_453af2a7422d_34 := inBand 5000000 10000000
theorem rule_453af2a7422d_34 (fen : Nat) :
    check_453af2a7422d_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_453af2a7422d_34 4999999, check_453af2a7422d_34 5000000, check_453af2a7422d_34 10000000, check_453af2a7422d_34 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文
第三十五条　违反本条例第二十七条规定，损坏或者擅自迁移、拆除历史建筑的，由城市管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_453af2a7422d_35 := inBand 20000000 50000000
theorem rule_453af2a7422d_35 (fen : Nat) :
    check_453af2a7422d_35 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_453af2a7422d_35 19999999, check_453af2a7422d_35 20000000, check_453af2a7422d_35 50000000, check_453af2a7422d_35 50000001) =
    (false, true, true, false) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文
第七十一条　市人民政府制定的规章应当在公布后的三十日内，同时报国务院和省人民代表大会常务委员会、省人民政府以及本市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_8197d3d17f94_71 := remaining .day 30
theorem rule_8197d3d17f94_71 (used : Nat) :
    (∃ r : Int, check_8197d3d17f94_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8197d3d17f94_71 .day 29, check_8197d3d17f94_71 .day 30, check_8197d3d17f94_71 .day 31, check_8197d3d17f94_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第二十三条　市、县、区人民政府城乡供水主管部门应当按照国家有关规定，通过招标、竞争性谈判等方式确定供水企业，经本级人民政府批准后与供水企业签订供水经营协议。
供水经营协议应当包括供水区域、供水标准、服务范围、设施维护、水质管理、安全应急、违约责任等内容。
对本条例实施前已经从事城乡供水经营的企业，经市、县、区人民政府城乡供水主管部门审查，报本级人民政府批准后与供水企业签订经营协议。
县、区城乡供水主管部门应当在供水经营协议签订后三十日内，将协议报市城乡供水主管部门备案。
日数余量 · 「三十日内」
-/
def check_076c07539ec0_23 := remaining .day 30
theorem rule_076c07539ec0_23 (used : Nat) :
    (∃ r : Int, check_076c07539ec0_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_076c07539ec0_23 .day 29, check_076c07539ec0_23 .day 30, check_076c07539ec0_23 .day 31, check_076c07539ec0_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十四条　违反本条例第十五条规定，擅自新建、改建、扩建自备水井的，由市、县、区水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_076c07539ec0_34 := inBand 2000000 10000000
theorem rule_076c07539ec0_34 (fen : Nat) :
    check_076c07539ec0_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_076c07539ec0_34 1999999, check_076c07539ec0_34 2000000, check_076c07539ec0_34 10000000, check_076c07539ec0_34 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十五条　违反本条例第十九条第二款规定的，由市、县、区城乡供水主管部门责令限期改正，处三千元以上五千元以下罚款。
违反本条例第十九条第三款规定的，由市、县、区城乡供水主管部门责令限期改正，处三万元以上五万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_076c07539ec0_35 := inBand 300000 500000
theorem rule_076c07539ec0_35 (fen : Nat) :
    check_076c07539ec0_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_076c07539ec0_35 299999, check_076c07539ec0_35 300000, check_076c07539ec0_35 500000, check_076c07539ec0_35 500001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十六条　违反本条例第二十一条第一款规定的，由市、县、区城乡供水主管部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_076c07539ec0_36 := inBand 1000000 3000000
theorem rule_076c07539ec0_36 (fen : Nat) :
    check_076c07539ec0_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_076c07539ec0_36 999999, check_076c07539ec0_36 1000000, check_076c07539ec0_36 3000000, check_076c07539ec0_36 3000001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十七条　违反本条例第二十六条第二项规定的，供水水质不符合国家规定标准的，由市、县、区城乡供水主管部门责令改正，处二万元以上二十万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_076c07539ec0_37 := inBand 2000000 20000000
theorem rule_076c07539ec0_37 (fen : Nat) :
    check_076c07539ec0_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_076c07539ec0_37 1999999, check_076c07539ec0_37 2000000, check_076c07539ec0_37 20000000, check_076c07539ec0_37 20000001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十八条　违反本条例第二十七条规定，供水企业在供水设施发生故障后未及时抢修、擅自停水或者未履行停水通知义务的，由市、县、区城乡供水主管部门责令改正，处一万元以上三万元以下罚款；情节严重的，报本级人民政府批准，责令停业整顿。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_076c07539ec0_38 := inBand 1000000 3000000
theorem rule_076c07539ec0_38 (fen : Nat) :
    check_076c07539ec0_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_076c07539ec0_38 999999, check_076c07539ec0_38 1000000, check_076c07539ec0_38 3000000, check_076c07539ec0_38 3000001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十九条　违反本条例第二十九条第三项规定的，由市、县、区城乡供水主管部门责令限期改正，处违法所得一倍以上三倍以下罚款。
违反本条例第二十九条第四项规定的，由市、县、区城乡供水主管部门责令限期改正，处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_076c07539ec0_39 := inBand 300000 2000000
theorem rule_076c07539ec0_39 (fen : Nat) :
    check_076c07539ec0_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_076c07539ec0_39 299999, check_076c07539ec0_39 300000, check_076c07539ec0_39 2000000, check_076c07539ec0_39 2000001) =
    (false, true, true, false) := by decide

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文
第十二条　网格化服务管理人员在履职过程中应当举止得体、语言文明，不得有下列行为：
（一）泄露国家秘密、商业秘密或者个人隐私；
（二）利用工作之便为自己或者他人谋取私利；
（三）在工作中弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；
（五）其他违法违纪行为。
禁止行为 · 「网格化服务管理人员在履职过程中应当举止得体、语言文明，不得有下列行为：」
-/
def check_049aef27d1f1_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_049aef27d1f1_12 (x1 x2 x3 x4 x5 : Bool) :
    check_049aef27d1f1_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_049aef27d1f1_12, and_assoc]
example : (check_049aef27d1f1_12 false false false false false, check_049aef27d1f1_12 false false false false true, check_049aef27d1f1_12 true false false false false) =
    (false, true, true) := by decide

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文
第二十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_049aef27d1f1_29 := reached 20250101
theorem rule_049aef27d1f1_29 (d : Nat) (h : check_049aef27d1f1_29 d) (later : Nat) (le : d ≤ later) :
    check_049aef27d1f1_29 later := reached_later h le
example : ¬ check_049aef27d1f1_29 20241231 ∧ check_049aef27d1f1_29 20250101 := by
  unfold check_049aef27d1f1_29 reached
  decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十二条　违反本条例第九条第二款规定，通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放大气污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关，由公安机关依法处罚；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关依法处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_2a5cc839d0b2_42 := inBand 10000000 100000000
theorem rule_2a5cc839d0b2_42 (fen : Nat) :
    check_2a5cc839d0b2_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2a5cc839d0b2_42 9999999, check_2a5cc839d0b2_42 10000000, check_2a5cc839d0b2_42 100000000, check_2a5cc839d0b2_42 100000001) =
    (false, true, true, false) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十三条　违反本条例第十三条第二款规定，有关企业拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由市、县（区）人民政府确定的监督管理部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2a5cc839d0b2_43 := inBand 1000000 10000000
theorem rule_2a5cc839d0b2_43 (fen : Nat) :
    check_2a5cc839d0b2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2a5cc839d0b2_43 999999, check_2a5cc839d0b2_43 1000000, check_2a5cc839d0b2_43 10000000, check_2a5cc839d0b2_43 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十四条　违反本条例第二十条第二款规定，在禁燃区内新建、扩建燃用高污染燃料的设施，或者未按照规定停止燃用高污染燃料的，由生态环境主管部门没收燃用高污染燃料的设施并组织拆除，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2a5cc839d0b2_44 := inBand 2000000 20000000
theorem rule_2a5cc839d0b2_44 (fen : Nat) :
    check_2a5cc839d0b2_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2a5cc839d0b2_44 1999999, check_2a5cc839d0b2_44 2000000, check_2a5cc839d0b2_44 20000000, check_2a5cc839d0b2_44 20000001) =
    (false, true, true, false) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十七条　违反本条例第三十六条第一款规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由市、县（区）人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2a5cc839d0b2_47 := inBand 50000 200000
theorem rule_2a5cc839d0b2_47 (fen : Nat) :
    check_2a5cc839d0b2_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2a5cc839d0b2_47 49999, check_2a5cc839d0b2_47 50000, check_2a5cc839d0b2_47 200000, check_2a5cc839d0b2_47 200001) =
    (false, true, true, false) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十八条　违反本条例第三十九条规定，排放油烟的餐饮服务和经营场所将油烟废气排入地下管道的，由市、县（区）人民政府确定的监督管理部门责令改正，处一万元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2a5cc839d0b2_48 := inBand 1000000 5000000
theorem rule_2a5cc839d0b2_48 (fen : Nat) :
    check_2a5cc839d0b2_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2a5cc839d0b2_48 999999, check_2a5cc839d0b2_48 1000000, check_2a5cc839d0b2_48 5000000, check_2a5cc839d0b2_48 5000001) =
    (false, true, true, false) := by decide

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文
第二十三条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_5d1db6630303_23 := reached 20260101
theorem rule_5d1db6630303_23 (d : Nat) (h : check_5d1db6630303_23 d) (later : Nat) (le : d ≤ later) :
    check_5d1db6630303_23 later := reached_later h le
example : ¬ check_5d1db6630303_23 20251231 ∧ check_5d1db6630303_23 20260101 := by
  unfold check_5d1db6630303_23 reached
  decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第九条　在戚城遗址保护范围内，禁止下列行为：
（一）野炊、拉吊床、损坏花草树木、随意丢弃垃圾；
（二）攀爬、破坏古城墙、会盟台；
（三）刻划、涂污、损毁或者擅自移动、拆除界桩和标志碑；
（四）损坏文物保护设施；
（五）生产、存放和使用易燃易爆、放射性、腐蚀性物品；
（六）建设污染戚城遗址及其环境的设施；
（七）排放污水、废气、废渣；
（八）其他破坏文物及其环境的行为。
禁止行为 · 「在戚城遗址保护范围内，禁止下列行为：」
-/
def check_282153c93621_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_282153c93621_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_282153c93621_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_282153c93621_9, and_assoc]
example : (check_282153c93621_9 false false false false false false false false, check_282153c93621_9 false false false false false false false true, check_282153c93621_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第十三条　违反本条例第九条规定的，按照下列规定处罚：
（一）违反第（一）项规定的，由受委托的戚城遗址保护管理机构给予警告，可以并处二百元以下罚款；
（二）违反第（二）、（三）项规定，未造成严重后果的，由公安机关或者受委托的戚城遗址保护管理机构给予警告，可以并处一百元以上二百元以下罚款；
（三）违反第（四）项规定的，依法承担赔偿责任，市文物行政部门可以处五百元以上二千元以下罚款；
（四）违反第（五）、（六）、（七）项规定的，由公安、环境保护等有关行政部门按照职责权限责令改正，并依法给予处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_282153c93621_13 := inBand 10000 20000
theorem rule_282153c93621_13 (fen : Nat) :
    check_282153c93621_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_282153c93621_13 9999, check_282153c93621_13 10000, check_282153c93621_13 20000, check_282153c93621_13 20001) =
    (false, true, true, false) := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第十五条　违反本条例第十一条规定，在戚城遗址建设控制地带内进行建设工程，工程设计方案未经文物行政部门同意、报城乡建设规划部门批准，擅自开工建设，对遗址的历史风貌造成破坏，尚不构成犯罪的，由市文物行政部门责令改正，造成严重后果的，处十万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_282153c93621_15 := inBand 10000000 50000000
theorem rule_282153c93621_15 (fen : Nat) :
    check_282153c93621_15 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_282153c93621_15 9999999, check_282153c93621_15 10000000, check_282153c93621_15 50000000, check_282153c93621_15 50000001) =
    (false, true, true, false) := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第十七条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_282153c93621_17 := reached 20180101
theorem rule_282153c93621_17 (d : Nat) (h : check_282153c93621_17 d) (later : Nat) (le : d ≤ later) :
    check_282153c93621_17 later := reached_later h le
example : ¬ check_282153c93621_17 20171231 ∧ check_282153c93621_17 20180101 := by
  unfold check_282153c93621_17 reached
  decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第二十一条　违反本条例第九条、第十二条规定的，由生态环境、住房城乡建设、城市管理、水行政主管部门或者其他负有扬尘污染防治监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3577e14b683f_21 := inBand 1000000 10000000
theorem rule_3577e14b683f_21 (fen : Nat) :
    check_3577e14b683f_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3577e14b683f_21 999999, check_3577e14b683f_21 1000000, check_3577e14b683f_21 10000000, check_3577e14b683f_21 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第二十二条　违反本条例第十条第三项规定的，由生态环境、住房城乡建设、城市管理主管部门或者其他负有扬尘污染防治监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3577e14b683f_22 := inBand 1000000 10000000
theorem rule_3577e14b683f_22 (fen : Nat) :
    check_3577e14b683f_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3577e14b683f_22 999999, check_3577e14b683f_22 1000000, check_3577e14b683f_22 10000000, check_3577e14b683f_22 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文
第十四条　违反本条例第十一条规定，运输煤炭及其制品的车辆未使用封闭货厢或者采用其他方式封盖严密防止物料遗撒，或者未按照规定路线行驶的，由市、县（区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e4025a4eb01d_14 := inBand 200000 2000000
theorem rule_e4025a4eb01d_14 (fen : Nat) :
    check_e4025a4eb01d_14 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e4025a4eb01d_14 199999, check_e4025a4eb01d_14 200000, check_e4025a4eb01d_14 2000000, check_e4025a4eb01d_14 2000001) =
    (false, true, true, false) := by decide

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文
第二十六条　违反本条例第八条第四项规定，开展健身、娱乐、宣传、销售、庆典、祭祀等活动时，未合理使用场地及设施设备，违反环境噪声有关规定，制造噪声干扰他人正常生活的，由城市管理行政执法部门进行说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
违反本条例规定，产生社会生活噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_1c24497c05ff_26 := inBand 20000 100000
theorem rule_1c24497c05ff_26 (fen : Nat) :
    check_1c24497c05ff_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1c24497c05ff_26 19999, check_1c24497c05ff_26 20000, check_1c24497c05ff_26 100000, check_1c24497c05ff_26 100001) =
    (false, true, true, false) := by decide

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文
第二十八条　违反本条例第十条规定，机动车驾驶人不按照规定礼让行人、从车辆内向外抛洒物品的，由公安机关交通管理部门处五十元以上二百元以下罚款。
非机动车驾驶人遇停止信号时停在停止线以内或者路口内的，超速行驶或者逆向行驶的由公安机关交通管理部门处警告或者二十元罚款。
行人闯红灯、跨越护栏或者非机动车驾驶人违反规定载人的，由公安机关交通管理部门处五十元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1c24497c05ff_28 := inBand 5000 20000
theorem rule_1c24497c05ff_28 (fen : Nat) :
    check_1c24497c05ff_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1c24497c05ff_28 4999, check_1c24497c05ff_28 5000, check_1c24497c05ff_28 20000, check_1c24497c05ff_28 20001) =
    (false, true, true, false) := by decide

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文
第二十九条　违反本条例第十五条第三项规定，携带犬只出户未采取束犬链（绳）牵引等安全措施的，由城市管理行政执法部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任。
违反本条例第十五条第五项规定，未即时清除犬粪的，由城市管理行政执法部门处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1c24497c05ff_29 := inBand 50000 100000
theorem rule_1c24497c05ff_29 (fen : Nat) :
    check_1c24497c05ff_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1c24497c05ff_29 49999, check_1c24497c05ff_29 50000, check_1c24497c05ff_29 100000, check_1c24497c05ff_29 100001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十条　市、有关县（区）人民政府和管理机构负有生态环境保护监督管理职责的部门，发现发生不属于本部门管辖的破坏马颊河环境的违法行为，应当立即通报或者移送有管辖权的部门。有管辖权的部门应当依法处理，并在处理完毕后五个工作日内向通报或者移送的部门反馈处理情况。
前款违法行为的处理需要其他部门参与或者提供协助的，其他有关部门应当在职责范围内参与处理或者提供协助。对管辖权有异议的，报请同级或者共同的上一级人民政府确定办理部门或者组织开展联合执法行动。
工作日数余量 · 「五个工作日内」
-/
def check_64efa20cae60_40 := remaining .workday 5
theorem rule_64efa20cae60_40 (used : Nat) :
    (∃ r : Int, check_64efa20cae60_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_64efa20cae60_40 .workday 4, check_64efa20cae60_40 .workday 5, check_64efa20cae60_40 .workday 6, check_64efa20cae60_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十三条　违反本条例第十九条规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关依法处罚。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_64efa20cae60_43 := inBand 20000000 100000000
theorem rule_64efa20cae60_43 (fen : Nat) :
    check_64efa20cae60_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_64efa20cae60_43 19999999, check_64efa20cae60_43 20000000, check_64efa20cae60_43 100000000, check_64efa20cae60_43 100000001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十四条　违反本条例第二十条第一款规定，由城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处三万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十条第二款规定，城镇污水处理设施维护运营单位未按照国家和省有关规定检测进出水水质的，由城镇排水主管部门责令改正，可以处一万元以上五万元以下罚款；擅自停运城镇污水处理设施，未按照规定事先报告或者采取应急处理措施的，责令改正，给予警告，逾期不改正或者造成严重后果的，处二十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_64efa20cae60_44 := inBand 10000000 30000000
theorem rule_64efa20cae60_44 (fen : Nat) :
    check_64efa20cae60_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_64efa20cae60_44 9999999, check_64efa20cae60_44 10000000, check_64efa20cae60_44 30000000, check_64efa20cae60_44 30000001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十六条　违反本条例第二十四条第一款、第二十五条规定，城镇排水与污水处理设施覆盖范围内的排水单位和个人，未按照国家有关规定将污水排入城镇排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处三万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
在雨水、污水分流地区，建设单位、施工单位将雨水管网、污水管网相互混接的，由城镇排水主管部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_64efa20cae60_46 := inBand 10000000 20000000
theorem rule_64efa20cae60_46 (fen : Nat) :
    check_64efa20cae60_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_64efa20cae60_46 9999999, check_64efa20cae60_46 10000000, check_64efa20cae60_46 20000000, check_64efa20cae60_46 20000001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十七条　违反本条例第二十七条第一款规定，畜禽养殖场依法应当进行生态环境影响评价而未进行，擅自开工建设的，由生态环境主管部门责令其停止建设，并可以责令恢复原状，报批、审核类型为生态环境影响报告书的，处二十万元以上一百万元以下的罚款，情节严重的，处一百万元以上一千万元以下的罚款；报批、审核类型为生态环境影响报告表的，处十万元以上五十万元以下的罚款，情节严重的，处五十万元以上五百万元以下的罚款。
建设单位有前款规定情形，被责令停止建设或者恢复原状，拒不执行的，由公安机关依法处罚。
违反本条例第二十七条第二款规定，在马颊河保护重点区域内建设畜禽养殖场的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。在马颊河保护重点区域内建设水产养殖场的，由渔业行政主管部门责令限期拆除养殖设施，可以处二千元以上一万元以下罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_64efa20cae60_47 := inBand 20000000 100000000
theorem rule_64efa20cae60_47 (fen : Nat) :
    check_64efa20cae60_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_64efa20cae60_47 19999999, check_64efa20cae60_47 20000000, check_64efa20cae60_47 100000000, check_64efa20cae60_47 100000001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十八条　违反本条例第二十八条第二款规定，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款；构成犯罪的，依法追究刑事责任。
使用禁用的农药的，县级人民政府农业农村主管部门还应当没收禁用的农药。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_64efa20cae60_48 := inBand 5000000 10000000
theorem rule_64efa20cae60_48 (fen : Nat) :
    check_64efa20cae60_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_64efa20cae60_48 4999999, check_64efa20cae60_48 5000000, check_64efa20cae60_48 10000000, check_64efa20cae60_48 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十九条　违反本条例第三十三条规定，造成水利工程设施损坏的，由县级以上水行政主管部门责令其停止违法行为，采取补救措施，并处二千元以上二万元以下罚款；损害、侵占市政设施的，由市政行政主管部门责令其限期改正，可并处五百元以上一千元以下罚款，造成人身伤害或者财产损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_64efa20cae60_49 := inBand 200000 2000000
theorem rule_64efa20cae60_49 (fen : Nat) :
    check_64efa20cae60_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_64efa20cae60_49 199999, check_64efa20cae60_49 200000, check_64efa20cae60_49 2000000, check_64efa20cae60_49 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
