import Std

/- 《石家庄市殡葬管理条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287c36393805
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市殡葬管理条例»

/- 原文
第十九条　县级以上人民政府应按规划建设殡仪馆和公墓、骨灰堂等殡葬设施，并将殡葬设施的迁建、扩建、改建和殡葬服务设施的更新改造所需资金列入财政预算。
-/

/- 第十九条财政预算义务。县级以上政府将设施迁建、扩建、改建和服务设施更新改造所需资金列入财政预算。 -/
inductive Project where
  | relocation | expansion | reconstruction | serviceRenovation | other
  deriving DecidableEq

def requiresBudget (countyOrAbove : Bool) (project : Project) : Bool :=
  countyOrAbove && project != .other

theorem expansion_requires_budget :
    requiresBudget true .expansion = true := by decide

example : requiresBudget true .serviceRenovation = true := by decide
example : requiresBudget false .expansion = false := by decide

/- 原文
第三十三条　当事人对行政处罚不服的，可以依照法律、法规的规定，申请行政复议或者提起行政诉讼。当事人既不申请行政复议或不提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的行政机关依法强制执行或申请人民法院强制执行。
-/

/- 第三十三条行政救济。对行政处罚不服的当事人可依法申请行政复议或者提起行政诉讼。 -/
inductive ChallengeRoute where
  | reconsideration | litigation

def challengeAvailable (disputesPenalty reconsiderationQualifies litigationQualifies : Bool)
    (route : ChallengeRoute) : Bool :=
  disputesPenalty && match route with
    | .reconsideration => reconsiderationQualifies
    | .litigation => litigationQualifies

theorem challenge_route_available (litigationQualifies : Bool) :
    challengeAvailable true true litigationQualifies .reconsideration = true := rfl

example : challengeAvailable true false true .litigation = true := by decide
example : challengeAvailable true false true .reconsideration = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市殡葬管理条例»


/- 《石家庄市殡葬管理条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287c36393805
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市殡葬管理条例».Extra6

/- 原文
第六条　不能通行汽车或者距殡仪馆50公里以外的偏僻深山区，为暂时实行土葬的区域，其它区域为火葬区域。
-/

/- 暂时土葬区划定的距离边界。不能通行汽车的区域或者距殡仪馆超过五十公里的偏僻深山区为暂时土葬区 -/
def temporaryBurialArea (carInaccessible remoteMountain : Bool) (kilometers : Nat) : Bool :=
  carInaccessible || (remoteMountain && decide (50 < kilometers))

theorem burialDistanceBoundary :
    temporaryBurialArea false true 50 = false ∧ temporaryBurialArea false true 51 = true := by decide

example : temporaryBurialArea true false 5 = true := by decide
example : temporaryBurialArea false false 51 = false := by decide

/- 原文
第八条　实行火葬区域内的公民死亡后，除国家规定可以实行土葬的少数民族外，必须实行火葬。
-/

/- 火葬义务及例外。火葬区域内死亡者须火葬，国家规定可土葬的少数民族除外 -/
def cremationRequired (cremationArea citizenDied nationallyRecognizedBurialException : Bool) : Bool :=
  cremationArea && citizenDied && !nationallyRecognizedBurialException

theorem cremationException (inside died : Bool) :
    cremationRequired inside died true = false := by simp [cremationRequired]

example : cremationRequired true true false = true := by decide
example : cremationRequired false true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市殡葬管理条例».Extra6
