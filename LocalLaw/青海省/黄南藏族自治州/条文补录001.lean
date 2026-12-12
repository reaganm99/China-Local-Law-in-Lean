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

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文
第二十一条　单位违反本条例规定，销售禁止、限制目录内的不可降解一次性塑料制品的，由州、县（市）人民政府市场监督管理部门责令改正，处一万元以上十万元以下罚款。
个人违反本条例规定，销售禁止、限制目录内的不可降解一次性塑料制品的，由县（市）人民政府市场监督管理部门或者城市管理部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1eb94c265baf_21 := inBand 1000000 10000000
theorem rule_1eb94c265baf_21 (fen : Nat) :
    check_1eb94c265baf_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1eb94c265baf_21 999999, check_1eb94c265baf_21 1000000, check_1eb94c265baf_21 10000000, check_1eb94c265baf_21 10000001) =
    (false, true, true, false) := by decide

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文
第二十二条　单位违反本条例规定，在经营中使用或者提供使用禁止、限制目录内不可降解一次性塑料制品的，或者未按照国家有关规定报告塑料袋等一次性塑料制品的使用情况的，由州、县（市）人民政府工业商务和信息化、邮政管理等部门责令改正，处一万元以上十万元以下的罚款。
个人违反本条例规定，在经营中使用或者提供使用禁止、限制目录内不可降解一次性塑料制品的，由县（市）人民政府市场监督管理部门或者城市管理部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1eb94c265baf_22 := inBand 1000000 10000000
theorem rule_1eb94c265baf_22 (fen : Nat) :
    check_1eb94c265baf_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1eb94c265baf_22 999999, check_1eb94c265baf_22 1000000, check_1eb94c265baf_22 10000000, check_1eb94c265baf_22 10000001) =
    (false, true, true, false) := by decide

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文
第二十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_1eb94c265baf_26 := reached 20231001
theorem rule_1eb94c265baf_26 (d : Nat) (h : check_1eb94c265baf_26 d) (later : Nat) (le : d ≤ later) :
    check_1eb94c265baf_26 later := reached_later h le
example : ¬ check_1eb94c265baf_26 20230930 ∧ check_1eb94c265baf_26 20231001 := by
  unfold check_1eb94c265baf_26 reached
  decide

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文
第五十二条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_d296dc6e4d52_52 := reached 20221001
theorem rule_d296dc6e4d52_52 (d : Nat) (h : check_d296dc6e4d52_52 d) (later : Nat) (le : d ≤ later) :
    check_d296dc6e4d52_52 later := reached_later h le
example : ¬ check_d296dc6e4d52_52 20220930 ∧ check_d296dc6e4d52_52 20221001 := by
  unfold check_d296dc6e4d52_52 reached
  decide

end LocalLaw.Supplement
