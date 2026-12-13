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

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa197034e485_68 (published day : Nat) := reached published day
theorem rule_fa197034e485_68 (published d later : Nat) (h : check_fa197034e485_68 published d) (le : d ≤ later) :
    check_fa197034e485_68 published later := reached_later h le
example : ¬ check_fa197034e485_68 20240229 20240228 := by
  unfold check_fa197034e485_68 reached
  decide
example : check_fa197034e485_68 20240229 20240229 ∧ check_fa197034e485_68 20240229 20240301 := by
  unfold check_fa197034e485_68 reached
  decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十九条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe8bfe3d2452_59 := reached 20211101
theorem rule_fe8bfe3d2452_59 (d : Nat) (h : check_fe8bfe3d2452_59 d) (later : Nat) (le : d ≤ later) :
    check_fe8bfe3d2452_59 later := reached_later h le
example : ¬ check_fe8bfe3d2452_59 20211031 ∧ check_fe8bfe3d2452_59 20211101 := by
  unfold check_fe8bfe3d2452_59 reached
  decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第四十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d66391822e46_40 := reached 20150101
theorem rule_d66391822e46_40 (d : Nat) (h : check_d66391822e46_40 d) (later : Nat) (le : d ≤ later) :
    check_d66391822e46_40 later := reached_later h le
example : ¬ check_d66391822e46_40 20141231 ∧ check_d66391822e46_40 20150101 := by
  unfold check_d66391822e46_40 reached
  decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第五十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83ad3ddb4c04_52 := reached 20200301
theorem rule_83ad3ddb4c04_52 (d : Nat) (h : check_83ad3ddb4c04_52 d) (later : Nat) (le : d ≤ later) :
    check_83ad3ddb4c04_52 later := reached_later h le
example : ¬ check_83ad3ddb4c04_52 20200229 ∧ check_83ad3ddb4c04_52 20200301 := by
  unfold check_83ad3ddb4c04_52 reached
  decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文节选
第二十二条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_972744e0dccb_22 := reached 20061201
theorem rule_972744e0dccb_22 (d : Nat) (h : check_972744e0dccb_22 d) (later : Nat) (le : d ≤ later) :
    check_972744e0dccb_22 later := reached_later h le
example : ¬ check_972744e0dccb_22 20061130 ∧ check_972744e0dccb_22 20061201 := by
  unfold check_972744e0dccb_22 reached
  decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f6c88a4c174_41 (published day : Nat) := reached published day
theorem rule_2f6c88a4c174_41 (published d later : Nat) (h : check_2f6c88a4c174_41 published d) (le : d ≤ later) :
    check_2f6c88a4c174_41 published later := reached_later h le
example : ¬ check_2f6c88a4c174_41 20240229 20240228 := by
  unfold check_2f6c88a4c174_41 reached
  decide
example : check_2f6c88a4c174_41 20240229 20240229 ∧ check_2f6c88a4c174_41 20240229 20240301 := by
  unfold check_2f6c88a4c174_41 reached
  decide

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第五十一条（节选）　本办法自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cde4d7109e23_51 := reached 20181101
theorem rule_cde4d7109e23_51 (d : Nat) (h : check_cde4d7109e23_51 d) (later : Nat) (le : d ≤ later) :
    check_cde4d7109e23_51 later := reached_later h le
example : ¬ check_cde4d7109e23_51 20181031 ∧ check_cde4d7109e23_51 20181101 := by
  unfold check_cde4d7109e23_51 reached
  decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_630fae7820ff_34 (published day : Nat) := reached published day
theorem rule_630fae7820ff_34 (published d later : Nat) (h : check_630fae7820ff_34 published d) (le : d ≤ later) :
    check_630fae7820ff_34 published later := reached_later h le
example : ¬ check_630fae7820ff_34 20240229 20240228 := by
  unfold check_630fae7820ff_34 reached
  decide
example : check_630fae7820ff_34 20240229 20240229 ∧ check_630fae7820ff_34 20240229 20240301 := by
  unfold check_630fae7820ff_34 reached
  decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第三十二条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93b9635b56c0_32 := reached 20160501
theorem rule_93b9635b56c0_32 (d : Nat) (h : check_93b9635b56c0_32 d) (later : Nat) (le : d ≤ later) :
    check_93b9635b56c0_32 later := reached_later h le
example : ¬ check_93b9635b56c0_32 20160430 ∧ check_93b9635b56c0_32 20160501 := by
  unfold check_93b9635b56c0_32 reached
  decide

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_059695ed251c_45 := reached 20180101
theorem rule_059695ed251c_45 (d : Nat) (h : check_059695ed251c_45 d) (later : Nat) (le : d ≤ later) :
    check_059695ed251c_45 later := reached_later h le
example : ¬ check_059695ed251c_45 20171231 ∧ check_059695ed251c_45 20180101 := by
  unfold check_059695ed251c_45 reached
  decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65f63c8970f6_28 (published day : Nat) := reached published day
theorem rule_65f63c8970f6_28 (published d later : Nat) (h : check_65f63c8970f6_28 published d) (le : d ≤ later) :
    check_65f63c8970f6_28 published later := reached_later h le
example : ¬ check_65f63c8970f6_28 20240229 20240228 := by
  unfold check_65f63c8970f6_28 reached
  decide
example : check_65f63c8970f6_28 20240229 20240229 ∧ check_65f63c8970f6_28 20240229 20240301 := by
  unfold check_65f63c8970f6_28 reached
  decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第五十一条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_846e66bfed8a_51 := reached 20210901
theorem rule_846e66bfed8a_51 (d : Nat) (h : check_846e66bfed8a_51 d) (later : Nat) (le : d ≤ later) :
    check_846e66bfed8a_51 later := reached_later h le
example : ¬ check_846e66bfed8a_51 20210831 ∧ check_846e66bfed8a_51 20210901 := by
  unfold check_846e66bfed8a_51 reached
  decide

end LocalLaw.Supplement
