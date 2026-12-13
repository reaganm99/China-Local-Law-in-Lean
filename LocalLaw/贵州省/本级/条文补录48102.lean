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

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
归档原文节选
第三十七条　本条例自2009年1月1起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。
对照材料 https://www.laodongfa.com/stadata/bmgz/7103.html
对照材料 https://falvdb.com/law/codex/acts/340514-%25E8%25B4%25B5%25E5%25B7%259E%25E7%259C%2581%25E4%25BC%2581%25E4%25B8%259A%25E6%25B0%2591%25E4%25B8%25BB%25E7%25AE%25A1%25E7%2590%2586%25E6%259D%25A1%25E4%25BE%258B
-/
def check_4217b32fbe9f_37 := reached 20090101
theorem rule_4217b32fbe9f_37 (d : Nat) (h : check_4217b32fbe9f_37 d) (later : Nat) (le : d ≤ later) :
    check_4217b32fbe9f_37 later := reached_later h le
example : ¬ check_4217b32fbe9f_37 20081231 ∧ check_4217b32fbe9f_37 20090101 := by
  unfold check_4217b32fbe9f_37 reached
  decide

end LocalLaw.Supplement
