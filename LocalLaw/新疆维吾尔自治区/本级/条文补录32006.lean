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

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六十四条（节选）　本办法自2016年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e68acf1bd3be_64 := reached 20160801
theorem rule_e68acf1bd3be_64 (d : Nat) (h : check_e68acf1bd3be_64 d) (later : Nat) (le : d ≤ later) :
    check_e68acf1bd3be_64 later := reached_later h le
example : ¬ check_e68acf1bd3be_64 20160731 ∧ check_e68acf1bd3be_64 20160801 := by
  unfold check_e68acf1bd3be_64 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第四十条（节选）　本办法自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfe7bd8f41df_40 := reached 20250101
theorem rule_dfe7bd8f41df_40 (d : Nat) (h : check_dfe7bd8f41df_40 d) (later : Nat) (le : d ≤ later) :
    check_dfe7bd8f41df_40 later := reached_later h le
example : ¬ check_dfe7bd8f41df_40 20241231 ∧ check_dfe7bd8f41df_40 20250101 := by
  unfold check_dfe7bd8f41df_40 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第四十条（节选）　本办法自2008年1月1日起执行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_752bd0e5a611_40 := reached 20080101
theorem rule_752bd0e5a611_40 (d : Nat) (h : check_752bd0e5a611_40 d) (later : Nat) (le : d ≤ later) :
    check_752bd0e5a611_40 later := reached_later h le
example : ¬ check_752bd0e5a611_40 20071231 ∧ check_752bd0e5a611_40 20080101 := by
  unfold check_752bd0e5a611_40 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第五十条（节选）　本办法自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_314815dd714e_50 := reached 20130301
theorem rule_314815dd714e_50 (d : Nat) (h : check_314815dd714e_50 d) (later : Nat) (le : d ≤ later) :
    check_314815dd714e_50 later := reached_later h le
example : ¬ check_314815dd714e_50 20130228 ∧ check_314815dd714e_50 20130301 := by
  unfold check_314815dd714e_50 reached
  decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第二十一条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b385f943b587_21 := reached 20250101
theorem rule_b385f943b587_21 (d : Nat) (h : check_b385f943b587_21 d) (later : Nat) (le : d ≤ later) :
    check_b385f943b587_21 later := reached_later h le
example : ¬ check_b385f943b587_21 20241231 ∧ check_b385f943b587_21 20250101 := by
  unfold check_b385f943b587_21 reached
  decide

end LocalLaw.Supplement
