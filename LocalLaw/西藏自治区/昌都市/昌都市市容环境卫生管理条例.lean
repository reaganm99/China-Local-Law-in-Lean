import Std

/- 《昌都市市容环境卫生管理条例》
昌都市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市市容环境卫生管理条例»

/- 原文
第七条　公安、交通运输、住建、水利、自然资源、生态环境、市场监督管理、卫生健康、林业和草原、防疫、编译等部门应当按照各自职责，做好市容环境卫生管理工作。
-/

/- 列明部门的职责分工。本条列明的部门应按照各自职责开展市容环境卫生管理。 -/
def hasSanitationManagementDuty (listedDepartment assignedFunction : Bool) : Bool :=
  listedDepartment && assignedFunction

theorem assignedFunctionRequired :
    hasSanitationManagementDuty true false = false := by decide

example : hasSanitationManagementDuty true true = true := by decide
example : hasSanitationManagementDuty false true = false := by decide

/- 原文
第三十六条　在公共场所禁止以下行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、烟蒂、纸屑、口香糖、包装物等废弃物；
（三）乱倒垃圾、污水、粪便等；
（四）在露天场所或者垃圾收集容器内焚烧树叶、垃圾等；
（五）乱丢废弃电池、荧光灯管、显示屏等有毒有害物质；
（六）向花坛、绿化带、窖井等丢弃或者倾倒废弃物；
（七）向河渠、湖泊等丢弃或者倾倒废弃物；
（八）法律、法规、规章规定的其他影响市容环境卫生的行为。
-/

/- 公共场所禁止事项。公共场所实施本条所列行为，包括随地吐痰及向河渠、湖泊倾倒废弃物，触发本条禁止。 -/
inductive SanitationConduct where
  | spit | dumpIntoWater | otherListed | outsideList

def prohibitedPublicConduct (publicPlace : Bool) (conduct : SanitationConduct) : Bool :=
  publicPlace && (match conduct with
  | .spit | .dumpIntoWater | .otherListed => true
  | .outsideList => false)

theorem spittingInPublicProhibited : prohibitedPublicConduct true .spit = true := by decide

example : prohibitedPublicConduct true .dumpIntoWater = true := by decide
example : prohibitedPublicConduct false .spit = false := by decide

/- 原文
第三十七条　对城市生产生活垃圾逐步做到分类收集、综合利用并无害化处理。
-/

/- 逐步推进的城市垃圾处理目标。城市生产生活垃圾的目标包括分类收集、综合利用及无害化处理。 -/
def wasteTargetsMet (sorted utilized harmless : Bool) : Bool :=
  sorted && utilized && harmless

theorem targetRequiresComprehensiveUse : wasteTargetsMet true false true = false := by decide

example : wasteTargetsMet true true true = true := by decide
example : wasteTargetsMet false true true = false := by decide

/- 原文
第四十一条　工业垃圾、医用垃圾以及易燃、易爆、剧毒、放射性等有毒、有害废弃物，相关单位和个人应当按照国家有关规定妥善处置，不得混入生活垃圾收集站和垃圾消纳场所处理。
-/

/- 列明废弃物的处置场所限制。工业垃圾等本条列明废弃物不得混入生活垃圾收集站或垃圾消纳场所处理。 -/
inductive DisposalLocation where
  | householdCollection | wasteReceivingSite | other

def prohibitedWasteMixing (coveredWaste : Bool) (location : DisposalLocation) : Bool :=
  coveredWaste && (match location with
  | .householdCollection | .wasteReceivingSite => true
  | .other => false)

theorem industrialWasteMixingProhibited :
    prohibitedWasteMixing true .householdCollection = true := by decide

example : prohibitedWasteMixing true .wasteReceivingSite = true := by decide
example : prohibitedWasteMixing false .householdCollection = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市市容环境卫生管理条例»
