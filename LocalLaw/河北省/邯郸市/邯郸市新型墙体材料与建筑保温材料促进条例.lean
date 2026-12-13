import Std

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128078daa4962
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市新型墙体材料与建筑保温材料促进条例»

/- 原文
第十一条　 
市墙体材料革新建筑节能管理机构应当建立新型墙体材料与建筑保温材料应用的诚信档案。记录以下信息，并定期向社会公布监督检查的结果。
（一）建设项目的建设、设计、施工、监理单位的企业基本信息；
（二）建设项目所使用新型墙体材料与建筑保温材料的生产、经营单位的企业基本信息；
（三）监督检查、违法行为查处情况；
（四）其他与诚信档案管理有关的信息。
建设单位应当在使用新型墙体材料和建筑保温材料前统一报送前款第（一）项、第（二）项规定的信息，并对其真实性、准确性负责。
前款第（一）项、第（二）项规定的单位生产、销售、使用伪劣新型墙体材料和建筑保温材料，情节严重的，除依法给予行政处罚外，两年内不得参与政府采购、工程招投标，不得授予荣誉称号。
-/

/- 诚信档案资料报送。建设单位在使用相关材料前统一报送第（一）项、第（二）项企业基本信息，并对真实性与准确性负责。 -/
def meetsProjectReportingRequirements
    (beforeUse consolidated projectUnits materialSuppliers truthful accurate : Bool) :
    Bool :=
  beforeUse && consolidated && projectUnits && materialSuppliers && truthful && accurate

theorem complete_project_report :
    meetsProjectReportingRequirements true true true true true true = true := by decide

example : meetsProjectReportingRequirements true true true false true true = false := by decide
example : meetsProjectReportingRequirements false true true true true true = false := by decide
example : meetsProjectReportingRequirements true true true true true false = false := by decide

/- 原文
第十六条　 违反本条例第十三条规定的，由市、县级商品房销售行政主管部门责令房地产开发企业限期改正；逾期未改正的，处交付使用的房屋销售总额2%以下的罚款。
-/

/- 商品房销售节能信息的责令改正与罚款。违反第十三条即责令限期改正，逾期未改正适用交付使用房屋销售总额百分之二的罚款上限。 -/
def correctionOrderRequired (violatesArticle13 : Bool) : Bool :=
  violatesArticle13

def withinArticle16FineLimit (violatesArticle13 overdueUncorrected : Bool)
    (deliveredSales fine : Nat) : Prop :=
  violatesArticle13 = true ∧ overdueUncorrected = true ∧
    100 * fine ≤ 2 * deliveredSales

theorem fine_at_two_percent (units : Nat) :
    withinArticle16FineLimit true true (50 * units) units := by
  unfold withinArticle16FineLimit
  exact ⟨rfl, rfl, by omega⟩

example : withinArticle16FineLimit true true 1000 20 := by
  unfold withinArticle16FineLimit
  decide
example : ¬ withinArticle16FineLimit true true 1000 21 := by
  unfold withinArticle16FineLimit
  decide
example : ¬ withinArticle16FineLimit true false 1000 20 := by
  unfold withinArticle16FineLimit
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市新型墙体材料与建筑保温材料促进条例»
