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

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94b268257578_64 (published day : Nat) := reached published day
theorem rule_94b268257578_64 (published d later : Nat) (h : check_94b268257578_64 published d) (le : d ≤ later) :
    check_94b268257578_64 published later := reached_later h le
example : ¬ check_94b268257578_64 20240229 20240228 := by
  unfold check_94b268257578_64 reached
  decide
example : check_94b268257578_64 20240229 20240229 ∧ check_94b268257578_64 20240229 20240301 := by
  unfold check_94b268257578_64 reached
  decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第五十一条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da7643d3e17b_51 := reached 20190301
theorem rule_da7643d3e17b_51 (d : Nat) (h : check_da7643d3e17b_51 d) (later : Nat) (le : d ≤ later) :
    check_da7643d3e17b_51 later := reached_later h le
example : ¬ check_da7643d3e17b_51 20190228 ∧ check_da7643d3e17b_51 20190301 := by
  unfold check_da7643d3e17b_51 reached
  decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第六十五条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e8de67a4b4a_65 := reached 20170401
theorem rule_1e8de67a4b4a_65 (d : Nat) (h : check_1e8de67a4b4a_65 d) (later : Nat) (le : d ≤ later) :
    check_1e8de67a4b4a_65 later := reached_later h le
example : ¬ check_1e8de67a4b4a_65 20170331 ∧ check_1e8de67a4b4a_65 20170401 := by
  unfold check_1e8de67a4b4a_65 reached
  decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第三十三条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a0586dae762_33 := reached 20180501
theorem rule_9a0586dae762_33 (d : Nat) (h : check_9a0586dae762_33 d) (later : Nat) (le : d ≤ later) :
    check_9a0586dae762_33 later := reached_later h le
example : ¬ check_9a0586dae762_33 20180430 ∧ check_9a0586dae762_33 20180501 := by
  unfold check_9a0586dae762_33 reached
  decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第三十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e4efea901d2_36 := reached 20200101
theorem rule_0e4efea901d2_36 (d : Nat) (h : check_0e4efea901d2_36 d) (later : Nat) (le : d ≤ later) :
    check_0e4efea901d2_36 later := reached_later h le
example : ¬ check_0e4efea901d2_36 20191231 ∧ check_0e4efea901d2_36 20200101 := by
  unfold check_0e4efea901d2_36 reached
  decide

end LocalLaw.Supplement
