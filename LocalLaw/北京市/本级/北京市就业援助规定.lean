import Std

/-
《北京市就业援助规定》 · 2011年12月23日通过，2012年5月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
-/

namespace LocalLaw.«北京市».«就业援助»

/- 原文
第二条　本规定适用于对本市就业困难人员的就业援助。

本规定所称就业困难人员，是指在法定劳动年龄内，有劳动能力和就业愿望，处于无业状态并难以实现就业的本市城乡劳动者，具体范围包括：

（一）属于零就业家庭成员的；

（二）享受城乡居民最低生活保障待遇的；

（三）女满四十周岁以上、男满五十周岁以上的；

（四）经残疾评定机构评定为残疾的；

（五）连续失业一年以上的；

（六）市人民政府规定的其他情形。

本市绿化隔离、矿山关闭、资源枯竭或者受保护性限制等地区的农村劳动力，进行转移就业登记后，纳入本市就业困难人员范围。
-/

inductive AgeCategory where
  | female
  | male

-- 调用方核实第二款共同条件，包括处于法定劳动年龄。本定义只检查第三项。
@[reducible]
def meetsAgeRoute (commonConditions : Bool) (category : AgeCategory) (age : Nat) : Prop :=
  commonConditions = true ∧
    match category with
    | .female => 40 ≤ age
    | .male => 50 ≤ age

theorem ageThresholdsAreInclusive :
    meetsAgeRoute true .female 40 ∧ meetsAgeRoute true .male 50 := by
  constructor <;> decide

example : meetsAgeRoute true .male 55 := by decide
example : ¬ meetsAgeRoute true .female 39 := by decide
example : ¬ meetsAgeRoute true .male 49 := by decide
example : ¬ meetsAgeRoute false .female 40 := by decide

/- 原文
第三条　本规定第二条第二款、第三款所列范围内的人员可以按照本市有关规定，到住所地街道、乡镇公共就业服务机构进行失业登记或者转移就业登记，申请就业困难人员认定。

街道、乡镇公共就业服务机构应当自受理就业困难人员认定申请之日起5个工作日内完成审查认定，对符合法定条件属于就业困难人员的，应当依法给予就业援助。

申请人对认定结果有异议的，可以自收到认定结果之日起15个工作日内向作出认定结果的公共就业服务机构所在区、县人力资源和社会保障行政部门申请复核。

就业困难人员认定、复核的具体程序由市人力资源和社会保障行政部门制定并向社会公布。
-/

-- 仅检查期限及异议条件。工作日分别由受理日和收到认定结果之日起算。
@[reducible]
def recognitionTimely (workingDaysSinceAcceptance : Nat) : Prop :=
  workingDaysSinceAcceptance ≤ 5

@[reducible]
def reviewTimely (disputesResult : Bool) (workingDaysSinceReceipt : Nat) : Prop :=
  disputesResult = true ∧ workingDaysSinceReceipt ≤ 15

theorem deadlinesIncludeLastWorkingDay :
    recognitionTimely 5 ∧ reviewTimely true 15 := by decide

example : recognitionTimely 4 := by decide
example : ¬ recognitionTimely 6 := by decide
example : ¬ reviewTimely true 16 := by decide
example : ¬ reviewTimely false 15 := by decide

/- 原文
第七条　市和区、县人民政府在调整产业结构时，应当统筹协调产业政策与就业政策；安排政府投资和确定重大建设项目时，应当进行就业需求预测，增加就业岗位。

政府投资和以政府投资为主的建设项目的建设、施工或者运营管理单位应当优先招用符合岗位要求的就业困难人员。
-/

inductive ConstructionFunding where
  | government
  | mainlyGovernment
  | other

-- 限于建设项目的建设、施工或者运营管理单位。
@[reducible]
def priorityHiringRequired (funding : ConstructionFunding)
    (employmentDifficulty meetsJobRequirements : Bool) : Prop :=
  employmentDifficulty = true ∧ meetsJobRequirements = true ∧
    match funding with
    | .government | .mainlyGovernment => True
    | .other => False

theorem priorityForEitherPublicFundingCategory :
    priorityHiringRequired .government true true ∧
      priorityHiringRequired .mainlyGovernment true true := by
  constructor <;> decide

example : priorityHiringRequired .government true true := by decide
example : ¬ priorityHiringRequired .other true true := by decide
example : ¬ priorityHiringRequired .government true false := by decide

/- 原文
第二十条　有关人员违反本规定，以欺诈、伪造证明材料或者其他手段骗取就业援助相关补贴的，由人力资源和社会保障行政部门责令退回骗取的相关补贴，并处骗取金额2倍以上5倍以下罚款，同时将违法行为信息记入有关个人信用信息系统。
-/

-- 适用于本条规定的个人骗补事实。金额采用同一最小货币单位。
@[reducible]
def fineWithinRange (fraudulentSubsidy fine : Nat) : Prop :=
  2 * fraudulentSubsidy ≤ fine ∧ fine ≤ 5 * fraudulentSubsidy

theorem fineIncludesBothMultiples (subsidy : Nat) :
    fineWithinRange subsidy (2 * subsidy) ∧ fineWithinRange subsidy (5 * subsidy) := by
  unfold fineWithinRange
  omega

example : fineWithinRange 100 350 := by decide
example : ¬ fineWithinRange 100 199 := by decide
example : ¬ fineWithinRange 100 501 := by decide

end LocalLaw.«北京市».«就业援助»
