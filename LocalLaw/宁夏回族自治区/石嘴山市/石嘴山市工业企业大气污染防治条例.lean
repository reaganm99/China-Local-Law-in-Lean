import Std

/- 《石嘴山市工业企业大气污染防治条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业企业大气污染防治条例»

/- 原文
第三条　工业企业大气污染防治坚持统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康。
-/

/- 工业企业大气污染防治原则。统筹规划、源头防控、分类管理、社会共治。 -/
def art3Requirements (planning : Bool) (sourceControl : Bool) (classifiedManagement : Bool) (publicGovernance : Bool) : Bool :=
  planning && sourceControl && classifiedManagement && publicGovernance
theorem planningPrinciplesIncludePublicGovernance (planning : Bool) (sourceControl : Bool) (classifiedManagement : Bool) (publicGovernance : Bool) (h : art3Requirements planning sourceControl classifiedManagement publicGovernance = true) :
    publicGovernance = true := by
  cases publicGovernance <;> simp_all [art3Requirements]
example : art3Requirements true true true true = true := by decide
example : art3Requirements true true true false = false := by decide

/- 原文
第九条　排放工业废气或者纳入固定污染源排污许可分类管理名录所列有毒有害大气污染物的工业企业，实行大气污染物排污许可管理制度，依法申请并取得排污许可证；依照规定设置大气污染物排放口和标志，严格按照大气污染物排放标准和主要污染物排放总量控制指标排放大气污染物。
-/

/- 排污许可适用范围。工业企业排放工业废气或名录所列有毒有害大气污染物时纳入许可管理。 -/
def art9PermitRequired (industrialExhaust listedPollutants : Bool) : Bool :=
  industrialExhaust || listedPollutants
theorem industrialExhaustTriggersPermit (listedPollutants : Bool) :
    art9PermitRequired true listedPollutants = true := rfl
example : art9PermitRequired false true = true := by decide
example : art9PermitRequired false false = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业企业大气污染防治条例»
