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

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第六十二条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d630eb2dfddc_62 := reached 20220301
theorem rule_d630eb2dfddc_62 (d : Nat) (h : check_d630eb2dfddc_62 d) (later : Nat) (le : d ≤ later) :
    check_d630eb2dfddc_62 later := reached_later h le
example : ¬ check_d630eb2dfddc_62 20220228 ∧ check_d630eb2dfddc_62 20220301 := by
  unfold check_d630eb2dfddc_62 reached
  decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第七十一条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f757487f8e1_71 := reached 20141101
theorem rule_7f757487f8e1_71 (d : Nat) (h : check_7f757487f8e1_71 d) (later : Nat) (le : d ≤ later) :
    check_7f757487f8e1_71 later := reached_later h le
example : ¬ check_7f757487f8e1_71 20141031 ∧ check_7f757487f8e1_71 20141101 := by
  unfold check_7f757487f8e1_71 reached
  decide

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第十八条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a84a58ef79c_18 := reached 20010101
theorem rule_3a84a58ef79c_18 (d : Nat) (h : check_3a84a58ef79c_18 d) (later : Nat) (le : d ≤ later) :
    check_3a84a58ef79c_18 later := reached_later h le
example : ¬ check_3a84a58ef79c_18 20001231 ∧ check_3a84a58ef79c_18 20010101 := by
  unfold check_3a84a58ef79c_18 reached
  decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十九条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_093e81c0475a_99 := reached 20121001
theorem rule_093e81c0475a_99 (d : Nat) (h : check_093e81c0475a_99 d) (later : Nat) (le : d ≤ later) :
    check_093e81c0475a_99 later := reached_later h le
example : ¬ check_093e81c0475a_99 20120930 ∧ check_093e81c0475a_99 20121001 := by
  unfold check_093e81c0475a_99 reached
  decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四十五条（节选）　本办法自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc0456dfb0b0_45 := reached 20241001
theorem rule_dc0456dfb0b0_45 (d : Nat) (h : check_dc0456dfb0b0_45 d) (later : Nat) (le : d ≤ later) :
    check_dc0456dfb0b0_45 later := reached_later h le
example : ¬ check_dc0456dfb0b0_45 20240930 ∧ check_dc0456dfb0b0_45 20241001 := by
  unfold check_dc0456dfb0b0_45 reached
  decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第四十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52985f94780a_43 := reached 20100101
theorem rule_52985f94780a_43 (d : Nat) (h : check_52985f94780a_43 d) (later : Nat) (le : d ≤ later) :
    check_52985f94780a_43 later := reached_later h le
example : ¬ check_52985f94780a_43 20091231 ∧ check_52985f94780a_43 20100101 := by
  unfold check_52985f94780a_43 reached
  decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第二十一条（节选）　本条例自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ec2ddb23cfc_21 := reached 20190201
theorem rule_2ec2ddb23cfc_21 (d : Nat) (h : check_2ec2ddb23cfc_21 d) (later : Nat) (le : d ≤ later) :
    check_2ec2ddb23cfc_21 later := reached_later h le
example : ¬ check_2ec2ddb23cfc_21 20190131 ∧ check_2ec2ddb23cfc_21 20190201 := by
  unfold check_2ec2ddb23cfc_21 reached
  decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第六十条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed1e06f43f4a_60 := reached 20130301
theorem rule_ed1e06f43f4a_60 (d : Nat) (h : check_ed1e06f43f4a_60 d) (later : Nat) (le : d ≤ later) :
    check_ed1e06f43f4a_60 later := reached_later h le
example : ¬ check_ed1e06f43f4a_60 20130228 ∧ check_ed1e06f43f4a_60 20130301 := by
  unfold check_ed1e06f43f4a_60 reached
  decide

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第四十四条（节选）　本条例自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57f5748c07d4_44 := reached 19980901
theorem rule_57f5748c07d4_44 (d : Nat) (h : check_57f5748c07d4_44 d) (later : Nat) (le : d ≤ later) :
    check_57f5748c07d4_44 later := reached_later h le
example : ¬ check_57f5748c07d4_44 19980831 ∧ check_57f5748c07d4_44 19980901 := by
  unfold check_57f5748c07d4_44 reached
  decide

end LocalLaw.Supplement
