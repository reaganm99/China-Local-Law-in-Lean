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

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0230585ca992_58 (published day : Nat) := reached published day
theorem rule_0230585ca992_58 (published d later : Nat) (h : check_0230585ca992_58 published d) (le : d ≤ later) :
    check_0230585ca992_58 published later := reached_later h le
example : ¬ check_0230585ca992_58 20240229 20240228 := by
  unfold check_0230585ca992_58 reached
  decide
example : check_0230585ca992_58 20240229 20240229 ∧ check_0230585ca992_58 20240229 20240301 := by
  unfold check_0230585ca992_58 reached
  decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第二十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abb49b143a3f_26 := reached 20190101
theorem rule_abb49b143a3f_26 (d : Nat) (h : check_abb49b143a3f_26 d) (later : Nat) (le : d ≤ later) :
    check_abb49b143a3f_26 later := reached_later h le
example : ¬ check_abb49b143a3f_26 20181231 ∧ check_abb49b143a3f_26 20190101 := by
  unfold check_abb49b143a3f_26 reached
  decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第三十条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf4631e12b72_30 := reached 20191101
theorem rule_cf4631e12b72_30 (d : Nat) (h : check_cf4631e12b72_30 d) (later : Nat) (le : d ≤ later) :
    check_cf4631e12b72_30 later := reached_later h le
example : ¬ check_cf4631e12b72_30 20191031 ∧ check_cf4631e12b72_30 20191101 := by
  unfold check_cf4631e12b72_30 reached
  decide

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第三十三条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a84f254ab96_33 := reached 20251101
theorem rule_5a84f254ab96_33 (d : Nat) (h : check_5a84f254ab96_33 d) (later : Nat) (le : d ≤ later) :
    check_5a84f254ab96_33 later := reached_later h le
example : ¬ check_5a84f254ab96_33 20251031 ∧ check_5a84f254ab96_33 20251101 := by
  unfold check_5a84f254ab96_33 reached
  decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第五十三条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_049b5ff1637b_53 := reached 20170501
theorem rule_049b5ff1637b_53 (d : Nat) (h : check_049b5ff1637b_53 d) (later : Nat) (le : d ≤ later) :
    check_049b5ff1637b_53 later := reached_later h le
example : ¬ check_049b5ff1637b_53 20170430 ∧ check_049b5ff1637b_53 20170501 := by
  unfold check_049b5ff1637b_53 reached
  decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第三十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee218804171f_36 := reached 20170101
theorem rule_ee218804171f_36 (d : Nat) (h : check_ee218804171f_36 d) (later : Nat) (le : d ≤ later) :
    check_ee218804171f_36 later := reached_later h le
example : ¬ check_ee218804171f_36 20161231 ∧ check_ee218804171f_36 20170101 := by
  unfold check_ee218804171f_36 reached
  decide

end LocalLaw.Supplement
