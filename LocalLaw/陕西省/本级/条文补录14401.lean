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

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第六十二条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c552c996af78_62 := reached 20200401
theorem rule_c552c996af78_62 (d : Nat) (h : check_c552c996af78_62 d) (later : Nat) (le : d ≤ later) :
    check_c552c996af78_62 later := reached_later h le
example : ¬ check_c552c996af78_62 20200331 ∧ check_c552c996af78_62 20200401 := by
  unfold check_c552c996af78_62 reached
  decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十七条（节选）　本办法自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9820746e7b81_37 := reached 20201201
theorem rule_9820746e7b81_37 (d : Nat) (h : check_9820746e7b81_37 d) (later : Nat) (le : d ≤ later) :
    check_9820746e7b81_37 later := reached_later h le
example : ¬ check_9820746e7b81_37 20201130 ∧ check_9820746e7b81_37 20201201 := by
  unfold check_9820746e7b81_37 reached
  decide

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十七条（节选）　本办法自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c9f6a7a60d7_37 := reached 20230901
theorem rule_0c9f6a7a60d7_37 (d : Nat) (h : check_0c9f6a7a60d7_37 d) (later : Nat) (le : d ≤ later) :
    check_0c9f6a7a60d7_37 later := reached_later h le
example : ¬ check_0c9f6a7a60d7_37 20230831 ∧ check_0c9f6a7a60d7_37 20230901 := by
  unfold check_0c9f6a7a60d7_37 reached
  decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十七条（节选）　本条例自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef23a25d815c_37 (published day : Nat) := reached published day
theorem rule_ef23a25d815c_37 (published d later : Nat) (h : check_ef23a25d815c_37 published d) (le : d ≤ later) :
    check_ef23a25d815c_37 published later := reached_later h le
example : ¬ check_ef23a25d815c_37 20240229 20240228 := by
  unfold check_ef23a25d815c_37 reached
  decide
example : check_ef23a25d815c_37 20240229 20240229 ∧ check_ef23a25d815c_37 20240229 20240301 := by
  unfold check_ef23a25d815c_37 reached
  decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五十四条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de5a51cdc7f9_54 := reached 20071001
theorem rule_de5a51cdc7f9_54 (d : Nat) (h : check_de5a51cdc7f9_54 d) (later : Nat) (le : d ≤ later) :
    check_de5a51cdc7f9_54 later := reached_later h le
example : ¬ check_de5a51cdc7f9_54 20070930 ∧ check_de5a51cdc7f9_54 20071001 := by
  unfold check_de5a51cdc7f9_54 reached
  decide

end LocalLaw.Supplement
