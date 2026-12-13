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

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十九条（节选）　本条例由１９９７年７月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c19d20ccd193_29 := reached 19970701
theorem rule_c19d20ccd193_29 (d : Nat) (h : check_c19d20ccd193_29 d) (later : Nat) (le : d ≤ later) :
    check_c19d20ccd193_29 later := reached_later h le
example : ¬ check_c19d20ccd193_29 19970630 ∧ check_c19d20ccd193_29 19970701 := by
  unfold check_c19d20ccd193_29 reached
  decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第五十条（节选）　本条例自2021年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c05df9149d2_50 := reached 20210101
theorem rule_1c05df9149d2_50 (d : Nat) (h : check_1c05df9149d2_50 d) (later : Nat) (le : d ≤ later) :
    check_1c05df9149d2_50 later := reached_later h le
example : ¬ check_1c05df9149d2_50 20201231 ∧ check_1c05df9149d2_50 20210101 := by
  unfold check_1c05df9149d2_50 reached
  decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第四十二条（节选）　本条例自１９９９年７月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_847340ced319_42 := reached 19990701
theorem rule_847340ced319_42 (d : Nat) (h : check_847340ced319_42 d) (later : Nat) (le : d ≤ later) :
    check_847340ced319_42 later := reached_later h le
example : ¬ check_847340ced319_42 19990630 ∧ check_847340ced319_42 19990701 := by
  unfold check_847340ced319_42 reached
  decide

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第二十条（节选）　本条例自２０００年７月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5381e953ac77_20 := reached 20000701
theorem rule_5381e953ac77_20 (d : Nat) (h : check_5381e953ac77_20 d) (later : Nat) (le : d ≤ later) :
    check_5381e953ac77_20 later := reached_later h le
example : ¬ check_5381e953ac77_20 20000630 ∧ check_5381e953ac77_20 20000701 := by
  unfold check_5381e953ac77_20 reached
  decide

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十九条（节选）　本办法自１９９１年８月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_caba268d0afc_29 := reached 19910801
theorem rule_caba268d0afc_29 (d : Nat) (h : check_caba268d0afc_29 d) (later : Nat) (le : d ≤ later) :
    check_caba268d0afc_29 later := reached_later h le
example : ¬ check_caba268d0afc_29 19910731 ∧ check_caba268d0afc_29 19910801 := by
  unfold check_caba268d0afc_29 reached
  decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第三十二条（节选）　本办法自２００３年８月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e0b5c96dda3_32 := reached 20030801
theorem rule_7e0b5c96dda3_32 (d : Nat) (h : check_7e0b5c96dda3_32 d) (later : Nat) (le : d ≤ later) :
    check_7e0b5c96dda3_32 later := reached_later h le
example : ¬ check_7e0b5c96dda3_32 20030731 ∧ check_7e0b5c96dda3_32 20030801 := by
  unfold check_7e0b5c96dda3_32 reached
  decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十五条（节选）　本条例自１９９８年１１月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ec45ceee83f_65 := reached 19981101
theorem rule_0ec45ceee83f_65 (d : Nat) (h : check_0ec45ceee83f_65 d) (later : Nat) (le : d ≤ later) :
    check_0ec45ceee83f_65 later := reached_later h le
example : ¬ check_0ec45ceee83f_65 19981031 ∧ check_0ec45ceee83f_65 19981101 := by
  unfold check_0ec45ceee83f_65 reached
  decide

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第五十三条（节选）　本条例2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee201675896d_53 := reached 20160101
theorem rule_ee201675896d_53 (d : Nat) (h : check_ee201675896d_53 d) (later : Nat) (le : d ≤ later) :
    check_ee201675896d_53 later := reached_later h le
example : ¬ check_ee201675896d_53 20151231 ∧ check_ee201675896d_53 20160101 := by
  unfold check_ee201675896d_53 reached
  decide

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第五十七条（节选）　本条例自2024年12月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a7488f3677f_57 := reached 20241201
theorem rule_7a7488f3677f_57 (d : Nat) (h : check_7a7488f3677f_57 d) (later : Nat) (le : d ≤ later) :
    check_7a7488f3677f_57 later := reached_later h le
example : ¬ check_7a7488f3677f_57 20241130 ∧ check_7a7488f3677f_57 20241201 := by
  unfold check_7a7488f3677f_57 reached
  decide

end LocalLaw.Supplement
