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

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六十五条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9698b9dfea35_65 := reached 20220501
theorem rule_9698b9dfea35_65 (d : Nat) (h : check_9698b9dfea35_65 d) (later : Nat) (le : d ≤ later) :
    check_9698b9dfea35_65 later := reached_later h le
example : ¬ check_9698b9dfea35_65 20220430 ∧ check_9698b9dfea35_65 20220501 := by
  unfold check_9698b9dfea35_65 reached
  decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十九条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf5cddcf6d71_69 := reached 20200601
theorem rule_bf5cddcf6d71_69 (d : Nat) (h : check_bf5cddcf6d71_69 d) (later : Nat) (le : d ≤ later) :
    check_bf5cddcf6d71_69 later := reached_later h le
example : ¬ check_bf5cddcf6d71_69 20200531 ∧ check_bf5cddcf6d71_69 20200601 := by
  unfold check_bf5cddcf6d71_69 reached
  decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第四十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef64308d471f_43 := reached 20210301
theorem rule_ef64308d471f_43 (d : Nat) (h : check_ef64308d471f_43 d) (later : Nat) (le : d ≤ later) :
    check_ef64308d471f_43 later := reached_later h le
example : ¬ check_ef64308d471f_43 20210228 ∧ check_ef64308d471f_43 20210301 := by
  unfold check_ef64308d471f_43 reached
  decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第三十一条（节选）　本办法自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3fa09ece13e_31 := reached 20221101
theorem rule_d3fa09ece13e_31 (d : Nat) (h : check_d3fa09ece13e_31 d) (later : Nat) (le : d ≤ later) :
    check_d3fa09ece13e_31 later := reached_later h le
example : ¬ check_d3fa09ece13e_31 20221031 ∧ check_d3fa09ece13e_31 20221101 := by
  unfold check_d3fa09ece13e_31 reached
  decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第四十四条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef072dd92fd9_44 := reached 20190101
theorem rule_ef072dd92fd9_44 (d : Nat) (h : check_ef072dd92fd9_44 d) (later : Nat) (le : d ≤ later) :
    check_ef072dd92fd9_44 later := reached_later h le
example : ¬ check_ef072dd92fd9_44 20181231 ∧ check_ef072dd92fd9_44 20190101 := by
  unfold check_ef072dd92fd9_44 reached
  decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七十七条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_797aea3f5e44_77 := reached 20220901
theorem rule_797aea3f5e44_77 (d : Nat) (h : check_797aea3f5e44_77 d) (later : Nat) (le : d ≤ later) :
    check_797aea3f5e44_77 later := reached_later h le
example : ¬ check_797aea3f5e44_77 20220831 ∧ check_797aea3f5e44_77 20220901 := by
  unfold check_797aea3f5e44_77 reached
  decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第三十二条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87282fd196db_32 := reached 20150101
theorem rule_87282fd196db_32 (d : Nat) (h : check_87282fd196db_32 d) (later : Nat) (le : d ≤ later) :
    check_87282fd196db_32 later := reached_later h le
example : ¬ check_87282fd196db_32 20141231 ∧ check_87282fd196db_32 20150101 := by
  unfold check_87282fd196db_32 reached
  decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第五十九条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5438c35b5889_59 := reached 20170801
theorem rule_5438c35b5889_59 (d : Nat) (h : check_5438c35b5889_59 d) (later : Nat) (le : d ≤ later) :
    check_5438c35b5889_59 later := reached_later h le
example : ¬ check_5438c35b5889_59 20170731 ∧ check_5438c35b5889_59 20170801 := by
  unfold check_5438c35b5889_59 reached
  decide

end LocalLaw.Supplement
