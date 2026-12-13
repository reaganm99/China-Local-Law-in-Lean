import Std

/- 《厦门市农村集体财务审计条例》
厦门市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市农村集体财务审计条例»

/- 原文
第三条　市、区农业行政主管部门负责本行政区域内的农村集体财务审计工作，其设立的农村集体财务审计机构（以下简称农村审计机构）承担具体审计事项。
农村集体财务审计工作接受市、区审计机关的业务指导、监督。
-/

/- 具体审计事项的承办机构。市、区农业行政主管部门设立的农村集体财务审计机构承担具体审计事项 -/
def handlesSpecificAudit (actor : String) : Bool := ["市农村集体财务审计机构", "区农村集体财务审计机构"].contains actor

theorem guidanceAgencyIsNotSpecificAuditHandler : handlesSpecificAudit "区审计机关" = false := by decide

example : handlesSpecificAudit "区农村集体财务审计机构" = true := by decide
example : handlesSpecificAudit "市审计机关" = false := by decide

/- 原文
第二十三条　被审计单位有本条例第二十条、第二十一条、第二十二条所列行为的，村民会议、村民代表会议可依法对其直接负责的主管人员和其他直接责任人员撤销、罢免其职务。
-/

/- 村民会议、村民代表会议的撤销罢免条件。被审计单位有第二十条至第二十二条所列行为时，有关会议可依法撤销或罢免直接责任人员职务 -/
def mayRemoveResponsibleOfficer (listedConduct directResponsibility properMeeting lawfulProcedure : Bool) : Bool := listedConduct && directResponsibility && properMeeting && lawfulProcedure

theorem removalRequiresDirectResponsibility (conduct meeting procedure : Bool) : mayRemoveResponsibleOfficer conduct false meeting procedure = false := by cases conduct <;> cases meeting <;> cases procedure <;> decide

example : mayRemoveResponsibleOfficer true true true true = true := by decide
example : mayRemoveResponsibleOfficer true false true true = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市农村集体财务审计条例»
