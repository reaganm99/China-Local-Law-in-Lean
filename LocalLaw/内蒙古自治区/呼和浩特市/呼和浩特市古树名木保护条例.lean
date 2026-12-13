import Std

/- 《呼和浩特市古树名木保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-06-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市古树名木保护条例»

/- 原文
第二十条　散生古树名木的保护范围为树冠垂直投影向外五米，树冠偏斜的，还应按根系生长的实际，设置相应的保护范围。古树群的保护范围为林缘向外五米。
古树名木保护范围内不得实施挖坑取土、使用明火、焚烧、排放烟气、堆放重物、倾倒易燃易爆物品或者有毒有害物质及融雪剂、铺设非通透性硬化地面及其他损害古树名木生长环境的行为。
对古树名木保护范围的土壤，应当采取措施保持透水、透气性。
-/

/- 古树名木保护范围划定。散生古树名木以树冠垂直投影为基准，古树群以林缘为基准，均向外五米；树冠偏斜的散生古树名木还应根据根系实际生长设置相应保护范围。 -/
inductive BoundaryReference where
  | canopyProjection | woodlandEdge
  deriving DecidableEq

inductive ProtectedTreeSubject where
  | individual (leaningCanopy : Bool)
  | grove

def boundaryReference : ProtectedTreeSubject → BoundaryReference
  | .individual _ => .canopyProjection
  | .grove => .woodlandEdge

def baseDistanceInMetres : Nat := 5

def requiresRootBasedDelineation : ProtectedTreeSubject → Bool
  | .individual leaningCanopy => leaningCanopy
  | .grove => false

theorem leaning_single_tree_requires_root_based_delineation
    (subject : ProtectedTreeSubject)
    (h : requiresRootBasedDelineation subject = true) :
    subject = .individual true ∧ boundaryReference subject = .canopyProjection := by
  cases subject with
  | individual leaningCanopy =>
    cases leaningCanopy <;> simp_all [requiresRootBasedDelineation, boundaryReference]
  | grove => simp [requiresRootBasedDelineation] at h

example : requiresRootBasedDelineation (.individual true) = true := by decide
example : requiresRootBasedDelineation (.individual false) = false := by decide
example : boundaryReference .grove = .woodlandEdge := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市古树名木保护条例»
