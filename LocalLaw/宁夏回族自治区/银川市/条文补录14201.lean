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

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十八条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_913ff38b5243_28 := reached 20131101
theorem rule_913ff38b5243_28 (d : Nat) (h : check_913ff38b5243_28 d) (later : Nat) (le : d ≤ later) :
    check_913ff38b5243_28 later := reached_later h le
example : ¬ check_913ff38b5243_28 20131031 ∧ check_913ff38b5243_28 20131101 := by
  unfold check_913ff38b5243_28 reached
  decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第四十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_008ac7551bd8_40 (published day : Nat) := reached published day
theorem rule_008ac7551bd8_40 (published d later : Nat) (h : check_008ac7551bd8_40 published d) (le : d ≤ later) :
    check_008ac7551bd8_40 published later := reached_later h le
example : ¬ check_008ac7551bd8_40 20240229 20240228 := by
  unfold check_008ac7551bd8_40 reached
  decide
example : check_008ac7551bd8_40 20240229 20240229 ∧ check_008ac7551bd8_40 20240229 20240301 := by
  unfold check_008ac7551bd8_40 reached
  decide

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十八条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65b9e3a65d68_18 := reached 20180501
theorem rule_65b9e3a65d68_18 (d : Nat) (h : check_65b9e3a65d68_18 d) (later : Nat) (le : d ≤ later) :
    check_65b9e3a65d68_18 later := reached_later h le
example : ¬ check_65b9e3a65d68_18 20180430 ∧ check_65b9e3a65d68_18 20180501 := by
  unfold check_65b9e3a65d68_18 reached
  decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第五十二条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed070bb04c60_52 := reached 20170901
theorem rule_ed070bb04c60_52 (d : Nat) (h : check_ed070bb04c60_52 d) (later : Nat) (le : d ≤ later) :
    check_ed070bb04c60_52 later := reached_later h le
example : ¬ check_ed070bb04c60_52 20170831 ∧ check_ed070bb04c60_52 20170901 := by
  unfold check_ed070bb04c60_52 reached
  decide

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第二十一条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dee6175aa738_21 := reached 20050501
theorem rule_dee6175aa738_21 (d : Nat) (h : check_dee6175aa738_21 d) (later : Nat) (le : d ≤ later) :
    check_dee6175aa738_21 later := reached_later h le
example : ¬ check_dee6175aa738_21 20050430 ∧ check_dee6175aa738_21 20050501 := by
  unfold check_dee6175aa738_21 reached
  decide

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第十五条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba9a56074b51_15 := reached 20090601
theorem rule_ba9a56074b51_15 (d : Nat) (h : check_ba9a56074b51_15 d) (later : Nat) (le : d ≤ later) :
    check_ba9a56074b51_15 later := reached_later h le
example : ¬ check_ba9a56074b51_15 20090531 ∧ check_ba9a56074b51_15 20090601 := by
  unfold check_ba9a56074b51_15 reached
  decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第二十一条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4396f13557cf_21 := reached 20091001
theorem rule_4396f13557cf_21 (d : Nat) (h : check_4396f13557cf_21 d) (later : Nat) (le : d ≤ later) :
    check_4396f13557cf_21 later := reached_later h le
example : ¬ check_4396f13557cf_21 20090930 ∧ check_4396f13557cf_21 20091001 := by
  unfold check_4396f13557cf_21 reached
  decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第三十六条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_136b1c01fea5_36 := reached 20150101
theorem rule_136b1c01fea5_36 (d : Nat) (h : check_136b1c01fea5_36 d) (later : Nat) (le : d ≤ later) :
    check_136b1c01fea5_36 later := reached_later h le
example : ¬ check_136b1c01fea5_36 20141231 ∧ check_136b1c01fea5_36 20150101 := by
  unfold check_136b1c01fea5_36 reached
  decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第三十七条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4e0bfa237bb_37 := reached 20040701
theorem rule_c4e0bfa237bb_37 (d : Nat) (h : check_c4e0bfa237bb_37 d) (later : Nat) (le : d ≤ later) :
    check_c4e0bfa237bb_37 later := reached_later h le
example : ¬ check_c4e0bfa237bb_37 20040630 ∧ check_c4e0bfa237bb_37 20040701 := by
  unfold check_c4e0bfa237bb_37 reached
  decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十七条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43ae04c9d50b_27 := reached 20070901
theorem rule_43ae04c9d50b_27 (d : Nat) (h : check_43ae04c9d50b_27 d) (later : Nat) (le : d ≤ later) :
    check_43ae04c9d50b_27 later := reached_later h le
example : ¬ check_43ae04c9d50b_27 20070831 ∧ check_43ae04c9d50b_27 20070901 := by
  unfold check_43ae04c9d50b_27 reached
  decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五十五条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ce56fcc2d7c_55 := reached 20231001
theorem rule_7ce56fcc2d7c_55 (d : Nat) (h : check_7ce56fcc2d7c_55 d) (later : Nat) (le : d ≤ later) :
    check_7ce56fcc2d7c_55 later := reached_later h le
example : ¬ check_7ce56fcc2d7c_55 20230930 ∧ check_7ce56fcc2d7c_55 20231001 := by
  unfold check_7ce56fcc2d7c_55 reached
  decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第三十五条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42b2fb308f78_35 := reached 20131101
theorem rule_42b2fb308f78_35 (d : Nat) (h : check_42b2fb308f78_35 d) (later : Nat) (le : d ≤ later) :
    check_42b2fb308f78_35 later := reached_later h le
example : ¬ check_42b2fb308f78_35 20131031 ∧ check_42b2fb308f78_35 20131101 := by
  unfold check_42b2fb308f78_35 reached
  decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四十九条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b8f1ea5abd0_49 := reached 20110201
theorem rule_1b8f1ea5abd0_49 (d : Nat) (h : check_1b8f1ea5abd0_49 d) (later : Nat) (le : d ≤ later) :
    check_1b8f1ea5abd0_49 later := reached_later h le
example : ¬ check_1b8f1ea5abd0_49 20110131 ∧ check_1b8f1ea5abd0_49 20110201 := by
  unfold check_1b8f1ea5abd0_49 reached
  decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_148f56f02fb0_58 := reached 20150101
theorem rule_148f56f02fb0_58 (d : Nat) (h : check_148f56f02fb0_58 d) (later : Nat) (le : d ≤ later) :
    check_148f56f02fb0_58 later := reached_later h le
example : ¬ check_148f56f02fb0_58 20141231 ∧ check_148f56f02fb0_58 20150101 := by
  unfold check_148f56f02fb0_58 reached
  decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第三十条（节选）　本条例自1999年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8cff48f3701_30 := reached 19990601
theorem rule_c8cff48f3701_30 (d : Nat) (h : check_c8cff48f3701_30 d) (later : Nat) (le : d ≤ later) :
    check_c8cff48f3701_30 later := reached_later h le
example : ¬ check_c8cff48f3701_30 19990531 ∧ check_c8cff48f3701_30 19990601 := by
  unfold check_c8cff48f3701_30 reached
  decide

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第四十三条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0375b653bad7_43 := reached 20250701
theorem rule_0375b653bad7_43 (d : Nat) (h : check_0375b653bad7_43 d) (later : Nat) (le : d ≤ later) :
    check_0375b653bad7_43 later := reached_later h le
example : ¬ check_0375b653bad7_43 20250630 ∧ check_0375b653bad7_43 20250701 := by
  unfold check_0375b653bad7_43 reached
  decide

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第十八条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3559e3e08d8_18 := reached 20060901
theorem rule_d3559e3e08d8_18 (d : Nat) (h : check_d3559e3e08d8_18 d) (later : Nat) (le : d ≤ later) :
    check_d3559e3e08d8_18 later := reached_later h le
example : ¬ check_d3559e3e08d8_18 20060831 ∧ check_d3559e3e08d8_18 20060901 := by
  unfold check_d3559e3e08d8_18 reached
  decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第三十五条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_254ddd4837d0_35 := reached 20181001
theorem rule_254ddd4837d0_35 (d : Nat) (h : check_254ddd4837d0_35 d) (later : Nat) (le : d ≤ later) :
    check_254ddd4837d0_35 later := reached_later h le
example : ¬ check_254ddd4837d0_35 20180930 ∧ check_254ddd4837d0_35 20181001 := by
  unfold check_254ddd4837d0_35 reached
  decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第四十三条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a9044e63150_43 := reached 20120101
theorem rule_7a9044e63150_43 (d : Nat) (h : check_7a9044e63150_43 d) (later : Nat) (le : d ≤ later) :
    check_7a9044e63150_43 later := reached_later h le
example : ¬ check_7a9044e63150_43 20111231 ∧ check_7a9044e63150_43 20120101 := by
  unfold check_7a9044e63150_43 reached
  decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第四十三条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb1a1ed4a351_43 := reached 20131001
theorem rule_eb1a1ed4a351_43 (d : Nat) (h : check_eb1a1ed4a351_43 d) (later : Nat) (le : d ≤ later) :
    check_eb1a1ed4a351_43 later := reached_later h le
example : ¬ check_eb1a1ed4a351_43 20130930 ∧ check_eb1a1ed4a351_43 20131001 := by
  unfold check_eb1a1ed4a351_43 reached
  decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第二十四条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ceb8cde86d1_24 := reached 20100901
theorem rule_8ceb8cde86d1_24 (d : Nat) (h : check_8ceb8cde86d1_24 d) (later : Nat) (le : d ≤ later) :
    check_8ceb8cde86d1_24 later := reached_later h le
example : ¬ check_8ceb8cde86d1_24 20100831 ∧ check_8ceb8cde86d1_24 20100901 := by
  unfold check_8ceb8cde86d1_24 reached
  decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三十五条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5bef903a226_35 := reached 20070501
theorem rule_a5bef903a226_35 (d : Nat) (h : check_a5bef903a226_35 d) (later : Nat) (le : d ≤ later) :
    check_a5bef903a226_35 later := reached_later h le
example : ¬ check_a5bef903a226_35 20070430 ∧ check_a5bef903a226_35 20070501 := by
  unfold check_a5bef903a226_35 reached
  decide

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十七条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8cd96b0ebe2_37 := reached 20181101
theorem rule_c8cd96b0ebe2_37 (d : Nat) (h : check_c8cd96b0ebe2_37 d) (later : Nat) (le : d ≤ later) :
    check_c8cd96b0ebe2_37 later := reached_later h le
example : ¬ check_c8cd96b0ebe2_37 20181031 ∧ check_c8cd96b0ebe2_37 20181101 := by
  unfold check_c8cd96b0ebe2_37 reached
  decide

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十九条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f28022bcdd8_29 := reached 20141001
theorem rule_1f28022bcdd8_29 (d : Nat) (h : check_1f28022bcdd8_29 d) (later : Nat) (le : d ≤ later) :
    check_1f28022bcdd8_29 later := reached_later h le
example : ¬ check_1f28022bcdd8_29 20140930 ∧ check_1f28022bcdd8_29 20141001 := by
  unfold check_1f28022bcdd8_29 reached
  decide

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第四十四条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92b08fe211a7_44 := reached 20161001
theorem rule_92b08fe211a7_44 (d : Nat) (h : check_92b08fe211a7_44 d) (later : Nat) (le : d ≤ later) :
    check_92b08fe211a7_44 later := reached_later h le
example : ¬ check_92b08fe211a7_44 20160930 ∧ check_92b08fe211a7_44 20161001 := by
  unfold check_92b08fe211a7_44 reached
  decide

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第二十一条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea280a278b33_21 := reached 20111001
theorem rule_ea280a278b33_21 (d : Nat) (h : check_ea280a278b33_21 d) (later : Nat) (le : d ≤ later) :
    check_ea280a278b33_21 later := reached_later h le
example : ¬ check_ea280a278b33_21 20110930 ∧ check_ea280a278b33_21 20111001 := by
  unfold check_ea280a278b33_21 reached
  decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第五十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a952116babf_52 := reached 20230101
theorem rule_7a952116babf_52 (d : Nat) (h : check_7a952116babf_52 d) (later : Nat) (le : d ≤ later) :
    check_7a952116babf_52 later := reached_later h le
example : ¬ check_7a952116babf_52 20221231 ∧ check_7a952116babf_52 20230101 := by
  unfold check_7a952116babf_52 reached
  decide

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第十一条（节选）　本办法自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c15825dd3461_11 := reached 20120501
theorem rule_c15825dd3461_11 (d : Nat) (h : check_c15825dd3461_11 d) (later : Nat) (le : d ≤ later) :
    check_c15825dd3461_11 later := reached_later h le
example : ¬ check_c15825dd3461_11 20120430 ∧ check_c15825dd3461_11 20120501 := by
  unfold check_c15825dd3461_11 reached
  decide

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第十五条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_246ce45bf2fa_15 := reached 20101201
theorem rule_246ce45bf2fa_15 (d : Nat) (h : check_246ce45bf2fa_15 d) (later : Nat) (le : d ≤ later) :
    check_246ce45bf2fa_15 later := reached_later h le
example : ¬ check_246ce45bf2fa_15 20101130 ∧ check_246ce45bf2fa_15 20101201 := by
  unfold check_246ce45bf2fa_15 reached
  decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七十六条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c722dd296872_76 := reached 20191101
theorem rule_c722dd296872_76 (d : Nat) (h : check_c722dd296872_76 d) (later : Nat) (le : d ≤ later) :
    check_c722dd296872_76 later := reached_later h le
example : ¬ check_c722dd296872_76 20191031 ∧ check_c722dd296872_76 20191101 := by
  unfold check_c722dd296872_76 reached
  decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第五十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ca310dfe2c6_53 := reached 20220101
theorem rule_2ca310dfe2c6_53 (d : Nat) (h : check_2ca310dfe2c6_53 d) (later : Nat) (le : d ≤ later) :
    check_2ca310dfe2c6_53 later := reached_later h le
example : ¬ check_2ca310dfe2c6_53 20211231 ∧ check_2ca310dfe2c6_53 20220101 := by
  unfold check_2ca310dfe2c6_53 reached
  decide

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第三十一条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ce60144cea6_31 := reached 20020301
theorem rule_2ce60144cea6_31 (d : Nat) (h : check_2ce60144cea6_31 d) (later : Nat) (le : d ≤ later) :
    check_2ce60144cea6_31 later := reached_later h le
example : ¬ check_2ce60144cea6_31 20020228 ∧ check_2ce60144cea6_31 20020301 := by
  unfold check_2ce60144cea6_31 reached
  decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三十八条（节选）　本条例自2026年7月11日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0214f6837fd9_38 := reached 20260711
theorem rule_0214f6837fd9_38 (d : Nat) (h : check_0214f6837fd9_38 d) (later : Nat) (le : d ≤ later) :
    check_0214f6837fd9_38 later := reached_later h le
example : ¬ check_0214f6837fd9_38 20260710 ∧ check_0214f6837fd9_38 20260711 := by
  unfold check_0214f6837fd9_38 reached
  decide

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十九条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00cc04e32c86_29 := reached 20030901
theorem rule_00cc04e32c86_29 (d : Nat) (h : check_00cc04e32c86_29 d) (later : Nat) (le : d ≤ later) :
    check_00cc04e32c86_29 later := reached_later h le
example : ¬ check_00cc04e32c86_29 20030831 ∧ check_00cc04e32c86_29 20030901 := by
  unfold check_00cc04e32c86_29 reached
  decide

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第二十七条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2057fc132fb9_27 := reached 20020101
theorem rule_2057fc132fb9_27 (d : Nat) (h : check_2057fc132fb9_27 d) (later : Nat) (le : d ≤ later) :
    check_2057fc132fb9_27 later := reached_later h le
example : ¬ check_2057fc132fb9_27 20011231 ∧ check_2057fc132fb9_27 20020101 := by
  unfold check_2057fc132fb9_27 reached
  decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三十八条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ae426393193_38 := reached 20111001
theorem rule_9ae426393193_38 (d : Nat) (h : check_9ae426393193_38 d) (later : Nat) (le : d ≤ later) :
    check_9ae426393193_38 later := reached_later h le
example : ¬ check_9ae426393193_38 20110930 ∧ check_9ae426393193_38 20111001 := by
  unfold check_9ae426393193_38 reached
  decide

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第二十一条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8d1d272783e_21 := reached 20121101
theorem rule_d8d1d272783e_21 (d : Nat) (h : check_d8d1d272783e_21 d) (later : Nat) (le : d ≤ later) :
    check_d8d1d272783e_21 later := reached_later h le
example : ¬ check_d8d1d272783e_21 20121031 ∧ check_d8d1d272783e_21 20121101 := by
  unfold check_d8d1d272783e_21 reached
  decide

end LocalLaw.Supplement
