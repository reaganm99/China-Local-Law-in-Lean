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

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第三十四条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cea68238e033_34 := reached 20240101
theorem rule_cea68238e033_34 (d : Nat) (h : check_cea68238e033_34 d) (later : Nat) (le : d ≤ later) :
    check_cea68238e033_34 later := reached_later h le
example : ¬ check_cea68238e033_34 20231231 ∧ check_cea68238e033_34 20240101 := by
  unfold check_cea68238e033_34 reached
  decide

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第四十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86e46b5115c1_46 := reached 20240501
theorem rule_86e46b5115c1_46 (d : Nat) (h : check_86e46b5115c1_46 d) (later : Nat) (le : d ≤ later) :
    check_86e46b5115c1_46 later := reached_later h le
example : ¬ check_86e46b5115c1_46 20240430 ∧ check_86e46b5115c1_46 20240501 := by
  unfold check_86e46b5115c1_46 reached
  decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第九十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_103ab5ba880e_93 := reached 20200301
theorem rule_103ab5ba880e_93 (d : Nat) (h : check_103ab5ba880e_93 d) (later : Nat) (le : d ≤ later) :
    check_103ab5ba880e_93 later := reached_later h le
example : ¬ check_103ab5ba880e_93 20200229 ∧ check_103ab5ba880e_93 20200301 := by
  unfold check_103ab5ba880e_93 reached
  decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第四十四条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff2e9311b668_44 := reached 20210301
theorem rule_ff2e9311b668_44 (d : Nat) (h : check_ff2e9311b668_44 d) (later : Nat) (le : d ≤ later) :
    check_ff2e9311b668_44 later := reached_later h le
example : ¬ check_ff2e9311b668_44 20210228 ∧ check_ff2e9311b668_44 20210301 := by
  unfold check_ff2e9311b668_44 reached
  decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第四十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abb0fd635a27_40 := reached 20220101
theorem rule_abb0fd635a27_40 (d : Nat) (h : check_abb0fd635a27_40 d) (later : Nat) (le : d ≤ later) :
    check_abb0fd635a27_40 later := reached_later h le
example : ¬ check_abb0fd635a27_40 20211231 ∧ check_abb0fd635a27_40 20220101 := by
  unfold check_abb0fd635a27_40 reached
  decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第二十七条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be9b66173cfc_27 := reached 20220901
theorem rule_be9b66173cfc_27 (d : Nat) (h : check_be9b66173cfc_27 d) (later : Nat) (le : d ≤ later) :
    check_be9b66173cfc_27 later := reached_later h le
example : ¬ check_be9b66173cfc_27 20220831 ∧ check_be9b66173cfc_27 20220901 := by
  unfold check_be9b66173cfc_27 reached
  decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第六十一条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_979ba8366144_61 := reached 20180501
theorem rule_979ba8366144_61 (d : Nat) (h : check_979ba8366144_61 d) (later : Nat) (le : d ≤ later) :
    check_979ba8366144_61 later := reached_later h le
example : ¬ check_979ba8366144_61 20180430 ∧ check_979ba8366144_61 20180501 := by
  unfold check_979ba8366144_61 reached
  decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第四十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_886a0c835495_42 := reached 20170301
theorem rule_886a0c835495_42 (d : Nat) (h : check_886a0c835495_42 d) (later : Nat) (le : d ≤ later) :
    check_886a0c835495_42 later := reached_later h le
example : ¬ check_886a0c835495_42 20170228 ∧ check_886a0c835495_42 20170301 := by
  unfold check_886a0c835495_42 reached
  decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十九条（节选）　本条例自2018年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82a6b1e7246f_39 := reached 20180305
theorem rule_82a6b1e7246f_39 (d : Nat) (h : check_82a6b1e7246f_39 d) (later : Nat) (le : d ≤ later) :
    check_82a6b1e7246f_39 later := reached_later h le
example : ¬ check_82a6b1e7246f_39 20180304 ∧ check_82a6b1e7246f_39 20180305 := by
  unfold check_82a6b1e7246f_39 reached
  decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四十九条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_519bd1f33e7f_49 := reached 20171101
theorem rule_519bd1f33e7f_49 (d : Nat) (h : check_519bd1f33e7f_49 d) (later : Nat) (le : d ≤ later) :
    check_519bd1f33e7f_49 later := reached_later h le
example : ¬ check_519bd1f33e7f_49 20171031 ∧ check_519bd1f33e7f_49 20171101 := by
  unfold check_519bd1f33e7f_49 reached
  decide

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十九条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d9eb4f7537e_39 := reached 20200601
theorem rule_6d9eb4f7537e_39 (d : Nat) (h : check_6d9eb4f7537e_39 d) (later : Nat) (le : d ≤ later) :
    check_6d9eb4f7537e_39 later := reached_later h le
example : ¬ check_6d9eb4f7537e_39 20200531 ∧ check_6d9eb4f7537e_39 20200601 := by
  unfold check_6d9eb4f7537e_39 reached
  decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第五十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3abed9de5f4e_55 := reached 20190101
theorem rule_3abed9de5f4e_55 (d : Nat) (h : check_3abed9de5f4e_55 d) (later : Nat) (le : d ≤ later) :
    check_3abed9de5f4e_55 later := reached_later h le
example : ¬ check_3abed9de5f4e_55 20181231 ∧ check_3abed9de5f4e_55 20190101 := by
  unfold check_3abed9de5f4e_55 reached
  decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第三十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34dc7f8cd778_33 := reached 20230101
theorem rule_34dc7f8cd778_33 (d : Nat) (h : check_34dc7f8cd778_33 d) (later : Nat) (le : d ≤ later) :
    check_34dc7f8cd778_33 later := reached_later h le
example : ¬ check_34dc7f8cd778_33 20221231 ∧ check_34dc7f8cd778_33 20230101 := by
  unfold check_34dc7f8cd778_33 reached
  decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第五十一条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da58e444018b_51 := reached 20181001
theorem rule_da58e444018b_51 (d : Nat) (h : check_da58e444018b_51 d) (later : Nat) (le : d ≤ later) :
    check_da58e444018b_51 later := reached_later h le
example : ¬ check_da58e444018b_51 20180930 ∧ check_da58e444018b_51 20181001 := by
  unfold check_da58e444018b_51 reached
  decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第五十二条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cf3cf18efbb_52 := reached 20180301
theorem rule_0cf3cf18efbb_52 (d : Nat) (h : check_0cf3cf18efbb_52 d) (later : Nat) (le : d ≤ later) :
    check_0cf3cf18efbb_52 later := reached_later h le
example : ¬ check_0cf3cf18efbb_52 20180228 ∧ check_0cf3cf18efbb_52 20180301 := by
  unfold check_0cf3cf18efbb_52 reached
  decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fdb08eda5ed_29 := reached 20160701
theorem rule_9fdb08eda5ed_29 (d : Nat) (h : check_9fdb08eda5ed_29 d) (later : Nat) (le : d ≤ later) :
    check_9fdb08eda5ed_29 later := reached_later h le
example : ¬ check_9fdb08eda5ed_29 20160630 ∧ check_9fdb08eda5ed_29 20160701 := by
  unfold check_9fdb08eda5ed_29 reached
  decide

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三十六条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfc91567ae57_36 := reached 20210901
theorem rule_bfc91567ae57_36 (d : Nat) (h : check_bfc91567ae57_36 d) (later : Nat) (le : d ≤ later) :
    check_bfc91567ae57_36 later := reached_later h le
example : ¬ check_bfc91567ae57_36 20210831 ∧ check_bfc91567ae57_36 20210901 := by
  unfold check_bfc91567ae57_36 reached
  decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第二十四条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98ee892d7c26_24 := reached 20230601
theorem rule_98ee892d7c26_24 (d : Nat) (h : check_98ee892d7c26_24 d) (later : Nat) (le : d ≤ later) :
    check_98ee892d7c26_24 later := reached_later h le
example : ¬ check_98ee892d7c26_24 20230531 ∧ check_98ee892d7c26_24 20230601 := by
  unfold check_98ee892d7c26_24 reached
  decide

end LocalLaw.Supplement
