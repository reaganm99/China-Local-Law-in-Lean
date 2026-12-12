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

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文
第四十五条　违反本条例规定，未经批准，擅自引进外来物种的，由州、县人民政府林业和草原、农牧主管部门没收引进的外来物种，并处五万元以上二十五万元以下的罚款；未经批准，擅自释放或者丢弃外来物种的，责令限期捕回、找回释放或者丢弃的外来物种，并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_5f7d6001e15f_45 := inBand 5000000 25000000
theorem rule_5f7d6001e15f_45 (fen : Nat) :
    check_5f7d6001e15f_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_5f7d6001e15f_45 4999999, check_5f7d6001e15f_45 5000000, check_5f7d6001e15f_45 25000000, check_5f7d6001e15f_45 25000001) =
    (false, true, true, false) := by decide

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文
第四十八条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_5f7d6001e15f_48 := reached 20231001
theorem rule_5f7d6001e15f_48 (d : Nat) (h : check_5f7d6001e15f_48 d) (later : Nat) (le : d ≤ later) :
    check_5f7d6001e15f_48 later := reached_later h le
example : ¬ check_5f7d6001e15f_48 20230930 ∧ check_5f7d6001e15f_48 20231001 := by
  unfold check_5f7d6001e15f_48 reached
  decide

end LocalLaw.Supplement
