import Std

/- 《湖州市居家养老服务条例》
湖州市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市居家养老服务条例»

/- 原文
第七条　村（居）民委员会做好下列工作：
（一）调查、登记居家老年人基本信息和服务需求，收集、处理居家养老服务的意见建议，向村（居）民提供居家养老服务信息；
（二）配置、管理居家养老服务设施，配合开展对居家养老服务机构的监督检查;
（三）定期探访高龄、失能、无人照顾和经济困难等居家老年人，帮助解决相关问题；
（四）组织适合居家老年人的文体娱乐、志愿服务等活动；
（五）教育、引导村（居）民履行赡养、扶养义务，依法将其纳入村规民约、居民公约，参与调处养老纠纷；
（六）开展其他居家养老服务工作。
-/

/- 第七条第一项所列村（居）民委员会工作。分别记录基本信息和需求的调查与登记、意见建议的收集与处理以及面向村（居）民提供信息 -/
def homeCareInformationDuties (survey register collect process inform : Bool) : Bool :=
  survey && register && collect && process && inform

theorem informationDutiesIncludeProcessingAndNotice
    (survey register collect process inform : Bool)
    (h : homeCareInformationDuties survey register collect process inform = true) :
    process = true ∧ inform = true := by
  simp [homeCareInformationDuties, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : homeCareInformationDuties true true true true true = true := by decide
example : homeCareInformationDuties true true true false true = false := by decide

/- 原文
第三十二条　市、区县人民政府应当对下列机构和组织给予专项补贴：
（一）为老年人提供短期托养服务的居家养老服务机构；
（二）设置家庭养老床位的居家养老服务机构和医养结合机构；
（三）为老年人提供助餐服务的机构和组织；
（四）为居家老年人提供家庭医生签约等服务的医疗卫生机构；
（五）其他符合专项补贴条件的机构和组织。
具体办法由市、区县人民政府或者其授权的职能部门制定并公布。
-/

/- 第三十二条第一项及第三项列举的补贴情形。短期托养分支同时要求服务机构属于居家养老服务机构并为老年人提供短期托养；助餐分支适用于为老年人提供助餐的机构和组织 -/
def listedRespiteOrMealSubsidy (homeCareProvider respiteForOlderPeople mealsForOlderPeople : Bool) :
    Bool :=
  (homeCareProvider && respiteForOlderPeople) || mealsForOlderPeople

theorem subsidyWithoutMealServiceRequiresRespiteProvider
    (homeCareProvider respiteForOlderPeople : Bool)
    (h : listedRespiteOrMealSubsidy homeCareProvider respiteForOlderPeople false = true) :
    homeCareProvider = true ∧ respiteForOlderPeople = true := by
  simpa [listedRespiteOrMealSubsidy, Bool.and_eq_true] using h

example : listedRespiteOrMealSubsidy false false true = true := by decide
example : listedRespiteOrMealSubsidy false true false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市居家养老服务条例»


/- 《湖州市居家养老服务条例》
湖州市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市居家养老服务条例».Extra28

/- 原文
第二十八条　卫生健康、医疗保障等部门应当保障基层医疗卫生机构有关老年人常见病、慢性病治疗和康复护理等方面的药物供应，为老年人续方配药、费用结算等提供便利。
上门诊疗、康复、护理和家庭病床等费用按照省相关规定纳入医保报销范围，并逐步提高保障水平。
-/

/- 居家医疗护理费用的报销条件。上门诊疗康复护理及家庭病床费用按省规定纳入医保报销 -/
def homeCareInsuranceReimbursement (coveredByProvincialRule homeDiagnosis rehabilitation nursing homeHospitalBed : Bool) : Bool :=
  coveredByProvincialRule && (homeDiagnosis || rehabilitation || nursing || homeHospitalBed)

theorem homeCareInsuranceReimbursementBoundary :
    homeCareInsuranceReimbursement true true true true true = true ∧ homeCareInsuranceReimbursement false true true true true = false := by decide

example : homeCareInsuranceReimbursement true true true true true = true := by decide
example : homeCareInsuranceReimbursement false true true true true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市居家养老服务条例».Extra28
