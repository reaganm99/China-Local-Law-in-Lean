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

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文
第八十条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_14ccc0c73646_80 := reached 20220301
theorem rule_14ccc0c73646_80 (d : Nat) (h : check_14ccc0c73646_80 d) (later : Nat) (le : d ≤ later) :
    check_14ccc0c73646_80 later := reached_later h le
example : ¬ check_14ccc0c73646_80 20220228 ∧ check_14ccc0c73646_80 20220301 := by
  unfold check_14ccc0c73646_80 reached
  decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文
第五十条　有下列情形之一，导致基本生活暂时出现严重困难的家庭或者人员，可以申请临时救助：
（一）遭遇火灾、交通事故等意外事件或者突发事件；
（二）家庭成员突发重大疾病或者遭遇其他特殊困难；
（三）医疗、教育等生活必需支出突然增加超出家庭承受能力；
（四）县级以上人民政府规定的需要临时急救的其他困难家庭或者人员。
任一情形 · 「有下列情形之一，导致基本生活暂时出现严重困难的家庭或者人员，可以申请临时救助：」
-/
def check_719fa6e5c2d3_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_719fa6e5c2d3_50 (x1 x2 x3 x4 : Bool) :
    check_719fa6e5c2d3_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_719fa6e5c2d3_50, and_assoc]
example : (check_719fa6e5c2d3_50 false false false false, check_719fa6e5c2d3_50 false false false true, check_719fa6e5c2d3_50 true false false false) =
    (false, true, true) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文
第八十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_719fa6e5c2d3_82 := reached 20250301
theorem rule_719fa6e5c2d3_82 (d : Nat) (h : check_719fa6e5c2d3_82 d) (later : Nat) (le : d ≤ later) :
    check_719fa6e5c2d3_82 later := reached_later h le
example : ¬ check_719fa6e5c2d3_82 20250228 ∧ check_719fa6e5c2d3_82 20250301 := by
  unfold check_719fa6e5c2d3_82 reached
  decide

end LocalLaw.Supplement
