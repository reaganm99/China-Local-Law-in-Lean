import Std

/- 《烟台市海洋牧场管理条例》
烟台市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市海洋牧场管理条例»

/- 原文
第七条　本市会同胶东经济圈其他设区的市加强海洋牧场以及相关产业基础研究、技术创新，引进、培养高层次科研团队和人才，合力打造高能级海洋牧场科创平台，联合推动海洋牧场科技成果转化，全面提升海洋牧场以及相关产业创新能力。
-/

/- 胶东经济圈城市协作。协作任务包括打造科创平台和联合推动科技成果转化。 -/
def ranchInnovationComplete (platformCollaboration jointResultTransfer : Bool) : Bool :=
  platformCollaboration && jointResultTransfer

theorem ranchInnovationRequiresJointResultTransfer (platformCollaboration jointResultTransfer : Bool)
    (h : ranchInnovationComplete platformCollaboration jointResultTransfer = true) : jointResultTransfer = true := by
  cases jointResultTransfer <;> simp [ranchInnovationComplete] at *

example : ranchInnovationComplete true true = true := by decide
example : ranchInnovationComplete true false = false := by decide

/- 原文
第十八条　在海洋牧场海域实施增殖放流活动，应当对放流苗种进行检验检疫，严格按照水生生物增殖放流相关规定执行，严防外来物种入侵，防范外来物种对海域生态造成危害。
-/

/- 海洋牧场海域增殖放流的行政合规。在适用范围内，活动须依相关规定执行，并对放流苗种进行检验检疫。 -/
def releaseComplianceComplete (otherRequirementsMet inspectionAndQuarantineCompleted : Bool) : Bool :=
  otherRequirementsMet && inspectionAndQuarantineCompleted

theorem releaseComplianceRequiresInspectionAndQuarantineCompleted (otherRequirementsMet inspectionAndQuarantineCompleted : Bool)
    (h : releaseComplianceComplete otherRequirementsMet inspectionAndQuarantineCompleted = true) : inspectionAndQuarantineCompleted = true := by
  cases inspectionAndQuarantineCompleted <;> simp [releaseComplianceComplete] at *

example : releaseComplianceComplete true true = true := by decide
example : releaseComplianceComplete true false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市海洋牧场管理条例»
