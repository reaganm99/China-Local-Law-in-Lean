import Std

/- 《河北省实施《中华人民共和国文物保护法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国文物保护法》办法»

/- 原文
第十条　向社会开放的文物保护单位、博物馆和纪念馆，对未成年、老年人、残疾人和现役军人，应当实行收费减免。
-/

/- 公众参观收费减免。开放场所对四类公众实行收费减免 -/
inductive CulturalVenue where
  | protectedSite | museum | memorial | other
  deriving DecidableEq

def culturalFeeRelief (venue : CulturalVenue)
    (openToPublic minor older disabled activeDuty : Bool) : Prop :=
  venue ≠ .other ∧ openToPublic = true ∧
    (minor = true ∨ older = true ∨ disabled = true ∨ activeDuty = true)

theorem publicMuseumActiveDutyRelief :
    culturalFeeRelief .museum true false false false true := by
  unfold culturalFeeRelief
  decide

example : culturalFeeRelief .memorial true false true false false := by
  unfold culturalFeeRelief
  decide

example : ¬ culturalFeeRelief .protectedSite false true true true true := by
  unfold culturalFeeRelief
  decide

/- 原文
第二十条　县级以上人民政府根据文物保护的需要，经与非国有不可移动文物所有人协商一致，可以置换或者购买该不可移动文物。
-/

/- 非国有不可移动文物置换或购买。县级以上人民政府为保护文物且与所有人协商一致时可以置换或购买 -/
def canExchangeOrPurchaseRelic
    (countyOrAbove protectionNeeded nonState immovable ownerAgrees : Bool) : Prop :=
  countyOrAbove = true ∧ protectionNeeded = true ∧ nonState = true ∧
    immovable = true ∧ ownerAgrees = true

theorem noTransferWithoutOwnerAgreement
    (countyOrAbove protectionNeeded nonState immovable : Bool) :
    ¬ canExchangeOrPurchaseRelic countyOrAbove protectionNeeded nonState immovable false := by
  intro qualified
  cases qualified.2.2.2.2

example : canExchangeOrPurchaseRelic true true true true true := by
  unfold canExchangeOrPurchaseRelic
  decide

example : ¬ canExchangeOrPurchaseRelic true true true false true := by
  unfold canExchangeOrPurchaseRelic
  decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国文物保护法》办法»
