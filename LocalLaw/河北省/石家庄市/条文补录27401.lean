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

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第二十四条（节选）　本条例自2018年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70986d3f0121_24 := reached 20180101
theorem rule_70986d3f0121_24 (d : Nat) (h : check_70986d3f0121_24 d) (later : Nat) (le : d ≤ later) :
    check_70986d3f0121_24 later := reached_later h le
example : ¬ check_70986d3f0121_24 20171231 ∧ check_70986d3f0121_24 20180101 := by
  unfold check_70986d3f0121_24 reached
  decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十八条（节选）　本条例自2019年7月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a37abb5fb9a_48 := reached 20190701
theorem rule_9a37abb5fb9a_48 (d : Nat) (h : check_9a37abb5fb9a_48 d) (later : Nat) (le : d ≤ later) :
    check_9a37abb5fb9a_48 later := reached_later h le
example : ¬ check_9a37abb5fb9a_48 20190630 ∧ check_9a37abb5fb9a_48 20190701 := by
  unfold check_9a37abb5fb9a_48 reached
  decide

end LocalLaw.Supplement
