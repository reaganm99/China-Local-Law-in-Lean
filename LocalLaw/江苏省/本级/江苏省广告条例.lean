import Std

/- 《江苏省广告条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-01-11，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
-/

namespace LocalLaw.«江苏省».«本级».«江苏省广告条例»

/- 原文
第三十六条　广告主、广告经营者、广告发布者的合法权益受法律保护，任何单位和个人不得侵犯。
任何单位和个人不得擅自占用、拆除经批准设置的户外广告设施，不得涂改、污损、遮盖户外广告。依法拆除有效期内的户外广告设施的，应当给予补偿。
-/

/- 拆除户外广告设施的补偿。依法拆除且设施尚处有效期内时，应当补偿。 -/
def outdoorAdCompensationRequired (lawfulRemoval withinValidTerm : Bool) : Bool :=
  lawfulRemoval && withinValidTerm

theorem lawfulRemovalDuringValidTermRequiresCompensation
    {lawfulRemoval withinValidTerm : Bool}
    (lawful : lawfulRemoval = true) (validTerm : withinValidTerm = true) :
    outdoorAdCompensationRequired lawfulRemoval withinValidTerm = true := by
  simp [outdoorAdCompensationRequired, lawful, validTerm]

example : outdoorAdCompensationRequired true true = true := by decide
example : outdoorAdCompensationRequired true false = false := by decide

/- 原文
第三十九条　编制户外广告设置规划，应当规划一定比例的公益广告专用设施。
利用公共空间、公共设施设置户外广告设施的，有关部门、单位在进行招标、拍卖或者协议出让户外广告设施经营权时，应当将发布一定数量、时长或者比例的公益广告作为条件。
-/

/- 公共资源户外广告设施经营权出让。利用公共空间或公共设施设置户外广告设施，经招标、拍卖或协议出让经营权时，须附数量、时长或比例条件。 -/
inductive OutdoorAdTransferMethod where
  | tender
  | auction
  | agreement
  | other

def publicInterestAdConditionComplies
    (publicSpace publicFacility : Bool) (method : OutdoorAdTransferMethod)
    (quantity duration proportion : Bool) : Prop :=
  (publicSpace = true ∨ publicFacility = true) →
    match method with
    | .tender | .auction | .agreement =>
        quantity = true ∨ duration = true ∨ proportion = true
    | .other => True

theorem publicResourceAuctionRequiresPublicInterestCondition
    {publicSpace publicFacility quantity duration proportion : Bool}
    (h : publicInterestAdConditionComplies
        publicSpace publicFacility .auction quantity duration proportion)
    (publicResource : publicSpace = true ∨ publicFacility = true) :
    quantity = true ∨ duration = true ∨ proportion = true :=
  h publicResource

example : publicInterestAdConditionComplies true false .tender false true false := by
  unfold publicInterestAdConditionComplies
  decide
example : ¬ publicInterestAdConditionComplies false true .agreement false false false := by
  unfold publicInterestAdConditionComplies
  decide

end LocalLaw.«江苏省».«本级».«江苏省广告条例»
