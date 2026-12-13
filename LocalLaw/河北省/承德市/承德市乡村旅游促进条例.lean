import Std

/- 《承德市乡村旅游促进条例》
承德市人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
-/

namespace LocalLaw.«河北省».«承德市».«承德市乡村旅游促进条例»

/- 原文
第五条　市、县级人民政府旅游和文化主管部门负责乡村旅游促进工作的统筹协调、政策落实和监督管理，加强对乡村旅游行业组织的支持和指导。发展改革、自然资源和规划、农业农村、公安、消防救援、交通运输、住房城乡建设、卫生健康、市场监督管理、生态环境、林草、水务、文物等部门按照各自职责，共同做好乡村旅游相关工作。
-/

/- 主管部门职责。市、县级旅游和文化主管部门负责统筹协调、政策落实和监督管理，并加强行业组织支持指导 -/
def article5Fulfilled (cityOrCounty tourismCulture coordination policyImplementation
    supervision industrySupportGuidance : Bool) : Bool :=
  !(cityOrCounty && tourismCulture) ||
    (coordination && policyImplementation && supervision && industrySupportGuidance)

theorem article5_missing_policy_implementation
    (coordination supervision industrySupportGuidance : Bool) :
    article5Fulfilled true true coordination false supervision industrySupportGuidance =
      false := by
  cases coordination <;> rfl

example : article5Fulfilled true true true true true true = true := by decide
example : article5Fulfilled true true true false true true = false := by decide

/- 原文
第三十七条　违反本条例规定的乡村旅游经营者及其从业人员，旅游和文化主管部门和有关部门应当记入信用档案，向社会公布。
-/

/- 信用记录与公布。乡村旅游经营者或从业人员违反本条例时，主管及有关部门应记入信用档案并向社会公布 -/
def article37Fulfilled (operator worker violation recorded published : Bool) : Bool :=
  !((operator || worker) && violation) || (recorded && published)

theorem article37_record_alone_insufficient (operator worker : Bool)
    (covered : (operator || worker) = true) :
    article37Fulfilled operator worker true true false = false := by
  simp [article37Fulfilled, covered]

example : article37Fulfilled false true true true true = true := by decide
example : article37Fulfilled true false true true false = false := by decide

end LocalLaw.«河北省».«承德市».«承德市乡村旅游促进条例»
