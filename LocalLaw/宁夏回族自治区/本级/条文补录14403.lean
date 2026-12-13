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

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76a53ed93c63_57 := reached 20210101
theorem rule_76a53ed93c63_57 (d : Nat) (h : check_76a53ed93c63_57 d) (later : Nat) (le : d ≤ later) :
    check_76a53ed93c63_57 later := reached_later h le
example : ¬ check_76a53ed93c63_57 20201231 ∧ check_76a53ed93c63_57 20210101 := by
  unfold check_76a53ed93c63_57 reached
  decide

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第三十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d35b3c504bec_30 := reached 20210101
theorem rule_d35b3c504bec_30 (d : Nat) (h : check_d35b3c504bec_30 d) (later : Nat) (le : d ≤ later) :
    check_d35b3c504bec_30 later := reached_later h le
example : ¬ check_d35b3c504bec_30 20201231 ∧ check_d35b3c504bec_30 20210101 := by
  unfold check_d35b3c504bec_30 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第四十一条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c603a37ff111_41 := reached 20100301
theorem rule_c603a37ff111_41 (d : Nat) (h : check_c603a37ff111_41 d) (later : Nat) (le : d ≤ later) :
    check_c603a37ff111_41 later := reached_later h le
example : ¬ check_c603a37ff111_41 20100228 ∧ check_c603a37ff111_41 20100301 := by
  unfold check_c603a37ff111_41 reached
  decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第三十二条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26f009961dfc_32 := reached 20050901
theorem rule_26f009961dfc_32 (d : Nat) (h : check_26f009961dfc_32 d) (later : Nat) (le : d ≤ later) :
    check_26f009961dfc_32 later := reached_later h le
example : ¬ check_26f009961dfc_32 20050831 ∧ check_26f009961dfc_32 20050901 := by
  unfold check_26f009961dfc_32 reached
  decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1563c21dc89d_22 (published day : Nat) := reached published day
theorem rule_1563c21dc89d_22 (published d later : Nat) (h : check_1563c21dc89d_22 published d) (le : d ≤ later) :
    check_1563c21dc89d_22 published later := reached_later h le
example : ¬ check_1563c21dc89d_22 20240229 20240228 := by
  unfold check_1563c21dc89d_22 reached
  decide
example : check_1563c21dc89d_22 20240229 20240229 ∧ check_1563c21dc89d_22 20240229 20240301 := by
  unfold check_1563c21dc89d_22 reached
  decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第五十二条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_031f7a523a6c_52 := reached 20171201
theorem rule_031f7a523a6c_52 (d : Nat) (h : check_031f7a523a6c_52 d) (later : Nat) (le : d ≤ later) :
    check_031f7a523a6c_52 later := reached_later h le
example : ¬ check_031f7a523a6c_52 20171130 ∧ check_031f7a523a6c_52 20171201 := by
  unfold check_031f7a523a6c_52 reached
  decide

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四十五条（节选）　本条例自1997年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f48e19602511_45 := reached 19970801
theorem rule_f48e19602511_45 (d : Nat) (h : check_f48e19602511_45 d) (later : Nat) (le : d ≤ later) :
    check_f48e19602511_45 later := reached_later h le
example : ¬ check_f48e19602511_45 19970731 ∧ check_f48e19602511_45 19970801 := by
  unfold check_f48e19602511_45 reached
  decide

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第三十四条（节选）　本实施办法自1990年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0df778fd1941_34 := reached 19901101
theorem rule_0df778fd1941_34 (d : Nat) (h : check_0df778fd1941_34 d) (later : Nat) (le : d ≤ later) :
    check_0df778fd1941_34 later := reached_later h le
example : ¬ check_0df778fd1941_34 19901031 ∧ check_0df778fd1941_34 19901101 := by
  unfold check_0df778fd1941_34 reached
  decide

end LocalLaw.Supplement
