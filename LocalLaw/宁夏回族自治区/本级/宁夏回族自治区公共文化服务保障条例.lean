import Std

/- 《宁夏回族自治区公共文化服务保障条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公共文化服务保障条例»

/- 原文
第十六条　任何单位和个人不得侵占、挪用、擅自拆除公共文化设施，不得擅自改变公共文化设施的功能、用途或者妨碍其正常运行，不得将公共文化设施用于与公共文化服务无关的商业经营活动。
因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当依法重建、改建，并坚持先建设后拆除或者建设拆除同时进行。建设拆除同时进行的，所在地县级以上人民政府及其有关部门应当合理安排过渡性公共文化设施，保证公共文化服务不间断。
-/

/- 因城乡建设确需拆除公共文化设施的情形。依法重建或改建，须先建设后拆除，或同时进行且安排过渡设施以保证服务不间断 -/
def removalMeetsRequirements (lawfulRebuildOrAdapt buildFirst simultaneous interim uninterrupted : Bool) : Bool :=
  lawfulRebuildOrAdapt && (buildFirst || (simultaneous && interim && uninterrupted))

theorem simultaneousRemovalNeedsInterimFacility :
    removalMeetsRequirements true false true false true = false := by decide

example : removalMeetsRequirements true false true true true = true := by decide
example : removalMeetsRequirements true false true true false = false := by decide
example : removalMeetsRequirements true true false false false = true := by decide

/- 原文
第二十五条　公共文化设施应当根据其功能、特点，按照国家和自治区有关规定向公众免费或者优惠开放。
公共文化设施开放收取费用的，应当每月定期向中小学生免费开放，并按照国家和自治区有关规定对未成年人、老年人、现（退）役军人、消防救援人员、残疾人等免费或者优惠开放。
-/

/- 收费开放的公共文化设施。每月定期向中小学生免费开放，并依规定向规定群体免费或优惠开放 -/
def paidOpeningMeetsRequirements (monthlyFreeForStudents freeOrDiscountedForProtectedGroups : Bool) : Bool :=
  monthlyFreeForStudents && freeOrDiscountedForProtectedGroups

theorem paidFacilityNeedsMonthlyFreeStudentAccess (groupAccess : Bool) :
    paidOpeningMeetsRequirements false groupAccess = false := by rfl

example : paidOpeningMeetsRequirements true true = true := by decide
example : paidOpeningMeetsRequirements true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公共文化服务保障条例»
