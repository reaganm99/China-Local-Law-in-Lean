import Std

/- 《南通市轨道交通条例》
南通市人民代表大会常务委员会 · 索引公布日 2021-12-14，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
-/

namespace LocalLaw.«江苏省».«南通市».«南通市轨道交通条例»

/- 原文
第十五条　轨道交通建设需要使用地表、地上或者地下空间的，相邻建（构）筑物和土地的所有权人、使用权人应当提供必要的便利。
轨道交通建设使用地表、地上或者地下空间的，不得危及相邻不动产的安全，应当尽量避免对相邻的不动产权利人造成损害。
通道、出入口、通风亭和冷却塔等轨道交通设施需要与周边物业结合建设的，由轨道交通经营单位与周边物业所有权人或者使用权人协商解决。需要经有关主管部门批准的，依法办理批准手续。
-/

/- 第三款结合周边物业建设的手续。需要结合周边物业建设的设施由经营单位与周边物业权利人协商，需要主管部门批准时还须办理批准手续。 -/
def JointBuildProcedures (needsJointBuild needsApproval negotiated approved : Bool) : Prop :=
  needsJointBuild = true → negotiated = true ∧ (needsApproval = true → approved = true)

theorem jointBuildRequiresNegotiationAndApproval (negotiated approved : Bool) :
    JointBuildProcedures true true negotiated approved ↔ negotiated = true ∧ approved = true := by
  simp [JointBuildProcedures]

example : JointBuildProcedures true false true false := by
  simp [JointBuildProcedures]

example : ¬ JointBuildProcedures true true true false := by
  simp [JointBuildProcedures]

/- 原文
第十九条　轨道交通工程建设涉及供电、供水、排水、供热、供气、通信等管线和建（构）筑物以及其他相关设施的，有关部门和产权单位应当根据轨道交通工程建设需要，及时、如实向轨道交通经营单位提供档案资料，并现场技术交底，配合勘察、施工，避免造成损坏。
建（构）筑物需要与轨道交通站点连通的，其所有权人应当征得轨道交通经营单位同意，依法办理相关手续，并承担相关费用。
-/

/- 第二款建构筑物接通站点。建构筑物需要与站点连通时，所有权人须征得经营单位同意、依法办理相关手续并承担相关费用。 -/
def StationConnectionDuties (needsConnection consent procedures costs : Bool) : Prop :=
  needsConnection = true → consent = true ∧ procedures = true ∧ costs = true

theorem stationConnectionCannotOmitConsent (procedures costs : Bool) :
    ¬ StationConnectionDuties true false procedures costs := by
  simp [StationConnectionDuties]

example : StationConnectionDuties true true true true := by
  simp [StationConnectionDuties]

example : ¬ StationConnectionDuties true true true false := by
  simp [StationConnectionDuties]

end LocalLaw.«江苏省».«南通市».«南通市轨道交通条例»
