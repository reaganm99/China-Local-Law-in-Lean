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

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第七十四条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66e50e816a9c_74 := reached 20160501
theorem rule_66e50e816a9c_74 (d : Nat) (h : check_66e50e816a9c_74 d) (later : Nat) (le : d ≤ later) :
    check_66e50e816a9c_74 later := reached_later h le
example : ¬ check_66e50e816a9c_74 20160430 ∧ check_66e50e816a9c_74 20160501 := by
  unfold check_66e50e816a9c_74 reached
  decide

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第二十三条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9fef56c45ff_23 := reached 20210201
theorem rule_d9fef56c45ff_23 (d : Nat) (h : check_d9fef56c45ff_23 d) (later : Nat) (le : d ≤ later) :
    check_d9fef56c45ff_23 later := reached_later h le
example : ¬ check_d9fef56c45ff_23 20210131 ∧ check_d9fef56c45ff_23 20210201 := by
  unfold check_d9fef56c45ff_23 reached
  decide

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第二十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ca2e7861668_22 := reached 20200101
theorem rule_4ca2e7861668_22 (d : Nat) (h : check_4ca2e7861668_22 d) (later : Nat) (le : d ≤ later) :
    check_4ca2e7861668_22 later := reached_later h le
example : ¬ check_4ca2e7861668_22 20191231 ∧ check_4ca2e7861668_22 20200101 := by
  unfold check_4ca2e7861668_22 reached
  decide

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第二十条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a29ee4c416a5_20 := reached 20180301
theorem rule_a29ee4c416a5_20 (d : Nat) (h : check_a29ee4c416a5_20 d) (later : Nat) (le : d ≤ later) :
    check_a29ee4c416a5_20 later := reached_later h le
example : ¬ check_a29ee4c416a5_20 20180228 ∧ check_a29ee4c416a5_20 20180301 := by
  unfold check_a29ee4c416a5_20 reached
  decide

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第二十条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83f7e081f7a3_20 := reached 20190901
theorem rule_83f7e081f7a3_20 (d : Nat) (h : check_83f7e081f7a3_20 d) (later : Nat) (le : d ≤ later) :
    check_83f7e081f7a3_20 later := reached_later h le
example : ¬ check_83f7e081f7a3_20 20190831 ∧ check_83f7e081f7a3_20 20190901 := by
  unfold check_83f7e081f7a3_20 reached
  decide

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第二十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_305e53522c2a_21 := reached 20180301
theorem rule_305e53522c2a_21 (d : Nat) (h : check_305e53522c2a_21 d) (later : Nat) (le : d ≤ later) :
    check_305e53522c2a_21 later := reached_later h le
example : ¬ check_305e53522c2a_21 20180228 ∧ check_305e53522c2a_21 20180301 := by
  unfold check_305e53522c2a_21 reached
  decide

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第十五条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca5b42bc3595_15 := reached 20220801
theorem rule_ca5b42bc3595_15 (d : Nat) (h : check_ca5b42bc3595_15 d) (later : Nat) (le : d ≤ later) :
    check_ca5b42bc3595_15 later := reached_later h le
example : ¬ check_ca5b42bc3595_15 20220731 ∧ check_ca5b42bc3595_15 20220801 := by
  unfold check_ca5b42bc3595_15 reached
  decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第二十三条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffa451c7b02c_23 := reached 20191001
theorem rule_ffa451c7b02c_23 (d : Nat) (h : check_ffa451c7b02c_23 d) (later : Nat) (le : d ≤ later) :
    check_ffa451c7b02c_23 later := reached_later h le
example : ¬ check_ffa451c7b02c_23 20190930 ∧ check_ffa451c7b02c_23 20191001 := by
  unfold check_ffa451c7b02c_23 reached
  decide

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第二十一条（节选）　本条例自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8141e4b42705_21 := reached 20250201
theorem rule_8141e4b42705_21 (d : Nat) (h : check_8141e4b42705_21 d) (later : Nat) (le : d ≤ later) :
    check_8141e4b42705_21 later := reached_later h le
example : ¬ check_8141e4b42705_21 20250131 ∧ check_8141e4b42705_21 20250201 := by
  unfold check_8141e4b42705_21 reached
  decide

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第二十一条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_393c663015b8_21 := reached 20200501
theorem rule_393c663015b8_21 (d : Nat) (h : check_393c663015b8_21 d) (later : Nat) (le : d ≤ later) :
    check_393c663015b8_21 later := reached_later h le
example : ¬ check_393c663015b8_21 20200430 ∧ check_393c663015b8_21 20200501 := by
  unfold check_393c663015b8_21 reached
  decide

end LocalLaw.Supplement
