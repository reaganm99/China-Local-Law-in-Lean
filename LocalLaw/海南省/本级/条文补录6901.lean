import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十条（节选）　已经确定的最小下泄流量不得擅自减少。
擅自行为禁止核对
-/
def check_d858a1088755_10 : Rule :=
  ⟨"已经确定的最小下泄流量不得擅自", "", none, true, "减少"⟩
theorem rule_d858a1088755_10 (e : Evidence) :
    review check_d858a1088755_10 e = .triggered ↔ triggered check_d858a1088755_10 e :=
  triggered_iff check_d858a1088755_10 e
example : tests check_d858a1088755_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十四条（节选）　已经确定的最小下泄流量不得擅自减少。
擅自行为禁止核对
-/
def check_85a1932dad39_24 : Rule :=
  ⟨"已经确定的最小下泄流量不得擅自", "", none, true, "减少"⟩
theorem rule_85a1932dad39_24 (e : Evidence) :
    review check_85a1932dad39_24 e = .triggered ↔ triggered check_85a1932dad39_24 e :=
  triggered_iff check_85a1932dad39_24 e
example : tests check_85a1932dad39_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第六条（节选）　在城乡公共供水管网覆盖的区域，禁止擅自新建、改建、扩建自备水源，
擅自行为禁止核对
-/
def check_f50b929bac03_6 : Rule :=
  ⟨"在城乡公共供水管网覆盖的区域，禁止擅自", "", none, true, "新建、改建、扩建自备水源"⟩
theorem rule_f50b929bac03_6 (e : Evidence) :
    review check_f50b929bac03_6 e = .triggered ↔ triggered check_f50b929bac03_6 e :=
  triggered_iff check_f50b929bac03_6 e
example : tests check_f50b929bac03_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二十五条（节选）　未经宗教事务部门批准，旅游景区内不得设立宗教活动场所。
明示同意或批准门槛核对
-/
def check_1b2cdf90fd3b_25 : Rule :=
  ⟨"未经宗教事务部门批准，旅游景区内不得", "宗教事务部门", (some .approval), false, "设立宗教活动场所"⟩
theorem rule_1b2cdf90fd3b_25 (e : Evidence) :
    review check_1b2cdf90fd3b_25 e = .triggered ↔ triggered check_1b2cdf90fd3b_25 e :=
  triggered_iff check_1b2cdf90fd3b_25 e
example : tests check_1b2cdf90fd3b_25 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
