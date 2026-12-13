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

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第三十二条（节选）　本条例自市人大常委会公布之日起施行，
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01c31fa0278a_32 (published day : Nat) := reached published day
theorem rule_01c31fa0278a_32 (published d later : Nat) (h : check_01c31fa0278a_32 published d) (le : d ≤ later) :
    check_01c31fa0278a_32 published later := reached_later h le
example : ¬ check_01c31fa0278a_32 20240229 20240228 := by
  unfold check_01c31fa0278a_32 reached
  decide
example : check_01c31fa0278a_32 20240229 20240229 ∧ check_01c31fa0278a_32 20240229 20240301 := by
  unfold check_01c31fa0278a_32 reached
  decide

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第二十二条（节选）　本规定自2021年7月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0235666387e4_22 := reached 20210701
theorem rule_0235666387e4_22 (d : Nat) (h : check_0235666387e4_22 d) (later : Nat) (le : d ≤ later) :
    check_0235666387e4_22 later := reached_later h le
example : ¬ check_0235666387e4_22 20210630 ∧ check_0235666387e4_22 20210701 := by
  unfold check_0235666387e4_22 reached
  decide

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十八条（节选）　本规定经上海市人民代表大会常务委员会修订，自1989年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9902f1bb7bab_28 := reached 19890301
theorem rule_9902f1bb7bab_28 (d : Nat) (h : check_9902f1bb7bab_28 d) (later : Nat) (le : d ≤ later) :
    check_9902f1bb7bab_28 later := reached_later h le
example : ¬ check_9902f1bb7bab_28 19890228 ∧ check_9902f1bb7bab_28 19890301 := by
  unfold check_9902f1bb7bab_28 reached
  decide

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第三十条（节选）　本规定自市人民代表大会常务委员会公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0cea540447a_30 (published day : Nat) := reached published day
theorem rule_a0cea540447a_30 (published d later : Nat) (h : check_a0cea540447a_30 published d) (le : d ≤ later) :
    check_a0cea540447a_30 published later := reached_later h le
example : ¬ check_a0cea540447a_30 20240229 20240228 := by
  unfold check_a0cea540447a_30 reached
  decide
example : check_a0cea540447a_30 20240229 20240229 ∧ check_a0cea540447a_30 20240229 20240301 := by
  unfold check_a0cea540447a_30 reached
  decide

end LocalLaw.Supplement
