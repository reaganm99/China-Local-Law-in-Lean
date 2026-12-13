import Std

/- 《南京市消防条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-02-08，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
-/

namespace LocalLaw.«江苏省».«南京市».«南京市消防条例»

/- 原文
第三十七条　建设单位组织建设工程竣工验收时，应当按照规定对建设工程是否符合消防要求进行查验，在申请办理消防验收、备案时应当提交包含消防查验情况的竣工验收报告。
在申请办理消防验收、备案时依法尚未组织工程竣工验收的专业建设工程，以及依法不需要办理施工许可的房屋建筑和市政基础设施工程，在申请消防验收、备案时应当提交消防查验情况报告。
-/

/- 申请消防验收或备案所附报告。通常提交包含消防查验情况的竣工验收报告。依法尚未验收的专业建设工程，或者依法无需施工许可的房屋建筑和市政基础设施工程提交消防查验情况报告。 -/
inductive FireFilingReport where
  | completionWithInspection
  | inspectionOnly
  deriving DecidableEq

def requiredFilingReport (professional lawfullyPending permitExemptBuildingOrInfrastructure : Bool) :
    FireFilingReport :=
  if (professional && lawfullyPending) || permitExemptBuildingOrInfrastructure then
    .inspectionOnly
  else
    .completionWithInspection

theorem professionalPendingUsesInspectionReport (permitExempt : Bool) :
    requiredFilingReport true true permitExempt = .inspectionOnly := by
  rfl

example : requiredFilingReport false false true = .inspectionOnly := by decide
example : requiredFilingReport true false false ≠ .inspectionOnly := by decide

/- 原文
第七十五条　本条例所称商业综合体是指集购物、住宿、餐饮、娱乐、展览、交通枢纽等两种或者两种以上功能于一体的单体建筑和通过地下连片车库、地下连片商业空间、下沉式广场、连廊等方式连接的多栋商业建筑组合体。
大型商业综合体是指已建成并投入使用且建筑面积不小于五万平方米的商业综合体。其他商业综合体可以参照大型商业综合体的规定执行。
-/

/- 大型商业综合体认定。具备至少两类功能并采用条文所列建筑组合形式的商业综合体，须已建成、已投入使用且建筑面积至少五万平方米，才属于大型商业综合体。 -/
def isLargeCommercialComplex (functions area : Nat)
    (qualifyingBuildingForm completed inUse : Bool) : Bool :=
  decide (2 ≤ functions) && qualifyingBuildingForm && completed && inUse &&
    decide (50000 ≤ area)

theorem belowAreaNotLargeComplex (functions area : Nat) (form completed inUse : Bool)
    (h : area < 50000) : isLargeCommercialComplex functions area form completed inUse = false := by
  simp [isLargeCommercialComplex, Nat.not_le.mpr h]

example : isLargeCommercialComplex 2 50000 true true true = true := by decide
example : isLargeCommercialComplex 2 50000 true true false = false := by decide
example : isLargeCommercialComplex 1 70000 true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市消防条例»


/- 《南京市消防条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-02-08，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
-/

namespace LocalLaw.«江苏省».«南京市».«南京市消防条例».Extra14

/- 原文
第十四条　市、区人民政府和江北新区管理机构有关部门按照各自职责，督促本行业、本系统有关单位落实消防安全主体责任并实行行业消防安全标准化管理，开展针对性消防安全检查。对消防安全管理职责不明确的领域和事项，市、区人民政府和江北新区管理机构及时明确管理部门或者协调落实管理责任。
-/

/- 第二句。消防职责不明时市区政府或江北新区管理机构须明确管理部门或协调落实。 -/
def clarifyFireDuty14 (cityGovernment districtGovernment jiangbeiAdministration unclearDuty departmentDesignated coordination : Bool) : Bool := (cityGovernment || districtGovernment || jiangbeiAdministration) && unclearDuty && (departmentDesignated || coordination)
theorem clarifyFireDuty14Positive : clarifyFireDuty14 false false true true false true = true := rfl
example : clarifyFireDuty14 false false true true false true = true := rfl
example : clarifyFireDuty14 false false true false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市消防条例».Extra14
