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

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十九条（节选）　本条例自2016年4月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f14e4ea4198_89 := reached 20160405
theorem rule_8f14e4ea4198_89 (d : Nat) (h : check_8f14e4ea4198_89 d) (later : Nat) (le : d ≤ later) :
    check_8f14e4ea4198_89 later := reached_later h le
example : ¬ check_8f14e4ea4198_89 20160404 ∧ check_8f14e4ea4198_89 20160405 := by
  unfold check_8f14e4ea4198_89 reached
  decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第三十五条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80df0ed8ef3c_35 := reached 20180601
theorem rule_80df0ed8ef3c_35 (d : Nat) (h : check_80df0ed8ef3c_35 d) (later : Nat) (le : d ≤ later) :
    check_80df0ed8ef3c_35 later := reached_later h le
example : ¬ check_80df0ed8ef3c_35 20180531 ∧ check_80df0ed8ef3c_35 20180601 := by
  unfold check_80df0ed8ef3c_35 reached
  decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第五十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da9342de2aa1_53 := reached 20171001
theorem rule_da9342de2aa1_53 (d : Nat) (h : check_da9342de2aa1_53 d) (later : Nat) (le : d ≤ later) :
    check_da9342de2aa1_53 later := reached_later h le
example : ¬ check_da9342de2aa1_53 20170930 ∧ check_da9342de2aa1_53 20171001 := by
  unfold check_da9342de2aa1_53 reached
  decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第四十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d16a7ba4c34c_45 := reached 20170301
theorem rule_d16a7ba4c34c_45 (d : Nat) (h : check_d16a7ba4c34c_45 d) (later : Nat) (le : d ≤ later) :
    check_d16a7ba4c34c_45 later := reached_later h le
example : ¬ check_d16a7ba4c34c_45 20170228 ∧ check_d16a7ba4c34c_45 20170301 := by
  unfold check_d16a7ba4c34c_45 reached
  decide

end LocalLaw.Supplement
