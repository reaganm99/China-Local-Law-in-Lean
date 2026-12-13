import Std

/- 《衡水市生态环境教育促进条例》
衡水市人民代表大会常务委员会 · 索引公布日 2019-12-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市生态环境教育促进条例»

/- 原文
第二十三条　排放污染物单位的负责人、环境保护管理人员以及防治污染设施运行管理部门的责任人，每年应当接受由生态环境主管部门组织的生态环境教育培训。其中重点排污单位的负责人、环境保护管理人员以及防治污染设施运行管理部门责任人接受生态环境教育培训每年不得少于8学时。
-/

/- 重点排污单位年度教育最低学时。对条文所列人员计算生态环境主管部门组织的培训学时 -/
def AnnualHoursSatisfied (keyUnit listedRole : Bool) (hours : Nat) : Prop :=
  (keyUnit = true ∧ listedRole = true) ∧ 8 ≤ hours

theorem annualHoursAtLeastEight (hours : Nat) :
    AnnualHoursSatisfied true true hours ↔ 8 ≤ hours := by
  simp [AnnualHoursSatisfied]

example : AnnualHoursSatisfied true true 8 := by unfold AnnualHoursSatisfied; decide
example : ¬ AnnualHoursSatisfied true true 7 := by unfold AnnualHoursSatisfied; decide

/- 原文
第二十六条　县（市、区）人民政府应当在本行政区域内确定一个以上生态环境教育基地，定期向公众免费开放。
国家机关、社会团体、企业事业单位、其他组织和个人可以依托衡水湖生态环境教育基地，组织开展生物多样性、生态平衡等生态环境教育活动。
鼓励、引导、支持在下列单位或者场所创建生态环境教育基地：
（一）植物园、科技馆、文化馆、图书馆、博物馆；
（二）自然保护区、风景名胜区；
（三）生态农业示范项目园区；
（四）清洁生产、循环经济、工业污染防治示范工程或者单位；
（五）具有生态环境保护示范作用的科研院所以及实验室；
（六）其他适于开展生态环境教育的单位或者场所。
-/

/- 第一款政府教育基地公共开放。县市区应在本行政区域内确定至少一个教育基地并定期向公众免费开放 -/
def PublicBaseRequirement (localBaseCount : Nat) (regularFreePublicAccess : Bool) : Prop :=
  1 ≤ localBaseCount ∧ regularFreePublicAccess = true

theorem regularFreeAccessRequired (localBaseCount : Nat) :
    ¬ PublicBaseRequirement localBaseCount false := by
  simp [PublicBaseRequirement]

example : PublicBaseRequirement 1 true := by unfold PublicBaseRequirement; decide
example : ¬ PublicBaseRequirement 0 true := by unfold PublicBaseRequirement; decide

end LocalLaw.«河北省».«衡水市».«衡水市生态环境教育促进条例»
