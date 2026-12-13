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

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_599152f2ac93_26 := reached 20230101
theorem rule_599152f2ac93_26 (d : Nat) (h : check_599152f2ac93_26 d) (later : Nat) (le : d ≤ later) :
    check_599152f2ac93_26 later := reached_later h le
example : ¬ check_599152f2ac93_26 20221231 ∧ check_599152f2ac93_26 20230101 := by
  unfold check_599152f2ac93_26 reached
  decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十九条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13b9d075f0b8_29 := reached 20180301
theorem rule_13b9d075f0b8_29 (d : Nat) (h : check_13b9d075f0b8_29 d) (later : Nat) (le : d ≤ later) :
    check_13b9d075f0b8_29 later := reached_later h le
example : ¬ check_13b9d075f0b8_29 20180228 ∧ check_13b9d075f0b8_29 20180301 := by
  unfold check_13b9d075f0b8_29 reached
  decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第四十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7005fb61a04_44 := reached 20210701
theorem rule_b7005fb61a04_44 (d : Nat) (h : check_b7005fb61a04_44 d) (later : Nat) (le : d ≤ later) :
    check_b7005fb61a04_44 later := reached_later h le
example : ¬ check_b7005fb61a04_44 20210630 ∧ check_b7005fb61a04_44 20210701 := by
  unfold check_b7005fb61a04_44 reached
  decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d830d133f043_58 (published day : Nat) := reached published day
theorem rule_d830d133f043_58 (published d later : Nat) (h : check_d830d133f043_58 published d) (le : d ≤ later) :
    check_d830d133f043_58 published later := reached_later h le
example : ¬ check_d830d133f043_58 20240229 20240228 := by
  unfold check_d830d133f043_58 reached
  decide
example : check_d830d133f043_58 20240229 20240229 ∧ check_d830d133f043_58 20240229 20240301 := by
  unfold check_d830d133f043_58 reached
  decide

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第二十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5846782de0c8_26 := reached 20200101
theorem rule_5846782de0c8_26 (d : Nat) (h : check_5846782de0c8_26 d) (later : Nat) (le : d ≤ later) :
    check_5846782de0c8_26 later := reached_later h le
example : ¬ check_5846782de0c8_26 20191231 ∧ check_5846782de0c8_26 20200101 := by
  unfold check_5846782de0c8_26 reached
  decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第三十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_982e4f2c8726_34 := reached 20170101
theorem rule_982e4f2c8726_34 (d : Nat) (h : check_982e4f2c8726_34 d) (later : Nat) (le : d ≤ later) :
    check_982e4f2c8726_34 later := reached_later h le
example : ¬ check_982e4f2c8726_34 20161231 ∧ check_982e4f2c8726_34 20170101 := by
  unfold check_982e4f2c8726_34 reached
  decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第四十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7d352b9b692_46 := reached 20220101
theorem rule_e7d352b9b692_46 (d : Nat) (h : check_e7d352b9b692_46 d) (later : Nat) (le : d ≤ later) :
    check_e7d352b9b692_46 later := reached_later h le
example : ¬ check_e7d352b9b692_46 20211231 ∧ check_e7d352b9b692_46 20220101 := by
  unfold check_e7d352b9b692_46 reached
  decide

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第十七条（节选）　本规定自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_411f5f8d79e5_17 := reached 20220501
theorem rule_411f5f8d79e5_17 (d : Nat) (h : check_411f5f8d79e5_17 d) (later : Nat) (le : d ≤ later) :
    check_411f5f8d79e5_17 later := reached_later h le
example : ¬ check_411f5f8d79e5_17 20220430 ∧ check_411f5f8d79e5_17 20220501 := by
  unfold check_411f5f8d79e5_17 reached
  decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三十六条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fa2ea23285b_36 := reached 20170501
theorem rule_1fa2ea23285b_36 (d : Nat) (h : check_1fa2ea23285b_36 d) (later : Nat) (le : d ≤ later) :
    check_1fa2ea23285b_36 later := reached_later h le
example : ¬ check_1fa2ea23285b_36 20170430 ∧ check_1fa2ea23285b_36 20170501 := by
  unfold check_1fa2ea23285b_36 reached
  decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96feec3a0e45_50 (published day : Nat) := reached published day
theorem rule_96feec3a0e45_50 (published d later : Nat) (h : check_96feec3a0e45_50 published d) (le : d ≤ later) :
    check_96feec3a0e45_50 published later := reached_later h le
example : ¬ check_96feec3a0e45_50 20240229 20240228 := by
  unfold check_96feec3a0e45_50 reached
  decide
example : check_96feec3a0e45_50 20240229 20240229 ∧ check_96feec3a0e45_50 20240229 20240301 := by
  unfold check_96feec3a0e45_50 reached
  decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40bd46e35bce_59 := reached 20200301
theorem rule_40bd46e35bce_59 (d : Nat) (h : check_40bd46e35bce_59 d) (later : Nat) (le : d ≤ later) :
    check_40bd46e35bce_59 later := reached_later h le
example : ¬ check_40bd46e35bce_59 20200229 ∧ check_40bd46e35bce_59 20200301 := by
  unfold check_40bd46e35bce_59 reached
  decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bfcc3faa787_27 := reached 20190501
theorem rule_3bfcc3faa787_27 (d : Nat) (h : check_3bfcc3faa787_27 d) (later : Nat) (le : d ≤ later) :
    check_3bfcc3faa787_27 later := reached_later h le
example : ¬ check_3bfcc3faa787_27 20190430 ∧ check_3bfcc3faa787_27 20190501 := by
  unfold check_3bfcc3faa787_27 reached
  decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第二十一条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63cf93276334_21 := reached 20190301
theorem rule_63cf93276334_21 (d : Nat) (h : check_63cf93276334_21 d) (later : Nat) (le : d ≤ later) :
    check_63cf93276334_21 later := reached_later h le
example : ¬ check_63cf93276334_21 20190228 ∧ check_63cf93276334_21 20190301 := by
  unfold check_63cf93276334_21 reached
  decide

end LocalLaw.Supplement
