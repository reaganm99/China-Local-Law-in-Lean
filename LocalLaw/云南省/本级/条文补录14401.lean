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

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第五十一条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0158d0e7f7b_51 := reached 20230701
theorem rule_e0158d0e7f7b_51 (d : Nat) (h : check_e0158d0e7f7b_51 d) (later : Nat) (le : d ≤ later) :
    check_e0158d0e7f7b_51 later := reached_later h le
example : ¬ check_e0158d0e7f7b_51 20230630 ∧ check_e0158d0e7f7b_51 20230701 := by
  unfold check_e0158d0e7f7b_51 reached
  decide

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第四十二条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60583ffdd8c4_42 := reached 20100701
theorem rule_60583ffdd8c4_42 (d : Nat) (h : check_60583ffdd8c4_42 d) (later : Nat) (le : d ≤ later) :
    check_60583ffdd8c4_42 later := reached_later h le
example : ¬ check_60583ffdd8c4_42 20100630 ∧ check_60583ffdd8c4_42 20100701 := by
  unfold check_60583ffdd8c4_42 reached
  decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第二十七条（节选）　本条例自2002年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d44156e580f_27 := reached 20020601
theorem rule_7d44156e580f_27 (d : Nat) (h : check_7d44156e580f_27 d) (later : Nat) (le : d ≤ later) :
    check_7d44156e580f_27 later := reached_later h le
example : ¬ check_7d44156e580f_27 20020531 ∧ check_7d44156e580f_27 20020601 := by
  unfold check_7d44156e580f_27 reached
  decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb51bd8a8dac_55 := reached 20140101
theorem rule_eb51bd8a8dac_55 (d : Nat) (h : check_eb51bd8a8dac_55 d) (later : Nat) (le : d ≤ later) :
    check_eb51bd8a8dac_55 later := reached_later h le
example : ¬ check_eb51bd8a8dac_55 20131231 ∧ check_eb51bd8a8dac_55 20140101 := by
  unfold check_eb51bd8a8dac_55 reached
  decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第五十八条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0495550ab552_58 := reached 20110101
theorem rule_0495550ab552_58 (d : Nat) (h : check_0495550ab552_58 d) (later : Nat) (le : d ≤ later) :
    check_0495550ab552_58 later := reached_later h le
example : ¬ check_0495550ab552_58 20101231 ∧ check_0495550ab552_58 20110101 := by
  unfold check_0495550ab552_58 reached
  decide

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7782c8f83ee5_33 (published day : Nat) := reached published day
theorem rule_7782c8f83ee5_33 (published d later : Nat) (h : check_7782c8f83ee5_33 published d) (le : d ≤ later) :
    check_7782c8f83ee5_33 published later := reached_later h le
example : ¬ check_7782c8f83ee5_33 20240229 20240228 := by
  unfold check_7782c8f83ee5_33 reached
  decide
example : check_7782c8f83ee5_33 20240229 20240229 ∧ check_7782c8f83ee5_33 20240229 20240301 := by
  unfold check_7782c8f83ee5_33 reached
  decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第六十条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_517a249f2352_60 := reached 20060501
theorem rule_517a249f2352_60 (d : Nat) (h : check_517a249f2352_60 d) (later : Nat) (le : d ≤ later) :
    check_517a249f2352_60 later := reached_later h le
example : ¬ check_517a249f2352_60 20060430 ∧ check_517a249f2352_60 20060501 := by
  unfold check_517a249f2352_60 reached
  decide

end LocalLaw.Supplement
