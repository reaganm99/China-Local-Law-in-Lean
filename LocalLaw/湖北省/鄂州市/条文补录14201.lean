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

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十八条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e62c40738f6_68 := reached 20160501
theorem rule_0e62c40738f6_68 (d : Nat) (h : check_0e62c40738f6_68 d) (later : Nat) (le : d ≤ later) :
    check_0e62c40738f6_68 later := reached_later h le
example : ¬ check_0e62c40738f6_68 20160430 ∧ check_0e62c40738f6_68 20160501 := by
  unfold check_0e62c40738f6_68 reached
  decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十九条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e953b6735b21_39 := reached 20250301
theorem rule_e953b6735b21_39 (d : Nat) (h : check_e953b6735b21_39 d) (later : Nat) (le : d ≤ later) :
    check_e953b6735b21_39 later := reached_later h le
example : ¬ check_e953b6735b21_39 20250228 ∧ check_e953b6735b21_39 20250301 := by
  unfold check_e953b6735b21_39 reached
  decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第三十条（节选）　本条例自2025年12月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07c1cb5ad336_30 := reached 20251215
theorem rule_07c1cb5ad336_30 (d : Nat) (h : check_07c1cb5ad336_30 d) (later : Nat) (le : d ≤ later) :
    check_07c1cb5ad336_30 later := reached_later h le
example : ¬ check_07c1cb5ad336_30 20251214 ∧ check_07c1cb5ad336_30 20251215 := by
  unfold check_07c1cb5ad336_30 reached
  decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第四十五条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_749cfb72197b_45 := reached 20211001
theorem rule_749cfb72197b_45 (d : Nat) (h : check_749cfb72197b_45 d) (later : Nat) (le : d ≤ later) :
    check_749cfb72197b_45 later := reached_later h le
example : ¬ check_749cfb72197b_45 20210930 ∧ check_749cfb72197b_45 20211001 := by
  unfold check_749cfb72197b_45 reached
  decide

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第三十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_641d34ee6e63_30 := reached 20200901
theorem rule_641d34ee6e63_30 (d : Nat) (h : check_641d34ee6e63_30 d) (later : Nat) (le : d ≤ later) :
    check_641d34ee6e63_30 later := reached_later h le
example : ¬ check_641d34ee6e63_30 20200831 ∧ check_641d34ee6e63_30 20200901 := by
  unfold check_641d34ee6e63_30 reached
  decide

end LocalLaw.Supplement
