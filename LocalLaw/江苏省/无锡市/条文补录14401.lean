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

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第三十八条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae5cdf40cfd9_38 := reached 20000901
theorem rule_ae5cdf40cfd9_38 (d : Nat) (h : check_ae5cdf40cfd9_38 d) (later : Nat) (le : d ≤ later) :
    check_ae5cdf40cfd9_38 later := reached_later h le
example : ¬ check_ae5cdf40cfd9_38 20000831 ∧ check_ae5cdf40cfd9_38 20000901 := by
  unfold check_ae5cdf40cfd9_38 reached
  decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三十九条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53e35a4c877b_39 := reached 20151001
theorem rule_53e35a4c877b_39 (d : Nat) (h : check_53e35a4c877b_39 d) (later : Nat) (le : d ≤ later) :
    check_53e35a4c877b_39 later := reached_later h le
example : ¬ check_53e35a4c877b_39 20150930 ∧ check_53e35a4c877b_39 20151001 := by
  unfold check_53e35a4c877b_39 reached
  decide

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第十六条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ef4363a3ad0_16 := reached 19970101
theorem rule_9ef4363a3ad0_16 (d : Nat) (h : check_9ef4363a3ad0_16 d) (later : Nat) (le : d ≤ later) :
    check_9ef4363a3ad0_16 later := reached_later h le
example : ¬ check_9ef4363a3ad0_16 19961231 ∧ check_9ef4363a3ad0_16 19970101 := by
  unfold check_9ef4363a3ad0_16 reached
  decide

end LocalLaw.Supplement
