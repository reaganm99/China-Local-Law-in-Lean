import Std

/- 《常州市城市绿化条例》
常州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
-/

namespace LocalLaw.«江苏省».«常州市».«常州市城市绿化条例»

/- 原文
第十条　城市居住区和单位的绿地指标，不低于国家和省的规定。
城市重要地区和主要景观道路、河道两侧新建建设项目，应当在建设项目沿道路、河道一侧设置一定面积的集中绿地。具体办法由市城市绿化主管部门会同市自然资源和规划主管部门另行制定。
-/

/- 城市居住区和单位的绿地指标。将国家和省的最低指标分别作为同一单位下的数值下限。 -/
def meetsGreenMinima (actual national provincial : Nat) : Prop :=
  national ≤ actual ∧ provincial ≤ actual

theorem green_indicator_meets_both_minima {actual national provincial : Nat}
    (h : meetsGreenMinima actual national provincial) :
    national ≤ actual ∧ provincial ≤ actual :=
  ⟨h.1, h.2⟩

example : meetsGreenMinima 35 30 35 := by unfold meetsGreenMinima; decide
example : ¬ meetsGreenMinima 34 30 35 := by unfold meetsGreenMinima; decide

/- 原文
第十六条　市、辖市（区）城市绿化主管部门应当会同相关部门，对十公顷以上公园绿地、主要景观道路、一公顷以上城市广场的绿化工程设计方案，组织专家论证，广泛听取公众意见，相关费用由城市绿化主管部门承担。
-/

/- 特定绿化工程设计方案。按公园绿地、主要景观道路、城市广场区分专家论证与征询公众意见的适用范围。面积以平方米计。 -/
inductive GreenEngineeringSite where
  | parkGreenSpace
  | mainScenicRoad
  | urbanPlaza
  | other

def requiresDesignReview (site : GreenEngineeringSite) (squareMetres : Nat) : Bool :=
  match site with
  | .parkGreenSpace => decide (100000 ≤ squareMetres)
  | .mainScenicRoad => true
  | .urbanPlaza => decide (10000 ≤ squareMetres)
  | .other => false

theorem plaza_at_one_hectare_requires_review {squareMetres : Nat}
    (h : 10000 ≤ squareMetres) :
    requiresDesignReview .urbanPlaza squareMetres = true := by
  simp [requiresDesignReview, h]

example : requiresDesignReview .parkGreenSpace 100000 = true := by decide
example : requiresDesignReview .parkGreenSpace 99999 = false := by decide
example : requiresDesignReview .mainScenicRoad 0 = true := rfl

end LocalLaw.«江苏省».«常州市».«常州市城市绿化条例»
