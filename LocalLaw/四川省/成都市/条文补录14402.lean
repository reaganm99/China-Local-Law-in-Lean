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

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c9af649edd1_43 (published day : Nat) := reached published day
theorem rule_6c9af649edd1_43 (published d later : Nat) (h : check_6c9af649edd1_43 published d) (le : d ≤ later) :
    check_6c9af649edd1_43 published later := reached_later h le
example : ¬ check_6c9af649edd1_43 20240229 20240228 := by
  unfold check_6c9af649edd1_43 reached
  decide
example : check_6c9af649edd1_43 20240229 20240229 ∧ check_6c9af649edd1_43 20240229 20240301 := by
  unfold check_6c9af649edd1_43 reached
  decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第二十二条（节选）　本规定自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bad9d2312979_22 := reached 20070301
theorem rule_bad9d2312979_22 (d : Nat) (h : check_bad9d2312979_22 d) (later : Nat) (le : d ≤ later) :
    check_bad9d2312979_22 later := reached_later h le
example : ¬ check_bad9d2312979_22 20070228 ∧ check_bad9d2312979_22 20070301 := by
  unfold check_bad9d2312979_22 reached
  decide

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第十五条（节选）　本规定自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_700df2560ef4_15 := reached 20150101
theorem rule_700df2560ef4_15 (d : Nat) (h : check_700df2560ef4_15 d) (later : Nat) (le : d ≤ later) :
    check_700df2560ef4_15 later := reached_later h le
example : ¬ check_700df2560ef4_15 20141231 ∧ check_700df2560ef4_15 20150101 := by
  unfold check_700df2560ef4_15 reached
  decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第四十九条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_584a32c36a02_49 := reached 20211001
theorem rule_584a32c36a02_49 (d : Nat) (h : check_584a32c36a02_49 d) (later : Nat) (le : d ≤ later) :
    check_584a32c36a02_49 later := reached_later h le
example : ¬ check_584a32c36a02_49 20210930 ∧ check_584a32c36a02_49 20211001 := by
  unfold check_584a32c36a02_49 reached
  decide

end LocalLaw.Supplement
