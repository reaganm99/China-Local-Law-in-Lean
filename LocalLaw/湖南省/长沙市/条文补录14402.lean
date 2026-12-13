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

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第五十三条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec363f4c69fb_53 := reached 20190501
theorem rule_ec363f4c69fb_53 (d : Nat) (h : check_ec363f4c69fb_53 d) (later : Nat) (le : d ≤ later) :
    check_ec363f4c69fb_53 later := reached_later h le
example : ¬ check_ec363f4c69fb_53 20190430 ∧ check_ec363f4c69fb_53 20190501 := by
  unfold check_ec363f4c69fb_53 reached
  decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十七条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_186f49e2f736_67 := reached 20051201
theorem rule_186f49e2f736_67 (d : Nat) (h : check_186f49e2f736_67 d) (later : Nat) (le : d ≤ later) :
    check_186f49e2f736_67 later := reached_later h le
example : ¬ check_186f49e2f736_67 20051130 ∧ check_186f49e2f736_67 20051201 := by
  unfold check_186f49e2f736_67 reached
  decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第三十三条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96d06283357f_33 := reached 20140501
theorem rule_96d06283357f_33 (d : Nat) (h : check_96d06283357f_33 d) (later : Nat) (le : d ≤ later) :
    check_96d06283357f_33 later := reached_later h le
example : ¬ check_96d06283357f_33 20140430 ∧ check_96d06283357f_33 20140501 := by
  unfold check_96d06283357f_33 reached
  decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第三十九条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83b81b3316f7_39 := reached 20151201
theorem rule_83b81b3316f7_39 (d : Nat) (h : check_83b81b3316f7_39 d) (later : Nat) (le : d ≤ later) :
    check_83b81b3316f7_39 later := reached_later h le
example : ¬ check_83b81b3316f7_39 20151130 ∧ check_83b81b3316f7_39 20151201 := by
  unfold check_83b81b3316f7_39 reached
  decide

end LocalLaw.Supplement
