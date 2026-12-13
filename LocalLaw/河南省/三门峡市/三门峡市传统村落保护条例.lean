import Std

/- 《三门峡市传统村落保护条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2025-10-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市传统村落保护条例»

/- 原文
第七条　传统村落所在地村民委员会配合做好下列工作：
（一）参与传统村落保护发展规划的编制与实施；
（二）将传统村落保护事项纳入村规民约，并引导村民遵守；
（三）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府、街道办事处报告；
（四）组织村民开展乡村文化活动，弘扬优秀传统民风民俗；
（五）依法协助做好消防安全工作；
（六）对违反传统村落保护相关规定的行为进行劝阻，并及时向乡镇人民政府、街道办事处报告；
（七）法律、法规规定的其他职责。
-/

/- 第六项劝阻及报告。传统村落所在地村民委员会对违规行为既劝阻又及时向规定机关报告。 -/
def fulfillsViolationResponse (dissuaded timelyReportToDesignatedOffice : Bool) : Bool :=
  dissuaded && timelyReportToDesignatedOffice
theorem dissuasionAloneIsInsufficient :
    fulfillsViolationResponse true false = false := by decide
example : fulfillsViolationResponse true true = true := by decide
example : fulfillsViolationResponse false true = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市传统村落保护条例»
