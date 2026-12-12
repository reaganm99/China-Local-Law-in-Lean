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

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文
第十条　在贺兰山岩画保护范围内，禁止下列行为：
（一）采石、挖砂；
（二）放牧、掘土、建坟、采伐、垦荒、演习、练车；
（三）移动、损坏贺兰山岩画的保护标志、界桩及其他保护设施；
（四）排放污水、废气、倾倒垃圾废物；
（五）存放易燃易爆物品和其他危险品；
（六）其他有碍贺兰山岩画等文物古迹安全和破坏与贺兰山岩画共存的自然环境风貌的活动。
禁止行为 · 「在贺兰山岩画保护范围内，禁止下列行为：」
-/
def check_00cc04e32c86_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_00cc04e32c86_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_00cc04e32c86_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_00cc04e32c86_10, and_assoc]
example : (check_00cc04e32c86_10 false false false false false false, check_00cc04e32c86_10 false false false false false true, check_00cc04e32c86_10 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文
第十九条　院前医疗急救人员应当按照就近、就急、满足专业治疗需要的原则，将患者送往相应的医疗机构进行救治。患者或者其家属要求送往指定医疗机构的，院前医疗急救人员应当送往指定医疗机构并告知可能存在的风险。
患者有下列情形之一的，应当由现场急救医师决定送往相应的医疗机构进行救治：
（一）病情危急有生命危险的；
（二）疑似突发传染病的；
（三）不能自主表达意愿且无家属陪同的；
（四）因突发事件，需要统一安排或者分流的；
（五）法律、法规有特别规定的。
任一情形 · 「患者有下列情形之一的，应当由现场急救医师决定送往相应的医疗机构进行救治：」
-/
def check_ce036b029e1f_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce036b029e1f_19 (x1 x2 x3 x4 x5 : Bool) :
    check_ce036b029e1f_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce036b029e1f_19, and_assoc]
example : (check_ce036b029e1f_19 false false false false false, check_ce036b029e1f_19 false false false false true, check_ce036b029e1f_19 true false false false false) =
    (false, true, true) := by decide

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文
第二十二条　任何单位和个人不得有下列行为：
（一）冒用紧急救援中心、急救网络医院、急救站（点）或者“120”的名称和标志从事院前医疗急救服务活动；
（二）没有医疗急救服务需求，反复拨打“120”急救电话或者谎报急救信息；
（三）擅自喷涂、安装救护车专用的或者与其相类似的标志图案、警报器、标志灯具；
（四）故意损毁救护车等院前医疗急救设施、设备；
（五）故意散布虚假医疗急救信息；
（六）威胁、侮辱、殴打院前医疗急救人员，或者以其他方式阻碍施救工作；
（七）驾驶机动车拒不避让执行医疗急救任务的救护车，或者阻碍执行医疗急救任务的救护车通行；
（八）其他扰乱医疗急救秩序的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ce036b029e1f_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ce036b029e1f_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ce036b029e1f_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ce036b029e1f_22, and_assoc]
example : (check_ce036b029e1f_22 false false false false false false false false, check_ce036b029e1f_22 false false false false false false false true, check_ce036b029e1f_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ce036b029e1f_34 := reached 20260101
theorem rule_ce036b029e1f_34 (d : Nat) (h : check_ce036b029e1f_34 d) (later : Nat) (le : d ≤ later) :
    check_ce036b029e1f_34 later := reached_later h le
example : ¬ check_ce036b029e1f_34 20251231 ∧ check_ce036b029e1f_34 20260101 := by
  unfold check_ce036b029e1f_34 reached
  decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十五条　餐厨垃圾产生单位应当将产生的餐厨垃圾交由符合本条例要求的经营性餐厨垃圾收集、运输服务企业收运，不得有下列行为：
（一）将餐厨垃圾收集容器沿街巷摆放；
（二）随意倾倒、堆放、丢弃、焚烧餐厨垃圾；
（三）未将餐厨垃圾交由具备相应资质条件的单位进行无害化处理；
（四）将废弃食用油脂或其加工产品用于餐饮、食品加工或者作为食用油脂销售。
禁止行为 · 「餐厨垃圾产生单位应当将产生的餐厨垃圾交由符合本条例要求的经营性餐厨垃圾收集、运输服务企业收运，不得有下列行为：」
-/
def check_9ae426393193_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9ae426393193_15 (x1 x2 x3 x4 : Bool) :
    check_9ae426393193_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9ae426393193_15, and_assoc]
example : (check_9ae426393193_15 false false false false, check_9ae426393193_15 false false false true, check_9ae426393193_15 true false false false) =
    (false, true, true) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十七条　从事餐厨垃圾经营性收集、运输服务的企业在收集、运输过程中不得有下列行为：
（一）将餐厨垃圾与其他生活垃圾混合收集运输；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧餐厨垃圾；
（三）未将餐厨垃圾交由具备相应资质条件的单位进行无害化处理。
禁止行为 · 「从事餐厨垃圾经营性收集、运输服务的企业在收集、运输过程中不得有下列行为：」
-/
def check_9ae426393193_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9ae426393193_17 (x1 x2 x3 : Bool) :
    check_9ae426393193_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9ae426393193_17, and_assoc]
example : (check_9ae426393193_17 false false false, check_9ae426393193_17 false false true, check_9ae426393193_17 true false false) =
    (false, true, true) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十九条　从事餐厨垃圾经营性处置服务的企业在处置活动中不得有下列行为：
（一）利用餐厨垃圾生产食品或者食品添加剂；
（二）将利用餐厨垃圾生产的产品销售给从事食品加工、餐饮服务的单位和个人。
禁止行为 · 「从事餐厨垃圾经营性处置服务的企业在处置活动中不得有下列行为：」
-/
def check_9ae426393193_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9ae426393193_19 (x1 x2 : Bool) :
    check_9ae426393193_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9ae426393193_19]
example : (check_9ae426393193_19 false false, check_9ae426393193_19 false true, check_9ae426393193_19 true false) =
    (false, true, true) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第二十九条　餐厨垃圾产生单位违反本条例第十五条规定的，按照以下规定予以处罚：
（一）违反第一项规定的，由县（市、区）餐厨垃圾主管部门责令改正，处二百元以上五百元以下的罚款；
（二）违反第二项规定的，由县（市、区）餐厨垃圾主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；
（三）违反第三项规定的，由县（市、区）餐厨垃圾主管部门责令改正，对单位处十万元以上一百万元以下的罚款；
（四）违反第四项规定的，由市场监管主管部门依据相关法律法规予以处罚。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_9ae426393193_29 := inBand 20000 50000
theorem rule_9ae426393193_29 (fen : Nat) :
    check_9ae426393193_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9ae426393193_29 19999, check_9ae426393193_29 20000, check_9ae426393193_29 50000, check_9ae426393193_29 50001) =
    (false, true, true, false) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第三十条　从事餐厨垃圾经营性收集、运输服务的企业违反本条例第十六条规定的，由县（市、区）餐厨垃圾主管部门按照以下规定予以处罚：
（一）违反第一项规定的，责令改正，处一万元罚款；
（二）违反第二项、第三项规定的，责令限期改正，并可以处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_9ae426393193_30 := inBand 500000 3000000
theorem rule_9ae426393193_30 (fen : Nat) :
    check_9ae426393193_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9ae426393193_30 499999, check_9ae426393193_30 500000, check_9ae426393193_30 3000000, check_9ae426393193_30 3000001) =
    (false, true, true, false) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第三十二条　从事餐厨垃圾经营性处置服务的企业违反本条例第十八条规定的，由县（市、区）餐厨垃圾主管部门按照以下规定予以处罚：
（一）违反第一项规定的，责令改正，处一万元罚款；
（二）违反第二项至第四项规定的，责令限期改正，并可以处三万元以上十万元以下的罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_9ae426393193_32 := inBand 3000000 10000000
theorem rule_9ae426393193_32 (fen : Nat) :
    check_9ae426393193_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_9ae426393193_32 2999999, check_9ae426393193_32 3000000, check_9ae426393193_32 10000000, check_9ae426393193_32 10000001) =
    (false, true, true, false) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第三十五条　违反本条例规定，从事餐厨垃圾经营性收集、运输服务的企业未经批准擅自停业、歇业的，由县（市、区）餐厨垃圾主管部门责令限期改正，并可以处一万元以上三万元以下的罚款；从事餐厨垃圾经营性处置服务的企业未经批准擅自停业、歇业的，由县（市、区）餐厨垃圾主管部门责令限期改正，并可以处五万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_9ae426393193_35 := inBand 1000000 3000000
theorem rule_9ae426393193_35 (fen : Nat) :
    check_9ae426393193_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9ae426393193_35 999999, check_9ae426393193_35 1000000, check_9ae426393193_35 3000000, check_9ae426393193_35 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
