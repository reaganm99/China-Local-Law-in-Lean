import Std

/- 《石家庄市生活垃圾分类管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市生活垃圾分类管理条例»

/- 原文
第二十九条　生活垃圾应当分类收集、分类运输。
可回收物和有害垃圾应当按照相关规定和要求定期收集。厨余垃圾和其他垃圾应当在分类投放后及时收集转运，日产日清。
鼓励采用“互联网+回收”、智能回收等方式，增强可回收垃圾投放、交售的便捷性。
-/

/- 第一、二款中的厨余垃圾和其他垃圾。分类收集、分类运输，分类投放后及时收集转运，日产日清 -/
def foodOrOtherWasteHandlingComplies
    (sortedCollection sortedTransport promptAfterSortedDisposal dailyClearance : Bool) : Bool :=
  sortedCollection && sortedTransport && promptAfterSortedDisposal && dailyClearance

theorem foodOrOtherWasteWithoutDailyClearanceFails
    (sortedCollection sortedTransport promptAfterSortedDisposal : Bool) :
    foodOrOtherWasteHandlingComplies sortedCollection sortedTransport promptAfterSortedDisposal false =
      false := by
  simp [foodOrOtherWasteHandlingComplies]

example : foodOrOtherWasteHandlingComplies true true true true = true := rfl
example : foodOrOtherWasteHandlingComplies true true true false = false := rfl

/- 原文
第三十条　从事生活垃圾经营性收集、运输、处置的企业，应当依法取得生活垃圾经营性收集、运输、处置许可。
-/

/- 经营性收集、运输、处置许可。从事所列生活垃圾经营活动的企业须依法取得经营许可 -/
def commercialWastePermitComplies
    (commercialCollection commercialTransport commercialDisposal hasPermit : Bool) : Bool :=
  !(commercialCollection || commercialTransport || commercialDisposal) || hasPermit

theorem commercialTransportWithoutPermitFails
    (commercialCollection commercialDisposal : Bool) :
    commercialWastePermitComplies commercialCollection true commercialDisposal false = false := by
  simp [commercialWastePermitComplies]

example : commercialWastePermitComplies false true false true = true := rfl
example : commercialWastePermitComplies false true false false = false := rfl

end LocalLaw.«河北省».«石家庄市».«石家庄市生活垃圾分类管理条例»


/- 《石家庄市生活垃圾分类管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市生活垃圾分类管理条例».Extra59

/- 原文
第五十九条　危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。
-/

/- 专门废物适用规定的环节。危险、医疗、工业、建筑、园林农业等列明废物收集运输处置从其专门规定 -/
def specialWasteRegulatoryReferral (listedSpecialWaste collection transport disposal : Bool) : Bool :=
  listedSpecialWaste && (collection || transport || disposal)

theorem specialWasteRegulatoryReferralBoundary :
    specialWasteRegulatoryReferral true true true true = true ∧ specialWasteRegulatoryReferral false true true true = false := by decide

example : specialWasteRegulatoryReferral true true true true = true := by decide
example : specialWasteRegulatoryReferral false true true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市生活垃圾分类管理条例».Extra59
