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

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文
第六条　建设港口设施需要使用港口岸线的，应当在立项前向市或者区、县港口行政管理部门提出书面申请。使用港口岸线申请应当包括岸线的使用人、使用范围、使用期限、使用功能。
对使用港口非深水岸线的，市或者区、县港口行政管理部门应当自收到申请之日起三十日内，按照上海港口总体规划和港区控制性详细规划的要求进行审批；对使用港口深水岸线的，由市港口行政管理部门报国务院交通主管部门审批。对经审查批准的，核发港口岸线使用证。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_f3a39d0f87f2_6 := remaining .day 30
theorem rule_f3a39d0f87f2_6 (used : Nat) :
    (∃ r : Int, check_f3a39d0f87f2_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3a39d0f87f2_6 .day 29, check_f3a39d0f87f2_6 .day 30, check_f3a39d0f87f2_6 .day 31, check_f3a39d0f87f2_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文
第二十五条　港口经营人从事船舶废弃物接收、压舱水（含残油、污水收集）处理等服务的，应当符合下列条件：
（一）有接收、处理废弃物、压舱水的作业方案；
（二）在作业过程中确保港口环境、经营秩序和安全不受影响；
（三）用于接收废弃物、压舱水的船舶和设施符合有关标准规定；
（四）工作人员具有处理相关废弃物、压舱水的必要知识；
（五）进行废弃物、压舱水处理的场所应当符合有关规定；
（六）法律、法规规定的其他要求。
全部条件 · 「港口经营人从事船舶废弃物接收、压舱水（含残油、污水收集）处理等服务的，应当符合下列条件：」
-/
def check_f3a39d0f87f2_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_f3a39d0f87f2_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f3a39d0f87f2_25 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_f3a39d0f87f2_25, and_assoc]
example : (check_f3a39d0f87f2_25 true true true true true true, check_f3a39d0f87f2_25 true true true true true false, check_f3a39d0f87f2_25 false true true true true true) =
    (true, false, false) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文
第四十条　违反本条例规定，由港口行政管理部门按照下列规定予以处理：
（一）违反本条例第七条规定，未经批准，擅自改变港口岸线使用人和港口岸线使用功能、使用范围的，责令停止使用，限期改正，可以处一万元以上五万元以下罚款。
（二）违反本条例第八条第一款规定，未经批准，擅自临时使用港口岸线的，责令停止使用，限期改正，可以处一万元以上五万元以下罚款。
（三）违反本条例第九条规定，未按照规定缴纳港口岸线使用费的，责令限期补缴，并从应缴纳的次日起按日核收应缴费款千分之三的滞纳金；情节严重的，处应缴费款一倍以上五倍以下罚款。
（四）违反本条例第二十条、第三十四条第一款、第三十七条第三款、第三十八条第一款规定，未履行报告义务的，责令限期改正；逾期不改正的，可以处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f3a39d0f87f2_40 := inBand 300000 3000000
theorem rule_f3a39d0f87f2_40 (fen : Nat) :
    check_f3a39d0f87f2_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f3a39d0f87f2_40 299999, check_f3a39d0f87f2_40 300000, check_f3a39d0f87f2_40 3000000, check_f3a39d0f87f2_40 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
