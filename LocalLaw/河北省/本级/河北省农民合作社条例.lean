import Std

/- 《河北省农民合作社条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128193a2b5a0d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
-/

namespace LocalLaw.«河北省».«本级».«河北省农民合作社条例»

/- 原文
第十八条　农民合作社获得国家财政直接补助或者接受他人捐赠的财产，应当用于农民合作社的建设和发展。补助或者捐赠所形成的财产应当平均量化到每个成员，与成员账户内记载的出资额和公积金份额共同构成可分配盈余二次分配的依据。
农民合作社成员退社时，国家财政直接补助和他人捐赠所量化到成员份额内的财产不予清退，应当重新平均量化到本社其余成员。
-/

/- 退社时已量化补助或捐赠财产的处理。国家财政直接补助或他人捐赠所形成并量化到退社成员份额内的财产不予清退，向其余成员重新平均量化 -/
inductive CooperativeAssetOrigin where
  | directPublicGrant
  | donation
  | other

inductive Article18ExitTreatment where
  | withholdAndReallocateEqually
  | outsideSpecifiedTreatment

def article18ExitTreatment (memberLeaves allocatedToMember : Bool)
    (origin : CooperativeAssetOrigin) : Article18ExitTreatment :=
  if memberLeaves && allocatedToMember then
    match origin with
    | .directPublicGrant | .donation => .withholdAndReallocateEqually
    | .other => .outsideSpecifiedTreatment
  else
    .outsideSpecifiedTreatment

theorem allocatedGrantAndDonationReallocated :
    article18ExitTreatment true true .directPublicGrant = .withholdAndReallocateEqually ∧
      article18ExitTreatment true true .donation = .withholdAndReallocateEqually :=
  ⟨rfl, rfl⟩

example : article18ExitTreatment true true .donation = .withholdAndReallocateEqually := rfl
example : article18ExitTreatment true false .donation = .outsideSpecifiedTreatment := rfl
example : article18ExitTreatment true true .other = .outsideSpecifiedTreatment := rfl

/- 原文
第十九条　农民合作社年度盈余，在弥补亏损、提取公积金后的当年可分配盈余，应当按照下列规定向成员返还或者分配，具体分配办法按照合作社章程规定或者经成员大会决议确定：
（一）按成员与本社的交易量（额）比例返还，返还总额不得低于可分配盈余的百分之六十；
（二）按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员。
-/

/- 第一项按交易比例返还的总额下限。按成员与本社的交易量额比例返还，返还总额不得低于可分配盈余的百分之六十；以同一最小金额单位计量 -/
def meetsArticle19ReturnFloor (distributableSurplus returned : Nat) : Prop :=
  3 * distributableSurplus ≤ 5 * returned

theorem transactionReturnThresholdAtFiveUnits (unit returned : Nat) :
    meetsArticle19ReturnFloor (5 * unit) returned ↔ 3 * unit ≤ returned := by
  unfold meetsArticle19ReturnFloor
  omega

example : meetsArticle19ReturnFloor 105 63 := by
  unfold meetsArticle19ReturnFloor
  decide
example : ¬ meetsArticle19ReturnFloor 105 62 := by
  unfold meetsArticle19ReturnFloor
  decide

end LocalLaw.«河北省».«本级».«河北省农民合作社条例»
