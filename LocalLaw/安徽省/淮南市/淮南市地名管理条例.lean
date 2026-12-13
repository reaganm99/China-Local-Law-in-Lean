import Std

/- 《淮南市地名管理条例》
淮南市人民代表大会常务委员会 · 施行日 2012-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市地名管理条例»

/- 原文
第十七条　按照规定程序批准的地名，以及本条例实施前经市、县（区）地名主管部门普查、补查认定，并仍在使用的地名为标准地名。
-/

/- 标准地名的两类认定依据。按规定程序批准，或者在施行前经市、县（区）地名主管部门普查或补查认定且仍在使用。 -/
def isStandardPlaceName (approvedByProcedure recognizedBeforeImplementation stillInUse : Bool) : Bool :=
  approvedByProcedure || (recognizedBeforeImplementation && stillInUse)

theorem legacyRecognitionRequiresContinuedUse (recognizedBeforeImplementation stillInUse : Bool) :
    isStandardPlaceName false recognizedBeforeImplementation stillInUse = true ↔
      recognizedBeforeImplementation = true ∧ stillInUse = true := by
  cases recognizedBeforeImplementation <;> cases stillInUse <;> decide

example : isStandardPlaceName true false false = true := by decide
example : isStandardPlaceName false true true = true := by decide
example : isStandardPlaceName false true false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市地名管理条例»
