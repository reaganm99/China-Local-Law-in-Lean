import Std

/- 《揭阳古城保护条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2019-05-27，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳古城保护条例»

/- 原文
第十七条　历史文化街区的划定标准按照国家和省的有关规定执行。
尚未达到历史文化街区划定标准或者尚未公布为历史文化街区的地段，具备下列条件的，市人民政府可以认定为历史风貌区：\
（一）历史建筑集中连片分布，并具有一定规模；\
（二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。\
-/

/- 第二款。地段尚未达标或者尚未公布，且历史建筑集中成片且具有规模，风貌完整体现地域文化时，市政府可以认定。 -/
def landscapeDistrictEligible (standardMet published clustered scaled localCharacter : Bool) : Bool :=
  (!standardMet || !published) && clustered && scaled && localCharacter

theorem unpublishedDistrictQualifies (standardMet : Bool) :
    landscapeDistrictEligible standardMet false true true true = true := by
  cases standardMet <;> decide

example : landscapeDistrictEligible false false true true true = true := by decide
example : landscapeDistrictEligible false false true false true = false := by decide

/- 原文
第二十二条　历史文化街区、历史风貌区的核心保护范围应当包括该区域内传统格局、历史风貌较为完整和保存文物特别丰富、历史建筑集中成片的地区，并在核心保护范围之外合理范围内划定建设控制地带。
历史建筑的核心保护范围应当包括历史建筑本体及其具有保护价值的附属建筑物、构筑物，在核心保护范围之外可以根据保护需要划定建设控制地带。
历史文化街区、历史建筑、历史风貌区的核心保护范围和建设控制地带应当边界清楚，四至范围明确，便于保护和管理。
3.  保护职责和保护措施
-/

/- 第二、三款。历史建筑核心保护范围包括本体及有保护价值的附属物；边界应清楚、四至应明确。 -/
def buildingCoreCompliant (mainIncluded valuableAnnex annexIncluded clearBoundary clearExtents : Bool) : Bool :=
  mainIncluded && (!valuableAnnex || annexIncluded) && clearBoundary && clearExtents

theorem valuableAnnexCannotBeOmitted (main boundary extents : Bool) :
    buildingCoreCompliant main true false boundary extents = false := by
  cases main <;> cases boundary <;> cases extents <;> decide

example : buildingCoreCompliant true true true true true = true := by decide
example : buildingCoreCompliant true false false true false = false := by decide

/- 原文
第二十三条　市人民政府为揭阳古城的保护责任人，榕城区人民政府为历史文化街区、历史风貌区的保护责任人。\
历史建筑的保护责任人按照下列规定确定：
（一）国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人；没有代管人、使用权人或者代管人、使用权人均不明确的，榕城区人民政府为保护责任人；
（二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明，无法与所有权人取得联系，或者房屋权属不清晰的，其代管人为保护责任人；没有代管人的，房屋使用权人为保护责任人；所有权人、代管人或者使用权人另有约定的，从其约定；所有权人、代管人或者使用权人均不明确的，榕城区人民政府为保护责任人。
历史建筑纳入保护名录后，榕城区人民政府应当根据前款规定明确历史建筑的保护责任人，并予以书面告知；书面告知无法送达的，应当公告送达，自发出公告之日起六十日后，视为送达。有利害关系的单位或者个人有权对保护责任人的确定提出异议，榕城区人民政府应当根据举证情况决定是否予以调整。
-/

/- 第三款公告送达。书面告知无法送达时应公告送达，自发出公告之日起满六十日视为送达。 -/
def deemedNoticeByAnnouncement (writtenUndeliverable announcementIssued : Bool)
    (elapsedDays : Nat) : Prop :=
  writtenUndeliverable = true ∧ announcementIssued = true ∧ 60 ≤ elapsedDays

theorem fiftyNineDaysInsufficient (undeliverable issued : Bool) :
    ¬ deemedNoticeByAnnouncement undeliverable issued 59 := by
  intro h
  exact (by decide : ¬ 60 ≤ 59) h.2.2

example : deemedNoticeByAnnouncement true true 60 := by unfold deemedNoticeByAnnouncement; decide
example : ¬ deemedNoticeByAnnouncement true false 70 := by unfold deemedNoticeByAnnouncement; decide

end LocalLaw.«广东省».«揭阳市».«揭阳古城保护条例»


/- 《揭阳古城保护条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2019-05-27，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳古城保护条例».Extra29

/- 原文
第二十九条　在历史文化街区、历史建筑、历史风貌区保护范围内，禁止进行下列活动:
1.  占用揭阳古城保护规划确定保留的园林绿地、河湖水系、道路等；
（二）修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（三）在历史建筑上刻划、涂污；
（四）其他可能对揭阳古城传统格局和历史风貌造成破坏性影响的行为。
-/

/- 第二十九条第一、三、四项。历史文化街区、历史建筑、历史风貌区保护范围内，禁止占用保护规划确定保留的园林绿地、河湖水系、道路等，禁止在历史建筑上刻划、涂污，也禁止其他可能对古城传统格局和历史风貌造成破坏性影响的行为。 -/
inductive ProtectionArea where
  | historicDistrict | historicBuilding | historicTownscape | outside
  deriving DecidableEq

inductive ProtectedAreaConduct where
  | occupiesResourceReservedByPlan | marksOrDefacesHistoricBuilding
  | otherPotentiallyDamagingToTraditionalLayoutAndAppearance | other
  deriving DecidableEq

def article29Prohibition (area : ProtectionArea) (conduct : ProtectedAreaConduct) : Bool :=
  !(decide (area = .outside)) && !(decide (conduct = .other))

theorem defacementInProtectedArea (area : ProtectionArea) (covered : area ≠ .outside) :
    article29Prohibition area .marksOrDefacesHistoricBuilding = true := by
  simp [article29Prohibition, covered]

example : article29Prohibition .historicDistrict .occupiesResourceReservedByPlan = true := by decide
example : article29Prohibition .outside .marksOrDefacesHistoricBuilding = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳古城保护条例».Extra29
