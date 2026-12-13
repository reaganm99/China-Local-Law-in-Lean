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

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十七条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62e80ebdc2cd_37 := reached 20190901
theorem rule_62e80ebdc2cd_37 (d : Nat) (h : check_62e80ebdc2cd_37 d) (later : Nat) (le : d ≤ later) :
    check_62e80ebdc2cd_37 later := reached_later h le
example : ¬ check_62e80ebdc2cd_37 20190831 ∧ check_62e80ebdc2cd_37 20190901 := by
  unfold check_62e80ebdc2cd_37 reached
  decide

end LocalLaw.Supplement
