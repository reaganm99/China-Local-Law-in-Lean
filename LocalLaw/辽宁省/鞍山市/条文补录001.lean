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

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第六十六条　地方性法规应当在公布后的十五日内向省人民代表大会常务委员会报送备案材料。
日数余量 · 「十五日内」
-/
def check_f9df89fcc933_66 := remaining .day 15
theorem rule_f9df89fcc933_66 (used : Nat) :
    (∃ r : Int, check_f9df89fcc933_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f9df89fcc933_66 .day 14, check_f9df89fcc933_66 .day 15, check_f9df89fcc933_66 .day 16, check_f9df89fcc933_66 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第三十八条　市、县人民政府及其有关部门应当运用互联网、云计算、大数据、区块链等技术手段，加强监管信息归集共享和关联整合，推行以远程监管、移动监管、预警防控为特征的非现场监管，提升监管的精准化、智能化水平。
行政执法机关对市场主体生产经营活动开展行政执法检查，应当遵守有关规定，并编制年度行政执法检查计划，经本级人民政府批准后方可开展。经批准的行政执法检查计划，应当向社会公开；未经批准的行政执法检查，不得开展。
同一行政执法机关对同一市场主体的执法检查，每年不得超过一次；同一系统的上级行政执法机关已对同一市场主体执法检查的，下级行政执法机关不得再次检查。多个行政执法机关对同一市场主体提出执法检查计划的，由同级司法行政部门协调，明确一个行政执法机关实行联合检查。
对法律、法规规定的食品药品安全、安全生产、公共安全、环境保护等直接涉及人民生命财产安全事项的随机检查，以及国家、省、市、县人民政府临时部署的执法检查，行政执法机关应当依法规范开展，检查结束后30日内向本级司法行政部门备案检查实施情况。
日数余量 · 「30日内」
-/
def check_0935029951d5_38 := remaining .day 30
theorem rule_0935029951d5_38 (used : Nat) :
    (∃ r : Int, check_0935029951d5_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0935029951d5_38 .day 29, check_0935029951d5_38 .day 30, check_0935029951d5_38 .day 31, check_0935029951d5_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第七十条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_0935029951d5_70 := reached 20211101
theorem rule_0935029951d5_70 (d : Nat) (h : check_0935029951d5_70 d) (later : Nat) (le : d ≤ later) :
    check_0935029951d5_70 later := reached_later h le
example : ¬ check_0935029951d5_70 20211031 ∧ check_0935029951d5_70 20211101 := by
  unfold check_0935029951d5_70 reached
  decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第十一条　新设立的单位应当自设立之日起30日内到市管理中心办理缴存登记，并自登记之日起20日内，为本单位职工办理住房公积金账户设立手续。
日数余量 · 「自设立之日起30日内」
-/
def check_ed219cc9e0fa_11 := remaining .day 30
theorem rule_ed219cc9e0fa_11 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed219cc9e0fa_11 .day 29, check_ed219cc9e0fa_11 .day 30, check_ed219cc9e0fa_11 .day 31, check_ed219cc9e0fa_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第十二条　单位录用或者调入职工的，应当自录用或者调入之日起30日内到市管理中心办理缴存登记，并自登记之日起20日内，为职工办理住房公积金账户设立或者转移手续。
日数余量 · 「自录用或者调入之日起30日内」
-/
def check_ed219cc9e0fa_12 := remaining .day 30
theorem rule_ed219cc9e0fa_12 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed219cc9e0fa_12 .day 29, check_ed219cc9e0fa_12 .day 30, check_ed219cc9e0fa_12 .day 31, check_ed219cc9e0fa_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第十三条　单位合并、分立、撤销、解散或者破产的，应当自发生上述情况之日起30日内由原单位或者清算组织到市管理中心办理住房公积金变更或者注销登记，并自办妥变更登记或者注销登记之日起20日内持市管理中心的审核文件，为本单位职工办理住房公积金账户转移或者封存手续。
日数余量 · 「自发生上述情况之日起30日内」
-/
def check_ed219cc9e0fa_13 := remaining .day 30
theorem rule_ed219cc9e0fa_13 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed219cc9e0fa_13 .day 29, check_ed219cc9e0fa_13 .day 30, check_ed219cc9e0fa_13 .day 31, check_ed219cc9e0fa_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第十四条　单位与职工终止劳动关系的，单位应当自劳动关系终止之日起30日内到市管理中心为职工办理账户封存手续。
单位与职工停止工资关系但尚未解除劳动关系的，单位应当自停止工资关系之日起30日内，到市管理中心办理住房公积金账户封存手续，待工资关系恢复时，再办理启封手续并恢复缴存。
日数余量 · 「自劳动关系终止之日起30日内」
-/
def check_ed219cc9e0fa_14 := remaining .day 30
theorem rule_ed219cc9e0fa_14 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed219cc9e0fa_14 .day 29, check_ed219cc9e0fa_14 .day 30, check_ed219cc9e0fa_14 .day 31, check_ed219cc9e0fa_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第二十一条　各单位应当按时、足额缴存住房公积金，不得逾期缴存或者少缴。
经批准缓缴住房公积金的单位，自批准之日起15日内，凭批准文件到市管理中心办理缓缴登记，并为职工办理住房公积金账户集体封存手续；缓缴期限到期，应当及时办理启封手续恢复缴存。
日数余量 · 「自批准之日起15日内」
-/
def check_ed219cc9e0fa_21 := remaining .day 15
theorem rule_ed219cc9e0fa_21 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed219cc9e0fa_21 .day 14, check_ed219cc9e0fa_21 .day 15, check_ed219cc9e0fa_21 .day 16, check_ed219cc9e0fa_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第二十六条　职工提取住房公积金账户内存储余额的，所在单位应当予以核实并出具证明，职工持单位证明及相关手续，向市管理中心申请提取住房公积金。市管理中心应当自受理之日起三日内作出是否准予提取的决定，并通知申请人。不准予提取的，市管理中心应当告知申请人不准予提取的原因。
日数余量 · 「自受理之日起三日内」
-/
def check_ed219cc9e0fa_26 := remaining .day 3
theorem rule_ed219cc9e0fa_26 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ed219cc9e0fa_26 .day 2, check_ed219cc9e0fa_26 .day 3, check_ed219cc9e0fa_26 .day 4, check_ed219cc9e0fa_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第二十七条　缴存住房公积金的职工，在购买、建造、翻建、大修自住住房时，可以向市管理中心申请住房公积金贷款，但应当提供担保。
职工持申请贷款的有关证明材料向市管理中心提出住房公积金贷款申请，市管理中心应当自受理之日起三日内作出是否准予贷款的决定，并通知申请人。不准予贷款的，市管理中心应当告知申请人不准予贷款的原因。
日数余量 · 「自受理之日起三日内」
-/
def check_ed219cc9e0fa_27 := remaining .day 3
theorem rule_ed219cc9e0fa_27 (used : Nat) :
    (∃ r : Int, check_ed219cc9e0fa_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ed219cc9e0fa_27 .day 2, check_ed219cc9e0fa_27 .day 3, check_ed219cc9e0fa_27 .day 4, check_ed219cc9e0fa_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第三十八条　违反本条例的规定，单位不办理住房公积金缴存登记或者不为本单位职工办理住房公积金账户设立手续的，由市管理中心责令限期办理；逾期不办理的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_ed219cc9e0fa_38 := inBand 1000000 5000000
theorem rule_ed219cc9e0fa_38 (fen : Nat) :
    check_ed219cc9e0fa_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ed219cc9e0fa_38 999999, check_ed219cc9e0fa_38 1000000, check_ed219cc9e0fa_38 5000000, check_ed219cc9e0fa_38 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第三十九条　违反本条例的规定，不办理单位住房公积金账户变更登记，不为本单位职工办理账户转移、封存和注销手续的，由市管理中心责令限期办理；逾期不办理的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_ed219cc9e0fa_39 := inBand 1000000 5000000
theorem rule_ed219cc9e0fa_39 (fen : Nat) :
    check_ed219cc9e0fa_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ed219cc9e0fa_39 999999, check_ed219cc9e0fa_39 1000000, check_ed219cc9e0fa_39 5000000, check_ed219cc9e0fa_39 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文
第十四条　对于符合本条例第三条的劳动争议，调解组织应当征求被申请人的调解意愿。被申请人不愿意调解的，调解组织应当做好记录，并以书面形式通知申请人。被申请人愿意调解的，调解组织应当填写《案件受理通知书》，并在三个工作日内通知双方当事人调解时间、地点及下列事项：
（一）告知双方当事人提供需补充的材料；
（二）告知双方当事人主持和参与本案的调解人员，征询双方当事人是否要求调解人员回避；
（三）告知双方当事人的权利和义务。
工作日数余量 · 「三个工作日内」
-/
def check_64ea01b7d744_14 := remaining .workday 3
theorem rule_64ea01b7d744_14 (used : Nat) :
    (∃ r : Int, check_64ea01b7d744_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_64ea01b7d744_14 .workday 2, check_64ea01b7d744_14 .workday 3, check_64ea01b7d744_14 .workday 4, check_64ea01b7d744_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十二条　违反本条例第十六条规定，擅自移动或者损毁古树名木保护牌和保护设施的，由古树名木保护主管部门责令停止违法行为、限期恢复原状；逾期不恢复原状的，处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9f8125b16bc6_22 := inBand 50000 100000
theorem rule_9f8125b16bc6_22 (fen : Nat) :
    check_9f8125b16bc6_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9f8125b16bc6_22 49999, check_9f8125b16bc6_22 50000, check_9f8125b16bc6_22 100000, check_9f8125b16bc6_22 100001) =
    (false, true, true, false) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十四条　违反本条例第十七条第（二）项规定，有下列行为之一的，由古树名木保护主管部门给予警告，责令停止侵害、限期恢复原状，并根据古树名木保护级别等按照下列规定处罚：
（一）在古树名木保护范围内修建建筑物或者构筑物的，处二千元以上二万元以下罚款；
（二）在古树名木保护范围内埋设管线、架设电线、挖坑取土、采石取砂、淹渍或者封死地面的，处五百元以上五千元以下罚款；
（三）在古树名木保护范围内排放烟气、倾倒污水垃圾、使用除草剂等对古树名木有伤害的药物、进行农业生产、堆放或者倾倒易燃易爆或者有毒有害物品等的，根据古树名木保护级别等处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9f8125b16bc6_24 := inBand 200000 2000000
theorem rule_9f8125b16bc6_24 (fen : Nat) :
    check_9f8125b16bc6_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9f8125b16bc6_24 199999, check_9f8125b16bc6_24 200000, check_9f8125b16bc6_24 2000000, check_9f8125b16bc6_24 2000001) =
    (false, true, true, false) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十五条　违反本条例第十七条第（三）项规定，有下列行为之一的，由古树名木保护主管部门给予警告，责令停止侵害、限期恢复原状，并根据古树名木保护级别等按照下列规定处罚：
（一）攀爬折损一级保护古树或者名木树枝的，处五千元以上一万元以下罚款；攀爬折损二级保护古树树枝的，处三千元以上五千元以下罚款；攀爬折损三级保护古树树枝的，处一千元以上三千元以下罚款；
（二）剥损一级保护古树或者名木树皮的，处四万元以上五万元以下罚款；剥损二级保护古树树皮的，处三万元以上四万元以下罚款；剥损三级保护古树树皮的，处一万元以上三万元以下罚款；
（三）敲打、刻划、钉钉、缠绕悬挂物品或者以其为支撑物等影响其正常生长，或者有其他损害古树名木的行为的，根据古树名木保护级别等，处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_9f8125b16bc6_25 := inBand 500000 1000000
theorem rule_9f8125b16bc6_25 (fen : Nat) :
    check_9f8125b16bc6_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9f8125b16bc6_25 499999, check_9f8125b16bc6_25 500000, check_9f8125b16bc6_25 1000000, check_9f8125b16bc6_25 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十六条　违反本条例第十七条第（四）项规定，擅自修剪具有重要纪念意义或者特殊价值的古树名木，毁其原貌的，由古树名木保护主管部门根据古树名木保护级别进行处罚：损毁一级古树名木的，处四万元以上五万元以下罚款；损毁二级古树的，处三万元以上四万元以下罚款；损毁三级古树的，处一万元以上三万元以下罚款。
罚款区间 · 「四万元以上五万元以下罚款」
-/
def check_9f8125b16bc6_26 := inBand 4000000 5000000
theorem rule_9f8125b16bc6_26 (fen : Nat) :
    check_9f8125b16bc6_26 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 1000000 :=
  offset_iff 4000000 5000000 fen (by decide)
example : (check_9f8125b16bc6_26 3999999, check_9f8125b16bc6_26 4000000, check_9f8125b16bc6_26 5000000, check_9f8125b16bc6_26 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十八条　违反本条例第十八条规定，建设单位未采取避让或者保护措施的，由古树名木保护主管部门责令限期改正，并根据古树名木保护级别等处一万元以上三万元以下罚款；造成古树名木死亡的，依照本条例第二十七条规定处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9f8125b16bc6_28 := inBand 1000000 3000000
theorem rule_9f8125b16bc6_28 (fen : Nat) :
    check_9f8125b16bc6_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9f8125b16bc6_28 999999, check_9f8125b16bc6_28 1000000, check_9f8125b16bc6_28 3000000, check_9f8125b16bc6_28 3000001) =
    (false, true, true, false) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十九条　古树名木保护主管部门和相关主管部门及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定认定古树名木的；
（二）未依法履行古树名木保护与监督管理职责的；
（三）违反规定批准移植古树名木的；
（四）有其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「古树名木保护主管部门和相关主管部门及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9f8125b16bc6_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9f8125b16bc6_29 (x1 x2 x3 x4 : Bool) :
    check_9f8125b16bc6_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9f8125b16bc6_29, and_assoc]
example : (check_9f8125b16bc6_29 false false false false, check_9f8125b16bc6_29 false false false true, check_9f8125b16bc6_29 true false false false) =
    (false, true, true) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第三十一条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_9f8125b16bc6_31 := reached 20210501
theorem rule_9f8125b16bc6_31 (d : Nat) (h : check_9f8125b16bc6_31 d) (later : Nat) (le : d ≤ later) :
    check_9f8125b16bc6_31 later := reached_later h le
example : ¬ check_9f8125b16bc6_31 20210430 ∧ check_9f8125b16bc6_31 20210501 := by
  unfold check_9f8125b16bc6_31 reached
  decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文
第二十五条　违反本条例第十八条第一款规定，架设、铺设铁路信号和通信线路、杆塔、管道等设施不符合国家标准、行业标准和铁路安全防护要求，或者地方铁路产权单位、使用单位、为铁路运输提供服务的电信企业未对铁路信号和通信线路、杆塔进行维护和管理的，由市交通运输主管部门责令改正，处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_cb0a7a86f671_25 := inBand 2000000 10000000
theorem rule_cb0a7a86f671_25 (fen : Nat) :
    check_cb0a7a86f671_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cb0a7a86f671_25 1999999, check_cb0a7a86f671_25 2000000, check_cb0a7a86f671_25 10000000, check_cb0a7a86f671_25 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文
第二十六条　违反本条例第二十条第一款、第二款规定，不按照国家有关规定和标准设置、维护铁路安全防护设施的，由市交通运输主管部门责令改正，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_cb0a7a86f671_26 := inBand 2000000 10000000
theorem rule_cb0a7a86f671_26 (fen : Nat) :
    check_cb0a7a86f671_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cb0a7a86f671_26 1999999, check_cb0a7a86f671_26 2000000, check_cb0a7a86f671_26 10000000, check_cb0a7a86f671_26 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文
第二十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cb0a7a86f671_27 := reached 20240101
theorem rule_cb0a7a86f671_27 (d : Nat) (h : check_cb0a7a86f671_27 d) (later : Nat) (le : d ≤ later) :
    check_cb0a7a86f671_27 later := reached_later h le
example : ¬ check_cb0a7a86f671_27 20231231 ∧ check_cb0a7a86f671_27 20240101 := by
  unfold check_cb0a7a86f671_27 reached
  decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第十三条　本条例第十二条所列各项城乡规划，在报送审批前，组织编制机关应当依法将城乡规划草案在有关政府网站上予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
城乡规划经依法批准后，组织编制机关应当在十五日内在有关政府网站上依法予以公布，并对公众意见的采纳情况予以分类答复，为公众查阅提供便利条件。法律、行政法规规定不得公开的内容除外。
城乡规划经依法批准后，组织编制机关应当在三十日内依法报送备案，并在六十日内依法报送本级城乡建设档案管理机构存档。
日数余量 · 「十五日内」
-/
def check_57c46b0142f8_13 := remaining .day 15
theorem rule_57c46b0142f8_13 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_57c46b0142f8_13 .day 14, check_57c46b0142f8_13 .day 15, check_57c46b0142f8_13 .day 16, check_57c46b0142f8_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第二十四条　建筑工程严重影响规划实施并且无法采取改正措施消除对规划实施影响，有下列情形之一的，任何组织、单位和个人不得进行建设活动，城乡规划主管部门和镇（乡）人民政府不得核发规划许可证：
（一）在城乡规划确定的建设用地范围以外的；
（二）擅自改变城乡规划已经确定的道路、广场、公共绿地、文物保护区、风景名胜区及体育场、学校等重要公共设施用地的；
（三）压占堤岸、堤岸保护地、河滩地、防洪沟渠、地下管线、地下文物古迹的；
（四）在高压供电走廊规定禁建范围、水源保护区域的；
（五）危及相邻建筑物、地下工程安全，污染环境，采取措施无法消除危险的；
（六）影响航空器飞行安全、电信通道安全的；
（七）严重损害重点文物建筑、具有城市特色风貌的街区及主要街道景观的；
（八）不符合国家强制性规范的；
（九）法律、法规规定的其他情形。
任一情形 · 「建筑工程严重影响规划实施并且无法采取改正措施消除对规划实施影响，有下列情形之一的，任何组织、单位和个人不得进行建设活动，城乡规划主管部门和镇（乡）人民政府不得核发规划许可证：」
-/
def check_57c46b0142f8_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_57c46b0142f8_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_57c46b0142f8_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_57c46b0142f8_24, and_assoc]
example : (check_57c46b0142f8_24 false false false false false false false false false, check_57c46b0142f8_24 false false false false false false false false true, check_57c46b0142f8_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第二十五条　城乡规划主管部门和镇（乡）人民政府应当在核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证以及审定修建性详细规划（建设工程设计方案总平面图）后十五日内，依法在有关政府网站上予以公布。
建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的有效期限为一年。期满需要延期的，应当在有效期满前三十日内依法办理延期手续。延期只能进行一次，延期的期限不得超过一年。有效期满未办理延期手续的，上述许可证、书自行失效。
日数余量 · 「十五日内」
-/
def check_57c46b0142f8_25 := remaining .day 15
theorem rule_57c46b0142f8_25 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_57c46b0142f8_25 .day 14, check_57c46b0142f8_25 .day 15, check_57c46b0142f8_25 .day 16, check_57c46b0142f8_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第三十条　在城市、镇规划区内的建设项目，建设单位应当依法向城乡规划主管部门申请领取建设用地规划许可证。
以划拨方式提供国有土地使用权的建设项目，建设单位应当持建设项目批准、核准或者备案文件，划拨地块规划条件（图则）和其他相关材料，向城乡规划主管部门申请领取建设用地规划许可证。
以出让方式取得国有土地使用权的建设项目，建设单位应当持建设项目批准、核准或者备案文件、国有土地使用权出让合同、出让地块规划条件（图则）和其他相关材料，向城乡规划主管部门申请领取建设用地规划许可证。
符合规定要求的，城乡规划主管部门应当依法予以受理，并在受理之日起二十个工作日内核发建设用地规划许可证。
未取得建设用地规划许可证的，相关土地主管部门不得办理建设用地批准手续。未取得建设用地规划许可证和建设用地批准手续的，相关设计单位不得进行项目设计。
工作日数余量 · 「二十个工作日内」
-/
def check_57c46b0142f8_30 := remaining .workday 20
theorem rule_57c46b0142f8_30 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_57c46b0142f8_30 .workday 19, check_57c46b0142f8_30 .workday 20, check_57c46b0142f8_30 .workday 21, check_57c46b0142f8_30 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第三十三条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位（个人）应当持下列材料向城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证：
（一）建设工程规划许可证申请表；
（二）建设用地规划许可证；
（三）土地批准手续；
（四）经审定的修建性详细规划（建设工程设计方案总平面图）、建设工程设计方案；
（五）法律、法规规定的其他材料。
公共设施等建设项目因特殊情况，建筑间距达不到国家和地方规定的日照标准要求的，建设单位应当取得受影响建筑所有权人的同意，达成日照补偿协议，并在办理建设工程规划许可证时，向城乡规划主管部门或者省人民政府确定的镇人民政府提交建筑所有权人放弃权利主张的有效证明。
符合规定要求的，城乡规划主管部门或者省人民政府确定的镇人民政府应当依法予以受理，并在受理之日起二十个工作日内核发建设工程规划许可证。
建设单位在取得建设工程规划许可证后，应当按照城乡规划主管部门规定的统一格式，在施工现场醒目位置设置建设工程规划许可公告牌，并在建设工程规划核实前保持公告牌的完整。
未取得建设工程规划许可证的建设工程，有关部门不得核发施工许可证，有关单位不得施工、供水、供电。
工作日数余量 · 「二十个工作日内」
-/
def check_57c46b0142f8_33 := remaining .workday 20
theorem rule_57c46b0142f8_33 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_57c46b0142f8_33 .workday 19, check_57c46b0142f8_33 .workday 20, check_57c46b0142f8_33 .workday 21, check_57c46b0142f8_33 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第三十四条　在城市、镇规划区内进行临时建设的，建设单位（个人）应当依法向城乡规划主管部门申请办理临时建设规划许可证。
临时建设规划许可证批准的临时建设，使用期限不得超过二年；期满需要延期的，应当在使用期满前三十日内提出申请。城乡规划主管部门应当在受理申请之日起二十日内依法作出是否准予延期的决定。逾期未作出决定的，视为准予延期。延长期限不得超过二年，只能延长一次。临时建筑不得改变为永久性建筑。
临时建设规划许可期满，建设单位（个人）必须自行拆除临时建筑物、构筑物和其他设施；因国家建设需要，提前拆除的，应当依法给予补偿。
日数余量 · 「二十日内」
-/
def check_57c46b0142f8_34 := remaining .day 20
theorem rule_57c46b0142f8_34 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_57c46b0142f8_34 .day 19, check_57c46b0142f8_34 .day 20, check_57c46b0142f8_34 .day 21, check_57c46b0142f8_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第三十九条　在本市实行相对集中行政处罚权的区域，城乡规划主管部门应当在核发建设工程规划许可后七日内，将审批的建设项目相关图纸抄送行使相对集中行政处罚权的部门。
日数余量 · 「七日内」
-/
def check_57c46b0142f8_39 := remaining .day 7
theorem rule_57c46b0142f8_39 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_57c46b0142f8_39 .day 6, check_57c46b0142f8_39 .day 7, check_57c46b0142f8_39 .day 8, check_57c46b0142f8_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第四十条　在城市、镇规划区内的建设项目，建设单位（个人）在依法办理施工许可手续后，应当按下列规定，履行建设工程规划许可范围内的相关建筑物、构筑物、道路、管线的施工放线、验线、验槽程序：
（一）建设单位（个人）应当在施工前，向城乡规划主管部门或者省人民政府确定的镇人民政府申请放线。城乡规划主管部门或者省人民政府确定的镇人民政府应当在收到申请后五个工作日内完成现场勘验，符合条件的，出具准予施工放线通知书，并由建设单位（个人）委托具有相应测绘资质的单位进行放线；不符合条件的，提出书面整改意见，并由建设单位（个人）整改后重新申请。
（二）建设单位（个人）应当在放线后持建设工程定位放线检查表，向城乡规划主管部门或者省人民政府确定的镇人民政府申请验线。城乡规划主管部门或者省人民政府确定的镇人民政府应当在收到申请后七个工作日内完成验线，符合规划要求的，出具验线合格手续，允许开工建设；不符合的，不允许开工建设，提出书面整改意见，并由建设单位（个人）整改后重新履行验线程序。
（三）建设单位（个人）应当在建设工程基础坑槽、基础垫层和基础定位放线完成后，持验线合格手续和基础放线自检报告，向城乡规划主管部门或者省人民政府确定的镇人民政府申请验槽。城乡规划主管部门或者省人民政府确定的镇人民政府应当在收到申请后七个工作日内完成验槽，符合规划要求的，出具验槽合格手续，允许继续施工；不符合的，责令停止施工，提出书面整改意见，并由建设单位（个人）整改后重新履行验槽程序。
工作日数余量 · 「五个工作日内」
-/
def check_57c46b0142f8_40 := remaining .workday 5
theorem rule_57c46b0142f8_40 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_57c46b0142f8_40 .workday 4, check_57c46b0142f8_40 .workday 5, check_57c46b0142f8_40 .workday 6, check_57c46b0142f8_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第四十一条　建设工程竣工后，建设单位（个人）应当持下列材料向城乡规划主管部门申请建设工程规划核实：
（一）建设工程规划核实申请表；
（二）建设工程规划许可证或者乡村建设规划许可证及其附图、附件；
（三）具有相应资质的测绘单位提供的建设工程竣工测量图及测绘报告；
（四）法律、法规规定的其他材料。
建设单位（个人）对规划许可内容实施分段施工，满足分段投入使用和安全等相关要求的，可申请分段竣工规划核实。分段规划核实不得超过三次。最后一次分段规划核实，应当对规划许可内容进行整体核实。
符合规定要求的，城乡规划主管部门应当受理申请，并在受理之日起五日内，对建设工程竣工情况进行规划核实。经核实，符合建设地块规划条件（图则）和规划许可内容的，核发建设工程规划核实合格证；不符合的，提出整改意见或者移交有关部门处理，并在建设单位（个人）整改合格或者经有关部门依法处理后，重新进行规划核实。
涉及管线工程的建设项目，应当同时对管线工程进行规划核实。
日数余量 · 「五日内」
-/
def check_57c46b0142f8_41 := remaining .day 5
theorem rule_57c46b0142f8_41 (used : Nat) :
    (∃ r : Int, check_57c46b0142f8_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_57c46b0142f8_41 .day 4, check_57c46b0142f8_41 .day 5, check_57c46b0142f8_41 .day 6, check_57c46b0142f8_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第十四条　供热单位应当按照市发展改革部门核定的供热价格和计费办法收取热费，并使用税务部门统一印制的专用票据。
供热单位收取热费不得有下列行为：
（一）以分户供热前单位拖欠陈旧热费为由拒绝供热；
（二）以分户供热后原用户拖欠陈旧热费为由拒绝为新用户更名或者供热；
（三）因部分用户欠交热费，停止向相邻用户供热或者降低供热标准；
（四）实行与物业费、水电费等其他费用捆绑收取；
（五）因不交纳物业费、水电费等费用而拒收热费或者限制用热。
禁止行为 · 「供热单位收取热费不得有下列行为：」
-/
def check_320040013689_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_320040013689_14 (x1 x2 x3 x4 x5 : Bool) :
    check_320040013689_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_320040013689_14, and_assoc]
example : (check_320040013689_14 false false false false false, check_320040013689_14 false false false false true, check_320040013689_14 true false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第十五条　用户应当在供热期开始前或者按照供用热合同的约定及时交纳热费。用户未与供热单位订立合同，但已存在供用热事实且未向供热单位提出异议的，用户应当按照规定交纳热费。
用户未按时或者未按约定交纳热费的，供热单位应当于供热期开始后二十日内采取停供措施，停供前应及时告知用户，用户应当承担供热期开始到停供阶段的热费。
新建建筑供热设施保修期为两个供热期。在保修期内，未办理入住手续的房屋，由建设单位承担热费；已办理入住手续的房屋，由房屋购买人承担热费。
日数余量 · 「二十日内」
-/
def check_320040013689_15 := remaining .day 20
theorem rule_320040013689_15 (used : Nat) :
    (∃ r : Int, check_320040013689_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_320040013689_15 .day 19, check_320040013689_15 .day 20, check_320040013689_15 .day 21, check_320040013689_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第二十条　供热单位不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自推迟供热、提前停热、中途停热；
（五）擅自转让、移交、接管供热设施、供热区域；
（六）法律、法规禁止的其他行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_320040013689_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_320040013689_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_320040013689_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_320040013689_20, and_assoc]
example : (check_320040013689_20 false false false false false false, check_320040013689_20 false false false false false true, check_320040013689_20 true false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第三十五条　供热期满后三十日内，供热行政主管部门应当对供热单位的供热设施运行、维护服务以及安全管理等情况进行供热质量综合评价，将用户室温满意度测评列为评价的重要指标，并建立诚信档案。评价结果应当向社会公布。
日数余量 · 「三十日内」
-/
def check_320040013689_35 := remaining .day 30
theorem rule_320040013689_35 (used : Nat) :
    (∃ r : Int, check_320040013689_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_320040013689_35 .day 29, check_320040013689_35 .day 30, check_320040013689_35 .day 31, check_320040013689_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第四十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_320040013689_43 := reached 20240701
theorem rule_320040013689_43 (d : Nat) (h : check_320040013689_43 d) (later : Nat) (le : d ≤ later) :
    check_320040013689_43 later := reached_later h le
example : ¬ check_320040013689_43 20240630 ∧ check_320040013689_43 20240701 := by
  unfold check_320040013689_43 reached
  decide

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文
第三十六条　违反本条例有下列行为之一的，市容和环境卫生行政主管部门责令其限期改正，逾期不改正的处以罚款：
（一）城市基建工程施工现场不符合市容和环境卫生管理规定的；
（二）经批准设置的集贸市场没有设立明显界限和隔离设施的；
（三）经批准设置的机动车、非机动车停（存）车场未设立明显界限标志的；
（四）公共场所的环境卫生责任者未按规定清扫、保洁的；
（五）医疗单位的粪便未进行无害化处理和未经鉴定排放的；
（六）在城市道路两侧新建实体围墙和在市区内饭店悬挂营业幌的。
任一情形 · 「违反本条例有下列行为之一的，市容和环境卫生行政主管部门责令其限期改正，逾期不改正的处以罚款：」
-/
def check_04c0d6be4552_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04c0d6be4552_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04c0d6be4552_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04c0d6be4552_36, and_assoc]
example : (check_04c0d6be4552_36 false false false false false false, check_04c0d6be4552_36 false false false false false true, check_04c0d6be4552_36 true false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文
第三十七条　违反本条例有下列行为之一的，市容和环境卫生行政主管部门除责令其纠正违法行为，采取补救措施外，并可处以罚款：
（一）单位和个人擅自在政府规定的临街建筑物和设施上钉挂、拴挂有碍市容观瞻的物品或在道路及其两侧种植农作物、堆放各种物料、设置加工场点的；
（二）户外广告、牌匾、标语等不符合规定要求或擅自在城市建筑物、构筑物和其它市政公用设施及树木上书写、刻画、贴挂各类标语、广告的；
（三）经批准设置的临时建筑物未按规定的标准和要求进行景点式美化或超占面积及在外设置柜台、堆放物品的；
（四）经批准设置的摊点未使用规定式样的经营设施、围挡或遮阳伞的；
（五）单位和个人未在规定的地点倾倒垃圾、残土、污水、粪便及随地吐痰、便溺的。
任一情形 · 「违反本条例有下列行为之一的，市容和环境卫生行政主管部门除责令其纠正违法行为，采取补救措施外，并可处以罚款：」
-/
def check_04c0d6be4552_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_04c0d6be4552_37 (x1 x2 x3 x4 x5 : Bool) :
    check_04c0d6be4552_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_04c0d6be4552_37, and_assoc]
example : (check_04c0d6be4552_37 false false false false false, check_04c0d6be4552_37 false false false false true, check_04c0d6be4552_37 true false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第十五条　公有房屋承租人必须严格履行租约规定，按月交纳租金。
承租人有下列行为之一的，出租人有权终止租赁合同，收回公有房屋使用权，并可索赔损失：
（一）将承租的房屋擅自转租、转让、转借他人或擅自调换使用的；
（二）擅自拆改房屋结构、改变房屋用途的；
（三）无正当理由拖欠房租累计六个月以上的；
（四）住宅用房无正当理由闲置房屋六个月以上的；
（五）利用承租房屋进行非法活动的；
（六）故意损坏公有房屋的；
（七）擅自买卖公有房屋使用权的；
（八）其他严重损害出租人权益的。
任一情形 · 「承租人有下列行为之一的，出租人有权终止租赁合同，收回公有房屋使用权，并可索赔损失：」
-/
def check_0b7d940cc60a_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0b7d940cc60a_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0b7d940cc60a_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0b7d940cc60a_15, and_assoc]
example : (check_0b7d940cc60a_15 false false false false false false false false, check_0b7d940cc60a_15 false false false false false false false true, check_0b7d940cc60a_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第三十四条　违反本条例第十三条规定，未经房产行政主管部门资质认证擅自实行物业管理的，由房产行政主管部门责令限期改正，并处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_0b7d940cc60a_34 := inBand 500000 1000000
theorem rule_0b7d940cc60a_34 (fen : Nat) :
    check_0b7d940cc60a_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0b7d940cc60a_34 499999, check_0b7d940cc60a_34 500000, check_0b7d940cc60a_34 1000000, check_0b7d940cc60a_34 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第三十五条　违反本条例第十四条规定，涂改《公有住房租赁证》或者《国有非住宅房产使用证》的，其证书无效，由房产行政主管部门没收其证书，并可对当事人处以1000元以上1万元以下的罚款。
伪造《公有住房租赁证》或者《国有非住宅房产使用证》的，由房产行政主管部门没收其伪造的证书及非法所得，并可对当事人处以1万元以上3万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_0b7d940cc60a_35 := inBand 100000 1000000
theorem rule_0b7d940cc60a_35 (fen : Nat) :
    check_0b7d940cc60a_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0b7d940cc60a_35 99999, check_0b7d940cc60a_35 100000, check_0b7d940cc60a_35 1000000, check_0b7d940cc60a_35 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第四十条　违反本条例第三十条规定，未经房产行政主管部门资质认证或年审的中介服务机构或中介服务人员，擅自从事房产中介业务活动的，由房产行政主管部门责令停止房产中介业务活动，没收违法所得，并处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_0b7d940cc60a_40 := inBand 100000 500000
theorem rule_0b7d940cc60a_40 (fen : Nat) :
    check_0b7d940cc60a_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0b7d940cc60a_40 99999, check_0b7d940cc60a_40 100000, check_0b7d940cc60a_40 500000, check_0b7d940cc60a_40 500001) =
    (false, true, true, false) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第九条　未经批准，任何单位和个人不得擅自挖掘城市道路。
因工程建设需要挖掘城市道路的，挖掘单位应当提交自然资源部门批准签发的文件和有关设计文件，经市或者区市政管理部门和公安交通管理部门现场勘查、确认并依法批准，方可按照规定挖掘。
市或者区市政管理部门应当自受理城市道路挖掘申请之日起五个工作日内，作出决定。准予挖掘的，应当依法核发市政设施建设类施工许可证。
工作日数余量 · 「自受理城市道路挖掘申请之日起五个工作日内」
-/
def check_b94fc1686d07_9 := remaining .workday 5
theorem rule_b94fc1686d07_9 (used : Nat) :
    (∃ r : Int, check_b94fc1686d07_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b94fc1686d07_9 .workday 4, check_b94fc1686d07_9 .workday 5, check_b94fc1686d07_9 .workday 6, check_b94fc1686d07_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第十条　区市政管理部门批准挖掘城市道路的，应当接受市市政管理部门的监督、指导，并在作出许可决定之日起两个工作日内，将相关批准材料报送市市政管理部门备案。
区市政管理部门应当于每年一月中旬前向市市政管理部门报送上一年度道路挖掘路段、面积、次数等基本情况。
工作日数余量 · 「两个工作日内」
-/
def check_b94fc1686d07_10 := remaining .workday 2
theorem rule_b94fc1686d07_10 (used : Nat) :
    (∃ r : Int, check_b94fc1686d07_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_b94fc1686d07_10 .workday 1, check_b94fc1686d07_10 .workday 2, check_b94fc1686d07_10 .workday 3, check_b94fc1686d07_10 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第三十五条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起三个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向市、县（市）人民政府价格主管部门、燃气主管部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十个工作日内予以处理。
工作日数余量 · 「自收到查询申请之日起三个工作日内」
-/
def check_8474f0cee302_35 := remaining .workday 3
theorem rule_8474f0cee302_35 (used : Nat) :
    (∃ r : Int, check_8474f0cee302_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8474f0cee302_35 .workday 2, check_8474f0cee302_35 .workday 3, check_8474f0cee302_35 .workday 4, check_8474f0cee302_35 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第五十六条　违反本条例第二十九条规定，瓶装燃气经营者有下列情形之一的，由燃气主管部门或者其他相关部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；涉嫌犯罪的，依法移送有关机关处理：
（一）向未签订供用气合同的燃气用户提供瓶装燃气的；
（二）向餐饮用户提供气液两用瓶装燃气的；
（三）存放气瓶的场所与公共建筑和居民住宅建筑的距离不符合国家和省规定的安全要求的；
（四）在充装后的燃气气瓶上未标明充装单位和服务电话的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8474f0cee302_56 := inBand 1000000 10000000
theorem rule_8474f0cee302_56 (fen : Nat) :
    check_8474f0cee302_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8474f0cee302_56 999999, check_8474f0cee302_56 1000000, check_8474f0cee302_56 10000000, check_8474f0cee302_56 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文
第三十三条　禁止下列损害城镇绿化的行为：
（一）践踏草坪、穿行绿篱、爬树、摇树、攀枝、折枝采花、采果或者在树木上刻划、张贴、钉钉子；
（二）扒剥树皮，在树木上架电线、拴绳挂物或者拴系牲畜，绿地用火，占压绿地或者绿化设施停放车辆、擅自设置临时商亭、搭棚或者摆放摊点；
（三）在施工等作业时借用树木作为支撑物或者固定物；
（四）以水泥、沥青等硬化树穴，向树穴或者绿地内倾倒热水、污水、污油、垃圾、含有融雪剂的残雪等影响植物生长的有害物质；
（五）在绿地内擅自设置广告牌、排烟设施等建筑物、构筑物；
（六）在绿地内采石、挖砂、取土、建坟、养殖放牧或者种植农作物；
（七）损坏绿化设施及其他损害绿化的行为。
禁止行为 · 「禁止下列损害城镇绿化的行为：」
-/
def check_b6151985deb4_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b6151985deb4_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b6151985deb4_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b6151985deb4_33, and_assoc]
example : (check_b6151985deb4_33 false false false false false false false, check_b6151985deb4_33 false false false false false false true, check_b6151985deb4_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文
第四十一条　违反本条例第二十六条规定，对不服从公共绿地管理单位管理的商业、服务摊点，可由城市管理行政执法主管部门给予警告，并可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b6151985deb4_41 := inBand 10000 50000
theorem rule_b6151985deb4_41 (fen : Nat) :
    check_b6151985deb4_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b6151985deb4_41 9999, check_b6151985deb4_41 10000, check_b6151985deb4_41 50000, check_b6151985deb4_41 50001) =
    (false, true, true, false) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文
第四十四条　违反本条例第三十三条规定，有下列行为之一的，由城市管理行政执法主管部门责令停止违法行为、恢复原状、赔偿损失，并可以按照下列规定处以罚款：
（一）践踏草坪、穿行绿篱、攀枝、折枝采花、采果或者在树木上刻划、张贴、钉钉子，在树木上架电线、拴绳挂物或者拴系牲畜的，处以五十元罚款；
（二）占压绿地或者绿化设施停放车辆损坏花草树木的，处以一百元罚款；
（三）扒剥树皮，绿地内擅自设置临时商亭、搭棚或者摆放摊点的，处以二百元罚款；
（四）在施工等作业时借用树木作为支撑物或者固定物的，处以五百元以上一千元以下罚款；
（五）以水泥、沥青等硬化树穴，向树穴或者绿地内倾倒热水、污水、污油、垃圾、含有融雪剂的残雪等影响植物生长的有害物质的，处以一千元以上二千元以下罚款；
（六）在绿地内擅自设置广告牌、排烟设施等建筑物、构筑物，以及采石、挖砂、取土、建坟、用火或者擅自种植农作物的，处以二千元以上五千元以下罚款；
（七）损坏绿化设施的，处该绿化设施价值三倍的罚款。
任一情形 · 「违反本条例第三十三条规定，有下列行为之一的，由城市管理行政执法主管部门责令停止违法行为、恢复原状、赔偿损失，并可以按照下列规定处以罚款：」
-/
def check_b6151985deb4_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b6151985deb4_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b6151985deb4_44 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b6151985deb4_44, and_assoc]
example : (check_b6151985deb4_44 false false false false false false false, check_b6151985deb4_44 false false false false false false true, check_b6151985deb4_44 true false false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文
第二十二条　禁止下列破坏或者危害工业遗产的行为：
（一）在工业遗产或者保护设施上涂污、刻划、张贴、攀登等；
（二）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施或者擅自进入未开放区域；
（三）违规采矿、采砂、采石、取土、打井、挖建沟渠池塘、深翻土地等改变地形地貌的行为；
（四）违规倾倒、堆放垃圾、污水等废物；
（五）擅自迁移、拆除工业遗产；
（六）其他破坏工业遗产保护的行为。
禁止行为 · 「禁止下列破坏或者危害工业遗产的行为：」
-/
def check_217b2e9e0490_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_217b2e9e0490_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_217b2e9e0490_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_217b2e9e0490_22, and_assoc]
example : (check_217b2e9e0490_22 false false false false false false, check_217b2e9e0490_22 false false false false false true, check_217b2e9e0490_22 true false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文
第三十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_217b2e9e0490_36 := reached 20210501
theorem rule_217b2e9e0490_36 (d : Nat) (h : check_217b2e9e0490_36 d) (later : Nat) (le : d ≤ later) :
    check_217b2e9e0490_36 later := reached_later h le
example : ¬ check_217b2e9e0490_36 20210430 ∧ check_217b2e9e0490_36 20210501 := by
  unfold check_217b2e9e0490_36 reached
  decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十条　违反本条例规定，建设单位未依法报批，或者未依照本条例有关规定重新报批或者报请重新审核生态环境影响报告书、报告表，建设项目生态环境影响报告书、报告表未经批准或者未经原审批部门重新审核同意，擅自开工建设的，由生态环境主管部门责令其停止建设，并可以责令恢复原状，报批、审核类型为生态环境影响报告书的，处二十万元以上一百万元以下的罚款，情节严重的，处一百万元以上一千万元以下的罚款；报批、审核类型为生态环境影响报告表的，处十万元以上五十万元以下的罚款，情节严重的，处五十万元以上五百万元以下的罚款。
生态环境保护设施未与主体工程同时设计、同时施工、同时投产使用，或者生态环境保护设施未建成、未达到规定要求即投入生产、使用的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二十万元以上一百万元以下的罚款，拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一百万元以上一千万元以下的罚款」
-/
def check_d40a66d9fc36_30 := inBand 100000000 1000000000
theorem rule_d40a66d9fc36_30 (fen : Nat) :
    check_d40a66d9fc36_30 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 900000000 :=
  offset_iff 100000000 1000000000 fen (by decide)
example : (check_d40a66d9fc36_30 99999999, check_d40a66d9fc36_30 100000000, check_d40a66d9fc36_30 1000000000, check_d40a66d9fc36_30 1000000001) =
    (false, true, true, false) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十一条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查和突发生态环境事件调查处理，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处五万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d40a66d9fc36_31 := inBand 5000000 20000000
theorem rule_d40a66d9fc36_31 (fen : Nat) :
    check_d40a66d9fc36_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d40a66d9fc36_31 4999999, check_d40a66d9fc36_31 5000000, check_d40a66d9fc36_31 20000000, check_d40a66d9fc36_31 20000001) =
    (false, true, true, false) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十二条　违反本条例规定，建设单位未将污染防治所需资金列入工程造价的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，处十万元以上一百万元以下的罚款，责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d40a66d9fc36_32 := inBand 2000000 10000000
theorem rule_d40a66d9fc36_32 (fen : Nat) :
    check_d40a66d9fc36_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d40a66d9fc36_32 1999999, check_d40a66d9fc36_32 2000000, check_d40a66d9fc36_32 10000000, check_d40a66d9fc36_32 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十三条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
其他有关主管部门可以根据相应法律、法规进行处理。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_d40a66d9fc36_33 := inBand 200000 2000000
theorem rule_d40a66d9fc36_33 (fen : Nat) :
    check_d40a66d9fc36_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d40a66d9fc36_33 199999, check_d40a66d9fc36_33 200000, check_d40a66d9fc36_33 2000000, check_d40a66d9fc36_33 2000001) =
    (false, true, true, false) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十四条　违反本条例规定，拒不执行停止工地土石方作业或者建（构）筑物拆除施工等重污染天气应对措施的，由市、县（市）区人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d40a66d9fc36_34 := inBand 1000000 10000000
theorem rule_d40a66d9fc36_34 (fen : Nat) :
    check_d40a66d9fc36_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d40a66d9fc36_34 999999, check_d40a66d9fc36_34 1000000, check_d40a66d9fc36_34 10000000, check_d40a66d9fc36_34 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十六条　违反本条例规定，易产生扬尘污染的物料堆放场所未按要求采取扬尘污染防治措施的，由生态环境等主管部门责令限期改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d40a66d9fc36_36 := inBand 1000000 10000000
theorem rule_d40a66d9fc36_36 (fen : Nat) :
    check_d40a66d9fc36_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d40a66d9fc36_36 999999, check_d40a66d9fc36_36 1000000, check_d40a66d9fc36_36 10000000, check_d40a66d9fc36_36 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文
第六条　在技术交易活动中禁止下列行为：
（一）侵犯他人知识产权；
（二）以欺诈、胁迫手段订立技术合同；
（三）订立假技术合同；
（四）作虚假宣传；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中禁止下列行为：」
-/
def check_2b88db53c693_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b88db53c693_6 (x1 x2 x3 x4 x5 : Bool) :
    check_2b88db53c693_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b88db53c693_6, and_assoc]
example : (check_2b88db53c693_6 false false false false false, check_2b88db53c693_6 false false false false true, check_2b88db53c693_6 true false false false false) =
    (false, true, true) := by decide

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文
第二十条　承办单位有下列情形之一，由热线主管部门进行督办：
（一）超出办理时限未办理的；
（二）诉求人多次或者集中反映且承办单位未作出合理处置的；
（三）属于职责范围但拒不接收转办事项的；
（四）热线知识库更新不及时或者更新内容不符合要求的；
（五）其他需要督办的事项。
任一情形 · 「承办单位有下列情形之一，由热线主管部门进行督办：」
-/
def check_91d11344c4e4_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_91d11344c4e4_20 (x1 x2 x3 x4 x5 : Bool) :
    check_91d11344c4e4_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_91d11344c4e4_20, and_assoc]
example : (check_91d11344c4e4_20 false false false false false, check_91d11344c4e4_20 false false false false true, check_91d11344c4e4_20 true false false false false) =
    (false, true, true) := by decide

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文
第三十一条　热线主管部门、热线工作机构、承办单位及其工作人员，有下列情形之一，依据有关法律法规和规定予以处理：
（一）对诉求人服务态度恶劣、作风粗暴，或对诉求人实施威胁、刁难或者打击报复，非法干扰诉求人正常生活、生产经营活动的；
（二）对法定职责范围内的诉求事项拒不办理，或者推诿、拖延办理的；
（三）办理诉求事项虚报、瞒报或者虚假办结的；
（四）泄露国家秘密、工作秘密、商业秘密、个人隐私或者有关个人信息的；
（五）无正当理由，未及时听取诉求人诉求或者处理意见未及时告知诉求人的，未按时办理或者未反馈意见的；
（六）其他违反法律、法规和国家有关规定的行为。
任一情形 · 「热线主管部门、热线工作机构、承办单位及其工作人员，有下列情形之一，依据有关法律法规和规定予以处理：」
-/
def check_91d11344c4e4_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_91d11344c4e4_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_91d11344c4e4_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_91d11344c4e4_31, and_assoc]
example : (check_91d11344c4e4_31 false false false false false false, check_91d11344c4e4_31 false false false false false true, check_91d11344c4e4_31 true false false false false false) =
    (false, true, true) := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第五十条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_b1296230f444_50 := reached 20210501
theorem rule_b1296230f444_50 (d : Nat) (h : check_b1296230f444_50 d) (later : Nat) (le : d ≤ later) :
    check_b1296230f444_50 later := reached_later h le
example : ¬ check_b1296230f444_50 20210430 ∧ check_b1296230f444_50 20210501 := by
  unfold check_b1296230f444_50 reached
  decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文
第三十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7edc535ebdf6_35 := reached 20250301
theorem rule_7edc535ebdf6_35 (d : Nat) (h : check_7edc535ebdf6_35 d) (later : Nat) (le : d ≤ later) :
    check_7edc535ebdf6_35 later := reached_later h le
example : ¬ check_7edc535ebdf6_35 20250228 ∧ check_7edc535ebdf6_35 20250301 := by
  unfold check_7edc535ebdf6_35 reached
  decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第十五条　物业管理区域划分、调整等按照国家、省有关规定执行。
物业管理区域内的全体业主组成业主大会，选举产生业主委员会。业主大会和业主委员会代表和维护全体业主在物业管理活动中的合法权益。
物业管理区域具备法律、法规规定的业主大会成立条件的，所在地的街道办事处、乡镇人民政府，应当在条件具备后及时组织成立业主大会筹备组，筹备成立业主大会。筹备组应当自成立之日起六十日内筹备召开首次业主大会会议，所在地的县（市）区住房和城乡建设行政主管部门应当给予指导。
首次业主大会会议筹备经费根据物业管理区域规模、业主人数和建筑面积等因素确定，由建设单位承担。建设单位应当在物业交付前，将筹备经费交由街道办事处、乡镇人民政府管理，由筹备组使用。
筹备组应当在首次业主大会会议召开后，及时将筹备经费的使用情况向全体业主公布，接受监督。筹备经费的结余部分应当纳入专项维修资金或者根据业主大会的决定使用。筹备组在业主大会成立后自行解散。
日数余量 · 「自成立之日起六十日内」
-/
def check_88c5a80c8c16_15 := remaining .day 60
theorem rule_88c5a80c8c16_15 (used : Nat) :
    (∃ r : Int, check_88c5a80c8c16_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_88c5a80c8c16_15 .day 59, check_88c5a80c8c16_15 .day 60, check_88c5a80c8c16_15 .day 61, check_88c5a80c8c16_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第二十四条　物业管理委员会由街道办事处、乡镇人民政府、居（村）民委员会、建设单位和业主代表组成，人数应当为七人以上十五人以下的单数，业主代表的人数不得少于总人数的二分之一。建设单位未指派人员参加的，不影响物业管理委员会的成立。
业主代表人选由街道办事处、乡镇人民政府通过听取业主意见、召开座谈会等方式,在自愿参加的业主中推荐产生。街道办事处、乡镇人民政府应当在物业管理委员会成立前,在物业管理区域内显著位置公示业主代表人选，公示时间不得少于十五日。业主有异议的，可以向街道办事处、乡镇人民政府提出。
物业管理委员会主任由街道办事处、乡镇人民政府指派的代表担任，副主任由街道办事处、乡镇人民政府指定的业主担任。街道办事处、乡镇人民政府应当自物业管理委员会成立后,将其成员名单和工作职责在物业管理区域内显著位置进行公布。
物业管理委员会应当自成立之日起三十日内将成立情况书面告知所在地县（市）区住房和城乡建设行政主管部门。
日数余量 · 「自成立之日起三十日内」
-/
def check_88c5a80c8c16_24 := remaining .day 30
theorem rule_88c5a80c8c16_24 (used : Nat) :
    (∃ r : Int, check_88c5a80c8c16_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_88c5a80c8c16_24 .day 29, check_88c5a80c8c16_24 .day 30, check_88c5a80c8c16_24 .day 31, check_88c5a80c8c16_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第二十五条　物业管理委员会的任期一般不超过二年；期满仍未成立业主大会或者选举产生业主委员会的，由街道办事处、乡镇人民政府重新组建物业管理委员会。
物业管理委员会应当自业主委员会依法备案之日起解散，并于七日内与业主委员会办理相关资料及财物移交手续。
业主有权监督物业管理委员会的工作，物业管理委员会应当及时向业主公开物业管理相关信息，接受街道办事处、乡镇人民政府的指导和监督。
日数余量 · 「七日内」
-/
def check_88c5a80c8c16_25 := remaining .day 7
theorem rule_88c5a80c8c16_25 (used : Nat) :
    (∃ r : Int, check_88c5a80c8c16_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_88c5a80c8c16_25 .day 6, check_88c5a80c8c16_25 .day 7, check_88c5a80c8c16_25 .day 8, check_88c5a80c8c16_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第三十九条　违反本条例第二十四条规定，未在指定的地点分类投放生活垃圾的，由市、县（市）区环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人依法处以罚款。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由市、县（市）区环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_6b4fdfd03549_39 := inBand 5000000 50000000
theorem rule_6b4fdfd03549_39 (fen : Nat) :
    check_6b4fdfd03549_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6b4fdfd03549_39 4999999, check_6b4fdfd03549_39 5000000, check_6b4fdfd03549_39 50000000, check_6b4fdfd03549_39 50000001) =
    (false, true, true, false) := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第四十条　违反本条例第三十条规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款；对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6b4fdfd03549_40 := inBand 10000000 100000000
theorem rule_6b4fdfd03549_40 (fen : Nat) :
    check_6b4fdfd03549_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6b4fdfd03549_40 9999999, check_6b4fdfd03549_40 10000000, check_6b4fdfd03549_40 100000000, check_6b4fdfd03549_40 100000001) =
    (false, true, true, false) := by decide

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文
第十四条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_4ef32c379922_14 := reached 20240701
theorem rule_4ef32c379922_14 (d : Nat) (h : check_4ef32c379922_14 d) (later : Nat) (le : d ≤ later) :
    check_4ef32c379922_14 later := reached_later h le
example : ¬ check_4ef32c379922_14 20240630 ∧ check_4ef32c379922_14 20240701 := by
  unfold check_4ef32c379922_14 reached
  decide

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文
第五十二条　科学技术人员有下列行为之一的，除依法承担法律责任外，取消直接责任人员申报科学技术项目和科学技术奖励资格：
（一）采用欺骗手段获取科学技术项目或者科学技术奖励的；
（二）采用剽窃、篡改、假冒等方式侵害他人专利权、著作权和其他科学技术成果，或者在科学技术活动中弄虚作假的；
（三）泄露国家科学技术秘密的；
（四）违反法律、法规规定的其他行为。
任一情形 · 「科学技术人员有下列行为之一的，除依法承担法律责任外，取消直接责任人员申报科学技术项目和科学技术奖励资格：」
-/
def check_fa3276c16b72_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa3276c16b72_52 (x1 x2 x3 x4 : Bool) :
    check_fa3276c16b72_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa3276c16b72_52, and_assoc]
example : (check_fa3276c16b72_52 false false false false, check_fa3276c16b72_52 false false false true, check_fa3276c16b72_52 true false false false) =
    (false, true, true) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十条　水行政主管部门和城市节约用水行政主管部门的工作人员在节约用水管理工作中，有下列行为之一的，依法给予行政处分：
（一）未按规定的条件和程序，核定计划用水指标的；
（二）未按规定的标准收取超定额累进加价水费的；
（三）发现用水单位和个人的用水违法行为不予查处的。
任一情形 · 「水行政主管部门和城市节约用水行政主管部门的工作人员在节约用水管理工作中，有下列行为之一的，依法给予行政处分：」
-/
def check_28f13bc2917b_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28f13bc2917b_30 (x1 x2 x3 : Bool) :
    check_28f13bc2917b_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28f13bc2917b_30, and_assoc]
example : (check_28f13bc2917b_30 false false false, check_28f13bc2917b_30 false false true, check_28f13bc2917b_30 true false false) =
    (false, true, true) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十一条　新建、改建、扩建的建设项目未按规定配套建设节约用水设施的，由水行政主管部门或者城市节约用水行政主管部门依据职权责令停止使用，限期改正，处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_28f13bc2917b_31 := inBand 5000000 10000000
theorem rule_28f13bc2917b_31 (fen : Nat) :
    check_28f13bc2917b_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_28f13bc2917b_31 4999999, check_28f13bc2917b_31 5000000, check_28f13bc2917b_31 10000000, check_28f13bc2917b_31 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十二条　生产、销售和在生产经营中使用国家明令淘汰的技术落后、耗水量高的工艺、设备和产品的，由市、县人民政府经济主管部门责令停止生产、销售或者使用，处以2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_28f13bc2917b_32 := inBand 2000000 10000000
theorem rule_28f13bc2917b_32 (fen : Nat) :
    check_28f13bc2917b_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_28f13bc2917b_32 1999999, check_28f13bc2917b_32 2000000, check_28f13bc2917b_32 10000000, check_28f13bc2917b_32 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十三条　单位用户擅自停止使用已建成的节约用水设施的，由水行政主管部门或者城市节约用水行政主管部门依据职权责令限期改正，逾期未改正的，处以5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_28f13bc2917b_33 := inBand 500000 2000000
theorem rule_28f13bc2917b_33 (fen : Nat) :
    check_28f13bc2917b_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_28f13bc2917b_33 499999, check_28f13bc2917b_33 500000, check_28f13bc2917b_33 2000000, check_28f13bc2917b_33 2000001) =
    (false, true, true, false) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十四条　经营洗浴、水上娱乐和健身、洗车等耗水量高的企业未按规定安装节约用水设施或者节约用水工艺不符合国家规定的，由水行政主管部门或者城市节约用水行政主管部门依据职权责令停止使用，限期改正，并处以2000元以上5000元以下的罚款。
罚款区间 · 「2000元以上5000元以下的罚款」
-/
def check_28f13bc2917b_34 := inBand 200000 500000
theorem rule_28f13bc2917b_34 (fen : Nat) :
    check_28f13bc2917b_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_28f13bc2917b_34 199999, check_28f13bc2917b_34 200000, check_28f13bc2917b_34 500000, check_28f13bc2917b_34 500001) =
    (false, true, true, false) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第三十五条　违反本条例规定，供水企业、自建供水设施和房产管理单位及单位用户对供水设施管理或者维修不善造成浪费用水的，由水行政主管部门或者城市节约用水行政主管部门依据职权责令停止违法行为，限期改正，逾期未改正的，每处处以500元以上1000元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_28f13bc2917b_35 := inBand 50000 100000
theorem rule_28f13bc2917b_35 (fen : Nat) :
    check_28f13bc2917b_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_28f13bc2917b_35 49999, check_28f13bc2917b_35 50000, check_28f13bc2917b_35 100000, check_28f13bc2917b_35 100001) =
    (false, true, true, false) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文
第二十五条　违反本条例第七条规定，在风景区内从事禁止范围以外的建设活动，未经管委会审核的，由管委会责令停止建设，限期拆除，对个人处以2万元以上5万元以下的罚款；对单位处以20万元以上50万元以下的罚款。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_f9b6e26766b2_25 := inBand 2000000 5000000
theorem rule_f9b6e26766b2_25 (fen : Nat) :
    check_f9b6e26766b2_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f9b6e26766b2_25 1999999, check_f9b6e26766b2_25 2000000, check_f9b6e26766b2_25 5000000, check_f9b6e26766b2_25 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文
第二十七条　违反本条例第十六条第一款规定，未经管委会审核，在风景区内进行下列活动的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处5万元以上10万元以下的罚款；情节严重的并处10万元以上20万元以下的罚款:
（一）设置、张贴商业广告；
（二）举办大型游乐等活动；
（三）改变水资源、水环境自然状态的活动；
（四）其他影响生态和景观的活动。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_f9b6e26766b2_27 := inBand 5000000 10000000
theorem rule_f9b6e26766b2_27 (fen : Nat) :
    check_f9b6e26766b2_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9b6e26766b2_27 4999999, check_f9b6e26766b2_27 5000000, check_f9b6e26766b2_27 10000000, check_f9b6e26766b2_27 10000001) =
    (false, true, true, false) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文
第二十八条　违反本条例第十九条规定，不及时清运垃圾，排放残土，倾倒、填埋垃圾及其他废弃物的，由管委会责令停止违法行为，恢复原状，并处以50元罚款；情节严重，造成景观、植被、地形地貌严重破坏的，处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_f9b6e26766b2_28 := inBand 100000 1000000
theorem rule_f9b6e26766b2_28 (fen : Nat) :
    check_f9b6e26766b2_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f9b6e26766b2_28 99999, check_f9b6e26766b2_28 100000, check_f9b6e26766b2_28 1000000, check_f9b6e26766b2_28 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文
第三十条　违反本条例第二十三条规定，进行开山、采石、开矿、修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，由管委会责令其停止违法行为，恢复原状或者限期拆除，没收违法所得，并处以50万元以上100万元以下的罚款；进行挖沙、取土、修坟立碑等破坏景观、植被、地形地貌活动的，由管委会责令其停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处以1000元以上1万元以下的罚款。
罚款区间 · 「50万元以上100万元以下的罚款」
-/
def check_f9b6e26766b2_30 := inBand 50000000 100000000
theorem rule_f9b6e26766b2_30 (fen : Nat) :
    check_f9b6e26766b2_30 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f9b6e26766b2_30 49999999, check_f9b6e26766b2_30 50000000, check_f9b6e26766b2_30 100000000, check_f9b6e26766b2_30 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
