import Std

/- 《承德市土壤污染防治条例》
承德市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
-/

namespace LocalLaw.«河北省».«承德市».«承德市土壤污染防治条例»

/- 原文
第八条　市人民政府生态环境主管部门应当会同农业农村、自然资源和规划、住房城乡建设、水务、卫生健康、林业和草原等主管部门，依法对建设用地、农用地等按规定开展监测，同时，各部门应当加强对滦河潮河流域、饮用水水源地等重点水源区域的土壤环境的监测，健全土壤环境监测网络。
监测结果应当作为环境执法、风险预警等环境管理的依据，生态环境主管部门发现异常情况应当及时进行调查处理。
-/

/- 监测结果的行政使用。选取环境执法、风险预警作为监测结果用途，并建模生态环境主管部门发现异常时的调查处理要求 -/
def monitoringFollowup (usedForEnforcement usedForWarning abnormal investigated handled : Bool) : Bool :=
  usedForEnforcement && usedForWarning && (!abnormal || (investigated && handled))

theorem investigation_without_handling_insufficient (enforcement warning : Bool) :
    monitoringFollowup enforcement warning true true false = false := by
  cases enforcement <;> cases warning <;> decide

example : monitoringFollowup true true true true true = true := by decide
example : monitoringFollowup true true true false true = false := by decide

/- 原文
第十六条　从事畜禽规模化养殖的单位和个人，应当按照有关规定收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水、沼渣、沼液等，将畜禽粪便、污水、沼渣、沼液等用做肥料的，应当与土地的消纳能力相适应，消除可能引起传染病的微生物，达到国家和省级有关技术规范和标准要求，防止土壤污染。
畜禽散养密集区所在地县、乡级人民政府负责组织对畜禽粪便污水进行分户收集、集中处理利用。
农业农村等主管部门应当加强对畜禽养殖废弃物综合利用的指导和服务，支持建设畜禽粪便污水处理、利用设施。
-/

/- 散养密集区组织责任。仅建模第二款，所在地县、乡级政府须组织分户收集和集中处理利用 -/
def localOrganizationCompliant (denseArea householdCollection centralizedHandlingAndUse : Bool) : Bool :=
  !denseArea || (householdCollection && centralizedHandlingAndUse)

theorem collection_alone_insufficient :
    localOrganizationCompliant true true false = false := by decide

example : localOrganizationCompliant true true true = true := by decide
example : localOrganizationCompliant true false true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市土壤污染防治条例»
