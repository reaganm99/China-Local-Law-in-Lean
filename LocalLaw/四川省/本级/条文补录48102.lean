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

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
归档原文节选
第六十四条　本实施办法自 2014 年 9 月 1起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。
对照材料 https://falvdb.com/law/codex/acts/357247-%E5%9B%9B%E5%B7%9D%E7%9C%81%E3%80%8A%E4%B8%AD%E5%8D%8E%E4%BA%BA%E6%B0%91%E5%85%B1%E5%92%8C%E5%9B%BD%E4%B9%89%E5%8A%A1%E6%95%99%E8%82%B2%E6%B3%95%E3%80%8B%E5%AE%9E%E6%96%BD%E5%8A%9E%E6%B3%95
对照材料 https://www.huibaoshu.com/fagui/177958912662472.html
-/
def check_605d6b3b40ef_64 := reached 20140901
theorem rule_605d6b3b40ef_64 (d : Nat) (h : check_605d6b3b40ef_64 d) (later : Nat) (le : d ≤ later) :
    check_605d6b3b40ef_64 later := reached_later h le
example : ¬ check_605d6b3b40ef_64 20140831 ∧ check_605d6b3b40ef_64 20140901 := by
  unfold check_605d6b3b40ef_64 reached
  decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
归档原文节选
第二十八条　本条例自2000年1月I日起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。
对照材料 https://www.110.com/fagui/law_402064.html
对照材料 https://www.haolvshi.com.cn/flfgk/2083.html
-/
def check_c5d6f5f885ee_28 := reached 20000101
theorem rule_c5d6f5f885ee_28 (d : Nat) (h : check_c5d6f5f885ee_28 d) (later : Nat) (le : d ≤ later) :
    check_c5d6f5f885ee_28 later := reached_later h le
example : ¬ check_c5d6f5f885ee_28 19991231 ∧ check_c5d6f5f885ee_28 20000101 := by
  unfold check_c5d6f5f885ee_28 reached
  decide

end LocalLaw.Supplement
