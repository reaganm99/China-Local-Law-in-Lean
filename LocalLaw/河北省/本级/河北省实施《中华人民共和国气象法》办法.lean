import Std

/- 《河北省实施《中华人民共和国气象法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国气象法》办法»

/- 原文
第九条　气象计量器具的使用单位应当依照有关规定及时送检，未经检定、检定不合格或者超过检定有效期的气象计量器具，不得使用。
-/

/- 气象计量器具使用条件。未经检定、检定不合格或检定有效期届满均不得使用 -/
def instrumentProhibited (verified passed valid : Bool) : Bool :=
  !verified || !passed || !valid

theorem instrumentProhibited_of_defect (verified passed valid : Bool)
    (h : verified = false ∨ passed = false ∨ valid = false) :
    instrumentProhibited verified passed valid = true := by
  cases verified <;> cases passed <;> cases valid <;> simp_all [instrumentProhibited]

example : instrumentProhibited true true false = true := by decide
example : instrumentProhibited true true true = false := by decide

/- 原文
第二十一条　城市建设规划、国家和本省重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，应当由设区的市以上人民政府气象主管机构进行气候可行性论证。
-/

/- 气候可行性论证的项目范围和机构层级。列明的四类项目应由设区的市以上人民政府气象主管机构论证 -/
def reviewAssignment (urbanPlanning keyConstruction majorRegionalDevelopment
    largeClimateResourceDevelopment atLeastPrefectureCity : Bool) : Bool :=
  (urbanPlanning || keyConstruction || majorRegionalDevelopment ||
    largeClimateResourceDevelopment) && atLeastPrefectureCity

theorem reviewAssignment_rejects_lower_level (urbanPlanning keyConstruction
    majorRegionalDevelopment largeClimateResourceDevelopment : Bool) :
    reviewAssignment urbanPlanning keyConstruction majorRegionalDevelopment
      largeClimateResourceDevelopment false = false := by
  simp [reviewAssignment]

example : reviewAssignment false false false true true = true := by decide
example : reviewAssignment false false false true false = false := by decide
example : reviewAssignment false false false false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国气象法》办法»
