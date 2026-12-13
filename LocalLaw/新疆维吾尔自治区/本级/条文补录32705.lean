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

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第二十三条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c077ca88687_23 := reached 20091201
theorem rule_0c077ca88687_23 (d : Nat) (h : check_0c077ca88687_23 d) (later : Nat) (le : d ≤ later) :
    check_0c077ca88687_23 later := reached_later h le
example : ¬ check_0c077ca88687_23 20091130 ∧ check_0c077ca88687_23 20091201 := by
  unfold check_0c077ca88687_23 reached
  decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三十六条（节选）　本条例自2009年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bcab60e3e1d_36 := reached 20090201
theorem rule_4bcab60e3e1d_36 (d : Nat) (h : check_4bcab60e3e1d_36 d) (later : Nat) (le : d ≤ later) :
    check_4bcab60e3e1d_36 later := reached_later h le
example : ¬ check_4bcab60e3e1d_36 20090131 ∧ check_4bcab60e3e1d_36 20090201 := by
  unfold check_4bcab60e3e1d_36 reached
  decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十七条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_141abe6d9494_37 := reached 20090701
theorem rule_141abe6d9494_37 (d : Nat) (h : check_141abe6d9494_37 d) (later : Nat) (le : d ≤ later) :
    check_141abe6d9494_37 later := reached_later h le
example : ¬ check_141abe6d9494_37 20090630 ∧ check_141abe6d9494_37 20090701 := by
  unfold check_141abe6d9494_37 reached
  decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十六条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76852e1327f0_26 := reached 20101001
theorem rule_76852e1327f0_26 (d : Nat) (h : check_76852e1327f0_26 d) (later : Nat) (le : d ≤ later) :
    check_76852e1327f0_26 later := reached_later h le
example : ¬ check_76852e1327f0_26 20100930 ∧ check_76852e1327f0_26 20101001 := by
  unfold check_76852e1327f0_26 reached
  decide

end LocalLaw.Supplement
