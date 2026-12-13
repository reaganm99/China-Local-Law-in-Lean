import Std

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国台湾同胞投资保护法》办法»

/- 原文
第九条　台湾同胞投资企业依法进行经营管理活动，其经营管理的自主权不受干涉。
-/

/- 合法经营管理的自主权。台湾同胞投资企业依法经营管理，其自主权不受干涉 -/
def taiwanInvestmentBusinessAutonomy (taiwanInvestedEnterprise lawfulBusinessManagement : Bool) : Bool :=
  taiwanInvestedEnterprise && lawfulBusinessManagement

theorem taiwanInvestmentBusinessAutonomyBoundary :
    taiwanInvestmentBusinessAutonomy true true = true ∧ taiwanInvestmentBusinessAutonomy true false = false := by decide

example : taiwanInvestmentBusinessAutonomy true true = true := by decide
example : taiwanInvestmentBusinessAutonomy true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国台湾同胞投资保护法》办法»
