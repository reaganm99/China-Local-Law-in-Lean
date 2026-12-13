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

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第五十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_234192e19514_50 := reached 20170101
theorem rule_234192e19514_50 (d : Nat) (h : check_234192e19514_50 d) (later : Nat) (le : d ≤ later) :
    check_234192e19514_50 later := reached_later h le
example : ¬ check_234192e19514_50 20161231 ∧ check_234192e19514_50 20170101 := by
  unfold check_234192e19514_50 reached
  decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2d6534afc19_68 := reached 20210101
theorem rule_e2d6534afc19_68 (d : Nat) (h : check_e2d6534afc19_68 d) (later : Nat) (le : d ≤ later) :
    check_e2d6534afc19_68 later := reached_later h le
example : ¬ check_e2d6534afc19_68 20201231 ∧ check_e2d6534afc19_68 20210101 := by
  unfold check_e2d6534afc19_68 reached
  decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第五十三条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f2a63b7cb35_53 := reached 20171201
theorem rule_8f2a63b7cb35_53 (d : Nat) (h : check_8f2a63b7cb35_53 d) (later : Nat) (le : d ≤ later) :
    check_8f2a63b7cb35_53 later := reached_later h le
example : ¬ check_8f2a63b7cb35_53 20171130 ∧ check_8f2a63b7cb35_53 20171201 := by
  unfold check_8f2a63b7cb35_53 reached
  decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第三十八条（节选）　本条例自2019年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_033bdbfc7ceb_38 := reached 20190801
theorem rule_033bdbfc7ceb_38 (d : Nat) (h : check_033bdbfc7ceb_38 d) (later : Nat) (le : d ≤ later) :
    check_033bdbfc7ceb_38 later := reached_later h le
example : ¬ check_033bdbfc7ceb_38 20190731 ∧ check_033bdbfc7ceb_38 20190801 := by
  unfold check_033bdbfc7ceb_38 reached
  decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十八条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3416fc61315e_78 := reached 20160501
theorem rule_3416fc61315e_78 (d : Nat) (h : check_3416fc61315e_78 d) (later : Nat) (le : d ≤ later) :
    check_3416fc61315e_78 later := reached_later h le
example : ¬ check_3416fc61315e_78 20160430 ∧ check_3416fc61315e_78 20160501 := by
  unfold check_3416fc61315e_78 reached
  decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十八条（节选）　本条例自2023年6月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf5176a3d232_48 := reached 20230622
theorem rule_cf5176a3d232_48 (d : Nat) (h : check_cf5176a3d232_48 d) (later : Nat) (le : d ≤ later) :
    check_cf5176a3d232_48 later := reached_later h le
example : ¬ check_cf5176a3d232_48 20230621 ∧ check_cf5176a3d232_48 20230622 := by
  unfold check_cf5176a3d232_48 reached
  decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c8ef561e37f_47 := reached 20210901
theorem rule_4c8ef561e37f_47 (d : Nat) (h : check_4c8ef561e37f_47 d) (later : Nat) (le : d ≤ later) :
    check_4c8ef561e37f_47 later := reached_later h le
example : ¬ check_4c8ef561e37f_47 20210831 ∧ check_4c8ef561e37f_47 20210901 := by
  unfold check_4c8ef561e37f_47 reached
  decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第五十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0512061ac914_55 := reached 20220301
theorem rule_0512061ac914_55 (d : Nat) (h : check_0512061ac914_55 d) (later : Nat) (le : d ≤ later) :
    check_0512061ac914_55 later := reached_later h le
example : ¬ check_0512061ac914_55 20220228 ∧ check_0512061ac914_55 20220301 := by
  unfold check_0512061ac914_55 reached
  decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第四十二条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a78c034ec17_42 := reached 20230201
theorem rule_6a78c034ec17_42 (d : Nat) (h : check_6a78c034ec17_42 d) (later : Nat) (le : d ≤ later) :
    check_6a78c034ec17_42 later := reached_later h le
example : ¬ check_6a78c034ec17_42 20230131 ∧ check_6a78c034ec17_42 20230201 := by
  unfold check_6a78c034ec17_42 reached
  decide

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第四十三条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8833c3937c2f_43 := reached 20200201
theorem rule_8833c3937c2f_43 (d : Nat) (h : check_8833c3937c2f_43 d) (later : Nat) (le : d ≤ later) :
    check_8833c3937c2f_43 later := reached_later h le
example : ¬ check_8833c3937c2f_43 20200131 ∧ check_8833c3937c2f_43 20200201 := by
  unfold check_8833c3937c2f_43 reached
  decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第五十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b96a6069c042_52 := reached 20210101
theorem rule_b96a6069c042_52 (d : Nat) (h : check_b96a6069c042_52 d) (later : Nat) (le : d ≤ later) :
    check_b96a6069c042_52 later := reached_later h le
example : ¬ check_b96a6069c042_52 20201231 ∧ check_b96a6069c042_52 20210101 := by
  unfold check_b96a6069c042_52 reached
  decide

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第四十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbd6dfd775c8_41 := reached 20170101
theorem rule_dbd6dfd775c8_41 (d : Nat) (h : check_dbd6dfd775c8_41 d) (later : Nat) (le : d ≤ later) :
    check_dbd6dfd775c8_41 later := reached_later h le
example : ¬ check_dbd6dfd775c8_41 20161231 ∧ check_dbd6dfd775c8_41 20170101 := by
  unfold check_dbd6dfd775c8_41 reached
  decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第五十一条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de53272b50a8_51 := reached 20220901
theorem rule_de53272b50a8_51 (d : Nat) (h : check_de53272b50a8_51 d) (later : Nat) (le : d ≤ later) :
    check_de53272b50a8_51 later := reached_later h le
example : ¬ check_de53272b50a8_51 20220831 ∧ check_de53272b50a8_51 20220901 := by
  unfold check_de53272b50a8_51 reached
  decide

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第二十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c75f1b44cabf_22 := reached 20190101
theorem rule_c75f1b44cabf_22 (d : Nat) (h : check_c75f1b44cabf_22 d) (later : Nat) (le : d ≤ later) :
    check_c75f1b44cabf_22 later := reached_later h le
example : ¬ check_c75f1b44cabf_22 20181231 ∧ check_c75f1b44cabf_22 20190101 := by
  unfold check_c75f1b44cabf_22 reached
  decide

end LocalLaw.Supplement
