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

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十九条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc198767c740_39 := reached 20180901
theorem rule_bc198767c740_39 (d : Nat) (h : check_bc198767c740_39 d) (later : Nat) (le : d ≤ later) :
    check_bc198767c740_39 later := reached_later h le
example : ¬ check_bc198767c740_39 20180831 ∧ check_bc198767c740_39 20180901 := by
  unfold check_bc198767c740_39 reached
  decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第二十五条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47d8b8d954ee_25 := reached 20180201
theorem rule_47d8b8d954ee_25 (d : Nat) (h : check_47d8b8d954ee_25 d) (later : Nat) (le : d ≤ later) :
    check_47d8b8d954ee_25 later := reached_later h le
example : ¬ check_47d8b8d954ee_25 20180131 ∧ check_47d8b8d954ee_25 20180201 := by
  unfold check_47d8b8d954ee_25 reached
  decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十七条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_653562bb8a03_97 := reached 20230601
theorem rule_653562bb8a03_97 (d : Nat) (h : check_653562bb8a03_97 d) (later : Nat) (le : d ≤ later) :
    check_653562bb8a03_97 later := reached_later h le
example : ¬ check_653562bb8a03_97 20230531 ∧ check_653562bb8a03_97 20230601 := by
  unfold check_653562bb8a03_97 reached
  decide

end LocalLaw.Supplement
