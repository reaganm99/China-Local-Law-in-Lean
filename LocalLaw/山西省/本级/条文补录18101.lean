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

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第二十一条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a752b9a72230_21 (adopted day : Nat) := reached adopted day
theorem rule_a752b9a72230_21 (adopted d later : Nat) (h : check_a752b9a72230_21 adopted d) (le : d ≤ later) :
    check_a752b9a72230_21 adopted later := reached_later h le
example : ¬ check_a752b9a72230_21 20240229 20240228 := by
  unfold check_a752b9a72230_21 reached
  decide
example : check_a752b9a72230_21 20240229 20240229 ∧ check_a752b9a72230_21 20240229 20240301 := by
  unfold check_a752b9a72230_21 reached
  decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第三十四条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a8f10ad27ae_34 := reached 20211001
theorem rule_3a8f10ad27ae_34 (d : Nat) (h : check_3a8f10ad27ae_34 d) (later : Nat) (le : d ≤ later) :
    check_3a8f10ad27ae_34 later := reached_later h le
example : ¬ check_3a8f10ad27ae_34 20210930 ∧ check_3a8f10ad27ae_34 20211001 := by
  unfold check_3a8f10ad27ae_34 reached
  decide

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十八条（节选）　本办法自2001年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06e6f8ea9e51_48 := reached 20011001
theorem rule_06e6f8ea9e51_48 (d : Nat) (h : check_06e6f8ea9e51_48 d) (later : Nat) (le : d ≤ later) :
    check_06e6f8ea9e51_48 later := reached_later h le
example : ¬ check_06e6f8ea9e51_48 20010930 ∧ check_06e6f8ea9e51_48 20011001 := by
  unfold check_06e6f8ea9e51_48 reached
  decide

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第三十四条（节选）　本条例自一九九一年一月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3de1d05ccfc0_34 := reached 19910101
theorem rule_3de1d05ccfc0_34 (d : Nat) (h : check_3de1d05ccfc0_34 d) (later : Nat) (le : d ≤ later) :
    check_3de1d05ccfc0_34 later := reached_later h le
example : ¬ check_3de1d05ccfc0_34 19901231 ∧ check_3de1d05ccfc0_34 19910101 := by
  unfold check_3de1d05ccfc0_34 reached
  decide

end LocalLaw.Supplement
