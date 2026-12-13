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

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6a7b4277352_67 (published day : Nat) := reached published day
theorem rule_b6a7b4277352_67 (published d later : Nat) (h : check_b6a7b4277352_67 published d) (le : d ≤ later) :
    check_b6a7b4277352_67 published later := reached_later h le
example : ¬ check_b6a7b4277352_67 20240229 20240228 := by
  unfold check_b6a7b4277352_67 reached
  decide
example : check_b6a7b4277352_67 20240229 20240229 ∧ check_b6a7b4277352_67 20240229 20240301 := by
  unfold check_b6a7b4277352_67 reached
  decide

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第五十一条（节选）　本条例自2020年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2161f2e7789_51 := reached 20200701
theorem rule_d2161f2e7789_51 (d : Nat) (h : check_d2161f2e7789_51 d) (later : Nat) (le : d ≤ later) :
    check_d2161f2e7789_51 later := reached_later h le
example : ¬ check_d2161f2e7789_51 20200630 ∧ check_d2161f2e7789_51 20200701 := by
  unfold check_d2161f2e7789_51 reached
  decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第八十五条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_832ca0ef4d41_85 := reached 20170601
theorem rule_832ca0ef4d41_85 (d : Nat) (h : check_832ca0ef4d41_85 d) (later : Nat) (le : d ≤ later) :
    check_832ca0ef4d41_85 later := reached_later h le
example : ¬ check_832ca0ef4d41_85 20170531 ∧ check_832ca0ef4d41_85 20170601 := by
  unfold check_832ca0ef4d41_85 reached
  decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第四十二条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c74753939a5b_42 := reached 20250601
theorem rule_c74753939a5b_42 (d : Nat) (h : check_c74753939a5b_42 d) (later : Nat) (le : d ≤ later) :
    check_c74753939a5b_42 later := reached_later h le
example : ¬ check_c74753939a5b_42 20250531 ∧ check_c74753939a5b_42 20250601 := by
  unfold check_c74753939a5b_42 reached
  decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第七十三条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d442be7e0010_73 := reached 20200201
theorem rule_d442be7e0010_73 (d : Nat) (h : check_d442be7e0010_73 d) (later : Nat) (le : d ≤ later) :
    check_d442be7e0010_73 later := reached_later h le
example : ¬ check_d442be7e0010_73 20200131 ∧ check_d442be7e0010_73 20200201 := by
  unfold check_d442be7e0010_73 reached
  decide

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第二十三条（节选）　本规定自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3f127b8f70e_23 := reached 20191001
theorem rule_d3f127b8f70e_23 (d : Nat) (h : check_d3f127b8f70e_23 d) (later : Nat) (le : d ≤ later) :
    check_d3f127b8f70e_23 later := reached_later h le
example : ¬ check_d3f127b8f70e_23 20190930 ∧ check_d3f127b8f70e_23 20191001 := by
  unfold check_d3f127b8f70e_23 reached
  decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第五十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2d790909ac1_51 := reached 20210101
theorem rule_f2d790909ac1_51 (d : Nat) (h : check_f2d790909ac1_51 d) (later : Nat) (le : d ≤ later) :
    check_f2d790909ac1_51 later := reached_later h le
example : ¬ check_f2d790909ac1_51 20201231 ∧ check_f2d790909ac1_51 20210101 := by
  unfold check_f2d790909ac1_51 reached
  decide

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第三十一条（节选）　本办法自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02a3183be6c9_31 := reached 20180101
theorem rule_02a3183be6c9_31 (d : Nat) (h : check_02a3183be6c9_31 d) (later : Nat) (le : d ≤ later) :
    check_02a3183be6c9_31 later := reached_later h le
example : ¬ check_02a3183be6c9_31 20171231 ∧ check_02a3183be6c9_31 20180101 := by
  unfold check_02a3183be6c9_31 reached
  decide

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第三十三条（节选）　本规定自2018年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80641606b31d_33 := reached 20180101
theorem rule_80641606b31d_33 (d : Nat) (h : check_80641606b31d_33 d) (later : Nat) (le : d ≤ later) :
    check_80641606b31d_33 later := reached_later h le
example : ¬ check_80641606b31d_33 20171231 ∧ check_80641606b31d_33 20180101 := by
  unfold check_80641606b31d_33 reached
  decide

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第四十条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c4083e6d74_40 := reached 20190501
theorem rule_95c4083e6d74_40 (d : Nat) (h : check_95c4083e6d74_40 d) (later : Nat) (le : d ≤ later) :
    check_95c4083e6d74_40 later := reached_later h le
example : ¬ check_95c4083e6d74_40 20190430 ∧ check_95c4083e6d74_40 20190501 := by
  unfold check_95c4083e6d74_40 reached
  decide

end LocalLaw.Supplement
