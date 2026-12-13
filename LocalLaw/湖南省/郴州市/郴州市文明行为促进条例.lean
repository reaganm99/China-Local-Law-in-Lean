import Std

/- 《郴州市文明行为促进条例》
郴州市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-10-23
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例»

/- 原文
第十二条　应当遵守的乡村文明行为规范：
（一）树立文明乡风，不倚强凌弱、不赌博、不搞低俗活动；
（二）保护自然风貌和景观，不得破坏文物和历史遗址；
（三）保持村容村貌整洁，按照相关规定处置病死畜禽尸体和农药、化肥等农业投入品的包装废弃物；
（四）其他乡村文明行为。
-/

/- 乡村文明行为规范第二项。保护自然风貌和景观，同时不得破坏文物和历史遗址。 -/
def ruralHeritageCompliant (protectsNaturalFeatures protectsLandscape damagesRelics
    damagesHistoricSites : Bool) : Prop :=
  protectsNaturalFeatures = true ∧ protectsLandscape = true ∧
    damagesRelics = false ∧ damagesHistoricSites = false

theorem ruralHeritageComplianceProtectsLandscapeAndSites {features landscape relics sites : Bool}
    (h : ruralHeritageCompliant features landscape relics sites) :
    landscape = true ∧ sites = false :=
  ⟨h.2.1, h.2.2.2⟩

example : ruralHeritageCompliant true true false false := by
  unfold ruralHeritageCompliant
  decide
example : ¬ ruralHeritageCompliant true true false true := by
  unfold ruralHeritageCompliant
  decide

end LocalLaw.«湖南省».«郴州市».«郴州市文明行为促进条例»
