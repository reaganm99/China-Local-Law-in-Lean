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

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第六十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_738bdd90df0a_62 := reached 20220101
theorem rule_738bdd90df0a_62 (d : Nat) (h : check_738bdd90df0a_62 d) (later : Nat) (le : d ≤ later) :
    check_738bdd90df0a_62 later := reached_later h le
example : ¬ check_738bdd90df0a_62 20211231 ∧ check_738bdd90df0a_62 20220101 := by
  unfold check_738bdd90df0a_62 reached
  decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第四十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07f4f70e32f7_48 (published day : Nat) := reached published day
theorem rule_07f4f70e32f7_48 (published d later : Nat) (h : check_07f4f70e32f7_48 published d) (le : d ≤ later) :
    check_07f4f70e32f7_48 published later := reached_later h le
example : ¬ check_07f4f70e32f7_48 20240229 20240228 := by
  unfold check_07f4f70e32f7_48 reached
  decide
example : check_07f4f70e32f7_48 20240229 20240229 ∧ check_07f4f70e32f7_48 20240229 20240301 := by
  unfold check_07f4f70e32f7_48 reached
  decide

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04048ecbfdd0_70 (published day : Nat) := reached published day
theorem rule_04048ecbfdd0_70 (published d later : Nat) (h : check_04048ecbfdd0_70 published d) (le : d ≤ later) :
    check_04048ecbfdd0_70 published later := reached_later h le
example : ¬ check_04048ecbfdd0_70 20240229 20240228 := by
  unfold check_04048ecbfdd0_70 reached
  decide
example : check_04048ecbfdd0_70 20240229 20240229 ∧ check_04048ecbfdd0_70 20240229 20240301 := by
  unfold check_04048ecbfdd0_70 reached
  decide

/- 《南昌市人民防空设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
原文节选
第二十条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06cb26760f12_20 := reached 20050101
theorem rule_06cb26760f12_20 (d : Nat) (h : check_06cb26760f12_20 d) (later : Nat) (le : d ≤ later) :
    check_06cb26760f12_20 later := reached_later h le
example : ¬ check_06cb26760f12_20 20041231 ∧ check_06cb26760f12_20 20050101 := by
  unfold check_06cb26760f12_20 reached
  decide

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十五条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9422a839238_75 := reached 20040501
theorem rule_f9422a839238_75 (d : Nat) (h : check_f9422a839238_75 d) (later : Nat) (le : d ≤ later) :
    check_f9422a839238_75 later := reached_later h le
example : ¬ check_f9422a839238_75 20040430 ∧ check_f9422a839238_75 20040501 := by
  unfold check_f9422a839238_75 reached
  decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第六十三条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee196aaff2f9_63 := reached 20160901
theorem rule_ee196aaff2f9_63 (d : Nat) (h : check_ee196aaff2f9_63 d) (later : Nat) (le : d ≤ later) :
    check_ee196aaff2f9_63 later := reached_later h le
example : ¬ check_ee196aaff2f9_63 20160831 ∧ check_ee196aaff2f9_63 20160901 := by
  unfold check_ee196aaff2f9_63 reached
  decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四十六条（节选）　本条例自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9e05c0efb2a_46 := reached 20080501
theorem rule_f9e05c0efb2a_46 (d : Nat) (h : check_f9e05c0efb2a_46 d) (later : Nat) (le : d ≤ later) :
    check_f9e05c0efb2a_46 later := reached_later h le
example : ¬ check_f9e05c0efb2a_46 20080430 ∧ check_f9e05c0efb2a_46 20080501 := by
  unfold check_f9e05c0efb2a_46 reached
  decide

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第二十条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bbd16edca40_20 := reached 20130901
theorem rule_7bbd16edca40_20 (d : Nat) (h : check_7bbd16edca40_20 d) (later : Nat) (le : d ≤ later) :
    check_7bbd16edca40_20 later := reached_later h le
example : ¬ check_7bbd16edca40_20 20130831 ∧ check_7bbd16edca40_20 20130901 := by
  unfold check_7bbd16edca40_20 reached
  decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第三十三条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_448c2ac7e967_33 := reached 20031201
theorem rule_448c2ac7e967_33 (d : Nat) (h : check_448c2ac7e967_33 d) (later : Nat) (le : d ≤ later) :
    check_448c2ac7e967_33 later := reached_later h le
example : ¬ check_448c2ac7e967_33 20031130 ∧ check_448c2ac7e967_33 20031201 := by
  unfold check_448c2ac7e967_33 reached
  decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五十四条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9646b249413f_54 := reached 20160701
theorem rule_9646b249413f_54 (d : Nat) (h : check_9646b249413f_54 d) (later : Nat) (le : d ≤ later) :
    check_9646b249413f_54 later := reached_later h le
example : ¬ check_9646b249413f_54 20160630 ∧ check_9646b249413f_54 20160701 := by
  unfold check_9646b249413f_54 reached
  decide

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第二十三条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16199372f0d1_23 := reached 20081001
theorem rule_16199372f0d1_23 (d : Nat) (h : check_16199372f0d1_23 d) (later : Nat) (le : d ≤ later) :
    check_16199372f0d1_23 later := reached_later h le
example : ¬ check_16199372f0d1_23 20080930 ∧ check_16199372f0d1_23 20081001 := by
  unfold check_16199372f0d1_23 reached
  decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十七条（节选）　本规定自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_452da1ed019b_47 := reached 20120101
theorem rule_452da1ed019b_47 (d : Nat) (h : check_452da1ed019b_47 d) (later : Nat) (le : d ≤ later) :
    check_452da1ed019b_47 later := reached_later h le
example : ¬ check_452da1ed019b_47 20111231 ∧ check_452da1ed019b_47 20120101 := by
  unfold check_452da1ed019b_47 reached
  decide

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第二十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df496f307854_21 (published day : Nat) := reached published day
theorem rule_df496f307854_21 (published d later : Nat) (h : check_df496f307854_21 published d) (le : d ≤ later) :
    check_df496f307854_21 published later := reached_later h le
example : ¬ check_df496f307854_21 20240229 20240228 := by
  unfold check_df496f307854_21 reached
  decide
example : check_df496f307854_21 20240229 20240229 ∧ check_df496f307854_21 20240229 20240301 := by
  unfold check_df496f307854_21 reached
  decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第六十一条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76fc65901529_61 := reached 20090501
theorem rule_76fc65901529_61 (d : Nat) (h : check_76fc65901529_61 d) (later : Nat) (le : d ≤ later) :
    check_76fc65901529_61 later := reached_later h le
example : ¬ check_76fc65901529_61 20090430 ∧ check_76fc65901529_61 20090501 := by
  unfold check_76fc65901529_61 reached
  decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第五十条（节选）　本条例自1998年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_839286ba6fc9_50 := reached 19980801
theorem rule_839286ba6fc9_50 (d : Nat) (h : check_839286ba6fc9_50 d) (later : Nat) (le : d ≤ later) :
    check_839286ba6fc9_50 later := reached_later h le
example : ¬ check_839286ba6fc9_50 19980731 ∧ check_839286ba6fc9_50 19980801 := by
  unfold check_839286ba6fc9_50 reached
  decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第四十五条（节选）　本条例自2015年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6e0ab594e11_45 := reached 20150201
theorem rule_d6e0ab594e11_45 (d : Nat) (h : check_d6e0ab594e11_45 d) (later : Nat) (le : d ≤ later) :
    check_d6e0ab594e11_45 later := reached_later h le
example : ¬ check_d6e0ab594e11_45 20150131 ∧ check_d6e0ab594e11_45 20150201 := by
  unfold check_d6e0ab594e11_45 reached
  decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b73e223be60e_16 (published day : Nat) := reached published day
theorem rule_b73e223be60e_16 (published d later : Nat) (h : check_b73e223be60e_16 published d) (le : d ≤ later) :
    check_b73e223be60e_16 published later := reached_later h le
example : ¬ check_b73e223be60e_16 20240229 20240228 := by
  unfold check_b73e223be60e_16 reached
  decide
example : check_b73e223be60e_16 20240229 20240229 ∧ check_b73e223be60e_16 20240229 20240301 := by
  unfold check_b73e223be60e_16 reached
  decide

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第三十二条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57e9a59c4355_32 := reached 20050701
theorem rule_57e9a59c4355_32 (d : Nat) (h : check_57e9a59c4355_32 d) (later : Nat) (le : d ≤ later) :
    check_57e9a59c4355_32 later := reached_later h le
example : ¬ check_57e9a59c4355_32 20050630 ∧ check_57e9a59c4355_32 20050701 := by
  unfold check_57e9a59c4355_32 reached
  decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十九条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9618c25b6bd6_69 := reached 20130301
theorem rule_9618c25b6bd6_69 (d : Nat) (h : check_9618c25b6bd6_69 d) (later : Nat) (le : d ≤ later) :
    check_9618c25b6bd6_69 later := reached_later h le
example : ¬ check_9618c25b6bd6_69 20130228 ∧ check_9618c25b6bd6_69 20130301 := by
  unfold check_9618c25b6bd6_69 reached
  decide

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十七条（节选）　本规定自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6ecceefda9d_47 (published day : Nat) := reached published day
theorem rule_a6ecceefda9d_47 (published d later : Nat) (h : check_a6ecceefda9d_47 published d) (le : d ≤ later) :
    check_a6ecceefda9d_47 published later := reached_later h le
example : ¬ check_a6ecceefda9d_47 20240229 20240228 := by
  unfold check_a6ecceefda9d_47 reached
  decide
example : check_a6ecceefda9d_47 20240229 20240229 ∧ check_a6ecceefda9d_47 20240229 20240301 := by
  unfold check_a6ecceefda9d_47 reached
  decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五十六条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40c423ded152_56 := reached 20100501
theorem rule_40c423ded152_56 (d : Nat) (h : check_40c423ded152_56 d) (later : Nat) (le : d ≤ later) :
    check_40c423ded152_56 later := reached_later h le
example : ¬ check_40c423ded152_56 20100430 ∧ check_40c423ded152_56 20100501 := by
  unfold check_40c423ded152_56 reached
  decide

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0baf3510cd0c_58 (published day : Nat) := reached published day
theorem rule_0baf3510cd0c_58 (published d later : Nat) (h : check_0baf3510cd0c_58 published d) (le : d ≤ later) :
    check_0baf3510cd0c_58 published later := reached_later h le
example : ¬ check_0baf3510cd0c_58 20240229 20240228 := by
  unfold check_0baf3510cd0c_58 reached
  decide
example : check_0baf3510cd0c_58 20240229 20240229 ∧ check_0baf3510cd0c_58 20240229 20240301 := by
  unfold check_0baf3510cd0c_58 reached
  decide

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十五条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4731334622b0_45 := reached 20051101
theorem rule_4731334622b0_45 (d : Nat) (h : check_4731334622b0_45 d) (later : Nat) (le : d ≤ later) :
    check_4731334622b0_45 later := reached_later h le
example : ¬ check_4731334622b0_45 20051031 ∧ check_4731334622b0_45 20051101 := by
  unfold check_4731334622b0_45 reached
  decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第二十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_372f3d8903c5_23 (published day : Nat) := reached published day
theorem rule_372f3d8903c5_23 (published d later : Nat) (h : check_372f3d8903c5_23 published d) (le : d ≤ later) :
    check_372f3d8903c5_23 published later := reached_later h le
example : ¬ check_372f3d8903c5_23 20240229 20240228 := by
  unfold check_372f3d8903c5_23 reached
  decide
example : check_372f3d8903c5_23 20240229 20240229 ∧ check_372f3d8903c5_23 20240229 20240301 := by
  unfold check_372f3d8903c5_23 reached
  decide

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二十六条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c695ef1562d_26 := reached 20081001
theorem rule_6c695ef1562d_26 (d : Nat) (h : check_6c695ef1562d_26 d) (later : Nat) (le : d ≤ later) :
    check_6c695ef1562d_26 later := reached_later h le
example : ¬ check_6c695ef1562d_26 20080930 ∧ check_6c695ef1562d_26 20081001 := by
  unfold check_6c695ef1562d_26 reached
  decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第三十一条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91690f3dd64b_31 := reached 20141201
theorem rule_91690f3dd64b_31 (d : Nat) (h : check_91690f3dd64b_31 d) (later : Nat) (le : d ≤ later) :
    check_91690f3dd64b_31 later := reached_later h le
example : ¬ check_91690f3dd64b_31 20141130 ∧ check_91690f3dd64b_31 20141201 := by
  unfold check_91690f3dd64b_31 reached
  decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第三十三条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e02a24ca1f51_33 := reached 20090101
theorem rule_e02a24ca1f51_33 (d : Nat) (h : check_e02a24ca1f51_33 d) (later : Nat) (le : d ≤ later) :
    check_e02a24ca1f51_33 later := reached_later h le
example : ¬ check_e02a24ca1f51_33 20081231 ∧ check_e02a24ca1f51_33 20090101 := by
  unfold check_e02a24ca1f51_33 reached
  decide

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十八条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_626236e74fa5_48 := reached 20040101
theorem rule_626236e74fa5_48 (d : Nat) (h : check_626236e74fa5_48 d) (later : Nat) (le : d ≤ later) :
    check_626236e74fa5_48 later := reached_later h le
example : ¬ check_626236e74fa5_48 20031231 ∧ check_626236e74fa5_48 20040101 := by
  unfold check_626236e74fa5_48 reached
  decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第四十一条（节选）　本规定自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd59a274bea0_41 := reached 20151201
theorem rule_dd59a274bea0_41 (d : Nat) (h : check_dd59a274bea0_41 d) (later : Nat) (le : d ≤ later) :
    check_dd59a274bea0_41 later := reached_later h le
example : ¬ check_dd59a274bea0_41 20151130 ∧ check_dd59a274bea0_41 20151201 := by
  unfold check_dd59a274bea0_41 reached
  decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f655f44a267_31 (published day : Nat) := reached published day
theorem rule_1f655f44a267_31 (published d later : Nat) (h : check_1f655f44a267_31 published d) (le : d ≤ later) :
    check_1f655f44a267_31 published later := reached_later h le
example : ¬ check_1f655f44a267_31 20240229 20240228 := by
  unfold check_1f655f44a267_31 reached
  decide
example : check_1f655f44a267_31 20240229 20240229 ∧ check_1f655f44a267_31 20240229 20240301 := by
  unfold check_1f655f44a267_31 reached
  decide

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba6bf778f9ca_46 := reached 20190101
theorem rule_ba6bf778f9ca_46 (d : Nat) (h : check_ba6bf778f9ca_46 d) (later : Nat) (le : d ≤ later) :
    check_ba6bf778f9ca_46 later := reached_later h le
example : ¬ check_ba6bf778f9ca_46 20181231 ∧ check_ba6bf778f9ca_46 20190101 := by
  unfold check_ba6bf778f9ca_46 reached
  decide

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十八条（节选）　本规定自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f786fecdf63c_18 := reached 20250501
theorem rule_f786fecdf63c_18 (d : Nat) (h : check_f786fecdf63c_18 d) (later : Nat) (le : d ≤ later) :
    check_f786fecdf63c_18 later := reached_later h le
example : ¬ check_f786fecdf63c_18 20250430 ∧ check_f786fecdf63c_18 20250501 := by
  unfold check_f786fecdf63c_18 reached
  decide

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十七条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edc15a268f3c_27 := reached 20030901
theorem rule_edc15a268f3c_27 (d : Nat) (h : check_edc15a268f3c_27 d) (later : Nat) (le : d ≤ later) :
    check_edc15a268f3c_27 later := reached_later h le
example : ¬ check_edc15a268f3c_27 20030831 ∧ check_edc15a268f3c_27 20030901 := by
  unfold check_edc15a268f3c_27 reached
  decide

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第五十一条（节选）　本条例自1999年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0929beb286f5_51 := reached 19990501
theorem rule_0929beb286f5_51 (d : Nat) (h : check_0929beb286f5_51 d) (later : Nat) (le : d ≤ later) :
    check_0929beb286f5_51 later := reached_later h le
example : ¬ check_0929beb286f5_51 19990430 ∧ check_0929beb286f5_51 19990501 := by
  unfold check_0929beb286f5_51 reached
  decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第四十六条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05eb593f5e0d_46 := reached 20150601
theorem rule_05eb593f5e0d_46 (d : Nat) (h : check_05eb593f5e0d_46 d) (later : Nat) (le : d ≤ later) :
    check_05eb593f5e0d_46 later := reached_later h le
example : ¬ check_05eb593f5e0d_46 20150531 ∧ check_05eb593f5e0d_46 20150601 := by
  unfold check_05eb593f5e0d_46 reached
  decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第二十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34ea27415a29_25 := reached 20140101
theorem rule_34ea27415a29_25 (d : Nat) (h : check_34ea27415a29_25 d) (later : Nat) (le : d ≤ later) :
    check_34ea27415a29_25 later := reached_later h le
example : ¬ check_34ea27415a29_25 20131231 ∧ check_34ea27415a29_25 20140101 := by
  unfold check_34ea27415a29_25 reached
  decide

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93f65d7999e0_24 (published day : Nat) := reached published day
theorem rule_93f65d7999e0_24 (published d later : Nat) (h : check_93f65d7999e0_24 published d) (le : d ≤ later) :
    check_93f65d7999e0_24 published later := reached_later h le
example : ¬ check_93f65d7999e0_24 20240229 20240228 := by
  unfold check_93f65d7999e0_24 reached
  decide
example : check_93f65d7999e0_24 20240229 20240229 ∧ check_93f65d7999e0_24 20240229 20240301 := by
  unfold check_93f65d7999e0_24 reached
  decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfc427545f59_60 (published day : Nat) := reached published day
theorem rule_dfc427545f59_60 (published d later : Nat) (h : check_dfc427545f59_60 published d) (le : d ≤ later) :
    check_dfc427545f59_60 published later := reached_later h le
example : ¬ check_dfc427545f59_60 20240229 20240228 := by
  unfold check_dfc427545f59_60 reached
  decide
example : check_dfc427545f59_60 20240229 20240229 ∧ check_dfc427545f59_60 20240229 20240301 := by
  unfold check_dfc427545f59_60 reached
  decide

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第四十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_467c592e8ec3_40 := reached 20230101
theorem rule_467c592e8ec3_40 (d : Nat) (h : check_467c592e8ec3_40 d) (later : Nat) (le : d ≤ later) :
    check_467c592e8ec3_40 later := reached_later h le
example : ¬ check_467c592e8ec3_40 20221231 ∧ check_467c592e8ec3_40 20230101 := by
  unfold check_467c592e8ec3_40 reached
  decide

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十五条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6314b74d9d4b_35 := reached 20010101
theorem rule_6314b74d9d4b_35 (d : Nat) (h : check_6314b74d9d4b_35 d) (later : Nat) (le : d ≤ later) :
    check_6314b74d9d4b_35 later := reached_later h le
example : ¬ check_6314b74d9d4b_35 20001231 ∧ check_6314b74d9d4b_35 20010101 := by
  unfold check_6314b74d9d4b_35 reached
  decide

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c8449e245f8_28 (published day : Nat) := reached published day
theorem rule_9c8449e245f8_28 (published d later : Nat) (h : check_9c8449e245f8_28 published d) (le : d ≤ later) :
    check_9c8449e245f8_28 published later := reached_later h le
example : ¬ check_9c8449e245f8_28 20240229 20240228 := by
  unfold check_9c8449e245f8_28 reached
  decide
example : check_9c8449e245f8_28 20240229 20240229 ∧ check_9c8449e245f8_28 20240229 20240301 := by
  unfold check_9c8449e245f8_28 reached
  decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四十七条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4e08f31507b_47 := reached 20090101
theorem rule_d4e08f31507b_47 (d : Nat) (h : check_d4e08f31507b_47 d) (later : Nat) (le : d ≤ later) :
    check_d4e08f31507b_47 later := reached_later h le
example : ¬ check_d4e08f31507b_47 20081231 ∧ check_d4e08f31507b_47 20090101 := by
  unfold check_d4e08f31507b_47 reached
  decide

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84a2604601ac_16 := reached 20220101
theorem rule_84a2604601ac_16 (d : Nat) (h : check_84a2604601ac_16 d) (later : Nat) (le : d ≤ later) :
    check_84a2604601ac_16 later := reached_later h le
example : ¬ check_84a2604601ac_16 20211231 ∧ check_84a2604601ac_16 20220101 := by
  unfold check_84a2604601ac_16 reached
  decide

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十六条（节选）　本条例自2003年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d688e19a9fb_36 := reached 20030501
theorem rule_9d688e19a9fb_36 (d : Nat) (h : check_9d688e19a9fb_36 d) (later : Nat) (le : d ≤ later) :
    check_9d688e19a9fb_36 later := reached_later h le
example : ¬ check_9d688e19a9fb_36 20030430 ∧ check_9d688e19a9fb_36 20030501 := by
  unfold check_9d688e19a9fb_36 reached
  decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第六十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28c96519ed73_60 := reached 20160101
theorem rule_28c96519ed73_60 (d : Nat) (h : check_28c96519ed73_60 d) (later : Nat) (le : d ≤ later) :
    check_28c96519ed73_60 later := reached_later h le
example : ¬ check_28c96519ed73_60 20151231 ∧ check_28c96519ed73_60 20160101 := by
  unfold check_28c96519ed73_60 reached
  decide

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69694ad9599f_27 (published day : Nat) := reached published day
theorem rule_69694ad9599f_27 (published d later : Nat) (h : check_69694ad9599f_27 published d) (le : d ≤ later) :
    check_69694ad9599f_27 published later := reached_later h le
example : ¬ check_69694ad9599f_27 20240229 20240228 := by
  unfold check_69694ad9599f_27 reached
  decide
example : check_69694ad9599f_27 20240229 20240229 ∧ check_69694ad9599f_27 20240229 20240301 := by
  unfold check_69694ad9599f_27 reached
  decide

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十七条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a9ee90f8115_27 := reached 20050101
theorem rule_7a9ee90f8115_27 (d : Nat) (h : check_7a9ee90f8115_27 d) (later : Nat) (le : d ≤ later) :
    check_7a9ee90f8115_27 later := reached_later h le
example : ¬ check_7a9ee90f8115_27 20041231 ∧ check_7a9ee90f8115_27 20050101 := by
  unfold check_7a9ee90f8115_27 reached
  decide

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十七条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_047e107cf487_57 := reached 20021101
theorem rule_047e107cf487_57 (d : Nat) (h : check_047e107cf487_57 d) (later : Nat) (le : d ≤ later) :
    check_047e107cf487_57 later := reached_later h le
example : ¬ check_047e107cf487_57 20021031 ∧ check_047e107cf487_57 20021101 := by
  unfold check_047e107cf487_57 reached
  decide

end LocalLaw.Supplement
