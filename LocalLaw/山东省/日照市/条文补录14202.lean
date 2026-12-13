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

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c2358d84109_60 (published day : Nat) := reached published day
theorem rule_7c2358d84109_60 (published d later : Nat) (h : check_7c2358d84109_60 published d) (le : d ≤ later) :
    check_7c2358d84109_60 published later := reached_later h le
example : ¬ check_7c2358d84109_60 20240229 20240228 := by
  unfold check_7c2358d84109_60 reached
  decide
example : check_7c2358d84109_60 20240229 20240229 ∧ check_7c2358d84109_60 20240229 20240301 := by
  unfold check_7c2358d84109_60 reached
  decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第四十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39147acbc030_45 := reached 20240501
theorem rule_39147acbc030_45 (d : Nat) (h : check_39147acbc030_45 d) (later : Nat) (le : d ≤ later) :
    check_39147acbc030_45 later := reached_later h le
example : ¬ check_39147acbc030_45 20240430 ∧ check_39147acbc030_45 20240501 := by
  unfold check_39147acbc030_45 reached
  decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第四十二条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fb9812f3fb9_42 := reached 20260501
theorem rule_1fb9812f3fb9_42 (d : Nat) (h : check_1fb9812f3fb9_42 d) (later : Nat) (le : d ≤ later) :
    check_1fb9812f3fb9_42 later := reached_later h le
example : ¬ check_1fb9812f3fb9_42 20260430 ∧ check_1fb9812f3fb9_42 20260501 := by
  unfold check_1fb9812f3fb9_42 reached
  decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三十八条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf14dc861168_38 := reached 20180701
theorem rule_bf14dc861168_38 (d : Nat) (h : check_bf14dc861168_38 d) (later : Nat) (le : d ≤ later) :
    check_bf14dc861168_38 later := reached_later h le
example : ¬ check_bf14dc861168_38 20180630 ∧ check_bf14dc861168_38 20180701 := by
  unfold check_bf14dc861168_38 reached
  decide

end LocalLaw.Supplement
