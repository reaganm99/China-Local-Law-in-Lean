import Std

/- 《江苏省食品小作坊和食品摊贩管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
-/

namespace LocalLaw.«江苏省».«本级».«江苏省食品小作坊和食品摊贩管理条例»

/- 原文
第二十一条　食品小作坊应当在生产加工场所的显著位置明示营业执照、食品小作坊登记证、食品安全承诺书、从业人员健康证明和使用的食品添加剂目录。
-/

/- 食品小作坊在生产加工场所明示材料。场所显著位置应明示五项列举材料。 -/
def article21Display (prominent license registration pledge healthProof additiveList : Bool) : Bool :=
  prominent && license && registration && pledge && healthProof && additiveList

theorem article21_requires_additive_list (additiveList : Bool) :
    article21Display true true true true true additiveList = additiveList := by
  rfl

example : article21Display true true true true true true = true := by decide
example : article21Display true true true true true false = false := by decide
example : article21Display false true true true true true = false := by decide

/- 原文
第二十二条　县级人民政府和乡镇人民政府、街道办事处应当根据实际需要，按照方便群众、合理布局的原则，在征求社会公众意见后，划定食品摊贩经营区域、确定经营时段，并向社会公布。
在划定区域外，乡镇人民政府、街道办事处根据群众需求，在不影响安全、交通、市容环保等情况下，可以在城市非主干道两侧临时指定一定路段、时段供食品摊贩经营。
-/

/- 划定区域外的食品摊贩临时经营安排。乡镇人民政府、街道办事处可按群众需求，在不影响安全、交通、市容环保等情况下，于城市非主干道两侧临时指定相应路段和时段。 -/
def article22TemporaryDesignation (outsideDesignated localAuthority publicDemand
    noSafetyImpact noTrafficImpact noAppearanceOrEnvironmentalImpact otherConditions
    urbanNonMainRoadside : Bool) : Bool :=
  outsideDesignated && localAuthority && publicDemand && noSafetyImpact &&
    noTrafficImpact && noAppearanceOrEnvironmentalImpact && otherConditions &&
    urbanNonMainRoadside

theorem article22_excludes_main_roads
    (outside authority demand safety traffic appearance other : Bool) :
    article22TemporaryDesignation outside authority demand safety traffic appearance other false =
      false := by
  simp [article22TemporaryDesignation]

example : article22TemporaryDesignation true true true true true true true true = true := by decide
example : article22TemporaryDesignation true true true true false true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省食品小作坊和食品摊贩管理条例»
