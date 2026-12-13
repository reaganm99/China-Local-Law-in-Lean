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

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d12bfe2853d5_45 (published day : Nat) := reached published day
theorem rule_d12bfe2853d5_45 (published d later : Nat) (h : check_d12bfe2853d5_45 published d) (le : d ≤ later) :
    check_d12bfe2853d5_45 published later := reached_later h le
example : ¬ check_d12bfe2853d5_45 20240229 20240228 := by
  unfold check_d12bfe2853d5_45 reached
  decide
example : check_d12bfe2853d5_45 20240229 20240229 ∧ check_d12bfe2853d5_45 20240229 20240301 := by
  unfold check_d12bfe2853d5_45 reached
  decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三十五条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce3e65f7da7d_35 := reached 20150101
theorem rule_ce3e65f7da7d_35 (d : Nat) (h : check_ce3e65f7da7d_35 d) (later : Nat) (le : d ≤ later) :
    check_ce3e65f7da7d_35 later := reached_later h le
example : ¬ check_ce3e65f7da7d_35 20141231 ∧ check_ce3e65f7da7d_35 20150101 := by
  unfold check_ce3e65f7da7d_35 reached
  decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第三十三条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_418d09fd4e43_33 := reached 20180101
theorem rule_418d09fd4e43_33 (d : Nat) (h : check_418d09fd4e43_33 d) (later : Nat) (le : d ≤ later) :
    check_418d09fd4e43_33 later := reached_later h le
example : ¬ check_418d09fd4e43_33 20171231 ∧ check_418d09fd4e43_33 20180101 := by
  unfold check_418d09fd4e43_33 reached
  decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第四十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78121957ff9c_40 := reached 20200301
theorem rule_78121957ff9c_40 (d : Nat) (h : check_78121957ff9c_40 d) (later : Nat) (le : d ≤ later) :
    check_78121957ff9c_40 later := reached_later h le
example : ¬ check_78121957ff9c_40 20200229 ∧ check_78121957ff9c_40 20200301 := by
  unfold check_78121957ff9c_40 reached
  decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第三十九条（节选）　本条例自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62594e7cd1ca_39 := reached 20080201
theorem rule_62594e7cd1ca_39 (d : Nat) (h : check_62594e7cd1ca_39 d) (later : Nat) (le : d ≤ later) :
    check_62594e7cd1ca_39 later := reached_later h le
example : ¬ check_62594e7cd1ca_39 20080131 ∧ check_62594e7cd1ca_39 20080201 := by
  unfold check_62594e7cd1ca_39 reached
  decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第四十一条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e2aeb89dcff_41 := reached 20100801
theorem rule_9e2aeb89dcff_41 (d : Nat) (h : check_9e2aeb89dcff_41 d) (later : Nat) (le : d ≤ later) :
    check_9e2aeb89dcff_41 later := reached_later h le
example : ¬ check_9e2aeb89dcff_41 20100731 ∧ check_9e2aeb89dcff_41 20100801 := by
  unfold check_9e2aeb89dcff_41 reached
  decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十九条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9f6a70c9f2_49 := reached 20071001
theorem rule_8c9f6a70c9f2_49 (d : Nat) (h : check_8c9f6a70c9f2_49 d) (later : Nat) (le : d ≤ later) :
    check_8c9f6a70c9f2_49 later := reached_later h le
example : ¬ check_8c9f6a70c9f2_49 20070930 ∧ check_8c9f6a70c9f2_49 20071001 := by
  unfold check_8c9f6a70c9f2_49 reached
  decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第六十三条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46977e581c83_63 := reached 20140301
theorem rule_46977e581c83_63 (d : Nat) (h : check_46977e581c83_63 d) (later : Nat) (le : d ≤ later) :
    check_46977e581c83_63 later := reached_later h le
example : ¬ check_46977e581c83_63 20140228 ∧ check_46977e581c83_63 20140301 := by
  unfold check_46977e581c83_63 reached
  decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三十八条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5683fd7101c_38 := reached 20190501
theorem rule_d5683fd7101c_38 (d : Nat) (h : check_d5683fd7101c_38 d) (later : Nat) (le : d ≤ later) :
    check_d5683fd7101c_38 later := reached_later h le
example : ¬ check_d5683fd7101c_38 20190430 ∧ check_d5683fd7101c_38 20190501 := by
  unfold check_d5683fd7101c_38 reached
  decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第三十六条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3915041743a0_36 := reached 20091201
theorem rule_3915041743a0_36 (d : Nat) (h : check_3915041743a0_36 d) (later : Nat) (le : d ≤ later) :
    check_3915041743a0_36 later := reached_later h le
example : ¬ check_3915041743a0_36 20091130 ∧ check_3915041743a0_36 20091201 := by
  unfold check_3915041743a0_36 reached
  decide

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第三十一条（节选）　本条例自2017年12月8日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_946d9b13395d_31 := reached 20171208
theorem rule_946d9b13395d_31 (d : Nat) (h : check_946d9b13395d_31 d) (later : Nat) (le : d ≤ later) :
    check_946d9b13395d_31 later := reached_later h le
example : ¬ check_946d9b13395d_31 20171207 ∧ check_946d9b13395d_31 20171208 := by
  unfold check_946d9b13395d_31 reached
  decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五十五条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_060a05c4725d_55 := reached 20101201
theorem rule_060a05c4725d_55 (d : Nat) (h : check_060a05c4725d_55 d) (later : Nat) (le : d ≤ later) :
    check_060a05c4725d_55 later := reached_later h le
example : ¬ check_060a05c4725d_55 20101130 ∧ check_060a05c4725d_55 20101201 := by
  unfold check_060a05c4725d_55 reached
  decide

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第三十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2f3a4273e43_32 := reached 20230501
theorem rule_a2f3a4273e43_32 (d : Nat) (h : check_a2f3a4273e43_32 d) (later : Nat) (le : d ≤ later) :
    check_a2f3a4273e43_32 later := reached_later h le
example : ¬ check_a2f3a4273e43_32 20230430 ∧ check_a2f3a4273e43_32 20230501 := by
  unfold check_a2f3a4273e43_32 reached
  decide

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十八条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8331c10064b1_38 := reached 20170501
theorem rule_8331c10064b1_38 (d : Nat) (h : check_8331c10064b1_38 d) (later : Nat) (le : d ≤ later) :
    check_8331c10064b1_38 later := reached_later h le
example : ¬ check_8331c10064b1_38 20170430 ∧ check_8331c10064b1_38 20170501 := by
  unfold check_8331c10064b1_38 reached
  decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第三十一条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36bb9d6bc32e_31 := reached 20220901
theorem rule_36bb9d6bc32e_31 (d : Nat) (h : check_36bb9d6bc32e_31 d) (later : Nat) (le : d ≤ later) :
    check_36bb9d6bc32e_31 later := reached_later h le
example : ¬ check_36bb9d6bc32e_31 20220831 ∧ check_36bb9d6bc32e_31 20220901 := by
  unfold check_36bb9d6bc32e_31 reached
  decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第六十一条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1310f342a142_61 := reached 20110201
theorem rule_1310f342a142_61 (d : Nat) (h : check_1310f342a142_61 d) (later : Nat) (le : d ≤ later) :
    check_1310f342a142_61 later := reached_later h le
example : ¬ check_1310f342a142_61 20110131 ∧ check_1310f342a142_61 20110201 := by
  unfold check_1310f342a142_61 reached
  decide

end LocalLaw.Supplement
