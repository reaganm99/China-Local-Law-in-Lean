import Std

/- 《鞍山市住房公积金管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例»

/- 原文
第四条　本市行政区域内的下列单位（以下统称单位）应当为其在职职工缴存住房公积金：
（一）国家机关、事业单位；
（二）国有企业、城镇集体企业；
（三）城镇私营企业及其他城镇企业或者经济组织；
（四）社会团体、民办非企业单位；
（五）外国和港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构。
-/

/- 单位为在职职工缴存住房公积金。在本市行政区域内的列明单位应为在职职工缴存。第五项还要求外地或境外企业、组织的分支机构或者代表机构常驻本市。 -/
inductive UnitKind where
  | publicBody
  | stateOrUrbanCollectiveEnterprise
  | urbanEnterpriseOrEconomicOrganization
  | associationOrNonEnterpriseUnit
  | outsideBranchOrRepresentativeOffice
  | other

def coveredUnit (kind : UnitKind) (permanentlyBasedInCity : Bool) : Bool :=
  match kind with
  | .outsideBranchOrRepresentativeOffice => permanentlyBasedInCity
  | .other => false
  | _ => true

def mustContribute (kind : UnitKind) (inCity currentEmployee permanentlyBasedInCity : Bool) : Bool :=
  inCity && currentEmployee && coveredUnit kind permanentlyBasedInCity

theorem outsideOfficeCoverage (currentEmployee permanentlyBasedInCity : Bool) :
    mustContribute .outsideBranchOrRepresentativeOffice true currentEmployee permanentlyBasedInCity =
      (currentEmployee && permanentlyBasedInCity) := by
  rfl

example : mustContribute .outsideBranchOrRepresentativeOffice true true true = true := by decide
example : mustContribute .outsideBranchOrRepresentativeOffice true true false = false := by decide
example : mustContribute .publicBody true false false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例»
