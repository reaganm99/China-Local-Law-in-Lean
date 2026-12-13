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

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第五十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96a78d067c72_51 := reached 20180101
theorem rule_96a78d067c72_51 (d : Nat) (h : check_96a78d067c72_51 d) (later : Nat) (le : d ≤ later) :
    check_96a78d067c72_51 later := reached_later h le
example : ¬ check_96a78d067c72_51 20171231 ∧ check_96a78d067c72_51 20180101 := by
  unfold check_96a78d067c72_51 reached
  decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第三十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce5c991bd739_38 := reached 20170101
theorem rule_ce5c991bd739_38 (d : Nat) (h : check_ce5c991bd739_38 d) (later : Nat) (le : d ≤ later) :
    check_ce5c991bd739_38 later := reached_later h le
example : ¬ check_ce5c991bd739_38 20161231 ∧ check_ce5c991bd739_38 20170101 := by
  unfold check_ce5c991bd739_38 reached
  decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第六十四条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42fd2c4c8f83_64 := reached 20130301
theorem rule_42fd2c4c8f83_64 (d : Nat) (h : check_42fd2c4c8f83_64 d) (later : Nat) (le : d ≤ later) :
    check_42fd2c4c8f83_64 later := reached_later h le
example : ¬ check_42fd2c4c8f83_64 20130228 ∧ check_42fd2c4c8f83_64 20130301 := by
  unfold check_42fd2c4c8f83_64 reached
  decide

end LocalLaw.Supplement
