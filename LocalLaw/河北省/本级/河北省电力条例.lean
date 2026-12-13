import Std

/- 《河北省电力条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-07-29，施行日 2025-07-29
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
-/

namespace LocalLaw.«河北省».«本级».«河北省电力条例»

/- 原文
第五条　县级以上人民政府电力管理部门按照规定权限负责本行政区域内的电力规划与建设、生产与运行、供应与使用和电力设施保护的监督管理工作。
县级以上人民政府其他有关部门按照职责分工做好电力发展相关工作。
-/

/- 第一款电力管理部门的监督管理职责。县级以上政府电力管理部门在本行政区域内按规定权限实施列举事项的监督管理 -/
def powerOversightDuty (countyLevelOrHigher powerDept withinRegion withinAuthority : Bool) : Bool :=
  countyLevelOrHigher && powerDept && withinRegion && withinAuthority

theorem outsideRegionFails (level department authority : Bool) :
    powerOversightDuty level department false authority = false := by
  simp [powerOversightDuty]

example : powerOversightDuty true true true true = true := by decide
example : powerOversightDuty true true true false = false := by decide

/- 原文
第三十条　在电力供需不平衡的情况下，县级以上人民政府电力管理部门和供电企业可以通过电力需求响应机制，采用市场化手段引导用户主动增加或者减少用电负荷，实现削峰填谷，提高电力系统灵活性，促进新能源电力消纳。对参与需求响应的用户，按照规定给予补偿。
-/

/- 需求响应补偿。参与需求响应且符合补偿规定的用户应获补偿 -/
def demandResponseCompensation (participated meetsCompensationRules : Bool) : Bool :=
  participated && meetsCompensationRules

theorem noCompensationTriggerWithoutParticipation (meetsRules : Bool) :
    demandResponseCompensation false meetsRules = false := by
  rfl

example : demandResponseCompensation true true = true := by decide
example : demandResponseCompensation false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省电力条例»
