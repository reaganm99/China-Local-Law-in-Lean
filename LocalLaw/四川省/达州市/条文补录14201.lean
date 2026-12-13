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

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ff67212623f_68 (published day : Nat) := reached published day
theorem rule_3ff67212623f_68 (published d later : Nat) (h : check_3ff67212623f_68 published d) (le : d ≤ later) :
    check_3ff67212623f_68 published later := reached_later h le
example : ¬ check_3ff67212623f_68 20240229 20240228 := by
  unfold check_3ff67212623f_68 reached
  decide
example : check_3ff67212623f_68 20240229 20240229 ∧ check_3ff67212623f_68 20240229 20240301 := by
  unfold check_3ff67212623f_68 reached
  decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第四十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2db3588535e_40 := reached 20180101
theorem rule_d2db3588535e_40 (d : Nat) (h : check_d2db3588535e_40 d) (later : Nat) (le : d ≤ later) :
    check_d2db3588535e_40 later := reached_later h le
example : ¬ check_d2db3588535e_40 20171231 ∧ check_d2db3588535e_40 20180101 := by
  unfold check_d2db3588535e_40 reached
  decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第二十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0938bb995836_26 := reached 20190501
theorem rule_0938bb995836_26 (d : Nat) (h : check_0938bb995836_26 d) (later : Nat) (le : d ≤ later) :
    check_0938bb995836_26 later := reached_later h le
example : ¬ check_0938bb995836_26 20190430 ∧ check_0938bb995836_26 20190501 := by
  unfold check_0938bb995836_26 reached
  decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第六十二条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efa1d446a626_62 := reached 20190901
theorem rule_efa1d446a626_62 (d : Nat) (h : check_efa1d446a626_62 d) (later : Nat) (le : d ≤ later) :
    check_efa1d446a626_62 later := reached_later h le
example : ¬ check_efa1d446a626_62 20190831 ∧ check_efa1d446a626_62 20190901 := by
  unfold check_efa1d446a626_62 reached
  decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第三十三条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_720f7a871de1_33 := reached 20180701
theorem rule_720f7a871de1_33 (d : Nat) (h : check_720f7a871de1_33 d) (later : Nat) (le : d ≤ later) :
    check_720f7a871de1_33 later := reached_later h le
example : ¬ check_720f7a871de1_33 20180630 ∧ check_720f7a871de1_33 20180701 := by
  unfold check_720f7a871de1_33 reached
  decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第四十二条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e4ec1da35e5_42 := reached 20170701
theorem rule_2e4ec1da35e5_42 (d : Nat) (h : check_2e4ec1da35e5_42 d) (later : Nat) (le : d ≤ later) :
    check_2e4ec1da35e5_42 later := reached_later h le
example : ¬ check_2e4ec1da35e5_42 20170630 ∧ check_2e4ec1da35e5_42 20170701 := by
  unfold check_2e4ec1da35e5_42 reached
  decide

end LocalLaw.Supplement
