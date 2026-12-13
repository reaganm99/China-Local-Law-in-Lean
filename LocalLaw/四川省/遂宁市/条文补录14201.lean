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

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b25cd94db11_70 (published day : Nat) := reached published day
theorem rule_2b25cd94db11_70 (published d later : Nat) (h : check_2b25cd94db11_70 published d) (le : d ≤ later) :
    check_2b25cd94db11_70 published later := reached_later h le
example : ¬ check_2b25cd94db11_70 20240229 20240228 := by
  unfold check_2b25cd94db11_70 reached
  decide
example : check_2b25cd94db11_70 20240229 20240229 ∧ check_2b25cd94db11_70 20240229 20240301 := by
  unfold check_2b25cd94db11_70 reached
  decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第四十条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6a3b6533ec8_40 := reached 20230401
theorem rule_b6a3b6533ec8_40 (d : Nat) (h : check_b6a3b6533ec8_40 d) (later : Nat) (le : d ≤ later) :
    check_b6a3b6533ec8_40 later := reached_later h le
example : ¬ check_b6a3b6533ec8_40 20230331 ∧ check_b6a3b6533ec8_40 20230401 := by
  unfold check_b6a3b6533ec8_40 reached
  decide

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e854c666f069_37 := reached 20220101
theorem rule_e854c666f069_37 (d : Nat) (h : check_e854c666f069_37 d) (later : Nat) (le : d ≤ later) :
    check_e854c666f069_37 later := reached_later h le
example : ¬ check_e854c666f069_37 20211231 ∧ check_e854c666f069_37 20220101 := by
  unfold check_e854c666f069_37 reached
  decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b097fe53623_36 := reached 20240101
theorem rule_8b097fe53623_36 (d : Nat) (h : check_8b097fe53623_36 d) (later : Nat) (le : d ≤ later) :
    check_8b097fe53623_36 later := reached_later h le
example : ¬ check_8b097fe53623_36 20231231 ∧ check_8b097fe53623_36 20240101 := by
  unfold check_8b097fe53623_36 reached
  decide

end LocalLaw.Supplement
