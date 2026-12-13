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

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第二十一条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9aa647760df_21 := reached 20240101
theorem rule_f9aa647760df_21 (d : Nat) (h : check_f9aa647760df_21 d) (later : Nat) (le : d ≤ later) :
    check_f9aa647760df_21 later := reached_later h le
example : ¬ check_f9aa647760df_21 20231231 ∧ check_f9aa647760df_21 20240101 := by
  unfold check_f9aa647760df_21 reached
  decide

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十七条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c051385cd0d4_47 := reached 20250601
theorem rule_c051385cd0d4_47 (d : Nat) (h : check_c051385cd0d4_47 d) (later : Nat) (le : d ≤ later) :
    check_c051385cd0d4_47 later := reached_later h le
example : ¬ check_c051385cd0d4_47 20250531 ∧ check_c051385cd0d4_47 20250601 := by
  unfold check_c051385cd0d4_47 reached
  decide

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第三十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_118e54c98881_33 := reached 20230101
theorem rule_118e54c98881_33 (d : Nat) (h : check_118e54c98881_33 d) (later : Nat) (le : d ≤ later) :
    check_118e54c98881_33 later := reached_later h le
example : ¬ check_118e54c98881_33 20221231 ∧ check_118e54c98881_33 20230101 := by
  unfold check_118e54c98881_33 reached
  decide

end LocalLaw.Supplement
