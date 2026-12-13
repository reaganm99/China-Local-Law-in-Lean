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

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第二十条（节选）　本规定自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c3ca6275f7b_20 := reached 20130101
theorem rule_6c3ca6275f7b_20 (d : Nat) (h : check_6c3ca6275f7b_20 d) (later : Nat) (le : d ≤ later) :
    check_6c3ca6275f7b_20 later := reached_later h le
example : ¬ check_6c3ca6275f7b_20 20121231 ∧ check_6c3ca6275f7b_20 20130101 := by
  unfold check_6c3ca6275f7b_20 reached
  decide

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第十六条（节选）　本规定自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77609b694217_16 := reached 20161001
theorem rule_77609b694217_16 (d : Nat) (h : check_77609b694217_16 d) (later : Nat) (le : d ≤ later) :
    check_77609b694217_16 later := reached_later h le
example : ¬ check_77609b694217_16 20160930 ∧ check_77609b694217_16 20161001 := by
  unfold check_77609b694217_16 reached
  decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第三十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_599f0ad5879f_34 := reached 20150101
theorem rule_599f0ad5879f_34 (d : Nat) (h : check_599f0ad5879f_34 d) (later : Nat) (le : d ≤ later) :
    check_599f0ad5879f_34 later := reached_later h le
example : ¬ check_599f0ad5879f_34 20141231 ∧ check_599f0ad5879f_34 20150101 := by
  unfold check_599f0ad5879f_34 reached
  decide

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第三十条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b9df8162897_30 := reached 20100901
theorem rule_2b9df8162897_30 (d : Nat) (h : check_2b9df8162897_30 d) (later : Nat) (le : d ≤ later) :
    check_2b9df8162897_30 later := reached_later h le
example : ¬ check_2b9df8162897_30 20100831 ∧ check_2b9df8162897_30 20100901 := by
  unfold check_2b9df8162897_30 reached
  decide

end LocalLaw.Supplement
