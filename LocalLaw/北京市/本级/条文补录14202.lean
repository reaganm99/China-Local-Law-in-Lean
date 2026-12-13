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

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第三十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a87a2afb3323_39 := reached 20160101
theorem rule_a87a2afb3323_39 (d : Nat) (h : check_a87a2afb3323_39 d) (later : Nat) (le : d ≤ later) :
    check_a87a2afb3323_39 later := reached_later h le
example : ¬ check_a87a2afb3323_39 20151231 ∧ check_a87a2afb3323_39 20160101 := by
  unfold check_a87a2afb3323_39 reached
  decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十七条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0073d439641f_77 := reached 20100301
theorem rule_0073d439641f_77 (d : Nat) (h : check_0073d439641f_77 d) (later : Nat) (le : d ≤ later) :
    check_0073d439641f_77 later := reached_later h le
example : ¬ check_0073d439641f_77 20100228 ∧ check_0073d439641f_77 20100301 := by
  unfold check_0073d439641f_77 reached
  decide

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十五条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5aafec255f5_45 := reached 19960101
theorem rule_e5aafec255f5_45 (d : Nat) (h : check_e5aafec255f5_45 d) (later : Nat) (le : d ≤ later) :
    check_e5aafec255f5_45 later := reached_later h le
example : ¬ check_e5aafec255f5_45 19951231 ∧ check_e5aafec255f5_45 19960101 := by
  unfold check_e5aafec255f5_45 reached
  decide

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十五条（节选）　本条例自2000年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a47361a5cba_25 := reached 20000801
theorem rule_3a47361a5cba_25 (d : Nat) (h : check_3a47361a5cba_25 d) (later : Nat) (le : d ≤ later) :
    check_3a47361a5cba_25 later := reached_later h le
example : ¬ check_3a47361a5cba_25 20000731 ∧ check_3a47361a5cba_25 20000801 := by
  unfold check_3a47361a5cba_25 reached
  decide

/- 《北京市规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98
原文节选
第五条（节选）　本规定自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c11a0c25025_5 := reached 19961001
theorem rule_6c11a0c25025_5 (d : Nat) (h : check_6c11a0c25025_5 d) (later : Nat) (le : d ≤ later) :
    check_6c11a0c25025_5 later := reached_later h le
example : ¬ check_6c11a0c25025_5 19960930 ∧ check_6c11a0c25025_5 19961001 := by
  unfold check_6c11a0c25025_5 reached
  decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十八条（节选）　本条例自2015年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74c873796ae2_78 := reached 20150501
theorem rule_74c873796ae2_78 (d : Nat) (h : check_74c873796ae2_78 d) (later : Nat) (le : d ≤ later) :
    check_74c873796ae2_78 later := reached_later h le
example : ¬ check_74c873796ae2_78 20150430 ∧ check_74c873796ae2_78 20150501 := by
  unfold check_74c873796ae2_78 reached
  decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第七十一条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80728dd05c7f_71 := reached 20091201
theorem rule_80728dd05c7f_71 (d : Nat) (h : check_80728dd05c7f_71 d) (later : Nat) (le : d ≤ later) :
    check_80728dd05c7f_71 later := reached_later h le
example : ¬ check_80728dd05c7f_71 20091130 ∧ check_80728dd05c7f_71 20091201 := by
  unfold check_80728dd05c7f_71 reached
  decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十八条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c4a53bd9021_58 := reached 20051101
theorem rule_6c4a53bd9021_58 (d : Nat) (h : check_6c4a53bd9021_58 d) (later : Nat) (le : d ≤ later) :
    check_6c4a53bd9021_58 later := reached_later h le
example : ¬ check_6c4a53bd9021_58 20051031 ∧ check_6c4a53bd9021_58 20051101 := by
  unfold check_6c4a53bd9021_58 reached
  decide

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第六十一条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5d83e6244aa_61 := reached 20190601
theorem rule_b5d83e6244aa_61 (d : Nat) (h : check_b5d83e6244aa_61 d) (later : Nat) (le : d ≤ later) :
    check_b5d83e6244aa_61 later := reached_later h le
example : ¬ check_b5d83e6244aa_61 20190531 ∧ check_b5d83e6244aa_61 20190601 := by
  unfold check_b5d83e6244aa_61 reached
  decide

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第二十六条（节选）　本条例自1995年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4db9d566f2a_26 := reached 19950601
theorem rule_a4db9d566f2a_26 (d : Nat) (h : check_a4db9d566f2a_26 d) (later : Nat) (le : d ≤ later) :
    check_a4db9d566f2a_26 later := reached_later h le
example : ¬ check_a4db9d566f2a_26 19950531 ∧ check_a4db9d566f2a_26 19950601 := by
  unfold check_a4db9d566f2a_26 reached
  decide

end LocalLaw.Supplement
