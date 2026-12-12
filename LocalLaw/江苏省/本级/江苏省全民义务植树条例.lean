import Std

/- 《江苏省全民义务植树条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-11-23，施行日 2018-11-23
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
-/

namespace LocalLaw.«江苏省».«本级».«江苏省全民义务植树条例»

/- 原文
第二条　本条例适用于本省行政区域内的机关、团体、企业事业单位（以下简称各单位）和适龄公民进行的义务植树活动。
驻本省境内的人民解放军和武警部队，依据国务院和中央军委的有关规定参加全民义务植树活动。
-/

/- 一般适用范围。以位于本省行政区域内、活动属于义务植树、主体属于列举单位或适龄公民为条件。驻苏部队的专门规则另按原文所指规定执行。 -/
inductive Actor where
  | agency | association | enterprise | publicInstitution | citizen (eligibleAge : Bool) | other

def listedActor : Actor → Bool
  | .agency | .association | .enterprise | .publicInstitution => true
  | .citizen eligibleAge => eligibleAge
  | .other => false

def ordinaryScope (inProvince voluntaryPlanting : Bool) (actor : Actor) : Bool :=
  inProvince && voluntaryPlanting && listedActor actor

theorem ordinary_scope_of_eligible_actor (actor : Actor) (h : listedActor actor = true) :
    ordinaryScope true true actor = true := by
  simpa [ordinaryScope] using h

example : ordinaryScope true true (.citizen true) = true := by decide
example : ordinaryScope true true (.citizen false) = false := by decide
example : ordinaryScope false true .agency = false := by decide

/- 原文
第十五条　在义务植树工作中做出显著成绩的，由县级以上人民政府或者绿化委员会给予表彰和奖励。
-/

/- 表彰奖励。义务植树工作中成绩显著时，由县级以上人民政府或者绿化委员会给予表彰和奖励。 -/
inductive AwardBody where
  | government (countyLevelOrAbove : Bool) | greeningCommittee | other

def authorizedAwardBody : AwardBody → Bool
  | .government countyLevelOrAbove => countyLevelOrAbove
  | .greeningCommittee => true
  | .other => false

def recognitionCondition (distinguished : Bool) (body : AwardBody) : Bool :=
  distinguished && authorizedAwardBody body

theorem committee_recognition_of_distinction (distinguished : Bool) :
    recognitionCondition distinguished .greeningCommittee = distinguished := by
  cases distinguished <;> rfl

example : recognitionCondition true (.government true) = true := by decide
example : recognitionCondition true (.government false) = false := by decide
example : recognitionCondition false .greeningCommittee = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省全民义务植树条例»
