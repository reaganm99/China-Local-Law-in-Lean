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

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第四十四条（节选）　本实施办法自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2734ba00ba2a_44 := reached 20220501
theorem rule_2734ba00ba2a_44 (d : Nat) (h : check_2734ba00ba2a_44 d) (later : Nat) (le : d ≤ later) :
    check_2734ba00ba2a_44 later := reached_later h le
example : ¬ check_2734ba00ba2a_44 20220430 ∧ check_2734ba00ba2a_44 20220501 := by
  unfold check_2734ba00ba2a_44 reached
  decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第二十五条（节选）　本实施办法自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b0557a60770_25 := reached 20091201
theorem rule_5b0557a60770_25 (d : Nat) (h : check_5b0557a60770_25 d) (later : Nat) (le : d ≤ later) :
    check_5b0557a60770_25 later := reached_later h le
example : ¬ check_5b0557a60770_25 20091130 ∧ check_5b0557a60770_25 20091201 := by
  unfold check_5b0557a60770_25 reached
  decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第三十三条（节选）　本实施办法自2007年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45377f78dd0a_33 := reached 20070801
theorem rule_45377f78dd0a_33 (d : Nat) (h : check_45377f78dd0a_33 d) (later : Nat) (le : d ≤ later) :
    check_45377f78dd0a_33 later := reached_later h le
example : ¬ check_45377f78dd0a_33 20070731 ∧ check_45377f78dd0a_33 20070801 := by
  unfold check_45377f78dd0a_33 reached
  decide

end LocalLaw.Supplement
