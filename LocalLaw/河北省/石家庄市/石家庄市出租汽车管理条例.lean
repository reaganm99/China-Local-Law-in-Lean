import Std

/- 《石家庄市出租汽车管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-04-07
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市出租汽车管理条例»

/- 原文
第四十三条　乘客与出租汽车驾驶员对租车收费有争议的，可到道路运输管理机构接受调解。
-/

/- 收费争议调解。乘客与出租汽车驾驶员就租车收费发生争议时，可以到道路运输管理机构接受调解。 -/
def MaySeekFareMediation (passengerDriverParties rentalFareDispute : Bool) : Prop :=
  passengerDriverParties = true ∧ rentalFareDispute = true

theorem fareDisputeMayBeMediated {passengerDriverParties rentalFareDispute : Bool}
    (parties : passengerDriverParties = true)
    (dispute : rentalFareDispute = true) :
    MaySeekFareMediation passengerDriverParties rentalFareDispute :=
  ⟨parties, dispute⟩

example : MaySeekFareMediation true true := by
  unfold MaySeekFareMediation
  decide

example : ¬ MaySeekFareMediation true false := by
  unfold MaySeekFareMediation
  decide

/- 原文
第四十八条　道路运输管理机构执法人员查处违法行为时，对违法情节较为严重的，可暂扣其道路运输证件或从业资格证件，在违法行为处理完结后，其暂扣证件应及时予以归还；在证据可能灭失或者以后难以取得的情况下，经执法机构负责人批准，可对违法车辆登记保存。
登记保存的车辆应在指定地点停放，妥善保管，不得使用。
-/

/- 暂扣证件的归还。违法行为处理完结后，暂扣的道路运输证件或从业资格证件应及时归还。 -/
def CredentialReturnDue (caseCompleted credentialHeld : Bool) : Prop :=
  caseCompleted = true ∧ credentialHeld = true

theorem completedCaseRequiresReturnOfEachHeldCredential
    {caseCompleted roadPermitHeld qualificationHeld : Bool}
    (completed : caseCompleted = true)
    (roadHeld : roadPermitHeld = true)
    (qualification : qualificationHeld = true) :
    CredentialReturnDue caseCompleted roadPermitHeld ∧
      CredentialReturnDue caseCompleted qualificationHeld :=
  ⟨⟨completed, roadHeld⟩, ⟨completed, qualification⟩⟩

example : CredentialReturnDue true true := by
  unfold CredentialReturnDue
  decide

example : ¬ CredentialReturnDue false true := by
  unfold CredentialReturnDue
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市出租汽车管理条例»
