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

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第十五条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec58fb61238f_15 := reached 20221201
theorem rule_ec58fb61238f_15 (d : Nat) (h : check_ec58fb61238f_15 d) (later : Nat) (le : d ≤ later) :
    check_ec58fb61238f_15 later := reached_later h le
example : ¬ check_ec58fb61238f_15 20221130 ∧ check_ec58fb61238f_15 20221201 := by
  unfold check_ec58fb61238f_15 reached
  decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十五条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24a5bc6495e9_45 := reached 20211101
theorem rule_24a5bc6495e9_45 (d : Nat) (h : check_24a5bc6495e9_45 d) (later : Nat) (le : d ≤ later) :
    check_24a5bc6495e9_45 later := reached_later h le
example : ¬ check_24a5bc6495e9_45 20211031 ∧ check_24a5bc6495e9_45 20211101 := by
  unfold check_24a5bc6495e9_45 reached
  decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四十九条（节选）　本条例自1996年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8ba5ef856ed_49 := reached 19960901
theorem rule_e8ba5ef856ed_49 (d : Nat) (h : check_e8ba5ef856ed_49 d) (later : Nat) (le : d ≤ later) :
    check_e8ba5ef856ed_49 later := reached_later h le
example : ¬ check_e8ba5ef856ed_49 19960831 ∧ check_e8ba5ef856ed_49 19960901 := by
  unfold check_e8ba5ef856ed_49 reached
  decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第七十三条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36842c2a0965_73 := reached 20201001
theorem rule_36842c2a0965_73 (d : Nat) (h : check_36842c2a0965_73 d) (later : Nat) (le : d ≤ later) :
    check_36842c2a0965_73 later := reached_later h le
example : ¬ check_36842c2a0965_73 20200930 ∧ check_36842c2a0965_73 20201001 := by
  unfold check_36842c2a0965_73 reached
  decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第五十四条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38ca8aab94c8_54 := reached 20150701
theorem rule_38ca8aab94c8_54 (d : Nat) (h : check_38ca8aab94c8_54 d) (later : Nat) (le : d ≤ later) :
    check_38ca8aab94c8_54 later := reached_later h le
example : ¬ check_38ca8aab94c8_54 20150630 ∧ check_38ca8aab94c8_54 20150701 := by
  unfold check_38ca8aab94c8_54 reached
  decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第六十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_312269b9ddcc_60 := reached 20221001
theorem rule_312269b9ddcc_60 (d : Nat) (h : check_312269b9ddcc_60 d) (later : Nat) (le : d ≤ later) :
    check_312269b9ddcc_60 later := reached_later h le
example : ¬ check_312269b9ddcc_60 20220930 ∧ check_312269b9ddcc_60 20221001 := by
  unfold check_312269b9ddcc_60 reached
  decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第四十三条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_375558b297a5_43 := reached 20180101
theorem rule_375558b297a5_43 (d : Nat) (h : check_375558b297a5_43 d) (later : Nat) (le : d ≤ later) :
    check_375558b297a5_43 later := reached_later h le
example : ¬ check_375558b297a5_43 20171231 ∧ check_375558b297a5_43 20180101 := by
  unfold check_375558b297a5_43 reached
  decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第三十四条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03ed492b3fcc_34 := reached 20071001
theorem rule_03ed492b3fcc_34 (d : Nat) (h : check_03ed492b3fcc_34 d) (later : Nat) (le : d ≤ later) :
    check_03ed492b3fcc_34 later := reached_later h le
example : ¬ check_03ed492b3fcc_34 20070930 ∧ check_03ed492b3fcc_34 20071001 := by
  unfold check_03ed492b3fcc_34 reached
  decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十六条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc44524b33ec_96 := reached 20200601
theorem rule_fc44524b33ec_96 (d : Nat) (h : check_fc44524b33ec_96 d) (later : Nat) (le : d ≤ later) :
    check_fc44524b33ec_96 later := reached_later h le
example : ¬ check_fc44524b33ec_96 20200531 ∧ check_fc44524b33ec_96 20200601 := by
  unfold check_fc44524b33ec_96 reached
  decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第四十一条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18b619e11c8a_41 := reached 20161201
theorem rule_18b619e11c8a_41 (d : Nat) (h : check_18b619e11c8a_41 d) (later : Nat) (le : d ≤ later) :
    check_18b619e11c8a_41 later := reached_later h le
example : ¬ check_18b619e11c8a_41 20161130 ∧ check_18b619e11c8a_41 20161201 := by
  unfold check_18b619e11c8a_41 reached
  decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第六十一条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2a9deaf6849_61 := reached 20200301
theorem rule_f2a9deaf6849_61 (d : Nat) (h : check_f2a9deaf6849_61 d) (later : Nat) (le : d ≤ later) :
    check_f2a9deaf6849_61 later := reached_later h le
example : ¬ check_f2a9deaf6849_61 20200229 ∧ check_f2a9deaf6849_61 20200301 := by
  unfold check_f2a9deaf6849_61 reached
  decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第三十四条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f60178427837_34 := reached 20140701
theorem rule_f60178427837_34 (d : Nat) (h : check_f60178427837_34 d) (later : Nat) (le : d ≤ later) :
    check_f60178427837_34 later := reached_later h le
example : ¬ check_f60178427837_34 20140630 ∧ check_f60178427837_34 20140701 := by
  unfold check_f60178427837_34 reached
  decide

end LocalLaw.Supplement
