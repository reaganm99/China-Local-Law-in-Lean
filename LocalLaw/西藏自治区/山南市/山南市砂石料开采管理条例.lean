import Std

/- 《山南市砂石料开采管理条例》
山南市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市砂石料开采管理条例»

/- 原文
第四条　砂石料矿产资源属于国家所有，不因其所依附的土地所有权或者使用权而改变。
-/

/- 砂石料矿产资源所有权。土地所有权或使用权变动不影响砂石料矿产资源的国家所有权。 -/
inductive MineralOwner where
  | state | landholder
  deriving DecidableEq

inductive LandRightChange where
  | ownership | use

def resourceOwnerAfter (_ : LandRightChange) : MineralOwner :=
  .state

theorem stateOwnershipUnaffected (change : LandRightChange) :
    resourceOwnerAfter change = .state := rfl

example : resourceOwnerAfter .ownership = .state := rfl
example : resourceOwnerAfter .use ≠ .landholder := by decide

/- 原文
第四十一条　以暴力、威胁等方法阻碍从事砂石料矿产资源开采监督管理工作的国家工作人员依法执行公务的，依法追究刑事责任；虽未使用暴力、威胁等方法，但拒绝、阻碍从事砂石料矿产资源开采监督管理工作的国家工作人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
-/

/- 妨碍履职的两种处理分支。仅判断本条所列处理分支。人员资格、砂石料开采监管职责和依法执行公务作为前提，拒绝或阻碍行为及所用方法由外部核实。具体责任须由有权机关认定。 -/
inductive OversightRoute where
  | outsideScope | criminalReview | publicOrderReview
  deriving DecidableEq

def oversightReview (lawfulOversight obstructed coerciveMeans : Bool) : OversightRoute :=
  if lawfulOversight && obstructed then
    if coerciveMeans then .criminalReview else .publicOrderReview
  else .outsideScope

theorem administrativeBranch (s o m : Bool) :
    oversightReview s o m = .publicOrderReview ↔ s = true ∧ o = true ∧ m = false := by
  cases s <;> cases o <;> cases m <;> decide

example : oversightReview true true false = .publicOrderReview := rfl
example : oversightReview true true true = .criminalReview := rfl
example : oversightReview false true false = .outsideScope := rfl
example : oversightReview true false false = .outsideScope := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市砂石料开采管理条例»
