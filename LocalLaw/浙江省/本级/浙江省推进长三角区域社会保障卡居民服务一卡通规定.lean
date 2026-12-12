import Std

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省推进长三角区域社会保障卡居民服务一卡通规定»

/- 原文
第十条　社会保障卡可以作为办理政务服务、公共服务以及住宿登记等事项的有效身份凭证，法律、行政法规另有规定的除外。
-/

/- 第十条所列政务服务、公共服务及住宿登记。持社会保障卡办理所列事项时，法律或行政法规另有规定的情形排除在一般许可之外 -/
inductive IdentityProcedure where
  | governmentService | publicService | lodgingRegistration

def generalIdentityPermission (_ : IdentityProcedure) (usesSocialSecurityCard lawException
    administrativeRegulationException : Bool) : Bool :=
  usesSocialSecurityCard && !lawException && !administrativeRegulationException

theorem listedIdentityUseAndExceptions (procedure : IdentityProcedure) :
    generalIdentityPermission procedure true false false = true ∧
    (∀ exception, generalIdentityPermission procedure true true exception = false) ∧
    (∀ exception, generalIdentityPermission procedure true exception true = false) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro exception
    rfl
  · intro exception
    cases exception <;> rfl

example : generalIdentityPermission .lodgingRegistration true false false = true := rfl
example : generalIdentityPermission .governmentService true false true = false := rfl
example : generalIdentityPermission .publicService false false false = false := rfl

/- 原文
第十二条　长三角区域社会保障卡持卡人可以持加载交通联合一卡通功能的社会保障卡，乘坐公共汽车电车、轨道交通、轮渡等公共交通工具。
-/

/- 第十二条所列公共交通。长三角区域社会保障卡持卡人可持加载交通联合一卡通功能的社会保障卡乘坐所列公共交通 -/
inductive ListedTransit where
  | busOrTrolleybus | rail | ferry

def transitPermission (_ : ListedTransit) (regionalHolder loadedFunction : Bool) : Bool :=
  regionalHolder && loadedFunction

theorem listedTransitRequiresHolderAndFunction (mode : ListedTransit)
    (regionalHolder loadedFunction : Bool)
    (permitted : transitPermission mode regionalHolder loadedFunction = true) :
    regionalHolder = true ∧ loadedFunction = true := by
  cases regionalHolder <;> cases loadedFunction <;> simp_all [transitPermission]

example : transitPermission .ferry true true = true := rfl
example : transitPermission .rail true false = false := rfl
example : transitPermission .busOrTrolleybus false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省推进长三角区域社会保障卡居民服务一卡通规定»
