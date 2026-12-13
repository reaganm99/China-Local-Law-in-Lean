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

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第三十条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f35c026810a_30 := reached 20191001
theorem rule_7f35c026810a_30 (d : Nat) (h : check_7f35c026810a_30 d) (later : Nat) (le : d ≤ later) :
    check_7f35c026810a_30 later := reached_later h le
example : ¬ check_7f35c026810a_30 20190930 ∧ check_7f35c026810a_30 20191001 := by
  unfold check_7f35c026810a_30 reached
  decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第五十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8255bb92e67_53 := reached 20200501
theorem rule_b8255bb92e67_53 (d : Nat) (h : check_b8255bb92e67_53 d) (later : Nat) (le : d ≤ later) :
    check_b8255bb92e67_53 later := reached_later h le
example : ¬ check_b8255bb92e67_53 20200430 ∧ check_b8255bb92e67_53 20200501 := by
  unfold check_b8255bb92e67_53 reached
  decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第五十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bcb7bb5ae93_53 := reached 20210501
theorem rule_5bcb7bb5ae93_53 (d : Nat) (h : check_5bcb7bb5ae93_53 d) (later : Nat) (le : d ≤ later) :
    check_5bcb7bb5ae93_53 later := reached_later h le
example : ¬ check_5bcb7bb5ae93_53 20210430 ∧ check_5bcb7bb5ae93_53 20210501 := by
  unfold check_5bcb7bb5ae93_53 reached
  decide

end LocalLaw.Supplement
