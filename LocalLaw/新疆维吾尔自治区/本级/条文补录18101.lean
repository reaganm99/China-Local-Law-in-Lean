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

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十九条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9ce1acfd9b9_19 (adopted day : Nat) := reached adopted day
theorem rule_d9ce1acfd9b9_19 (adopted d later : Nat) (h : check_d9ce1acfd9b9_19 adopted d) (le : d ≤ later) :
    check_d9ce1acfd9b9_19 adopted later := reached_later h le
example : ¬ check_d9ce1acfd9b9_19 20240229 20240228 := by
  unfold check_d9ce1acfd9b9_19 reached
  decide
example : check_d9ce1acfd9b9_19 20240229 20240229 ∧ check_d9ce1acfd9b9_19 20240229 20240301 := by
  unfold check_d9ce1acfd9b9_19 reached
  decide

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十九条（节选）　本细则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2661f2031802_49 (adopted day : Nat) := reached adopted day
theorem rule_2661f2031802_49 (adopted d later : Nat) (h : check_2661f2031802_49 adopted d) (le : d ≤ later) :
    check_2661f2031802_49 adopted later := reached_later h le
example : ¬ check_2661f2031802_49 20240229 20240228 := by
  unfold check_2661f2031802_49 reached
  decide
example : check_2661f2031802_49 20240229 20240229 ∧ check_2661f2031802_49 20240229 20240301 := by
  unfold check_2661f2031802_49 reached
  decide

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十五条（节选）　本条例自2025年9月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f3e0f6994b1_35 := reached 20250901
theorem rule_6f3e0f6994b1_35 (d : Nat) (h : check_6f3e0f6994b1_35 d) (later : Nat) (le : d ≤ later) :
    check_6f3e0f6994b1_35 later := reached_later h le
example : ¬ check_6f3e0f6994b1_35 20250831 ∧ check_6f3e0f6994b1_35 20250901 := by
  unfold check_6f3e0f6994b1_35 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第四十二条（节选）　本办法自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63e1be03f22c_42 := reached 20220901
theorem rule_63e1be03f22c_42 (d : Nat) (h : check_63e1be03f22c_42 d) (later : Nat) (le : d ≤ later) :
    check_63e1be03f22c_42 later := reached_later h le
example : ¬ check_63e1be03f22c_42 20220831 ∧ check_63e1be03f22c_42 20220901 := by
  unfold check_63e1be03f22c_42 reached
  decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十八条（节选）　本条例自2022年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3daff42bd4b6_58 := reached 20220101
theorem rule_3daff42bd4b6_58 (d : Nat) (h : check_3daff42bd4b6_58 d) (later : Nat) (le : d ≤ later) :
    check_3daff42bd4b6_58 later := reached_later h le
example : ¬ check_3daff42bd4b6_58 20211231 ∧ check_3daff42bd4b6_58 20220101 := by
  unfold check_3daff42bd4b6_58 reached
  decide

end LocalLaw.Supplement
