import Std

/- 《山西省学校安全条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
-/

namespace LocalLaw.«山西省».«本级».«山西省学校安全条例»

/- 原文
第十九条　教育行政部门或者普通中小学校等学校聘任的法治副校长应当协助学校开展法治教育、学生保护、安全管理、预防犯罪、依法治理等工作。
-/

/- 法治副校长聘任及协助。由教育行政部门或普通中小学校等学校聘任的法治副校长，应协助学校开展法治教育等工作，模型仅取其中法治教育及依法治理 -/
def selectedLegalAssistanceDuties (appointedByEducationAuthority appointedBySchool : Bool) :
    List String :=
  if appointedByEducationAuthority || appointedBySchool then
    ["法治教育", "依法治理"]
  else []

theorem schoolAppointmentRequiresBoth (appointedByEducationAuthority : Bool) :
    "法治教育" ∈ selectedLegalAssistanceDuties appointedByEducationAuthority true ∧
    "依法治理" ∈ selectedLegalAssistanceDuties appointedByEducationAuthority true := by
  simp [selectedLegalAssistanceDuties]

example : "法治教育" ∈ selectedLegalAssistanceDuties true false := by decide
example : "依法治理" ∉ selectedLegalAssistanceDuties false false := by decide

/- 原文
第五十三条　违反本条例规定，县级以上人民政府有关部门未履行学校安全管理职责的，由本级人民政府或者上级主管部门责令限期改正；逾期不改正的，予以通报批评；造成学校安全事故的，对负有责任的领导人员和直接责任人员，依法给予处分。
-/

/- 未履职部门行政问责。县级以上有关部门未履职时责令限期改正，逾期未改予以通报批评，造成事故对负有责任的领导人员和直接责任人员依法处分 -/
def departmentalAccountability (breachedDuty overdueUncorrected causedAccident : Bool) :
    List String :=
  if breachedDuty then
    ["限期改正"] ++ (if overdueUncorrected then ["通报批评"] else []) ++
      (if causedAccident then ["依法处分责任人员"] else [])
  else []

theorem accidentDisciplineWithoutOverdue :
    "依法处分责任人员" ∈ departmentalAccountability true false true := by decide

example : departmentalAccountability true true false = ["限期改正", "通报批评"] := by decide
example : "依法处分责任人员" ∉ departmentalAccountability true true false := by decide

end LocalLaw.«山西省».«本级».«山西省学校安全条例»
