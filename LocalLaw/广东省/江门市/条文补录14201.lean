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

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第七十六条（节选）　本条例自2016年4月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fd52927ae36_76 := reached 20160415
theorem rule_3fd52927ae36_76 (d : Nat) (h : check_3fd52927ae36_76 d) (later : Nat) (le : d ≤ later) :
    check_3fd52927ae36_76 later := reached_later h le
example : ¬ check_3fd52927ae36_76 20160414 ∧ check_3fd52927ae36_76 20160415 := by
  unfold check_3fd52927ae36_76 reached
  decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第四十八条（节选）　本条例自2017年12月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5a316941c3b_48 := reached 20171201
theorem rule_d5a316941c3b_48 (d : Nat) (h : check_d5a316941c3b_48 d) (later : Nat) (le : d ≤ later) :
    check_d5a316941c3b_48 later := reached_later h le
example : ¬ check_d5a316941c3b_48 20171130 ∧ check_d5a316941c3b_48 20171201 := by
  unfold check_d5a316941c3b_48 reached
  decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第三十七条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed93aaefa81e_37 := reached 20161201
theorem rule_ed93aaefa81e_37 (d : Nat) (h : check_ed93aaefa81e_37 d) (later : Nat) (le : d ≤ later) :
    check_ed93aaefa81e_37 later := reached_later h le
example : ¬ check_ed93aaefa81e_37 20161130 ∧ check_ed93aaefa81e_37 20161201 := by
  unfold check_ed93aaefa81e_37 reached
  decide

end LocalLaw.Supplement
