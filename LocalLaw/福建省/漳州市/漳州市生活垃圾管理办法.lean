import Std

/- 《漳州市生活垃圾管理办法》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市生活垃圾管理办法»

/- 原文
第三条　本市生活垃圾管理工作遵循政府主导、全民参与、城乡统筹、属地管理、源头减量、分类处置的原则，适时实行总量控制，逐步提高生活垃圾减量化、资源化、无害化水平。
-/

/- 管理原则。管理遵循六项列举原则 -/
def article3 (governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal : Bool) : Bool :=
  governmentLed && sourceReduction && publicParticipation && urbanRuralCoordination && territorialManagement && classifiedDisposal

theorem managementIncludesSourceReduction (governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal : Bool)
    (h : article3 governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal = true) : sourceReduction = true := by
  cases sourceReduction <;> simp_all [article3, Bool.and_eq_true]

example : article3 true true true true true true = true := by decide
example : article3 true false true true true true = false := by decide

/- 原文
第十五条　全面实行生活垃圾分类制度。本市生活垃圾分为以下四类：
（一）可回收物，指适宜回收和可循环再利用的生活废弃物，主要包括废纸、废塑料、废金属、废玻璃、废织物、废弃家具、废弃电器电子产品等。
（二）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。
（三）有害垃圾，指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括废电池、灯管，废药品、温度计、血压计，废油漆、杀虫剂、消毒剂及其包装物等。
（四）其他垃圾，指除可回收物、厨余垃圾和有害垃圾之外的其他生活废弃物。
危险废物、医疗废物、建筑垃圾等废弃物按照国家相关法律、法规和本市其他有关规定进行管理，不得混入生活垃圾投放。
农村生活垃圾无法按照第一款规定分类投放的，可以先分为厨余垃圾与其他类型生活垃圾两类进行投放。
-/

/- 末款农村投放例外。农村生活垃圾无法按四类投放时可先按厨余和其他两类投放 -/
def article15 (isRural fourWaySortingUnavailable : Bool) : Bool :=
  isRural && fourWaySortingUnavailable

theorem ruralExceptionRequiresFourWaySortingUnavailable (isRural fourWaySortingUnavailable : Bool)
    (h : article15 isRural fourWaySortingUnavailable = true) : fourWaySortingUnavailable = true := by
  cases fourWaySortingUnavailable <;> simp_all [article15]

example : article15 true true  = true := by decide
example : article15 true false  = false := by decide

/- 原文
第三十八条　本办法自2020年7月1日起施行。
-/

/- 施行日。以原文规定的施行日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article38Started (dateCode : Nat) : Bool :=
  decide (20200701 ≤ dateCode)

theorem originalCommencementBoundary :
    article38Started 20200701 = true ∧ article38Started 20200630 = false := by decide

example : article38Started 20200701 = true := by decide
example : article38Started 20200630 = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市生活垃圾管理办法»
