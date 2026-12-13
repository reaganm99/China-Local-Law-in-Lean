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

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第十四条（节选）　本规定自1997年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_454495fa6375_14 := reached 19970501
theorem rule_454495fa6375_14 (d : Nat) (h : check_454495fa6375_14 d) (later : Nat) (le : d ≤ later) :
    check_454495fa6375_14 later := reached_later h le
example : ¬ check_454495fa6375_14 19970430 ∧ check_454495fa6375_14 19970501 := by
  unfold check_454495fa6375_14 reached
  decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第四十六条（节选）　本条例自2024年12月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89b2e074d9b3_46 := reached 20241231
theorem rule_89b2e074d9b3_46 (d : Nat) (h : check_89b2e074d9b3_46 d) (later : Nat) (le : d ≤ later) :
    check_89b2e074d9b3_46 later := reached_later h le
example : ¬ check_89b2e074d9b3_46 20241230 ∧ check_89b2e074d9b3_46 20241231 := by
  unfold check_89b2e074d9b3_46 reached
  decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第五十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f130a964b2d_59 := reached 20110101
theorem rule_4f130a964b2d_59 (d : Nat) (h : check_4f130a964b2d_59 d) (later : Nat) (le : d ≤ later) :
    check_4f130a964b2d_59 later := reached_later h le
example : ¬ check_4f130a964b2d_59 20101231 ∧ check_4f130a964b2d_59 20110101 := by
  unfold check_4f130a964b2d_59 reached
  decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七十六条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c707c404940_76 := reached 20170701
theorem rule_9c707c404940_76 (d : Nat) (h : check_9c707c404940_76 d) (later : Nat) (le : d ≤ later) :
    check_9c707c404940_76 later := reached_later h le
example : ¬ check_9c707c404940_76 20170630 ∧ check_9c707c404940_76 20170701 := by
  unfold check_9c707c404940_76 reached
  decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第七十四条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9f8eb2faa87_74 := reached 20140601
theorem rule_c9f8eb2faa87_74 (d : Nat) (h : check_c9f8eb2faa87_74 d) (later : Nat) (le : d ≤ later) :
    check_c9f8eb2faa87_74 later := reached_later h le
example : ¬ check_c9f8eb2faa87_74 20140531 ∧ check_c9f8eb2faa87_74 20140601 := by
  unfold check_c9f8eb2faa87_74 reached
  decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第六十三条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b8c23510926_63 := reached 20180201
theorem rule_6b8c23510926_63 (d : Nat) (h : check_6b8c23510926_63 d) (later : Nat) (le : d ≤ later) :
    check_6b8c23510926_63 later := reached_later h le
example : ¬ check_6b8c23510926_63 20180131 ∧ check_6b8c23510926_63 20180201 := by
  unfold check_6b8c23510926_63 reached
  decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第六十六条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e413a032353_66 := reached 20200901
theorem rule_0e413a032353_66 (d : Nat) (h : check_0e413a032353_66 d) (later : Nat) (le : d ≤ later) :
    check_0e413a032353_66 later := reached_later h le
example : ¬ check_0e413a032353_66 20200831 ∧ check_0e413a032353_66 20200901 := by
  unfold check_0e413a032353_66 reached
  decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第四十九条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8af34adee6d2_49 := reached 20140801
theorem rule_8af34adee6d2_49 (d : Nat) (h : check_8af34adee6d2_49 d) (later : Nat) (le : d ≤ later) :
    check_8af34adee6d2_49 later := reached_later h le
example : ¬ check_8af34adee6d2_49 20140731 ∧ check_8af34adee6d2_49 20140801 := by
  unfold check_8af34adee6d2_49 reached
  decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八十七条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_685506ab50f3_87 := reached 20170101
theorem rule_685506ab50f3_87 (d : Nat) (h : check_685506ab50f3_87 d) (later : Nat) (le : d ≤ later) :
    check_685506ab50f3_87 later := reached_later h le
example : ¬ check_685506ab50f3_87 20161231 ∧ check_685506ab50f3_87 20170101 := by
  unfold check_685506ab50f3_87 reached
  decide

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43637c5b48e4_41 (published day : Nat) := reached published day
theorem rule_43637c5b48e4_41 (published d later : Nat) (h : check_43637c5b48e4_41 published d) (le : d ≤ later) :
    check_43637c5b48e4_41 published later := reached_later h le
example : ¬ check_43637c5b48e4_41 20240229 20240228 := by
  unfold check_43637c5b48e4_41 reached
  decide
example : check_43637c5b48e4_41 20240229 20240229 ∧ check_43637c5b48e4_41 20240229 20240301 := by
  unfold check_43637c5b48e4_41 reached
  decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第三十条（节选）　本条例自1998年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4af2a121340d_30 := reached 19981001
theorem rule_4af2a121340d_30 (d : Nat) (h : check_4af2a121340d_30 d) (later : Nat) (le : d ≤ later) :
    check_4af2a121340d_30 later := reached_later h le
example : ¬ check_4af2a121340d_30 19980930 ∧ check_4af2a121340d_30 19981001 := by
  unfold check_4af2a121340d_30 reached
  decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三十六条（节选）　本条例自1997年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dca72305f2b7_36 := reached 19971201
theorem rule_dca72305f2b7_36 (d : Nat) (h : check_dca72305f2b7_36 d) (later : Nat) (le : d ≤ later) :
    check_dca72305f2b7_36 later := reached_later h le
example : ¬ check_dca72305f2b7_36 19971130 ∧ check_dca72305f2b7_36 19971201 := by
  unfold check_dca72305f2b7_36 reached
  decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第五十一条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f9076951686_51 := reached 20200501
theorem rule_9f9076951686_51 (d : Nat) (h : check_9f9076951686_51 d) (later : Nat) (le : d ≤ later) :
    check_9f9076951686_51 later := reached_later h le
example : ¬ check_9f9076951686_51 20200430 ∧ check_9f9076951686_51 20200501 := by
  unfold check_9f9076951686_51 reached
  decide

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三十七条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05399d7e0318_37 := reached 20170701
theorem rule_05399d7e0318_37 (d : Nat) (h : check_05399d7e0318_37 d) (later : Nat) (le : d ≤ later) :
    check_05399d7e0318_37 later := reached_later h le
example : ¬ check_05399d7e0318_37 20170630 ∧ check_05399d7e0318_37 20170701 := by
  unfold check_05399d7e0318_37 reached
  decide

end LocalLaw.Supplement
