import Std

/- 《山西省就业促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
-/

namespace LocalLaw.«山西省».«本级».«山西省就业促进条例»

/- 原文
第九条　用人单位吸纳劳动者就业的，可以享受以下扶持政策:
（一）属于劳动密集型小企业的，向所在地人力资源和社会保障行政部门申请小额担保贷款，由政府给予贴息支持;
（二）吸纳就业困难人员的，按照国家和本省有关规定享受岗位补贴和社会保险补贴;
（三）企业组织新录用人员培训的，享受职业培训补贴;
（四）国家规定的税收优惠;
（五）其他扶持政策。
-/

/- 第二项。吸纳就业困难人员的用人单位按有关规定享受岗位补贴和社会保险补贴 -/
def qualifiesForHiringSubsidies (hiredWorkerWithDifficulty meetsApplicableRules : Bool) : Bool :=
  hiredWorkerWithDifficulty && meetsApplicableRules

theorem subsidies_require_hiring_worker_with_difficulty (meetsApplicableRules : Bool) :
    qualifiesForHiringSubsidies false meetsApplicableRules = false := by
  rfl

example : qualifiesForHiringSubsidies true true = true := by decide
example : qualifiesForHiringSubsidies true false = false := by decide

/- 原文
第十条　劳动者自主创业的，可以享受以下扶持政策:
（一）向所在地人力资源和社会保障行政部门申请小额担保
贷款，政府对规定行业的项目给予贴息支持;
（二）在创业初期参加创业培训的，享受创业培训补贴;
（三）就业困难人员从事个体经营或者实现灵活就业的，享受社会保险补贴;
（四）税收优惠和行政事业性收费减免;
（五）其他扶持政策。
-/

/- 第三项。就业困难人员从事个体经营或者实现灵活就业的，享受社会保险补贴 -/
def qualifiesForSocialInsuranceSubsidy (hasEmploymentDifficulty selfEmployed flexiblyEmployed : Bool) :
    Bool :=
  hasEmploymentDifficulty && (selfEmployed || flexiblyEmployed)

theorem either_employment_path_qualifies (selfEmployed flexiblyEmployed : Bool)
    (h : selfEmployed = true ∨ flexiblyEmployed = true) :
    qualifiesForSocialInsuranceSubsidy true selfEmployed flexiblyEmployed = true := by
  rcases h with h | h
  · simp [qualifiesForSocialInsuranceSubsidy, h]
  · simp [qualifiesForSocialInsuranceSubsidy, h]

example : qualifiesForSocialInsuranceSubsidy true false true = true := by decide
example : qualifiesForSocialInsuranceSubsidy false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省就业促进条例»
