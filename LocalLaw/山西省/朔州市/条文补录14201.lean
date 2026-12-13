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

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75b84e53d7f9_47 (published day : Nat) := reached published day
theorem rule_75b84e53d7f9_47 (published d later : Nat) (h : check_75b84e53d7f9_47 published d) (le : d ≤ later) :
    check_75b84e53d7f9_47 published later := reached_later h le
example : ¬ check_75b84e53d7f9_47 20240229 20240228 := by
  unfold check_75b84e53d7f9_47 reached
  decide
example : check_75b84e53d7f9_47 20240229 20240229 ∧ check_75b84e53d7f9_47 20240229 20240301 := by
  unfold check_75b84e53d7f9_47 reached
  decide

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dfd6f3d15ff_79 (published day : Nat) := reached published day
theorem rule_6dfd6f3d15ff_79 (published d later : Nat) (h : check_6dfd6f3d15ff_79 published d) (le : d ≤ later) :
    check_6dfd6f3d15ff_79 published later := reached_later h le
example : ¬ check_6dfd6f3d15ff_79 20240229 20240228 := by
  unfold check_6dfd6f3d15ff_79 reached
  decide
example : check_6dfd6f3d15ff_79 20240229 20240229 ∧ check_6dfd6f3d15ff_79 20240229 20240301 := by
  unfold check_6dfd6f3d15ff_79 reached
  decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第五十五条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_764cad82d8c7_55 := reached 20210501
theorem rule_764cad82d8c7_55 (d : Nat) (h : check_764cad82d8c7_55 d) (later : Nat) (le : d ≤ later) :
    check_764cad82d8c7_55 later := reached_later h le
example : ¬ check_764cad82d8c7_55 20210430 ∧ check_764cad82d8c7_55 20210501 := by
  unfold check_764cad82d8c7_55 reached
  decide

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十八条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32cec86be6e9_28 := reached 20220501
theorem rule_32cec86be6e9_28 (d : Nat) (h : check_32cec86be6e9_28 d) (later : Nat) (le : d ≤ later) :
    check_32cec86be6e9_28 later := reached_later h le
example : ¬ check_32cec86be6e9_28 20220430 ∧ check_32cec86be6e9_28 20220501 := by
  unfold check_32cec86be6e9_28 reached
  decide

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三十五条（节选）　本条例自2021年12月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed87aab0dcb2_35 := reached 20211220
theorem rule_ed87aab0dcb2_35 (d : Nat) (h : check_ed87aab0dcb2_35 d) (later : Nat) (le : d ≤ later) :
    check_ed87aab0dcb2_35 later := reached_later h le
example : ¬ check_ed87aab0dcb2_35 20211219 ∧ check_ed87aab0dcb2_35 20211220 := by
  unfold check_ed87aab0dcb2_35 reached
  decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第七十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c616770fb9e7_75 (published day : Nat) := reached published day
theorem rule_c616770fb9e7_75 (published d later : Nat) (h : check_c616770fb9e7_75 published d) (le : d ≤ later) :
    check_c616770fb9e7_75 published later := reached_later h le
example : ¬ check_c616770fb9e7_75 20240229 20240228 := by
  unfold check_c616770fb9e7_75 reached
  decide
example : check_c616770fb9e7_75 20240229 20240229 ∧ check_c616770fb9e7_75 20240229 20240301 := by
  unfold check_c616770fb9e7_75 reached
  decide

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3dfb5f6dd55_27 := reached 20190501
theorem rule_f3dfb5f6dd55_27 (d : Nat) (h : check_f3dfb5f6dd55_27 d) (later : Nat) (le : d ≤ later) :
    check_f3dfb5f6dd55_27 later := reached_later h le
example : ¬ check_f3dfb5f6dd55_27 20190430 ∧ check_f3dfb5f6dd55_27 20190501 := by
  unfold check_f3dfb5f6dd55_27 reached
  decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第三十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6584c37034c1_34 := reached 20210501
theorem rule_6584c37034c1_34 (d : Nat) (h : check_6584c37034c1_34 d) (later : Nat) (le : d ≤ later) :
    check_6584c37034c1_34 later := reached_later h le
example : ¬ check_6584c37034c1_34 20210430 ∧ check_6584c37034c1_34 20210501 := by
  unfold check_6584c37034c1_34 reached
  decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第五十二条（节选）　本条例自2023年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adbd0f335c7d_52 := reached 20230501
theorem rule_adbd0f335c7d_52 (d : Nat) (h : check_adbd0f335c7d_52 d) (later : Nat) (le : d ≤ later) :
    check_adbd0f335c7d_52 later := reached_later h le
example : ¬ check_adbd0f335c7d_52 20230430 ∧ check_adbd0f335c7d_52 20230501 := by
  unfold check_adbd0f335c7d_52 reached
  decide

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第三十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0fcf0415bfe_32 := reached 20220501
theorem rule_e0fcf0415bfe_32 (d : Nat) (h : check_e0fcf0415bfe_32 d) (later : Nat) (le : d ≤ later) :
    check_e0fcf0415bfe_32 later := reached_later h le
example : ¬ check_e0fcf0415bfe_32 20220430 ∧ check_e0fcf0415bfe_32 20220501 := by
  unfold check_e0fcf0415bfe_32 reached
  decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十九条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06ea2ab4fc2d_39 := reached 20220501
theorem rule_06ea2ab4fc2d_39 (d : Nat) (h : check_06ea2ab4fc2d_39 d) (later : Nat) (le : d ≤ later) :
    check_06ea2ab4fc2d_39 later := reached_later h le
example : ¬ check_06ea2ab4fc2d_39 20220430 ∧ check_06ea2ab4fc2d_39 20220501 := by
  unfold check_06ea2ab4fc2d_39 reached
  decide

end LocalLaw.Supplement
