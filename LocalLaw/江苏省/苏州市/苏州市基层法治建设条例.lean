import Std

/- 《苏州市基层法治建设条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市基层法治建设条例»

/- 原文
第七条　县级市、区人民政府及其工作部门，以及镇人民政府、街道办事处应当实行权责清单制度，优化动态调整流程，实现权责清单统一、规范、高效管理。
-/

/- 权责清单管理的两项要求。对条列政府、部门和街道办事处，实行权责清单制度并优化动态调整流程。 -/
def listsImplemented (usesList improvesUpdates : Bool) : Bool :=
  usesList && improvesUpdates

theorem listImplementationRequirements (usesList improvesUpdates : Bool) :
    listsImplemented usesList improvesUpdates = true ↔
      usesList = true ∧ improvesUpdates = true := by
  cases usesList <;> cases improvesUpdates <;> decide

example : listsImplemented true true = true := by decide
example : listsImplemented true false = false := by decide

/- 原文
第十二条　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当规范行政执法工作，落实行政执法公示、执法全过程记录和重大执法决定法制审核等制度，规范行使行政裁量权。
严格执行行政执法人员资格管理和持证上岗制度。加强行政执法证件的申领、核发、使用和管理工作。健全行政执法人员退出机制。
行政执法中应当推广运用说服教育、劝导示范、行政指导等非强制性手段。推广运用远程监管、移动监管、预警防控等非现场监管方式。
-/

/- 行政执法三项制度的落实。第十二条首款列明行政执法公示、执法全过程记录和重大执法决定法制审核制度。 -/
def enforcementSystemsImplemented (publication fullRecord majorDecisionReview : Bool) :
    Bool :=
  publication && fullRecord && majorDecisionReview

theorem namedEnforcementSystems (publication fullRecord majorDecisionReview : Bool) :
    enforcementSystemsImplemented publication fullRecord majorDecisionReview = true ↔
      publication = true ∧ fullRecord = true ∧ majorDecisionReview = true := by
  cases publication <;> cases fullRecord <;> cases majorDecisionReview <;> decide

example : enforcementSystemsImplemented true true true = true := by decide
example : enforcementSystemsImplemented true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市基层法治建设条例»
