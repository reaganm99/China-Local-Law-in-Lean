import Std

/- 《张掖七彩丹霞保护条例》
张掖市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖七彩丹霞保护条例»

/- 原文
第四条　七彩丹霞保护管理遵循保护优先、科学规划、公众参与、损害担责的原则。
-/

/- 丹霞保护管理原则。保护优先、科学规划、公众参与和损害担责并列适用。 -/
def managementPrinciples (protection plan participation liability : Bool) : Bool := protection && plan && participation && liability
theorem managementPrinciples_boundary (p s c : Bool) : managementPrinciples p s c false = false := by simp [managementPrinciples]
example : managementPrinciples true true true true = true := by decide
example : managementPrinciples false true true true = false := by decide

/- 原文
第二十二条　违反本条例第十二条规定，由县级以上人民政府林业草原、自然资源、公安、生态环境、水行政、农业农村等有关部门责令改正，依照有关法律法规予以处罚。
-/

/- 责令改正。第十二条违反行为由县级以上人民政府有关部门责令改正。 -/
def correctiveOrder (article12Violation countyOrAbove competent : Bool) : Bool := article12Violation && countyOrAbove && competent
theorem correctiveOrder_boundary (v c : Bool) : correctiveOrder v false c = false := by cases v <;> rfl
example : correctiveOrder true true true = true := by decide
example : correctiveOrder true true false = false := by decide

/- 原文
第二十四条　违反本条例第十二条第二项规定，造成保护范围内七彩丹霞重大污染或者破坏事故，导致公私财产重大损失或者人身伤亡的严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任。
-/

/- 刑事责任适用条件。违反第十二条第二项造成重大事故并导致列举严重后果，且构成犯罪，依法追究直接责任人员刑事责任。 -/
def criminalReferral (itemViolation accident propertyLoss casualty crime direct : Bool) : Bool := itemViolation && accident && (propertyLoss || casualty) && crime && direct
theorem criminalReferral_boundary (v a l c d : Bool) : criminalReferral v a l c false d = false := by simp [criminalReferral]
example : criminalReferral true true false true true true = true := by decide
example : criminalReferral true true false false true true = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖七彩丹霞保护条例»
