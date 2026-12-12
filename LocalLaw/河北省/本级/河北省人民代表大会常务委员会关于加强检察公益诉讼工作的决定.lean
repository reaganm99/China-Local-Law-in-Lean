import Std

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
河北省人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-09-28
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定»

/- 原文
第七条　检察机关发出检察建议时，除法律规定的送达方式外，还可以采取宣告送达。
宣告送达检察建议书商被建议单位同意，可以在检察机关、被建议单位或者其他适宜场所进行。
-/

/- 第七条第二款宣告送达场所。向被建议单位宣告送达检察建议书须经其同意，场所可为检察机关、被建议单位或其他适宜场所 -/
inductive AnnouncementVenue where
  | procuratorate
  | recommendedUnit
  | other (suitable : Bool)

def recommendationAnnouncementAllowed (consent : Bool) (venue : AnnouncementVenue) : Bool :=
  consent && match venue with
  | .procuratorate | .recommendedUnit => true
  | .other suitable => suitable

theorem announcementRequiresConsent (venue : AnnouncementVenue) :
    recommendationAnnouncementAllowed false venue = false := by
  rfl

example : recommendationAnnouncementAllowed true (.other true) = true := by decide
example : recommendationAnnouncementAllowed true (.other false) = false ∧
    recommendationAnnouncementAllowed false .procuratorate = false := by decide

/- 原文
第十一条　对检察机关提起的行政公益诉讼案件，被诉行政机关负责人应当出庭应诉，有正当理由的除外。
-/

/- 第十一条负责人出庭应诉。检察机关提起的行政公益诉讼案件中，被诉行政机关负责人应出庭应诉，有正当理由的除外 -/
def administrativeHeadMustAppear (coveredCase justifiedReason : Bool) : Bool :=
  coveredCase && !justifiedReason

theorem appearanceException (reason : Bool) :
    administrativeHeadMustAppear true reason = false ↔ reason = true := by
  cases reason <;> decide

example : administrativeHeadMustAppear true false = true := by decide
example : administrativeHeadMustAppear true true = false ∧
    administrativeHeadMustAppear false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定»
