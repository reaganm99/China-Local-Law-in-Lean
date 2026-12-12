import Std

/-
《北京市实施《中华人民共和国气象法》办法》 · 2005年12月1日通过，2019年7月26日修正
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
-/

namespace LocalLaw.«北京市».«气象法实施办法»

/- 原文
第五条  市和区气象主管机构在上级气象主管机构和本级人民政府的领导下，负责本行政区域内的气象工作。未设置气象主管机构的区，其气象工作由市气象主管机构负责。

发展改革、财政、规划自然资源、住房城乡建设、水务、公安、应急管理、广播电视、通信等部门应当按照各自的职责做好与气象相关的工作。
-/

-- 仅建模第一款的区内气象工作主管机构，既有区级机构与未设区级机构两种情形分别处理。
inductive MeteorologicalAgency
  | city
  | district
  deriving DecidableEq

def responsibleDistrictAgency (hasDistrictAgency : Bool) : MeteorologicalAgency :=
  if hasDistrictAgency then .district else .city

theorem cityResponsibleWithoutDistrictAgency :
    responsibleDistrictAgency false = .city := rfl

example : responsibleDistrictAgency true = .district := rfl
example : responsibleDistrictAgency true ≠ .city := by decide

end LocalLaw.«北京市».«气象法实施办法»
