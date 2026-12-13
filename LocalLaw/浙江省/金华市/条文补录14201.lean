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

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十九条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_caf39de3900f_39 := reached 20191001
theorem rule_caf39de3900f_39 (d : Nat) (h : check_caf39de3900f_39 d) (later : Nat) (le : d ≤ later) :
    check_caf39de3900f_39 later := reached_later h le
example : ¬ check_caf39de3900f_39 20190930 ∧ check_caf39de3900f_39 20191001 := by
  unfold check_caf39de3900f_39 reached
  decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第三十条（节选）　本规定自2018年12月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b009fa80391_30 := reached 20181231
theorem rule_4b009fa80391_30 (d : Nat) (h : check_4b009fa80391_30 d) (later : Nat) (le : d ≤ later) :
    check_4b009fa80391_30 later := reached_later h le
example : ¬ check_4b009fa80391_30 20181230 ∧ check_4b009fa80391_30 20181231 := by
  unfold check_4b009fa80391_30 reached
  decide

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第二十五条（节选）　本条例自2018年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d597e9f794cd_25 := reached 20180605
theorem rule_d597e9f794cd_25 (d : Nat) (h : check_d597e9f794cd_25 d) (later : Nat) (le : d ≤ later) :
    check_d597e9f794cd_25 later := reached_later h le
example : ¬ check_d597e9f794cd_25 20180604 ∧ check_d597e9f794cd_25 20180605 := by
  unfold check_d597e9f794cd_25 reached
  decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b09218cc756_69 (published day : Nat) := reached published day
theorem rule_9b09218cc756_69 (published d later : Nat) (h : check_9b09218cc756_69 published d) (le : d ≤ later) :
    check_9b09218cc756_69 published later := reached_later h le
example : ¬ check_9b09218cc756_69 20240229 20240228 := by
  unfold check_9b09218cc756_69 reached
  decide
example : check_9b09218cc756_69 20240229 20240229 ∧ check_9b09218cc756_69 20240229 20240301 := by
  unfold check_9b09218cc756_69 reached
  decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第二十四条（节选）　本规定自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51bfe6fd98bd_24 := reached 20190501
theorem rule_51bfe6fd98bd_24 (d : Nat) (h : check_51bfe6fd98bd_24 d) (later : Nat) (le : d ≤ later) :
    check_51bfe6fd98bd_24 later := reached_later h le
example : ¬ check_51bfe6fd98bd_24 20190430 ∧ check_51bfe6fd98bd_24 20190501 := by
  unfold check_51bfe6fd98bd_24 reached
  decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第四十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76c62f684cd1_43 := reached 20210501
theorem rule_76c62f684cd1_43 (d : Nat) (h : check_76c62f684cd1_43 d) (later : Nat) (le : d ≤ later) :
    check_76c62f684cd1_43 later := reached_later h le
example : ¬ check_76c62f684cd1_43 20210430 ∧ check_76c62f684cd1_43 20210501 := by
  unfold check_76c62f684cd1_43 reached
  decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二十七条（节选）　本规定自2020年8月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff0cf2901f4f_27 := reached 20200815
theorem rule_ff0cf2901f4f_27 (d : Nat) (h : check_ff0cf2901f4f_27 d) (later : Nat) (le : d ≤ later) :
    check_ff0cf2901f4f_27 later := reached_later h le
example : ¬ check_ff0cf2901f4f_27 20200814 ∧ check_ff0cf2901f4f_27 20200815 := by
  unfold check_ff0cf2901f4f_27 reached
  decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三十九条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_801df106f9dd_39 := reached 20190501
theorem rule_801df106f9dd_39 (d : Nat) (h : check_801df106f9dd_39 d) (later : Nat) (le : d ≤ later) :
    check_801df106f9dd_39 later := reached_later h le
example : ¬ check_801df106f9dd_39 20190430 ∧ check_801df106f9dd_39 20190501 := by
  unfold check_801df106f9dd_39 reached
  decide

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第十条（节选）　本规定自2020年9月12日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e03528d0807d_10 := reached 20200912
theorem rule_e03528d0807d_10 (d : Nat) (h : check_e03528d0807d_10 d) (later : Nat) (le : d ≤ later) :
    check_e03528d0807d_10 later := reached_later h le
example : ¬ check_e03528d0807d_10 20200911 ∧ check_e03528d0807d_10 20200912 := by
  unfold check_e03528d0807d_10 reached
  decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三十七条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e23f9250b2d_37 := reached 20170301
theorem rule_9e23f9250b2d_37 (d : Nat) (h : check_9e23f9250b2d_37 d) (later : Nat) (le : d ≤ later) :
    check_9e23f9250b2d_37 later := reached_later h le
example : ¬ check_9e23f9250b2d_37 20170228 ∧ check_9e23f9250b2d_37 20170301 := by
  unfold check_9e23f9250b2d_37 reached
  decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第五十三条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d30557dfcb1_53 := reached 20220601
theorem rule_9d30557dfcb1_53 (d : Nat) (h : check_9d30557dfcb1_53 d) (later : Nat) (le : d ≤ later) :
    check_9d30557dfcb1_53 later := reached_later h le
example : ¬ check_9d30557dfcb1_53 20220531 ∧ check_9d30557dfcb1_53 20220601 := by
  unfold check_9d30557dfcb1_53 reached
  decide

end LocalLaw.Supplement
