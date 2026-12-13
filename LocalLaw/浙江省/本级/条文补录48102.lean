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

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
归档原文节选
第三十四条　本条例自1999年10月l日起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://zjdy.zjdafw.gov.cn/zjzb/ZJZB-1999-24-17.pdf#page=1
-/
def check_7de2d199d388_34 := reached 19991001
theorem rule_7de2d199d388_34 (d : Nat) (h : check_7de2d199d388_34 d) (later : Nat) (le : d ≤ later) :
    check_7de2d199d388_34 later := reached_later h le
example : ¬ check_7de2d199d388_34 19990930 ∧ check_7de2d199d388_34 19991001 := by
  unfold check_7de2d199d388_34 reached
  decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
归档原文节选
第五十一条　本条例自2025年10月1起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://www.mct.gov.cn/whzx/qgwhxxlb/zj/202508/t20250804_961558.htm
对照材料 https://zjrb.zjol.com.cn/html/2025-08/02/content_3841511.htm?div=-1
-/
def check_41aaf2065c3f_51 := reached 20251001
theorem rule_41aaf2065c3f_51 (d : Nat) (h : check_41aaf2065c3f_51 d) (later : Nat) (le : d ≤ later) :
    check_41aaf2065c3f_51 later := reached_later h le
example : ¬ check_41aaf2065c3f_51 20250930 ∧ check_41aaf2065c3f_51 20251001 := by
  unfold check_41aaf2065c3f_51 reached
  decide

end LocalLaw.Supplement
