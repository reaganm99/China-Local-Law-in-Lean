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

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第三十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f09f67f024d_32 := reached 20200301
theorem rule_4f09f67f024d_32 (d : Nat) (h : check_4f09f67f024d_32 d) (later : Nat) (le : d ≤ later) :
    check_4f09f67f024d_32 later := reached_later h le
example : ¬ check_4f09f67f024d_32 20200229 ∧ check_4f09f67f024d_32 20200301 := by
  unfold check_4f09f67f024d_32 reached
  decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第十六条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27f368b6d440_16 := reached 20221001
theorem rule_27f368b6d440_16 (d : Nat) (h : check_27f368b6d440_16 d) (later : Nat) (le : d ≤ later) :
    check_27f368b6d440_16 later := reached_later h le
example : ¬ check_27f368b6d440_16 20220930 ∧ check_27f368b6d440_16 20221001 := by
  unfold check_27f368b6d440_16 reached
  decide

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第三十六条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61a10b6a14ea_36 := reached 20200901
theorem rule_61a10b6a14ea_36 (d : Nat) (h : check_61a10b6a14ea_36 d) (later : Nat) (le : d ≤ later) :
    check_61a10b6a14ea_36 later := reached_later h le
example : ¬ check_61a10b6a14ea_36 20200831 ∧ check_61a10b6a14ea_36 20200901 := by
  unfold check_61a10b6a14ea_36 reached
  decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第四十六条（节选）　本条例自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b65071f4cc50_46 := reached 20190201
theorem rule_b65071f4cc50_46 (d : Nat) (h : check_b65071f4cc50_46 d) (later : Nat) (le : d ≤ later) :
    check_b65071f4cc50_46 later := reached_later h le
example : ¬ check_b65071f4cc50_46 20190131 ∧ check_b65071f4cc50_46 20190201 := by
  unfold check_b65071f4cc50_46 reached
  decide

end LocalLaw.Supplement
