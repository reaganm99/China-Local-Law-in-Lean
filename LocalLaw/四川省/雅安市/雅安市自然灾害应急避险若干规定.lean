import Std

/- 《雅安市自然灾害应急避险若干规定》
雅安市人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2022-12-20
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市自然灾害应急避险若干规定»

/- 原文
第十二条　矿山、建筑施工单位和学校、医院、养老机构、旅游景区等人员密集场所经营管理单位，应当加强自然灾害应急避险培训和演练，加大对生产、经营或者管理区域的自然灾害隐患排查力度，主动采取措施消除隐患，无法消除的，及时向主管部门报告。
县（区）人民政府有关主管部门、乡（镇）人民政府和街道办事处应当加强对前款所述单位应急避险工作的督促、检查和指导。
-/

/- 相关单位不能消除隐患时的报告条件。对无法消除的隐患，应及时向主管部门报告。 -/
def reportRequired (coveredOperator hazardFound canRemove : Bool) : Bool :=
  coveredOperator && hazardFound && !canRemove

theorem unremovable_hazard_requires_report :
    reportRequired true true false = true := rfl

example : reportRequired true true false = true := rfl
example : reportRequired true true true = false := rfl

/- 原文
第十五条　自然灾害应急避险经费由市、县（区）人民政府予以保障。
-/

/- 自然灾害应急避险的经费保障。经费由市人民政府、县（区）人民政府予以保障。 -/
inductive GovernmentLevel where
  | city
  | countyOrDistrict
  | township

def guaranteesResponseFunding : GovernmentLevel → Bool
  | .city | .countyOrDistrict => true
  | .township => false

theorem city_and_county_guarantee_funding :
    guaranteesResponseFunding .city = true ∧
    guaranteesResponseFunding .countyOrDistrict = true := ⟨rfl, rfl⟩

example : guaranteesResponseFunding .countyOrDistrict = true := rfl
example : guaranteesResponseFunding .township = false := rfl

/- 原文
第十七条　市、县（区）人民政府有关主管部门、乡（镇）人民政府、街道办事处和村（居）民委员会及其工作人员违反本规定，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
-/

/- 违规后有权机关对相关人员的处理。所列主体违反规定时，由有权机关处理负有责任的领导人员和直接责任人员。 -/
def handlingRequired (coveredEntity violated responsibleLeader directlyResponsible : Bool) : Bool :=
  coveredEntity && violated && (responsibleLeader || directlyResponsible)

theorem both_responsibility_roles_are_subject_to_handling :
    handlingRequired true true true false = true ∧
    handlingRequired true true false true = true := ⟨rfl, rfl⟩

example : handlingRequired true true false true = true := rfl
example : handlingRequired true true false false = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市自然灾害应急避险若干规定»
