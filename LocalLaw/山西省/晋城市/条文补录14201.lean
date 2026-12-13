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

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第四十八条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efc1c5e5ae5d_48 := reached 20181001
theorem rule_efc1c5e5ae5d_48 (d : Nat) (h : check_efc1c5e5ae5d_48 d) (later : Nat) (le : d ≤ later) :
    check_efc1c5e5ae5d_48 later := reached_later h le
example : ¬ check_efc1c5e5ae5d_48 20180930 ∧ check_efc1c5e5ae5d_48 20181001 := by
  unfold check_efc1c5e5ae5d_48 reached
  decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第八十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4984693d1e8_81 (published day : Nat) := reached published day
theorem rule_a4984693d1e8_81 (published d later : Nat) (h : check_a4984693d1e8_81 published d) (le : d ≤ later) :
    check_a4984693d1e8_81 published later := reached_later h le
example : ¬ check_a4984693d1e8_81 20240229 20240228 := by
  unfold check_a4984693d1e8_81 reached
  decide
example : check_a4984693d1e8_81 20240229 20240229 ∧ check_a4984693d1e8_81 20240229 20240301 := by
  unfold check_a4984693d1e8_81 reached
  decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第四十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a6dbf91c731_40 := reached 20190101
theorem rule_4a6dbf91c731_40 (d : Nat) (h : check_4a6dbf91c731_40 d) (later : Nat) (le : d ≤ later) :
    check_4a6dbf91c731_40 later := reached_later h le
example : ¬ check_4a6dbf91c731_40 20181231 ∧ check_4a6dbf91c731_40 20190101 := by
  unfold check_4a6dbf91c731_40 reached
  decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第二十六条（节选）　本条例自2023年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9391715c42a3_26 := reached 20230501
theorem rule_9391715c42a3_26 (d : Nat) (h : check_9391715c42a3_26 d) (later : Nat) (le : d ≤ later) :
    check_9391715c42a3_26 later := reached_later h le
example : ¬ check_9391715c42a3_26 20230430 ∧ check_9391715c42a3_26 20230501 := by
  unfold check_9391715c42a3_26 reached
  decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第四十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75f9b2eea2da_46 := reached 20230101
theorem rule_75f9b2eea2da_46 (d : Nat) (h : check_75f9b2eea2da_46 d) (later : Nat) (le : d ≤ later) :
    check_75f9b2eea2da_46 later := reached_later h le
example : ¬ check_75f9b2eea2da_46 20221231 ∧ check_75f9b2eea2da_46 20230101 := by
  unfold check_75f9b2eea2da_46 reached
  decide

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第五十三条（节选）　本条例自2021年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_597826c4111f_53 := reached 20211001
theorem rule_597826c4111f_53 (d : Nat) (h : check_597826c4111f_53 d) (later : Nat) (le : d ≤ later) :
    check_597826c4111f_53 later := reached_later h le
example : ¬ check_597826c4111f_53 20210930 ∧ check_597826c4111f_53 20211001 := by
  unfold check_597826c4111f_53 reached
  decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第六十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1de956f4ed7_62 := reached 20230501
theorem rule_c1de956f4ed7_62 (d : Nat) (h : check_c1de956f4ed7_62 d) (later : Nat) (le : d ≤ later) :
    check_c1de956f4ed7_62 later := reached_later h le
example : ¬ check_c1de956f4ed7_62 20230430 ∧ check_c1de956f4ed7_62 20230501 := by
  unfold check_c1de956f4ed7_62 reached
  decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十九条（节选）　本条例自2021年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9da8cd4ec11_59 := reached 20211001
theorem rule_f9da8cd4ec11_59 (d : Nat) (h : check_f9da8cd4ec11_59 d) (later : Nat) (le : d ≤ later) :
    check_f9da8cd4ec11_59 later := reached_later h le
example : ¬ check_f9da8cd4ec11_59 20210930 ∧ check_f9da8cd4ec11_59 20211001 := by
  unfold check_f9da8cd4ec11_59 reached
  decide

end LocalLaw.Supplement
