import Std

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市公共汽车电车轮渡船客运管理条例»

/- 原文
第十六条　公共汽车、电车线路和轮渡航线经营权（以下简称经营权）的取得（含转让、延续）实行经营许可制度。
公共汽车、电车线路经营权授予期限为7年，轮渡航线经营权授予期限为10年。
-/

/- 经营许可及期限。公共汽车、电车线路和轮渡航线经营权取得、转让和延续均实行许可，初次授予期限分别按线路类别计算。 -/
inductive TransitRoute where
  | bus | tram | ferry

inductive Acquisition where
  | grant | transfer | renewal

def grantYears : TransitRoute → Nat
  | .bus | .tram => 7
  | .ferry => 10

def permittedAcquisition (route : TransitRoute) (mode : Acquisition)
    (licensed : Prop) (years : Nat) : Prop :=
  licensed ∧ (mode = .grant → years = grantYears route)

theorem initialGrantRequirements (route : TransitRoute) (licensed : Prop) (years : Nat)
    (h : permittedAcquisition route .grant licensed years) :
    licensed ∧ years = grantYears route :=
  ⟨h.1, h.2 rfl⟩

example : permittedAcquisition .ferry .grant True 10 := ⟨trivial, fun _ => rfl⟩
example : ¬ permittedAcquisition .bus .grant True 10 := by
  intro h
  have heq : (10 : Nat) = 7 := h.2 rfl
  cases heq
example : ¬ permittedAcquisition .tram .renewal False 7 := fun h => h.1

/- 原文
第六十二条　单位和个人违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以200元罚款：
（一）损坏、侵占公共汽车、电车和轮渡船客运服务设施的；
（二）覆盖、涂改公共汽车或者电车站牌、标志牌、客运交通标志的。
违反本条前款（一）项规定造成损失的，应当承担赔偿责任。
-/

/- 客运设施与标志违法责任。损坏、侵占客运服务设施或覆盖、涂改规定标志的，交通运输行政主管部门责令改正并罚款200元。第一项行为造成损失的另有赔偿责任。 -/
def serviceViolation (facilityAct signAct : Bool) : Bool :=
  facilityAct || signAct

def serviceFine (facilityAct signAct : Bool) : Nat :=
  if serviceViolation facilityAct signAct then 200 else 0

def compensationRequired (facilityAct causedLoss : Bool) : Bool :=
  facilityAct && causedLoss

theorem facilityLossConsequences (facilityAct signAct causedLoss : Bool)
    (hf : facilityAct = true) (hl : causedLoss = true) :
    serviceViolation facilityAct signAct = true ∧
    serviceFine facilityAct signAct = 200 ∧
    compensationRequired facilityAct causedLoss = true := by
  simp [serviceViolation, serviceFine, compensationRequired, hf, hl]

example : serviceFine false true = 200 := rfl
example : compensationRequired false true = false := rfl
example : serviceFine false false = 0 := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市公共汽车电车轮渡船客运管理条例»
