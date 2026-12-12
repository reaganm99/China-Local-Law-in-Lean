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

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第十六条　单位录用或者调入职工的，应当自职工录用或者调入之日起30日内到市住房公积金管理中心办理缴存登记，并自登记之日起20日内，为职工办理住房公积金账户设立或者转移手续。
日数余量 · 「自职工录用或者调入之日起30日内」
-/
def check_9910a0d76cfa_16 := remaining .day 30
theorem rule_9910a0d76cfa_16 (used : Nat) :
    (∃ r : Int, check_9910a0d76cfa_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9910a0d76cfa_16 .day 29, check_9910a0d76cfa_16 .day 30, check_9910a0d76cfa_16 .day 31, check_9910a0d76cfa_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第二十三条　单位发生合并、分立、改制、撤销、破产、解散等情形的，应当为职工补缴以前欠缴（包括未缴和少缴）的住房公积金。单位合并、分立或者改制时无力补缴住房公积金的，应当明确住房公积金缴存责任主体，才能办理合并、分立或者改制等有关事项。破产的企业，所欠职工的住房公积金本息，应当依法优先予以清偿，缴入职工住房公积金账户。撤销、解散的单位，所欠职工的住房公积金本息，比照所欠职工工资优先予以偿还，缴入职工住房公积金账户。
单位应当自签订合并、分立协议或者作出改制决定之日起30日内，到市住房公积金管理中心办理住房公积金账户转移手续。由市住房公积金管理中心对职工住房公积金实行集中封存。
单位撤销、解散、破产的，原单位或者清算组织应当自发生上述情形之日起30日内到市住房公积金管理中心办理备案手续，在明确其欠缴住房公积金的补缴责任后，方可办理有关手续，并在清理完毕前为单位职工办理住房公积金账户转移手续。由市住房公积金管理中心对职工住房公积金实行集中封存。
日数余量 · 「自签订合并、分立协议或者作出改制决定之日起30日内」
-/
def check_9910a0d76cfa_23 := remaining .day 30
theorem rule_9910a0d76cfa_23 (used : Nat) :
    (∃ r : Int, check_9910a0d76cfa_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9910a0d76cfa_23 .day 29, check_9910a0d76cfa_23 .day 30, check_9910a0d76cfa_23 .day 31, check_9910a0d76cfa_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第二十五条　职工与原单位终止或者解除劳动关系后即被新单位录用的，原单位应当自劳动关系终止或者解除之日起30日内，将职工住房公积金账户转移到新单位。
职工与原单位终止或者解除劳动关系后尚未被新单位录用的，原单位应当自劳动关系终止或者解除之日起30日内，到市住房公积金管理中心为职工办理住房公积金账户转移手续。由市住房公积金管理中心对职工住房公积金账户实行集中封存；职工被新单位录用后，新单位应当自录用之日起30日内，为职工办理住房公积金账户转移手续。
单位与职工中断工资关系但仍保留劳动关系的，单位应当自中断工资关系之日起30日内，到市住房公积金管理中心办理职工住房公积金账户封存手续，待工资关系恢复时，再办理启封手续。
日数余量 · 「自录用之日起30日内」
-/
def check_9910a0d76cfa_25 := remaining .day 30
theorem rule_9910a0d76cfa_25 (used : Nat) :
    (∃ r : Int, check_9910a0d76cfa_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9910a0d76cfa_25 .day 29, check_9910a0d76cfa_25 .day 30, check_9910a0d76cfa_25 .day 31, check_9910a0d76cfa_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第二十七条　缴存住房公积金的职工，在购买、建造、翻建、大修自住住房时，可以向市住房公积金管理中心申请住房公积金贷款。市住房公积金管理中心应当自受理申请之日起15日内作出可否准予贷款的决定，并通知申请人。
申请住房公积金贷款，应当提供担保。担保的形式包括抵押、质押、保证。
日数余量 · 「自受理申请之日起15日内」
-/
def check_9910a0d76cfa_27 := remaining .day 15
theorem rule_9910a0d76cfa_27 (used : Nat) :
    (∃ r : Int, check_9910a0d76cfa_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9910a0d76cfa_27 .day 14, check_9910a0d76cfa_27 .day 15, check_9910a0d76cfa_27 .day 16, check_9910a0d76cfa_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第三十五条　职工、单位有权查询本人、本单位住房公积金的缴存、提取情况，市住房公积金管理中心不得拒绝。
职工对住房公积金账户内的存储余额有异议的，可以申请单位复核；对复核结果有异议的，可以申请市住房公积金管理中心重新复核。市住房公积金管理中心应当自收到申请之日起5日内给予书面答复。
日数余量 · 「自收到申请之日起5日内」
-/
def check_9910a0d76cfa_35 := remaining .day 5
theorem rule_9910a0d76cfa_35 (used : Nat) :
    (∃ r : Int, check_9910a0d76cfa_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9910a0d76cfa_35 .day 4, check_9910a0d76cfa_35 .day 5, check_9910a0d76cfa_35 .day 6, check_9910a0d76cfa_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文
第五十八条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_c7284fbcbe79_58 := reached 20231001
theorem rule_c7284fbcbe79_58 (d : Nat) (h : check_c7284fbcbe79_58 d) (later : Nat) (le : d ≤ later) :
    check_c7284fbcbe79_58 later := reached_later h le
example : ¬ check_c7284fbcbe79_58 20230930 ∧ check_c7284fbcbe79_58 20231001 := by
  unfold check_c7284fbcbe79_58 reached
  decide

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文
第三十一条　违反本办法，有下列行为之一的，由有关部门责令限期改正。逾期不改的，视情节轻重，给责任人行政处分，并处五百元以上二千元以下罚款：
（一）出租、出让学校用于教学的校舍、场地和设备用作非教学使用的，由教育行政部门予以处罚；
（二）在校园内从事以师生为消费对象的盈利性活动的，由教育行政部门予以处罚；
（三）营业性的电子游戏机、台球、歌舞厅、卡位ＯＫ厅以及其他中小学生和未成年人不宜进入的场所，未采取有效措施使中小学生进入的，由文化主管部门、工商行政管理部门和公安机关予以处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4a7065597de8_31 := inBand 50000 200000
theorem rule_4a7065597de8_31 (fen : Nat) :
    check_4a7065597de8_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4a7065597de8_31 49999, check_4a7065597de8_31 50000, check_4a7065597de8_31 200000, check_4a7065597de8_31 200001) =
    (false, true, true, false) := by decide

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文
第三十二条　违反本办法，有下列行为之一的，由有关部门令其停止经营活动，不停止的，除强制停止外，没收非法所得，并处非法所得数额的一至五倍罚款：
（一）在学校门前设立营业性电子游戏机、台球、歌舞厅、卡拉ＯＫ厅，以及其他中小学生和未成年人不宜进入场所的，由文化主管部门、工商行政管理部门和公安机关予以处罚；
（二）侵占、挤占学校校舍和场地，或者任意将学校用于教学的校舍和场地改作他用的，由教育行政部门予以处罚。
任一情形 · 「违反本办法，有下列行为之一的，由有关部门令其停止经营活动，不停止的，除强制停止外，没收非法所得，并处非法所得数额的一至五倍罚款：」
-/
def check_4a7065597de8_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4a7065597de8_32 (x1 x2 : Bool) :
    check_4a7065597de8_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4a7065597de8_32]
example : (check_4a7065597de8_32 false false, check_4a7065597de8_32 false true, check_4a7065597de8_32 true false) =
    (false, true, true) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第四十三条　违反本条例规定，有下列行为之一的，按下列规定处罚：
（一）未按国家规定标准建设社区公园的，按差额面积每平方米处以5000元以上1万元以下罚款；
（二）新建公园的绿化用地面积未达到公园陆地面积的65％的，按缺建面积每平方米处以100元以上500元以下罚款；
（三）公园建设项目设计方案未经批准进行建设或者擅自改变公园建设项目设计方案以及公园建设项目竣工后未按规定验收的，责令改正，可并处以1万元以上5万元以下罚款；
（四）改变无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观原有风貌和格局的，处以1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例规定，有下列行为之一的，按下列规定处罚：」
-/
def check_22daefde6d10_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22daefde6d10_43 (x1 x2 x3 x4 : Bool) :
    check_22daefde6d10_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22daefde6d10_43, and_assoc]
example : (check_22daefde6d10_43 false false false false, check_22daefde6d10_43 false false false true, check_22daefde6d10_43 true false false false) =
    (false, true, true) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第四十四条　违反本条例第十八条规定，有下列行为之一的，按下列规定处罚：
（一）擅自占用公园用地的，责令限期退出，恢复原状，并按照占用面积每平方米处以300元罚款；造成损失的，依法承担赔偿责任；
（二）擅自改变公园用地性质的，责令限期改正，恢复原状，并处以绿地建设费用四至五倍的罚款；
（三）擅自改变公园功能的，责令限期恢复功能，并处以1万元以上10万元以下罚款。
任一情形 · 「违反本条例第十八条规定，有下列行为之一的，按下列规定处罚：」
-/
def check_22daefde6d10_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_22daefde6d10_44 (x1 x2 x3 : Bool) :
    check_22daefde6d10_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_22daefde6d10_44, and_assoc]
example : (check_22daefde6d10_44 false false false, check_22daefde6d10_44 false false true, check_22daefde6d10_44 true false false) =
    (false, true, true) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第四十六条　违反本条例第四十条规定，按下列规定处罚：
（一）违反第一项规定的，责令停止违法行为，限期治理或者清理；造成后果的，可并处1000元以上1万元以下罚款；
（二）违反第二项、第八项、第十二项、第十三项规定的，责令改正；拒不改正的，可处以10元以上500元以下罚款；
（三）违反第三项规定，责令改正；拒不改正的，可处以50元以上500元以下罚款；造成后果的，依法承担民事责任或者刑事责任；
（四）违反第四项、第五项、第六项、第七项、第九项、第十项、第十一项、第十四项、第十五项规定的，责令改正；拒不改正的，可处以10元以上300元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_22daefde6d10_46 := inBand 100000 1000000
theorem rule_22daefde6d10_46 (fen : Nat) :
    check_22daefde6d10_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_22daefde6d10_46 99999, check_22daefde6d10_46 100000, check_22daefde6d10_46 1000000, check_22daefde6d10_46 1000001) =
    (false, true, true, false) := by decide

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文
第二十二条　违反本条例规定，有下列行为之一的，由相关行政主管部门依法给予处罚：
（一）擅自打井、挖泉、截流、引水的；
（二）将已污染含水层与未污染含水层地下水混合开采的；
（三）将勘探孔变更为水源井的。
任一情形 · 「违反本条例规定，有下列行为之一的，由相关行政主管部门依法给予处罚：」
-/
def check_d37420083469_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d37420083469_22 (x1 x2 x3 : Bool) :
    check_d37420083469_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d37420083469_22, and_assoc]
example : (check_d37420083469_22 false false false, check_d37420083469_22 false false true, check_d37420083469_22 true false false) =
    (false, true, true) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第四条　举行集会、游行、示威必须有负责人。有两名以上负责人的，应当确定一人为主要负责人。
有下列情形之一的，不能担任集会、游行、示威的负责人：
（一）被判处管制、缓刑以及假释、监外执行的；
（二）取保候审或者监视居住的。
任一情形 · 「有下列情形之一的，不能担任集会、游行、示威的负责人：」
-/
def check_833d1365f39a_4 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_833d1365f39a_4 (x1 x2 : Bool) :
    check_833d1365f39a_4 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_833d1365f39a_4]
example : (check_833d1365f39a_4 false false, check_833d1365f39a_4 false true, check_833d1365f39a_4 true false) =
    (false, true, true) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第十条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_833d1365f39a_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_833d1365f39a_10 (x1 x2 x3 x4 : Bool) :
    check_833d1365f39a_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_833d1365f39a_10, and_assoc]
example : (check_833d1365f39a_10 false false false false, check_833d1365f39a_10 false false false true, check_833d1365f39a_10 true false false false) =
    (false, true, true) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第十四条　对于经批准举行的集会、游行、示威，主管机关应当派出人民警察负责维护秩序，以保障集会、游行、示威的顺利进行。
遇有下列情形之一的，人民警察应当予以制止：
（一）以暴力、威胁手段扰乱集会、游行、示威的；
（二）聚众冲击集会、游行、示威队伍的；
（三）侮辱、诽谤参加集会、游行、示威人员的；
（四）以其他方法干扰集会、游行、示威正常进行的。
任一情形 · 「遇有下列情形之一的，人民警察应当予以制止：」
-/
def check_833d1365f39a_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_833d1365f39a_14 (x1 x2 x3 x4 : Bool) :
    check_833d1365f39a_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_833d1365f39a_14, and_assoc]
example : (check_833d1365f39a_14 false false false false, check_833d1365f39a_14 false false false true, check_833d1365f39a_14 true false false false) =
    (false, true, true) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文
第十五条　公安派出所应当自收到养犬申请之日起二个工作日内作出是否准予登记的决定。符合条件的，予以登记，并注册犬只标识；不符合条件的，不予登记，并书面说明理由。
工作日数余量 · 「自收到养犬申请之日起二个工作日内」
-/
def check_8d9d6755b5dc_15 := remaining .workday 2
theorem rule_8d9d6755b5dc_15 (used : Nat) :
    (∃ r : Int, check_8d9d6755b5dc_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_8d9d6755b5dc_15 .workday 1, check_8d9d6755b5dc_15 .workday 2, check_8d9d6755b5dc_15 .workday 3, check_8d9d6755b5dc_15 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文
第十九条　养犬人住所、联系方式变更的，应当自变更之日起十五日内到住所所在地的公安派出所办理变更登记。
犬只死亡或者失踪的，养犬人应当到住所所在地的公安派出所办理注销。
日数余量 · 「自变更之日起十五日内」
-/
def check_8d9d6755b5dc_19 := remaining .day 15
theorem rule_8d9d6755b5dc_19 (used : Nat) :
    (∃ r : Int, check_8d9d6755b5dc_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d9d6755b5dc_19 .day 14, check_8d9d6755b5dc_19 .day 15, check_8d9d6755b5dc_19 .day 16, check_8d9d6755b5dc_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文
第三十四条　开办犬只养殖场、犬只交易市场，从事犬只诊疗、美容等经营活动的，应当符合法律法规规定的动物防疫条件，依法办理营业执照，并在领取营业执照后七日内向公安机关备案。
日数余量 · 「七日内」
-/
def check_8d9d6755b5dc_34 := remaining .day 7
theorem rule_8d9d6755b5dc_34 (used : Nat) :
    (∃ r : Int, check_8d9d6755b5dc_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8d9d6755b5dc_34 .day 6, check_8d9d6755b5dc_34 .day 7, check_8d9d6755b5dc_34 .day 8, check_8d9d6755b5dc_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第二十二条　养老机构的名称、法定代表人或者主要负责人、服务范围等事项发生变更的，应当自变更之日起三十日内到原许可机关办理变更手续。
养老机构变更住所的，应当重新办理申请设立许可手续。
日数余量 · 「自变更之日起三十日内」
-/
def check_b05487710c02_22 := remaining .day 30
theorem rule_b05487710c02_22 (used : Nat) :
    (∃ r : Int, check_b05487710c02_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b05487710c02_22 .day 29, check_b05487710c02_22 .day 30, check_b05487710c02_22 .day 31, check_b05487710c02_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第六十三条　违反本条例规定，养老机构暂停或者终止服务未妥善安置收住老年人的，由实施许可的民政部门责令改正，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b05487710c02_63 := inBand 200000 1000000
theorem rule_b05487710c02_63 (fen : Nat) :
    check_b05487710c02_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b05487710c02_63 199999, check_b05487710c02_63 200000, check_b05487710c02_63 1000000, check_b05487710c02_63 1000001) =
    (false, true, true, false) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第六十四条　养老机构有下列行为之一的，由实施许可的民政部门责令改正；拒不改正的，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款：
（一）违反本条例规定，保障性养老机构无正当理由拒绝收住政府供养老年人的；
（二）违反本条例规定，养老机构发现其收住的老年人患有传染病或者严重精神障碍未依法采取相应措施、也未按照规定向住所地县（市、区）民政、卫生部门报告的；
（三）违反本条例规定，未与入住老年人或者其代理人签订服务合同的；
（四）违反本条例规定，未按照标准和规范配备管理人员、服务人员以及其他专业人员的；
（五）违反本条例规定，从事照料护理、康复医疗、社会工作等服务的专业技术人员不具备相应专业技术资质的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b05487710c02_64 := inBand 200000 1000000
theorem rule_b05487710c02_64 (fen : Nat) :
    check_b05487710c02_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b05487710c02_64 199999, check_b05487710c02_64 200000, check_b05487710c02_64 1000000, check_b05487710c02_64 1000001) =
    (false, true, true, false) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第六十五条　有下列行为之一的，由有关行政管理部门责令改正，并依照相关法律、法规规定予以处理：
（一）违反本条例规定，擅自改变养老机构建设用地用途的；
（二）违反本条例规定，新建居住区的建设单位未按照规划、建设要求和标准配套建设养老机构服务用房的；
（三）违反本条例规定，养老机构提供的饮食不符合食品安全有关要求的；
（四）违反本条例规定，散布、泄露入住老年人的个人信息与隐私，或者歧视、侮辱、虐待、遗弃入住老年人的。
任一情形 · 「有下列行为之一的，由有关行政管理部门责令改正，并依照相关法律、法规规定予以处理：」
-/
def check_b05487710c02_65 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b05487710c02_65 (x1 x2 x3 x4 : Bool) :
    check_b05487710c02_65 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b05487710c02_65, and_assoc]
example : (check_b05487710c02_65 false false false false, check_b05487710c02_65 false false false true, check_b05487710c02_65 true false false false) =
    (false, true, true) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第十六条　村民申请宅基地有下列情形之一的，不予批准：
（一）村民出卖、出租、赠与住宅后，再申请宅基地的；
（二）申请另址新建住房，未签订退出原有宅基地协议的；
（三）整户户口虽已合法迁入村级组织，但原籍宅基地未退出的；
（四）一户多宅的；
（五）虽符合分户条件，但当前户内人均宅基地面积达到或者超过五十平方米的；
（六）其他依法不予批准的情形。
任一情形 · 「村民申请宅基地有下列情形之一的，不予批准：」
-/
def check_76cfd516c917_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_76cfd516c917_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_76cfd516c917_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_76cfd516c917_16, and_assoc]
example : (check_76cfd516c917_16 false false false false false false, check_76cfd516c917_16 false false false false false true, check_76cfd516c917_16 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第十八条　村级组织收到申请后，应当在十日内提交本级农村集体经济组织成员（代表）会议讨论；组织进行公示，公示时间不少于五个工作日；对申请材料进行审查，审查时间不得超过五日。
审查通过的，由村级组织负责人在农村宅基地和建房（规划许可）申请表上签署意见，连同申请人提交的其他相关材料一并报送乡（镇）人民政府审核批准。
村级组织审查农村自建房的具体程序由县（市、区）人民政府按照有关法律法规规定和省有关办法规定。
日数余量 · 「十日内」
-/
def check_76cfd516c917_18 := remaining .day 10
theorem rule_76cfd516c917_18 (used : Nat) :
    (∃ r : Int, check_76cfd516c917_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_76cfd516c917_18 .day 9, check_76cfd516c917_18 .day 10, check_76cfd516c917_18 .day 11, check_76cfd516c917_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第三十五条　宅基地上农村自建房竣工后，建房人应当向乡（镇）人民政府申请宅基地和建房（规划许可）验收，乡（镇）人民政府应当自收到申请之日起十日内组织有关部门进行验收。经验收合格的，出具农村宅基地和建房（规划许可）验收意见表。
农村自建低层房屋建房人在房屋竣工之日起一个月内自行组织设计方、施工方、监理方等参建人员进行竣工验收，并在施工质量检查验收记录上签字盖章。建房人选用政府相关部门免费提供的设计通用图册内的设计图的，设计方无须参加竣工验收。
乡（镇）人民政府应当将相关验收资料归档留存，并报县（市、区）人民政府住房和城乡建设部门备案。
农村自建低层房屋经验收合格，方可使用。未经验收或者验收不合格的，不得使用。
日数余量 · 「自收到申请之日起十日内」
-/
def check_76cfd516c917_35 := remaining .day 10
theorem rule_76cfd516c917_35 (used : Nat) :
    (∃ r : Int, check_76cfd516c917_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_76cfd516c917_35 .day 9, check_76cfd516c917_35 .day 10, check_76cfd516c917_35 .day 11, check_76cfd516c917_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第四十二条　市场主体登记部门应当将农村自建房用作经营场所的市场主体基本信息和经营场所信息，通过信息共享平台推送或者函告经营场所所在地乡（镇）人民政府，由乡（镇）人民政府负责组织对自建房进行核查。经核查不符合相关要求的，应当及时制止经营活动，并报告市场主体登记部门和行业主管部门。
市场主体登记部门和行业主管部门收到乡（镇）人民政府的报告后，应当在三个工作日内通知市场主体，责令其限期变更经营场所。逾期未变更的，依法依规处理。
工作日数余量 · 「三个工作日内」
-/
def check_76cfd516c917_42 := remaining .workday 3
theorem rule_76cfd516c917_42 (used : Nat) :
    (∃ r : Int, check_76cfd516c917_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_76cfd516c917_42 .workday 2, check_76cfd516c917_42 .workday 3, check_76cfd516c917_42 .workday 4, check_76cfd516c917_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第六十三条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_76cfd516c917_63 := reached 20220501
theorem rule_76cfd516c917_63 (d : Nat) (h : check_76cfd516c917_63 d) (later : Nat) (le : d ≤ later) :
    check_76cfd516c917_63 later := reached_later h le
example : ¬ check_76cfd516c917_63 20220430 ∧ check_76cfd516c917_63 20220501 := by
  unfold check_76cfd516c917_63 reached
  decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文
第四十一条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_6db6170ec30e_41 := reached 20250501
theorem rule_6db6170ec30e_41 (d : Nat) (h : check_6db6170ec30e_41 d) (later : Nat) (le : d ≤ later) :
    check_6db6170ec30e_41 later := reached_later h le
example : ¬ check_6db6170ec30e_41 20250430 ∧ check_6db6170ec30e_41 20250501 := by
  unfold check_6db6170ec30e_41 reached
  decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文
第四十七条　禁止下列扰乱医疗急救秩序的行为：
（一）冒用急救中心（站）、急救网络医院以及"120"的名称和标识从事医疗急救相关活动；
（二）恶意拨打"120"电话或者擅自占用"120"专用急救呼叫号码和线路；
（三）违反规定擅自配置、使用救护车提供医疗急救服务；
（四）拒不避让或者阻碍执行医疗急救任务的救护车通行；
（五）威胁、危害急救人员人身安全，侵犯急救人员人格尊严；
（六）扣留、抢夺或者损毁救护车、急救设施设备、病历资料等；
（七）其他非法扰乱医疗急救秩序的行为。
禁止行为 · 「禁止下列扰乱医疗急救秩序的行为：」
-/
def check_02613bc8e383_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_02613bc8e383_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_02613bc8e383_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_02613bc8e383_47, and_assoc]
example : (check_02613bc8e383_47 false false false false false false false, check_02613bc8e383_47 false false false false false false true, check_02613bc8e383_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文
第五十一条　违反本条例规定，冒用急救中心（站）、急救网络医院名义从事医疗急救相关活动或者擅自配置、使用救护车提供医疗急救服务的，由卫生健康主管部门会同市场监督管理、公安机关交通管理等部门依照各自职责予以查处，没收违法所得及其药品、器械，并处五万元以上十万元以下罚款；非法安装警报器、标志灯具的，由公安机关交通管理部门依法处理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_02613bc8e383_51 := inBand 5000000 10000000
theorem rule_02613bc8e383_51 (fen : Nat) :
    check_02613bc8e383_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_02613bc8e383_51 4999999, check_02613bc8e383_51 5000000, check_02613bc8e383_51 10000000, check_02613bc8e383_51 10000001) =
    (false, true, true, false) := by decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文
第五十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_02613bc8e383_55 := reached 20210101
theorem rule_02613bc8e383_55 (d : Nat) (h : check_02613bc8e383_55 d) (later : Nat) (le : d ≤ later) :
    check_02613bc8e383_55 later := reached_later h le
example : ¬ check_02613bc8e383_55 20201231 ∧ check_02613bc8e383_55 20210101 := by
  unfold check_02613bc8e383_55 reached
  decide

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文
第三十七条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_d61fdf7a08d0_37 := reached 20200901
theorem rule_d61fdf7a08d0_37 (d : Nat) (h : check_d61fdf7a08d0_37 d) (later : Nat) (le : d ≤ later) :
    check_d61fdf7a08d0_37 later := reached_later h le
example : ¬ check_d61fdf7a08d0_37 20200831 ∧ check_d61fdf7a08d0_37 20200901 := by
  unfold check_d61fdf7a08d0_37 reached
  decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第四十八条　违反本条例第三十三条规定，损坏或者擅自迁移、拆除历史建筑的，由执法机关责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_0484d56bea63_48 := inBand 20000000 50000000
theorem rule_0484d56bea63_48 (fen : Nat) :
    check_0484d56bea63_48 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_0484d56bea63_48 19999999, check_0484d56bea63_48 20000000, check_0484d56bea63_48 50000000, check_0484d56bea63_48 50000001) =
    (false, true, true, false) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第五十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_0484d56bea63_51 := reached 20230501
theorem rule_0484d56bea63_51 (d : Nat) (h : check_0484d56bea63_51 d) (later : Nat) (le : d ≤ later) :
    check_0484d56bea63_51 later := reached_later h le
example : ¬ check_0484d56bea63_51 20230430 ∧ check_0484d56bea63_51 20230501 := by
  unfold check_0484d56bea63_51 reached
  decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文
第三十九条　违反本条例规定，施工单位未按要求对进场的新型墙体材料进行检验的，由住房和城乡建设行政部门责令改正，处十万元以上二十万元以下的罚款；情节严重的，责令停业整顿；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_fa05841297a5_39 := inBand 10000000 20000000
theorem rule_fa05841297a5_39 (fen : Nat) :
    check_fa05841297a5_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fa05841297a5_39 9999999, check_fa05841297a5_39 10000000, check_fa05841297a5_39 20000000, check_fa05841297a5_39 20000001) =
    (false, true, true, false) := by decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文
第四十条　违反本条例规定，监理单位未按要求对工程施工中使用新型墙体材料情况进行监理、将不合格的新型墙体材料按照合格进行签字的，由住房和城乡建设行政部门责令改正，处五十万元以上一百万元以下的罚款；造成损失的，承担连带赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_fa05841297a5_40 := inBand 50000000 100000000
theorem rule_fa05841297a5_40 (fen : Nat) :
    check_fa05841297a5_40 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_fa05841297a5_40 49999999, check_fa05841297a5_40 50000000, check_fa05841297a5_40 100000000, check_fa05841297a5_40 100000001) =
    (false, true, true, false) := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文
第二十九条　违反本条例第二十四条第（二）项至第（九）项规定的，由古树名木行政主管部门责令停止违法行为、恢复原状或者采取补救措施，并按照下列规定予以处罚：
（一）违反第（二）项规定的，每株处一万元以上三万元以下罚款。
（二）违反第（三）项规定的，处五千元以上五万元以下罚款；
（三）违反第（四）、（六）、（七）、（九）项规定的，处一千元以上一万元以下罚款；
（四）违反第（五）、（八）项规定的，处二百元以上二千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0b4e1c458090_29 := inBand 1000000 3000000
theorem rule_0b4e1c458090_29 (fen : Nat) :
    check_0b4e1c458090_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b4e1c458090_29 999999, check_0b4e1c458090_29 1000000, check_0b4e1c458090_29 3000000, check_0b4e1c458090_29 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十条　建设单位在地下管线施工前，应当到城乡建设档案管理机构查询并取得施工地段的地下建筑物、构筑物、管线工程现状资料。
没有现状资料的，由建设单位补测补绘，并在竣工验收合格之日起十五日内，向城乡建设档案管理机构报送测绘成果。
日数余量 · 「十五日内」
-/
def check_3241ce50f9c9_10 := remaining .day 15
theorem rule_3241ce50f9c9_10 (used : Nat) :
    (∃ r : Int, check_3241ce50f9c9_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3241ce50f9c9_10 .day 14, check_3241ce50f9c9_10 .day 15, check_3241ce50f9c9_10 .day 16, check_3241ce50f9c9_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十三条　地下的建筑物、构筑物、管线工程竣工验收前，建设单位应当组织竣工测绘，形成竣工测绘成果，并在竣工验收合格之日起十五日内，向城乡建设档案管理机构报送测绘成果。
日数余量 · 「十五日内」
-/
def check_3241ce50f9c9_13 := remaining .day 15
theorem rule_3241ce50f9c9_13 (used : Nat) :
    (∃ r : Int, check_3241ce50f9c9_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3241ce50f9c9_13 .day 14, check_3241ce50f9c9_13 .day 15, check_3241ce50f9c9_13 .day 16, check_3241ce50f9c9_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十四条　地下管线权属单位应当将更改、漏测、废弃部分的地下管线工程竣工档案和管线数据信息及时修改补充，并在竣工验收合格之日起十五日内向城乡建设档案管理机构报送。
日数余量 · 「十五日内」
-/
def check_3241ce50f9c9_14 := remaining .day 15
theorem rule_3241ce50f9c9_14 (used : Nat) :
    (∃ r : Int, check_3241ce50f9c9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3241ce50f9c9_14 .day 14, check_3241ce50f9c9_14 .day 15, check_3241ce50f9c9_14 .day 16, check_3241ce50f9c9_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文
第二十九条　违反本条例第二十六条规定之一的，由市、县（市、区）人民政府城乡环境卫生主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_a40f2a7cf73e_29 := inBand 20000 100000
theorem rule_a40f2a7cf73e_29 (fen : Nat) :
    check_a40f2a7cf73e_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a40f2a7cf73e_29 19999, check_a40f2a7cf73e_29 20000, check_a40f2a7cf73e_29 100000, check_a40f2a7cf73e_29 100001) =
    (false, true, true, false) := by decide

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文
第五十一条　违反本条例规定，有下列情形之一的，由相关部门予以纠正、通报批评，并对负有直接责任的主管人员和其他直接责任人员依法予以处理：
（一）将职责范围内的事项转交给居（村）民委员会承担或者直接给居（村）民委员会安排工作任务的；
（二）将依法需要居（村）民委员会协助的工作事项转交居（村）民委员会但未提供相应的经费和必要工作条件的。
任一情形 · 「违反本条例规定，有下列情形之一的，由相关部门予以纠正、通报批评，并对负有直接责任的主管人员和其他直接责任人员依法予以处理：」
-/
def check_d8e921adfebe_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d8e921adfebe_51 (x1 x2 : Bool) :
    check_d8e921adfebe_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d8e921adfebe_51]
example : (check_d8e921adfebe_51 false false, check_d8e921adfebe_51 false true, check_d8e921adfebe_51 true false) =
    (false, true, true) := by decide

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文
第五十三条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_d8e921adfebe_53 := reached 20210701
theorem rule_d8e921adfebe_53 (d : Nat) (h : check_d8e921adfebe_53 d) (later : Nat) (le : d ≤ later) :
    check_d8e921adfebe_53 later := reached_later h le
example : ¬ check_d8e921adfebe_53 20210630 ∧ check_d8e921adfebe_53 20210701 := by
  unfold check_d8e921adfebe_53 reached
  decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文
第四十五条　城市供水企业违反本办法规定，有下列行为之一的，由城市供水主管部门责令限期改正，可以处以五千元以上三万元以下罚款；情节严重的，报经市、县（市、区）人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）供水水质、水压不符合国家规定标准的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ab59f7882512_45 := inBand 500000 3000000
theorem rule_ab59f7882512_45 (fen : Nat) :
    check_ab59f7882512_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ab59f7882512_45 499999, check_ab59f7882512_45 500000, check_ab59f7882512_45 3000000, check_ab59f7882512_45 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文
第四十七条　违反本办法规定，有下列行为之一的，由城市供水主管部门责令限期改正，可并处三千元以上三万元以下罚款；造成经济损失的，应当依法赔偿；情节严重的，除下列第（二）项行为外，经县级以上人民政府批准，可以在一定时间内停止供水：
（一）盗用或者转供城市公共供水；
（二）在规定的城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动；
（三）在城市公共供水管道上直接装泵抽水；
（四）擅自拆除、改装或者迁移城市公共供水设施。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_ab59f7882512_47 := inBand 300000 3000000
theorem rule_ab59f7882512_47 (fen : Nat) :
    check_ab59f7882512_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_ab59f7882512_47 299999, check_ab59f7882512_47 300000, check_ab59f7882512_47 3000000, check_ab59f7882512_47 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第十二条　供热工程竣工后，建设单位应当依法组织竣工验收，并于验收合格之日起十五日内将竣工验收资料以及有关部门的验收意见报供热行政主管部门备案。供热工程未经验收或者验收不合格的不得投入使用。
与供热工程有关的供热单位应当参加供热工程竣工验收。
日数余量 · 「十五日内」
-/
def check_0d7fe684ef23_12 := remaining .day 15
theorem rule_0d7fe684ef23_12 (used : Nat) :
    (∃ r : Int, check_0d7fe684ef23_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d7fe684ef23_12 .day 14, check_0d7fe684ef23_12 .day 15, check_0d7fe684ef23_12 .day 16, check_0d7fe684ef23_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第三十五条　在采暖期开始后的十日内，供热单位接到供热质量投诉的，应当在接到投诉后的五小时内到达现场处理；在采暖期的其他时间，应当在接到投诉后的二小时内到达现场处理。
热用户委托的供热单位对供热设施漏水的投诉，应当在接到投诉后的二小时内到达现场抢修。
日数余量 · 「十日内」
-/
def check_0d7fe684ef23_35 := remaining .day 10
theorem rule_0d7fe684ef23_35 (used : Nat) :
    (∃ r : Int, check_0d7fe684ef23_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0d7fe684ef23_35 .day 9, check_0d7fe684ef23_35 .day 10, check_0d7fe684ef23_35 .day 11, check_0d7fe684ef23_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第四十条　违反本条例规定，供热单位有下列情形之一的，由供热行政主管部门予以处罚：
（一）未经批准停业、歇业的，责令限期改正，并依法采取措施督促其履行义务；
（二）不按规定时限供热的，责令限期供热，并可处以应退还热用户热费的百分之五以上百分之十以下的罚款；
（三）因供热单位原因供热达不到规定室温的，责令限期恢复正常供热；超过限期仍然达不到规定室温的，可处以应退还热用户热费的一倍以上三倍以下的罚款；
（四）擅自改拆、移动供热设施的，责令限期改正，并可处以所造成损失的一倍以上三倍以下的罚款。
任一情形 · 「违反本条例规定，供热单位有下列情形之一的，由供热行政主管部门予以处罚：」
-/
def check_0d7fe684ef23_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0d7fe684ef23_40 (x1 x2 x3 x4 : Bool) :
    check_0d7fe684ef23_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0d7fe684ef23_40, and_assoc]
example : (check_0d7fe684ef23_40 false false false false, check_0d7fe684ef23_40 false false false true, check_0d7fe684ef23_40 true false false false) =
    (false, true, true) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第三十六条　在地下管线用地范围内，禁止下列行为：
（一）在地下管线地面建设建（构）筑物，压占地下管线；
（二）倾倒污水或者排放腐蚀性液体、气体；
（三）堆放易燃易爆物品；
（四）擅自移动、覆盖、涂改、拆除、损坏管线设施的安全警示标识；
（五）进行挖坑、取土、植树、埋杆、堆物、钻探、爆破、机械挖掘等；
（六）其他危及地下管线安全的行为。
禁止行为 · 「在地下管线用地范围内，禁止下列行为：」
-/
def check_95e8e9156565_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95e8e9156565_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95e8e9156565_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95e8e9156565_36, and_assoc]
example : (check_95e8e9156565_36 false false false false false false, check_95e8e9156565_36 false false false false false true, check_95e8e9156565_36 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第十九条　房地产开发企业不得有下列行为：
（一）未取得预（销）售许可，以认购、预定、排号、收取定金、预订款、吸纳会员、发放VIP卡等方式变相销售商品房；
（二）返本销售或者变相返本销售商品房；
（三）采取售后包租或者变相售后包租方式销售未竣工商品房；
（四）分割拆零销售商品住宅；
（五）委托没有资格的机构代理销售商品房。
禁止行为 · 「房地产开发企业不得有下列行为：」
-/
def check_e25811167d23_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e25811167d23_19 (x1 x2 x3 x4 x5 : Bool) :
    check_e25811167d23_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e25811167d23_19, and_assoc]
example : (check_e25811167d23_19 false false false false false, check_e25811167d23_19 false false false false true, check_e25811167d23_19 true false false false false) =
    (false, true, true) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十条　商品房销售可以按建筑面积、套内建筑面积或者按套计价销售，当事人应当在合同中载明约定面积与产权登记面积发生误差的处理方式。合同未作约定的，按以下办法处理：
（一）面积误差比绝对值在百分之三以内的，据实结算房价款；
（二）面积误差比绝对值超出百分之三时，买受人有权退房。买受人退房的，房地产开发企业应当在买受人提出退房之日起三十日内将买受人已付房价款退还给买受人，同时支付已付房价款利息。买受人不退房的，产权登记面积大于合同约定面积时，面积误差比在百分之三以内部分的房价款由买受人补足；超出百分之三部分的房价款由房地产开发企业承担，产权归买受人。产权登记面积小于合同约定面积时，面积误差比绝对值在百分之三以内部分的房价款由房地产开发企业返还买受人；绝对值超出百分之三部分的房价款由房地产开发企业双倍返还买受人。
当事人对商品房销售合同约定的面积与实际交付的面积有异议的，可以委托具有相应测绘资质的机构进行测绘，测绘结果由房产管理部门审核认定。
日数余量 · 「三十日内」
-/
def check_e25811167d23_20 := remaining .day 30
theorem rule_e25811167d23_20 (used : Nat) :
    (∃ r : Int, check_e25811167d23_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e25811167d23_20 .day 29, check_e25811167d23_20 .day 30, check_e25811167d23_20 .day 31, check_e25811167d23_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十二条　办理商品房所有权转移登记，应当由房地产开发企业与买受人双方共同申请。房产管理部门应当自受理申请之日起三十个工作日内办理完毕，发放房屋所有权证书或者作出不予登记的书面决定。
因特殊原因需要延长登记时限的，经房产管理部门负责人批准可以延长，但最长不得超过六十个工作日。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_e25811167d23_22 := remaining .workday 30
theorem rule_e25811167d23_22 (used : Nat) :
    (∃ r : Int, check_e25811167d23_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_e25811167d23_22 .workday 29, check_e25811167d23_22 .workday 30, check_e25811167d23_22 .workday 31, check_e25811167d23_22 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十七条　办理存量房转让，应当由当事人双方共同申请。有下列情形之一的，可以由当事人单方申请：
（一）因人民法院、仲裁委员会的生效法律文书取得房屋权利的；
（二）因继承、遗赠取得房屋权利的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以由当事人单方申请：」
-/
def check_e25811167d23_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e25811167d23_27 (x1 x2 x3 : Bool) :
    check_e25811167d23_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e25811167d23_27, and_assoc]
example : (check_e25811167d23_27 false false false, check_e25811167d23_27 false false true, check_e25811167d23_27 true false false) =
    (false, true, true) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十八条　房产管理部门应当自受理存量房转让申请之日起三十个工作日内办理完毕，发放房屋所有权证书或者作出不予登记的书面决定。
因特殊原因需要延长登记时限的，经房产管理部门负责人批准可以延长，但最长不得超过六十个工作日。
工作日数余量 · 「自受理存量房转让申请之日起三十个工作日内」
-/
def check_e25811167d23_28 := remaining .workday 30
theorem rule_e25811167d23_28 (used : Nat) :
    (∃ r : Int, check_e25811167d23_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_e25811167d23_28 .workday 29, check_e25811167d23_28 .workday 30, check_e25811167d23_28 .workday 31, check_e25811167d23_28 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第三十二条　房地产抵押，应当签订书面抵押合同。
抵押当事人应当自抵押合同签订之日起三十日内，到办理房屋所有权证书、土地使用权证书的部门办理抵押登记。对符合条件的，自受理之日起十个工作日内办理完毕。
日数余量 · 「自抵押合同签订之日起三十日内」
-/
def check_e25811167d23_32 := remaining .day 30
theorem rule_e25811167d23_32 (used : Nat) :
    (∃ r : Int, check_e25811167d23_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e25811167d23_32 .day 29, check_e25811167d23_32 .day 30, check_e25811167d23_32 .day 31, check_e25811167d23_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第三十六条　抵押合同发生变更或者抵押关系终止时，抵押当事人应当在变更或者终止之日起十五日内，到原登记机关办理变更或者注销抵押登记。对符合条件的，原登记机关应当自受理之日起十个工作日内办结变更或者注销登记。
日数余量 · 「十五日内」
-/
def check_e25811167d23_36 := remaining .day 15
theorem rule_e25811167d23_36 (used : Nat) :
    (∃ r : Int, check_e25811167d23_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e25811167d23_36 .day 14, check_e25811167d23_36 .day 15, check_e25811167d23_36 .day 16, check_e25811167d23_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第三十九条　房屋租赁实行登记备案制度。
当事人应当自签订书面租赁合同之日起三十日内，持房屋租赁合同、当事人身份证和房屋所有权证书或者其他合法权属证明，到市、县（市）房屋租赁管理机构办理备案登记，领取房屋租赁登记证明。转租房屋的，还需提交房屋出租人同意转租的证明。
日数余量 · 「自签订书面租赁合同之日起三十日内」
-/
def check_e25811167d23_39 := remaining .day 30
theorem rule_e25811167d23_39 (used : Nat) :
    (∃ r : Int, check_e25811167d23_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e25811167d23_39 .day 29, check_e25811167d23_39 .day 30, check_e25811167d23_39 .day 31, check_e25811167d23_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第四十一条　有下列情形之一的房屋，不得出租：
（一）属于违法建筑的；
（二）司法机关或者行政机关依法裁定、决定查封的；
（三）不符合安全、防灾等工程建设强制性标准的；
（四）违反规定改变房屋使用性质的；
（五）法律、法规规定禁止出租的其他情形。
任一情形 · 「有下列情形之一的房屋，不得出租：」
-/
def check_e25811167d23_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e25811167d23_41 (x1 x2 x3 x4 x5 : Bool) :
    check_e25811167d23_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e25811167d23_41, and_assoc]
example : (check_e25811167d23_41 false false false false false, check_e25811167d23_41 false false false false true, check_e25811167d23_41 true false false false false) =
    (false, true, true) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第四十四条　房地产中介服务机构，是指从事房地产价格评估、房地产经纪、房地产咨询等服务机构。
设立房地产中介服务机构应当具备下列条件：
（一）有自己的名称、组织机构；
（二）有固定的服务场所；
（三）有规定数量的财产和经费；
（四）从事房地产评估业务的，应当有规定数量的房地产估价师；从事房地产经纪业务的，应当有规定数量的房地产经纪人；从事房地产咨询业务的，应当有规定数量的专业人员。
全部条件 · 「设立房地产中介服务机构应当具备下列条件：」
-/
def check_e25811167d23_44 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e25811167d23_44 (x1 x2 x3 x4 : Bool) :
    check_e25811167d23_44 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e25811167d23_44, and_assoc]
example : (check_e25811167d23_44 true true true true, check_e25811167d23_44 true true true false, check_e25811167d23_44 false true true true) =
    (true, false, false) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第四十八条　房地产中介服务机构及其从业人员在房地产中介服务活动中不得有下列行为：
（一）未取得房地产中介服务资质擅自从事房地产中介活动；
（二）在房屋交易代理活动中，对委托人隐瞒房地产交易价格，赚取非法差价；
（三）发布虚假房地产广告和信息，获取非法利益；
（四）与一方当事人串通损害另一方当事人利益；
（五）在两个或者两个以上房地产中介服务机构注册执业；
（六）私自收取当事人房款或者定金；
（七）法律、法规规定不得从事的其他行为。
禁止行为 · 「房地产中介服务机构及其从业人员在房地产中介服务活动中不得有下列行为：」
-/
def check_e25811167d23_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e25811167d23_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e25811167d23_48 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e25811167d23_48, and_assoc]
example : (check_e25811167d23_48 false false false false false false false, check_e25811167d23_48 false false false false false false true, check_e25811167d23_48 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第五十二条　违反本条例第十九条第二项至五项规定之一的，由房产管理部门予以警告，责令限期改正，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e25811167d23_52 := inBand 1000000 3000000
theorem rule_e25811167d23_52 (fen : Nat) :
    check_e25811167d23_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e25811167d23_52 999999, check_e25811167d23_52 1000000, check_e25811167d23_52 3000000, check_e25811167d23_52 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第五十三条　违反本条例规定，有下列情形之一的，由房产管理部门责令改正，并按下列规定处罚：
（一）出租房屋未进行登记备案的，对住宅租赁当事人处以二百元以上一千元以下的罚款，对非住宅租赁当事人处以五千元以上三万元以下的罚款。
（二）将不得出租的房屋出租的，对没有违法所得的，可处以一千元以上五千元以下的罚款；对有违法所得的，可处以违法所得一倍以上三倍以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_e25811167d23_53 := inBand 20000 100000
theorem rule_e25811167d23_53 (fen : Nat) :
    check_e25811167d23_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e25811167d23_53 19999, check_e25811167d23_53 20000, check_e25811167d23_53 100000, check_e25811167d23_53 100001) =
    (false, true, true, false) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第五十四条　未取得房地产中介机构资质，擅自从事房地产中介服务活动的，由房产管理部门责令停止违法行为，可以并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e25811167d23_54 := inBand 1000000 3000000
theorem rule_e25811167d23_54 (fen : Nat) :
    check_e25811167d23_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e25811167d23_54 999999, check_e25811167d23_54 1000000, check_e25811167d23_54 3000000, check_e25811167d23_54 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第十二条　城市排水设施工程设计方案，应当符合城市排水专项规划。
城市排水设施工程设计方案应当报市规划主管部门批准。建设单位应当于批准之日起15日内将城市排水设施工程设计方案向市城市排水主管部门备案。
未按照城市排水专项规划要求设计城市污水处理设施的，规划主管部门不予核发建设工程规划许可证，节约用水主管部门不予办理用水许可手续，供水主管部门不予供水。
日数余量 · 「15日内」
-/
def check_67c417e9b154_12 := remaining .day 15
theorem rule_67c417e9b154_12 (used : Nat) :
    (∃ r : Int, check_67c417e9b154_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_67c417e9b154_12 .day 14, check_67c417e9b154_12 .day 15, check_67c417e9b154_12 .day 16, check_67c417e9b154_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第十四条　城市排水设施工程竣工后，建设单位应当按照规定程序组织设计、施工、监理等有关单位进行验收。
城市排水设施工程经验收合格后，方可交付使用；未经验收或者验收不合格的，不得交付使用。
城市排水设施工程竣工验收合格后，建设单位应当在15日内向市城市排水主管部门和相关部门备案。
日数余量 · 「15日内」
-/
def check_67c417e9b154_14 := remaining .day 15
theorem rule_67c417e9b154_14 (used : Nat) :
    (∃ r : Int, check_67c417e9b154_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_67c417e9b154_14 .day 14, check_67c417e9b154_14 .day 15, check_67c417e9b154_14 .day 16, check_67c417e9b154_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第三十八条　排水户不得有下列行为：
（一）未取得城市排水许可证，向城市排水设施排放污水；
（二）超过城市排水许可证有效期限向城市排水设施排放污水；
（三）违反城市排水许可证规定的内容，向城市排水设施排放污水；
（四）向城市排水设施排放剧毒物质、易燃易爆物质和有害气体等；
（五）堵塞城市排水管网或者向城市排水设施内倾倒垃圾、渣土、施工泥浆等易堵塞物；
（六）擅自占压、拆卸、移动和穿凿城市排水设施；
（七）擅自向城市排水设施加压排放污水；
（八）建设施工单位直接排放未经沉淀的污水；
（九）城市排水设施抢修期间不按照要求排水；
（十）其他损害城市排水设施的行为。
禁止行为 · 「排水户不得有下列行为：」
-/
def check_67c417e9b154_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_67c417e9b154_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_67c417e9b154_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_67c417e9b154_38, and_assoc]
example : (check_67c417e9b154_38 false false false false false false false false false false, check_67c417e9b154_38 false false false false false false false false false true, check_67c417e9b154_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第四十三条　有下列行为之一的，作出排水许可决定的排水主管部门或者其上级主管部门依据职权或者根据利害关系人的请求，可以撤销城市排水许可证：
（一）排水管理部门工作人员滥用职权、玩忽职守作出准予城市排水许可决定的；
（二）超越法定职权作出准予城市排水许可决定的；
（三）违反法定程序作出准予城市排水许可决定的；
（四）对不符合许可条件的申请人作出准予城市排水许可决定的。
任一情形 · 「有下列行为之一的，作出排水许可决定的排水主管部门或者其上级主管部门依据职权或者根据利害关系人的请求，可以撤销城市排水许可证：」
-/
def check_67c417e9b154_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_67c417e9b154_43 (x1 x2 x3 x4 : Bool) :
    check_67c417e9b154_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_67c417e9b154_43, and_assoc]
example : (check_67c417e9b154_43 false false false false, check_67c417e9b154_43 false false false true, check_67c417e9b154_43 true false false false) =
    (false, true, true) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第四十七条　违反本条例规定，城市排水设施工程竣工验收后，建设单位未向市城市排水主管部门和相关部门备案，由市城市排水主管部门责令限期改正；逾期不改正的，可处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_67c417e9b154_47 := inBand 1000000 5000000
theorem rule_67c417e9b154_47 (fen : Nat) :
    check_67c417e9b154_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_67c417e9b154_47 999999, check_67c417e9b154_47 1000000, check_67c417e9b154_47 5000000, check_67c417e9b154_47 5000001) =
    (false, true, true, false) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第四十八条　违反本条例第十五条第一款、第十六条第三款、第三十八条规定的，由市城市排水主管部门责令限期改正；逾期不改正的，可处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_67c417e9b154_48 := inBand 1000000 3000000
theorem rule_67c417e9b154_48 (fen : Nat) :
    check_67c417e9b154_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_67c417e9b154_48 999999, check_67c417e9b154_48 1000000, check_67c417e9b154_48 3000000, check_67c417e9b154_48 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十二条　在城市桥梁上禁止下列行为：
（一）擅自占用或者挖掘桥面；
（二）擅自建设建（构）筑物；
（三）架设压力在4千克／平方厘米（0.4兆帕）以上的燃气管道、10千伏以上的高压电力线和其他易燃易爆管线；
（四）履带车、铁轮车或者超过城市桥梁限载标准的车辆等擅自通行；
（五）擅自架设各类管线、设置广告牌或者其他挂浮物；
（六）其他损害、侵占城市桥梁的行为。
禁止行为 · 「在城市桥梁上禁止下列行为：」
-/
def check_51625aff058f_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_51625aff058f_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_51625aff058f_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_51625aff058f_32, and_assoc]
example : (check_51625aff058f_32 false false false false false false, check_51625aff058f_32 false false false false false true, check_51625aff058f_32 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十三条　在城市桥梁安全保护范围内和桥下空间禁止下列行为：
（一）擅自搭建建（构）筑物、封闭桥下空间；
（二）堆放或者加工生产易燃、易爆、腐蚀性、放射性等危险有害物品或者明火作业；
（三）擅自转让、出租桥下空间使用权；
（四）擅自改变桥下空间用途；
（五）擅自架设各类管线等设施；
（六）其他损害、侵占城市桥梁的行为。
禁止行为 · 「在城市桥梁安全保护范围内和桥下空间禁止下列行为：」
-/
def check_51625aff058f_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_51625aff058f_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_51625aff058f_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_51625aff058f_33, and_assoc]
example : (check_51625aff058f_33 false false false false false false, check_51625aff058f_33 false false false false false true, check_51625aff058f_33 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十九条　违反本条例规定，城市桥梁检测评估机构出具虚假检测技术评估报告的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_51625aff058f_39 := inBand 10000000 20000000
theorem rule_51625aff058f_39 (fen : Nat) :
    check_51625aff058f_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_51625aff058f_39 9999999, check_51625aff058f_39 10000000, check_51625aff058f_39 20000000, check_51625aff058f_39 20000001) =
    (false, true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第三十六条　任何单位和个人不得擅自砍伐或者移植城市规划区内的树木。
有下列情形之一的，经市人民政府城市绿化主管部门批准可以砍伐：
（一）严重影响居住安全，且无移植价值的；
（二）妨碍交通、对人身安全或者其他设施构成威胁，且无移植价值的；
（三）发生检疫性病虫害的；
（四）树龄、树容已达到更新期的；
（五）因抢险救灾或者处理突发事件确实需要的；
（六）因树木生长抚育需要，且无移植价值的；
（七）因城市建设或者其他原因确需移植，且无移植价值的。
有下列情形之一的，经市人民政府城市绿化主管部门批准可以移植：
（一）严重影响居住安全的；
（二）对人身安全或者其他设施构成威胁的；
（三）因城市建设或者其他特殊需要的。
市人民政府城市绿化主管部门应当自受理砍伐、移植树木申请之日起五个工作日内作出批准决定；不予批准的，应当书面说明理由。
工作日数余量 · 「自受理砍伐、移植树木申请之日起五个工作日内」
-/
def check_c2ddfae5d921_36 := remaining .workday 5
theorem rule_c2ddfae5d921_36 (used : Nat) :
    (∃ r : Int, check_c2ddfae5d921_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c2ddfae5d921_36 .workday 4, check_c2ddfae5d921_36 .workday 5, check_c2ddfae5d921_36 .workday 6, check_c2ddfae5d921_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第三十九条　因救灾、抢险确需立即砍伐、移植、修剪树木的，除古树名木外，可先行处理并及时恢复。但应在险情排除后的十日内，向市、县（市、区）人民政府城市绿化主管部门报告。
日数余量 · 「十日内」
-/
def check_c2ddfae5d921_39 := remaining .day 10
theorem rule_c2ddfae5d921_39 (used : Nat) :
    (∃ r : Int, check_c2ddfae5d921_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c2ddfae5d921_39 .day 9, check_c2ddfae5d921_39 .day 10, check_c2ddfae5d921_39 .day 11, check_c2ddfae5d921_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第四十二条　禁止下列损害城市绿化及其设施的行为：
（一）损毁草坪、花坛、绿篱，攀折树枝，采摘花果；
（二）在树木上拴绑铁丝绳索、刻画钉钉、扯挂标语，包裹树木；
（三）在绿地内晾晒物品，停放车辆，摆摊设点，挖坑取土，堆放物料，燃烧废弃物；
（四）在景观水体内擅自放生鱼类等活体动物；
（五）攀登建筑和雕塑、攀爬树木；
（六）在河湖等景观水面钓鱼、网鱼、电鱼、游泳、滑冰等；
（七）在绿地内倾倒含有融雪剂的积雪等有害物质；
（八）在绿地、水面排放污水、倾倒垃圾；
（九）在绿地内擅自设立广告牌和标语牌；
（十）损坏绿化设施和水面救援设施；
（十一）其他损害城市绿化及其设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_c2ddfae5d921_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_c2ddfae5d921_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_c2ddfae5d921_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_c2ddfae5d921_42, and_assoc]
example : (check_c2ddfae5d921_42 false false false false false false false false false false false, check_c2ddfae5d921_42 false false false false false false false false false false true, check_c2ddfae5d921_42 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第四十六条　违反本条例规定，开发和利用绿地地下空间，影响植物正常生长、绿地使用功能或者游憩安全的，由市、县（市）人民政府城市绿化主管部门责令限期改正；逾期不改正的，处两万元以上十万元以下罚款；造成损失的，应当赔偿。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_c2ddfae5d921_46 := inBand 2000000 10000000
theorem rule_c2ddfae5d921_46 (fen : Nat) :
    check_c2ddfae5d921_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c2ddfae5d921_46 1999999, check_c2ddfae5d921_46 2000000, check_c2ddfae5d921_46 10000000, check_c2ddfae5d921_46 10000001) =
    (false, true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第四十八条　违反本条例规定，擅自占用城市绿化用地的，由市、县（市）人民政府城市绿化主管部门责令限期退还，按照原设计恢复绿地，可以并处一万元以上三万元以下罚款；造成损失的，应当赔偿。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c2ddfae5d921_48 := inBand 1000000 3000000
theorem rule_c2ddfae5d921_48 (fen : Nat) :
    check_c2ddfae5d921_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c2ddfae5d921_48 999999, check_c2ddfae5d921_48 1000000, check_c2ddfae5d921_48 3000000, check_c2ddfae5d921_48 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第四十九条　违反本条例规定，擅自砍伐、移植或者修剪城市树木的，由市、县（市）人民政府城市绿化主管部门责令停止侵害，赔偿损失，并按照下列规定处理：
（一）擅自砍伐或者移植致死城市树木的，每砍伐或者移植致死一株，责令补栽胸径八厘米以上的同种或者等值树木不少于十五株，并视情节轻重，处砍伐或者移植致死树木价值三倍以上五倍以下罚款；
（二）擅自移植城市树木的，在原地补栽胸径八厘米以上的同种或者等值树木，并视情节轻重，处移植树木价值三倍以上五倍以下罚款；
（三）擅自修剪城市树木的，处每株五百元以上一千元以下罚款；经评估丧失景观价值的依照本条第一项执行。
上述行为违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c2ddfae5d921_49 := inBand 50000 100000
theorem rule_c2ddfae5d921_49 (fen : Nat) :
    check_c2ddfae5d921_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c2ddfae5d921_49 49999, check_c2ddfae5d921_49 50000, check_c2ddfae5d921_49 100000, check_c2ddfae5d921_49 100001) =
    (false, true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第五十条　违反本条例规定，损害城市绿化及其设施的，由市、县（市）人民政府城市绿化主管部门责令停止侵害，并处二千元以上五千元以下罚款；造成损失的，应当赔偿。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c2ddfae5d921_50 := inBand 200000 500000
theorem rule_c2ddfae5d921_50 (fen : Nat) :
    check_c2ddfae5d921_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c2ddfae5d921_50 199999, check_c2ddfae5d921_50 200000, check_c2ddfae5d921_50 500000, check_c2ddfae5d921_50 500001) =
    (false, true, true, false) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文
第二十六条　违反本条例规定，供水、用水单位未报送统计报表的，由城市节约用水主管部门责令限期改正;逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_eb9b05a7743c_26 := inBand 500000 1000000
theorem rule_eb9b05a7743c_26 (fen : Nat) :
    check_eb9b05a7743c_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eb9b05a7743c_26 499999, check_eb9b05a7743c_26 500000, check_eb9b05a7743c_26 1000000, check_eb9b05a7743c_26 1000001) =
    (false, true, true, false) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文
第二十七条　违反本条例规定，新建、改建、扩建的工程项目未按照规定配套建设节约用水设施或者节约用水设施经验收不合格的，由城市节约用水主管部门限制其用水量，并责令其限期完善节约用水设施，可并处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_eb9b05a7743c_27 := inBand 500000 3000000
theorem rule_eb9b05a7743c_27 (fen : Nat) :
    check_eb9b05a7743c_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_eb9b05a7743c_27 499999, check_eb9b05a7743c_27 500000, check_eb9b05a7743c_27 3000000, check_eb9b05a7743c_27 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文
第二十八条　违反本条例规定，对用水设施不及时维修和管理不善，造成用水跑、冒、滴、漏的，由城市节约用水主管部门给予警告；逾期不改正的，按照每处处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eb9b05a7743c_28 := inBand 100000 500000
theorem rule_eb9b05a7743c_28 (fen : Nat) :
    check_eb9b05a7743c_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eb9b05a7743c_28 99999, check_eb9b05a7743c_28 100000, check_eb9b05a7743c_28 500000, check_eb9b05a7743c_28 500001) =
    (false, true, true, false) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文
第十一条　交付使用的城市道路实行工程质量保修制度。城市道路的保修期为一年，自交付使用之日起计算。保修期内出现工程质量问题，由有关责任单位负责保修。
未交付使用的，建设单位应当负责道路的养护和管理，所产生的费用应当由建设单位自行承担，不得计入工程投资成本。
工程竣工验收后建设单位应当在十五日内到市城市道路主管部门备案。市城市道路主管部门每年将备案情况送达市住房和城乡建设主管部门。
日数余量 · 「十五日内」
-/
def check_4875b17260ec_11 := remaining .day 15
theorem rule_4875b17260ec_11 (used : Nat) :
    (∃ r : Int, check_4875b17260ec_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4875b17260ec_11 .day 14, check_4875b17260ec_11 .day 15, check_4875b17260ec_11 .day 16, check_4875b17260ec_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文
第十五条　城市道路范围内禁止下列行为：
（一）擅自挖掘、拦堵道路；
（二）拌和泥浆、打砸硬物、晾晒作物、焚烧物品、明火或者焊接作业等占用道路；
（三）排放污水、废水，洒漏白灰等腐蚀性物质；
（四）挪动、涂改、遮挡限载、限速牌等附属设施；
（五）机动车在桥梁或者非指定的城市道路上试刹车；
（六）机动车在非划定的人行道上停放；
（七）在道路两侧挖掘取土；
（八）擅自拆降侧石，抹爬坡或者改动道路结构；
（九）履带车、铁轮车或者超重、超高、超长车擅自在城市道路、桥梁上行驶；
（十）擅自在桥梁上设置广告牌、悬挂物、悬挂各类管线；
（十一）其他损坏城市道路、桥梁及附属设施的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_4875b17260ec_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4875b17260ec_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4875b17260ec_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4875b17260ec_15, and_assoc]
example : (check_4875b17260ec_15 false false false false false false false false false false false, check_4875b17260ec_15 false false false false false false false false false false true, check_4875b17260ec_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文
第三十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_6f42d9794473_32 := reached 20240301
theorem rule_6f42d9794473_32 (d : Nat) (h : check_6f42d9794473_32 d) (later : Nat) (le : d ≤ later) :
    check_6f42d9794473_32 later := reached_later h le
example : ¬ check_6f42d9794473_32 20240229 ∧ check_6f42d9794473_32 20240301 := by
  unfold check_6f42d9794473_32 reached
  decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文
第三十七条　建设单位未对暂时不能开工的建设用地进行覆盖，或者未对超过三个月不能开工的建设用地的裸地面进行绿化、铺装或者遮盖的，由市、县（市、区）人民政府住房城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a835eea91058_37 := inBand 1000000 10000000
theorem rule_a835eea91058_37 (fen : Nat) :
    check_a835eea91058_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a835eea91058_37 999999, check_a835eea91058_37 1000000, check_a835eea91058_37 10000000, check_a835eea91058_37 10000001) =
    (false, true, true, false) := by decide

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文
第九条　举办学前教育机构应当具备下列条件：
（一）有组织机构和章程；
（二）有固定场所和配套设施；
（三）有相应的资产和流动资金；
（四）有符合国家规定的保教人员。
全部条件 · 「举办学前教育机构应当具备下列条件：」
-/
def check_b700a3725558_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_b700a3725558_9 (x1 x2 x3 x4 : Bool) :
    check_b700a3725558_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_b700a3725558_9, and_assoc]
example : (check_b700a3725558_9 true true true true, check_b700a3725558_9 true true true false, check_b700a3725558_9 false true true true) =
    (true, false, false) := by decide

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文
第三十八条　违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门依法给予行政处罚，造成损失的，赔偿损失;构成犯罪的，依法追究刑事责任：
（一）体罚或者变相体罚学龄前儿童，经教育不改的；
（二）使用有毒、有害物质做教具、玩具的；
（三）克扣、挪用学龄前儿童伙食费的；
（四）违反有关规定收费的；
（五）侵占、破坏学前教育机构的房舍、场地、设施的；
（六）在学前教育机构周围设置有危险、有严重污染或者影响采光、通风的建筑和设施的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门依法给予行政处罚，造成损失的，赔偿损失;构成犯罪的，依法追究刑事责任：」
-/
def check_b700a3725558_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b700a3725558_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b700a3725558_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b700a3725558_38, and_assoc]
example : (check_b700a3725558_38 false false false false false false, check_b700a3725558_38 false false false false false true, check_b700a3725558_38 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文
第四十九条　发生学校安全事故后，学生、监护人以及其他有关人员应当配合学校和有关部门依法调查处理。
任何单位和个人不得干扰学校安全事故的调查处理，有下列行为之一，学校应当立即向公安机关报案，公安机关应当依法及时处置：
（一）故意伤害他人或者故意损毁公私财物；
（二）侵占、损毁学校建筑物、构筑物、设施设备；
（三）在校园内或者学校周边设置障碍、贴报喷字、拉挂横幅、燃放鞭炮、播放哀乐、摆放花圈、停放尸体、泼洒污物、断电断水、堵塞大门、围堵办公场所和道路；
（四）跟踪、纠缠学校有关负责人，侮辱、恐吓学生和教职员工或者非法限制其人身自由；
（五）携带易燃易爆、放射性及其他有毒有害物品或者管制器具等危险物品进入学校；
（六）编造、传播虚假信息；
（七）毁灭证据、破坏现场、隐瞒真相等阻挠学校安全事故调查处理的行为；
（八）其他扰乱学校教育教学秩序或者侵害他人人身、财产权益的行为。
任一情形 · 「任何单位和个人不得干扰学校安全事故的调查处理，有下列行为之一，学校应当立即向公安机关报案，公安机关应当依法及时处置：」
-/
def check_be0e44880a10_49 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_be0e44880a10_49 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_be0e44880a10_49 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_be0e44880a10_49, and_assoc]
example : (check_be0e44880a10_49 false false false false false false false false, check_be0e44880a10_49 false false false false false false false true, check_be0e44880a10_49 true false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文
第五十七条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_be0e44880a10_57 := reached 20230501
theorem rule_be0e44880a10_57 (d : Nat) (h : check_be0e44880a10_57 d) (later : Nat) (le : d ≤ later) :
    check_be0e44880a10_57 later := reached_later h le
example : ¬ check_be0e44880a10_57 20230430 ∧ check_be0e44880a10_57 20230501 := by
  unfold check_be0e44880a10_57 reached
  decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十二条　客运出租汽车经营者应当具备下列条件：
（一）依法取得客运出租汽车经营权；
（二）能独立承担民事责任；
（三）有符合规定的客运出租汽车和相应的资金；
（四）有相应数量的客运出租汽车驾驶员；
（五）有相应资质的管理人员和健全的管理制度；
（六）接受客运出租汽车管理机构的监督管理；
（七）法律、法规规定的其他条件。
全部条件 · 「客运出租汽车经营者应当具备下列条件：」
-/
def check_3d90e3285a65_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_3d90e3285a65_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3d90e3285a65_12 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_3d90e3285a65_12, and_assoc]
example : (check_3d90e3285a65_12 true true true true true true true, check_3d90e3285a65_12 true true true true true true false, check_3d90e3285a65_12 false true true true true true true) =
    (true, false, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十三条　符合第十二条规定条件，从事客运出租汽车经营的，应当向市客运出租汽车管理机构或者县（市）交通运输行政主管部门提出申请并提交下列材料：
（一）申请书；
（二）经营者身份证明；
（三）经营场所、设施、资金证明；
（四）客运出租汽车驾驶人员证明；
（五）相应资质的管理人员证明；
（六）经营管理制度；
（七）法律、法规规定的其他材料。
市客运出租汽车管理机构或者县（市）交通运输行政主管部门应当自受理申请之日起二十日内作出许可或者不予许可的决定。予以许可的，发给客运出租汽车经营许可证；不予许可的，应当书面说明理由。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_3d90e3285a65_13 := remaining .day 20
theorem rule_3d90e3285a65_13 (used : Nat) :
    (∃ r : Int, check_3d90e3285a65_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3d90e3285a65_13 .day 19, check_3d90e3285a65_13 .day 20, check_3d90e3285a65_13 .day 21, check_3d90e3285a65_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十四条　客运出租汽车应当符合下列条件：
（一）符合国家规定的质量技术标准；
（二）安装符合规定的专用牌照；
（三）符合规定的车型和车体颜色；
（四）安装统一规范的顶灯和空车待租标志；
（五）安装经客运出租汽车管理机构认可的车载通讯、安全监控和电子调度服务设施；
（六）在规定位置公开经营者名称、租价标准、监督电话和驾驶员从业资格证件等；
（七）安装经质监部门计量检定机构检定合格的计价器；
（八）配置统一规范的客运出租汽车座套；
（九）有专用消防器材和安全防护设施；
（十）符合客运服务规范的其他要求。
全部条件 · 「客运出租汽车应当符合下列条件：」
-/
def check_3d90e3285a65_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9 && x10
theorem rule_3d90e3285a65_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_3d90e3285a65_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true ∧ x10 = true := by
  simp [check_3d90e3285a65_14, and_assoc]
example : (check_3d90e3285a65_14 true true true true true true true true true true, check_3d90e3285a65_14 true true true true true true true true true false, check_3d90e3285a65_14 false true true true true true true true true true) =
    (true, false, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二十三条　客运出租汽车经营者和驾驶员禁止下列行为：
（一）使用伪造、变造或者失效的客运出租汽车营运证件；
（二）出租、出借客运出租汽车经营许可证件；
（三）将客运出租汽车交给无客运出租汽车驾驶员从业资格证的驾驶员营运；
（四）涂改、倒卖客运出租汽车专用发票；
（五）破坏、损毁、擅自拆卸客运出租汽车专用设施设备；
（六）在客运出租汽车车体规定位置外张贴、喷涂广告或者进行个性化装饰；
（七）在客运出租汽车车窗上张贴太阳膜、悬挂窗帘或者使用有色玻璃。
禁止行为 · 「客运出租汽车经营者和驾驶员禁止下列行为：」
-/
def check_3d90e3285a65_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3d90e3285a65_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3d90e3285a65_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3d90e3285a65_23, and_assoc]
example : (check_3d90e3285a65_23 false false false false false false false, check_3d90e3285a65_23 false false false false false false true, check_3d90e3285a65_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二十五条　客运出租汽车驾驶员有下列情形之一的，乘客有权拒绝支付乘车费用：
（一）无计价器、使用故障计价器，不使用或者不按照规定使用计价器；
（二）不出具当次有效客运出租汽车专用发票；
（三）起步价里程内车辆发生故障或者交通事故,不能及时将乘客送达目的地；
（四）拼客、甩客、倒客或者故意绕行。
任一情形 · 「客运出租汽车驾驶员有下列情形之一的，乘客有权拒绝支付乘车费用：」
-/
def check_3d90e3285a65_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3d90e3285a65_25 (x1 x2 x3 x4 : Bool) :
    check_3d90e3285a65_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3d90e3285a65_25, and_assoc]
example : (check_3d90e3285a65_25 false false false false, check_3d90e3285a65_25 false false false true, check_3d90e3285a65_25 true false false false) =
    (false, true, true) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第三十六条　客运出租汽车管理机构和客运出租汽车经营者受理投诉后，应当自受理之日起七个工作日内调查处理完毕并答复投诉人。情况特殊的，经受理单位负责人批准可以延长至十五日答复投诉人。不属于本单位处理的，应当及时移送有关部门处理。
乘客投诉计价器失准的，由质监部门校验，由此发生的费用由责任方承担。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_3d90e3285a65_36 := remaining .workday 7
theorem rule_3d90e3285a65_36 (used : Nat) :
    (∃ r : Int, check_3d90e3285a65_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3d90e3285a65_36 .workday 6, check_3d90e3285a65_36 .workday 7, check_3d90e3285a65_36 .workday 8, check_3d90e3285a65_36 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第三十七条　违反本条例规定，客运出租汽车经营者有下列情形之一的，由客运出租汽车管理机构吊销其客运出租汽车经营许可证、营运证：
（一）转让、质押、变卖客运出租汽车经营权的；
（二）向客运出租汽车驾驶员转嫁投资和经营风险的；
（三）参与客运出租汽车非法营运或者为其提供便利条件的；
（四）擅自停业的；
（五）服务质量信誉考核连续两年不合格的。
任一情形 · 「违反本条例规定，客运出租汽车经营者有下列情形之一的，由客运出租汽车管理机构吊销其客运出租汽车经营许可证、营运证：」
-/
def check_3d90e3285a65_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3d90e3285a65_37 (x1 x2 x3 x4 x5 : Bool) :
    check_3d90e3285a65_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3d90e3285a65_37, and_assoc]
example : (check_3d90e3285a65_37 false false false false false, check_3d90e3285a65_37 false false false false true, check_3d90e3285a65_37 true false false false false) =
    (false, true, true) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第三十八条　违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由客运出租汽车管理机构吊销其从业资格证：
（一）因交通违章、事故被吊销机动车驾驶证的；
（二）一年内被处罚三次以上的；
（三）利用不正当手段获取从业资格证的；
（四）参与客运出租汽车非法营运或者为其提供便利条件的；
（五）服务质量信誉考核连续两年不合格的；
（六）妨碍、阻挠或者抗拒客运出租汽车管理人员监督检查的。
任一情形 · 「违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由客运出租汽车管理机构吊销其从业资格证：」
-/
def check_3d90e3285a65_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3d90e3285a65_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3d90e3285a65_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3d90e3285a65_38, and_assoc]
example : (check_3d90e3285a65_38 false false false false false false, check_3d90e3285a65_38 false false false false false true, check_3d90e3285a65_38 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第四十条　违反本条例第二十二条第一款规定之一的，由客运出租汽车管理机构予以警告，责令限期改正；逾期不改正的，责令停运整顿，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3d90e3285a65_40 := inBand 200000 1000000
theorem rule_3d90e3285a65_40 (fen : Nat) :
    check_3d90e3285a65_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3d90e3285a65_40 199999, check_3d90e3285a65_40 200000, check_3d90e3285a65_40 1000000, check_3d90e3285a65_40 1000001) =
    (false, true, true, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第四十一条　违反本条例第二十三条第一项至三项规定之一的，由客运出租汽车管理机构责令停运整顿，暂扣客运出租汽车经营许可证或者驾驶员从业资格证，并处五千元以上一万元以下罚款。
违反本条例第二十三条第四项、第五项规定之一的，由客运出租汽车管理机构责令限期改正，并处一千元以上五千元以下罚款。
违反本条例第二十三条第六项、第七项规定之一的，由客运出租汽车管理机构责令限期改正，并处五百元以上二千元以下罚款。
违反本条例第二十三条规定，有违法所得的，没收违法所得。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3d90e3285a65_41 := inBand 500000 1000000
theorem rule_3d90e3285a65_41 (fen : Nat) :
    check_3d90e3285a65_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3d90e3285a65_41 499999, check_3d90e3285a65_41 500000, check_3d90e3285a65_41 1000000, check_3d90e3285a65_41 1000001) =
    (false, true, true, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第四十二条　违反本条例第二十四条第一项至十项规定之一的，由客运出租汽车管理机构责令限期改正，并处五十元以上二百元以下罚款；逾期不改正的，责令停运整顿，并处二百元以上二千元以下罚款。一年内三次以上违反第二十四条第一项至十项规定之一的，吊销其客运出租汽车驾驶员从业资格证。
违反本条例第二十四条第十一项、第十二项规定之一的，由客运出租汽车管理机构吊销其客运出租汽车驾驶员从业资格证。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3d90e3285a65_42 := inBand 5000 20000
theorem rule_3d90e3285a65_42 (fen : Nat) :
    check_3d90e3285a65_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3d90e3285a65_42 4999, check_3d90e3285a65_42 5000, check_3d90e3285a65_42 20000, check_3d90e3285a65_42 20001) =
    (false, true, true, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第四十三条　违反本条例规定，有下列情形之一的，由市客运出租汽车管理机构或者县（市、区）交通运输行政主管部门及其所属客运出租汽车管理机构按照下列规定处罚：
（一）超越批准范围营运的，处一千元以上五千元以下罚款；
（二）未取得客运出租汽车经营资格从事客运出租经营的，责令停止营运，并处三千元以上三万元以下罚款；有违法所得的，没收违法所得。
任一情形 · 「违反本条例规定，有下列情形之一的，由市客运出租汽车管理机构或者县（市、区）交通运输行政主管部门及其所属客运出租汽车管理机构按照下列规定处罚：」
-/
def check_3d90e3285a65_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3d90e3285a65_43 (x1 x2 : Bool) :
    check_3d90e3285a65_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3d90e3285a65_43]
example : (check_3d90e3285a65_43 false false, check_3d90e3285a65_43 false true, check_3d90e3285a65_43 true false) =
    (false, true, true) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第四十五条　违反本条例规定，交通运输行政主管部门及其客运出租汽车管理机构工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不依照本条例规定的条件、程序和期限实施行政许可的；
（二）发现违法行为不及时查处的；
（三）违法扣押客运出租汽车的；
（四）违法扣押、吊销客运出租汽车资格证件的；
（五）索取、收受他人财物或者谋取其他利益的；
（六）未在规定期限内处理乘客、驾驶员投诉的；
（七）其他玩忽职守、滥用职权、徇私舞弊行为。
任一情形 · 「违反本条例规定，交通运输行政主管部门及其客运出租汽车管理机构工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_3d90e3285a65_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3d90e3285a65_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3d90e3285a65_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3d90e3285a65_45, and_assoc]
example : (check_3d90e3285a65_45 false false false false false false false, check_3d90e3285a65_45 false false false false false false true, check_3d90e3285a65_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文
第二十七条　违反本办法规定，有下列行为之一的，由有关部门按照有关法律法规的规定予以处罚：
（一）在景区内进行开山、采石、开矿等破坏景观、植被和地形地貌活动的；
（二）在景区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品设施的。
任一情形 · 「违反本办法规定，有下列行为之一的，由有关部门按照有关法律法规的规定予以处罚：」
-/
def check_bf479d4cf2c6_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bf479d4cf2c6_27 (x1 x2 : Bool) :
    check_bf479d4cf2c6_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bf479d4cf2c6_27]
example : (check_bf479d4cf2c6_27 false false, check_bf479d4cf2c6_27 false true, check_bf479d4cf2c6_27 true false) =
    (false, true, true) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十一条　有下列行为之一的，由市容环境卫生主管部门除责令其纠正违法行为、采取补救措施外，可以并处十元以上二百元以下罚款：
（一）随地吐痰、便溺、乱扔果皮、纸屑、烟蒂和塑料包装袋以及其他废弃物的；
（二）乱倒垃圾、粪便、污水，向生活垃圾站（桶、池）内倾倒建筑垃圾、流体废弃物、动物尸体的；
（三）在街道和公共场所焚烧垃圾、树枝、树叶等杂物的；
（四）生活垃圾不实行袋装或者不按规定的时间、地点投放的；
（五）在建筑物、构筑物、设施及树木上涂写、刻画和张贴小广告等宣传品的；
（六）在主要街道两侧建筑物的屋顶、阳台、窗外和外走廊堆放和吊挂有碍观瞻物品的；
（七）在城市建成区、城乡交错区饲养鸡、鸭、鹅、兔、羊、猪等家禽、家畜的；
（八）在垃圾处置场放养猪、羊、鸡、鸭、鹅等家禽、家畜的；
（九）在城市规划区内行驶的机动车辆车体不洁，车身有明显污迹，车底、车轮附有大量泥沙，影响环境卫生和市容观瞻的。
任一情形 · 「有下列行为之一的，由市容环境卫生主管部门除责令其纠正违法行为、采取补救措施外，可以并处十元以上二百元以下罚款：」
-/
def check_978e1ca95937_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_978e1ca95937_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_978e1ca95937_51 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_978e1ca95937_51, and_assoc]
example : (check_978e1ca95937_51 false false false false false false false false false, check_978e1ca95937_51 false false false false false false false false true, check_978e1ca95937_51 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十二条　市容环境卫生责任区责任人不履行义务的，由市容环境卫生主管部门责令改正；拒不改正的，可处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_978e1ca95937_52 := inBand 5000 50000
theorem rule_978e1ca95937_52 (fen : Nat) :
    check_978e1ca95937_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_978e1ca95937_52 4999, check_978e1ca95937_52 5000, check_978e1ca95937_52 50000, check_978e1ca95937_52 50001) =
    (false, true, true, false) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十四条　有下列行为之一的，由市容环境卫生主管部门除责令其停止违法行为、采取补救措施外，可以并处五十元以上五百元以下罚款：
（一）未经批准在建筑物、构筑物和设施上张挂宣传条幅或者不按批准期限清理撤挂的；
（二）沿街建筑物上设置的檐板、遮阳（雨）蓬或者临街广告、标语牌、标志牌、牌匾、画廊、厨窗、灯饰等破损、污损或者内容过时，不及时维修、更换、拆除，影响市容的；
（三）维修作业时产生的枝叶、渣土、污泥等废弃物，不在当日清理的；
（四）厕所、化粪池满溢外流，污染环境的。
任一情形 · 「有下列行为之一的，由市容环境卫生主管部门除责令其停止违法行为、采取补救措施外，可以并处五十元以上五百元以下罚款：」
-/
def check_978e1ca95937_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_978e1ca95937_54 (x1 x2 x3 x4 : Bool) :
    check_978e1ca95937_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_978e1ca95937_54, and_assoc]
example : (check_978e1ca95937_54 false false false false, check_978e1ca95937_54 false false false true, check_978e1ca95937_54 true false false false) =
    (false, true, true) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十五条　在城市道路、桥梁及其他公共场所设摊经营、兜售物品或者未经批准在城市道路及其他公共场所举办活动的，由市容环境卫生主管部门责令纠正违法行为，可并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_978e1ca95937_55 := inBand 10000 50000
theorem rule_978e1ca95937_55 (fen : Nat) :
    check_978e1ca95937_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_978e1ca95937_55 9999, check_978e1ca95937_55 10000, check_978e1ca95937_55 50000, check_978e1ca95937_55 50001) =
    (false, true, true, false) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十七条　有下列行为之一的，由市容环境卫生主管部门除责令其停止违法行为，限期清理、拆除或者采取其他补救措施外，可以并处五百元以上一千元以下罚款：
（一）未经批准，擅自在街道两侧或者公共场地堆放物料，搭建建筑物、构筑物或者其他设施的；
（二）临街建筑、院落的垃圾和污水排放口朝向道路的；
（三）临街建设工程施工现场不围栏作业、建筑垃圾不及时清运的。
任一情形 · 「有下列行为之一的，由市容环境卫生主管部门除责令其停止违法行为，限期清理、拆除或者采取其他补救措施外，可以并处五百元以上一千元以下罚款：」
-/
def check_978e1ca95937_57 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_978e1ca95937_57 (x1 x2 x3 : Bool) :
    check_978e1ca95937_57 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_978e1ca95937_57, and_assoc]
example : (check_978e1ca95937_57 false false false, check_978e1ca95937_57 false false true, check_978e1ca95937_57 true false false) =
    (false, true, true) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十八条　有下列行为之一的，由市容环境卫生主管部门除责令其停止违法行为，限期采取补救措施外，并可按下列规定处以罚款：
（一）拆除违法建筑不及时清理垃圾的，每立方米处以二十元罚款；
（二）擅自接纳垃圾的，每立方米处以三十元罚款;
（三）运输流体、散装货物和垃圾的车辆不按规定苫盖、密闭运输的，处以二百元罚款；造成遗撒、泄露，污染路面的，按污染面积每平方米处以五元罚款;
（四）未领取城市垃圾准运证或者不按城市垃圾准运证上签注的路线拉运垃圾的，每车次处以二百元以上五百元以下罚款;
（五）未经市容环境卫生主管部门审查同意，从事市容和环境卫生经营活动的，处以三百元以上一千元以下罚款;
（六）将火车、汽（电）车上的垃圾和粪便抛撒或者清扫在道路和公共场所的，处以五百元以上一千元以下罚款;
（七）将垃圾倾倒于非指定场所的，每立方米处以五百元以上一千元以下罚款;
（八）占用道路或者公共场地经营机动车辆维修、装潢美容和清洗业务的，处以五百元以上五千元以下罚款;
（九）不按规定擅自焚烧、掩埋、外运或者随意倾倒有毒有害垃圾的，处以一千元以上一万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_978e1ca95937_58 := inBand 20000 50000
theorem rule_978e1ca95937_58 (fen : Nat) :
    check_978e1ca95937_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_978e1ca95937_58 19999, check_978e1ca95937_58 20000, check_978e1ca95937_58 50000, check_978e1ca95937_58 50001) =
    (false, true, true, false) := by decide

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文
第十一条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志使用的；
（三）妨碍生产或者人民生活、危及公共安全、影响道路畅通、损害市容市貌的；
（四）国家机关、文物保护单位、公共教育文化场所和名胜风景点的建筑控制地带；
（五）利用行道树、古树名木的；
（六）利用危房及其他可能危及安全的建筑和设施的；
（七）市、县（市）人民政府禁止设置户外广告设施的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_ade98f2ce3fb_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ade98f2ce3fb_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ade98f2ce3fb_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ade98f2ce3fb_11, and_assoc]
example : (check_ade98f2ce3fb_11 false false false false false false false, check_ade98f2ce3fb_11 false false false false false false true, check_ade98f2ce3fb_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文
第二十三条　规划行政部门自收到设置户外广告设施申请后，应当在20日内作出决定，符合条件的发给许可证，不符合条件的书面告知理由。
日数余量 · 「20日内」
-/
def check_ade98f2ce3fb_23 := remaining .day 20
theorem rule_ade98f2ce3fb_23 (used : Nat) :
    (∃ r : Int, check_ade98f2ce3fb_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ade98f2ce3fb_23 .day 19, check_ade98f2ce3fb_23 .day 20, check_ade98f2ce3fb_23 .day 21, check_ade98f2ce3fb_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第三十四条　违反本条例规定，有下列行为之一的，由有关行政执法部门除责令其纠正违法行为、采取补救措施外，可以并处五十元以上二百元以下罚款：
（一）随地吐痰或者便溺的；
（二）随意倾倒或者丢弃垃圾的；
（三）使用高音喇叭、音响器材等发出超过国家标准的噪
声，干扰周围居民生活的；
（四）在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放或者吊挂危害安全物品的。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关行政执法部门除责令其纠正违法行为、采取补救措施外，可以并处五十元以上二百元以下罚款：」
-/
def check_d817394c7037_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d817394c7037_34 (x1 x2 x3 x4 : Bool) :
    check_d817394c7037_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d817394c7037_34, and_assoc]
example : (check_d817394c7037_34 false false false false, check_d817394c7037_34 false false false true, check_d817394c7037_34 true false false false) =
    (false, true, true) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第三十五条　违反本条例规定，有下列行为之一的，由有关行政执法部门除责令改正，可以并处五十元以上五百元以下罚款：
（一）在禁止吸烟的公共场所吸烟的；
（二）在观看文艺演出或者体育比赛时，影响他人观看演
出、比赛或者影响演出、比赛正常进行的；
（三）使用公共自行车加装儿童座椅，拆解、破坏公共自行车及其设备的。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关行政执法部门除责令改正，可以并处五十元以上五百元以下罚款：」
-/
def check_d817394c7037_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d817394c7037_35 (x1 x2 x3 : Bool) :
    check_d817394c7037_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d817394c7037_35, and_assoc]
example : (check_d817394c7037_35 false false false, check_d817394c7037_35 false false true, check_d817394c7037_35 true false false) =
    (false, true, true) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第三十六条　违反本条例规定，露天焚烧秸秆、落叶等产生烟尘污染物质的，由有关行政执法部门责令改正，可以并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d817394c7037_36 := inBand 50000 200000
theorem rule_d817394c7037_36 (fen : Nat) :
    check_d817394c7037_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d817394c7037_36 49999, check_d817394c7037_36 50000, check_d817394c7037_36 200000, check_d817394c7037_36 200001) =
    (false, true, true, false) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第三十九条　违反本条例规定，在城镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品的，由有关行政执法部门予以警告，并责令改正或者限期清理；拒不改正或者清理的，对单位处一千元以上五千元以下罚款，对个人处一百元以上二百元以下罚款，可以代为清理，清理费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d817394c7037_39 := inBand 100000 500000
theorem rule_d817394c7037_39 (fen : Nat) :
    check_d817394c7037_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d817394c7037_39 99999, check_d817394c7037_39 100000, check_d817394c7037_39 500000, check_d817394c7037_39 500001) =
    (false, true, true, false) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第四十条　违反本条例规定，有下列行为之一的，由有关行政执法部门责令改正，并处一百元以上五百元以下罚款，可以没收犬只：
（一）携带犬只进入禁止进入场所的；
（二）未按照规定为犬只束牵引带的；
（三）未及时清除犬只粪便的。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关行政执法部门责令改正，并处一百元以上五百元以下罚款，可以没收犬只：」
-/
def check_d817394c7037_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d817394c7037_40 (x1 x2 x3 : Bool) :
    check_d817394c7037_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d817394c7037_40, and_assoc]
example : (check_d817394c7037_40 false false false, check_d817394c7037_40 false false true, check_d817394c7037_40 true false false) =
    (false, true, true) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第四十一条　违反本条例规定，互联网租赁自行车运营公司超量投放或者未及时清理违规停放自行车的，由有关行政执法部门责令限期改正，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d817394c7037_41 := inBand 1000000 5000000
theorem rule_d817394c7037_41 (fen : Nat) :
    check_d817394c7037_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d817394c7037_41 999999, check_d817394c7037_41 1000000, check_d817394c7037_41 5000000, check_d817394c7037_41 5000001) =
    (false, true, true, false) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第四十五条　本条例自2018年3月 1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_d817394c7037_45 := reached 20180301
theorem rule_d817394c7037_45 (d : Nat) (h : check_d817394c7037_45 d) (later : Nat) (le : d ≤ later) :
    check_d817394c7037_45 later := reached_later h le
example : ¬ check_d817394c7037_45 20180228 ∧ check_d817394c7037_45 20180301 := by
  unfold check_d817394c7037_45 reached
  decide

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文
第十二条　在文物保护单位的保护范围内，禁止下列行为：
（一）刻划、涂污或者损坏文物；
（二）堆放易燃、易爆物品；
（三）擅自拓印石刻、复制文物、测绘古建筑和纪念建筑物；
（四）擅自拍摄室内塑像、壁画；
（五）擅自将有文物价值的建筑物、场地外借、出租、占用。
禁止行为 · 「在文物保护单位的保护范围内，禁止下列行为：」
-/
def check_b305528cc6c1_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b305528cc6c1_12 (x1 x2 x3 x4 x5 : Bool) :
    check_b305528cc6c1_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b305528cc6c1_12, and_assoc]
example : (check_b305528cc6c1_12 false false false false false, check_b305528cc6c1_12 false false false false true, check_b305528cc6c1_12 true false false false false) =
    (false, true, true) := by decide

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文
第二十二条　市、县（市、区）文物主管部门应当在文物普查的基础上，会同规划、建设等有关部门划定地下文物保护区域。在地下文物保护区域内进行建设工程，应当按以下程序办理：
（一）建设单位在选址时，先向当地文物主管部门提交文物调查申请，由文物主管部门组织力量进行实地调查，并于七日内签发文物保护意见书；规划主管部门凭文物保护意见书办理有关手续。
（二）建设单位在取得建设工程规划批准手续后，应当及时到文物主管部门办理文物勘探手续，由文物主管部门组织有考古勘探资质的单位进行勘探，对发现的文物遗迹或者墓葬进行发掘后，建设单位持文物主管部门的文物勘探发掘竣工通知书，向建设主管部门办理建设工程施工许可证。
日数余量 · 「七日内」
-/
def check_b305528cc6c1_22 := remaining .day 7
theorem rule_b305528cc6c1_22 (used : Nat) :
    (∃ r : Int, check_b305528cc6c1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b305528cc6c1_22 .day 6, check_b305528cc6c1_22 .day 7, check_b305528cc6c1_22 .day 8, check_b305528cc6c1_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文
第十一条　晋祠围墙内禁止下列行为：
（一）擅自拓印石刻、复制文物、测绘古建筑和纪念建筑物；
（二）擅自拍摄室内塑像、壁画；
（三）刻划、涂污文物；
（四）攀登、毁坏树木和毁坏绿地；
（五）捞鱼、扔杂物；
（六）燃放烟花爆竹、焚烧杂物。
禁止行为 · 「晋祠围墙内禁止下列行为：」
-/
def check_b1be7eda5f05_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b1be7eda5f05_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b1be7eda5f05_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b1be7eda5f05_11, and_assoc]
example : (check_b1be7eda5f05_11 false false false false false false, check_b1be7eda5f05_11 false false false false false true, check_b1be7eda5f05_11 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文
第十七条　在晋祠保护区内禁止下列行为：
（一）随意堆放、倾倒垃圾；
（二）超标准排放废气、废水；
（三）堆放工业固体废物；
（四）砍伐树木、破坏植被；
（五）擅自打井、挖泉。
禁止行为 · 「在晋祠保护区内禁止下列行为：」
-/
def check_b1be7eda5f05_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b1be7eda5f05_17 (x1 x2 x3 x4 x5 : Bool) :
    check_b1be7eda5f05_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b1be7eda5f05_17, and_assoc]
example : (check_b1be7eda5f05_17 false false false false false, check_b1be7eda5f05_17 false false false false true, check_b1be7eda5f05_17 true false false false false) =
    (false, true, true) := by decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文
第二十三条　违反本条例规定，有下列行为之一的，由相关行政主管部门依法给予处罚：
（一）擅自打井、挖泉、截流、引水的；
（二）将已污染含水层与未污染含水层地下水混合开采的；
（三）将勘探孔变更为水源井的；
（四）擅自启用已封闭的矿井和取水工程取水的。
任一情形 · 「违反本条例规定，有下列行为之一的，由相关行政主管部门依法给予处罚：」
-/
def check_5289593fbb88_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5289593fbb88_23 (x1 x2 x3 x4 : Bool) :
    check_5289593fbb88_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5289593fbb88_23, and_assoc]
example : (check_5289593fbb88_23 false false false false, check_5289593fbb88_23 false false false true, check_5289593fbb88_23 true false false false) =
    (false, true, true) := by decide

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文
第十八条　在二级保护区内，禁止下列行为：
（一）损毁树木、绿地；
（二）种植不符合生态要求的植物；
（三）规模化畜禽养殖；
（四）三级保护区内控制的行为；
（五）法律法规禁止的其他行为。
禁止行为 · 「在二级保护区内，禁止下列行为：」
-/
def check_d7d3b02e592c_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d7d3b02e592c_18 (x1 x2 x3 x4 x5 : Bool) :
    check_d7d3b02e592c_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d7d3b02e592c_18, and_assoc]
example : (check_d7d3b02e592c_18 false false false false false, check_d7d3b02e592c_18 false false false false true, check_d7d3b02e592c_18 true false false false false) =
    (false, true, true) := by decide

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文
第十九条　在一级保护区内，禁止下列行为：
（一）擅自填埋、占用水域；
（二）擅自取水或者无序抽排水；
（三）影响水体安全的爆破、采石、取土等行为；
（四）建设妨碍行洪的建筑物、构筑物以及种植妨碍行洪、输水的林木；
（五）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（六）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（七）向晋阳湖内排放污水；
（八）电鱼、毒鱼、炸鱼；
（九）不符合环保要求的机动船舶进入晋阳湖水面；
（十）二、三级保护区内禁止、控制的行为；
（十一）法律法规禁止的其他行为。
禁止行为 · 「在一级保护区内，禁止下列行为：」
-/
def check_d7d3b02e592c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d7d3b02e592c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d7d3b02e592c_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d7d3b02e592c_19, and_assoc]
example : (check_d7d3b02e592c_19 false false false false false false false false false false false, check_d7d3b02e592c_19 false false false false false false false false false false true, check_d7d3b02e592c_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文
第三十七条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_d7d3b02e592c_37 := reached 20211101
theorem rule_d7d3b02e592c_37 (d : Nat) (h : check_d7d3b02e592c_37 d) (later : Nat) (le : d ≤ later) :
    check_d7d3b02e592c_37 later := reached_later h le
example : ¬ check_d7d3b02e592c_37 20211031 ∧ check_d7d3b02e592c_37 20211101 := by
  unfold check_d7d3b02e592c_37 reached
  decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文
第三十六条　违反本办法规定，机动车排放检验机构有下列行为之一的，由市生态环境主管部门依法予以处罚：
（一）未按照规定的污染物排放标准、检验方法和技术规范进行检验的；
（二）未接受市生态环境主管部门远程监控，实现检验数据和电子检验报告实时共享，并按照国家规定保存检验信息和有关技术资料的；
（三）未保证监控设备正常、有效运转，或者遮挡、擅自调整监控设备位置，或者损坏、擅自删除视频录像资料的；
（四）未公示检验制度、检验程序、检验方法、实时检验全过程、排放限值标准、收费标准和监督投诉电话等内容的；
（五）经营或者参与经营机动车排气污染治理等维修业务的。
任一情形 · 「违反本办法规定，机动车排放检验机构有下列行为之一的，由市生态环境主管部门依法予以处罚：」
-/
def check_6ba9e0822b7a_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ba9e0822b7a_36 (x1 x2 x3 x4 x5 : Bool) :
    check_6ba9e0822b7a_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ba9e0822b7a_36, and_assoc]
example : (check_6ba9e0822b7a_36 false false false false false, check_6ba9e0822b7a_36 false false false false true, check_6ba9e0822b7a_36 true false false false false) =
    (false, true, true) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第十三条　进入森林防火区的人员禁止下列行为：
（一）上坟烧纸、燃放烟花爆竹、开山放炮；
（二）吸烟、野炊、烤火、狩猎；
（三）烧垃圾，烧草、烧秸秆等烧荒行为；
（四）产生火灾隐患的其他行为。
禁止行为 · 「进入森林防火区的人员禁止下列行为：」
-/
def check_79e935a19015_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_79e935a19015_13 (x1 x2 x3 x4 : Bool) :
    check_79e935a19015_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_79e935a19015_13, and_assoc]
example : (check_79e935a19015_13 false false false false, check_79e935a19015_13 false false false true, check_79e935a19015_13 true false false false) =
    (false, true, true) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第四十条　违反本条例规定，森林、林木、林地的经营单位或者个人未履行森林防火责任的，由市、县（市、区）人民政府林业主管部门责令改正，对个人处500元以上5000元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_79e935a19015_40 := inBand 50000 500000
theorem rule_79e935a19015_40 (fen : Nat) :
    check_79e935a19015_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_79e935a19015_40 49999, check_79e935a19015_40 50000, check_79e935a19015_40 500000, check_79e935a19015_40 500001) =
    (false, true, true, false) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第四十二条　违反本条例第十三条、第十四条规定的，由市、县（市、区）人民政府林业主管部门给予警告，可并处1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_79e935a19015_42 := inBand 100000 300000
theorem rule_79e935a19015_42 (fen : Nat) :
    check_79e935a19015_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_79e935a19015_42 99999, check_79e935a19015_42 100000, check_79e935a19015_42 300000, check_79e935a19015_42 300001) =
    (false, true, true, false) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第四十三条　违反本条例第十七条、第十八条规定拒绝接受森林防火检查或者接到森林火灾隐患整改通知书逾期不消除火灾隐患的，由市、县（市、区）人民政府林业主管部门责令改正，给予警告，对个人并处1000元以上2000元以下罚款，对单位并处5000元以上1万元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_79e935a19015_43 := inBand 100000 200000
theorem rule_79e935a19015_43 (fen : Nat) :
    check_79e935a19015_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_79e935a19015_43 99999, check_79e935a19015_43 100000, check_79e935a19015_43 200000, check_79e935a19015_43 200001) =
    (false, true, true, false) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文
第五十二条　违反本条例规定，有下列情形之一的，由有关主管部门依法处理：
（一）拒绝接收适龄残疾少年儿童接受义务教育的；
（二）残疾人搭乘公共交通工具时拒绝其免费携带随身辅助器具的；
（三）拒绝将符合条件的残疾人纳入最低生活保障范围的；
（四）侵占、变更和影响无障碍设施正常使用的；
（五）用人单位拒绝按规定安排残疾人就业的；
（六）用人单位未依法为残疾人缴纳相关社会保险的；
（七）其他损害残疾人权益的情形。
任一情形 · 「违反本条例规定，有下列情形之一的，由有关主管部门依法处理：」
-/
def check_5adcd3d18e69_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5adcd3d18e69_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5adcd3d18e69_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5adcd3d18e69_52, and_assoc]
example : (check_5adcd3d18e69_52 false false false false false false false, check_5adcd3d18e69_52 false false false false false false true, check_5adcd3d18e69_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文
第九条　火化遗体必须凭公安部门或者卫生行政部门规定的医疗机构出具的死亡证明。
应实行火葬的非正常死亡人员，经公安或者司法部门检验作出结论后，应当在七日内火化。
遇有死因未定、身份不明或者其他情况需要复验的，应当保存尸体。对排除刑事案件致死的未知名尸体，由处置单位制作证明材料并登发启示或者公示，三十日内仍无人认领的，由县级以上公安机关出具证明材料，书面通知殡仪馆火化尸体。火化后骨灰三个月内无人认领的，由殡仪馆自行处理。
患甲类传染病死亡的，其亲属或者所在单位应当立即报告殡葬管理机构和疾病预防控制机构，按照规定立即消毒，并在二十四小时内将遗体火化。
医疗教学、科研等单位需要利用遗体进行教学、科研的，由使用遗体的单位与死者家属商定后，到市民政部门办理运尸手续。保留遗体所需费用，由要求保留者承担。
日数余量 · 「七日内」
-/
def check_da2ff37411b1_9 := remaining .day 7
theorem rule_da2ff37411b1_9 (used : Nat) :
    (∃ r : Int, check_da2ff37411b1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_da2ff37411b1_9 .day 6, check_da2ff37411b1_9 .day 7, check_da2ff37411b1_9 .day 8, check_da2ff37411b1_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文
第二十七条　违反本办法，有下列行为之一的，由市殡葬管理机构会同工商行政部门责令停止生产、销售，没收违法所得，并处以违法所得1倍以上3倍以下罚款：
（一）未领取营业执照，非法生产、销售丧葬用品的；
（二）生产、销售丧葬迷信用品的；
（三）在实行火葬的地区内生产、经营棺木等土葬用品的。
任一情形 · 「违反本办法，有下列行为之一的，由市殡葬管理机构会同工商行政部门责令停止生产、销售，没收违法所得，并处以违法所得1倍以上3倍以下罚款：」
-/
def check_da2ff37411b1_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_da2ff37411b1_27 (x1 x2 x3 : Bool) :
    check_da2ff37411b1_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_da2ff37411b1_27, and_assoc]
example : (check_da2ff37411b1_27 false false false, check_da2ff37411b1_27 false false true, check_da2ff37411b1_27 true false false) =
    (false, true, true) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第二十一条　法律援助机构应当自受理之日起三个工作日内完成审查并作出是否提供法律援助的决定。
对符合法律援助条件的，法律援助机构应当作出提供法律援助的书面决定，指派法律服务机构安排法律援助人员提供法律服务，也可以安排本机构工作人员办理。
对不符合法律援助条件的，应当作出不提供法律援助的书面决定并告知理由。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_7b021c09fea8_21 := remaining .workday 3
theorem rule_7b021c09fea8_21 (used : Nat) :
    (∃ r : Int, check_7b021c09fea8_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7b021c09fea8_21 .workday 2, check_7b021c09fea8_21 .workday 3, check_7b021c09fea8_21 .workday 4, check_7b021c09fea8_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第二十三条　有下列情形之一的，法律援助机构可以先行提供法律服务：
（一）诉讼、劳动争议仲裁、行政复议时效即将届满的；
（二）应当立即采取财产保全措施的；
（三）因情况紧急，不及时处理可能引发严重后果的；
（四）其他特殊情况。
任一情形 · 「有下列情形之一的，法律援助机构可以先行提供法律服务：」
-/
def check_7b021c09fea8_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b021c09fea8_23 (x1 x2 x3 x4 : Bool) :
    check_7b021c09fea8_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b021c09fea8_23, and_assoc]
example : (check_7b021c09fea8_23 false false false false, check_7b021c09fea8_23 false false false true, check_7b021c09fea8_23 true false false false) =
    (false, true, true) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第二十六条　公安机关、人民检察院发现犯罪嫌疑人、被告人依法属于指定辩护情形的，应当在三日内书面通知同级法律援助机构指派律师为其辩护，并将通知辩护公函和采取强制措施决定书、起诉意见书副本或者复印件和其他必需的材料，送交法律援助机构。法律援助机构应当自收到通知辩护公函之日起三日内，指派辩护律师，并函告公安机关、人民检察院。
日数余量 · 「自收到通知辩护公函之日起三日内」
-/
def check_7b021c09fea8_26 := remaining .day 3
theorem rule_7b021c09fea8_26 (used : Nat) :
    (∃ r : Int, check_7b021c09fea8_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7b021c09fea8_26 .day 2, check_7b021c09fea8_26 .day 3, check_7b021c09fea8_26 .day 4, check_7b021c09fea8_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第三十条　法律援助案件结案后，法律援助人员应当在十五日内向法律援助机构提交有关法律文书副本或者复印件、结案报告等材料。
法律援助机构应当按照规定做好案卷归档工作。
日数余量 · 「十五日内」
-/
def check_7b021c09fea8_30 := remaining .day 15
theorem rule_7b021c09fea8_30 (used : Nat) :
    (∃ r : Int, check_7b021c09fea8_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7b021c09fea8_30 .day 14, check_7b021c09fea8_30 .day 15, check_7b021c09fea8_30 .day 16, check_7b021c09fea8_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十条　流动人口到达本市拟居住十日以上的，应当自到达之日起十日内持本人居民身份证或者户口簿等有效身份证明到居住地公安派出所申报居住登记。
流动人口在申报居住登记时，应当提供真实、准确、完整的信息。
日数余量 · 「自到达之日起十日内」
-/
def check_66864027d765_10 := remaining .day 10
theorem rule_66864027d765_10 (used : Nat) :
    (∃ r : Int, check_66864027d765_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_66864027d765_10 .day 9, check_66864027d765_10 .day 10, check_66864027d765_10 .day 11, check_66864027d765_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十一条　在宾馆、酒店、旅店、招待所等可供住宿的经营性服务场所居住的流动人口，由该场所的经营管理单位办理居住登记；在学校、培训机构寄宿就学或者培训的流动人口，由学校、培训机构办理居住登记；在救助机构接受救助的流动人口，由救助机构办理居住登记。
前款规定负责办理流动人口居住登记的单位，应当将流动人口信息及时上传至公安机关流动人口信息管理平台，或者自办理居住登记之日起七个工作日内，将登记情况书面报告居住地公安派出所。
工作日数余量 · 「自办理居住登记之日起七个工作日内」
-/
def check_66864027d765_11 := remaining .workday 7
theorem rule_66864027d765_11 (used : Nat) :
    (∃ r : Int, check_66864027d765_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_66864027d765_11 .workday 6, check_66864027d765_11 .workday 7, check_66864027d765_11 .workday 8, check_66864027d765_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十四条　企业、个体经济组织、民办非企业等用人单位录用流动人口的，用人单位应当自录用之日起七个工作日内向所在地公安派出所统一办理居住登记。用人单位与流动人口解除或者终止劳动合同的，用人单位应当自解除之日起七个工作日内报告所在地公安派出所。
居住在建筑工程施工工地的流动人口，由施工单位负责到居住地公安派出所办理居住登记。
工作日数余量 · 「自录用之日起七个工作日内」
-/
def check_66864027d765_14 := remaining .workday 7
theorem rule_66864027d765_14 (used : Nat) :
    (∃ r : Int, check_66864027d765_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_66864027d765_14 .workday 6, check_66864027d765_14 .workday 7, check_66864027d765_14 .workday 8, check_66864027d765_14 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十九条　申领居住证，应当向居住地公安派出所提交本人居民身份证、本人相片以及居住地住址、就业、就读等证明材料。
居住地住址证明包括房屋租赁合同、房屋产权证明文件、购房合同或者房屋出租人、用人单位、就读学校出具的住宿证明等；就业证明包括工商营业执照、劳动合同、用人单位出具的劳动关系证明或者其他能够证明有合法稳定就业的材料等；就读证明包括学生证、就读学校出具的其他能够证明连续就读的材料等。
公安派出所接到申请人提交的申领居住证相关证明材料后，材料齐全的，应当受理并出具回执。对符合申领条件的，应当自受理之日起十个工作日内核发居住证，偏远地区的可延长至十五个工作日。对不符合申领条件的，应当告知申请人，并说明理由。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_66864027d765_19 := remaining .workday 10
theorem rule_66864027d765_19 (used : Nat) :
    (∃ r : Int, check_66864027d765_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_66864027d765_19 .workday 9, check_66864027d765_19 .workday 10, check_66864027d765_19 .workday 11, check_66864027d765_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第二十一条　流动人口居住、就业等居住登记内容改变的，应当自改变之日起七个工作日内到居住地公安派出所办理变更登记。
流动人口离开本市到其他市、县居住的，应当到居住地公安派出所办理注销登记。
工作日数余量 · 「自改变之日起七个工作日内」
-/
def check_66864027d765_21 := remaining .workday 7
theorem rule_66864027d765_21 (used : Nat) :
    (∃ r : Int, check_66864027d765_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_66864027d765_21 .workday 6, check_66864027d765_21 .workday 7, check_66864027d765_21 .workday 8, check_66864027d765_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第三十七条　违反本条例规定，有下列情形之一的，由公安机关予以处罚：
（一）流动人口未申报居住登记或者不办理居住变更登记的，应当责令限期改正；逾期不改正的，处一百元罚款；
（二）企业、个体经济组织、民办非企业等用人单位或者建筑工程施工单位未按照规定办理流动人口居住登记的，应当责令改正，并处五百元以上三千元以下罚款；
（三）房屋出租人或者其委托代理人未协助流动人口办理居住登记的，应当责令改正，并处二百元以上五百元以下罚款；
（四）房屋租赁、职业介绍等中介服务机构未将信息报送当地公安派出所的，应当责令改正，并处三百元以上一千元以下罚款；
（五）物业服务企业、大型集贸市场、商品集散地经营管理机构未按规定报告流动人口基本情况的，应当责令改正，并处五百元以上二千元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关予以处罚：」
-/
def check_66864027d765_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_66864027d765_37 (x1 x2 x3 x4 x5 : Bool) :
    check_66864027d765_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_66864027d765_37, and_assoc]
example : (check_66864027d765_37 false false false false false, check_66864027d765_37 false false false false true, check_66864027d765_37 true false false false false) =
    (false, true, true) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第三十九条　有下列行为之一的，由公安机关处二百元以上一千元以下罚款；有违法所得的，没收违法所得：
（一）冒用他人居住证或者使用骗领的居住证；
（二）购买、出售、使用伪造、变造的居住证。
伪造、变造居住证的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
伪造、变造的居住证和骗领的居住证，由公安机关予以收缴。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_66864027d765_39 := inBand 20000 100000
theorem rule_66864027d765_39 (fen : Nat) :
    check_66864027d765_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_66864027d765_39 19999, check_66864027d765_39 20000, check_66864027d765_39 100000, check_66864027d765_39 100001) =
    (false, true, true, false) := by decide

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文
第三十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_1364724a2e98_39 := reached 20200101
theorem rule_1364724a2e98_39 (d : Nat) (h : check_1364724a2e98_39 d) (later : Nat) (le : d ≤ later) :
    check_1364724a2e98_39 later := reached_later h le
example : ¬ check_1364724a2e98_39 20191231 ∧ check_1364724a2e98_39 20200101 := by
  unfold check_1364724a2e98_39 reached
  decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第十三条　开发建设单位应当在新建物业项目依法交付使用后三十日内，向前期物业服务企业移交下列资料，并履行移交手续：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业管理必需的其他资料。
前期物业服务企业在服务合同终止后十五日内，应当将前款所列资料移交业主委员会或者新确定的物业服务企业，因特殊情况不能移交的，由所属街道办事处、乡（镇）人民政府代为保管。
日数余量 · 「三十日内」
-/
def check_a9475638fdb3_13 := remaining .day 30
theorem rule_a9475638fdb3_13 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a9475638fdb3_13 .day 29, check_a9475638fdb3_13 .day 30, check_a9475638fdb3_13 .day 31, check_a9475638fdb3_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第十七条　符合业主大会成立条件的，由该物业管理区域内百分之二十以上的业主依法向街道办事处或者乡（镇）人民政府提出成立业主大会的申请。
街道办事处或者乡（镇）人民政府应当自收到申请之日起三十日内，组织、指导和协助业主成立首次业主大会会议筹备组。
筹备组人数应当为单数，由业主、居（村）民委员会、街道办事处或者乡（镇）人民政府、公安派出所、开发建设单位等派员组成。筹备组组长由街道办事处或者乡（镇）人民政府派员担任。业主成员由街道办事处或者乡（镇）人民政府组织业主推荐产生，业主成员不少于筹备组成员的百分之五十。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_a9475638fdb3_17 := remaining .day 30
theorem rule_a9475638fdb3_17 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a9475638fdb3_17 .day 29, check_a9475638fdb3_17 .day 30, check_a9475638fdb3_17 .day 31, check_a9475638fdb3_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第十八条　筹备组应当自成立之日起九十日内完成下列筹备工作，并召开首次业主大会：
（一）确定首次业主大会会议召开的时间、地点、内容和形式；
（二）确认业主身份和投票权；
（三）拟定管理规约和业主大会议事规则草案；
（四）拟定业主委员会委员候选人条件和选举办法；
（五）确定首次业主大会会议的召开方案、表决议案；
（六）召开首次业主大会会议的其他筹备工作。
前款规定应当在首次业主大会会议召开十五日前在物业管理区域内显著位置公示，业主对公示内容有异议的，应当在公示期内以书面形式向筹备组提出意见，筹备组应当在收到书面意见之日起七日内决定是否采纳并书面答复。
业主大会成立后，筹备组自动解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_a9475638fdb3_18 := remaining .day 90
theorem rule_a9475638fdb3_18 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a9475638fdb3_18 .day 89, check_a9475638fdb3_18 .day 90, check_a9475638fdb3_18 .day 91, check_a9475638fdb3_18 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第二十四条　业主大会选举产生新一届业主委员会之日起十日内，上一届业主委员会应当将其保管的有关凭证、档案等资料、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会，并完成交接工作。
业主委员会委员资格在任期内提前终止的，应当在终止之日起三日内向本届业主委员会移交由其保管的前款所列资料及财物。
业主委员会不按时移交的，所在地街道办事处、乡（镇）人民政府应当责令其限期移交。
日数余量 · 「十日内」
-/
def check_a9475638fdb3_24 := remaining .day 10
theorem rule_a9475638fdb3_24 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9475638fdb3_24 .day 9, check_a9475638fdb3_24 .day 10, check_a9475638fdb3_24 .day 11, check_a9475638fdb3_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第三十四条　物业服务企业不得有下列行为：
（一）将物业管理区域内的全部物业服务项目一并委托给他人；
（二）擅自改变共用部位、共用设施设备用途或者利用其进行经营；
（三）强行向业主、物业使用人指定特定服务企业或者推销商品；
（四）物业服务合同终止后，拒不移交相关资料资产；
（五）物业服务企业未按照服务合同约定，擅自退出物业管理区域；
（六）擅自泄露业主信息或者将其用于与物业管理无关的活动；
（七）违反法律、法规规定的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_a9475638fdb3_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9475638fdb3_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9475638fdb3_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9475638fdb3_34, and_assoc]
example : (check_a9475638fdb3_34 false false false false false false false, check_a9475638fdb3_34 false false false false false false true, check_a9475638fdb3_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第四十八条　在物业管理区域内，发生下列危及房屋安全和人身财产安全的紧急情况时，可以不经过专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主表决同意，申请使用维修资金：
（一）电梯故障；
（二）消防设施故障；
（三）屋面、外墙渗漏；
（四）排水设施堵塞、爆裂；
（五）楼体外立面存在脱落危险；
（六）其他危及房屋安全和人身财产安全的紧急情况。
需要应急使用维修资金的，业主委员会、物业服务企业或者公有住房售房单位持相关专业机构出具的鉴定报告向市、县（市）维修资金管理机构提出申请。
没有业主委员会、物业服务企业或者公有住房售房单位的，由社区居（村）民委员会提出申请。
维修资金管理机构应当自收到应急维修资金使用书面申请之日起三个工作日内完成审核。应急维修工程竣工验收后，应当将使用维修资金总额及业主分摊情况在物业管理区域内显著位置公示。
维修资金管理机构应当方便快捷地处理应急维修事项，加强监督管理，保障资金安全。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起三个工作日内」
-/
def check_a9475638fdb3_48 := remaining .workday 3
theorem rule_a9475638fdb3_48 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a9475638fdb3_48 .workday 2, check_a9475638fdb3_48 .workday 3, check_a9475638fdb3_48 .workday 4, check_a9475638fdb3_48 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第五十六条　相关单位和个人可以通过政务热线或者有关部门公布的投诉、举报受理方式，对物业管理的违法、违规行为投诉、举报。
有关部门在接到投诉、举报后应当登记，属于本部门职权范围的事项，应当受理，并在十日内予以回复。
日数余量 · 「十日内」
-/
def check_a9475638fdb3_56 := remaining .day 10
theorem rule_a9475638fdb3_56 (used : Nat) :
    (∃ r : Int, check_a9475638fdb3_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9475638fdb3_56 .day 9, check_a9475638fdb3_56 .day 10, check_a9475638fdb3_56 .day 11, check_a9475638fdb3_56 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第五十七条　开发建设单位在物业管理区域内不按照规定配置必要物业管理用房的，由县级以上房产主管部门责令限期改正，给予警告，没收违法所得，并处以十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a9475638fdb3_57 := inBand 10000000 50000000
theorem rule_a9475638fdb3_57 (fen : Nat) :
    check_a9475638fdb3_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a9475638fdb3_57 9999999, check_a9475638fdb3_57 10000000, check_a9475638fdb3_57 50000000, check_a9475638fdb3_57 50000001) =
    (false, true, true, false) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第五十八条　开发建设单位擅自处置属于业主的物业共用部位、共用设施设备的所有权或者使用权的，由县级以上房产主管部门处以五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_a9475638fdb3_58 := inBand 5000000 20000000
theorem rule_a9475638fdb3_58 (fen : Nat) :
    check_a9475638fdb3_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a9475638fdb3_58 4999999, check_a9475638fdb3_58 5000000, check_a9475638fdb3_58 20000000, check_a9475638fdb3_58 20000001) =
    (false, true, true, false) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第六十一条　物业服务企业有下列行为之一的，由房产主管部门责令限期改正，依法给予相应的处罚：
（一）将物业服务合同约定的全部服务项目委托给他人的；
（二）擅自改变共用部位、共用设施设备用途或者利用其进行经营的；
（三）物业服务合同终止后，拒绝移交相关资料资产的。
任一情形 · 「物业服务企业有下列行为之一的，由房产主管部门责令限期改正，依法给予相应的处罚：」
-/
def check_a9475638fdb3_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a9475638fdb3_61 (x1 x2 x3 : Bool) :
    check_a9475638fdb3_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a9475638fdb3_61, and_assoc]
example : (check_a9475638fdb3_61 false false false, check_a9475638fdb3_61 false false true, check_a9475638fdb3_61 true false false) =
    (false, true, true) := by decide

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文
第四十四条　违反本条例规定，有下列情形之一的，由市、县（市、区）卫生行政部门予以取缔，没收违法所得，可以并处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）市血液中心、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0d1e46b165a9_44 := inBand 1000000 10000000
theorem rule_0d1e46b165a9_44 (fen : Nat) :
    check_0d1e46b165a9_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0d1e46b165a9_44 999999, check_0d1e46b165a9_44 1000000, check_0d1e46b165a9_44 10000000, check_0d1e46b165a9_44 10000001) =
    (false, true, true, false) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第二十五条　驾驶电动自行车，不得有下列行为：
（一）故意遮挡、污损号牌，套用、挪用、伪造、变造或者使用伪造、变造的电动自行车号牌和行驶证；
（二）在城市快速路行驶；
（三）最高时速超过国家规定的限速标准；
（四）醉酒后驾驶；
（五）牵引动物；
（六）以手持方式接打电话；
（七）载物高度自地面起超过1.5米，宽度左右各超出车
把0.15米，长度前端超出车轮，后端超出车身0.3米；
（八）驾驶时扶身并行、互相追逐或者曲折竞驶；
（九）驾驶时双手离把或者手中持物；
（十）驾驶拼装、加装、改装的电动自行车；
（十一）逆向行驶；
（十二）法律法规规定的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_034014c7c57e_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_034014c7c57e_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_034014c7c57e_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_034014c7c57e_25, and_assoc]
example : (check_034014c7c57e_25 false false false false false false false false false false false false, check_034014c7c57e_25 false false false false false false false false false false false true, check_034014c7c57e_25 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第三十九条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）驾驶电动自行车未按照规定安装号牌和携带行驶证的；
（二）不遵守交通信号灯、交通标志、交通标线，不服从交通警察指挥或者交通协管人员引导的；
（三）在路段上横过机动车道，不下车推行的；
（四）驾驶时双手离把或者手中持物的；
（五）不按照规定停放的；
（六）电动自行车载人载物超出规定的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_034014c7c57e_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_034014c7c57e_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_034014c7c57e_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_034014c7c57e_39, and_assoc]
example : (check_034014c7c57e_39 false false false false false false, check_034014c7c57e_39 false false false false false true, check_034014c7c57e_39 true false false false false false) =
    (false, true, true) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第四十条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：
（一）牵引动物的；
（二）以手持方式接打电话的；
（三）有非机动车道不在非机动车道行驶或者没有非机动车道不靠车行道右侧行驶的；
（四）违反规定进入专用车道内行驶的；
（五）驾驶时扶身并行、互相追逐或者曲折竞驶的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：」
-/
def check_034014c7c57e_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_034014c7c57e_40 (x1 x2 x3 x4 x5 : Bool) :
    check_034014c7c57e_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_034014c7c57e_40, and_assoc]
example : (check_034014c7c57e_40 false false false false false, check_034014c7c57e_40 false false false false true, check_034014c7c57e_40 true false false false false) =
    (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第十六条　电梯安装、改造、修理的施工单位应当在施工前将拟进行的安装、改造、修理情况书面告知市人民政府市场监督管理部门。
电梯安装、改造、重大修理过程，应当经检验机构按照安全技术规范的要求进行监督检验。未经监督检验或者监督检验不合格的，不得交付使用。
电梯安装、改造、重大修理竣工并经监督检验合格后，施工单位应当在三十日内将钥匙、相关技术资料和文件等移交给电梯使用单位。电梯使用单位应当将相关技术资料和文件存入安全技术档案。
建设单位作为电梯使用单位，退出电梯使用管理时，应当向电梯所有权人或者电梯所有权人委托的电梯使用单位移交电梯安全技术档案。
电梯交付使用前，建设单位或者安装、改造、重大修理的施工单位应当采取有效措施，防止电梯被擅自使用。
日数余量 · 「三十日内」
-/
def check_efcbc5125ba5_16 := remaining .day 30
theorem rule_efcbc5125ba5_16 (used : Nat) :
    (∃ r : Int, check_efcbc5125ba5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_efcbc5125ba5_16 .day 29, check_efcbc5125ba5_16 .day 30, check_efcbc5125ba5_16 .day 31, check_efcbc5125ba5_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十三条　电梯使用单位停用电梯的，应当在电梯出入口设置停用标志，并采取安全措施避免使用。
电梯拟停用一年以上的，电梯使用单位应当自停用之日起三十日内，依法办理停用手续；电梯重新启用前，应当按照国家和省有关规定向检验机构申请定期检验，检验合格后方可启用，并书面告知电梯所在地县（市、区）人民政府市场监督管理部门。
日数余量 · 「自停用之日起三十日内」
-/
def check_efcbc5125ba5_23 := remaining .day 30
theorem rule_efcbc5125ba5_23 (used : Nat) :
    (∃ r : Int, check_efcbc5125ba5_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_efcbc5125ba5_23 .day 29, check_efcbc5125ba5_23 .day 30, check_efcbc5125ba5_23 .day 31, check_efcbc5125ba5_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十六条　电梯维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
电梯维护保养单位在本市首次开展维护保养业务前，应当书面告知市人民政府市场监督管理部门；相关信息发生变更的，应当自变更之日起十五日内告知。
电梯维护保养单位应当在签订或者终止维护保养合同后五日内，按照规定向电梯应急处置服务平台报送相关信息。
日数余量 · 「自变更之日起十五日内」
-/
def check_efcbc5125ba5_26 := remaining .day 15
theorem rule_efcbc5125ba5_26 (used : Nat) :
    (∃ r : Int, check_efcbc5125ba5_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_efcbc5125ba5_26 .day 14, check_efcbc5125ba5_26 .day 15, check_efcbc5125ba5_26 .day 16, check_efcbc5125ba5_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第三十四条　电梯检验、检测中发现电梯存在事故隐患的，检验、检测机构应当告知电梯使用单位及时整改并确认整改结果；发现电梯存在严重事故隐患的，应当及时告知电梯使用单位停止使用，电梯使用单位应当立即停止使用。
检验、检测机构发现有下列情形之一的，应当立即报告电梯所在地县（市、区）人民政府市场监督管理部门：
（一）电梯存在严重事故隐患；
（二）电梯经检验不合格或者经检测不符合安全技术规范要求，在规定期限内未整改；
（三）超过电梯检验、检测有效期，电梯使用单位未实施检验、检测仍继续使用；
（四）从事电梯修理、维护保养的作业人员未依法取得相应资格。
任一情形 · 「检验、检测机构发现有下列情形之一的，应当立即报告电梯所在地县（市、区）人民政府市场监督管理部门：」
-/
def check_efcbc5125ba5_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_efcbc5125ba5_34 (x1 x2 x3 x4 : Bool) :
    check_efcbc5125ba5_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_efcbc5125ba5_34, and_assoc]
example : (check_efcbc5125ba5_34 false false false false, check_efcbc5125ba5_34 false false false true, check_efcbc5125ba5_34 true false false false) =
    (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第三十五条　电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测等机构开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：
（一）故障频率高且影响正常使用；
（二）遭遇水浸、火灾、雷击、地震等灾害；
（三）投入使用超过十五年；
（四）其他需要进行安全评估的情形。
任一情形 · 「电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测等机构开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：」
-/
def check_efcbc5125ba5_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_efcbc5125ba5_35 (x1 x2 x3 x4 : Bool) :
    check_efcbc5125ba5_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_efcbc5125ba5_35, and_assoc]
example : (check_efcbc5125ba5_35 false false false false, check_efcbc5125ba5_35 false false false true, check_efcbc5125ba5_35 true false false false) =
    (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第三十六条　电梯存在严重事故隐患，无修理、改造价值，或者达到安全技术规范规定的其他报废条件的，电梯使用单位应当依法履行报废义务，采取必要措施消除该电梯的使用功能，并自报废之日起三十日内向原登记机关办理注销手续。
日数余量 · 「自报废之日起三十日内」
-/
def check_efcbc5125ba5_36 := remaining .day 30
theorem rule_efcbc5125ba5_36 (used : Nat) :
    (∃ r : Int, check_efcbc5125ba5_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_efcbc5125ba5_36 .day 29, check_efcbc5125ba5_36 .day 30, check_efcbc5125ba5_36 .day 31, check_efcbc5125ba5_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第四十八条　违反本条例规定，电梯使用单位未保持电梯紧急报警装置和救援服务联系畅通的，由市、县（市、区）人民政府市场监督管理部门责令限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efcbc5125ba5_48 := inBand 1000000 5000000
theorem rule_efcbc5125ba5_48 (fen : Nat) :
    check_efcbc5125ba5_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efcbc5125ba5_48 999999, check_efcbc5125ba5_48 1000000, check_efcbc5125ba5_48 5000000, check_efcbc5125ba5_48 5000001) =
    (false, true, true, false) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第四十九条　违反本条例规定，建设单位或者物业服务人未移交电梯安全技术档案的，市、县（市、区）人民政府房产管理部门发现违法线索后，移交城乡管理部门依法处理；城乡管理部门按照相关程序，责令限期改正；逾期仍不移交的，对建设单位或者物业服务人予以通报批评，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_efcbc5125ba5_49 := inBand 1000000 10000000
theorem rule_efcbc5125ba5_49 (fen : Nat) :
    check_efcbc5125ba5_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_efcbc5125ba5_49 999999, check_efcbc5125ba5_49 1000000, check_efcbc5125ba5_49 10000000, check_efcbc5125ba5_49 10000001) =
    (false, true, true, false) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第五十条　违反本条例规定，物业服务人作为住宅电梯使用单位，收取电梯运行服务费的，未将电梯运行服务费专款专用，或者未公示使用情况的，市、县（市、区）人民政府房产管理部门发现违法线索后，移交城乡管理部门依法处理；城乡管理部门按照相关程序，责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efcbc5125ba5_50 := inBand 1000000 5000000
theorem rule_efcbc5125ba5_50 (fen : Nat) :
    check_efcbc5125ba5_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efcbc5125ba5_50 999999, check_efcbc5125ba5_50 1000000, check_efcbc5125ba5_50 5000000, check_efcbc5125ba5_50 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
