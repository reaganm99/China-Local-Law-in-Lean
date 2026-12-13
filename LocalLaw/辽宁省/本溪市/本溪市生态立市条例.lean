import Std

/- 《本溪市生态立市条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市生态立市条例»

/- 原文
第十七条　保护古树名木。普查古树和名木的资源总量、种类、分布状况、管护情况，建立技术档案，实行动态监测管理。
禁止任何单位、个人以任何理由、任何方式砍伐和擅自移植古树名木。
-/

/- 第二款的砍伐与擅自移植禁令。对象须为古树或名木。砍伐命中本款禁令，移植另核是否擅自进行。未命中不表示已获许可。 -/
def treeBan (ancient famous cut transplanted unauthorized : Bool) : Bool :=
  (ancient || famous) && (cut || (transplanted && unauthorized))

theorem transplantRestriction (famous unauthorized : Bool) :
    treeBan true famous false true unauthorized = unauthorized := by
  simp [treeBan]

example : treeBan false true true false false = true := rfl
example : treeBan true false false true true = true := rfl
example : treeBan true false false true false = false := rfl
example : treeBan false false true true true = false := rfl

/- 原文
第二十五条　整治河道，防洪排涝，合理布置生态绿化、人文景观、休闲娱乐等设施，保护河道历史风貌，维持河道的自然形态。
河道护岸整治应当采用自然、亲水、渗透等生态型的结构形式，发挥生态型护岸渗透自净、滞洪补枯、涵养水分等作用，避免水体与土壤及其生物环境相分离，保护和修复丰富的河流生态系统。
-/

/- 第一款中河道整治的两项保护要求。已查明属于河道整治项目时，分别核对历史风貌保护和自然形态维持。防洪排涝、设施布置及第二款要求另核。 -/
def channelPreserved (works historic natural : Bool) : Bool :=
  !works || (historic && natural)

theorem historicAspectAloneInsufficient (historic : Bool) :
    channelPreserved true historic false = false := by
  simp [channelPreserved]

example : channelPreserved true true true = true := rfl
example : channelPreserved true true false = false := rfl
example : channelPreserved true false true = false := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪市生态立市条例»


/- 《本溪市生态立市条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市生态立市条例».Extra18

/- 原文
第十八条　对枫树、天女木兰等本地特色树种实施保护。
-/

/- 本地特色树种范围。枫树、天女木兰等本地特色树种受到保护。 -/
inductive TreeCategory where
  | maple | magnoliaSieboldii | otherDistinctiveLocal | other
  deriving DecidableEq
def localTreeProtected (tree : TreeCategory) : Bool := tree != .other
theorem explicitTreeProtection :
    localTreeProtected .maple = true ∧ localTreeProtected .magnoliaSieboldii = true := by decide
example : localTreeProtected .otherDistinctiveLocal = true := by decide
example : localTreeProtected .other = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市生态立市条例».Extra18
