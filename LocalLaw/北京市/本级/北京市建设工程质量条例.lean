import Std

/-
《北京市建设工程质量条例》 · 2015年9月25日通过，2016年1月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
-/

namespace LocalLaw.«北京市».«建设工程质量»

/- 原文（建模范围：全文）
第二十四条　建设单位进行工程发包，不得将一个单位工程发包给两个以上的施工单位。禁止建设单位对预拌混凝土直接发包。
-/

@[reducible]
def contractingMeetsArticle (contractors : Nat) (directReadyMixContract : Bool) : Prop :=
  contractors < 2 ∧ directReadyMixContract = false

theorem twoContractorsViolateUnitProjectLimit (directReadyMixContract : Bool) :
    ¬ contractingMeetsArticle 2 directReadyMixContract := by
  simp [contractingMeetsArticle]

example : contractingMeetsArticle 1 false := by decide
example : ¬ contractingMeetsArticle 1 true := by decide

/- 原文（建模范围：全文）
第二十五条　建设单位、施工单位应当将工程建设合同、勘察合同、设计合同、监理合同、施工分包合同、重要材料设备采购合同，按照规定报有关行政主管部门备案；建设工程规模标准、结构形式、使用功能等发生重大变更，依法应当由有关行政主管部门批准的，建设单位、施工单位应当将相关合同重新报备。
-/

-- 限于本条列明的合同，由调用方判断重大变更及法定批准要求。
@[reducible]
def filingObligationsMet
    (filed majorChange approvalRequired refiled : Bool) : Prop :=
  filed = true ∧ (majorChange = true → approvalRequired = true → refiled = true)

theorem approvedTypeMajorChangeRequiresRefiling {refiled : Bool}
    (h : filingObligationsMet true true true refiled) : refiled = true :=
  h.2 rfl rfl

example : filingObligationsMet true true true true := by decide
example : ¬ filingObligationsMet true true true false := by decide
example : filingObligationsMet true true false false := by decide
example : ¬ filingObligationsMet false false false false := by decide

/- 原文（建模范围：第二款保险期限）
第六十二条　本市推行建设工程质量保险制度。

从事住宅工程房地产开发的建设单位在工程开工前，按照本市有关规定投保建设工程质量潜在缺陷责任保险，保险费用计入建设费用。保险范围包括地基基础、主体结构以及防水工程，地基基础和主体结构的保险期间至少为10年，防水工程的保险期间至少为5年。

鼓励建设工程有关单位和从业人员投保职业责任保险。
-/

-- 限于住宅工程房地产开发建设单位的工程质量潜在缺陷责任保险期限。
@[reducible]
def insuranceTermsMeetMinimum (foundationYears structureYears waterproofingYears : Nat) : Prop :=
  10 ≤ foundationYears ∧ 10 ≤ structureYears ∧ 5 ≤ waterproofingYears

theorem minimumInsuranceTermsSuffice : insuranceTermsMeetMinimum 10 10 5 := by decide

example : insuranceTermsMeetMinimum 12 11 6 := by decide
example : ¬ insuranceTermsMeetMinimum 10 9 5 := by decide
example : ¬ insuranceTermsMeetMinimum 10 10 4 := by decide

end LocalLaw.«北京市».«建设工程质量»


/- 《北京市建设工程质量条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fafb053bde
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
-/

namespace LocalLaw.«北京市».«本级».«北京市建设工程质量条例».Extra105

/- 原文
第一百零五条　抢险救灾及其他临时性房屋建筑、农民自建低层住宅的建设活动和军事建设工程的管理，不适用本条例。
-/

/- 建设工程条例的排除范围。抢险救灾及其他临时房屋、农民自建低层住宅及军事建设工程管理不适用 -/
def exceptionalConstructionExcluded (constructionManagement emergencyTemporaryBuilding otherTemporaryBuilding farmerSelfBuiltLowRise militaryConstruction : Bool) : Bool :=
  constructionManagement && (emergencyTemporaryBuilding || otherTemporaryBuilding || farmerSelfBuiltLowRise || militaryConstruction)

theorem exceptionalConstructionExcludedBoundary :
    exceptionalConstructionExcluded true true true true true = true ∧ exceptionalConstructionExcluded false true true true true = false := by decide

example : exceptionalConstructionExcluded true true true true true = true := by decide
example : exceptionalConstructionExcluded false true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市建设工程质量条例».Extra105
