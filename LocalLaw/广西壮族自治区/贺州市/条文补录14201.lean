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

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第三十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70c63090629f_36 := reached 20200101
theorem rule_70c63090629f_36 (d : Nat) (h : check_70c63090629f_36 d) (later : Nat) (le : d ≤ later) :
    check_70c63090629f_36 later := reached_later h le
example : ¬ check_70c63090629f_36 20191231 ∧ check_70c63090629f_36 20200101 := by
  unfold check_70c63090629f_36 reached
  decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第四十七条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cea88217bc4f_47 := reached 20220301
theorem rule_cea88217bc4f_47 (d : Nat) (h : check_cea88217bc4f_47 d) (later : Nat) (le : d ≤ later) :
    check_cea88217bc4f_47 later := reached_later h le
example : ¬ check_cea88217bc4f_47 20220228 ∧ check_cea88217bc4f_47 20220301 := by
  unfold check_cea88217bc4f_47 reached
  decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第二十四条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_feb7e2f8412a_24 := reached 20230601
theorem rule_feb7e2f8412a_24 (d : Nat) (h : check_feb7e2f8412a_24 d) (later : Nat) (le : d ≤ later) :
    check_feb7e2f8412a_24 later := reached_later h le
example : ¬ check_feb7e2f8412a_24 20230531 ∧ check_feb7e2f8412a_24 20230601 := by
  unfold check_feb7e2f8412a_24 reached
  decide

end LocalLaw.Supplement
