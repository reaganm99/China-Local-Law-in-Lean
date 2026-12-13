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

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十九条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06a49b6dc57f_49 := reached 20171001
theorem rule_06a49b6dc57f_49 (d : Nat) (h : check_06a49b6dc57f_49 d) (later : Nat) (le : d ≤ later) :
    check_06a49b6dc57f_49 later := reached_later h le
example : ¬ check_06a49b6dc57f_49 20170930 ∧ check_06a49b6dc57f_49 20171001 := by
  unfold check_06a49b6dc57f_49 reached
  decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第四十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28538618fb8a_42 := reached 20170301
theorem rule_28538618fb8a_42 (d : Nat) (h : check_28538618fb8a_42 d) (later : Nat) (le : d ≤ later) :
    check_28538618fb8a_42 later := reached_later h le
example : ¬ check_28538618fb8a_42 20170228 ∧ check_28538618fb8a_42 20170301 := by
  unfold check_28538618fb8a_42 reached
  decide

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第三十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1217b4f2188_32 := reached 20190301
theorem rule_c1217b4f2188_32 (d : Nat) (h : check_c1217b4f2188_32 d) (later : Nat) (le : d ≤ later) :
    check_c1217b4f2188_32 later := reached_later h le
example : ¬ check_c1217b4f2188_32 20190228 ∧ check_c1217b4f2188_32 20190301 := by
  unfold check_c1217b4f2188_32 reached
  decide

end LocalLaw.Supplement
