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

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第四十一条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3b3ec594ca7_41 := reached 20240101
theorem rule_d3b3ec594ca7_41 (d : Nat) (h : check_d3b3ec594ca7_41 d) (later : Nat) (le : d ≤ later) :
    check_d3b3ec594ca7_41 later := reached_later h le
example : ¬ check_d3b3ec594ca7_41 20231231 ∧ check_d3b3ec594ca7_41 20240101 := by
  unfold check_d3b3ec594ca7_41 reached
  decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第七十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a86a5b2b49ea_71 (published day : Nat) := reached published day
theorem rule_a86a5b2b49ea_71 (published d later : Nat) (h : check_a86a5b2b49ea_71 published d) (le : d ≤ later) :
    check_a86a5b2b49ea_71 published later := reached_later h le
example : ¬ check_a86a5b2b49ea_71 20240229 20240228 := by
  unfold check_a86a5b2b49ea_71 reached
  decide
example : check_a86a5b2b49ea_71 20240229 20240229 ∧ check_a86a5b2b49ea_71 20240229 20240301 := by
  unfold check_a86a5b2b49ea_71 reached
  decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第五十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fde7b61664bb_53 := reached 20200301
theorem rule_fde7b61664bb_53 (d : Nat) (h : check_fde7b61664bb_53 d) (later : Nat) (le : d ≤ later) :
    check_fde7b61664bb_53 later := reached_later h le
example : ¬ check_fde7b61664bb_53 20200229 ∧ check_fde7b61664bb_53 20200301 := by
  unfold check_fde7b61664bb_53 reached
  decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第四十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e7a61b3b04c_45 := reached 20210101
theorem rule_8e7a61b3b04c_45 (d : Nat) (h : check_8e7a61b3b04c_45 d) (later : Nat) (le : d ≤ later) :
    check_8e7a61b3b04c_45 later := reached_later h le
example : ¬ check_8e7a61b3b04c_45 20201231 ∧ check_8e7a61b3b04c_45 20210101 := by
  unfold check_8e7a61b3b04c_45 reached
  decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第四十条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a715ae5fc2c_40 := reached 20190301
theorem rule_8a715ae5fc2c_40 (d : Nat) (h : check_8a715ae5fc2c_40 d) (later : Nat) (le : d ≤ later) :
    check_8a715ae5fc2c_40 later := reached_later h le
example : ¬ check_8a715ae5fc2c_40 20190228 ∧ check_8a715ae5fc2c_40 20190301 := by
  unfold check_8a715ae5fc2c_40 reached
  decide

end LocalLaw.Supplement
