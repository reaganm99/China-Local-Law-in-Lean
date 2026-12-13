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

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edd8197f25fa_34 := reached 20200301
theorem rule_edd8197f25fa_34 (d : Nat) (h : check_edd8197f25fa_34 d) (later : Nat) (le : d ≤ later) :
    check_edd8197f25fa_34 later := reached_later h le
example : ¬ check_edd8197f25fa_34 20200229 ∧ check_edd8197f25fa_34 20200301 := by
  unfold check_edd8197f25fa_34 reached
  decide

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十八条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e574ee3bd24c_48 := reached 20191101
theorem rule_e574ee3bd24c_48 (d : Nat) (h : check_e574ee3bd24c_48 d) (later : Nat) (le : d ≤ later) :
    check_e574ee3bd24c_48 later := reached_later h le
example : ¬ check_e574ee3bd24c_48 20191031 ∧ check_e574ee3bd24c_48 20191101 := by
  unfold check_e574ee3bd24c_48 reached
  decide

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第三十条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cd403870e4a_30 := reached 20180901
theorem rule_9cd403870e4a_30 (d : Nat) (h : check_9cd403870e4a_30 d) (later : Nat) (le : d ≤ later) :
    check_9cd403870e4a_30 later := reached_later h le
example : ¬ check_9cd403870e4a_30 20180831 ∧ check_9cd403870e4a_30 20180901 := by
  unfold check_9cd403870e4a_30 reached
  decide

end LocalLaw.Supplement
