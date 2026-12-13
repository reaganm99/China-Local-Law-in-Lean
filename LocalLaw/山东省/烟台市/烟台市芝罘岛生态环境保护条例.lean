import Std

/- 《烟台市芝罘岛生态环境保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市芝罘岛生态环境保护条例»

/- 原文
第十二条　严格控制芝罘岛建设用地规模、建设项目类型、建筑高度和建筑体量，合理布局城市空间和天际线，保持山、城、海、岛之间的景观通达性。
对海岸线周边生态空间实施严格的用途管制措施，实施海岸建筑退缩线制度。
-/

/- 芝罘岛海岸线周边生态空间管控。严格实施用途管制，并实施海岸建筑退缩线制度。 -/
def coastalControlsComplete (strictUseControls setbackSystemImplemented : Bool) : Bool :=
  strictUseControls && setbackSystemImplemented

theorem coastalControlsRequiresSetbackSystemImplemented (strictUseControls setbackSystemImplemented : Bool)
    (h : coastalControlsComplete strictUseControls setbackSystemImplemented = true) : setbackSystemImplemented = true := by
  cases setbackSystemImplemented <;> simp [coastalControlsComplete] at *

example : coastalControlsComplete true true = true := by decide
example : coastalControlsComplete true false = false := by decide

/- 原文
第十五条　严格保护野生动植物，防止外来物种入侵，保持芝罘岛动植物的原生性和多样性。
-/

/- 芝罘岛野生动植物行政保护。保护工作应严格保护野生动植物并防止外来物种入侵。 -/
def islandProtectionComplete (wildlifeStrictlyProtected invasionPreventionInPlace : Bool) : Bool :=
  wildlifeStrictlyProtected && invasionPreventionInPlace

theorem islandProtectionRequiresInvasionPreventionInPlace (wildlifeStrictlyProtected invasionPreventionInPlace : Bool)
    (h : islandProtectionComplete wildlifeStrictlyProtected invasionPreventionInPlace = true) : invasionPreventionInPlace = true := by
  cases invasionPreventionInPlace <;> simp [islandProtectionComplete] at *

example : islandProtectionComplete true true = true := by decide
example : islandProtectionComplete true false = false := by decide

/- 原文
第二十条　严格落实管控要求，对林木植被、山体、自然岸线等进行重点监管，组织开展对破损裸露山体、受损海岸线的生态治理，恢复地形地貌。
-/

/- 重点监管与生态治理。对相关自然要素开展重点监管，并组织破损裸露山体、受损海岸线的生态治理。 -/
def landscapeRestorationComplete (priorityOversight mountainRestorationOrganized coastalRestorationOrganized : Bool) : Bool :=
  priorityOversight && mountainRestorationOrganized && coastalRestorationOrganized

theorem landscapeRestorationRequiresCoastalRestorationOrganized (priorityOversight mountainRestorationOrganized coastalRestorationOrganized : Bool)
    (h : landscapeRestorationComplete priorityOversight mountainRestorationOrganized coastalRestorationOrganized = true) : coastalRestorationOrganized = true := by
  cases coastalRestorationOrganized <;> simp [landscapeRestorationComplete] at *

example : landscapeRestorationComplete true true true = true := by decide
example : landscapeRestorationComplete true true false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市芝罘岛生态环境保护条例»
