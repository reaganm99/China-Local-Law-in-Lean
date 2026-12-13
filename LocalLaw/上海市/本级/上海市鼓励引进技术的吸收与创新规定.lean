import Std

/- 《上海市鼓励引进技术的吸收与创新规定》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285bad911afd
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
-/

namespace LocalLaw.«上海市».«上海市鼓励引进技术的吸收与创新规定»

/- 原文
第十条　市各有关部门用于技术进步的其他专项资金，应当确定高于百分之十的比例用于鼓励吸收与创新，重点支持引进高新技术的研究开发、成果转化和认证。
-/

/- 第十条其他技术进步专项资金分配比例。以同一精度的非负金额记录专项资金总额和其中用于鼓励吸收与创新的金额，通过乘法检验严格高于百分之十。 -/
def exceedsAllocationThreshold (allocated total : Nat) : Bool :=
  decide (total < allocated * 10)

theorem exactTenthFails (allocated : Nat) :
    exceedsAllocationThreshold allocated (allocated * 10) = false := by
  simp [exceedsAllocationThreshold]

example : exceedsAllocationThreshold 101 1000 = true := by decide
example : exceedsAllocationThreshold 100 1000 = false := by decide

/- 原文
第十二条　下列项目或者技术可以获得技术开发经费的补贴：
（一）属于国家技术创新项目或者本市重点支持的吸收与创新项目；
（二）在吸收基础上创新的、具有市场竞争力或者获得自主知识产权的技术；
（三）未列入市吸收与创新年度计划，但符合指导目录要求，经过市经济行政管理部门组织鉴定，确认其技术上有重大突破并形成一定规模的项目。
-/

/- 第十二条第三项未列入年度计划的项目。配合目录与鉴定条件，第三项要求未列入年度计划，且经市经济行政管理部门组织鉴定确认技术有重大突破并形成一定规模。 -/
def eligibleUnderThirdItem
    (listed directoryFits departmentAppraisal majorBreakthrough adequateScale : Bool) : Bool :=
  !listed && directoryFits && departmentAppraisal && majorBreakthrough && adequateScale

theorem unlistedQualifiedProjectEligible :
    eligibleUnderThirdItem false true true true true = true := by decide

example : eligibleUnderThirdItem false true true true true = true := by decide
example : eligibleUnderThirdItem false true true true false = false := by decide
example : eligibleUnderThirdItem true true true true true = false := by decide

end LocalLaw.«上海市».«上海市鼓励引进技术的吸收与创新规定»


/- 《上海市鼓励引进技术的吸收与创新规定》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285bad911afd
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
-/

namespace LocalLaw.«上海市».«本级».«上海市鼓励引进技术的吸收与创新规定».Extra2

/- 原文
第二条　本规定所称引进技术的吸收与创新（以下简称吸收与创新），是指依法通过贸易、经济技术合作等方式，从国外取得先进技术并通过掌握其设计理论、工艺流程等技术要素，成功地运用于生产经营，以及在此基础上开发新技术、新产品并实现商业化的活动。
-/

/- 法定活动的界定。依法经贸易合作引进先进境外技术，吸收后用于生产经营，并开发和商业化新技术或产品。 -/
def importedTechnologyInnovation2 (lawfulImport advancedForeignTechnology throughTradeOrCooperation integratedInOperations derivedNewTechnologyOrProduct commercialized : Bool) : Bool := lawfulImport && advancedForeignTechnology && throughTradeOrCooperation && integratedInOperations && derivedNewTechnologyOrProduct && commercialized
theorem importedTechnologyInnovation2Positive : importedTechnologyInnovation2 true true true true true true = true := rfl
example : importedTechnologyInnovation2 true true true true true true = true := rfl
example : importedTechnologyInnovation2 true true true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市鼓励引进技术的吸收与创新规定».Extra2
