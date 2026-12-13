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

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第三十二条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_314279e63fed_32 := reached 20170501
theorem rule_314279e63fed_32 (d : Nat) (h : check_314279e63fed_32 d) (later : Nat) (le : d ≤ later) :
    check_314279e63fed_32 later := reached_later h le
example : ¬ check_314279e63fed_32 20170430 ∧ check_314279e63fed_32 20170501 := by
  unfold check_314279e63fed_32 reached
  decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第三十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_816d71ce1a18_32 := reached 20200501
theorem rule_816d71ce1a18_32 (d : Nat) (h : check_816d71ce1a18_32 d) (later : Nat) (le : d ≤ later) :
    check_816d71ce1a18_32 later := reached_later h le
example : ¬ check_816d71ce1a18_32 20200430 ∧ check_816d71ce1a18_32 20200501 := by
  unfold check_816d71ce1a18_32 reached
  decide

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第六十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fdd23174186_60 := reached 20220501
theorem rule_9fdd23174186_60 (d : Nat) (h : check_9fdd23174186_60 d) (later : Nat) (le : d ≤ later) :
    check_9fdd23174186_60 later := reached_later h le
example : ¬ check_9fdd23174186_60 20220430 ∧ check_9fdd23174186_60 20220501 := by
  unfold check_9fdd23174186_60 reached
  decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第四十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a374cbff06e_44 := reached 20200101
theorem rule_7a374cbff06e_44 (d : Nat) (h : check_7a374cbff06e_44 d) (later : Nat) (le : d ≤ later) :
    check_7a374cbff06e_44 later := reached_later h le
example : ¬ check_7a374cbff06e_44 20191231 ∧ check_7a374cbff06e_44 20200101 := by
  unfold check_7a374cbff06e_44 reached
  decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第三十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca0e308ea003_35 := reached 20221001
theorem rule_ca0e308ea003_35 (d : Nat) (h : check_ca0e308ea003_35 d) (later : Nat) (le : d ≤ later) :
    check_ca0e308ea003_35 later := reached_later h le
example : ¬ check_ca0e308ea003_35 20220930 ∧ check_ca0e308ea003_35 20221001 := by
  unfold check_ca0e308ea003_35 reached
  decide

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第四十一条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bf8addc7eae_41 := reached 20210501
theorem rule_4bf8addc7eae_41 (d : Nat) (h : check_4bf8addc7eae_41 d) (later : Nat) (le : d ≤ later) :
    check_4bf8addc7eae_41 later := reached_later h le
example : ¬ check_4bf8addc7eae_41 20210430 ∧ check_4bf8addc7eae_41 20210501 := by
  unfold check_4bf8addc7eae_41 reached
  decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第四十条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65c545c4f346_40 := reached 20230601
theorem rule_65c545c4f346_40 (d : Nat) (h : check_65c545c4f346_40 d) (later : Nat) (le : d ≤ later) :
    check_65c545c4f346_40 later := reached_later h le
example : ¬ check_65c545c4f346_40 20230531 ∧ check_65c545c4f346_40 20230601 := by
  unfold check_65c545c4f346_40 reached
  decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第三十六条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d0b2a2ed124_36 := reached 20190701
theorem rule_0d0b2a2ed124_36 (d : Nat) (h : check_0d0b2a2ed124_36 d) (later : Nat) (le : d ≤ later) :
    check_0d0b2a2ed124_36 later := reached_later h le
example : ¬ check_0d0b2a2ed124_36 20190630 ∧ check_0d0b2a2ed124_36 20190701 := by
  unfold check_0d0b2a2ed124_36 reached
  decide

end LocalLaw.Supplement
