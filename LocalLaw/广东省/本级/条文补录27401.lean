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

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第五十六条（节选）　本条例自2019年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e065a9c9c60c_56 := reached 20190101
theorem rule_e065a9c9c60c_56 (d : Nat) (h : check_e065a9c9c60c_56 d) (later : Nat) (le : d ≤ later) :
    check_e065a9c9c60c_56 later := reached_later h le
example : ¬ check_e065a9c9c60c_56 20181231 ∧ check_e065a9c9c60c_56 20190101 := by
  unfold check_e065a9c9c60c_56 reached
  decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第六十五条（节选）　本办法自2015年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f60d1610963a_65 := reached 20150101
theorem rule_f60d1610963a_65 (d : Nat) (h : check_f60d1610963a_65 d) (later : Nat) (le : d ≤ later) :
    check_f60d1610963a_65 later := reached_later h le
example : ¬ check_f60d1610963a_65 20141231 ∧ check_f60d1610963a_65 20150101 := by
  unfold check_f60d1610963a_65 reached
  decide

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十八条（节选）　本条例自2001年１月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b96782351f07_18 := reached 20010101
theorem rule_b96782351f07_18 (d : Nat) (h : check_b96782351f07_18 d) (later : Nat) (le : d ≤ later) :
    check_b96782351f07_18 later := reached_later h le
example : ¬ check_b96782351f07_18 20001231 ∧ check_b96782351f07_18 20010101 := by
  unfold check_b96782351f07_18 reached
  decide

end LocalLaw.Supplement
