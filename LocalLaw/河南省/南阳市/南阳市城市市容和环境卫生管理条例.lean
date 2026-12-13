import Std

/- 《南阳市城市市容和环境卫生管理条例》
南阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与、社会监督的原则。
-/

/- 管理原则。管理实行统一领导、分级负责、属地管理、部门联动、公众参与和社会监督。 -/
def coversManagementPrinciples (unifiedLeadership tieredResponsibility territorialManagement agencyCoordination publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialManagement && agencyCoordination && publicParticipation && socialOversight

theorem coversManagementPrinciplesCases : coversManagementPrinciples true true true true true true = true ∧ coversManagementPrinciples true true true true false true = false := by decide

example : coversManagementPrinciples true true true true true true = true := by decide
example : coversManagementPrinciples true true true true false true = false := by decide

/- 原文
第十条　城市市容和环境卫生责任人应当在其责任区履行下列责任：
（一）保持市容整洁，对违规占道经营、店外经营和违规搭建、张贴、吊挂、堆放等行为予以劝阻、举报和投诉；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源，水域无明显聚集漂浮物和污染物；
（三）按照规定设置或者维护环境卫生设施，保持整洁、完好；
（四）及时清除积水、积雪、结冰；
（五）其他应当履行的城市市容和环境卫生责任。
-/

/- 责任区清除义务。责任人应当在责任区及时清除积水、积雪和结冰。 -/
def timelyWeatherCleanup (clearsWater clearsSnow clearsIce : Bool) : Bool :=
  clearsWater && clearsSnow && clearsIce

theorem timelyWeatherCleanupCases : timelyWeatherCleanup true true true = true ∧ timelyWeatherCleanup true true false = false := by decide

example : timelyWeatherCleanup true true true = true := by decide
example : timelyWeatherCleanup true true false = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市城市市容和环境卫生管理条例»
