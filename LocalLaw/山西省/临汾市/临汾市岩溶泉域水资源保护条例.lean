import Std

/- 《临汾市岩溶泉域水资源保护条例》
临汾市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市岩溶泉域水资源保护条例»

/- 原文
第十五条　岩溶泉域保护范围内建设地下水取水工程的单位和个人，应当在申请取水许可时附具地下水取水工程建设方案，并按照取水许可批准文件的要求，委托具有相应专业技术能力的单位进行施工。
地下水取水工程的所有权人负责工程的安全监督管理。
替代水源能满足生活、生产和生态环境用水的区域，所在县（市、区）人民政府应当采取关井压采等措施，禁止或者限制地下水开采。
-/

/- 岩溶泉域保护范围内地下水取水工程的申请与施工。建设方案随许可申请提交，施工同时符合批准文件要求并委托具备相应能力的单位。 -/
def intakeProjectConditions (planAttached followsPermit qualifiedContractor : Bool) : Prop :=
  planAttached = true ∧ followsPermit = true ∧ qualifiedContractor = true

theorem qualifiedContractorRequired {planAttached followsPermit qualifiedContractor : Bool}
    (h : intakeProjectConditions planAttached followsPermit qualifiedContractor) :
    qualifiedContractor = true := h.2.2

example : intakeProjectConditions true true true := by unfold intakeProjectConditions; decide
example : ¬ intakeProjectConditions true true false := by unfold intakeProjectConditions; decide

/- 原文
第十七条　利用岩溶泉域资源开发旅游项目等，应当制定岩溶泉域保护方案，符合水功能区划和水环境保护功能区划的要求，并报项目所在地水行政主管部门备案。
-/

/- 利用岩溶泉域资源开发旅游项目。项目须有保护方案，同时符合两种区划要求，并向项目所在地水行政主管部门备案。 -/
def tourismProjectConditions (hasPlan waterZoning environmentalZoning filedLocally : Bool) : Prop :=
  hasPlan = true ∧ waterZoning = true ∧ environmentalZoning = true ∧ filedLocally = true

theorem bothZoningRequirements {hasPlan waterZoning environmentalZoning filedLocally : Bool}
    (h : tourismProjectConditions hasPlan waterZoning environmentalZoning filedLocally) :
    waterZoning = true ∧ environmentalZoning = true := ⟨h.2.1, h.2.2.1⟩

example : tourismProjectConditions true true true true := by unfold tourismProjectConditions; decide
example : ¬ tourismProjectConditions true true true false := by unfold tourismProjectConditions; decide

end LocalLaw.«山西省».«临汾市».«临汾市岩溶泉域水资源保护条例»
