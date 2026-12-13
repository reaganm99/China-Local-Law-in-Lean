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

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第四十九条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcead7c4429f_49 := reached 20220801
theorem rule_bcead7c4429f_49 (d : Nat) (h : check_bcead7c4429f_49 d) (later : Nat) (le : d ≤ later) :
    check_bcead7c4429f_49 later := reached_later h le
example : ¬ check_bcead7c4429f_49 20220731 ∧ check_bcead7c4429f_49 20220801 := by
  unfold check_bcead7c4429f_49 reached
  decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9f667b498b0_37 (published day : Nat) := reached published day
theorem rule_d9f667b498b0_37 (published d later : Nat) (h : check_d9f667b498b0_37 published d) (le : d ≤ later) :
    check_d9f667b498b0_37 published later := reached_later h le
example : ¬ check_d9f667b498b0_37 20240229 20240228 := by
  unfold check_d9f667b498b0_37 reached
  decide
example : check_d9f667b498b0_37 20240229 20240229 ∧ check_d9f667b498b0_37 20240229 20240301 := by
  unfold check_d9f667b498b0_37 reached
  decide

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第二十五条（节选）　本办法自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81c2dab4fc19_25 := reached 20210301
theorem rule_81c2dab4fc19_25 (d : Nat) (h : check_81c2dab4fc19_25 d) (later : Nat) (le : d ≤ later) :
    check_81c2dab4fc19_25 later := reached_later h le
example : ¬ check_81c2dab4fc19_25 20210228 ∧ check_81c2dab4fc19_25 20210301 := by
  unfold check_81c2dab4fc19_25 reached
  decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第三十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffd170fc038b_33 := reached 20200101
theorem rule_ffd170fc038b_33 (d : Nat) (h : check_ffd170fc038b_33 d) (later : Nat) (le : d ≤ later) :
    check_ffd170fc038b_33 later := reached_later h le
example : ¬ check_ffd170fc038b_33 20191231 ∧ check_ffd170fc038b_33 20200101 := by
  unfold check_ffd170fc038b_33 reached
  decide

end LocalLaw.Supplement
