import Std

/- 《山西省农业机械化条例》
山西省人民代表大会常务委员会 · 索引公布日 2006-08-04
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
-/

namespace LocalLaw.«山西省».«本级».«山西省农业机械化条例»

/- 原文
第十五条　农业机械科研、生产等单位应当根据农业生产需要研制和开发先进、适用的农业机械产品，其产品鉴定由农业机械试验鉴定机构按照国家有关规定执行。
-/

/- 农业机械产品鉴定。将鉴定机构及国家规定两项要求建模。 -/
def appraisalCompliant (testingInstitution followsNationalRules : Bool) : Bool :=
  testingInstitution && followsNationalRules

theorem appraisalNeedsNationalRules (testingInstitution : Bool) :
    appraisalCompliant testingInstitution false = false := by
  cases testingInstitution <;> decide

example : appraisalCompliant true true = true := by decide
example : appraisalCompliant true false = false := by decide

/- 原文
第四十条　农机安全监理人员依法执行公务时，应当佩戴标志，出示有效执法证件，文明执法，接受群众监督。
-/

/- 农机安全监理人员依法执行公务。将佩戴标志、出示有效执法证件、文明执法和接受群众监督并列建模。 -/
def officialConductCompliant (badge validCredentials civilConduct publicOversight : Bool) : Bool :=
  badge && validCredentials && civilConduct && publicOversight

theorem officialConductNeedsCredentials (badge civilConduct publicOversight : Bool) :
    officialConductCompliant badge false civilConduct publicOversight = false := by
  cases badge <;> cases civilConduct <;> cases publicOversight <;> decide

example : officialConductCompliant true true true true = true := by decide
example : officialConductCompliant true false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省农业机械化条例»
