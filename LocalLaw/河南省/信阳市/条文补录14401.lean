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

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第四十三条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef7065c37e97_43 := reached 20170101
theorem rule_ef7065c37e97_43 (d : Nat) (h : check_ef7065c37e97_43 d) (later : Nat) (le : d ≤ later) :
    check_ef7065c37e97_43 later := reached_later h le
example : ¬ check_ef7065c37e97_43 20161231 ∧ check_ef7065c37e97_43 20170101 := by
  unfold check_ef7065c37e97_43 reached
  decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第四十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea33ca1693db_40 := reached 20200301
theorem rule_ea33ca1693db_40 (d : Nat) (h : check_ea33ca1693db_40 d) (later : Nat) (le : d ≤ later) :
    check_ea33ca1693db_40 later := reached_later h le
example : ¬ check_ea33ca1693db_40 20200229 ∧ check_ea33ca1693db_40 20200301 := by
  unfold check_ea33ca1693db_40 reached
  decide

end LocalLaw.Supplement
