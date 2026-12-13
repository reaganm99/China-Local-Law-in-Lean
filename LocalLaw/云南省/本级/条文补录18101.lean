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

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十五条（节选）　本条例自一九九三年四月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a5747c9611a_55 := reached 19930401
theorem rule_7a5747c9611a_55 (d : Nat) (h : check_7a5747c9611a_55 d) (later : Nat) (le : d ≤ later) :
    check_7a5747c9611a_55 later := reached_later h le
example : ¬ check_7a5747c9611a_55 19930331 ∧ check_7a5747c9611a_55 19930401 := by
  unfold check_7a5747c9611a_55 reached
  decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第四十二条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_423421a802a5_42 := reached 20040101
theorem rule_423421a802a5_42 (d : Nat) (h : check_423421a802a5_42 d) (later : Nat) (le : d ≤ later) :
    check_423421a802a5_42 later := reached_later h le
example : ¬ check_423421a802a5_42 20031231 ∧ check_423421a802a5_42 20040101 := by
  unfold check_423421a802a5_42 reached
  decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第七十条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbd3652ddcc7_70 (published day : Nat) := reached published day
theorem rule_dbd3652ddcc7_70 (published d later : Nat) (h : check_dbd3652ddcc7_70 published d) (le : d ≤ later) :
    check_dbd3652ddcc7_70 published later := reached_later h le
example : ¬ check_dbd3652ddcc7_70 20240229 20240228 := by
  unfold check_dbd3652ddcc7_70 reached
  decide
example : check_dbd3652ddcc7_70 20240229 20240229 ∧ check_dbd3652ddcc7_70 20240229 20240301 := by
  unfold check_dbd3652ddcc7_70 reached
  decide

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第十二条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_123ccfc81673_12 (adopted day : Nat) := reached adopted day
theorem rule_123ccfc81673_12 (adopted d later : Nat) (h : check_123ccfc81673_12 adopted d) (le : d ≤ later) :
    check_123ccfc81673_12 adopted later := reached_later h le
example : ¬ check_123ccfc81673_12 20240229 20240228 := by
  unfold check_123ccfc81673_12 reached
  decide
example : check_123ccfc81673_12 20240229 20240229 ∧ check_123ccfc81673_12 20240229 20240301 := by
  unfold check_123ccfc81673_12 reached
  decide

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第三十二条（节选）　本办法自一九九四年十月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ce113956418_32 := reached 19941001
theorem rule_0ce113956418_32 (d : Nat) (h : check_0ce113956418_32 d) (later : Nat) (le : d ≤ later) :
    check_0ce113956418_32 later := reached_later h le
example : ¬ check_0ce113956418_32 19940930 ∧ check_0ce113956418_32 19941001 := by
  unfold check_0ce113956418_32 reached
  decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第四十条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_401aef5601ea_40 := reached 20071001
theorem rule_401aef5601ea_40 (d : Nat) (h : check_401aef5601ea_40 d) (later : Nat) (le : d ≤ later) :
    check_401aef5601ea_40 later := reached_later h le
example : ¬ check_401aef5601ea_40 20070930 ∧ check_401aef5601ea_40 20071001 := by
  unfold check_401aef5601ea_40 reached
  decide

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第四十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79a220f59bf1_40 := reached 20190101
theorem rule_79a220f59bf1_40 (d : Nat) (h : check_79a220f59bf1_40 d) (later : Nat) (le : d ≤ later) :
    check_79a220f59bf1_40 later := reached_later h le
example : ¬ check_79a220f59bf1_40 20181231 ∧ check_79a220f59bf1_40 20190101 := by
  unfold check_79a220f59bf1_40 reached
  decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第六十九条（节选）　本条例自2018年6月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b7bf317dc4a_69 := reached 20180601
theorem rule_0b7bf317dc4a_69 (d : Nat) (h : check_0b7bf317dc4a_69 d) (later : Nat) (le : d ≤ later) :
    check_0b7bf317dc4a_69 later := reached_later h le
example : ¬ check_0b7bf317dc4a_69 20180531 ∧ check_0b7bf317dc4a_69 20180601 := by
  unfold check_0b7bf317dc4a_69 reached
  decide

end LocalLaw.Supplement
