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

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二十六条（节选）　本办法自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d8d622ac03a_26 := reached 20150101
theorem rule_0d8d622ac03a_26 (d : Nat) (h : check_0d8d622ac03a_26 d) (later : Nat) (le : d ≤ later) :
    check_0d8d622ac03a_26 later := reached_later h le
example : ¬ check_0d8d622ac03a_26 20141231 ∧ check_0d8d622ac03a_26 20150101 := by
  unfold check_0d8d622ac03a_26 reached
  decide

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三十六条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccf0a55f88fc_36 := reached 20020101
theorem rule_ccf0a55f88fc_36 (d : Nat) (h : check_ccf0a55f88fc_36 d) (later : Nat) (le : d ≤ later) :
    check_ccf0a55f88fc_36 later := reached_later h le
example : ¬ check_ccf0a55f88fc_36 20011231 ∧ check_ccf0a55f88fc_36 20020101 := by
  unfold check_ccf0a55f88fc_36 reached
  decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第七十六条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8a4fd7ea7a5_76 := reached 20130101
theorem rule_c8a4fd7ea7a5_76 (d : Nat) (h : check_c8a4fd7ea7a5_76 d) (later : Nat) (le : d ≤ later) :
    check_c8a4fd7ea7a5_76 later := reached_later h le
example : ¬ check_c8a4fd7ea7a5_76 20121231 ∧ check_c8a4fd7ea7a5_76 20130101 := by
  unfold check_c8a4fd7ea7a5_76 reached
  decide

end LocalLaw.Supplement
