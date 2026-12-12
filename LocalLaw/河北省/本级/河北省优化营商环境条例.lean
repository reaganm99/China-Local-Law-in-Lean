import Std

/- 《河北省优化营商环境条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
-/

namespace LocalLaw.«河北省».«本级».«河北省优化营商环境条例»

/- 原文
第四条　坚持权利平等、机会平等、规则平等，保障各种所有制经济平等受到法律保护。经营主体依法享有自主决定经营业态和模式的权利、人身和财产权益受保护的权利、平等参与市场竞争的权利、对营商环境工作进行监督和评价的权利。
经营主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护、知识产权保护等法定义务，在国际经贸活动中遵循国际通行规则。
-/

/- 经营主体依法享有的列举权利。经营主体依法享有自主决定经营业态和模式、获得人身财产权益保护、平等竞争、监督评价营商环境工作的权利 -/
inductive ListedMarketRight where
  | chooseBusinessFormat | protectionOfPersonAndProperty
  | equalCompetition | overseeAndEvaluateBusinessEnvironment

def hasListedMarketRight (marketEntity lawfulExercise : Bool) (_right : ListedMarketRight) : Bool :=
  marketEntity && lawfulExercise

theorem marketEntityMayEvaluateBusinessEnvironment :
    hasListedMarketRight true true .overseeAndEvaluateBusinessEnvironment = true := rfl

example : hasListedMarketRight true true .equalCompetition = true := rfl
example : hasListedMarketRight false true .chooseBusinessFormat = false := rfl
example : hasListedMarketRight true false .overseeAndEvaluateBusinessEnvironment = false := rfl

/- 原文
第三十三条　县级以上人民政府应当建立项目落地保障机制和承诺办结制度，实行项目跟踪服务责任制，可以组建专班或者指定工作人员全程代办、无偿帮办，及时协调解决项目审批、要素保障、建设和生产经营中的相关问题。
-/

/- 县级以上人民政府的项目落地服务。县级以上人民政府应建立落地保障机制和承诺办结制度，实行项目跟踪服务责任制，可组建专班或指定工作人员 -/
structure ProjectServiceSystems where
  implementationGuarantee : Bool
  completionCommitment : Bool
  trackingResponsibility : Bool
  deriving DecidableEq

def requiredProjectServiceSystems (countyOrHigherGovernment : Bool) : ProjectServiceSystems :=
  ⟨countyOrHigherGovernment, countyOrHigherGovernment, countyOrHigherGovernment⟩

theorem countyOrHigherGovernmentMustImplementProjectSystems :
    requiredProjectServiceSystems true = ⟨true, true, true⟩ := rfl

example : (requiredProjectServiceSystems true).trackingResponsibility = true := rfl
example : (requiredProjectServiceSystems false).completionCommitment = false := rfl

end LocalLaw.«河北省».«本级».«河北省优化营商环境条例»
