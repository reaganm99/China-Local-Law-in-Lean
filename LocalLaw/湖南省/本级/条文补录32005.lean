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

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十六条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99c123dc9228_36 := reached 20120101
theorem rule_99c123dc9228_36 (d : Nat) (h : check_99c123dc9228_36 d) (later : Nat) (le : d ≤ later) :
    check_99c123dc9228_36 later := reached_later h le
example : ¬ check_99c123dc9228_36 20111231 ∧ check_99c123dc9228_36 20120101 := by
  unfold check_99c123dc9228_36 reached
  decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第三十条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a3d19fac669_30 := reached 20100301
theorem rule_6a3d19fac669_30 (d : Nat) (h : check_6a3d19fac669_30 d) (later : Nat) (le : d ≤ later) :
    check_6a3d19fac669_30 later := reached_later h le
example : ¬ check_6a3d19fac669_30 20100228 ∧ check_6a3d19fac669_30 20100301 := by
  unfold check_6a3d19fac669_30 reached
  decide

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二十八条（节选）　本办法自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec2268f15ef2_28 := reached 20010501
theorem rule_ec2268f15ef2_28 (d : Nat) (h : check_ec2268f15ef2_28 d) (later : Nat) (le : d ≤ later) :
    check_ec2268f15ef2_28 later := reached_later h le
example : ¬ check_ec2268f15ef2_28 20010430 ∧ check_ec2268f15ef2_28 20010501 := by
  unfold check_ec2268f15ef2_28 reached
  decide

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十六条（节选）　本办法自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_119536dbe657_26 := reached 20010301
theorem rule_119536dbe657_26 (d : Nat) (h : check_119536dbe657_26 d) (later : Nat) (le : d ≤ later) :
    check_119536dbe657_26 later := reached_later h le
example : ¬ check_119536dbe657_26 20010228 ∧ check_119536dbe657_26 20010301 := by
  unfold check_119536dbe657_26 reached
  decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b68416f482f4_59 := reached 20220101
theorem rule_b68416f482f4_59 (d : Nat) (h : check_b68416f482f4_59 d) (later : Nat) (le : d ≤ later) :
    check_b68416f482f4_59 later := reached_later h le
example : ¬ check_b68416f482f4_59 20211231 ∧ check_b68416f482f4_59 20220101 := by
  unfold check_b68416f482f4_59 reached
  decide

end LocalLaw.Supplement
