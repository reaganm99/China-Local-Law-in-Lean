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

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十七条（节选）　本条例自2015年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e126017d3aba_37 := reached 20150201
theorem rule_e126017d3aba_37 (d : Nat) (h : check_e126017d3aba_37 d) (later : Nat) (le : d ≤ later) :
    check_e126017d3aba_37 later := reached_later h le
example : ¬ check_e126017d3aba_37 20150131 ∧ check_e126017d3aba_37 20150201 := by
  unfold check_e126017d3aba_37 reached
  decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十五条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7cc887e46a1_35 := reached 20260201
theorem rule_d7cc887e46a1_35 (d : Nat) (h : check_d7cc887e46a1_35 d) (later : Nat) (le : d ≤ later) :
    check_d7cc887e46a1_35 later := reached_later h le
example : ¬ check_d7cc887e46a1_35 20260131 ∧ check_d7cc887e46a1_35 20260201 := by
  unfold check_d7cc887e46a1_35 reached
  decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第四十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_031e4642103b_42 (published day : Nat) := reached published day
theorem rule_031e4642103b_42 (published d later : Nat) (h : check_031e4642103b_42 published d) (le : d ≤ later) :
    check_031e4642103b_42 published later := reached_later h le
example : ¬ check_031e4642103b_42 20240229 20240228 := by
  unfold check_031e4642103b_42 reached
  decide
example : check_031e4642103b_42 20240229 20240229 ∧ check_031e4642103b_42 20240229 20240301 := by
  unfold check_031e4642103b_42 reached
  decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第二十一条（节选）　本条例自1995年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d71afaefa2a_21 := reached 19951201
theorem rule_6d71afaefa2a_21 (d : Nat) (h : check_6d71afaefa2a_21 d) (later : Nat) (le : d ≤ later) :
    check_6d71afaefa2a_21 later := reached_later h le
example : ¬ check_6d71afaefa2a_21 19951130 ∧ check_6d71afaefa2a_21 19951201 := by
  unfold check_6d71afaefa2a_21 reached
  decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第二十三条（节选）　本条例自2001年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31a9e93aeb2b_23 := reached 20010101
theorem rule_31a9e93aeb2b_23 (d : Nat) (h : check_31a9e93aeb2b_23 d) (later : Nat) (le : d ≤ later) :
    check_31a9e93aeb2b_23 later := reached_later h le
example : ¬ check_31a9e93aeb2b_23 20001231 ∧ check_31a9e93aeb2b_23 20010101 := by
  unfold check_31a9e93aeb2b_23 reached
  decide

end LocalLaw.Supplement
