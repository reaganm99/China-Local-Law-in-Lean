import Std

/- 《河北省居家养老服务条例》
河北省人民代表大会常务委员会 · 索引公布日 2016-12-02
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
-/

namespace LocalLaw.«河北省».«本级».«河北省居家养老服务条例»

/- 原文
第五条　居家养老服务主要包括以下内容：
（一）为老年人提供生活照料、餐饮配送、保洁、助浴、辅助出行等家政服务；
（二）为老年人提供健康体检、家庭病床、医疗康复和护理等医疗卫生服务；
（三）为老年人提供关怀访视、生活陪伴、心理咨询、不良情绪干预、临终关怀等精神慰藉服务；
（四）为老年人提供安全指导、紧急救援服务；
（五）为老年人提供法律咨询和法律援助服务；
（六）开展有益于老年人身心健康的文化娱乐、体育健身、休闲养生等活动。
-/

/- 第五项与第六项。法律咨询、法律援助和文体休闲活动是居家养老服务所列内容。 -/
inductive SelectedService where
  | legalConsultation | legalAid | culturalRecreation | fitness | leisureWellness | other
  deriving DecidableEq

def selectedArticleItem : SelectedService → Option Nat
  | .legalConsultation | .legalAid => some 5
  | .culturalRecreation | .fitness | .leisureWellness => some 6
  | .other => none

theorem legalServicesShareItem :
    selectedArticleItem .legalConsultation = selectedArticleItem .legalAid ∧
    selectedArticleItem .legalAid ≠ selectedArticleItem .fitness := by decide

example : selectedArticleItem .legalAid = some 5 := by decide
example : selectedArticleItem .other ≠ some 6 := by decide

/- 原文
第十四条　政府投资建设的居家养老服务设施可以引入家政、物业等社会力量，通过委托运营、公开招标等方式运营。
-/

/- 政府投资设施的两种列举运营方式。政府投资建设的设施可以引入家政、物业等社会力量，通过委托运营、公开招标等方式运营。 -/
def listedOperation (governmentInvestment socialParticipation entrustment publicTender : Bool) : Bool :=
  governmentInvestment && socialParticipation && (entrustment || publicTender)

theorem eitherListedOperationMode (entrustment publicTender : Bool) :
    listedOperation true true entrustment publicTender = true ↔
      entrustment = true ∨ publicTender = true := by
  simp [listedOperation]

example : listedOperation true true false true = true := by decide
example : listedOperation true false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省居家养老服务条例»
