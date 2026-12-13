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

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十七条（节选）　本条例自2010年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2edb1bc5388_37 := reached 20100101
theorem rule_b2edb1bc5388_37 (d : Nat) (h : check_b2edb1bc5388_37 d) (later : Nat) (le : d ≤ later) :
    check_b2edb1bc5388_37 later := reached_later h le
example : ¬ check_b2edb1bc5388_37 20091231 ∧ check_b2edb1bc5388_37 20100101 := by
  unfold check_b2edb1bc5388_37 reached
  decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第四十三条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8eac5d407c67_43 (promulgated day : Nat) := reached promulgated day
theorem rule_8eac5d407c67_43 (promulgated d later : Nat) (h : check_8eac5d407c67_43 promulgated d) (le : d ≤ later) :
    check_8eac5d407c67_43 promulgated later := reached_later h le
example : ¬ check_8eac5d407c67_43 20240229 20240228 := by
  unfold check_8eac5d407c67_43 reached
  decide
example : check_8eac5d407c67_43 20240229 20240229 ∧ check_8eac5d407c67_43 20240229 20240301 := by
  unfold check_8eac5d407c67_43 reached
  decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第六十二条（节选）　本实施细则自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de57a38d7235_62 := reached 20060801
theorem rule_de57a38d7235_62 (d : Nat) (h : check_de57a38d7235_62 d) (later : Nat) (le : d ≤ later) :
    check_de57a38d7235_62 later := reached_later h le
example : ¬ check_de57a38d7235_62 20060731 ∧ check_de57a38d7235_62 20060801 := by
  unfold check_de57a38d7235_62 reached
  decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第五十五条（节选）　本条例自2022年8月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1495b88b4382_55 := reached 20220801
theorem rule_1495b88b4382_55 (d : Nat) (h : check_1495b88b4382_55 d) (later : Nat) (le : d ≤ later) :
    check_1495b88b4382_55 later := reached_later h le
example : ¬ check_1495b88b4382_55 20220731 ∧ check_1495b88b4382_55 20220801 := by
  unfold check_1495b88b4382_55 reached
  decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第五十二条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffc39548f648_52 := reached 20101001
theorem rule_ffc39548f648_52 (d : Nat) (h : check_ffc39548f648_52 d) (later : Nat) (le : d ≤ later) :
    check_ffc39548f648_52 later := reached_later h le
example : ¬ check_ffc39548f648_52 20100930 ∧ check_ffc39548f648_52 20101001 := by
  unfold check_ffc39548f648_52 reached
  decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第三十一条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b412aa7e86aa_31 (promulgated day : Nat) := reached promulgated day
theorem rule_b412aa7e86aa_31 (promulgated d later : Nat) (h : check_b412aa7e86aa_31 promulgated d) (le : d ≤ later) :
    check_b412aa7e86aa_31 promulgated later := reached_later h le
example : ¬ check_b412aa7e86aa_31 20240229 20240228 := by
  unfold check_b412aa7e86aa_31 reached
  decide
example : check_b412aa7e86aa_31 20240229 20240229 ∧ check_b412aa7e86aa_31 20240229 20240301 := by
  unfold check_b412aa7e86aa_31 reached
  decide

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九十四条（节选）　本条例自2024年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85cd4dd0c58e_94 := reached 20241001
theorem rule_85cd4dd0c58e_94 (d : Nat) (h : check_85cd4dd0c58e_94 d) (later : Nat) (le : d ≤ later) :
    check_85cd4dd0c58e_94 later := reached_later h le
example : ¬ check_85cd4dd0c58e_94 20240930 ∧ check_85cd4dd0c58e_94 20241001 := by
  unfold check_85cd4dd0c58e_94 reached
  decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第五十八条（节选）　本条例自2010年7月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50409fafc431_58 := reached 20100701
theorem rule_50409fafc431_58 (d : Nat) (h : check_50409fafc431_58 d) (later : Nat) (le : d ≤ later) :
    check_50409fafc431_58 later := reached_later h le
example : ¬ check_50409fafc431_58 20100630 ∧ check_50409fafc431_58 20100701 := by
  unfold check_50409fafc431_58 reached
  decide

end LocalLaw.Supplement
