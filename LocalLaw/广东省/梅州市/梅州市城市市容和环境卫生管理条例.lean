import Std

/- 《梅州市城市市容和环境卫生管理条例》
梅州市人民代表大会常务委员会 · 索引公布日 2024-02-02，施行日 2024-02-02
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生工作坚持统一领导、部门协作、属地管理、分区负责、公众参与、社会监督的原则。
-/

/- 市容和环境卫生工作原则。将条文列举的六项原则作为完整性检查的考察项。 -/
def coversGuidingPrinciples
    (unifiedLeadership coordination territorialManagement zonedResponsibility participation oversight : Bool) : Bool :=
  unifiedLeadership && coordination && territorialManagement && zonedResponsibility && participation && oversight

theorem guidingPrinciplesIncludePublicParticipation
    (leadership coordination territorial zones participation oversight : Bool)
    (covered : coversGuidingPrinciples leadership coordination territorial zones participation oversight = true) :
    participation = true ∧ oversight = true := by
  cases participation <;> cases oversight <;>
    simp [coversGuidingPrinciples, Bool.and_eq_true] at covered ⊢

example : coversGuidingPrinciples true true true true true true = true := by decide
example : coversGuidingPrinciples true true true true true false = false := by decide

/- 原文
第三十四条　建筑物外墙装修、装饰作业时，应当采取设置护栏或者围布遮挡等防护措施，保持周围环境卫生整洁，产生的污水、渣土或者废弃物应当日产日清，妥善处置，不得影响公共环境卫生。
-/

/- 外墙装修装饰产生的废弃物处置。有污水、渣土或废弃物产生时，当日清理和妥善处置均须完成。 -/
def facadeWasteHandling
    (wastewater spoil waste sameDay properlyHandled : Bool) : Bool :=
  !(wastewater || spoil || waste) || (sameDay && properlyHandled)

theorem wastewaterCannotWaitUntilNextDay (spoil waste properlyHandled : Bool) :
    facadeWasteHandling true spoil waste false properlyHandled = false := by
  simp [facadeWasteHandling]

example : facadeWasteHandling false true false true true = true := by decide
example : facadeWasteHandling false false true true false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市城市市容和环境卫生管理条例»
