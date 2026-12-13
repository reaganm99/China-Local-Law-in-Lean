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

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二十四条（节选）　本条例自１９９４年９月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3cf5c86687a_24 := reached 19940901
theorem rule_f3cf5c86687a_24 (d : Nat) (h : check_f3cf5c86687a_24 d) (later : Nat) (le : d ≤ later) :
    check_f3cf5c86687a_24 later := reached_later h le
example : ¬ check_f3cf5c86687a_24 19940831 ∧ check_f3cf5c86687a_24 19940901 := by
  unfold check_f3cf5c86687a_24 reached
  decide

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第二十一条（节选）　本办法自１９９７年１月１日起施行
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cdcbcab7822_21 := reached 19970101
theorem rule_7cdcbcab7822_21 (d : Nat) (h : check_7cdcbcab7822_21 d) (later : Nat) (le : d ≤ later) :
    check_7cdcbcab7822_21 later := reached_later h le
example : ¬ check_7cdcbcab7822_21 19961231 ∧ check_7cdcbcab7822_21 19970101 := by
  unfold check_7cdcbcab7822_21 reached
  decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十七条（节选）　本选举办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef70b5ebcc81_37 (published day : Nat) := reached published day
theorem rule_ef70b5ebcc81_37 (published d later : Nat) (h : check_ef70b5ebcc81_37 published d) (le : d ≤ later) :
    check_ef70b5ebcc81_37 published later := reached_later h le
example : ¬ check_ef70b5ebcc81_37 20240229 20240228 := by
  unfold check_ef70b5ebcc81_37 reached
  decide
example : check_ef70b5ebcc81_37 20240229 20240229 ∧ check_ef70b5ebcc81_37 20240229 20240301 := by
  unfold check_ef70b5ebcc81_37 reached
  decide

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十九条（节选）　本条例自1993年８月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75a7ddc08d4e_39 := reached 19930801
theorem rule_75a7ddc08d4e_39 (d : Nat) (h : check_75a7ddc08d4e_39 d) (later : Nat) (le : d ≤ later) :
    check_75a7ddc08d4e_39 later := reached_later h le
example : ¬ check_75a7ddc08d4e_39 19930731 ∧ check_75a7ddc08d4e_39 19930801 := by
  unfold check_75a7ddc08d4e_39 reached
  decide

end LocalLaw.Supplement
