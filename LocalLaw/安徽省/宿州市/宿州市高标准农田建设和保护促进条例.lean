import Std

/- 《宿州市高标准农田建设和保护促进条例》
宿州市人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市高标准农田建设和保护促进条例»

/- 原文
第九条　县（区）人民政府农业农村、自然资源和规划、交通运输、水利、林业、电力等部门和单位，对高标准农田建设项目和项目区内的土地整理、农田水利、农田防护林、农田输配电、道路交通等涉农项目的规划、建设，应当相互协调。
-/

/- 建设项目协调。取县区部门和单位对建设项目及项目区涉农项目相互协调的程序职责，分别建模规划协调和建设协调。 -/
def dutiesRequireConstructionCoordinationCheck (planningCoordination constructionCoordination : Bool) : Bool :=
  planningCoordination && constructionCoordination

theorem dutiesRequireConstructionCoordination (planningCoordination constructionCoordination : Bool) :
    dutiesRequireConstructionCoordinationCheck planningCoordination constructionCoordination = true → constructionCoordination = true := by
  intro h
  simp only [dutiesRequireConstructionCoordinationCheck, Bool.and_eq_true] at h
  exact h.2

example : dutiesRequireConstructionCoordinationCheck true true = true := by decide

example : dutiesRequireConstructionCoordinationCheck true false = false := by decide

end LocalLaw.«安徽省».«宿州市».«宿州市高标准农田建设和保护促进条例»
