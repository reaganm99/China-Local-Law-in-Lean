import Std

/- 《湖州市湖笔保护和发展条例》
湖州市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市湖笔保护和发展条例»

/- 原文
第十三条　各级人民政府应当支持湖笔制作技艺传承人开展下列传承、传播活动：
（一）建立湖笔工作室（站）、非遗工坊等；
（二）参加政府组织的国内外湖笔文化交流活动；
（三）参与学校组织的与湖笔文化相关的教学、研学活动；
（四）参加与湖笔相关的基层公共文化服务、公益活动；
（五）其他有利于湖笔制作技艺传承、传播的活动。
-/

/- 湖笔制作技艺传承与传播。政府支持传承人开展所列类型的活动，含其他有利于传承或传播的活动 -/
inductive Activity where
  | heritageWorkspace
  | governmentCulturalExchange
  | schoolCulturalEducation
  | relatedPublicService
  | other (benefitsTransmissionOrOutreach : Bool)

def qualifyingActivity : Activity → Bool
  | .other benefits => benefits
  | _ => true

def governmentSupportRequired (isInheritor : Bool) (activity : Activity) : Bool :=
  isInheritor && qualifyingActivity activity

theorem qualifyingInheritorActivityReceivesSupport (activity : Activity)
    (h : qualifyingActivity activity = true) : governmentSupportRequired true activity = true := by
  simp [governmentSupportRequired, h]

example : governmentSupportRequired true .schoolCulturalEducation = true := by decide
example : governmentSupportRequired true (.other false) = false := by decide
example : governmentSupportRequired false .heritageWorkspace = false := by decide

/- 原文
第二十七条　“善琏湖笔”地理标志证明商标注册人应当依法制定、完善和公开使用管理规则。
经申请获准使用“善琏湖笔”地理标志证明商标的湖笔生产经营者，存在不符合使用管理规则情形的，证明商标注册人应当按照规则处理。
市场监督管理部门应当加强对“善琏湖笔”地理标志证明商标规范使用的指导、监督。
-/

/- 善琏湖笔地理标志证明商标。建模注册人按管理规则处理已获准却不合规的生产经营者的义务 -/
def registrantHandlingRequired
    (isProducerOrOperator approvedAfterApplication complies : Bool) : Bool :=
  isProducerOrOperator && approvedAfterApplication && !complies

theorem compliantUseDoesNotTriggerHandling (isProducerOrOperator approvedAfterApplication : Bool) :
    registrantHandlingRequired isProducerOrOperator approvedAfterApplication true = false := by
  simp [registrantHandlingRequired]

example : registrantHandlingRequired true true false = true := by decide
example : registrantHandlingRequired true false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市湖笔保护和发展条例»
