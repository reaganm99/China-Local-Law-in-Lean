import Std

/- 《海口市房屋安全管理条例》
海口市人民代表大会常务委员会 · 索引公布日 2014-08-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
-/

namespace LocalLaw.«海南省».«海口市».«海口市房屋安全管理条例»

/- 原文
第三条　本条例所称的房屋安全管理包括房屋使用安全管理、房屋安全鉴定管理、危险房屋治理、白蚁防治管理等安全管理活动。
-/

/- 房屋安全管理范围。归纳原文明列的四项安全管理活动。 -/
inductive ManagementActivity where
  | safeUse | assessment | dangerousBuildingRemediation | termitePrevention | other
  deriving DecidableEq

def expresslyListed : ManagementActivity → Bool
  | .safeUse | .assessment | .dangerousBuildingRemediation | .termitePrevention => true
  | .other => false

theorem assessmentAndRemediationAreListed :
    expresslyListed .assessment = true ∧
    expresslyListed .dangerousBuildingRemediation = true := by decide

example : expresslyListed .safeUse = true := by decide
example : expresslyListed .other = false := by decide

/- 原文
第二十五条　房屋安全鉴定报告应当标明被鉴定房屋的危险等级：
（一）A级为非危险房屋；
（二）B级为有危险点的房屋；
（三）C级为局部危险房屋；
（四）D级为整幢危险房屋。
-/

/- 鉴定报告标明危险等级。报告应标明与鉴定结论相应的等级，A级至D级依次对应非危险、有危险点、局部危险和整幢危险。 -/
inductive Condition where
  | nonDangerous | dangerPoints | partiallyDangerous | whollyDangerous

inductive Grade where
  | a | b | c | d
  deriving DecidableEq

def requiredGrade : Condition → Grade
  | .nonDangerous => .a
  | .dangerPoints => .b
  | .partiallyDangerous => .c
  | .whollyDangerous => .d

def correctGradeMark (condition : Condition) (marked : Option Grade) : Prop :=
  marked = some (requiredGrade condition)

theorem wholeBuildingRequiresGradeD (marked : Option Grade) :
    correctGradeMark .whollyDangerous marked ↔ marked = some .d := by
  rfl

example : correctGradeMark .dangerPoints (some .b) := by rfl
example : ¬ correctGradeMark .partiallyDangerous none := by
  unfold correctGradeMark requiredGrade
  decide

end LocalLaw.«海南省».«海口市».«海口市房屋安全管理条例»
