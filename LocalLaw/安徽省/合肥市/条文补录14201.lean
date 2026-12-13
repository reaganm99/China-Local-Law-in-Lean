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

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第四十三条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85032ca7f8cb_43 := reached 20010701
theorem rule_85032ca7f8cb_43 (d : Nat) (h : check_85032ca7f8cb_43 d) (later : Nat) (le : d ≤ later) :
    check_85032ca7f8cb_43 later := reached_later h le
example : ¬ check_85032ca7f8cb_43 20010630 ∧ check_85032ca7f8cb_43 20010701 := by
  unfold check_85032ca7f8cb_43 reached
  decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第五十一条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acefd529c497_51 := reached 20230501
theorem rule_acefd529c497_51 (d : Nat) (h : check_acefd529c497_51 d) (later : Nat) (le : d ≤ later) :
    check_acefd529c497_51 later := reached_later h le
example : ¬ check_acefd529c497_51 20230430 ∧ check_acefd529c497_51 20230501 := by
  unfold check_acefd529c497_51 reached
  decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9054735f30c_46 := reached 20190501
theorem rule_a9054735f30c_46 (d : Nat) (h : check_a9054735f30c_46 d) (later : Nat) (le : d ≤ later) :
    check_a9054735f30c_46 later := reached_later h le
example : ¬ check_a9054735f30c_46 20190430 ∧ check_a9054735f30c_46 20190501 := by
  unfold check_a9054735f30c_46 reached
  decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d9ba4f5e1fb_41 := reached 20200101
theorem rule_8d9ba4f5e1fb_41 (d : Nat) (h : check_8d9ba4f5e1fb_41 d) (later : Nat) (le : d ≤ later) :
    check_8d9ba4f5e1fb_41 later := reached_later h le
example : ¬ check_8d9ba4f5e1fb_41 20191231 ∧ check_8d9ba4f5e1fb_41 20200101 := by
  unfold check_8d9ba4f5e1fb_41 reached
  decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第四十条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ed234e1bec3_40 := reached 20200601
theorem rule_0ed234e1bec3_40 (d : Nat) (h : check_0ed234e1bec3_40 d) (later : Nat) (le : d ≤ later) :
    check_0ed234e1bec3_40 later := reached_later h le
example : ¬ check_0ed234e1bec3_40 20200531 ∧ check_0ed234e1bec3_40 20200601 := by
  unfold check_0ed234e1bec3_40 reached
  decide

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十八条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19c55b744c7d_28 := reached 20201101
theorem rule_19c55b744c7d_28 (d : Nat) (h : check_19c55b744c7d_28 d) (later : Nat) (le : d ≤ later) :
    check_19c55b744c7d_28 later := reached_later h le
example : ¬ check_19c55b744c7d_28 20201031 ∧ check_19c55b744c7d_28 20201101 := by
  unfold check_19c55b744c7d_28 reached
  decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第四十六条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b6e6808be09_46 := reached 20100801
theorem rule_6b6e6808be09_46 (d : Nat) (h : check_6b6e6808be09_46 d) (later : Nat) (le : d ≤ later) :
    check_6b6e6808be09_46 later := reached_later h le
example : ¬ check_6b6e6808be09_46 20100731 ∧ check_6b6e6808be09_46 20100801 := by
  unfold check_6b6e6808be09_46 reached
  decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五十五条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c18dfeedc321_55 := reached 20241001
theorem rule_c18dfeedc321_55 (d : Nat) (h : check_c18dfeedc321_55 d) (later : Nat) (le : d ≤ later) :
    check_c18dfeedc321_55 later := reached_later h le
example : ¬ check_c18dfeedc321_55 20240930 ∧ check_c18dfeedc321_55 20241001 := by
  unfold check_c18dfeedc321_55 reached
  decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第五十三条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e4dea7042cf_53 := reached 20190301
theorem rule_7e4dea7042cf_53 (d : Nat) (h : check_7e4dea7042cf_53 d) (later : Nat) (le : d ≤ later) :
    check_7e4dea7042cf_53 later := reached_later h le
example : ¬ check_7e4dea7042cf_53 20190228 ∧ check_7e4dea7042cf_53 20190301 := by
  unfold check_7e4dea7042cf_53 reached
  decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第五十八条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26073ceee461_58 := reached 20161201
theorem rule_26073ceee461_58 (d : Nat) (h : check_26073ceee461_58 d) (later : Nat) (le : d ≤ later) :
    check_26073ceee461_58 later := reached_later h le
example : ¬ check_26073ceee461_58 20161130 ∧ check_26073ceee461_58 20161201 := by
  unfold check_26073ceee461_58 reached
  decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第四十二条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b01603cd0151_42 := reached 20140101
theorem rule_b01603cd0151_42 (d : Nat) (h : check_b01603cd0151_42 d) (later : Nat) (le : d ≤ later) :
    check_b01603cd0151_42 later := reached_later h le
example : ¬ check_b01603cd0151_42 20131231 ∧ check_b01603cd0151_42 20140101 := by
  unfold check_b01603cd0151_42 reached
  decide

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二十五条（节选）　本条例自1999年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_218386b4a27e_25 := reached 19990501
theorem rule_218386b4a27e_25 (d : Nat) (h : check_218386b4a27e_25 d) (later : Nat) (le : d ≤ later) :
    check_218386b4a27e_25 later := reached_later h le
example : ¬ check_218386b4a27e_25 19990430 ∧ check_218386b4a27e_25 19990501 := by
  unfold check_218386b4a27e_25 reached
  decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第六十三条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1d4b77b5a38_63 := reached 20200201
theorem rule_e1d4b77b5a38_63 (d : Nat) (h : check_e1d4b77b5a38_63 d) (later : Nat) (le : d ≤ later) :
    check_e1d4b77b5a38_63 later := reached_later h le
example : ¬ check_e1d4b77b5a38_63 20200131 ∧ check_e1d4b77b5a38_63 20200201 := by
  unfold check_e1d4b77b5a38_63 reached
  decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第四十五条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee7cbd50941c_45 := reached 20210201
theorem rule_ee7cbd50941c_45 (d : Nat) (h : check_ee7cbd50941c_45 d) (later : Nat) (le : d ≤ later) :
    check_ee7cbd50941c_45 later := reached_later h le
example : ¬ check_ee7cbd50941c_45 20210131 ∧ check_ee7cbd50941c_45 20210201 := by
  unfold check_ee7cbd50941c_45 reached
  decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第三十三条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efcd18cdaea5_33 := reached 20041201
theorem rule_efcd18cdaea5_33 (d : Nat) (h : check_efcd18cdaea5_33 d) (later : Nat) (le : d ≤ later) :
    check_efcd18cdaea5_33 later := reached_later h le
example : ¬ check_efcd18cdaea5_33 20041130 ∧ check_efcd18cdaea5_33 20041201 := by
  unfold check_efcd18cdaea5_33 reached
  decide

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第二十三条（节选）　本规定自2006年3月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86919fe9a9e0_23 := reached 20060301
theorem rule_86919fe9a9e0_23 (d : Nat) (h : check_86919fe9a9e0_23 d) (later : Nat) (le : d ≤ later) :
    check_86919fe9a9e0_23 later := reached_later h le
example : ¬ check_86919fe9a9e0_23 20060228 ∧ check_86919fe9a9e0_23 20060301 := by
  unfold check_86919fe9a9e0_23 reached
  decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第六十四条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de04d8fbddfd_64 := reached 20090801
theorem rule_de04d8fbddfd_64 (d : Nat) (h : check_de04d8fbddfd_64 d) (later : Nat) (le : d ≤ later) :
    check_de04d8fbddfd_64 later := reached_later h le
example : ¬ check_de04d8fbddfd_64 20090731 ∧ check_de04d8fbddfd_64 20090801 := by
  unfold check_de04d8fbddfd_64 reached
  decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第五十五条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf2c6b460b4e_55 := reached 20040301
theorem rule_bf2c6b460b4e_55 (d : Nat) (h : check_bf2c6b460b4e_55 d) (later : Nat) (le : d ≤ later) :
    check_bf2c6b460b4e_55 later := reached_later h le
example : ¬ check_bf2c6b460b4e_55 20040229 ∧ check_bf2c6b460b4e_55 20040301 := by
  unfold check_bf2c6b460b4e_55 reached
  decide

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第二十四条（节选）　本规定自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ae5cfdd4786_24 := reached 20050301
theorem rule_0ae5cfdd4786_24 (d : Nat) (h : check_0ae5cfdd4786_24 d) (later : Nat) (le : d ≤ later) :
    check_0ae5cfdd4786_24 later := reached_later h le
example : ¬ check_0ae5cfdd4786_24 20050228 ∧ check_0ae5cfdd4786_24 20050301 := by
  unfold check_0ae5cfdd4786_24 reached
  decide

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十七条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78a127bf9176_37 := reached 20201001
theorem rule_78a127bf9176_37 (d : Nat) (h : check_78a127bf9176_37 d) (later : Nat) (le : d ≤ later) :
    check_78a127bf9176_37 later := reached_later h le
example : ¬ check_78a127bf9176_37 20200930 ∧ check_78a127bf9176_37 20201001 := by
  unfold check_78a127bf9176_37 reached
  decide

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第二十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fa3009e1518_27 := reached 20220101
theorem rule_9fa3009e1518_27 (d : Nat) (h : check_9fa3009e1518_27 d) (later : Nat) (le : d ≤ later) :
    check_9fa3009e1518_27 later := reached_later h le
example : ¬ check_9fa3009e1518_27 20211231 ∧ check_9fa3009e1518_27 20220101 := by
  unfold check_9fa3009e1518_27 reached
  decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第五十条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dc5c5065217_50 := reached 20120301
theorem rule_9dc5c5065217_50 (d : Nat) (h : check_9dc5c5065217_50 d) (later : Nat) (le : d ≤ later) :
    check_9dc5c5065217_50 later := reached_later h le
example : ¬ check_9dc5c5065217_50 20120229 ∧ check_9dc5c5065217_50 20120301 := by
  unfold check_9dc5c5065217_50 reached
  decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第四十五条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6737056e579_45 := reached 20070101
theorem rule_c6737056e579_45 (d : Nat) (h : check_c6737056e579_45 d) (later : Nat) (le : d ≤ later) :
    check_c6737056e579_45 later := reached_later h le
example : ¬ check_c6737056e579_45 20061231 ∧ check_c6737056e579_45 20070101 := by
  unfold check_c6737056e579_45 reached
  decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第四十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_537a7c9d3a5a_40 := reached 20210101
theorem rule_537a7c9d3a5a_40 (d : Nat) (h : check_537a7c9d3a5a_40 d) (later : Nat) (le : d ≤ later) :
    check_537a7c9d3a5a_40 later := reached_later h le
example : ¬ check_537a7c9d3a5a_40 20201231 ∧ check_537a7c9d3a5a_40 20210101 := by
  unfold check_537a7c9d3a5a_40 reached
  decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第四十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4025f028eb97_43 := reached 20220501
theorem rule_4025f028eb97_43 (d : Nat) (h : check_4025f028eb97_43 d) (later : Nat) (le : d ≤ later) :
    check_4025f028eb97_43 later := reached_later h le
example : ¬ check_4025f028eb97_43 20220430 ∧ check_4025f028eb97_43 20220501 := by
  unfold check_4025f028eb97_43 reached
  decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第三十五条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e29b95f24a95_35 := reached 20201201
theorem rule_e29b95f24a95_35 (d : Nat) (h : check_e29b95f24a95_35 d) (later : Nat) (le : d ≤ later) :
    check_e29b95f24a95_35 later := reached_later h le
example : ¬ check_e29b95f24a95_35 20201130 ∧ check_e29b95f24a95_35 20201201 := by
  unfold check_e29b95f24a95_35 reached
  decide

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第三十二条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a98621ecafb_32 := reached 20030101
theorem rule_5a98621ecafb_32 (d : Nat) (h : check_5a98621ecafb_32 d) (later : Nat) (le : d ≤ later) :
    check_5a98621ecafb_32 later := reached_later h le
example : ¬ check_5a98621ecafb_32 20021231 ∧ check_5a98621ecafb_32 20030101 := by
  unfold check_5a98621ecafb_32 reached
  decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第五十六条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70211215ceab_56 := reached 20171001
theorem rule_70211215ceab_56 (d : Nat) (h : check_70211215ceab_56 d) (later : Nat) (le : d ≤ later) :
    check_70211215ceab_56 later := reached_later h le
example : ¬ check_70211215ceab_56 20170930 ∧ check_70211215ceab_56 20171001 := by
  unfold check_70211215ceab_56 reached
  decide

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a377b3df02c0_34 := reached 20210701
theorem rule_a377b3df02c0_34 (d : Nat) (h : check_a377b3df02c0_34 d) (later : Nat) (le : d ≤ later) :
    check_a377b3df02c0_34 later := reached_later h le
example : ¬ check_a377b3df02c0_34 20210630 ∧ check_a377b3df02c0_34 20210701 := by
  unfold check_a377b3df02c0_34 reached
  decide

end LocalLaw.Supplement
