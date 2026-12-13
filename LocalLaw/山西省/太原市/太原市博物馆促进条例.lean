import Std

/- 《太原市博物馆促进条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
-/

namespace LocalLaw.«山西省».«太原市».«太原市博物馆促进条例»

/- 原文
第十九条　鼓励自然人、法人或者非法人组织通过捐赠资金、藏品、设备等方式，支持博物馆发展。
接受捐赠的博物馆应当出具接受捐赠凭证，定期编制受赠目录，并向社会公布。博物馆使用受赠藏品时，应当根据捐赠人的意愿标明其来源。
管理与服务
-/

/- 受赠藏品来源标示。博物馆使用受赠藏品时，须按捐赠人意愿标明其来源 -/
def donationSourceMarkSatisfied (usesDonatedCollection marksAsDonorWishes : Bool) : Bool :=
  !usesDonatedCollection || marksAsDonorWishes

theorem sourceMarkRequiredOnUse (marksAsDonorWishes : Bool) :
    donationSourceMarkSatisfied true marksAsDonorWishes = marksAsDonorWishes := by
  cases marksAsDonorWishes <;> rfl

example : donationSourceMarkSatisfied true true = true := by decide
example : donationSourceMarkSatisfied true false = false := by decide
example : donationSourceMarkSatisfied false false = true := by decide

/- 原文
第二十条　博物馆的设立、变更、终止依照《博物馆条例》办理。
未经依法登记的博物馆，不得以博物馆名义进行活动。
-/

/- 以博物馆名义活动。未经依法登记的博物馆不得以博物馆名义进行活动 -/
def museumNameActivityProhibited (registered usesMuseumName : Bool) : Bool :=
  !registered && usesMuseumName

theorem unregisteredNamedActivityProhibited (usesMuseumName : Bool) :
    museumNameActivityProhibited false usesMuseumName = usesMuseumName := by
  cases usesMuseumName <;> rfl

example : museumNameActivityProhibited false true = true := by decide
example : museumNameActivityProhibited false false = false := by decide
example : museumNameActivityProhibited true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市博物馆促进条例»
